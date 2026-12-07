"""Profile exactly four known Replay modules with fixed shared dependencies."""
import json
import os
from pathlib import Path
import re
import shutil
import subprocess
import sys
import time

MODULES = ("Replay033", "Replay032", "Replay031", "Replay030")
SOURCES = Path("FivePointEnergy/Tasks/G6/Batches/g5Flat_root0_1023120")
OOM_FIELDS = ("oom", "oom_kill", "oom_group_kill", "max")
MIB = 1024**2


def read_int(path):
    try:
        return int(path.read_text().strip())
    except (OSError, ValueError):
        return None


def counters(path):
    try:
        return {key: int(value) for key, value in
                (line.split() for line in path.read_text().splitlines())}
    except (OSError, ValueError):
        return {}


def cgroups():
    mount = Path("/sys/fs/cgroup")
    for line in Path("/proc/self/cgroup").read_text().splitlines():
        if line.startswith("0::"):
            current = mount / line[3:].lstrip("/")
            return [p for p in (current, *current.parents)
                    if p.is_relative_to(mount) and (p / "memory.current").exists()]
    return []


def memory(groups):
    return {str(p): {
        "current": read_int(p / "memory.current"),
        "limit": read_int(p / "memory.max"),
        "events": counters(p / "memory.events"),
    } for p in groups}


def sample(groups):
    return {"cgroups": memory(groups),
            "host_oom_kill": counters(Path("/proc/vmstat")).get("oom_kill")}


def oom_delta(before, after):
    changes = {}
    for group, previous in before["cgroups"].items():
        later = after["cgroups"][group]["events"]
        changes[group] = {k: later[k] - previous["events"][k]
                          for k in OOM_FIELDS if k in later and k in previous["events"]}
    first, last = before["host_oom_kill"], after["host_oom_kill"]
    return {"cgroups": changes, "host_oom_kill": last - first if first is not None and last is not None else None}


def rss(process, report):
    try:
        text = report.read_text()
    except OSError:
        text = ""
    match = re.search(r"Maximum resident set size \(kbytes\): (\d+)", text)
    return {"exit": process.returncode, "peak_rss_kib": int(match[1]) if match else None}


def measure(label, modules, output, groups):
    out = output / label
    out.mkdir()
    built = output.parent / "g6-compiled" / label
    built.mkdir(parents=True)
    nominal = sample(groups)
    peaks = {key: rec["current"] or 0 for key, rec in nominal["cgroups"].items()}
    start = time.monotonic()
    processes = {}
    last_report = 0.0
    for module in modules:
        source = SOURCES / (module + ".lean")
        artifacts = [(flag, str(built / (module + suffix))) for flag, suffix in
                     [("-o", ".olean"), ("-i", ".ilean"), ("-c", ".c")]]
        command = ["/usr/bin/time", "-v", "-o", str(out / (module + ".time")),
                   shutil.which("lean") or "lean", "-DautoImplicit=false",
                   str(source), *(item for pair in artifacts for item in pair)]
        with (out / (module + ".log")).open("wb") as log:
            processes[module] = subprocess.Popen(command, stdout=log, stderr=subprocess.STDOUT)
    while True:
        state = sample(groups)
        for name, rec in state["cgroups"].items():
            peaks[name] = max(peaks[name], rec["current"] or 0)
        duration = time.monotonic() - start
        done = {m: p.poll() for m, p in processes.items()}
        if duration - last_report >= 10 or (last_report == 0 and duration >= 1):
            last_report = duration
            current_mib = {k: round((v["current"] or 0) / MIB) for k, v in state["cgroups"].items()}
            print(label, f"{duration:.0f}s", "memory MiB", current_mib,
                  "OOM counters delta", oom_delta(nominal, state), "exit codes", done, flush=True)
        if all(code is not None for code in done.values()):
            break
        time.sleep(0.5)
    result = {"label":label, "wall_seconds":round(duration,2),
              "processes":{m:rss(p,out/(m+".time")) for m,p in processes.items()},
              "baseline_bytes":{k:v["current"] for k,v in nominal["cgroups"].items()},
              "sampled_peak_bytes":peaks,"events_delta":oom_delta(nominal,state)}
    (out/"result.json").write_text(json.dumps(result,indent=2)+"\n")
    print(json.dumps(result),flush=True)
    for module,p in processes.items():
        if p.returncode:
            print(module, (out/(module+".log")).read_text(errors="replace")[-2200:], flush=True)
    return result


def main():
    output = Path(sys.argv[1]).resolve()
    output.mkdir(parents=True)
    groups = cgroups()
    source = subprocess.check_output(["git","rev-parse","HEAD"],text=True).strip()
    host = [line for line in Path("/proc/meminfo").read_text().splitlines() if line.startswith("MemTotal:")]
    print("Pinned source",source,"runner CPU count",os.cpu_count(),host,"initial memory",sample(groups),flush=True)
    results = [measure("single-"+m,(m,),output,groups) for m in MODULES]
    results.append(measure("four-concurrent",MODULES,output,groups))
    (output/"summary.json").write_text(json.dumps({"source":source,"results":results},indent=2)+"\n")
    return 1 if any(p["exit"] for batch in results for p in batch["processes"].values()) else 0


if __name__=="__main__":
    raise SystemExit(main())
