"""Replay the new sextic 0023120 witnesses in bounded groups, then audit the root."""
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
MODULE = assembly.BATCH + "g6_root0_0023120"
SOURCE = Path(*MODULE.split("."))
LIB = Path(".lake/build/lib/lean")
OUTPUT_NAME = "shard-oleans.tar.gz"
ORIGINAL = re.compile(rf"^(?:public |private )?import {re.escape(MODULE)}\.Replay\d+\n",re.M)


def sha(data):
    return hashlib.sha256(data).hexdigest()


def read_plan(file):
    plan=json.loads(file.read_text(encoding="utf-8"))
    replay=[module for archive in plan["archives"] for module in archive["modules"]]
    if len(replay)!=141 or set(replay)!=set(plan["normalizedReplaySource"]):
        raise ValueError("The approved archives must cover each retained Replay module exactly once")
    ids=[i for group in plan["groups"] for i in group]
    if len(ids)!=36 or set(ids)!=set(range(36)) or plan["leafCounts"]!=[22985]:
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
    dependencies=assembly.dependency_order([MODULE+".Base","FivePointEnergy.Tasks.G6.SexticMaskedReplay"])
    inputs=[assembly.source_for(m).as_posix() for m in dependencies]
    inputs += ["lean-toolchain","lakefile.toml","lake-manifest.json","Verification/AxiomAudit.lean"]
    for start in range(0,len(inputs),100):
        changed=assembly.git("diff","--name-only",source,"HEAD","--",*inputs[start:start+100])
        for path in changed.splitlines():
            blobs=[assembly.git("rev-parse",f"{rev}:{path}") for rev in (source,"HEAD")]
            if blobs!=plan["approvedSupportChanges"].get(path):
                raise ValueError(f"Unapproved change to shared replay input: {path}")
            print(f"Reused the approved opaque theorem change to {path}",flush=True)
    numerical={f"{MODULE}.{name}" for name in actual}
    numerical.update(f"{MODULE}.{entry['module']}" for entry in plan["witnesses"])
    prepared=set(dependency_order(ROOT,support_targets()))
    missing=set(dependency_order(ROOT,sorted(numerical)))-prepared-numerical
    if missing or prepared & numerical:
        raise ValueError(f"Invalid shared support closure: missing {sorted(missing)}, "
                         f"would rebuild archived modules {sorted(prepared & numerical)}")
    print("After source comparison: 141 archived Replay modules and 36 new witnesses",flush=True)


def support_targets():
    return [MODULE + ".Base", "FivePointEnergy.Tasks.G6.SexticMaskedReplay",
            "FivePointEnergy.Tasks.G6.GeometryDual.PowerIntervals",
            "FivePointEnergy.Tasks.G6.GeometryDual.SparseRows",
            "FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality", "Verification.AxiomAudit"]


def support():
    assembly.lake("build", *(f"+{module}:olean" for module in support_targets()))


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


def accept(plan, incoming, output):
    support()
    for archive in plan["archives"]:
        expected={f"{MODULE}.{module}" for module in archive["modules"]}
        contents=verify_archive(download(archive),ROOT,expected,allow_legacy=True)
        for module in expected:
            stem=LIB/Path(*module.split("."))
            if any(stem.as_posix()+".olean"+suffix not in contents for suffix in ("",".private",".server")):
                raise ValueError(f"Accepted archive missing compiled files for {module}")
        for name, data in contents.items():
            install(name,data)
    for id,group in enumerate(plan["groups"]):
        names={f"{MODULE}.DualBatch{i:03d}" for i in group}
        found=set()
        with (incoming/f"g6-sextic-0023120-witnesses-{id}"/OUTPUT_NAME).open("rb") as payload:
            for name,module,data in tar_members(payload):
                if module not in names:
                    raise ValueError(f"Unexpected replacement witness in group {id}: {module}")
                install(name,data)
                if name.endswith(".olean"):
                    found.add(module)
        if found!=names:
            raise ValueError(f"Missing replacement witness in group {id}")
    print("Restored 141 accepted Replay modules and 36 new witnesses",flush=True)
    compile_one(MODULE+".Data")
    compile_one(MODULE)
    checks=verify_task.g6_batch_checks("G6-8","batch-g6-root0-0023120")
    verify_task.run_lean(verify_task.find_lake(),verify_task.lean_source(checks))
    exports=[module for module in assembly.dependency_order([MODULE])
             if module==MODULE or module.startswith(MODULE+".")]
    write_archive(ROOT,exports,output)
    head=plan["proofHead"]
    write_manifest(ROOT,output,verified_head=head,source_revision=head,group="g6-sextic-0023120",
                   checks=["G6-8/batch-g6-root0-0023120"])


def main():
    p=ArgumentParser(description=__doc__)
    p.add_argument("plan",type=Path)
    p.add_argument("mode",choices=("check-sources","witnesses","certify"))
    p.add_argument("--group",type=int,choices=range(4))
    p.add_argument("--artifacts",type=Path)
    p.add_argument("--output",type=Path)
    args=p.parse_args()
    plan=read_plan(args.plan)
    if args.mode=="check-sources":
        check_sources(plan)
    elif args.mode=="witnesses":
        support()
        modules=[f"{MODULE}.DualBatch{i:03d}" for i in plan["groups"][args.group]]
        for module in modules:
            compile_one(module)
        write_archive(ROOT,modules,args.output)
    else:
        accept(plan,args.artifacts,args.output)


if __name__=="__main__":
    main()
