"""Benchmark only the two witness modules, with the same Lean build inputs and audit."""
from argparse import ArgumentParser
import json
import os
from pathlib import Path
import re
import subprocess
from time import perf_counter

import verify_task

BASELINE = "117569c3547c104d142183cc9003262d15b1a088"
BATCH = "FivePointEnergy.Tasks.G6.Batches."
SAMPLES = {
    BATCH + "g3_root0_1023031.Followup0000": (".g3", BATCH + "g3_root0_1023031", "FollowupDual"),
    BATCH + "g10Sharp_root0_0023120.DualBatch387": (".g10Sharp", BATCH + "g10Sharp_root0_0023120", "DualReplacement"),
}


def run(command, log, env):
    start = perf_counter()
    with log.open("w", encoding="utf-8") as output:
        p = subprocess.run(command, stdout=output, stderr=subprocess.STDOUT, env=env, timeout=300)
    elapsed = round(perf_counter() - start, 3)
    if p.returncode:
        print(log.read_text(encoding="utf-8", errors="replace")[-16000:], flush=True)
        raise subprocess.CalledProcessError(p.returncode, command)
    return elapsed


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--rounds", type=int, default=3)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--only", choices=("old", "compact"))
    parser.add_argument("--sample", choices=("Followup0000", "DualBatch387"))
    parser.add_argument("--reverse", action="store_true", help="Start with the compact version")
    parser.add_argument("--lean-executable", help="Use a direct Lean executable with the supplied LEAN_PATH")
    args = parser.parse_args()
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    lean = [args.lean_executable] if args.lean_executable else [verify_task.find_lake(), "env", "lean"]
    prefix = lean + ["-DautoImplicit=false"]
    lake_env = os.environ | {"LEAN_NUM_THREADS": "1"}
    measurements = []
    for name, (potential, batch, namespace) in SAMPLES.items():
        path = Path(*name.split(".")).with_suffix(".lean")
        if args.sample and path.stem != args.sample:
            continue
        sources = {
            "old": subprocess.check_output(["git", "show", f"{BASELINE}:{path.as_posix()}"]),
            "compact": path.read_bytes(),
        }
        old_statement = None
        case = path.stem
        for tag, data in sources.items():
            statement = re.search(r"^theorem (cert\d+) : StrictOnBlock \.(\w+) \(boxAt (\[.*\])\) := by$",
                                  data.decode().replace("\r\n", "\n"), re.M).groups()
            if old_statement is None:
                old_statement = statement
            assert statement == old_statement and "."+statement[1] == potential
            dir_ = output / case / tag
            source = dir_ / path
            source.parent.mkdir(parents=True, exist_ok=True)
        declaration = f"{batch}.{namespace}.{old_statement[0]}"
        expected = (f"FivePointEnergy.TaskStatements.G6.StrictOnBlock {potential} "
                    f"({batch}.boxAt {old_statement[2]})")
        audit = f"example : {expected} := {declaration}"
        for trial in range(args.rounds):
            order = ["old", "compact"] if (trial + args.reverse) % 2 == 0 else ["compact", "old"]
            tags = [args.only] if args.only else order
            for tag in tags:
                dir_ = output / case / tag
                source = dir_ / path
                text = sources[tag].decode("utf-8").replace("\r\n", "\n")
                source.write_text(text.rstrip() + "\n\n" + audit + "\n",encoding="utf-8")
                seconds = run(prefix + ["--root=" + str(dir_), "-o", str(source.with_suffix(".olean")),
                                       str(source)], dir_ / f"accept-{trial}.log", lake_env)
                log = (dir_ / f"accept-{trial}.log").read_text(encoding="utf-8",errors="replace")
                axiom_report = re.search(r"depends on axioms: \[([^\]]*)\]", log, re.S)
                if axiom_report is None:
                    raise ValueError(f"Missing axiom report for {declaration}")
                axioms = {name.strip() for name in axiom_report[1].split(",")}
                if not axioms <= {"propext", "Classical.choice", "Quot.sound"}:
                    raise ValueError(f"Unexpected axioms for {declaration}: {axioms}")
                rec = dict(sample=case, potential=potential, version=tag, round=trial + 1,
                           lines=len(sources[tag].splitlines()), acceptance_seconds=seconds)
                print(json.dumps(rec,ensure_ascii=False),flush=True)
                measurements.append(rec)
                (output/"results.json").write_text(json.dumps(measurements,indent=2)+"\n",encoding="utf-8")


if __name__ == "__main__":
    main()
