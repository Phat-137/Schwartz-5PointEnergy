"""Reassemble the current G6-7 theorem from the accepted proof archives."""
from argparse import ArgumentParser
from pathlib import Path
from tempfile import TemporaryDirectory
import json
import re
import shutil
import tarfile
import time
import zipfile

import certify_g6_assembly as assembly
import certify_g6_flat_shared_support as shared
from g6.proof_archive import LOCK_FILES, binary_module, write_manifest
from g6.proof_imports import LIB, dependency_reader, dependency_order, guarded_modules, shared_checkers, write_archive
import verify_g6_flat_bulk as archive
import verify_task

ROOT = assembly.ROOT
TOP = "FivePointEnergy.Tasks.G6.Task_G6_7"
PREFIX = assembly.BATCH + "g5Flat_root0_"
UPDATES = ("0133131", "1023020", "1023120")
NUMBERED = re.compile(r"\.(?:Replay|DualBatch|Leaf)\d+$")


def update_root(module):
    return next((root for root in UPDATES
                 if module == PREFIX + root or module.startswith(PREFIX + root + ".")), None)


def verify_sources(plan, historical, dependencies):
    paths = [assembly.source_for(m).as_posix()
             for m in dependency_order(ROOT, sorted(historical), dependencies)]
    paths += sorted(set(LOCK_FILES) | {"Verification/AxiomAudit.lean"})
    paths = sorted(set(paths))
    changed = []
    for start in range(0, len(paths), 100):
        changed.extend(assembly.git("diff", "--name-only", plan["old_source"], "HEAD", "--",
                                    *paths[start:start + 100]).splitlines())
    if changed:
        raise ValueError(f"The previously checked replay source changed: {changed}")
    if assembly.git("rev-parse", "HEAD^") != plan["base"]:
        raise ValueError("The current theorem sources are on a different base revision")


def build_plan(plan):
    dependencies = dependency_reader(ROOT)
    modules = dependency_order(ROOT, [TOP], dependencies)
    support_checkers = shared_checkers(ROOT, modules)
    numeric = guarded_modules(ROOT, modules, support_checkers)
    replay_dependent = set()
    for module in modules:
        if module in numeric or set(dependencies(module)) & replay_dependent:
            replay_dependent.add(module)
    support = [m for m in modules if (not m.startswith(assembly.BATCH) or m in support_checkers)
               and m != TOP and m not in replay_dependent]
    support_deps = set(dependency_order(ROOT, support, dependencies))
    reusable = {m for m in modules if m.startswith(assembly.BATCH) or m in replay_dependent}
    reusable -= support_deps | {TOP}
    sliced = {PREFIX + row["slice"] for row in plan["legacy"] if "slice" in row}
    sealed_scope = {}
    for row in plan["sealed"]:
        if "root" in row:
            prefix = PREFIX + row["root"]
            scope = {m for m in reusable if m == prefix or m.startswith(prefix + ".")}
        else:
            scope = set(row["modules"])
        if not scope or not scope <= reusable:
            raise ValueError(f"{row['name']}: archive scope outside the comparison")
        sealed_scope[row["name"]] = scope
    sealed = set().union(*sealed_scope.values())
    legacy = {m for m in reusable if not update_root(m)} - sliced - {m + ".Data" for m in sliced} - sealed
    verify_sources(plan, legacy, dependencies)

    expected_new = {m for row in plan["new"] for m in row["modules"]}
    if len(expected_new) != sum(len(row["modules"]) for row in plan["new"]):
        raise ValueError("The new archives assign more than one provider to a Lean module")
    expected_overlap = {m for m in reusable if update_root(m) and NUMBERED.search(m)} - expected_new
    if not expected_new <= reusable or not expected_overlap <= numeric:
        raise ValueError("The new root and numerical archives no longer match the import graph")
    if support_deps & numeric:
        raise ValueError("The normal Lake build would recompile an already checked numerical proof")
    if not support_checkers <= support_deps:
        raise ValueError("A parameterized checker was omitted from Lake support")
    print(f"Building {len(support_checkers)} exact parameterized checkers through Lake for their executable IR.",
          flush=True)
    checks = verify_task.read_checks(ROOT / "TASKS.md", "G6-7")
    if len(checks) != 1 or checks[0].module != TOP:
        raise ValueError("The registered G6-7 acceptance changed")
    print(f"Source compatibility verified for {len(legacy)} legacy modules in scope.", flush=True)
    print(f"Expected {len(expected_new)} modules from #354 and {len(expected_overlap)} unchanged "
          f"numerical modules under the three renewed roots.", flush=True)
    return modules, numeric, support, support_deps, legacy, sliced, expected_overlap, sealed_scope, checks


def restore_legacy(zipped, wanted, restored):
    if zipped.namelist() != ["shard-oleans.tar.gz"]:
        raise ValueError("Unexpected #345 legacy archive layout")
    members = set()
    with zipped.open("shard-oleans.tar.gz") as stream, tarfile.open(fileobj=stream, mode="r|gz") as payload:
        for item in payload:
            module = binary_module(item.name)
            if not item.isfile() or item.name in members:
                raise ValueError(f"Invalid or duplicate legacy proof product: {item.name}")
            members.add(item.name)
            if module not in wanted:
                continue
            if item.name in restored:
                raise ValueError(f"Duplicate restored proof product: {item.name}")
            target = ROOT / item.name
            target.parent.mkdir(parents=True, exist_ok=True)
            with payload.extractfile(item) as source, target.open("wb") as out:
                shutil.copyfileobj(source, out)
            restored.add(item.name)


def restore(plan, legacy, overlap, sealed_scope):
    restored = set()
    deadline = time.monotonic() + 35 * 60
    with TemporaryDirectory(prefix="g6-flat-current-") as workspace:
        filename = Path(workspace) / "proof.zip"
        for group in ("legacy", "new", "retained", "sealed"):
            for row in plan[group]:
                wanted = (legacy if group == "legacy" else set(row["modules"]) if group == "new"
                          else sealed_scope[row["name"]] if group == "sealed"
                          else {m for m in overlap if update_root(m) == row["root"]})
                if group == "retained":
                    wanted -= {binary_module(p) for p in restored if p.endswith(".olean")}
                    if not wanted:
                        continue
                if group == "legacy" and "modules" in row:
                    wanted &= set(row["modules"])
                    shared.source_check(row)
                archive.download(row, filename, deadline, attempts=6)
                with zipfile.ZipFile(filename) as package:
                    if group == "legacy":
                        restore_legacy(package, wanted, restored)
                    else:
                        if sorted(package.namelist()) != ["shard-manifest.json", "shard-oleans.tar.gz"]:
                            raise ValueError(f"Unexpected proof archive layout: {row['name']}")
                        manifest = json.loads(package.read("shard-manifest.json"))
                        if group == "new" and (manifest.get("verified_head") != plan["bulk_product"]
                                             or manifest.get("source_revision") != plan["bulk_source"]
                                             or manifest.get("group") != row["group"]):
                            raise ValueError(f"Archive from a different version: {row['name']}")
                        with package.open("shard-oleans.tar.gz") as payload:
                            found = archive.restore_tar(payload, manifest, wanted, restored)
                        if group == "new" and found != wanted:
                            raise ValueError(f"Missing proofs from {row['name']}: {sorted(wanted - found)}")
                filename.unlink()
    return {binary_module(p) for p in restored if p.endswith(".olean")}


def compile_layers(modules, numeric, support, support_deps, restored, sliced):
    if missing := numeric - restored:
        raise ValueError(f"Approved archives have no product for {len(missing)} numerical proofs: "
                         f"{sorted(missing)[:12]}")
    assembly.lake("build", "+Verification.AxiomAudit", *(f"+{m}:olean" for m in support))
    print(f"Restored {len(restored)} checked modules including {len(numeric)} numerical modules.", flush=True)
    timings = {}
    for module in modules:
        if module in support_deps | restored:
            continue
        if module in numeric:
            raise ValueError(f"Attempted numerical recompilation: {module}")
        source = ROOT / assembly.source_for(module)
        original = None
        if module.endswith(".Data") and module.removesuffix(".Data") in sliced:
            stem = module.removesuffix(".Data")
            imports = "".join(f"import {m}\n" for m in modules if m.startswith(stem + ".Replay"))
            original = source.read_bytes()
            text = source.read_text(encoding="utf-8-sig")
            text = re.sub(rf"^(?:(?:public|private) )?import {re.escape(stem)}\.Replay\d+[ \t]*\n",
                          "", text, flags=re.M)
            anchor = f"public import {stem}.Base\n"
            if not imports or text.count(anchor) != 1:
                raise ValueError(f"No unambiguous Replay assembly point: {module}")
            source.write_text(text.replace(anchor, anchor + imports), encoding="utf-8")
        try:
            timings[module] = archive.compile_one(module)
        finally:
            if original is not None:
                source.write_bytes(original)
    return timings


def seal(groups, base, output, timings):
    def product_size(module):
        path = ROOT / LIB / Path(*module.split(".")).with_suffix(".olean")
        return sum(p.stat().st_size for suffix in ("", ".private", ".server")
                   if (p := path.with_name(path.name + suffix)).is_file())

    sizes = {module: product_size(module) for module in groups}
    if any(size == 0 for size in sizes.values()):
        raise ValueError("A sealed module is missing its compiled proof")
    buckets = [set() for _ in range(8)]
    weights = [0] * len(buckets)
    # Balance by actual bytes so the receiver can stream bounded, disjoint inputs.
    for module in sorted(groups, key=lambda m: (-sizes[m], m)):
        j = min(range(len(buckets)), key=weights.__getitem__)
        buckets[j].add(module)
        weights[j] += sizes[module]
    for j, bucket in enumerate(buckets, 1):
        part = output / f"part-{j:02}"
        write_archive(ROOT, bucket, part)
        write_manifest(ROOT, part, verified_head=base, source_revision=base,
                       group=f"g6-7-optimized-domain-inputs-{j:02}",
                       checks=[TOP + ".proof"], build_seconds=timings)
        print(f"Part {j}: {len(bucket)} inputs, {weights[j - 1] / 2**20:.1f} MiB before compression",
              flush=True)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("plan", type=Path)
    parser.add_argument("--check-only", action="store_true")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    plan = json.loads(args.plan.read_text(encoding="utf-8"))
    modules, numeric, support, support_deps, legacy, sliced, overlap, sealed_scope, checks = build_plan(plan)
    if args.check_only:
        return
    if not args.output:
        parser.error("--output is required to seal the verified inputs")
    restored = restore(plan, legacy, overlap, sealed_scope)
    timings = compile_layers(modules, numeric, support, support_deps, restored, sliced)
    verify_task.run_lean(verify_task.find_lake(), verify_task.lean_source(checks))
    base = plan["base"]
    # Leave out the public delivery wrapper; the final branch has a new independently checked wrapper.
    sealed = (restored | set(timings)) - {TOP}
    if not numeric <= sealed:
        raise ValueError("The sealed archive does not contain every guarded numerical proof")
    if assembly.git("diff", "--name-only"):
        raise ValueError("Sources must match the checked checkout before sealing")
    seal(sealed, base, args.output, timings)
    print(f"Sealed {len(sealed)} checked inputs for the G6-7 FullDomainComparison; "
          f"no numerical replay. Verified {TOP}.proof and transitive axioms.", flush=True)



if __name__ == "__main__":
    main()
