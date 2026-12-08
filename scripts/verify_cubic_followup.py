"""Verify and archive only the optimized residual certificates for one cubic root."""
from argparse import ArgumentParser
import hashlib
import json
from pathlib import Path
import subprocess
import time

import certify_g6_assembly as assembly
from g6.proof_archive import source_inputs, tar_members, write_manifest
from g6.proof_imports import LIB, dependency_order, dependency_reader, guarded_modules, source_for, write_archive
import verify_task


ROOT = assembly.ROOT
POTENTIAL = "G6-N"
STEMS = ("1023031", "0023120", "0023131", "1133031", "1133131", "1022031", "0133120")
PLAN = Path(".github/final-proof-plans/cubic-followup.json")


def plan_for(stem):
    body = json.loads((ROOT / PLAN).read_text(encoding="utf-8"))
    proof = body["proof"]
    if assembly.git("rev-parse", "HEAD^") != proof:
        raise ValueError("The workflow must be based directly on the reviewed proof revision")
    return proof, body["roots"][stem]


def graph(stem, groups):
    root = f"{assembly.BATCH}g3_root0_{stem}"
    data = f"{root}.Data"
    checks = verify_task.g6_batch_checks(POTENTIAL, f"batch-g3-root0-{stem}")
    reader = dependency_reader(ROOT)
    order = dependency_order(ROOT, verify_task.required_modules(checks), reader)
    required = guarded_modules(ROOT, order)
    selected = [f"{root}.{name}" for group in groups.values() for name in group["modules"]]
    if required != set(selected) or len(required) != len(selected):
        raise ValueError(f"Plan must partition the numerical modules exactly: {required ^ set(selected)}")
    for group in groups.values():
        previous = set()
        for name in group["modules"]:
            module = f"{root}.{name}"
            if set(reader(module)) & required - previous:
                raise ValueError(f"Numerical dependencies for {module} must precede it in its shard")
            previous.add(module)
    support = set(order) - required - {root, data}
    support_deps = {dep for module in support for dep in reader(module)}
    if support_deps & (required | {root, data}):
        raise ValueError("Common support imports a numerical proof")

    return root, data, checks, sorted(support - support_deps), required


def build(module):
    source = source_for(module)
    binary = (LIB / source).with_suffix(".olean")
    (ROOT / binary).parent.mkdir(parents=True, exist_ok=True)
    started = time.monotonic()
    subprocess.run(["lake", "env", "lean", "-j", "1", "-DautoImplicit=false",
                    "-o", str(binary), str(source)], cwd=ROOT, check=True)
    elapsed = round(time.monotonic() - started, 3)
    print(f"{module}: {elapsed:.3f} seconds", flush=True)
    return elapsed


def restore(folder, root, groups, proof, revision):
    restored = {}
    times = {}
    for name, group in groups.items():
        source = folder / name
        record = json.loads((source / "shard-manifest.json").read_text(encoding="utf-8"))
        modules = {f"{root}.{module}" for module in group["modules"]}
        if (record["schema"] != 1 or record["group"] != name or record["verified_head"] != proof
                or record["source_revision"] != revision or record["inputs"] != source_inputs(ROOT, modules)
                or set(record["build_seconds"]) != modules):
            raise ValueError(f"Invalid source or verification manifest: {name}")
        seen = set()
        with (source / "shard-oleans.tar.gz").open("rb") as packaged:
            for path, module, data in tar_members(packaged):
                if module not in modules or record["products"].get(path) != hashlib.sha256(data).hexdigest():
                    raise ValueError(f"Invalid compiled proof member: {path}")
                output = ROOT / path
                output.parent.mkdir(parents=True, exist_ok=True)
                output.write_bytes(data)
                seen.add(path)
                if path.endswith(".olean"):
                    restored[module] = path
        if seen != set(record["products"]):
            raise ValueError(f"Missing compiled members in {name}")
        times.update(record["build_seconds"])
    return set(restored), times


def run(args):
    proof, plan = plan_for(args.root)
    groups = plan["groups"]
    root, data, checks, support, required = graph(args.root, groups)
    if args.stage == "plan":
        print(json.dumps(list(groups)))
        return
    revision = assembly.git("rev-parse", "HEAD")
    assembly.lake("build", *(f"+{module}:olean" for module in support))
    if args.stage == "shard":
        modules = [f"{root}.{module}" for module in groups[args.group]["modules"]]
        times = {module: build(module) for module in modules}
        write_archive(ROOT, modules, args.output)
        write_manifest(ROOT, args.output, verified_head=proof, source_revision=revision,
                       group=args.group, checks=[], build_seconds=times)
    else:
        restored, times = restore(args.inputs, root, groups, proof, revision)
        if restored != required:
            raise ValueError(f"Missing compiled residual proofs: {sorted(required - restored)}")
        print(f"Restored {len(restored)} residual proofs; building only Data and the root", flush=True)
        times.update({module: build(module) for module in (data, root)})
        verify_task.run_lean(verify_task.find_lake(), verify_task.lean_source(checks))
        print(f"Verified the original batch comparison, closed coverage and transitive axioms for {root}")
        write_archive(ROOT, restored | {data, root, f"{root}.Base"}, args.output)
        write_manifest(ROOT, args.output, verified_head=proof, source_revision=revision,
                       group=f"cubic-{args.root}-compact",
                       checks=[f"{POTENTIAL}/batch-g3-root0-{args.root}"], build_seconds=times)
        print(f"Closed certificate leaves: {plan['oldLeaves']} to {plan['newLeaves']}")
        print(f"Optimized exact root module time: {sum(times.values()):.1f} seconds")


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("stage", choices=("plan", "shard", "seal"))
    parser.add_argument("root", choices=STEMS)
    parser.add_argument("--group")
    parser.add_argument("--inputs", type=Path)
    parser.add_argument("--output", type=Path)
    options = parser.parse_args()
    if (options.stage == "shard" and (options.group is None or options.output is None)
            or options.stage == "seal" and (options.inputs is None or options.output is None)):
        parser.error("A shard requires a group and output; sealing requires inputs and output")
    run(options)
