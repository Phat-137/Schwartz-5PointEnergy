from pathlib import Path
import json
import subprocess
import sys
import time
import tarfile

import verify_task

STEM = "FivePointEnergy/Tasks/G6/Batches"
SHARED = f"{STEM}/g4_root0_1012023.lean"
POWER = "FivePointEnergy/Tasks/G6/GeometryDual/Power.lean"
BASE = "aad42a8e89862a0b7021be1397e952825721f531"
POTENTIALS = [("G6-6", "g4"), ("G6-8", "g6"), ("G6-9", "g10Sharp")]
LIB = Path(".lake/build/lib/lean")

def main():
    arm, out = sys.argv[1:]
    out = Path(out)
    out.mkdir(parents=True, exist_ok=True)
    sources = [SHARED, *(f"{STEM}/{p}_root0_1012023.lean" for _, p in POTENTIALS[1:])]
    if arm == "baseline":
        Path(SHARED).write_bytes(subprocess.check_output(["git", "show", f"{BASE}:{SHARED}"]))
    elif arm == "whole-box":
        sources = [POWER, *(f"{STEM}/g4_root0_1012023/WholeRoot_{p}.lean" for _, p in POTENTIALS), *sources]
    else:
        raise ValueError(arm)
    elapsed = 0.0
    metrics = {}
    artifacts = []
    for src in sources:
        result = LIB / Path(src).with_suffix(".olean")
        result.parent.mkdir(parents=True, exist_ok=True)
        elapsed_path = out / "time.tmp"
        subprocess.run(["/usr/bin/time", "-f", "%e %M", "-o", str(elapsed_path), "lean",
                        "-DautoImplicit=false", "-o", str(result), src], check=True)
        wall, rss = elapsed_path.read_text().split()
        elapsed += float(wall)
        metrics[src] = {"seconds": float(wall), "max_rss_kib": int(rss)}
        artifacts.extend(p for p in result.parent.glob(result.name+"*") if p.is_file())
        print(f"{arm}: {src}: {wall} seconds, {rss} KiB", flush=True)
    elapsed_path.unlink()
    checks = [check for task, pot in POTENTIALS for check in
              verify_task.g6_batch_checks(task, f"batch-{pot}-root0-1012023")]
    start = time.monotonic()
    verify_task.run_lean(verify_task.find_lake(), verify_task.lean_source(checks))
    verdict = {"arm": arm, "compile_wall_s": elapsed, "audit_wall_s": time.monotonic()-start,
               "modules": metrics}
    (out / "metrics.json").write_text(json.dumps(verdict, indent=2)+"\n")
    with tarfile.open(out/"shard-oleans.tar.gz","w:gz") as bundle:
        for f in artifacts:
            bundle.add(f, arcname=f.as_posix())
    print(json.dumps(verdict), flush=True)

if __name__ == "__main__":
    main()
