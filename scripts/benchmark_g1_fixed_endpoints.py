"""Compare the same G1-2 LowData certificate with its original and fixed-point checkers."""

from argparse import ArgumentParser
import json
import os
from pathlib import Path
from statistics import median
import subprocess
from tempfile import TemporaryDirectory
from time import perf_counter

ROOT = Path(__file__).resolve().parents[1]
MODULE = "FivePointEnergy.Tasks.G1.Task_G1_2"
SOURCE_DIR = Path(*MODULE.split("."))
CELLS = SOURCE_DIR / "Cells.lean"
SAMPLE = SOURCE_DIR / "LowData.lean"
OUTPUT = Path(".lake/build/lib/lean") / SAMPLE.with_suffix(".olean")
AUDIT = f"""import Verification.AxiomAudit
import {MODULE}.LowData
open {MODULE}.Cells
example : PosOnGrid lowRows 512 6144 := lowPos
#audit_axioms lowPos
"""


def git_source(ref, path):
    return subprocess.check_output(["git", "show", f"{ref}:{path.as_posix()}"], cwd=ROOT)


def run(*args):
    subprocess.run(args, cwd=ROOT, env=os.environ | {"LEAN_NUM_THREADS": "1"}, check=True)


def benchmark(baseline):
    cells = ROOT / CELLS
    original = git_source(baseline, CELLS)
    candidate = cells.read_bytes()
    if original == candidate:
        raise ValueError("The original and candidate checkers are identical")
    if git_source(baseline, SAMPLE) != (ROOT / SAMPLE).read_bytes():
        raise ValueError("The LowData numerical witness file differs from the baseline")

    timings = {"original": [], "fixed_point": []}
    run("lake", "build", "+Verification.AxiomAudit:olean",
        "+FivePointEnergy.Tasks.G4.Task_G4_4.DyadicPower:olean")
    with TemporaryDirectory(prefix="g1-endpoint-benchmark-") as tempdir:
        temp = Path(tempdir)
        audit = temp / "Audit.lean"
        audit.write_text(AUDIT, encoding="utf-8")
        memory = temp / "peak-kib.txt"
        try:
            for round_no, pair in enumerate(
                (("original", "fixed_point"), ("fixed_point", "original")), 1
            ):
                for variant in pair:
                    cells.write_bytes(original if variant == "original" else candidate)
                    run("lake", "build", f"+{MODULE}.Rows:olean")
                    start = perf_counter()
                    run("/usr/bin/time", "-f", "%M", "-o", str(memory),
                        "lake", "env", "lean", "-j", "1", "-DautoImplicit=false",
                        "-o", str(OUTPUT), str(SAMPLE))
                    elapsed = perf_counter() - start
                    run("lake", "env", "lean", "-j", "1", f"--root={temp}", str(audit))
                    timings[variant].append(elapsed)
                    print(json.dumps({
                        "round": round_no,
                        "checker": variant,
                        "seconds": round(elapsed, 3),
                        "peak_rss_kib": int(memory.read_text().strip()),
                    }), flush=True)
        finally:
            cells.write_bytes(candidate)

    original_seconds = median(timings["original"])
    candidate_seconds = median(timings["fixed_point"])
    print(json.dumps({
        "original_median_seconds": round(original_seconds, 3),
        "fixed_point_median_seconds": round(candidate_seconds, 3),
        "speedup": round(original_seconds / candidate_seconds, 3),
    }), flush=True)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--baseline", required=True, help="Git revision of the original checker")
    benchmark(parser.parse_args().baseline)
