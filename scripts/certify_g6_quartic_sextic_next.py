"""Validate relocated G6 root proofs with restore, witness and assembly jobs."""
from argparse import ArgumentParser
import hashlib
import io
import json
import os
from pathlib import Path
import re
import subprocess
import time
from urllib.error import HTTPError, URLError

import certify_g6_assembly as assembly
from g6.proof_archive import tar_members, verify_archive, write_manifest
from g6.proof_imports import dependency_order, write_archive
import verify_task

ROOT = assembly.ROOT
LIB = Path(".lake/build/lib/lean")
OUTPUT_NAME = "shard-oleans.tar.gz"


def sha(data):
    return hashlib.sha256(data).hexdigest()


def read_plan(file, key):
    plan=json.loads(file.read_text(encoding="utf-8"))[key]
    replay=[module for archive in plan["archives"] for module in archive["modules"]]
    if len(replay)!=len(plan["normalizedReplaySource"]) or set(replay)!=set(plan["normalizedReplaySource"]):
        raise ValueError("The approved archives must cover each retained Replay module exactly once")
    ids=[i for group in plan["groups"] for i in group]
    if not plan["witnesses"] or len(ids) != len(plan["witnesses"]) or set(ids) != set(range(len(ids))):
        raise ValueError("Unexpected compact root plan")
    return plan


def module_name(plan):
    return assembly.BATCH + f"{plan['potential']}_root0_{plan['root']}"

def chosen_checker(plan):
    return ("FivePointEnergy.Tasks.G6.QuarticShapeReplay" if plan["potential"]=="g4"
            else "FivePointEnergy.Tasks.G6.SexticMaskedReplay")

def check_sources(plan):
    module=module_name(plan)
    folder=Path(*module.split("."))
    replay_import=re.compile(rf"^(?:public |private )?import {re.escape(module)}\.Replay\d+\n",re.M)
    source=plan["sourceHead"]
    actual={p.stem:p for p in (ROOT/folder).glob("Replay*.lean")}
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
                or replay_import.sub("",old)!=content or replay_import.search(content)):
            raise ValueError(f"Independent approved replay source changed: {name}")

    for witness in plan["witnesses"]:
        path=ROOT/folder/(witness["module"]+".lean")
        if sha(path.read_text(encoding="utf-8").encode())!=witness["sourceDigest"]:
            raise ValueError(f"Witness source digest changed: {witness['module']}")
    dependencies=assembly.dependency_order([module+".Base", chosen_checker(plan)])
    inputs=[assembly.source_for(m).as_posix() for m in dependencies]
    inputs += ["lean-toolchain","lakefile.toml","lake-manifest.json","Verification/AxiomAudit.lean"]
    for start in range(0,len(inputs),100):
        changed=assembly.git("diff","--name-only",source,"HEAD","--",*inputs[start:start+100])
        for path in changed.splitlines():
            blobs=[assembly.git("rev-parse",f"{rev}:{path}") for rev in (source,"HEAD")]
            if blobs!=plan["approvedSupportChanges"].get(path):
                raise ValueError(f"Unapproved change to shared replay input: {path}")
            print(f"Reused the approved opaque theorem change to {path}",flush=True)
    numerical={f"{module}.{name}" for name in actual}
    numerical.update(f"{module}.{entry['module']}" for entry in plan["witnesses"])
    prepared=set(dependency_order(ROOT,support_targets(plan)))
    missing=set(dependency_order(ROOT,sorted(numerical)))-prepared-numerical
    if missing or prepared & numerical:
        raise ValueError(f"Invalid shared support closure: missing {sorted(missing)}, "
                         f"would rebuild archived modules {sorted(prepared & numerical)}")
    print(f"Matched {len(actual)} archived Replay modules and {len(plan['witnesses'])} new witnesses",flush=True)


def support_targets(plan):
    return [module_name(plan) + ".Base", chosen_checker(plan),
            "FivePointEnergy.Tasks.G6.GeometryDual.PowerIntervals",
            "FivePointEnergy.Tasks.G6.GeometryDual.SparseRows",
            "FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality", "Verification.AxiomAudit"]


def support(plan):
    assembly.lake("build", *(f"+{module}:olean" for module in support_targets(plan)))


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


def preserve(plan, output):
    root_module=module_name(plan)
    for archive in plan["archives"]:
        expected={f"{root_module}.{name}" for name in archive["modules"]}
        contents=verify_archive(download(archive),ROOT,expected,allow_legacy=True)
        for module in expected:
            stem=LIB/Path(*module.split("."))
            if any(stem.as_posix()+".olean"+suffix not in contents for suffix in ("",".private",".server")):
                raise ValueError(f"Accepted archive missing compiled files for {module}")
        for name, data in contents.items():
            install(name,data)
    replay={f"{root_module}.{name}" for name in plan["normalizedReplaySource"]}
    write_archive(ROOT,replay,output)
    head=plan["proofHead"]
    write_manifest(ROOT,output,verified_head=head,source_revision=head,
                   group=f"restored-{plan['potential']}-{plan['root']}", checks=[])
    print(f"Preserved {len(replay)} archived proof modules with zero recompiles",flush=True)


def restore_staged(path, wanted):
    found=set()
    with path.open("rb") as payload:
        for name,module,data in tar_members(payload):
            if module not in wanted:
                raise ValueError(f"Unexpected compiled proof {module}")
            install(name,data)
            if name.endswith(".olean"):
                found.add(module)
    if found!=wanted:
        raise ValueError(f"Missing compiled proofs: {sorted(wanted-found)[:10]}")


def accept(plan, incoming, output):
    module=module_name(plan)
    name=f"{plan['potential']}-{plan['root']}"
    replay={f"{module}.{item}" for item in plan["normalizedReplaySource"]}
    support(plan)
    restore_staged(incoming/f"g6-next-{name}-archive"/OUTPUT_NAME,replay)
    for i, group in enumerate(plan["groups"]):
        wanted={f"{module}.DualBatch{j:03d}" for j in group}
        restore_staged(incoming/f"g6-next-{name}-witness-{i}"/OUTPUT_NAME,wanted)
    print(f"Restored {len(replay)} accepted old proofs and {len(plan['witnesses'])} new witnesses",flush=True)
    compile_one(module+".Data")
    compile_one(module)
    task="G6-6" if plan["potential"]=="g4" else "G6-8"
    check=f"batch-{plan['potential']}-root0-{plan['root']}"
    checks=verify_task.g6_batch_checks(task,check)
    verify_task.run_lean(verify_task.find_lake(),verify_task.lean_source(checks))
    exports=[target for target in assembly.dependency_order([module])
             if target==module or target.startswith(module+".")]
    write_archive(ROOT,exports,output)
    head=plan["proofHead"]
    write_manifest(ROOT,output,verified_head=head,source_revision=head,
                   group=f"g6-next-{name}",checks=[f"{task}/{check}"])


def main():
    p=ArgumentParser(description=__doc__)
    p.add_argument("plan",type=Path)
    p.add_argument("key")
    p.add_argument("mode",choices=("check-sources","preserve","witnesses","certify"))
    p.add_argument("--group",type=int,choices=range(3))
    p.add_argument("--artifacts",type=Path)
    p.add_argument("--output",type=Path)
    args=p.parse_args()
    plan=read_plan(args.plan,args.key)
    if args.mode=="check-sources":
        check_sources(plan)
    elif args.mode=="preserve":
        preserve(plan,args.output)
    elif args.mode=="witnesses":
        support(plan)
        module=module_name(plan)
        modules=[f"{module}.DualBatch{i:03d}" for i in plan["groups"][args.group]]
        for target in modules:
            compile_one(target)
        write_archive(ROOT,modules,args.output)
    else:
        accept(plan,args.artifacts,args.output)


if __name__=="__main__":
    main()
