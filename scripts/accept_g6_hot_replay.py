"""Verify changed Replay fragments on independent runners, then reassemble each root."""

from argparse import ArgumentParser
import json
import os
from pathlib import Path
import re
import subprocess
import sys
from time import perf_counter

import verify_final_proof as proof
from g6.proof_imports import write_archive
from g6.proof_archive import write_manifest
import verify_task

BASE = "521bdad5f48dab048322a26cf5686ef7c9dfc70a"
ACCEPTED = proof.ROOT / ".github/final-proof-plans/optimized-closure.json"
PLAN = proof.ROOT / ".github/final-proof-plans/hot-replay.json"
ROOTS = {
    "cubic-1023120": ("G6-N", "batch-g3-root0-1023120", "g3_root0_1023120"),
    "cubic-1133120": ("G6-N", "batch-g3-root0-1133120", "g3_root0_1133120"),
    "sharp-0023131": ("G6-9", "batch-g10Sharp-root0-0023131", "g10Sharp_root0_0023131"),
}
FRAGMENT = re.compile(r"\.(?:Replay|DualBatch|Followup)\d+$")


def context(targets):
    imports = proof.dependency_reader(proof.ROOT)
    order = proof.dependency_order(proof.ROOT, sorted(targets), imports)
    if set(targets) - set(order):
        raise ValueError("A requested verification module is missing")
    required = proof.guarded_modules(proof.ROOT, order)
    changed = proof.changed_modules(order, imports, BASE)
    return order, required, imports, changed


def root_checks(root):
    task, slice_id, namespace = ROOTS[root]
    checks = verify_task.g6_slice_checks(task, slice_id)
    expected = f"{proof.TASKS}.G6.Batches.{namespace}"
    if len(checks) != 1 or checks[0].module != expected or checks[0].declaration != expected + ".proof":
        raise ValueError(f"Unexpected registered interface for {root}")
    return checks


def make_plan():
    groups = {}
    roots = {}
    changed_paths = set(proof.assembly.git("diff", "--name-only", "--diff-filter=AM", BASE, "HEAD",
                                           "--", "*.lean").splitlines())
    accepted = proof.load_plan(ACCEPTED)
    archived = {module for archive in accepted["artifacts"] for module in archive.get("modules", [])}
    for root, (_, _, namespace) in ROOTS.items():
        prefix = f"FivePointEnergy/Tasks/G6/Batches/{namespace}/"
        if not any(path.startswith(prefix) for path in changed_paths):
            continue
        checks = root_checks(root)
        order, required, imports, changed = context(verify_task.required_modules(checks))
        unexpected = {m for m in required & changed if proof.source_for(m).as_posix() not in changed_paths}
        if unexpected:
            raise ValueError(f"Unchanged numerical proof would be rebuilt: {sorted(unexpected)[:10]}")
        missing = required - changed - archived
        if missing:
            raise ValueError(f"Existing numerical proof is unarchived: {sorted(missing)[:10]}")
        fragments = sorted((m for m in required & changed if FRAGMENT.search(m)),
                           key=lambda m: -(proof.ROOT / proof.source_for(m)).stat().st_size)
        if not fragments:
            raise ValueError(f"No changed certificate fragment for {root}")
        # Spread the largest edited files across independently scheduled jobs.
        count = (len(fragments) + 13) // 14
        shards = [f"{root}-{i+1:02d}" for i in range(count)]
        for i, name in enumerate(shards):
            groups[name] = fragments[i::count]
        roots[root] = shards
        print(f"{root}: {len(fragments)} changed fragments, {len(required - changed)} archived numerical inputs",
              file=sys.stderr)
    if not roots:
        raise ValueError("No root was selected")
    PLAN.write_text(json.dumps({"groups": groups, "roots": roots}, indent=2) + "\n", encoding="utf-8")


def old_plan():
    plan = proof.load_plan(ACCEPTED)
    # These roots have no archived Replay that used the rewritten 1023031 imports.
    plan.pop("rule_migration", None)
    return plan


def build(order, required, plan, imports, changed):
    original = proof.assembly.lake

    def timed(*args):
        start = perf_counter()
        result = original(*args)
        if args[:2] == ("env", "lean"):
            print(f"{args[-1]}: {perf_counter() - start:.3f} seconds", flush=True)
        return result

    proof.assembly.lake = timed
    try:
        proof.build_from_archives(order, required, plan, imports, changed)
    finally:
        proof.assembly.lake = original


def audit(checks):
    verify_task.run_lean(verify_task.find_lake(), verify_task.lean_source(checks))


def shard(name, modules, output):
    order, required, imports, changed = context([*modules, "Verification.AxiomAudit"])
    if (required & changed) - set(modules):
        raise ValueError(f"{name} imports a changed proof from another group")
    build(order, required | set(modules), old_plan(), imports, changed)
    checks = []
    for module in modules:
        src = (proof.ROOT / proof.source_for(module)).read_text(encoding="utf-8-sig")
        namespaces = re.findall(r"(?m)^namespace ([\w.]+)$", src)
        declarations = re.findall(r"(?m)^theorem ((?:part|cert)\d+)\b", src)
        if len(namespaces) != 1 or not declarations:
            raise ValueError(f"Cannot audit the exported strict comparisons of {module}")
        checks.extend(verify_task.Check(module, f"{namespaces[0]}.{d}", (), (), ()) for d in declarations)
    audit(checks)
    export(name, modules, checks, output)


def export(name, modules, checks, output):
    revision = proof.assembly.git("rev-parse", "HEAD")
    write_archive(proof.ROOT, modules, output)
    write_manifest(proof.ROOT, output, verified_head=revision, source_revision=revision,
                   group=name, checks=[c.declaration for c in checks])


def root(name, shards, groups, output):
    checks = root_checks(name)
    order, required, imports, changed = context(verify_task.required_modules(checks))
    run = os.environ["GITHUB_RUN_ID"]
    repo = os.environ["GITHUB_REPOSITORY"]
    records = json.loads(subprocess.check_output([
        "gh", "api", f"repos/{repo}/actions/runs/{run}/artifacts?per_page=100",
    ]))["artifacts"]
    artifacts = {item["name"]: item for item in records if not item["expired"]}
    plan = old_plan()
    accepted = set()
    fresh_archives = []
    for group in shards:
        item = artifacts[f"g6-hot-replay-{group}"]
        if not proof.ARTIFACT_DIGEST.fullmatch(item.get("digest") or ""):
            raise ValueError(f"Missing pinned archive digest for {group}")
        modules = groups[group]
        fresh_archives.append(dict(repository=repo, id=item["id"], digest=item["digest"],
                                   name=item["name"], modules=modules))
        accepted.update(modules)
    if accepted - (required & changed):
        raise ValueError("The shard plan does not match the current root dependency graph")
    plan["artifacts"][:0] = fresh_archives
    build(order, required, plan, imports, changed - accepted)
    audit(checks)
    export(name, {check.module for check in checks} | ((required & changed) - accepted), checks, output)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=("generate", "matrix", "shard", "root"))
    parser.add_argument("--name")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    if args.action == "generate":
        make_plan()
        return
    plan = json.loads(PLAN.read_text(encoding="utf-8"))
    if args.action == "matrix":
        for key in ("groups", "roots"):
            print(f"{key}={json.dumps(list(plan[key]), separators=(',', ':'))}")
    elif args.action == "shard":
        shard(args.name, plan["groups"][args.name], args.output)
    else:
        root(args.name, plan["roots"][args.name], plan["groups"], args.output)


if __name__ == "__main__":
    main()
