"""Replay the sparse arithmetic of saved G6 LP witnesses over exact fractions."""

import argparse
import hashlib
import json
import time
from collections import Counter
from fractions import Fraction as Q
from pathlib import Path



def exact(candidate, apply_terms=True, omitted=frozenset()):
    residual = [Q(int(10 <= i < 20)) for i in range(50)]
    lower = Q(0)
    bounds = [(Q(a), Q(b)) for a, b in candidate["bounds"]]
    if len(bounds) != 50 or any(a > b for a, b in bounds):
        raise ValueError("invalid dual bounds")
    for index, row in enumerate(candidate["witness"] if apply_terms else []):
        if index in omitted:
            continue
        multiplier = Q(row["multiplier"])
        if multiplier < 0:
            raise ValueError("negative multiplier")
        lower += multiplier * Q(row["rhs"])
        for i, coefficient in row["entries"]:
            if not 0 <= i < 50:
                raise ValueError(f"invalid variable {i}")
            residual[i] -= multiplier * Q(coefficient)
    return lower + sum(min(r * a, r * b) for r, (a, b) in zip(residual, bounds))


def number(value):
    return format(float(Q(value)), ".17g")


def export(work, paths):
    metadata = []
    with (work / "cpp_parallel_dual_input.tsv").open("w", encoding="ascii") as out:
        for path in paths:
            raw = path.read_bytes()
            loaded = json.loads(raw)
            source_hash = hashlib.sha256(raw).hexdigest()
            target = loaded["target"]
            for offset, candidate in enumerate(loaded["fixtures"]):
                for keep_terms in (True, False):
                    metadata.append({"source": str(path), "sha256": source_hash,
                                     "offset": offset, "keepTerms": keep_terms})
                    witness = candidate["witness"] if keep_terms else []
                    print(len(metadata) - 1, target, len(witness), file=out)
                    for left, right in candidate["bounds"]:
                        print(number(left), number(right), file=out)
                    for row in witness:
                        terms = [value for i, c in row["entries"] for value in (i, number(c))]
                        print(number(row["multiplier"]), number(row["rhs"]), len(row["entries"]),
                              *terms, file=out)
    (work / "cpp_parallel_dual_index.json").write_text(json.dumps(metadata), encoding="utf-8")
    print(f"Exported {len(metadata)} sparse arithmetic records")


def verify(work, filename):
    picked = {}
    for line in filename.read_text().splitlines():
        index, *omitted = map(int, line.split())
        if index in picked or len(set(omitted)) != len(omitted):
            raise ValueError("duplicate candidate or omitted row")
        picked[index] = set(omitted)
    metadata = json.loads((work / "cpp_parallel_dual_index.json").read_text(encoding="utf-8"))
    exact_cases = set()
    by_root = Counter()
    drops_by_root = Counter()
    shrank = total_rows = 0
    data = {}
    started = time.perf_counter()
    with (work / "cpp_parallel_dual_exact.jsonl").open("w", encoding="utf-8") as out:
        for i, entry in enumerate(metadata):
            source = entry["source"]
            if source not in data:
                raw = Path(source).read_bytes()
                if hashlib.sha256(raw).hexdigest() != entry["sha256"]:
                    raise ValueError(f"source changed between phases: {source}")
                data[source] = json.loads(raw)
            original = data[source]["fixtures"][entry["offset"]]
            margin = exact(original, entry["keepTerms"]) - Q(data[source]["target"])
            if entry["keepTerms"] and margin != Q(original["margin"]):
                raise ValueError(f"margin differs in {source} at index {entry['offset']}")
            if margin > 0:
                exact_cases.add(i)
                by_root[f"{source}/{original['root']}"] += 1
                omitted = picked.get(i, set())
                if any(not 0 <= row < len(original["witness"]) for row in omitted):
                    raise ValueError("omitted row outside witness")
                new_margin = exact(original, entry["keepTerms"], omitted) - Q(data[source]["target"]) if omitted else margin
                if new_margin <= 0:
                    raise ValueError(f"pruned witness {i} lost strict positivity")
                shrank += bool(omitted)
                total_rows += len(original["witness"]) if entry["keepTerms"] else 0
                drops_by_root[f"{source}/{original['root']}"] += len(omitted)
                print(json.dumps({
                    **entry, "id": i, "root": original["root"], "address": original["address"],
                    "target": data[source]["target"], "margin": str(new_margin),
                    "sourceMargin": str(margin), "omittedRows": sorted(omitted),
                    "oldLeaves": original["oldLeaves"], "screenedPositive": i in picked,
                }), file=out)
    report = {
        "screened": len(metadata), "selected": len(picked), "exactPositive": len(exact_cases),
        "falsePositives": len(picked.keys() - exact_cases), "falseNegatives": len(exact_cases - picked.keys()),
        "prunedWitnesses": shrank, "sourceWitnessRows": total_rows, "omittedRows": sum(drops_by_root.values()),
        "omittedBySourceAndRoot": dict(drops_by_root),
        "exactAuditSeconds": time.perf_counter() - started, "exactBySourceAndRoot": dict(by_root),
    }
    (work / "cpp_parallel_dual_report.json").write_text(json.dumps(report, indent=2) + "\n", encoding="utf-8")
    print(json.dumps(report, indent=2))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("action", choices=["export", "verify"])
    parser.add_argument("--work", required=True, type=Path, help="Directory for generated files")
    parser.add_argument("--fixture", action="append", type=Path, default=[],
                        help="Exact rational fixture JSON; pass this option once per file")
    parser.add_argument("--selection", type=Path, help="Selected row removals printed by the C++ executable")
    args = parser.parse_args()
    if args.action == "export":
        if not args.fixture or args.selection:
            parser.error("export needs at least one --fixture")
        args.work.mkdir(parents=True, exist_ok=True)
        export(args.work, [path.resolve() for path in args.fixture])
    else:
        if not args.selection or args.fixture:
            parser.error("verify needs one --selection")
        verify(args.work, args.selection)
