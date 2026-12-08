"""Check the three #339 replacements and import the remaining certified modules."""
from argparse import ArgumentParser
import json
import os
from pathlib import Path
import re
import subprocess
import tarfile
import time
from urllib.error import HTTPError, URLError
from urllib.request import Request, urlopen

import certify_g6_assembly as assembly
import verify_task

REPOSITORY = "qq290637843/Schwartz-5PointEnergy"
ARTIFACT_RUN = 47987380330
ARTIFACT_HEAD = "da9acfe921e3aa6b2a3c4700ecdeffc7be344839"
ARTIFACT_NAME = "shard-g10Sharp-batch-118"
STEM = "g10Sharp_root0_1023120"
MODULE = assembly.BATCH + STEM
PATH = Path(*MODULE.split("."))
ROOT = assembly.ROOT
LIB = Path(".lake/build/lib/lean")
WITNESSES = {78, 79, 80}
REPLAY = re.compile(r"Replay\d+$")
DROPS = {"Replay037","Replay038","Replay068","Replay127"}


def check_sources():
    files = (ROOT / PATH).glob("*.lean")
    sources = {f.stem for f in files}
    old = {f"DualBatch{i:03}" for i in range(78)} | {"DualReplacement"} | {n for n in sources if REPLAY.fullmatch(n)}
    if len(old) != 137 or len(sources & DROPS) or not old <= sources:
        raise ValueError(f"Unexpected accepted Replay or Dual modules: {len(old)}")
    expected_paths = [f"{PATH.as_posix()}/{n}.lean" for n in sorted(old)]
    special = ("lean-toolchain","lakefile.toml","lake-manifest.json","scripts/verify_task.py")
    support = assembly.dependency_order([MODULE+".Base","Verification.AxiomAudit","FivePointEnergy.Tasks.G6.GeometryDual.Sharp"])
    support_paths = [assembly.source_for(n).as_posix() for n in support]
    def source_tree(revision):
        raw = subprocess.check_output(["git","ls-tree","-rz",revision],cwd=ROOT).decode("utf-8")
        return {row.split("\t",1)[1]: row.split("\t",1)[0].split()[2] for row in raw.split("\0") if row}

    producer, current = map(source_tree,(ARTIFACT_HEAD,"HEAD"))
    for path in sorted(set(expected_paths + list(special) + support_paths)):
        if not producer.get(path) or producer[path] != current.get(path):
            raise ValueError(f"Current source does not match the retained artifact: {path}")
    dropped = assembly.git("diff","--name-only","--diff-filter=D",ARTIFACT_HEAD,"HEAD","--",PATH.as_posix()).splitlines()
    if {Path(p).stem for p in dropped} != DROPS:
        raise ValueError(f"Unexpected discarded Replay modules: {dropped}")
    roster = json.loads((ROOT / PATH.with_suffix(".json")).read_text(encoding="utf-8"))
    assert roster == {"kind":"energy","paths":["1023120"],"leaf_counts":[13767]}
    print(f"Checked {len(old)} exact numerical module sources, Lean inputs, and root roster",flush=True)


def download_json(path):
    url = f"https://api.github.com/repos/{REPOSITORY}/{path}"
    token=os.environ.get("GH_TOKEN")
    headers={"Accept":"application/vnd.github+json","Cache-Control":"no-cache"}
    if token:
        try:
            with urlopen(Request(url,headers=headers|{"Authorization":f"Bearer {token}"}),timeout=30) as response:
                return json.load(response)
        except HTTPError as error:
            if error.code not in (401,403,404):
                raise
    with urlopen(Request(url,headers=headers),timeout=30) as response:
        return json.load(response)


def wait_for_artifact():
    run=download_json(f"actions/runs/{ARTIFACT_RUN}")
    if run["head_sha"] != ARTIFACT_HEAD or run["head_branch"] != "ci/verify-g6-9-with-334":
        raise ValueError("The artifact-producing run is not on the reviewed fork commit")
    began=time.monotonic()
    while True:
        try:
            page=1
            while True:
                records=download_json(f"actions/runs/{ARTIFACT_RUN}/artifacts?per_page=100&page={page}")["artifacts"]
                candidates=[r for r in records if r["name"]==ARTIFACT_NAME and not r["expired"]]
                if candidates:
                    if len(candidates)!=1 or not candidates[0]["digest"].startswith("sha256:"):
                        raise ValueError("There must be one uniquely identified artifact with a digest")
                    row=candidates[0]
                    print(f"Using artifact {row['id']} {row['digest']} ({row['size_in_bytes']} bytes)",flush=True)
                    return [row["id"],row["digest"],row["name"]]
                if len(records) < 100:
                    break
                page+=1
        except (TimeoutError,URLError) as error:
            if isinstance(error,HTTPError) and error.code not in (429,500,502,503,504):
                raise
            print(f"Temporary GitHub API error: {type(error).__name__}",flush=True)
        if time.monotonic()-began >= 40*60:
            raise TimeoutError(f"The upstream verified artifact is still unavailable: {ARTIFACT_NAME}")
        print(f"Waiting for artifact {ARTIFACT_NAME} from run {ARTIFACT_RUN}",flush=True)
        time.sleep(60)


def lake_support():
    assembly.lake("build",f"+{MODULE}.Base:olean",
                  "+FivePointEnergy.Tasks.G6.GeometryDual.Sharp:olean",
                  "+Verification.AxiomAudit:olean")


def compile_module(path):
    binary=LIB/path.with_suffix(".olean")
    (ROOT/binary).parent.mkdir(parents=True,exist_ok=True)
    start=time.monotonic()
    assembly.lake("env","/usr/bin/time","--format=Peak RSS %M KiB",
                  "lean","-DautoImplicit=false","-o",str(binary),str(path))
    print(f"{path}: compiled in {time.monotonic()-start:.2f}s",flush=True)
    return binary


def verify_witness(number,output):
    lake_support()
    result=compile_module(PATH/f"DualBatch{number:03}.lean")
    decl=f"{MODULE}.DualReplacement.cert{number}"
    verify_task.run_lean(verify_task.find_lake(),f"import {MODULE}.DualBatch{number:03}\nimport Verification.AxiomAudit\n#audit_axioms {decl}\n")
    output.mkdir(parents=True,exist_ok=True)
    with tarfile.open(output/"witness-olean.tar.gz","w:gz",compresslevel=3) as archive:
        for suffix in ("",".private",".server"):
            file=result.with_name(result.name+suffix)
            if (ROOT/file).is_file():
                archive.add(ROOT/file,arcname=file.as_posix())


def restore_witness(number,path):
    name=(LIB/PATH/f"DualBatch{number:03}.olean").as_posix()
    expected={name+suffix for suffix in ("",".private",".server")}
    with tarfile.open(path,"r:gz") as archive:
        files=archive.getmembers()
        if {m.name for m in files} != expected or len(files)!=3 or not all(m.isfile() for m in files):
            raise ValueError(f"Invalid witness artifact for certificate {number}")
        for item in files:
            target=ROOT/item.name
            target.parent.mkdir(parents=True,exist_ok=True)
            target.write_bytes(archive.extractfile(item).read())


def certify(witnesses):
    artifact=wait_for_artifact()
    lake_support()
    sources={p.stem for p in (ROOT/PATH).glob("Replay*.lean")}
    old={f"DualBatch{i:03}" for i in range(78)}|{"DualReplacement"}|sources
    needed={MODULE+"."+name for name in old}
    for attempt in range(4):
        try:
            restored=assembly.restore({"repository":REPOSITORY,"artifacts":[artifact]},needed)
            break
        except (TimeoutError,URLError) as error:
            if (isinstance(error,HTTPError) and error.code not in (429,502,503,504)) or attempt==3:
                raise
            print(f"Retrying the pinned upstream archive ({type(error).__name__})",flush=True)
            time.sleep(20*(attempt+1))
    if restored != needed or len(restored)!=137:
        raise ValueError(f"The accepted archive is missing modules: {sorted(needed-restored)}")
    for i in sorted(WITNESSES):
        restore_witness(i,witnesses/f"g6-sharp-1023120-witness-{i}"/"witness-olean.tar.gz")
    print("Restored 58 original Replay modules, 79 existing dual modules, and three new witnesses",flush=True)
    compile_module(PATH/"Data.lean")
    compile_module(PATH.with_suffix(".lean"))
    checks=verify_task.g6_batch_checks("G6-9","batch-g10Sharp-root0-1023120")
    verify_task.run_lean(verify_task.find_lake(),verify_task.lean_source(checks))
    print("G6-9 1023120: verified original root path, closed comparison type, and transitive axioms",flush=True)


def main():
    parser=ArgumentParser(description=__doc__)
    parser.add_argument("action",choices=("check-sources","witness","certify"))
    parser.add_argument("--index",type=int,choices=sorted(WITNESSES))
    parser.add_argument("--artifacts",type=Path)
    args=parser.parse_args()
    if args.action=="check-sources":
        check_sources()
    elif args.action=="witness":
        verify_witness(args.index,args.artifacts)
    else:
        certify(args.artifacts)


if __name__=="__main__":
    main()
