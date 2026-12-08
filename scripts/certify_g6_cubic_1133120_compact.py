"""Replay the new cubic 1133120 witnesses in bounded groups, then audit the root."""
from argparse import ArgumentParser
import hashlib
import io
import json
import os
from pathlib import Path
import re
import subprocess
import time
import zipfile
from urllib.error import HTTPError, URLError

import certify_g6_assembly as assembly
from g6.proof_archive import tar_members, verify_archive, write_manifest
from g6.proof_imports import dependency_order, dependency_reader, guarded_modules, write_archive
import verify_task

ROOT = assembly.ROOT
MODULE = assembly.BATCH + "g3_root0_1133120"
SOURCE = Path(*MODULE.split("."))
LIB = Path(".lake/build/lib/lean")
OUTPUT_NAME = "shard-oleans.tar.gz"
ORIGINAL = re.compile(rf"^public import {re.escape(MODULE)}\.Replay\d+\n",re.M)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def read_plan(file):
    plan=json.loads(file.read_text(encoding="utf-8"))
    replay=[module for archive in plan["archives"] for module in archive["modules"]]
    if len(replay)!=275 or set(replay)!=set(plan["normalizedReplaySource"]):
        raise ValueError("The approved archives must cover each retained Replay module exactly once")
    ids=[i for group in plan["groups"] for i in group]
    if len(ids)!=42 or set(ids)!=set(range(42)) or any(len(group)!=7 for group in plan["groups"]) or plan["leafCounts"]!=[46511]:
        raise ValueError("Unexpected compact root plan")
    return plan


def check_sources(plan):
    source=plan["sourceHead"]
    actual={p.stem:p for p in (ROOT/SOURCE).glob("Replay*.lean")}
    if actual.keys()!=plan["normalizedReplaySource"].keys():
        raise ValueError("Unexpected set of retained Replay modules")
    query="".join(f"{source}:{path.relative_to(ROOT).as_posix()}\n" for path in actual.values())
    data=subprocess.check_output(["git","cat-file","--batch"],input=query.encode(),cwd=ROOT)
    blobs=io.BytesIO(data)
    for name,path in actual.items():
        fields=blobs.readline().split()
        if len(fields)!=3 or fields[1]!=b"blob":
            raise ValueError(f"Missing accepted replay source: {name}")
        old=blobs.read(int(fields[2])).decode("utf-8-sig").replace("\r\n","\n")
        content=path.read_text(encoding="utf-8")
        if (blobs.read(1)!=b"\n" or sha(content.encode())!=plan["normalizedReplaySource"][name]
                or ORIGINAL.sub("",old)!=content or ORIGINAL.search(content)):
            raise ValueError(f"Independent approved replay source changed: {name}")

    for witness in plan["witnesses"]:
        path=ROOT/SOURCE/(witness["module"]+".lean")
        if sha(path.read_text(encoding="utf-8").encode())!=witness["sourceDigest"]:
            raise ValueError(f"Witness source digest changed: {witness['module']}")
    old_proofs={f"{MODULE}.{name}" for name in actual}
    reader=dependency_reader(ROOT)
    archived_inputs=set(dependency_order(ROOT,sorted(old_proofs),reader))-old_proofs
    inputs=sorted(assembly.source_for(module).as_posix() for module in archived_inputs)
    inputs += ["lean-toolchain","lakefile.toml","lake-manifest.json"]
    for start in range(0,len(inputs),100):
        changed=assembly.git("diff","--name-only",source,"HEAD","--",*inputs[start:start+100])
        for path in changed.splitlines():
            blobs=[assembly.git("rev-parse",f"{revision}:{path}") for revision in (source,"HEAD")]
            if blobs!=plan["approvedSupportChanges"].get(path):
                raise ValueError(f"Archived proof input changed: {path}")
            print(f"Restored the accepted proof across an opaque theorem refactor in {path}",flush=True)
    targets,order=support_plan(plan)
    print(f"Source audit: {len(old_proofs)} archived Replay modules, {len(inputs)} unchanged inputs, "
          f"{len(plan['witnesses'])} new witnesses, {len(targets)} shared support targets",flush=True)


def support_plan(plan):
    retired={f"{MODULE}.{name}" for name in plan["normalizedReplaySource"]}
    new={f"{MODULE}.{row['module']}" for row in plan["witnesses"]}
    numeric=retired | new
    glue={MODULE+".Data",MODULE}
    reader=dependency_reader(ROOT)
    order=dependency_order(ROOT,[MODULE,"Verification.AxiomAudit"],reader)
    actual_numeric={module for module in order if re.search(r"\.(?:Replay|DualBatch)\d+$",module)}
    if numeric!=actual_numeric or not glue<=set(order):
        raise ValueError("The planned proofs must match the exact root import closure")
    if any(numeric & set(reader(module)) for module in numeric):
        raise ValueError("An independently archived proof still imports another numerical module")
    support=[module for module in order if module not in numeric | glue]
    nested={target for module in support for target in reader(module)}
    if nested & (numeric | glue) or guarded_modules(ROOT,support):
        raise ValueError("Shared support depends on a numerical proof")
    targets=sorted(set(support)-nested)
    if set(dependency_order(ROOT,targets,reader))!=set(support):
        raise ValueError("Shared support does not cover the dependency closure")
    return targets,order


def support(plan):
    targets,_=support_plan(plan)
    assembly.lake("build",*(f"+{module}:olean" for module in targets))


def compile_one(module):
    source=assembly.source_for(module)
    binary=LIB/source.with_suffix(".olean")
    (ROOT/binary).parent.mkdir(parents=True,exist_ok=True)
    start=time.monotonic()
    assembly.lake("env","/usr/bin/time","--format=Peak RSS %M KiB",
                  "lean","-DautoImplicit=false","-o",str(binary),str(source))
    print(f"{source}: compiled in {time.monotonic()-start:.2f}s",flush=True)


def install(name, data):
    path=ROOT/name
    path.parent.mkdir(parents=True,exist_ok=True)
    if path.is_file() and path.read_bytes()!=data:
        raise ValueError(f"Conflicting checked proof at {name}")
    path.write_bytes(data)


def download(entry):
    for attempt in range(7):
        try:
            return assembly.download_artifact(entry["repository"],(entry["id"],entry["digest"],entry["name"]))
        except (TimeoutError,URLError) as error:
            if attempt==6 or isinstance(error,HTTPError) and error.code not in (429,500,502,503,504):
                raise
            delay=min(60,3*2**attempt)
            print(f"{entry['name']}: retry in {delay}s",flush=True)
            time.sleep(delay)


def install_proof_members(contents, expected):
    required={
        (LIB/Path(*module.split("."))).as_posix()+".olean"+suffix
        for module in expected for suffix in ("",".private",".server")
    }
    if set(contents)!=required:
        raise ValueError(f"Incomplete compiled proof set: {sorted(required-set(contents))[:4]}")
    for name,data in contents.items():
        install(name,data)


def restore_legacy(entry):
    available={f"{MODULE}.{name}" for name in entry["originalModules"]}
    expected={f"{MODULE}.{name}" for name in entry["modules"]}
    with zipfile.ZipFile(io.BytesIO(download(entry))) as zipped:
        if zipped.namelist()!=["cloud-replay.tar.gz"]:
            raise ValueError(f"Unexpected legacy artifact layout: {entry['name']}")
        with zipped.open("cloud-replay.tar.gz") as payload:
            contents={}
            for name,module,data in tar_members(payload):
                if module not in available:
                    raise ValueError(f"Unexpected legacy compiled member: {name}")
                if module in expected:
                    contents[name]=data
    install_proof_members(contents,expected)


def accept(plan, incoming, output):
    support(plan)
    for entry in plan["archives"]:
        restore_legacy(entry)
    for group_id, group in enumerate(plan["groups"]):
        expected={f"{MODULE}.DualBatch{i:03d}" for i in group}
        directory=incoming/f"g6-cubic-1133120-witnesses-{group_id}"
        manifest=json.loads((directory/"shard-manifest.json").read_text(encoding="utf-8"))
        if manifest["verified_head"]!=plan["proofHead"] or manifest["group"]!=f"cubic-1133120-{group_id}":
            raise ValueError(f"Incorrect witness artifact provenance: {group_id}")
        package=io.BytesIO()
        with zipfile.ZipFile(package,"w") as zipped:
            for name in ("shard-manifest.json",OUTPUT_NAME):
                zipped.write(directory/name,name)
        install_proof_members(verify_archive(package.getbuffer(),ROOT,expected),expected)
    print("Restored 275 accepted Replay modules and 42 new witnesses",flush=True)
    os.environ.pop("GH_TOKEN",None)
    compile_one(MODULE+".Data")
    compile_one(MODULE)
    check="batch-g3-root0-1133120"
    checks=verify_task.g6_batch_checks("G6-N",check)
    verify_task.run_lean(verify_task.find_lake(),verify_task.lean_source(checks))
    print("Verified all ancestor substitutions, the closed root type, and its transitive axioms",flush=True)
    _,order=support_plan(plan)
    exports=[module for module in order if module==MODULE or module.startswith(MODULE+".")]
    write_archive(ROOT,exports,output)
    write_manifest(ROOT,output,verified_head=plan["proofHead"],source_revision=assembly.git("rev-parse","HEAD"),
                   group="g6-cubic-1133120",checks=[f"G6-N/{check}"])


def main():
    p=ArgumentParser(description=__doc__)
    p.add_argument("plan",type=Path)
    p.add_argument("mode",choices=("check-sources","witnesses","certify"))
    p.add_argument("--group",type=int,choices=range(6))
    p.add_argument("--artifacts",type=Path)
    p.add_argument("--output",type=Path)
    args=p.parse_args()
    plan=read_plan(args.plan)
    if args.mode=="check-sources":
        check_sources(plan)
    elif args.mode=="witnesses":
        support(plan)
        modules=[f"{MODULE}.DualBatch{i:03d}" for i in plan["groups"][args.group]]
        for module in modules:
            compile_one(module)
        write_archive(ROOT,modules,args.output)
        write_manifest(ROOT,args.output,verified_head=plan["proofHead"],source_revision=assembly.git("rev-parse","HEAD"),
                       group=f"cubic-1133120-{args.group}",checks=[])
    else:
        accept(plan,args.artifacts,args.output)


if __name__=="__main__":
    main()
