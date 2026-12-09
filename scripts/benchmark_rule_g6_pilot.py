"""Time and audit only the four G6 trial fragments."""
from argparse import ArgumentParser
import ctypes
import json
import os
from pathlib import Path
import re
import subprocess
from time import perf_counter

from g6.pilot.generate_rules import compact_moment

ORIGINAL = "117569c35"
COMPACT = "67be3981c"
BATCHES = Path("FivePointEnergy/Tasks/G6/Batches")
SAMPLES = {
    "Followup0000": "g3_root0_1023031",
    "DualBatch387": "g10Sharp_root0_0023120",
    "DualBatch027": "g10Sharp_root0_0023120",
    "Replay598": "g10Sharp_root0_0023120",
}
AXIOMS = {"propext", "Classical.choice", "Quot.sound"}
DECLARATION = re.compile(r"^theorem (\w+) : (StrictOnBlock .+) :=(?: by)?$", re.M)


def git_source(commit, path):
    return subprocess.check_output(["git", "show", f"{commit}:{path.as_posix()}"]).decode("utf-8")


def measure(command, log):
    """Return elapsed time and peak resident memory of the Lean process."""
    if os.name == "nt":
        from ctypes import wintypes

        class MemoryCounters(ctypes.Structure):
            _fields_ = [("cb", wintypes.DWORD), ("faults", wintypes.DWORD)] + [
                (field, ctypes.c_size_t) for field in (
                    "peak", "resident", "peak_paged", "paged", "peak_non_paged",
                    "non_paged", "pagefile", "peak_pagefile",
                )
            ]

        get_memory = ctypes.WinDLL("psapi", use_last_error=True).GetProcessMemoryInfo
        get_memory.argtypes = [wintypes.HANDLE, ctypes.POINTER(MemoryCounters), wintypes.DWORD]
    else:
        peak_file = log.with_suffix(".rss")
        command = ["/usr/bin/time", "-f", "%M", "-o", str(peak_file), *command]
    with log.open("w", encoding="utf-8") as output:
        start = perf_counter()
        with subprocess.Popen(command, stdout=output, stderr=subprocess.STDOUT,
                              env=os.environ | {"LEAN_NUM_THREADS": "1"}) as process:
            try:
                status = process.wait(timeout=900)
            except subprocess.TimeoutExpired:
                process.kill()
                process.wait()
                raise
            elapsed = perf_counter() - start
            if os.name == "nt":
                memory = MemoryCounters()
                memory.cb = ctypes.sizeof(memory)
                if not get_memory(int(process._handle), ctypes.byref(memory), memory.cb):
                    raise ctypes.WinError(ctypes.get_last_error())
                peak_bytes = memory.peak
            else:
                peak_bytes = int(peak_file.read_text().strip().splitlines()[-1]) * 1024
    if status:
        raise RuntimeError(log.read_text(encoding="utf-8", errors="replace")[-16000:])
    return round(elapsed, 3), peak_bytes


def audit_source(original, source):
    """Type-check and audit each original exported declaration."""
    declarations = DECLARATION.findall(original)
    if not declarations or DECLARATION.findall(source) != declarations:
        raise ValueError("Exported strict comparison declarations changed")
    source = re.sub(r"^#print axioms .*$", "", source, flags=re.M)
    ends = list(re.finditer(r"^end(?: [^\n]+)?$", source, re.M))
    anchor = ends[0].start()
    checks = []
    for decl, prop in declarations:
        checks.extend((f"example : {prop} := {decl}", f"#print axioms {decl}"))
    return source[:anchor] + "\n".join(checks) + "\n\n" + source[anchor:], len(declarations)


def audit_log(log, expected):
    reports = re.findall(r"depends on axioms: \[([^\]]*)\]|does not depend on any axioms",
                         log.read_text(encoding="utf-8", errors="replace"), re.S)
    if len(reports) != expected:
        raise ValueError(f"Expected {expected} axiom reports, got {len(reports)} in {log}")
    for report in reports:
        unexpected = {name.strip() for name in report.split(",") if name.strip()} - AXIOMS
        if unexpected:
            raise ValueError(f"Unexpected axioms in {log}: {unexpected}")


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--lean-executable", required=True, help="Path to the actual Lean executable")
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("--sample", choices=SAMPLES)
    parser.add_argument("--version", choices=("original", "compact", "rules"), action="append")
    parser.add_argument("--rounds", type=int, default=1)
    args = parser.parse_args()
    output = args.output.resolve()
    output.mkdir(parents=True, exist_ok=True)
    lean = args.lean_executable
    prior = output / "results.json"
    rows = json.loads(prior.read_text()) if prior.exists() else []
    versions = args.version or ("original", "compact", "rules")
    for run in range(args.rounds):
        for case, batch in SAMPLES.items():
            if args.sample and case != args.sample:
                continue
            rel = BATCHES / batch / f"{case}.lean"
            original = git_source(ORIGINAL, rel)
            for version in (versions if run % 2 == 0 else versions[::-1]):
                if version == "rules":
                    source = rel.read_text(encoding="utf-8")
                elif version == "original":
                    source = original
                elif case == "DualBatch027":
                    source = compact_moment(rel)
                else:
                    source = git_source(COMPACT, rel)
                trial = sum(row["sample"] == case and row["version"] == version for row in rows) + 1
                folder = output / case / version
                dest = folder / rel
                dest.parent.mkdir(parents=True, exist_ok=True)
                audit, checks = audit_source(original, source)
                dest.write_text(audit, encoding="utf-8", newline="\n")
                log = folder / f"accept-{trial}.log"
                seconds, peak = measure([lean, "-DautoImplicit=false", f"--root={folder}",
                                         "-o", str(dest.with_suffix(".olean")), str(dest)], log)
                audit_log(log, checks)
                row = dict(sample=case, version=version, round=trial, source_bytes=len(source.encode()),
                           theorem_checks=checks, seconds=seconds, peak_rss_bytes=peak)
                rows.append(row)
                print(json.dumps(row), flush=True)
                prior.write_text(json.dumps(rows, indent=2) + "\n", encoding="utf-8")


if __name__ == "__main__":
    main()
