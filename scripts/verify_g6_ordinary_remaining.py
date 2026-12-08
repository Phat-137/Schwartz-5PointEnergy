"""Check updated ordinary G6 certificates, using sealed proofs for unchanged fragments."""
import argparse
import io
import json
import os
import re
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory
import time
import zipfile

import certify_g6_assembly as assembly
from g6.proof_archive import binary_module, verify_archive, write_manifest
from g6.proof_imports import LIB, dependency_order, dependency_reader, guarded_modules, source_for, write_archive
import verify_task

ROOT = assembly.ROOT
TASK = {"g4": "G6-6", "g5Flat": "G6-7", "g6": "G6-8"}

def restore_unchanged(target, donor, archive_base, required):
    if not required:
        return set()
    restored = set()
    with TemporaryDirectory(prefix="ordinary-baseline-") as directory:
        old = Path(directory) / "base"
        subprocess.run(["git", "worktree", "add", "--detach", str(old), archive_base], cwd=ROOT, check=True)
        try:
            for row in donor:
                missing = required - restored
                if not missing:
                    break
                reference = (row["id"], row["digest"], row["name"])
                package = assembly.download_artifact(row["repository"], reference)
                try:
                    selected = verify_archive(package, old, missing)
                except ValueError as original:
                    try:
                        selected = verify_archive(package, ROOT, missing)
                    except ValueError:
                        raise original
                for name, data in selected.items():
                    path = ROOT / name
                    path.parent.mkdir(parents=True, exist_ok=True)
                    path.write_bytes(data)
                    if name.endswith(".olean"):
                        restored.add(binary_module(name))
                print(f"{target}: {len(restored)}/{len(required)} checked fragments restored", flush=True)
        finally:
            subprocess.run(["git", "worktree", "remove", str(old)], cwd=ROOT, check=True)
    if missing := required - restored:
        raise ValueError(f"{target}: approved archives don't cover {sorted(missing)}")
    return restored

def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("target")
    parser.add_argument("--plan", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--check-only", action="store_true")
    parser.add_argument("--chunk", type=int)
    parser.add_argument("--fresh-artifacts", type=Path)
    args = parser.parse_args()
    plan = json.loads(args.plan.read_text(encoding="utf-8"))
    row = plan["roots"][args.target]
    pot, path = args.target.split("-", 1)
    checks = verify_task.g6_slice_checks(TASK[pot], f"batch-{pot}-root0-{path}")
    targets = verify_task.required_modules(checks)
    imports = dependency_reader(ROOT)
    ordered = dependency_order(ROOT, targets, imports)
    sources = [s.replace("\\", "/") for s in row["sources"]]
    fresh = {str(Path(s).with_suffix("")).replace(os.sep, ".") for s in sources}
    declared = set(row["archiveModules"])
    rebuilt = {Path(path).with_suffix("").as_posix().replace("/", ".")
               for path in row.get("rebuildArchives", [])}
    if not rebuilt <= declared:
        raise ValueError("Every repair must replace a previously archived module")
    declared -= rebuilt
    fresh |= rebuilt
    protected = guarded_modules(ROOT, ordered)
    direct_root = f"FivePointEnergy.Tasks.G6.Batches.{pot}_root0_{path}"
    direct = {m for m in ordered if m == direct_root or m.startswith(direct_root + ".")}
    if not fresh <= direct or not declared <= direct or fresh & declared:
        raise ValueError(f"{args.target}: the manifest must name distinct source and archived modules")
    for m in declared:
        parts = source_for(m).as_posix()
        before = subprocess.check_output(["git", "show", f"{plan['archive_base']}:{parts}"], cwd=ROOT).replace(b"\r\n",b"\n")
        after = (ROOT / parts).read_bytes()
        peer = re.compile(rb"(?m)^(?:public |private )?import " + re.escape(direct_root.encode()) + rb"\.Replay\d+\s*\n")
        if peer.sub(b"", before) != after.replace(b"\r\n",b"\n") and before != after.replace(b"\r\n",b"\n"):
            raise ValueError(f"Archived proof body differs for {m}")
    nested = {m for m in direct if m.split(".")[-1].startswith(("Replay","DualBatch"))}
    if nested != fresh | declared:
        raise ValueError(f"{args.target}: incomplete partition; {sorted(nested-fresh-declared)}")
    guarded_outside = protected - direct
    if guarded_outside:
        raise ValueError(f"{args.target}: unexpected fixed numerical dependencies {sorted(guarded_outside)}")
    print(f"{args.target}: {len(fresh)} updated proof fragments, {len(declared)} archived fragments.",flush=True)
    if args.check_only:
        return
    restored = set()
    if args.chunk is None:
        restored = restore_unchanged(args.target, plan["artifacts"][pot], plan["archive_base"], declared)
        if args.fresh_artifacts is not None:
            built = set()
            for artifact in args.fresh_artifacts.glob(f"ordinary-{args.target}-chunk-*"):
                package=io.BytesIO()
                with zipfile.ZipFile(package,"w") as zipped:
                    for name in ("shard-manifest.json","shard-oleans.tar.gz"):
                        zipped.write(artifact/name, name)
                for name,data in verify_archive(package.getvalue(), ROOT, fresh-built).items():
                    path=ROOT/name
                    path.parent.mkdir(parents=True,exist_ok=True)
                    path.write_bytes(data)
                    if name.endswith(".olean"):
                        built.add(binary_module(name))
            if missing := fresh-built:
                raise ValueError(f"Fresh proof artifacts unavailable: {sorted(missing)}")
            restored.update(built)
    else:
        chosen = {str(Path(path.replace("\\","/")).with_suffix("")).replace(os.sep,".")
                  for path in row["chunks"][args.chunk]}
        if any(direct.intersection(imports(m)) - chosen - {direct_root+".Base"} for m in chosen):
            raise ValueError(f"The selected shard has external numbered dependencies: {args.chunk}")
    os.environ.pop("GH_TOKEN", None)
    os.environ["LEAN_NUM_THREADS"] = "1"
    downstream = set(direct)
    for m in ordered:
        if downstream.intersection(imports(m)):
            downstream.add(m)
    support = set(ordered)-downstream
    ends = support - {d for m in support for d in imports(m)}
    assembly.lake("build", *(f"+{module}:olean" for module in sorted(ends)))
    timings={}
    selected = downstream if args.chunk is None else {
        module for module in dependency_order(ROOT, sorted(chosen), imports) if module in downstream
    }
    for module in ordered:
        if module not in selected or module in restored:
            continue
        source=source_for(module)
        dest=LIB/source.with_suffix(".olean")
        (ROOT/dest).parent.mkdir(parents=True,exist_ok=True)
        start=time.monotonic()
        assembly.lake("env","lean","-DautoImplicit=false","-o",str(dest),str(source))
        timings[module]=round(time.monotonic()-start,3)
        print(f"{module} {timings[module]}s",flush=True)
    if args.chunk is None:
        verify_task.run_lean(verify_task.find_lake(), verify_task.lean_source(checks))
    write_archive(ROOT, direct if args.chunk is None else chosen, args.output)
    revision=assembly.git("rev-parse","HEAD")
    write_manifest(ROOT,args.output,verified_head=revision,source_revision=revision,
                   group=args.target,checks=[item.declaration for item in checks] if args.chunk is None else [],build_seconds=timings)

if __name__=="__main__":
    main()
