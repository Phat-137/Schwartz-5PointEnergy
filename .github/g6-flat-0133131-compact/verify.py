"""Reuse the accepted flat-quintic root archive to check three replacements."""
from argparse import ArgumentParser
import json
from pathlib import Path
import re
import subprocess
import sys
import time
from urllib.error import HTTPError

ROOT = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(ROOT / "scripts"))

import certify_g6_assembly as assembly
from g6.proof_archive import LOCK_FILES, write_manifest
from g6.proof_imports import LIB, dependency_order, guarded_modules, source_for, write_archive
import verify_task

FORK = "qq290637843/Schwartz-5PointEnergy"
SOURCE = "4bb4f5a47fa08a8c54801c66f0a7de48a7b94391"
ARCHIVE = (
    16134860685,
    "sha256:bdc8b8686b5a910237cfe613d7180161d7d7ddb5e962a3e2f4c5576cd05529a8",
    "shard-g5Flat-batch-009",
)
STEM = assembly.BATCH + "g5Flat_root0_0133131"
REBUILD = {
    STEM,
    *(f"{STEM}.{name}" for name in (
        "Data", "DualReplacement", "DualBatch085", "DualBatch086", "DualBatch087",
        "Replay904", "Replay908", "Replay909", "Replay1152", "Replay1153",
    )),
}
REMOVED = {f"{STEM}.Replay{i}" for i in (900,901,902,903,905,906,907,992,993,994,995)}
VERDICT = "batch-g5Flat-root0-0133131"


def plan(base):
    order = dependency_order(ROOT, [STEM])
    in_scope = {module for module in order if module == STEM or module.startswith(STEM + ".")}
    if not REBUILD <= in_scope or REMOVED & in_scope:
        raise ValueError("Unexpected root proof import graph")
    roster = source_for(STEM).with_suffix(".json").as_posix()
    expected = {source_for(m).as_posix() for m in (REBUILD - {STEM}) | REMOVED} | {roster}
    edits = set(assembly.git("diff", "--name-only", base, "HEAD", "--", "*.lean", "*.json", *LOCK_FILES).splitlines())
    if edits != expected:
        raise ValueError(f"Unexpected edited Lean inputs: {edits ^ expected}")
    if json.loads((ROOT / roster).read_text(encoding="utf-8"))["leaf_counts"] != [48396]:
        raise ValueError("Unexpected terminal count")
    replay_leaves = sum(len(re.findall(r"\.leaf\b", (ROOT / source_for(m)).read_text(encoding="utf-8")))
                        for m in in_scope if re.search(r"\.Replay\d+$", m))
    dual_leaves = sum(bool(re.search(r"\.DualBatch\d+$", m)) for m in in_scope)
    if replay_leaves + dual_leaves != 48396:
        raise ValueError("Replay files and dual witness counts disagree with the roster")
    sources = sorted({source_for(module).as_posix() for module in order if module not in REBUILD} | set(LOCK_FILES))
    for first in range(0, len(sources), 100):
        changed = assembly.git("diff", "--name-only", SOURCE, "HEAD", "--", *sources[first:first + 100])
        if changed:
            raise ValueError(f"Previously checked sources differ from the approved artifact: {changed}")
    support = [module for module in order if module not in in_scope]
    if guarded_modules(ROOT, support):
        raise ValueError("Unexpected numerical dependency outside the reviewed root")
    reuse = in_scope - REBUILD
    print(f"Root certificate validated against run 47984868202: {len(reuse)} reusable modules; "
          f"11 retired Replay files; 48,396 terminal leaves.", flush=True)
    return order, reuse, support


def restore(reuse):
    pinned = {"repository": FORK, "artifacts": [ARCHIVE]}
    for attempt in range(8):
        try:
            found = assembly.restore(pinned, reuse)
            break
        except HTTPError as error:
            if error.code not in (429,503) or attempt == 7:
                raise
            delay = min((attempt + 1) * 10, 60)
            print(f"Artifact read returned HTTP {error.code}; retry in {delay} s", flush=True)
            time.sleep(delay)
    if found != reuse:
        raise ValueError(f"Missing approved compiled modules: {sorted(reuse - found)}")


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("base")
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    order, reuse, support = plan(args.base)
    if args.output is None:
        return
    assembly.lake("build", "+Verification.AxiomAudit:olean", *(f"+{m}:olean" for m in support))
    restore(reuse)
    elapsed = {}
    for module in order:
        if module not in REBUILD:
            continue
        source = source_for(module)
        binary = LIB / source.with_suffix(".olean")
        binary.parent.mkdir(parents=True, exist_ok=True)
        start = time.monotonic()
        subprocess.run(["/usr/bin/time","--format=peak_rss_kib=%M","lake","env","lean",
                        "-DautoImplicit=false","-o",str(binary),str(source)],cwd=ROOT,check=True)
        elapsed[module] = round(time.monotonic() - start, 2)
        print(f"Built {module} in {elapsed[module]} s",flush=True)
    checks = verify_task.g6_batch_checks("G6-7", VERDICT)
    verify_task.run_lean(verify_task.find_lake(), verify_task.lean_source(checks))
    print(f"Verified the exact BatchComparison type and transitive axioms for {VERDICT}",flush=True)
    write_archive(ROOT, reuse | REBUILD, args.output)
    product = assembly.git("rev-parse", "HEAD^")
    write_manifest(ROOT,args.output,verified_head=product,source_revision=product,group=VERDICT,
                   checks=[check.declaration for check in checks],build_seconds=elapsed)


if __name__ == "__main__":
    main()
