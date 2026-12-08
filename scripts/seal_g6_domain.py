"""Seal a G6 theorem from checked numerical products without replaying it."""

from argparse import ArgumentParser
import json
import os
from pathlib import Path
import re

import certify_g6_assembly as assembly
from certify_g6_shards import restore_inputs
import verify_final_proof as final
import verify_task
from g6.proof_archive import LOCK_FILES, write_manifest
from g6.proof_imports import (LIB, certificate_module, dependency_order, dependency_reader,
                              guarded_modules, source_for, write_archive)


def module_scope(stem, module):
    return module == stem or module.startswith(stem + ".")


def legacy_rows(plan):
    for artifact_id, digest, name in plan["artifacts"]:
        yield {"repository": plan["repository"], "id": artifact_id, "digest": digest, "name": name}


def check_old_inputs(plan, modules):
    paths = sorted({source_for(m).as_posix() for m in dependency_order(assembly.ROOT, sorted(modules))}
                   | set(LOCK_FILES))
    changed = set()
    for start in range(0, len(paths), 80):
        changed.update(assembly.git("diff", "--name-only", plan["source"], "HEAD", "--",
                                    *paths[start:start + 80]).splitlines())
    for path in sorted(changed):
        fingerprints = [assembly.git("rev-parse", f"{rev}:{path}") for rev in (plan["source"], "HEAD")]
        if fingerprints != plan.get("compatible_theorem_changes", {}).get(path):
            raise ValueError(f"Legacy proof input changed: {path}")
        print(f"Using approved unchanged theorem interface: {path}", flush=True)


def explicit_data_imports(root, modules, sliced):
    for stem in sorted(sliced):
        path = root / source_for(stem + ".Data")
        if not path.exists():
            continue
        specs = [m for m in modules if re.fullmatch(re.escape(stem) + r"\.Replay\d+", m)]
        if not specs:
            continue
        original = path.read_bytes()
        text = original.decode("utf-8-sig")
        header = f"public import {stem}.Base\n"
        if text.count(header) != 1:
            raise ValueError(f"No unique base import in {path}")
        stripped = re.sub(rf"^(?:(?:public|private) )?import {re.escape(stem)}\.Replay\d+[ \t]*\n", "",
                          text, flags=re.M)
        rewritten = stripped.replace(header, header + "".join(f"import {m}\n" for m in specs), 1)
        yield path, original, rewritten


def seal(task, legacy, updates, output, check_only, sharp_witnesses=None):
    root = assembly.ROOT
    imports = dependency_reader(root)
    checks = list(final.numerical_checks(task))
    targets = verify_task.required_modules(checks)
    modules = dependency_order(root, targets, imports)
    if set(targets) - set(modules):
        raise ValueError("Some current theorem source modules are missing")
    required = guarded_modules(root, modules)
    direct = final.replay_dependents(modules, required, imports)

    new = {module for module in direct
           if certificate_module(module) and any(module_scope(stem, module) for stem in updates)}
    sliced = {assembly.BATCH + match[1] for row in legacy_rows(legacy)
              if (match := re.fullmatch(r"shard-\w+-slice-(\w+)-[0-9]+", row["name"]))}
    legacy_scope = {m for m in direct if certificate_module(m)} - new - sliced - {m + ".Data" for m in sliced}
    sharp = assembly.BATCH + "g10Sharp_root0_1023120"
    supplemental = {f"{sharp}.DualBatch{i:03}" for i in (78, 79, 80)} if sharp_witnesses else set()
    if sharp_witnesses:
        legacy_scope -= supplemental | {sharp, sharp + ".Data"}
    needed_old = required - new - supplemental
    if needed_old - legacy_scope:
        raise ValueError(f"Guarded proof classified as a lightweight layer: {sorted(needed_old - legacy_scope)}")
    check_old_inputs(legacy, legacy_scope)
    if sharp_witnesses:
        check_old_inputs({"source": "97967d1d0d53b1530a14d33f66ae526c70345f9c"}, supplemental)
    print(f"{task}: {len(needed_old)} old proof inputs; {len(required & new)} proof inputs from optimized roots.",
          flush=True)
    if check_only:
        return

    restored = assembly.restore(legacy, legacy_scope)
    for stem, row in sorted(updates.items()):
        restored.update(restore_inputs({"artifacts": [row]}, {m for m in new if module_scope(stem, m)}))
    if legacy.get("shared_artifacts"):
        shared = {m for m in required - restored if not m.startswith(assembly.BATCH + "g10Sharp_")}
        restored.update(restore_inputs({"artifacts": legacy["shared_artifacts"]}, shared))
    if sharp_witnesses:
        from certify_g6_sharp_1023120_followup import restore_witness
        for i in (78, 79, 80):
            restore_witness(i, sharp_witnesses / f"g6-sharp-1023120-witness-{i}" / "witness-olean.tar.gz")
        restored.update(supplemental)
    if missing := sorted(required - restored):
        raise ValueError(f"Approved archives missing {len(missing)} guarded proof modules: {missing[:20]}")
    os.environ.pop("GH_TOKEN", None)

    support = set(modules) - direct
    ends = support - {dep for m in support for dep in imports(m)}
    assembly.lake("build", *(f"+{module}:olean" for module in sorted(ends)))
    patched = dict((path, (original, rewritten))
                   for path, original, rewritten in explicit_data_imports(root, modules, sliced))
    try:
        for module in modules:
            if module not in direct or module in restored:
                continue
            source = source_for(module)
            path = root / source
            if path in patched:
                path.write_text(patched[path][1], encoding="utf-8")
            dest = LIB / source.with_suffix(".olean")
            dest.parent.mkdir(parents=True, exist_ok=True)
            assembly.lake("env", "lean", "-DautoImplicit=false", "-o", str(dest), str(source))
        verify_task.run_lean(verify_task.find_lake(), verify_task.lean_source(checks))
    finally:
        for path, (original, _) in patched.items():
            path.write_bytes(original)

    write_archive(root, direct, output)
    head = assembly.git("rev-parse", "HEAD")
    write_manifest(root, output, verified_head=head, source_revision=head,
                   group=task, checks=[item.declaration for item in checks])
    print(f"{task}: reused {len(restored)} checked products with zero numerical replay.", flush=True)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--task", choices=("G6-6", "G6-8", "G6-9"), required=True)
    parser.add_argument("--legacy", type=Path, required=True)
    parser.add_argument("--updates", type=Path, required=True)
    parser.add_argument("--output", type=Path)
    parser.add_argument("--check-only", action="store_true")
    parser.add_argument("--sharp-witnesses", type=Path)
    args = parser.parse_args()
    if not args.output and not args.check_only:
        parser.error("--output is required when sealing a proof")
    legacy = json.loads(args.legacy.read_text(encoding="utf-8"))
    if legacy["task"] != args.task:
        parser.error("the legacy plan must match the target")
    updates = json.loads(args.updates.read_text(encoding="utf-8"))[args.task]
    seal(args.task, legacy, updates, args.output, args.check_only, args.sharp_witnesses)


if __name__ == "__main__":
    main()
