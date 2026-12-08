"""Supply the one shared fixed proof missing from the current flat archives."""
import json
from argparse import ArgumentParser
from io import BytesIO
from pathlib import Path
import time
from zipfile import ZipFile

import certify_g6_assembly as assembly
from g6.proof_archive import LOCK_FILES, binary_module, verify_archive, write_manifest
from g6.proof_imports import guarded_modules, write_archive
import verify_task

PAIR = "FivePointEnergy.Tasks.G6.PairBatches.root0_1012020"
PAIR_DATA = PAIR + ".Data"
TOP = "FivePointEnergy.Tasks.G6.Task_G6_7"


def source_check(row):
    modules = assembly.dependency_order(row["modules"])
    paths = [assembly.source_for(module).as_posix() for module in modules] + list(LOCK_FILES)
    changed = assembly.git("diff", "--name-only", row["source"], "HEAD", "--", *paths)
    if changed:
        raise ValueError(f"Previously accepted cross-potential proof input has changed: {changed}")


def pair_check():
    modules = assembly.dependency_order([PAIR_DATA])
    guarded = guarded_modules(assembly.ROOT, modules)
    if guarded != {PAIR_DATA}:
        raise ValueError(f"Shared proof has acquired additional fixed numerical imports: {sorted(guarded)}")
    print(f"{PAIR_DATA}: one fixed proof and {len(modules) - 1} support modules", flush=True)


def package(plan, output):
    pair_check()
    start = time.monotonic()
    assembly.lake("build", "+Verification.AxiomAudit", f"+{PAIR_DATA}:olean")
    timing = time.monotonic() - start
    decl = PAIR + ".comparison"
    pair_type = f"(m : {PAIR}.Member) → FivePointEnergy.Tasks.G6.BatchComparison m.potential FivePointEnergy.G6.initial [{PAIR}.rootPath]"
    target = verify_task.Check(PAIR_DATA, decl, ("FivePointEnergy.Tasks.G6.Batch",), (pair_type,), ())
    verify_task.run_lean(verify_task.find_lake(), verify_task.lean_source([target]))
    write_archive(assembly.ROOT, [PAIR_DATA], output)
    write_manifest(assembly.ROOT, output, verified_head=plan["base"], source_revision=plan["base"],
                   group="shared-pair-data-1012020", checks=[decl],
                   build_seconds={PAIR_DATA: round(timing, 3)})


def restore_pair(plan, directory):
    bundle = BytesIO()
    with ZipFile(bundle, "w") as wrapped:
        for name in ("shard-oleans.tar.gz", "shard-manifest.json"):
            wrapped.write(directory / name, name)
    metadata = json.loads((directory / "shard-manifest.json").read_text(encoding="utf-8"))
    if (metadata.get("verified_head"), metadata.get("source_revision"), metadata.get("group")) != (
            plan["base"], plan["base"], "shared-pair-data-1012020"):
        raise ValueError("The imported shared proof has a different accepted source")
    checked = verify_archive(bundle.getvalue(), assembly.ROOT, {PAIR_DATA})
    restored = {binary_module(name) for name in checked if name.endswith(".olean")}
    if restored != {PAIR_DATA}:
        raise ValueError("The shared archive did not supply its registered proof")
    for name, value in checked.items():
        target = assembly.ROOT / name
        target.parent.mkdir(parents=True, exist_ok=True)
        target.write_bytes(value)
    return restored


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("plan", type=Path)
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    plan = json.loads(args.plan.read_text(encoding="utf-8"))
    if args.output:
        package(plan, args.output)
    else:
        pair_check()
        for row in plan["legacy"]:
            if "source" in row:
                source_check(row)


if __name__ == "__main__":
    main()
