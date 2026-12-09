"""Compare the current sparse bound with endpoint selection on exact G6 witnesses."""

from argparse import ArgumentParser
import json
from pathlib import Path
import re
import statistics
import subprocess

from benchmark_rule_g6_pilot import audit_log, audit_source, measure
from g6.proof_imports import IMPORT

PILOT = "FivePointEnergy.Tasks.G6.GeometryDual.SparseEndpointPilot"
ROOTS = Path("FivePointEnergy/Tasks/G6/Batches")
SAMPLES = (
    ROOTS / "g3_root0_1023031" / "Followup0000.lean",
    ROOTS / "g10Sharp_root0_0023120" / "DualBatch027.lean",
    ROOTS / "g10Sharp_root0_0023120" / "DualBatch387.lean",
)


def candidate(source):
    updated, imports = re.subn(
        r"(?m)^public import FivePointEnergy\.Tasks\.G6\.GeometryDual\.RuleCertificate$",
        "public import " + PILOT,
        source,
    )
    updated, checks = re.subn(r"\bRules\.check\b", "Rules.checkEndpoint", updated)
    updated, proofs = re.subn(r"\bRules\.sound\b", "Rules.soundEndpoint", updated)
    if (imports, checks, proofs) != (1, 1, 1):
        raise ValueError("The sample no longer has its original rule checker entry points")
    return updated


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--rounds", type=int, choices=(2, 3, 4), default=3)
    args = parser.parse_args()
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    sources = {sample: sample.read_text(encoding="utf-8") for sample in SAMPLES}
    support = {PILOT} | {module for source in sources.values() for module in IMPORT.findall(source)}
    subprocess.run(["lake", "build", *(f"+{module}:olean" for module in sorted(support))], check=True)
    executable = subprocess.check_output(["elan", "which", "lean"], text=True).strip()
    results = []
    for sample, original in sources.items():
        inputs = {"original": original, "endpoint": candidate(original)}
        for round_no in range(args.rounds):
            versions = list(inputs) if round_no % 2 == 0 else list(reversed(inputs))
            for version in versions:
                folder = output / sample.stem / version
                path = folder / sample
                path.parent.mkdir(parents=True, exist_ok=True)
                audited, count = audit_source(original, inputs[version])
                path.write_text(audited, encoding="utf-8")
                log = folder / f"run-{round_no + 1}.log"
                seconds, rss = measure(
                    [executable, "-j", "1", "-DautoImplicit=false", f"--root={folder}",
                     "-o", str(path.with_suffix(".olean")), str(path)],
                    log,
                )
                audit_log(log, count)
                row = dict(sample=sample.parent.name + "/" + sample.stem, version=version,
                           round=round_no + 1, seconds=seconds, peak_rss_bytes=rss,
                           checked_declarations=count)
                print(json.dumps(row), flush=True)
                results.append(row)
    (output / "results.json").write_text(json.dumps(results, indent=2) + "\n", encoding="utf-8")
    for sample in dict.fromkeys(row["sample"] for row in results):
        times = {version: statistics.median(
                    row["seconds"] for row in results if row["sample"] == sample and row["version"] == version
                 ) for version in ("original", "endpoint")}
        print(f"{sample}: original {times['original']:.3f}s, endpoint {times['endpoint']:.3f}s")


if __name__ == "__main__":
    main()
