"""Search independent G6 witness variants inside open subtrees of frozen prior passes."""

import argparse
from collections import defaultdict
from fractions import Fraction
import hashlib
import heapq
import json
from pathlib import Path
import sys
import time

from pinned_source import (
    decode_box,
    initial_box,
    pinned_checkout,
    require,
    source_folder,
    split_root,
    verify_archive,
    verify_fingerprint,
)
from search_compact import (
    TARGET,
    WITNESS_BITS,
    exact,
    require_witness,
    rows_for,
    source_records,
)


PAIR_SQUARES = 6
EXTRA_DIRECTIONS = 10


def stronger_rows(core, box, potential, mode):
    rows, bounds = rows_for(core, box, potential, PAIR_SQUARES)
    if mode == EXTRA_DIRECTIONS:
        direction, other_bounds = rows_for(core, box, potential, 3)
        require(
            bounds == other_bounds,
            "Residual search consistency check failed: bounds==other_bounds",
        )
        rows.extend(row for row in direction if row[0][0] == "directional")
    return rows, bounds


def solve(core, box, potential, mode):
    import numpy as np
    from scipy.optimize import linprog

    start = time.perf_counter()
    rows, bounds = stronger_rows(core, box, potential, mode)
    if any(lower > upper for lower, upper in bounds):
        return {"mode": mode, "status": "bounds"}
    scales = [
        max(1.0, abs(float(rhs)), *(abs(float(v)) for v in co.values()))
        for _, co, rhs in rows
    ]
    matrix = np.zeros((len(rows), 50))
    for j, ((_, co, _), scale) in enumerate(zip(rows, scales)):
        for i, value in co.items():
            matrix[j, i] = -float(value) / scale
    target = TARGET[potential]
    model = linprog(
        [int(10 <= i < 20) for i in range(50)],
        A_ub=matrix,
        b_ub=[-float(row[2]) / scale for row, scale in zip(rows, scales)],
        bounds=[(float(lower), float(upper)) for lower, upper in bounds],
        method="highs",
        options={"time_limit": 0.8},
    )
    result = {"mode": mode, "status": model.status}
    if model.success:
        vals = [
            max(0.0, -float(x) / scale)
            for x, scale in zip(model.ineqlin.marginals, scales)
        ]
        for bits in WITNESS_BITS:
            weights = [
                (i, Fraction(q, 2**bits))
                for i, v in enumerate(vals)
                if (q := round(v * 2**bits))
            ]
            margin = exact(rows, bounds, weights) - target
            if margin > 0:
                result.update(
                    witness=[(rows[i][0], str(lam)) for i, lam in weights],
                    margin=str(margin),
                    terms=len(weights),
                    bits=bits,
                )
                require_witness(rows, bounds, result, target)
                break
    result["seconds"] = time.perf_counter() - start
    return result


def candidate_history(path, roots):
    meta = json.loads(path.with_suffix(".meta.json").read_text(encoding="utf-8"))
    if any(root not in meta["roots"] for root in roots):
        raise ValueError("Requested root absent from preserved input")
    cases = defaultdict(list)
    for line in path.read_text(encoding="utf-8").splitlines():
        c = json.loads(line)
        ref = f"{c['source']}:{c['root']}"
        if ref in roots:
            cases[ref].append(c)
    return meta, cases


def root_data(repo, ref, meta, cases, core, shard_details, archive):
    potential, root = split_root(ref)
    folder = source_folder(repo, ref, archive)
    records, old, files = source_records(folder, potential)
    entry = meta["roots"][ref]
    verify_fingerprint(folder, files, entry, old)
    if "sourceHead" in meta:
        verify_archive(repo, meta["sourceHead"], folder, files)
    initial = initial_box(core, shard_details, potential, root, folder)
    existing = {}
    for c in cases:
        address = tuple(map(tuple, c["address"]))
        require(
            c["source"] == c["potential"] == potential
            and records[address] == c["scaffoldLeaves"],
            "Residual search consistency check failed: c['source']==c['potential']==potential and records[address]==c['scaffoldLeaves']",
        )
        require(
            decode_box(core, initial, address) == tuple(map(tuple, c["boxGrid"])),
            "Residual search consistency check failed: decode_box(core,initial,address)==tuple(map(tuple,c['boxGrid']))",
        )
        for name, index in meta["variants"].items():
            result = c.get(name, {})
            if "witness" in result:
                rows, bounds = rows_for(
                    core, decode_box(core, initial, address), potential, index
                )
                require_witness(rows, bounds, result, TARGET[potential])
                require(
                    address not in existing,
                    "Residual search consistency check failed: address not in existing",
                )
                existing[address] = records[address]
        if c["baselineRule"]:
            existing[address] = records[address]
    require(
        all(a[:i] not in existing for a in existing for i in range(len(a))),
        "Residual search consistency check failed: all(a[:i] not in existing for a in existing for i in range(len(a)))",
    )
    require(
        sum(existing.values())
        + entry["residualUnvisited"]
        + entry["residualUnderEight"]
        == old,
        "Residual search consistency check failed: sum(existing.values())+entry['residualUnvisited']+entry['residualUnderEight']==old",
    )
    children = defaultdict(list)
    for a in records:
        if a:
            children[a[:-1]].append(a)
    return initial, records, existing, children


def search_root(
    core, pot, root, initial, records, existing, children, limit, min_leaves, extra
):
    prior_ancestors = {a[:j] for a in existing for j in range(len(a))}
    queue = []
    leftover = 0

    def seed(a):
        nonlocal leftover
        if a in existing:
            return
        if a in prior_ancestors:
            kids = children[a]
            leftover += records[a] - sum(records[c] for c in kids)
            for c in kids:
                seed(c)
        elif records[a] >= min_leaves:
            heapq.heappush(queue, (-records[a], a))
        else:
            leftover += records[a]

    seed(())
    require(
        sum(existing.values()) + leftover + sum(-n for n, _ in queue) == records[()],
        "Residual search consistency check failed: sum(existing.values())+leftover+sum(-n for n,_ in queue)==records[()]",
    )
    accepted = {}
    output = []
    for _ in range(limit):
        if not queue:
            break
        n, a = heapq.heappop(queue)
        box = decode_box(core, initial, a)
        result = solve(core, box, pot, PAIR_SQUARES)
        fallback = None
        if extra and -n >= 32 and "witness" not in result:
            fallback = solve(core, box, pot, EXTRA_DIRECTIONS)
        selected = fallback if fallback and "witness" in fallback else result
        if "witness" in selected:
            accepted[a] = -n
        else:
            kids = [c for c in children[a] if records[c] >= min_leaves]
            leftover += -n - sum(records[c] for c in kids)
            for c in kids:
                heapq.heappush(queue, (-records[c], c))
        output.append(
            dict(
                source=pot,
                potential=pot,
                root=root,
                address=a,
                boxGrid=box,
                sourceLeaves=-n,
                radialMomentsSquares=result,
                directional=fallback,
            )
        )
    for a in accepted:
        require(
            a not in prior_ancestors,
            "Residual search consistency check failed: a not in prior_ancestors",
        )
        require(
            all(a[:i] not in existing and a[:i] not in accepted for i in range(len(a))),
            "Residual search consistency check failed: all(a[:i] not in existing and a[:i] not in accepted for i in range(len(a)))",
        )
    require(
        sum(existing.values())
        + sum(accepted.values())
        + leftover
        + sum(-n for n, _ in queue)
        == records[()],
        "Residual search consistency check failed: sum(existing.values())+sum(accepted.values())+leftover+sum(-n for n,_ in queue)==records[()]",
    )
    return output, dict(
        old=records[()],
        alreadyReplaced=len(existing),
        alreadyCover=sum(existing.values()),
        newReplaced=len(accepted),
        newCover=sum(accepted.values()),
        additionalSavings=sum(accepted.values()) - len(accepted),
        largest=max(accepted.values(), default=0),
        fallback=leftover,
        untested=sum(-n for n, _ in queue),
        visited=len(output),
    )


def remaining_frontier(records, children, existing, accepted, attempted, min_leaves):
    ancestors = {a[:j] for a in existing for j in range(len(a))}
    pending = []

    def visit(a):
        if a in existing or a in accepted or records[a] < min_leaves:
            return
        if a not in ancestors and a not in attempted:
            pending.append(dict(address=a, sourceLeaves=records[a]))
            return
        for child in children[a]:
            visit(child)

    visit(())
    return sorted(pending, key=lambda row: (-row["sourceLeaves"], row["address"]))


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--repo", required=True, type=Path)
    p.add_argument("--source", type=Path, required=True)
    p.add_argument(
        "--source-dir", type=Path, help="Batches folder for the recorded source commit"
    )
    p.add_argument("--roots", required=True)
    p.add_argument("--out", required=True, type=Path)
    p.add_argument("--budget", type=int, default=180)
    p.add_argument("--min-leaves", type=int, default=8)
    p.add_argument("--extra-directions", action="store_true")
    p.add_argument("--verify", action="store_true")
    p.add_argument(
        "--frontier-out",
        type=Path,
        help="Export untouched subtree paths while verifying",
    )
    args = p.parse_args()
    require(
        args.budget >= 0 and args.min_leaves > 1,
        "Use a nonnegative budget and at least 2 leaves",
    )
    require(
        args.frontier_out is None or args.verify, "--frontier-out requires --verify"
    )
    sys.path.insert(0, str(args.repo / "scripts/g6"))
    import certificate_g4_square_pyramid as core
    from shard_manifest import shard_details

    roots = args.roots.split(",")
    meta, cases = candidate_history(args.source, roots)
    current = pinned_checkout(args.repo, meta["head"])
    require(bool(meta["topDownBudget"]), "The prior search must be a top-down pass")
    require(
        (args.source_dir is None) == ("sourceHead" not in meta),
        "Supply --source-dir exactly when the prior search used a separate Git source",
    )
    source_hash = hashlib.sha256(args.source.read_bytes()).hexdigest()
    previous = defaultdict(list)
    if args.verify:
        for s in args.out.read_text(encoding="utf-8").splitlines():
            row = json.loads(s)
            previous[f"{row['source']}:{row['root']}"].append(row)
        saved = json.loads(
            args.out.with_suffix(".meta.json").read_text(encoding="utf-8")
        )
        require(
            saved["head"] == current,
            "The residual output belongs to a different checkout",
        )
        require(
            saved.get("sourceHash", source_hash) == source_hash,
            "The prior search output changed",
        )
        require(
            saved.get("minLeaves", args.min_leaves) == args.min_leaves,
            "Use the original --min-leaves",
        )
        require(
            set(previous).issubset(saved["roots"]),
            "The residual output contains an unrecorded root",
        )
    summary = {}
    all_output = []
    frontier = {}
    for ref in roots:
        pot, root = split_root(ref)
        initial, records, existing, children = root_data(
            args.repo, ref, meta, cases[ref], core, shard_details, args.source_dir
        )
        if args.verify:
            accepted = {}
            for row in previous[ref]:
                address = tuple(map(tuple, row["address"]))
                box = decode_box(core, initial, address)
                require(
                    box == tuple(map(tuple, row["boxGrid"]))
                    and records[address] == row["sourceLeaves"],
                    "Residual search consistency check failed: box==tuple(map(tuple,row['boxGrid'])) and records[address]==row['sourceLeaves']",
                )
                if "witness" in row["radialMomentsSquares"] or (
                    row["directional"] and "witness" in row["directional"]
                ):
                    accepted[address] = records[address]
                for result in (row["radialMomentsSquares"], row["directional"]):
                    if result and "witness" in result:
                        rows, bounds = stronger_rows(core, box, pot, result["mode"])
                        require_witness(rows, bounds, result, TARGET[pot])
            union = existing | accepted
            require(
                len(union) == len(existing) + len(accepted),
                "Residual search consistency check failed: len(union)==len(existing)+len(accepted)",
            )
            require(
                all(a[:i] not in union for a in union for i in range(len(a))),
                "Residual search consistency check failed: all(a[:i] not in union for a in union for i in range(len(a)))",
            )
            stats = saved["roots"][ref]
            require(
                stats["newReplaced"] == len(accepted),
                "Residual search consistency check failed: stats['newReplaced']==len(accepted)",
            )
            require(
                stats["newCover"] == sum(accepted.values()),
                "Residual search consistency check failed: stats['newCover']==sum(accepted.values())",
            )
            require(
                sum(union.values()) + stats["fallback"] + stats["untested"]
                == records[()],
                "Residual search consistency check failed: sum(union.values())+stats['fallback']+stats['untested']==records[()]",
            )
            attempted = {tuple(map(tuple, row["address"])) for row in previous[ref]}
            require(
                len(attempted) == len(previous[ref]) == stats["visited"],
                "Residual search consistency check failed: len(attempted)==len(previous[ref])==stats['visited']",
            )
            frontier[ref] = remaining_frontier(
                records, children, existing, accepted, attempted, args.min_leaves
            )
            require(
                sum(item["sourceLeaves"] for item in frontier[ref])
                == stats["untested"],
                "Residual search consistency check failed: sum(item['sourceLeaves'] for item in frontier[ref])==stats['untested']",
            )
            print(
                ref, "reverified", len(accepted), "new exact replacements", flush=True
            )
        else:
            rows, stats = search_root(
                core,
                pot,
                root,
                initial,
                records,
                existing,
                children,
                args.budget,
                args.min_leaves,
                args.extra_directions,
            )
            all_output.extend(rows)
            summary[ref] = stats
            print(ref, stats, flush=True)
    if not args.verify:
        args.out.write_text(
            "".join(json.dumps(row) + "\n" for row in all_output), encoding="utf-8"
        )
        args.out.with_suffix(".meta.json").write_text(
            json.dumps(
                {
                    "head": current,
                    "source": args.source.name,
                    "sourceHash": source_hash,
                    "minLeaves": args.min_leaves,
                    "roots": summary,
                },
                indent=2,
            )
            + "\n",
            encoding="utf-8",
        )
    if args.frontier_out is not None:
        args.frontier_out.write_text(
            json.dumps({"head": current, "roots": frontier}, indent=2) + "\n",
            encoding="utf-8",
        )


if __name__ == "__main__":
    main()
