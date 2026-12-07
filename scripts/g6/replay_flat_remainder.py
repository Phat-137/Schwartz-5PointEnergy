"""Verify one checkpoint of the two flat-quintic PRs on a hosted runner."""

from argparse import ArgumentParser
import json
from pathlib import Path
import re
import subprocess
import tarfile
import time


BATCHES = Path("FivePointEnergy/Tasks/G6/Batches")
LIB = Path(".lake/build/lib/lean")


def git(*args):
    return subprocess.check_output(["git", *args], text=True).strip()


def checked_stems(plan):
    if git("rev-parse", "HEAD^") != plan["base"]:
        raise ValueError("The diagnostic workflow has moved off the approved base")
    for number, delivery in plan["deliveries"].items():
        merge, head, root = (delivery[key] for key in ("merge", "head", "root"))
        if not all(re.fullmatch(r"[0-9a-f]{40}", value) for value in (merge, head)):
            raise ValueError("An exact source revision is required")
        subprocess.run(["git", "fetch", "--no-tags", "--depth=2", "origin", merge], check=True)
        if git("rev-parse", f"{merge}^2") != head:
            raise ValueError(f"PR #{number}: the reviewed head has changed")
        stem = BATCHES / f"g5Flat_root0_{root}"
        allowed = [stem.as_posix(), stem.with_suffix(".lean").as_posix(),
                   stem.with_suffix(".json").as_posix()]
        diff = git("diff", "--name-status", f"{merge}^1", merge).splitlines()
        if not diff or any(
            status != "A" or not any(path == item or path.startswith(item + "/") for item in allowed)
            for status, path in (line.split("\t") for line in diff)
        ):
            raise ValueError(f"PR #{number}: unexpected changes in reviewed merge")
        # Changes after the reviewed merge only added the unrelated G6-6/G6-8 exports.
        shared = git("diff", "--name-only", f"{merge}^1", plan["base"], "--",
                     "*.lean", "lean-toolchain", "lakefile.toml", "lake-manifest.json")
        if set(shared.splitlines()) - {
            "FivePointEnergy/Tasks/G6/Task_G6_6.lean",
            "FivePointEnergy/Tasks/G6/Task_G6_8.lean",
        }:
            raise ValueError(f"PR #{number}: reviewed Lean inputs changed: {shared}")
        subprocess.run(["git", "restore", "--source", merge, "--worktree", "--", *allowed],
                       check=True)
        print(f"PR #{number}: approved source {merge} for {head}", flush=True)


def target_for(plan, number, replay):
    delivery = plan["deliveries"][number]
    if not isinstance(replay, int) or not 0 <= replay <= delivery["last_pending"]:
        raise ValueError(f"Replay {replay} is outside the approved supplement for #{number}")
    return BATCHES / f"g5Flat_root0_{delivery['root']}" / f"Replay{replay:03d}.lean"


def validate(plan):
    expected = {(number, replay) for number, delivery in plan["deliveries"].items()
                for replay in range(delivery["last_pending"] + 1)}
    actual = [tuple(target) for group in plan["groups"] for part in group for target in part]
    if len(plan["groups"]) != 5 or len(actual) != len(expected) or set(actual) != expected:
        raise ValueError("The five groups must cover exactly the pending Replay files once")


def replay_checkpoint(plan, group, part, output):
    entries = plan["groups"][group - 1][part - 1]
    output.mkdir(parents=True)
    with tarfile.open(output / "shard-oleans.tar.gz", "w:gz") as archive:
        for number, replay in entries:
            source = target_for(plan, number, replay)
            target = LIB / source.with_suffix(".olean")
            target.parent.mkdir(parents=True, exist_ok=True)
            started = time.monotonic()
            subprocess.run(["/usr/bin/time", "--format=Peak RSS %M KiB",
                            "lean", "-DautoImplicit=false", "-o", str(target), str(source)],
                           check=True)
            if not target.is_file():
                raise FileNotFoundError(target)
            for compiled in sorted(target.parent.glob(target.name + "*")):
                if compiled.name in (target.name, target.name + ".private", target.name + ".server"):
                    archive.add(compiled, arcname=compiled.as_posix())
            print(f"PR #{number} {source.stem}: verified in {time.monotonic() - started:.1f}s",
                  flush=True)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("plan", type=Path)
    parser.add_argument("group", type=int, choices=range(1, 6))
    parser.add_argument("--prepare", action="store_true")
    parser.add_argument("--part", type=int, choices=(1, 2, 3))
    parser.add_argument("--output", type=Path)
    args = parser.parse_args()
    plan = json.loads(args.plan.read_text(encoding="utf-8"))
    validate(plan)
    if args.prepare:
        checked_stems(plan)
    else:
        replay_checkpoint(plan, args.group, args.part, args.output)


if __name__ == "__main__":
    main()
