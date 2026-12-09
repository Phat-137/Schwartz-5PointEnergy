"""Compare unchanged Replay sources with the baseline and optimized grouped checker."""

from argparse import ArgumentParser
import json
import os
from pathlib import Path
import re
import subprocess
from time import perf_counter


ROOT = Path(__file__).resolve().parents[1]
GROUPED = b"FivePointEnergy.Tasks.G6.GroupedOppositeBound"
BATCHES = "FivePointEnergy.Tasks.G6.Batches"
SAMPLES = {
    "sharp": ("g10Sharp_root0_0133120", "Replay157"),
    "flat": ("g5Flat_root0_1023120", "Replay046"),
}
AXIOMS = {"propext", "Classical.choice", "Quot.sound"}


def measure(source, directory):
    lean = ["lake", "env", "lean", "-j", "1", "-DautoImplicit=false",
            f"--root={source.parent}", "-o", str(directory / "sample.olean"), str(source)]
    rss = directory / "peak-kib.txt"
    command = ["/usr/bin/time", "-f", "%M", "-o", str(rss), *lean] if os.name != "nt" else lean
    output = directory / "lean.log"
    with output.open("w", encoding="utf-8") as log:
        started = perf_counter()
        process = subprocess.run(command, cwd=ROOT, stdout=log, stderr=subprocess.STDOUT)
        seconds = perf_counter() - started
    text = output.read_text(encoding="utf-8")
    if process.returncode:
        raise RuntimeError(text)
    reports = re.findall(r"depends on axioms: \[([^]]*)\]|does not depend on any axioms", text, re.S)
    if any({axiom.strip() for axiom in names.split(",") if axiom.strip()} - AXIOMS for names in reports):
        raise ValueError("Unexpected axiom in the grouped replay")
    return len(reports), round(seconds, 3), int(rss.read_text().strip()) if rss.exists() else None


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--sample", required=True, choices=SAMPLES)
    parser.add_argument("--rounds", type=int, default=1)
    parser.add_argument("--output", required=True, type=Path)
    args = parser.parse_args()
    if args.rounds < 1:
        parser.error("--rounds must be positive")
    os.environ["LEAN_NUM_THREADS"] = "1"
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    root, name = SAMPLES[args.sample]
    module = f"{BATCHES}.{root}"
    source = (ROOT / Path(*module.split(".")) / f"{name}.lean").read_text(encoding="utf-8")
    declarations = re.findall(r"(?m)^theorem (part\d+)\s*:", source)
    grouped = source.count(".grouped")
    if not declarations or not grouped:
        raise ValueError(f"The grouped sample changed: {module}.{name}")
    destination = output / f"{name}.lean"
    audit = "\n".join(f"#print axioms {module}.{part}" for part in declarations)
    destination.write_text(source + "\n" + audit + "\n", encoding="utf-8")
    shape = ROOT / Path(*module.split(".")) / "ShapeReplay.lean"
    baseline = shape.read_bytes()
    newline = b"\r\n" if b"\r\n" in baseline else b"\n"
    original_import = b"public import " + GROUPED
    names = (b"GroupedOppositeBound.check", b"GroupedOppositeBound.sound")
    if any(baseline.count(name) != 1 for name in (original_import, *names)):
        raise ValueError(f"The grouped ShapeReplay entry points changed: {shape}")
    candidate = baseline.replace(original_import, original_import + newline + original_import + b"Fast")
    for name in names:
        candidate = candidate.replace(name, name.replace(b".", b"Fast."))
    rows = []
    try:
        for round_number in range(1, args.rounds + 1):
            order = [("baseline", baseline), ("candidate", candidate)]
            if round_number % 2 == 0:
                order.reverse()
            for label, code in order:
                shape.write_bytes(code)
                subprocess.run(["lake", "build", f"+{module}.Base:olean"], cwd=ROOT, check=True)
                directory = output / f"{label}-{round_number}"
                directory.mkdir(parents=True, exist_ok=True)
                checks, seconds, peak = measure(destination, directory)
                if checks != len(declarations):
                    raise ValueError(f"Expected {len(declarations)} axiom audits, got {checks}")
                rows.append(dict(sample=f"{root}/{name}", variant=label, round=round_number,
                                 grouped_leaves=grouped, theorem_checks=checks, seconds=seconds,
                                 peak_rss_kib=peak))
                print(json.dumps(rows[-1]), flush=True)
                (output / "results.json").write_text(json.dumps(rows, indent=2) + "\n", encoding="utf-8")
    finally:
        shape.write_bytes(baseline)


if __name__ == "__main__":
    main()
