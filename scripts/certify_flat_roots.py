"""Compile missing modules and assemble the two reviewed flat-quintic roots."""

from argparse import ArgumentParser
import hashlib
import io
import json
import os
from pathlib import Path
import re
import subprocess
import tarfile
import time
import urllib.request
import zipfile

import certify_g6_assembly as assembly
import verify_task


BATCHES = Path("FivePointEnergy/Tasks/G6/Batches")
LIB = Path(".lake/build/lib/lean")
LOCAL = "DualBatch013"
CHECKPOINTS = (1, 2, 3, 4)


def stem(plan, pr):
    return BATCHES / f"g5Flat_root0_{plan['deliveries'][pr]['root']}"


def source(plan, pr, name):
    if not re.fullmatch(r"(?:DualBatch|Replay)\d{3}", name):
        raise ValueError(f"Unexpected proof module {name}")
    return stem(plan, pr) / (name + ".lean")


def module(path):
    return path.with_suffix("").as_posix().replace("/", ".")


def numerical(plan, pr):
    data = (stem(plan, pr) / "Data.lean").read_text(encoding="utf-8")
    imports = assembly.IMPORT.findall(data)
    prefix = module(stem(plan, pr)) + "."
    return {item.removeprefix(prefix) for item in imports if item.startswith(prefix)
            and re.fullmatch(r"(?:DualBatch|Replay)\d{3}", item.removeprefix(prefix))}


def prepare(plan):
    if assembly.git("diff", "--name-only", plan["base"], "HEAD", "--", "*.lean",
                    "lean-toolchain", "lakefile.toml", "lake-manifest.json"):
        raise ValueError("Unexpected base for the reviewed replay plan")
    for pr, record in plan["deliveries"].items():
        merged, head = record["merge"], record["head"]
        subprocess.run(["git", "fetch", "--no-tags", "--depth=2", "origin", merged], check=True)
        if assembly.git("rev-parse", f"{merged}^2") != head:
            raise ValueError(f"PR #{pr}: reviewed commit changed")
        paths = [stem(plan, pr).as_posix(), stem(plan, pr).with_suffix(".json").as_posix(),
                 stem(plan, pr).with_suffix(".lean").as_posix()]
        changes = assembly.git("diff", "--name-status", f"{merged}^1", merged).splitlines()
        if not changes or any(
            status != "A" or not any(path == allowed or path.startswith(allowed + "/") for allowed in paths)
            for status, path in (line.split("\t") for line in changes)
        ):
            raise ValueError(f"PR #{pr}: unexpected changes in reviewed merge")
        changed = assembly.git("diff", "--name-only", f"{merged}^1", plan["base"], "--",
                               "*.lean", "lean-toolchain", "lakefile.toml", "lake-manifest.json")
        if set(changed.splitlines()) - {
            "FivePointEnergy/Tasks/G6/Task_G6_6.lean", "FivePointEnergy/Tasks/G6/Task_G6_8.lean",
        }:
            raise ValueError(f"PR #{pr}: shared source inputs changed")
        subprocess.run(["git", "restore", "--source", merged, "--worktree", "--", *paths], check=True)
        chosen = [name for group in plan["groups"].values() if group["pr"] == pr
                  for checkpoint in group["parts"] for name in checkpoint]
        prior = {f"Replay{i:03d}" for i in range(record["previous_replay"])}
        if pr == "343":
            prior.add(LOCAL)
        if len(chosen) != len(set(chosen)) or set(chosen) & prior or numerical(plan, pr) != prior | set(chosen):
            raise ValueError(f"PR #{pr}: compiled files and reused files must partition the imports")
        print(f"PR #{pr} {head}: {len(chosen)} compile, {len(prior)} reuse", flush=True)


def build_support(plan, pr):
    targets = [
        module(stem(plan, pr) / "Base.lean"),
        "FivePointEnergy.Tasks.G6.GeometryDual.Sharp",
        "FivePointEnergy.Tasks.G6.GeometryDual.Flat",
        "FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval",
        "Verification.AxiomAudit",
    ]
    assembly.lake("build", *(f"+{item}:olean" for item in targets))


def compile_module(path):
    binary = LIB / path.with_suffix(".olean")
    binary.parent.mkdir(parents=True, exist_ok=True)
    start = time.monotonic()
    subprocess.run(["/usr/bin/time", "--format=Peak RSS %M KiB", "lean", "-DautoImplicit=false",
                    "-o", str(binary), str(path)], check=True)
    if not binary.is_file():
        raise FileNotFoundError(binary)
    print(f"{path}: verified in {time.monotonic() - start:.1f}s", flush=True)
    return binary


def checkpoint(plan, group, part, output):
    entry = plan["groups"][group]
    output.mkdir(parents=True)
    with tarfile.open(output / "shard-oleans.tar.gz", "w:gz", compresslevel=3) as tar:
        for name in entry["parts"][part - 1]:
            binary = compile_module(source(plan, entry["pr"], name))
            for suffix in ("", ".private", ".server"):
                path = binary.with_name(binary.name + suffix)
                if path.is_file():
                    tar.add(path, arcname=path.as_posix())


def restore_local(plan):
    material = Path(".github/g6-replay-inputs")
    base = LIB / source(plan, "343", LOCAL).with_suffix(".olean")
    installed = []
    with tarfile.open(material / "dual013.tar.gz") as data:
        for item in data:
            if not item.isfile() or item.name not in plan["local_sha256"] or item.name in installed:
                raise ValueError(f"Invalid local proof member {item.name}")
            payload = data.extractfile(item).read()
            if hashlib.sha256(payload).hexdigest() != plan["local_sha256"][item.name]:
                raise ValueError(f"Invalid local proof digest for {item.name}")
            base.parent.mkdir(parents=True, exist_ok=True)
            base.with_name(item.name).write_bytes(payload)
            installed.append(item.name)
    if set(installed) != set(plan["local_sha256"]):
        raise ValueError("Incomplete local proof archive")
    original = source(plan, "343", LOCAL).read_text(encoding="utf-8")
    signature = re.search(r"^theorem cert13 : (.+) := by$", original, re.M)[1]
    namespace = module(stem(plan, "343"))
    decl = f"{namespace}.DualReplacement.cert13"
    verify_task.run_lean(verify_task.find_lake(), f"""import {namespace}.{LOCAL}
import Verification.AxiomAudit
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open {namespace} (boxAt)
example : {signature} := {decl}
#audit_axioms {decl}
""")


def run_artifacts(plan, pr):
    run = plan["archive_run"]
    names = {f"flat-complete-{group}-part-{part}" for group, entry in plan["groups"].items()
             if entry["pr"] == pr for part in CHECKPOINTS}
    request = urllib.request.Request(
        f"https://api.github.com/repos/{plan['repository']}/actions/runs/{run}/artifacts?per_page=100",
        headers={"Authorization": "Bearer " + os.environ["GH_TOKEN"], "Accept": "application/vnd.github+json"},
    )
    with urllib.request.urlopen(request, timeout=30) as reply:
        artifacts = json.load(reply)["artifacts"]
    selected = [artifact for artifact in artifacts if artifact["name"] in names and not artifact["expired"]]
    if len(selected) != len(names) or {artifact["name"] for artifact in selected} != names:
        raise ValueError(f"PR #{pr}: incomplete or duplicate checkpoint artifacts")
    return [[artifact["id"], artifact["digest"], artifact["name"]] for artifact in selected]


def certify(plan, pr):
    expected = {module(source(plan, pr, name)) for name in numerical(plan, pr)}
    local = {module(source(plan, pr, LOCAL))} if pr == "343" else set()
    artifacts = {"repository": plan["repository"],
                 "artifacts": plan["previous_artifacts"] + run_artifacts(plan, pr),
                 "download_workers": 1, "retry_artifact_egress": True}
    restored = assembly.restore(artifacts, expected - local)
    if restored | local != expected:
        raise ValueError(f"PR #{pr}: missing numerical dependencies {sorted(expected - restored - local)}")
    if local:
        restore_local(plan)
    compile_module(stem(plan, pr) / "Data.lean")
    compile_module(stem(plan, pr).with_suffix(".lean"))
    root = plan["deliveries"][pr]["root"]
    checks = verify_task.g6_batch_checks("G6-7", f"batch-g5Flat-root0-{root}")
    verify_task.run_lean(verify_task.find_lake(), verify_task.lean_source(checks))
    print(f"PR #{pr}: complete root {root} verified with {len(expected)} imported modules", flush=True)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("plan", type=Path)
    parser.add_argument("mode", choices=("prepare", "support", "checkpoint", "local", "certify"))
    parser.add_argument("--pr", choices=("343", "344"))
    parser.add_argument("--group")
    parser.add_argument("--part", type=int, choices=CHECKPOINTS)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    plan = json.loads(args.plan.read_text(encoding="utf-8"))
    if args.mode == "prepare":
        prepare(plan)
    elif args.mode == "support":
        build_support(plan, args.pr)
    elif args.mode == "checkpoint":
        checkpoint(plan, args.group, args.part, args.output)
    elif args.mode == "local":
        restore_local(plan)
    else:
        certify(plan, args.pr)


if __name__ == "__main__":
    main()
