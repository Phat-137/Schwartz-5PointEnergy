"""Compare the full and triangular frame checks on identical Replay inputs."""
from argparse import ArgumentParser
import json
import os
from pathlib import Path
import subprocess

from benchmark_rule_g6_pilot import BATCHES, audit_source, audit_log, git_source, measure


BASELINE = "521bdad5f48dab048322a26cf5686ef7c9dfc70a"
CHECKER = Path("FivePointEnergy/Tasks/G6/TightFrameReplay.lean")
SAMPLES = {
    "cubic-1023020": ("g3_root0_1023020", "Replay122"),
    "cubic-1022031": ("g3_root0_1022031", "Replay47"),
}


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--lean-executable", required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--sample", choices=SAMPLES, action="append")
    parser.add_argument("--rounds", type=int, default=2)
    args = parser.parse_args()
    if args.rounds < 1:
        parser.error("--rounds must be positive")
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    selected = args.sample or list(SAMPLES)
    if len(set(selected)) != len(selected):
        parser.error("each --sample may occur once")
    candidate = CHECKER.read_bytes()
    variants = {"old": git_source(BASELINE, CHECKER).encode("utf-8"), "triangular": candidate}
    if variants["old"].splitlines() == candidate.splitlines():
        raise ValueError("The triangular checker is identical to the baseline")

    samples = {}
    support = []
    for name in selected:
        batch, replay = SAMPLES[name]
        path = BATCHES / batch / (replay + ".lean")
        source = git_source(BASELINE, path)
        if path.read_text(encoding="utf-8").splitlines() != source.splitlines():
            raise ValueError(f"Replay changed from the baseline: {path}")
        samples[name] = (path, *audit_source(source, source))
        module = ".".join((BATCHES / batch / "Base").parts)
        support.append(f"+{module}:olean")

    rows = []
    try:
        for round in range(args.rounds):
            order = list(variants) if round % 2 == 0 else list(reversed(variants))
            for variant in order:
                CHECKER.write_bytes(variants[variant])
                subprocess.run(["lake", "build", *support], check=True,
                               env=os.environ | {"LEAN_NUM_THREADS": "1"})
                for name, (path, source, expected) in samples.items():
                    directory = output / f"{round + 1}-{variant}-{name}"
                    dest = directory / path
                    dest.parent.mkdir(parents=True, exist_ok=True)
                    dest.write_text(source, encoding="utf-8", newline="\n")
                    log = directory / "lean.log"
                    seconds, peak = measure(
                        [args.lean_executable, "-j", "1", "-DautoImplicit=false", f"--root={directory}",
                         "-o", str(dest.with_suffix(".olean")), str(dest)], log)
                    audit_log(log, expected)
                    rows.append(dict(sample=name, variant=variant, round=round+1,
                                     seconds=seconds, peak_rss_bytes=peak, theorem_checks=expected))
                    print(json.dumps(rows[-1]), flush=True)
                    (output / "results.json").write_text(json.dumps(rows, indent=2) + "\n", encoding="utf-8")
    finally:
        CHECKER.write_bytes(candidate)


if __name__ == "__main__":
    main()
