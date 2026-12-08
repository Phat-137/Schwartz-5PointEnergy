"""Verify the compact #334 root by restoring accepted Lean proof artifacts."""
from argparse import ArgumentParser
import hashlib
import io
import json
import os
from pathlib import Path
import re
import subprocess
import sys
import tarfile
import time
from urllib.error import HTTPError, URLError
from urllib.request import Request, build_opener, urlopen
import zipfile

import certify_g6_assembly as assembly
from g6.proof_archive import write_manifest
from g6.proof_imports import write_archive
import verify_task

STEM = "g10Sharp_root0_0133120"
MODULE = assembly.BATCH + STEM
ROOT = assembly.ROOT
SRC = Path(*MODULE.split("."))
LEAN_OUTPUT = Path(".lake/build/lib/lean")
FORK = "qq290637843/Schwartz-5PointEnergy"
NUMERICAL = re.compile(r"(Replay\d+|DualBatch\d{3})\.olean(?:\.(?:private|server))?\Z")
ORIGINAL_CHAIN = re.compile(rf"^public import {re.escape(MODULE)}\.Replay\d+\n", re.M)
PREVIOUS = "b7724b4015d23622855bff136d4905b3a3929238"


def digest(data):
    return hashlib.sha256(data).hexdigest()


def read_plan(path):
    plan = json.loads(path.read_text(encoding="utf-8"))
    if plan["sourceHead"] != PREVIOUS or plan["artifactRepository"] != FORK:
        raise ValueError("Unexpected replay plan provenance")
    if len(plan["normalizedReplaySource"]) != 322 or plan["leafCounts"] != [68896]:
        raise ValueError("Unexpected replay plan scope")
    if len(plan["groups"]) != 4 or any(len(g) != 7 for g in plan["groups"]):
        raise ValueError("Expected four witness groups of seven")
    new_ids = unique_group_entries(plan["groups"])
    old_ids = unique_group_entries([row["witnessIds"] for row in plan["oldWitnessArchives"]])
    if (new_ids != set(range(20,48)) or old_ids != set(range(20))
            or new_ids != set(plan["newWitnessIds"]) or old_ids != set(plan["retainedOldWitnessIds"])
            or new_ids | old_ids != {item["id"] for item in plan["witnesses"]}):
        raise ValueError("Witness groups do not partition the current and accepted proofs")
    sources = [module for row in plan["archives"] for module in row["modules"]]
    if len(sources) != 322 or set(sources) != set(plan["normalizedReplaySource"]):
        raise ValueError("The pinned archives do not partition the expected Replay modules")
    return plan


def unique_group_entries(groups):
    entries = [entry for group in groups for entry in group]
    distinct = set(entries)
    if len(distinct) != len(entries):
        raise ValueError("A certificate was assigned twice")
    return distinct


def normalized_source(raw):
    return ORIGINAL_CHAIN.sub("", raw.decode("utf-8-sig").replace("\r\n","\n")).encode()


def check_sources(plan):
    expected = plan["normalizedReplaySource"]
    candidates = {p.stem: p for p in (ROOT / SRC).glob("Replay*.lean")}
    if set(candidates) != set(expected):
        raise ValueError("Unexpected checked-out Replay modules")
    for name, path in candidates.items():
        raw = path.read_bytes()
        if digest(raw.decode("utf-8-sig").replace("\r\n","\n").encode()) != expected[name] or ORIGINAL_CHAIN.search(raw.decode("utf-8-sig")):
            raise ValueError(f"Replay module differs from the reviewed normalized input: {name}")
    author = assembly.git("rev-parse", "HEAD")
    # The generated modules and glue are exact commit content. Compare the
    # retained modules and the shared checker sources with the original build.
    command = ["git", "cat-file", "--batch"]
    queries = [f"{PREVIOUS}:{SRC.as_posix()}/{name}.lean" for name in candidates]
    reader = subprocess.run(command,input=("\n".join(queries)+"\n").encode(),capture_output=True,cwd=ROOT,check=True)
    stream = io.BytesIO(reader.stdout)
    for name in candidates:
        record = stream.readline().decode().split()
        if len(record) != 3 or record[1] != "blob":
            raise ValueError(f"Missing original source for {name}")
        raw = stream.read(int(record[2]))
        if digest(normalized_source(raw)) != expected[name] or stream.read(1) != b"\n":
            raise ValueError(f"Pinned replay artifact source mismatch for {name}")
    baseline = plan["baselineHead"]
    witnesses = {file.stem: file for file in (ROOT / SRC).glob("DualBatch*.lean")}
    if set(witnesses) != set(plan["normalizedWitnessSource"]):
        raise ValueError("Unexpected witness source set")
    for name, path in witnesses.items():
        raw = path.read_text(encoding="utf-8").encode()
        if digest(raw) != plan["normalizedWitnessSource"][name]:
            raise ValueError(f"Unexpected witness source digest: {name}")
        if int(name.removeprefix("DualBatch")) in plan["retainedOldWitnessIds"]:
            relative = path.relative_to(ROOT).as_posix()
            if assembly.git("rev-parse", f"{baseline}:{relative}") != assembly.git("rev-parse", f"HEAD:{relative}"):
                raise ValueError(f"Previously verified witness source changed: {name}")
    support_sources = assembly.dependency_order([MODULE + ".Base",
                                                  "FivePointEnergy.Tasks.G6.GeometryDual.Sharp",
                                                  "Verification.AxiomAudit"])
    support_paths = [assembly.source_for(module).as_posix() for module in support_sources]
    for offset in range(0,len(support_paths),100):
        if changed := assembly.git("diff","--name-only",baseline,"HEAD","--",*support_paths[offset:offset+100]):
            raise ValueError(f"Shared witness support changed since the accepted #347 run: {changed}")
    for extra in ("lean-toolchain","lakefile.toml","lake-manifest.json","scripts/verify_task.py"):
        if assembly.git("rev-parse", f"{PREVIOUS}:{extra}") != assembly.git("rev-parse",f"HEAD:{extra}"):
            raise ValueError(f"Shared verification input changed: {extra}")
    old_support = assembly.dependency_order([MODULE + ".Base","Verification.AxiomAudit"])
    paths = [assembly.source_for(m).as_posix() for m in old_support]
    for offset in range(0,len(paths),100):
        changed = assembly.git("diff","--name-only",PREVIOUS,"HEAD","--",*paths[offset:offset+100])
        for path in changed.splitlines():
            blobs = [assembly.git("rev-parse",f"{sha}:{path}") for sha in (PREVIOUS,"HEAD")]
            if blobs != plan["requiredSupportChange"].get(path):
                raise ValueError(f"Shared replay source changed unexpectedly: {path}")
            print(f"Using the approved theorem-only change to {path}",flush=True)
    print(f"{author}: checked all 322 exact replay sources, 48 witness sources, and shared inputs",flush=True)


def lake(*args):
    assembly.lake(*args)


def support():
    lake("build", f"+{MODULE}.Base:olean",
         "+FivePointEnergy.Tasks.G6.GeometryDual.Sharp:olean",
         "+Verification.AxiomAudit:olean")


def compile_module(path):
    binary = LEAN_OUTPUT / path.with_suffix(".olean")
    (ROOT / binary).parent.mkdir(parents=True, exist_ok=True)
    begin = time.monotonic()
    lake("env", "/usr/bin/time", "--format=Peak RSS %M KiB",
         "lean", "-DautoImplicit=false", "-o", str(binary), str(path))
    print(f"{path}: compiled in {time.monotonic()-begin:.2f}s",flush=True)
    return binary


def check_witnesses(plan, group, output):
    names = [f"DualBatch{index:03d}" for index in plan["groups"][group]]
    output.mkdir(parents=True,exist_ok=True)
    with tarfile.open(output / "dual-oleans.tar.gz", "w:gz",compresslevel=3) as archive:
        for name in names:
            binary = compile_module(SRC / (name + ".lean"))
            for suffix in ("", ".private", ".server"):
                path = binary.with_name(binary.name + suffix)
                if (ROOT / path).is_file():
                    archive.add(ROOT / path, arcname=path.as_posix())


def download(row):
    ident = row["id"]
    repository = row.get("repository", FORK)
    token = os.environ.get("GH_TOKEN")
    for attempt in range(9):
        try:
            archive = None
            if token:
                req = Request(f"https://api.github.com/repos/{repository}/actions/artifacts/{ident}/zip",
                              headers={"Authorization": f"Bearer {token}", "Cache-Control": "no-cache"})
                try:
                    with build_opener(assembly.StripRedirectHeaders()).open(req,timeout=120) as reply:
                        archive = reply.read()
                except HTTPError as error:
                    if error.code not in (401,403,404):
                        raise
            if archive is None:
                with urlopen(f"https://nightly.link/{repository}/actions/artifacts/{ident}.zip",timeout=120) as reply:
                    archive = reply.read()
            if "sha256:" + digest(archive) != row["digest"]:
                raise ValueError(f"Unexpected digest for {row['name']} ({ident})")
            return archive
        except (TimeoutError, URLError) as error:
            if isinstance(error,HTTPError) and error.code not in (429,500,502,503,504):
                raise
            if attempt == 8:
                raise
            delay = min(60,3*2**attempt)
            print(f"Retrying {row['name']} in {delay}s: {type(error).__name__} {getattr(error,'code','')}",flush=True)
            time.sleep(delay)


def restore(tar, expected, exclusion=None):
    prefix = (LEAN_OUTPUT / SRC).as_posix() + "/"
    restored = set()
    for item in tar:
        path = item.name
        match = NUMERICAL.fullmatch(path.removeprefix(prefix))
        if not item.isfile() or not path.startswith(prefix) or not match:
            raise ValueError(f"Unexpected artifact member: {path}")
        name = match[1]
        if name not in expected:
            if exclusion is None:
                raise ValueError(f"Unexpected module in witness archive: {name}")
            continue
        if path in restored:
            raise ValueError(f"Duplicate artifact member: {path}")
        dest = ROOT / path
        dest.parent.mkdir(parents=True,exist_ok=True)
        payload = tar.extractfile(item).read()
        if dest.is_file() and dest.read_bytes() != payload:
            raise ValueError(f"Conflicting compiled proof already present: {path}")
        dest.write_bytes(payload)
        restored.add(path)
    for name in expected:
        if {prefix + name + suffix for suffix in (".olean",".olean.private",".olean.server")} - restored:
            raise ValueError(f"Archive is missing a Lean compiled file for {name}")
    return restored


def certify(plan, witness_dir, output):
    support()
    restored = set()
    for row in plan["archives"]:
        with zipfile.ZipFile(io.BytesIO(download(row))) as archive:
            if archive.namelist() != ["cloud-replay.tar.gz"]:
                raise ValueError(f"Unexpected archive layout in {row['name']}")
            payload = io.BytesIO(archive.read("cloud-replay.tar.gz"))
        with tarfile.open(fileobj=payload,mode="r:gz") as tar:
            restored |= restore(tar,set(row["modules"]),exclusion=True)
    if len(restored) != 3 * len(plan["normalizedReplaySource"]):
        raise ValueError("The restored Replay modules do not match the review plan")
    for row in plan["oldWitnessArchives"]:
        with zipfile.ZipFile(io.BytesIO(download(row))) as archive:
            if archive.namelist() != ["dual-oleans.tar.gz"]:
                raise ValueError(f"Unexpected archive layout in {row['name']}")
            with archive.open("dual-oleans.tar.gz") as payload, tarfile.open(fileobj=payload, mode="r|gz") as tar:
                restore(tar,{f"DualBatch{index:03d}" for index in row["witnessIds"]})
    for i, group in enumerate(plan["groups"]):
        source = witness_dir / f"g6-sharp-0133120-expanded-witnesses-{i}" / "dual-oleans.tar.gz"
        with tarfile.open(source,mode="r:gz") as tar:
            restore(tar,{f"DualBatch{index:03d}" for index in group})
    print("Restored 322 accepted Replay modules, 20 accepted #347 witnesses, and 28 newly checked witnesses",flush=True)
    compile_module(SRC / "Data.lean")
    compile_module(SRC.with_suffix(".lean"))
    checks = verify_task.g6_batch_checks("G6-9", "batch-g10Sharp-root0-0133120")
    verify_task.run_lean(verify_task.find_lake(), verify_task.lean_source(checks))
    print("G6-9 0133120: checked path decoding, the closed comparison type and transitive axioms",flush=True)
    exports = [module for module in assembly.dependency_order([MODULE])
               if module == MODULE or module.startswith(MODULE + ".")]
    write_archive(ROOT, exports, output)
    head = plan["proofHead"]
    write_manifest(ROOT, output, verified_head=head, source_revision=head,
                   group="g10sharp-0133120-expanded",
                   checks=["G6-9/batch-g10Sharp-root0-0133120"])


def main():
    parser=ArgumentParser(description=__doc__)
    parser.add_argument("plan",type=Path)
    parser.add_argument("command",choices=("check-sources","witnesses","certify"))
    parser.add_argument("--group",type=int,choices=range(4))
    parser.add_argument("--artifacts",type=Path)
    parser.add_argument("--output",type=Path)
    args=parser.parse_args()
    plan=read_plan(args.plan)
    if args.command=="check-sources":
        check_sources(plan)
    elif args.command=="witnesses":
        support()
        check_witnesses(plan,args.group,args.artifacts)
    else:
        certify(plan,args.artifacts,args.output)


if __name__=="__main__":
    main()
