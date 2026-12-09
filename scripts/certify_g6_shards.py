"""Verify independent, maintainer-planned G6 deliveries and export their compiled proofs."""
from argparse import ArgumentParser
from pathlib import Path
import json
import os
import re
import subprocess
import time
from urllib.error import HTTPError

import certify_g6_assembly as assembly
from g6.proof_archive import REVISION, verify_archive, write_manifest
from g6.proof_imports import LIB, certificate_module, dependency_order, dependency_reader, guarded_modules
from g6.proof_imports import ordinary_support, shared_checkers, source_for, write_archive
import verify_task

ROOT = assembly.ROOT
GROUP_ID = re.compile(r"[a-z0-9][a-z0-9-]{0,62}")
REPOSITORY = re.compile(r"[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+")
ARTIFACT_DIGEST = re.compile(r"sha256:[0-9a-f]{64}")
MAX_ESTIMATE_MINUTES = 55


def load_plan(path, head):
    data = json.loads(path.read_text(encoding="utf-8-sig"))
    if not REVISION.fullmatch(head) or data["head"] != head:
        raise ValueError("The verification plan targets a different PR revision")
    groups = data["groups"]
    if not isinstance(groups, dict) or not groups:
        raise ValueError("Supply at least one G6 proof group")
    seen = set()
    for group_id, group in groups.items():
        estimate = group["estimated_minutes"]
        if (not GROUP_ID.fullmatch(group_id) or type(estimate) is not int
                or not 1 <= estimate <= MAX_ESTIMATE_MINUTES):
            raise ValueError(f"{group_id}: estimate must be 1 to {MAX_ESTIMATE_MINUTES} minutes")
        slices = [tuple(entry) for entry in group["slices"]]
        if not slices or any(len(entry) != 2 for entry in slices) or len(set(slices)) != len(slices):
            raise ValueError(f"{group_id}: list distinct [task, slice] pairs")
        if seen.intersection(slices):
            raise ValueError(f"{group_id}: a slice was already assigned")
        seen.update(slices)
        for item in group.get("artifacts", []):
            if (not REPOSITORY.fullmatch(item["repository"])
                    or type(item["id"]) is not int or item["id"] <= 0
                    or not ARTIFACT_DIGEST.fullmatch(item["digest"])):
                raise ValueError(f"{group_id}: invalid checked artifact reference")
            if "legacy_source" in item and not REVISION.fullmatch(item["legacy_source"]):
                raise ValueError(f"{group_id}: invalid legacy artifact source revision")
    return groups


def compare_legacy_sources(revision, modules):
    files = sorted({source_for(module).as_posix() for module in dependency_order(ROOT, modules)}
                   | {"lean-toolchain", "lakefile.toml", "lake-manifest.json"})
    for start in range(0, len(files), 80):
        changed = assembly.git("diff", "--name-only", revision, "HEAD", "--", *files[start:start + 80])
        if changed:
            raise ValueError(f"Legacy proof inputs changed since {revision}: {changed}")


def restore_inputs(group, required, *, rebound=(), reviewed_sources=None):
    restored = set()
    for artifact in group.get("artifacts", []):
        # Do not fetch an unrelated or redundant archive once its required inputs are present.
        remaining = required - restored
        if not remaining:
            break
        target = remaining & set(artifact["modules"]) if "modules" in artifact else remaining
        if not target:
            continue
        artifact_ref = (artifact["id"], artifact["digest"], artifact.get("name", ""))
        for attempt in range(4):
            try:
                package = assembly.download_artifact(artifact["repository"], artifact_ref)
                break
            except HTTPError as error:
                if error.code not in {429, 502, 503, 504} or attempt == 3:
                    raise
                time.sleep(5 * (attempt + 1))
        legacy = artifact.get("legacy_source")
        selected = verify_archive(package, ROOT, target, allow_legacy=legacy is not None,
                                  reviewed_sources=reviewed_sources if target.intersection(rebound) else None)
        modules = {name.removeprefix(LIB.as_posix() + "/").removesuffix(".olean").replace("/", ".")
                   for name in selected if name.endswith(".olean")}
        if legacy and modules:
            compare_legacy_sources(legacy, modules)
        for name, data in selected.items():
            path = ROOT / name
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_bytes(data)
        if "modules" in artifact and target - modules:
            raise ValueError(f"Archive {artifact['id']} is missing its assigned proof modules")
        restored.update(modules)
        if "modules" in artifact:
            print(f"Restored {len(modules)} proof modules from archive {artifact['id']}", flush=True)
    return restored


def build(group_id, group, head, output, check_only):
    if assembly.git("rev-parse", "HEAD^2") != head:
        raise ValueError("The checked-out PR does not match the approved head")
    check_entries = [f"{task}/{slice_id}" for task, slice_id in group["slices"]]
    checks = [check for task, slice_id in group["slices"] for check in verify_task.g6_slice_checks(task, slice_id)]
    targets = {check.module for check in checks}
    imports = dependency_reader(ROOT)
    modules = dependency_order(ROOT, sorted(verify_task.required_modules(checks)), imports)
    if targets - set(modules) or any(not certificate_module(module) for module in targets):
        raise ValueError(f"{group_id}: expected concrete G6 proof modules for all registered slices")
    approved_checkers = shared_checkers(ROOT, modules)
    guarded = guarded_modules(ROOT, modules, approved_checkers)
    changed_paths = set(assembly.git("diff", "--name-only", "HEAD^1", "HEAD", "--", "*.lean").splitlines())
    fresh = set() if group.get("assemble_only", False) else {
        module for module in guarded if source_for(module).as_posix() in changed_paths
    }
    guaranteed = guarded - fresh
    if guaranteed and not group.get("artifacts"):
        raise ValueError(f"{group_id}: existing numerical dependencies require their approved archives: "
                         f"{sorted(guaranteed)}")
    print(f"{group_id}: {len(targets)} registered interfaces, {len(fresh)} new numerical modules, "
          f"{len(guaranteed)} existing numerical inputs", flush=True)
    if check_only:
        return

    restored = restore_inputs(group, guarded | targets)
    if missing := guaranteed - restored:
        raise ValueError(f"{group_id}: existing numerical proofs are unavailable: {sorted(missing)}")
    # The remaining steps execute Lean proof code from the reviewed PR.
    os.environ.pop("GH_TOKEN", None)
    os.environ["LEAN_NUM_THREADS"] = "1"
    support = ordinary_support(modules, imports, approved_checkers)
    support_ends = support - {dep for module in support for dep in imports(module)}
    if support_ends:
        assembly.lake("build", *(f"+{m}:olean" for m in sorted(support_ends)))
    timings = {}
    for module in modules:
        if module in support or module in restored:
            continue
        src = source_for(module)
        dest = LIB / Path(*module.split(".")).with_suffix(".olean")
        (ROOT / dest).parent.mkdir(parents=True, exist_ok=True)
        print(f"{group_id}: building {module}", flush=True)
        start = time.monotonic()
        subprocess.run(["lake", "env", "lean", "-DautoImplicit=false", "-o", str(dest), str(src)],
                       cwd=ROOT, check=True)
        timings[module] = round(time.monotonic() - start, 3)
        print(f"{group_id}: built {module} in {timings[module]:.3f} seconds", flush=True)
    verify_task.run_lean(verify_task.find_lake(), verify_task.lean_source(checks))
    outputs = set(timings) | (restored & targets)
    write_archive(ROOT, outputs, output)
    revision = os.environ.get("G6_REVIEWED_MERGE") or assembly.git("rev-parse", "HEAD")
    write_manifest(ROOT, output, verified_head=head, source_revision=revision,
                   group=group_id, checks=check_entries, build_seconds=timings)


def main():
    p = ArgumentParser(description=__doc__)
    p.add_argument("plan", type=Path)
    p.add_argument("head")
    p.add_argument("--group")
    p.add_argument("--output", type=Path)
    modes = p.add_mutually_exclusive_group()
    modes.add_argument("--check-only", action="store_true")
    modes.add_argument("--legacy-sources", action="store_true")
    args = p.parse_args()
    groups = load_plan(args.plan, args.head)
    if args.legacy_sources:
        if args.group is None:
            p.error("--group is required for --legacy-sources")
        refs = {(entry["repository"], entry["legacy_source"])
                for entry in groups[args.group].get("artifacts", []) if "legacy_source" in entry}
        for repository, revision in sorted(refs):
            print(repository, revision)
    elif args.group is None:
        print(json.dumps(list(groups)))
    else:
        if not args.check_only and args.output is None:
            p.error("--output is required to verify a group")
        build(args.group, groups[args.group], args.head, args.output, args.check_only)


if __name__ == "__main__":
    main()
