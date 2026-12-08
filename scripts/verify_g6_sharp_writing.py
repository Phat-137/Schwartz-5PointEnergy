"""Compile changed G6 sharp certificates in bounded groups, then assemble their roots."""
from argparse import ArgumentParser
import hashlib
from http.client import IncompleteRead
import json
import os
from pathlib import Path
import re
import shutil
import tarfile
from tempfile import TemporaryDirectory
import time
from urllib.error import HTTPError, URLError
from urllib.request import HTTPRedirectHandler, Request, build_opener
import zipfile

import certify_g6_assembly as assembly
from g6.proof_archive import binary_module, source_inputs, write_manifest
from g6.proof_imports import LIB, dependency_order, dependency_reader, source_for, write_archive
import verify_task

ROOT = assembly.ROOT
PREFIX = "FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_"
NUMBERED = re.compile(r"\.(?:Replay|DualBatch)\d+$")
PRODUCT_SUFFIXES = (".olean", ".olean.private", ".olean.server")
SHARED = (
    "FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality",
    "FivePointEnergy.Tasks.G6.GeometryDual.Sharp",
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


def module_tree(root):
    target = PREFIX+root
    reader=dependency_reader(ROOT)
    order=dependency_order(ROOT,[target],reader)
    numeric={module for module in order if NUMBERED.search(module)}
    if any(not module.startswith(target+".") for module in numeric):
        raise ValueError(f"{root}: external numbered certificate imported by the root")
    support=[target+".Base",*SHARED]
    support_deps=set(dependency_order(ROOT,support,reader))
    if support_deps & numeric:
        raise ValueError(f"{root}: normal support build imports a numerical certificate")
    glue=[module for module in order if module.startswith(target) and module not in numeric|support_deps]
    if not glue or glue[-1]!=target or set(glue)-{target,target+".Data",target+".DualReplacement"}:
        raise ValueError(f"{root}: unexpected proof assembly modules {glue}")
    return numeric,support,glue,reader


def check_plan(plan):
    if assembly.git("rev-parse","HEAD^")!=plan["product"] or assembly.git("rev-parse","HEAD^^")!=plan["base"]:
        raise ValueError("The verification branch does not contain the two reviewed proof revisions")
    changed=set(assembly.git("diff","--name-only",plan["base"],plan["product"],"--","*.lean").splitlines())
    listed=[module for group in plan["groups"].values() for module in group["modules"]]
    if len(listed)!=48 or len(listed)!=len(set(listed)) or changed!={source_for(x).as_posix() for x in listed}:
        raise ValueError("The groups must cover exactly the changed numerical modules")
    if set(plan["roots"])!={"0133120"}:
        raise ValueError("Expected the reviewed sharp root")
    for root in plan["roots"]:
        numeric,_,glue,reader=module_tree(root)
        selected={module for module in listed if module.startswith(PREFIX+root+".")}
        if len(numeric-selected)!=322 or len(glue)!=2:
            raise ValueError(f"{root}: unexpected set of archived proofs or assembly modules")
        if not selected <= numeric or any(not module.startswith(PREFIX+root+".DualBatch") for module in selected):
            raise ValueError(f"{root}: the plan names an unregistered numbered fragment")
        # Each changed file can be built after shared support.  Old proofs can
        # be imported with their old artifacts without rechecking their bodies.
        for module in selected:
            if numeric & set(reader(module)):
                raise ValueError(f"{module} imports other numbered proof modules")
        if selected & set(dependency_order(ROOT,sorted(numeric-selected),reader)):
            raise ValueError(f"{root}: an existing proof would need a changed fragment")
        print(root,f"{len(selected)} changed, {len(numeric)-len(selected)} previously verified numbered modules, {len(glue)} assembly modules",flush=True)
    print("Validated exact groups and compiler dependency gates",flush=True)


def compile_one(module):
    source=source_for(module)
    dest=LIB/source.with_suffix(".olean")
    (ROOT/dest).parent.mkdir(parents=True,exist_ok=True)
    start=time.monotonic()
    assembly.lake("env","/usr/bin/time","--format=Peak RSS %M KiB","lean","-DautoImplicit=false","-o",str(dest),str(source))
    elapsed=round(time.monotonic()-start,3)
    print(f"{module}: compiled in {elapsed:.3f}s",flush=True)
    return elapsed


def manifest_archive(plan, path, modules, group, checks, timings):
    write_archive(ROOT, modules, path)
    write_manifest(ROOT,path,verified_head=plan["product"],source_revision=assembly.git("rev-parse","HEAD"),
                   group=group,checks=checks,build_seconds=timings)


def new_group(plan, group_id, output):
    item=plan["groups"][group_id]
    if item["estimated_minutes"]>45:
        raise ValueError(f"{group_id}: unsupported estimate")
    print(f"{group_id}: historical module sum {item['old_seconds']} s, estimated {item['estimated_minutes']} min",flush=True)
    _,support,_,_=module_tree(item["root"])
    assembly.lake("build",*(f"+{target}:olean" for target in support))
    timings={module:compile_one(module) for module in item["modules"]}
    manifest_archive(plan,output,timings,group_id,[],timings)


def restore_tar(raw, manifest, wanted, restored):
    if manifest.get("schema")!=1 or not re.fullmatch(r"[0-9a-f]{40}",manifest.get("verified_head","")):
        raise ValueError("The artifact has no verification manifest")
    products=manifest["products"]
    selection={name for name in products if binary_module(name) in wanted}
    candidate_modules={binary_module(name) for name in selection if name.endswith(".olean")}
    for file,fingerprint in source_inputs(ROOT,candidate_modules).items():
        if manifest["inputs"].get(file)!=fingerprint:
            raise ValueError(f"The compiled source input differs from this proof: {file}")
    members=set()
    with tarfile.open(fileobj=raw, mode="r|gz") as archive:
        for entry in archive:
            name=entry.name
            if not entry.isfile() or name not in products or name in members:
                raise ValueError(f"Unexpected compiled proof path {name}")
            members.add(name)
            if name not in selection:
                continue
            dest=ROOT/name
            if name in restored:
                raise ValueError(f"Multiple archives for selected proof member {name}")
            dest.parent.mkdir(parents=True,exist_ok=True)
            digest=hashlib.sha256()
            with archive.extractfile(entry) as source,dest.open("wb") as body:
                while chunk:=source.read(1024*1024):
                    digest.update(chunk)
                    body.write(chunk)
            if digest.hexdigest()!=products[name]:
                raise ValueError(f"Compiled proof hash mismatch: {name}")
            restored.add(name)
    if members!=products.keys():
        raise ValueError("The verified manifest does not describe the tar archive")
    return candidate_modules


def restore_old(plan, root, wanted, restored):
    deadline=time.monotonic()+35*60
    remaining=set(wanted)
    with TemporaryDirectory(prefix="g6-sharp-writing-old-") as workspace:
        package=Path(workspace)/"proof.zip"
        for row in plan["roots"][root]["old_archives"]:
            if not remaining:
                break
            download(row,package,deadline,attempts=7)
            try:
                with zipfile.ZipFile(package) as zipped:
                    want={"shard-manifest.json","shard-oleans.tar.gz"}
                    if len(zipped.namelist())!=2 or set(zipped.namelist())!=want:
                        raise ValueError(f"The old archive lacks the verified manifest: {row['name']}")
                    manifest=json.loads(zipped.read("shard-manifest.json"))
                    with zipped.open("shard-oleans.tar.gz") as payload:
                        remaining-=restore_tar(payload,manifest,remaining,restored)
            finally:
                package.unlink(missing_ok=True)
    if remaining:
        raise ValueError(f"Missing {len(remaining)} unchanged proofs: {sorted(remaining)[:4]}")


def restore_new(plan, root, artifacts, restored):
    for group_id,group in plan["groups"].items():
        if group["root"]!=root:
            continue
        directory=artifacts/f"g6-sharp-writing-{group_id}"
        manifest=json.loads((directory/"shard-manifest.json").read_text(encoding="utf-8"))
        if manifest["verified_head"]!=plan["product"] or manifest["group"]!=group_id:
            raise ValueError(f"Unexpected proof group source: {group_id}")
        expected=set(group["modules"])
        with (directory/"shard-oleans.tar.gz").open("rb") as payload:
            got=restore_tar(payload,manifest,expected,restored)
        if got!=expected:
            raise ValueError(f"Missing {len(expected-got)} newly compiled modules in {group_id}")


def assemble_root(plan, root, artifacts, output):
    numeric,support,glue,_=module_tree(root)
    selected={module for group in plan["groups"].values() if group["root"]==root for module in group["modules"]}
    old=numeric-selected
    assembly.lake("build",*(f"+{target}:olean" for target in support))
    restored=set()
    restore_old(plan,root,old,restored)
    restore_new(plan,root,artifacts,restored)
    for module in numeric:
        name=LIB/source_for(module)
        if {name.with_suffix(suffix).as_posix() for suffix in PRODUCT_SUFFIXES} - restored:
            raise ValueError(f"Incomplete numerical proof product: {module}")
    print(f"{root}: restored {len(old)} unchanged and {len(selected)} newly verified numerical modules",flush=True)
    os.environ.pop("GH_TOKEN",None)
    timings={module:compile_one(module) for module in glue}
    slice_id=f"batch-g10Sharp-root0-{root}"
    checks=verify_task.g6_batch_checks("G6-9",slice_id)
    verify_task.run_lean(verify_task.find_lake(),verify_task.lean_source(checks))
    manifest_archive(plan,output,numeric | set(glue),f"{root}-root",[f"G6-9/{slice_id}"],timings)
    print(f"{root}: verified the closed path coverage, exact theorem type and transitive axioms",flush=True)


def main():
    parser=ArgumentParser(description=__doc__)
    parser.add_argument("plan",type=Path)
    parser.add_argument("command",choices=("check","compile","assemble"))
    parser.add_argument("--group")
    parser.add_argument("--root")
    parser.add_argument("--artifacts",type=Path)
    parser.add_argument("--output",type=Path)
    args=parser.parse_args()
    plan=json.loads(args.plan.read_text(encoding="utf-8"))
    if args.command=="check":
        check_plan(plan)
        print("groups="+json.dumps({"include":[{"group":key} for key in plan["groups"]]}))
    elif args.command=="compile":
        new_group(plan,args.group,args.output)
    else:
        assemble_root(plan,args.root,args.artifacts,args.output)


if __name__=="__main__":
    main()
