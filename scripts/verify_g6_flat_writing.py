"""Verify the two flat-quintic writing improvements with compiled proof archives."""
from argparse import ArgumentParser
import hashlib
from http.client import IncompleteRead
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import tarfile
from tempfile import TemporaryDirectory
import time
from urllib.error import HTTPError, URLError
from urllib.request import HTTPRedirectHandler, Request, build_opener
import zipfile

import certify_g6_assembly as assembly
from g6.proof_archive import binary_module, write_manifest
from g6.proof_imports import LIB, dependency_order, dependency_reader, source_for, write_archive
import verify_task

ROOT = assembly.ROOT
NUMBERED = re.compile(r"\.(?:DualBatch|Replay)\d+$")
LOCKS = {"lean-toolchain", "lakefile.toml", "lake-manifest.json", "scripts/verify_task.py"}
SUFFIXES = (".olean", ".olean.private", ".olean.server")
SHARED = (
    "FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality",
    "FivePointEnergy.Tasks.G6.GeometryDual.FlatIntervals",
    "FivePointEnergy.Tasks.G6.GeometryDual.SparseRows",
    "Verification.AxiomAudit",
)
HTTP_TRANSIENT = (408,429,500,502,503,504)


class ArtifactUnavailable(RuntimeError):
    """The stored artifact could not be retrieved through the configured route."""


class KeepRange(HTTPRedirectHandler):
    def redirect_request(self, req, fp, code, msg, headers, url):
        chunk = req.get_header("Range")
        return Request(url,headers={"Range":chunk} if chunk else {})


def git_tree(revision):
    result = subprocess.check_output(["git","ls-tree","-rz",revision],cwd=ROOT).decode("utf-8")
    return {row.split("\t",1)[1]:row.split("\t",1)[0].split()[2] for row in result.split("\0") if row}


def root_inputs(plan, number):
    record = plan["roots"][number]
    module = assembly.BATCH + f"g5Flat_root0_{record['root']}"
    revised = module+".DualBatch013"
    imports = dependency_reader(ROOT)
    order = dependency_order(ROOT,[module],imports)
    numeric = {entry for entry in order if NUMBERED.search(entry)}
    if revised not in numeric or len(numeric) != record["original_module_count"] or any(
            not entry.startswith(module+".") for entry in numeric):
        raise ValueError("The numbered dependency graph differs from the originally accepted root")
    old_support = dependency_order(ROOT,sorted(numeric-{revised}),imports)
    if revised in old_support:
        raise ValueError("An unchanged module depends on the replaced witness")
    support = [module+".Base",*SHARED]
    if numeric & set(dependency_order(ROOT,support,imports)):
        raise ValueError("Building support would replay a numbered proof")
    expected = {source_for(entry).as_posix() for entry in old_support} | LOCKS
    expected.update((source_for(module).as_posix(),source_for(module+".Data").as_posix()))
    current = git_tree("HEAD")
    for sha in (plan["primary_source"],record["legacy_source"]):
        checked = git_tree(sha)
        if changed := sorted(p for p in expected if not current.get(p) or current.get(p)!=checked.get(p)):
            raise ValueError(f"Proof inputs changed relative to {sha}: {changed[:6]}")
    print(f"#{number}: {len(numeric)-1} existing numerical modules have exactly matching source inputs",flush=True)
    return record,module,revised,numeric,support


def artifact_response(row, offset, attempt):
    repo, ident = row["repository"],row["id"]
    headers = {"Cache-Control":"no-cache"}
    if offset:
        headers["Range"] = f"bytes={offset}-"
    operator = build_opener(KeepRange())
    token = os.environ.get("GH_TOKEN")
    if token:
        query = Request(f"https://api.github.com/repos/{repo}/actions/artifacts/{ident}/zip",
                        headers=headers|{"Authorization":f"Bearer {token}"})
        # Alternate with the public transport when the host reports its egress limit.
        if attempt % 2 == 0:
            try:
                return operator.open(query,timeout=100)
            except HTTPError as error:
                if error.code not in (401,403,404):
                    raise
    return operator.open(Request(f"https://nightly.link/{repo}/actions/artifacts/{ident}.zip",headers=headers),timeout=100)


def download(row, path, deadline, attempts):
    size = row["size_in_bytes"]
    for attempt in range(attempts):
        if time.monotonic()>=deadline:
            raise ArtifactUnavailable(f"Artifact recovery deadline reached before {row['name']}")
        offset=path.stat().st_size if path.exists() else 0
        if offset==size:
            break
        if offset>size:
            path.unlink()
            offset=0
        try:
            with artifact_response(row,offset,attempt) as response:
                resume=offset and response.status==206
                if resume:
                    content_range=response.headers.get("Content-Range","")
                    if not content_range.startswith(f"bytes {offset}-"):
                        raise ValueError(f"Invalid resume range for {row['name']}: {content_range}")
                with path.open("ab" if resume else "wb") as target:
                    shutil.copyfileobj(response,target,length=1024*1024)
            if path.stat().st_size!=size:
                raise IncompleteRead(b"")
            break
        except (TimeoutError,URLError,ConnectionError,IncompleteRead) as error:
            if isinstance(error,HTTPError) and error.code not in HTTP_TRANSIENT+(401,403,404):
                raise
            if attempt+1==attempts:
                raise ArtifactUnavailable(
                    f"Could not retrieve {row['name']} ({getattr(error,'code',type(error).__name__)})"
                ) from error
            pause=min(45,5*2**attempt)
            print(f"Retrying {row['name']} after {pause}s (received {path.stat().st_size if path.exists() else 0} bytes)",flush=True)
            time.sleep(pause)
    with path.open("rb") as stream:
        digest="sha256:"+hashlib.file_digest(stream,"sha256").hexdigest()
    if digest!=row["digest"]:
        raise ValueError(f"Invalid artifact digest for {row['name']}")
    print(f"Retrieved {row['name']} from run {row['run']} ({size} bytes)",flush=True)


def restore(row, path, needed, restored, deadline, attempts):
    download(row,path,deadline,attempts)
    try:
        with zipfile.ZipFile(path) as zipped:
            if zipped.namelist()!=["shard-oleans.tar.gz"]:
                raise ValueError("Unexpected proof artifact layout")
            with zipped.open("shard-oleans.tar.gz") as payload, tarfile.open(fileobj=payload,mode="r|gz") as archive:
                for item in archive:
                    if not item.isfile():
                        raise ValueError(f"Not a proof file: {item.name}")
                    module = binary_module(item.name)
                    if module in needed:
                        target = ROOT/item.name
                        target.parent.mkdir(parents=True,exist_ok=True)
                        with archive.extractfile(item) as source:
                            if item.name in restored:
                                duplicate=hashlib.sha256()
                                while chunk:=source.read(1024*1024):
                                    duplicate.update(chunk)
                                fingerprint=duplicate.digest()
                                if fingerprint!=restored[item.name]:
                                    raise ValueError(f"Conflicting archived proof {item.name}")
                            else:
                                digest=hashlib.sha256()
                                with target.open("wb") as stream:
                                    while chunk:=source.read(1024*1024):
                                        digest.update(chunk)
                                        stream.write(chunk)
                                restored[item.name]=digest.digest()
    finally:
        path.unlink(missing_ok=True)


def compile_module(module):
    path = source_for(module)
    target=LIB/path.with_suffix(".olean")
    (ROOT/target).parent.mkdir(parents=True,exist_ok=True)
    before=time.monotonic()
    assembly.lake("env","/usr/bin/time","--format=Peak RSS %M KiB","lean",
                  "-DautoImplicit=false","-o",str(target),str(path))
    elapsed=time.monotonic()-before
    print(f"Compiled {module} in {elapsed:.3f}s",flush=True)
    return elapsed


def balanced_groups(modules):
    def weight(module):
        body=ROOT/LIB/source_for(module).with_suffix(".olean")
        return sum(body.with_suffix(suffix).stat().st_size for suffix in SUFFIXES)
    groups=[[] for _ in range(4)]
    loads=[0]*4
    for module in sorted(modules,key=lambda item:(-weight(item),item)):
        lightest=min(range(len(groups)),key=loads.__getitem__)
        groups[lightest].append(module)
        loads[lightest]+=weight(module)
    return groups


def certify(plan, number, output):
    record,module,revised,numeric,support=root_inputs(plan,number)
    source_revision=assembly.git("rev-parse","HEAD")
    product_head=plan["product_head"]
    if assembly.git("rev-parse","HEAD^")!=product_head:
        raise ValueError("This verification commit does not extend the accepted product")
    assembly.lake("build",*(f"+{item}:olean" for item in support))
    restored={}
    needed=numeric-{revised}
    deadline=time.monotonic()+32*60
    with TemporaryDirectory(prefix="flat-writing-proof-") as workspace:
        archive=Path(workspace)/"proof.zip"
        try:
            restore(record["primary"],archive,needed,restored,deadline,attempts=4)
        except ArtifactUnavailable as error:
            if restored:
                raise ValueError("Preferred archive failed during extraction; keep cached inputs isolated") from error
            archive.unlink(missing_ok=True)
            print(f"Using the original main-repository checkpoints: {error}",flush=True)
            for row in record["legacy"]:
                restore(row,archive,needed,restored,deadline,attempts=5)
    required={str((LIB/source_for(item)).with_suffix(suffix).as_posix()) for item in needed for suffix in SUFFIXES}
    if missing:=required-restored.keys():
        raise ValueError(f"Missing {len(missing)} compiled files: {sorted(missing)[:6]}")
    print(f"Restored {len(needed)} unchanged numerical modules",flush=True)
    os.environ.pop("GH_TOKEN",None)
    timings={item:compile_module(item) for item in (revised,module+".Data",module)}
    root_slice=f"batch-g5Flat-root0-{record['root']}"
    checks=verify_task.g6_batch_checks("G6-7",root_slice)
    verify_task.run_lean(verify_task.find_lake(),verify_task.lean_source(checks))
    print(f"#{number}: verified original root path, closed comparison type, and transitive axioms",flush=True)
    numbered_and_glue=numeric|{module+".Data",module}
    for i, shard in enumerate(balanced_groups(numbered_and_glue),1):
        path=output/f"part-{i}"
        write_archive(ROOT,shard,path)
        write_manifest(ROOT,path,verified_head=product_head,source_revision=source_revision,
                       group=f"g6-flat-{record['root']}-writing-{i}",checks=[f"G6-7/{root_slice}"],
                       build_seconds={name:timings[name] for name in shard if name in timings})
        print(f"Part {i}: {len(shard)} compiled modules, {(path/'shard-oleans.tar.gz').stat().st_size} archive bytes",flush=True)


def main():
    parser=ArgumentParser(description=__doc__)
    parser.add_argument("plan",type=Path)
    parser.add_argument("pr",choices=("343","344"))
    parser.add_argument("--check-only",action="store_true")
    parser.add_argument("--out",type=Path)
    args=parser.parse_args()
    plan=json.loads(args.plan.read_text(encoding="utf-8"))
    if args.check_only:
        root_inputs(plan,args.pr)
    else:
        certify(plan,args.pr,args.out)


if __name__=="__main__":
    main()
