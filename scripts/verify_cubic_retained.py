"""Archive the retained cubic roots whose accepted builds have no reusable output."""
import argparse
import json
from pathlib import Path
import re

from g6.proof_archive import write_manifest
from g6.proof_imports import dependency_order, dependency_reader, write_archive
from verify_final_proof import ROOT, assembly, build_from_archives, numerical_dependencies
from verify_analytical_theorems import analytical_dependencies
import verify_task

PLAN = ROOT / ".github/final-proof-plans/cubic-retained.json"
PREFIX = "FivePointEnergy.Tasks.G6.Batches.g3_root0_"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("group", nargs="?")
    parser.add_argument("--output", type=Path)
    parser.add_argument("--check-only", action="store_true")
    args = parser.parse_args()
    plan = json.loads(PLAN.read_text(encoding="utf-8"))
    if args.group is None:
        print(json.dumps(list(plan["groups"])))
        return

    roots = plan["groups"][args.group]
    if not roots or any(not re.fullmatch("[0-3]{7}", root) for root in roots):
        raise ValueError("Expected seven-level retained paths")
    stems = {PREFIX + root for root in roots}
    checks = [check for root in roots
              for check in verify_task.g6_slice_checks("G6-N", "batch-g3-root0-" + root)]
    targets = set(verify_task.required_modules(checks))
    if not stems <= targets:
        raise ValueError("A retained root is missing its registered comparison")
    imports = dependency_reader(ROOT)
    modules = dependency_order(ROOT, sorted(targets), imports)
    if targets - set(modules):
        raise ValueError("Some comparison sources are missing")
    analytical = analytical_dependencies(ROOT, imports)
    required = numerical_dependencies(modules, analytical, imports)
    own = {module for module in required if module.split(".Replay")[0] in stems
           or any(module.startswith(stem + ".") for stem in stems)}
    external = required - own
    entries = []
    if external:
        shared, = external
        entries = [plan["shared"][shared]]
    print(f"{args.group}: {len(checks)} registered comparisons, {len(own)} retained inputs "
          f"without archives, {len(external)} inputs to restore", flush=True)
    if args.check_only:
        return
    if args.output is None:
        parser.error("--output is required when building")
    build_from_archives(modules, required, {"artifacts": entries}, imports, own)
    verify_task.run_lean(verify_task.find_lake(), verify_task.lean_source(checks))
    outputs = own | {m for m in modules if m in stems or any(m.startswith(stem + ".") for stem in stems)}
    write_archive(ROOT, outputs, args.output)
    revision = assembly.git("rev-parse", "HEAD")
    write_manifest(ROOT, args.output, verified_head=revision, source_revision=revision,
                   group=args.group, checks=[item.declaration for item in checks])


if __name__ == "__main__":
    main()

