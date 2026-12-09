"""Accept only the changed G6 proof fragments, keeping per-root timing and archives."""
from argparse import ArgumentParser
from collections import defaultdict
import json
import os
from pathlib import Path
import re
import subprocess
import tempfile
from time import perf_counter

from g6.proof_archive import write_manifest
from g6.proof_imports import LIB, dependency_order, dependency_reader, write_archive
from migrate_g6_rule_certificates import BASELINE, FILENAME, G6, originals, render, shape

ROOT = Path(__file__).resolve().parents[1]
ROOT_GROUP_SIZE = 32
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}
NUMERIC_LEAF = re.compile(r"/(?:Replay|Followup|DualBatch|Leaf)\d+\.lean$")


def git(*args):
    return subprocess.check_output(["git", *args], cwd=ROOT, text=True).strip()


def groups():
    changed = git("diff", "--name-only", BASELINE, "HEAD", "--", G6).splitlines()
    if any(re.search(r"/Replay\d+\.lean$", path) for path in changed):
        raise ValueError("A Replay source differs from the baseline")
    per_root = defaultdict(list)
    for name in changed:
        if FILENAME.search(name):
            path = Path(name)
            per_root[path.parent].append(path)
    return {
        f"{root.name}-{start // ROOT_GROUP_SIZE + 1:02}": paths[start:start + ROOT_GROUP_SIZE]
        for root, paths in sorted(per_root.items())
        for start in range(0, len(paths), ROOT_GROUP_SIZE)
    }


def module_name(path):
    return ".".join(path.with_suffix("").parts)


def declared_names(source):
    namespace = None
    for item in shape(source):
        if item.startswith("namespace "):
            namespace = item.split()[1]
        elif namespace:
            yield f"{namespace}.{item.split()[1]}"
        else:
            raise ValueError("Export without a namespace")


def workspace_targets(paths):
    imports = dependency_reader(ROOT)
    names = {module_name(p) for p in paths}
    order = dependency_order(ROOT, sorted(names), imports)
    parents = set(order) - names
    # No dependency may silently trigger an unchanged proof fragment.
    for name in names:
        for dep in imports(name):
            if dep in names:
                raise ValueError(f"Dependent benchmark leaves {name} and {dep}")
    for dep in parents:
        if NUMERIC_LEAF.search("/" + dep.replace(".", "/") + ".lean"):
            raise ValueError(f"Unchanged numerical dependency {dep}")
    return sorted({dep for name in names for dep in imports(name) if dep in parents})


def run(command, log=None):
    start = perf_counter()
    if log:
        with log.open("w", encoding="utf-8") as stream:
            proc = subprocess.run(command, stdout=stream, stderr=subprocess.STDOUT, check=False)
        if proc.returncode:
            raise RuntimeError(log.read_text(encoding="utf-8", errors="replace")[-10000:])
    else:
        subprocess.run(command, check=True)
    return round(perf_counter() - start, 3)


def check_group(group, paths, output, lean):
    records = []
    names = set()
    output.mkdir(parents=True, exist_ok=True)
    with tempfile.TemporaryDirectory(prefix="g6-rules-") as scratch:
        scratch = Path(scratch).resolve()
        for index, (path, old) in enumerate(originals(paths)):
            new = path.read_text(encoding="utf-8")
            expected, count = render(old)
            if expected != new:
                raise ValueError(f"{path} is not the result of exact matching against the old witness")
            before, after = list(declared_names(old)), list(declared_names(new))
            if not after or before != after:
                raise ValueError(f"Changed theorem declarations in {path}")
            module = module_name(path)
            if names.intersection(after):
                raise ValueError(f"Duplicate theorem declaration in {path}")
            names.update(after)
            entry = {
                "path": path.as_posix(), "root": group, "rows": count, "theorems": len(after),
                "old_bytes": len(old.encode()), "new_bytes": len(new.encode()),
                "old_lines": len(old.splitlines()), "new_lines": len(new.splitlines()),
            }
            prior_file = scratch / path
            new_output = LIB / path.with_suffix(".olean")
            new_output.parent.mkdir(parents=True, exist_ok=True)
            modes = [("new", path, new_output, ROOT)]
            if index == 0:
                prior_file.parent.mkdir(parents=True, exist_ok=True)
                prior_file.write_text(old, encoding="utf-8", newline="\n")
                modes.insert(0, ("old", prior_file, prior_file.with_suffix(".olean"), scratch))
            for tag, source, compiled, root in modes:
                elapsed = run([lean, "-DautoImplicit=false", f"--root={root}", "-o",
                               str(compiled), str(source)], scratch / "compile.log")
                entry[f"{tag}_seconds"] = elapsed
            records.append(entry)
            print(json.dumps(entry), flush=True)

        # Audit the actual compiled exports without elaborating their certificates again.
        audit = scratch / "Axioms.lean"
        audit.write_text(
            "\n".join(f"import {module_name(path)}" for path in paths) + "\n\n" +
            "\n".join(f"#print axioms {decl}" for decl in sorted(names)) + "\n",
            encoding="utf-8", newline="\n")
        audit_log = scratch / "axioms.log"
        run([lean, f"--root={scratch}", str(audit)], audit_log)
        reports = re.findall(r"depends on axioms: \[([^\]]*)\]|does not depend on any axioms",
                             audit_log.read_text(encoding="utf-8"), re.S)
        if len(reports) != len(names):
            raise ValueError("An exported theorem has no axiom report")
        for report in reports:
            if {s.strip() for s in report.split(",") if s.strip()} - ALLOWED:
                raise ValueError(f"Unexpected axiom in {group}: {report}")

    result = {"head": git("rev-parse", "HEAD"), "baseline": BASELINE,
              "group": group, "files": records}
    (output / "timing.json").write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    archive = output / "archive"
    write_archive(ROOT, {module_name(path) for path in paths}, archive)
    write_manifest(ROOT, archive, verified_head=result["head"], source_revision=result["head"],
                   group=group, checks=names,
                   build_seconds={module_name(Path(row["path"])): row["new_seconds"] for row in records})


def summarize(directory, expected):
    by_root = defaultdict(list)
    seen = set()
    head = git("rev-parse", "HEAD")
    for path in directory.rglob("timing.json"):
        batch = json.loads(path.read_text(encoding="utf-8"))
        group = batch["group"]
        if group in seen or group not in expected or batch["head"] != head:
            raise ValueError(f"Unexpected timing artifact {path}")
        seen.add(group)
        by_root[group.rsplit("-", 1)[0]].extend(batch["files"])
    count = sum(len(rows) for rows in by_root.values())
    print(f"Accepted groups **{len(seen)}/{len(expected)}**. Accepted Lean modules **{count}**.\n")
    print("| Root | Modules | Removed Lean lines | Removed bytes | New replay total (s) | Timing pairs | Paired old (s) | Paired new (s) |")
    print("| --- | ---: | ---: | ---: | ---: | ---: | ---: | ---: |")
    for root, rows in [*sorted(by_root.items()), ("Total", [r for rows in by_root.values() for r in rows])]:
        pairs = [r for r in rows if "old_seconds" in r]
        lines = sum(r["old_lines"] - r["new_lines"] for r in rows)
        size = sum(r["old_bytes"] - r["new_bytes"] for r in rows)
        new = sum(r["new_seconds"] for r in rows)
        old_pair = sum(r["old_seconds"] for r in pairs)
        new_pair = sum(r["new_seconds"] for r in pairs)
        print(f"| {root} | {len(rows)} | {lines} | {size} | {new:.2f} | {len(pairs)} | {old_pair:.2f} | {new_pair:.2f} |")
    if missing := sorted(set(expected) - seen):
        print("\nMissing groups: " + ", ".join(missing))


def main():
    os.chdir(ROOT)
    p = ArgumentParser(description=__doc__)
    p.add_argument("command", choices=["plan", "support", "accept", "summary"])
    p.add_argument("--group")
    p.add_argument("--output", type=Path)
    p.add_argument("--lean-executable")
    p.add_argument("--timing", type=Path)
    p.add_argument("--expected", type=json.loads)
    args = p.parse_args()
    if args.command == "summary":
        if args.timing is None or args.expected is None:
            p.error("Pass --timing and --expected to summary")
        summarize(args.timing, args.expected)
        return
    batches = groups()
    if args.command == "plan":
        if not batches or len(batches) > 256:
            raise ValueError(f"Cannot launch matrix with {len(batches)} groups")
        print(json.dumps(list(batches), separators=(",", ":")))
        return
    selected = batches[args.group]
    if args.command == "support":
        print("\n".join(f"+{module}:olean" for module in workspace_targets(selected)))
        return
    if not args.lean_executable or not args.output:
        p.error("Pass --lean-executable and --output to accept")
    workspace_targets(selected)
    check_group(args.group, selected, args.output.resolve(), args.lean_executable)


if __name__ == "__main__":
    main()
