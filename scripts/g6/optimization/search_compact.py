"""Search for exact dual witnesses on committed G6 certificate subtrees."""

import argparse
import heapq
import json
from fractions import Fraction as Q
from itertools import combinations
from pathlib import Path
import random
import re
import sys
import time

from pinned_source import (
    decode_box,
    initial_box,
    pinned_checkout,
    replay_digest,
    require,
    source_folder,
    split_root,
    tree_digest,
    verify_archive,
)

D = 2**36
COMPACT_BITS = 36
WITNESS_BITS = (16, 24, 32, 40)
PAIRS = tuple(combinations(range(5), 2))
FINITE = tuple(combinations(range(4), 2))
TERMS = {
    "g3": ((3, 1),),
    "g4": ((4, 1),),
    "g5Flat": ((5, 1), (1, -25)),
    "g6": ((6, 1),),
    "g10Sharp": ((10, 1), (5, 13), (2, 68)),
}
TARGET = {"g3": 51, "g4": 99, "g5Flat": -180, "g6": 387, "g10Sharp": 10518}
PATH = re.compile(
    r"theorem part\d+ : StrictOnBlock \.\w+ \(boxAt \[(.*?)\]\) :=\s+sound _ (.*?)\s+\(by decide \+kernel\)",
    re.S,
)


def push(rows, name, vec, rhs):
    rows.append((name, vec, rhs))


def support_exact(box, v, lo):
    ax, bx, cx = v
    k = cx - lo

    def minq(k, slope, lower, upper):
        r = min(k * lower * lower + slope * lower, k * upper * upper + slope * upper)
        if k > 0 and 2 * k * lower < -slope < 2 * k * upper:
            return min(r, -slope * slope / (4 * k))
        return r

    x0, x1, y0, y1 = box
    return minq(k, 2 * ax, x0, x1) + minq(k, 2 * bx, y0, y1) >= cx + lo


def support_lower(box, v, low, high):
    scale = 2**COMPACT_BITS
    lower = (low * scale).__floor__()
    upper = (high * scale).__ceil__() + 1
    while upper - lower > 1:
        mid = (upper + lower) // 2
        if support_exact(box, v, Q(mid, scale)):
            lower = mid
        else:
            upper = mid
    result = Q(lower, scale)
    require(support_exact(box, v, result), "Invalid directional support bound")
    return result


def rows_for(core, b, pot, mode):
    rows, bounds = [], []

    def f(u):
        return sum(c * u**n for n, c in TERMS[pot])

    def slope(u):
        return sum(n * c * u ** (n - 1) for n, c in TERMS[pot])

    base = [core.north(b[i]) if j == 4 else core.planar(b[i], b[j]) for i, j in PAIRS]
    bounds.extend((Q(x, D), Q(y, D)) for x, y in base)
    bounds.extend([(Q(-100), Q(1024)) if pot == "g5Flat" else (Q(0), f(Q(4)))] * 10)
    geom = [core.stereo(r) for r in b]
    bounds.extend((Q(x, D), Q(y, D)) for _, cs in geom for x, y in cs)
    for i, j in FINITE:
        for k in range(3):
            x, y = bounds[20 + 3 * i + k], bounds[20 + 3 * j + k]
            p = [lower * r for lower in x for r in y]
            bounds.append((min(p), max(p)))
    for e, (i, j) in enumerate(PAIRS):
        a, b1 = bounds[e]
        grid = 16 if mode in (6, 7, 8, 9) else 4
        for t in sorted({a + (b1 - a) * k / grid for k in range(grid + 1)}):
            g = slope(t)
            push(rows, ("tan", e, str(t)), {10 + e: Q(1), e: -g}, f(t) - g * t)
        co = {e: Q(1)}
        if j == 4:
            co[22 + 3 * i] = Q(-2)
        else:
            q = 32 + 3 * FINITE.index((i, j))
            co.update({q + k: Q(-2) for k in range(3)})
        push(rows, ("identity", e, 1), co, Q(2))
        push(rows, ("identity", e, -1), {k: -c for k, c in co.items()}, Q(-2))
    for e, (i, j) in enumerate(FINITE):
        for k in range(3):
            ix, iy = 20 + 3 * i + k, 20 + 3 * j + k
            q = 32 + 3 * e + k
            a, b1 = bounds[ix]
            c, d = bounds[iy]
            for sign, lower, r in ((1, a, c), (1, b1, d), (-1, b1, c), (-1, a, d)):
                push(
                    rows,
                    ("mc", i, j, k, sign, str(lower), str(r)),
                    {q: Q(sign), ix: -sign * r, iy: -sign * lower},
                    -sign * lower * r,
                )
    if mode not in (0, 9):
        for i, rect in enumerate(b):
            x0, x1, y0, y1 = map(lambda n: Q(n, D), rect)
            x, y = (x0 + x1) / 2, (y0 + y1) / 2
            den = 1 + x * x + y * y
            v = (2 * x / den, 2 * y / den, (den - 2) / den)
            den_lo = 1 + Q(geom[i][0][0], D * D)
            eps = 2 * ((x1 - x0) ** 2 + (y1 - y0) ** 2) / (4 * den * den_lo)
            for sign, rhs in ((1, 1 - eps), (-1, Q(-1))):
                vv = tuple(sign * c for c in v)
                if mode in (2, 3):
                    scale = 2**COMPACT_BITS
                    low = int(rhs * scale) - 1
                    high = scale + 1
                    while high - low > 1:
                        mid = (high + low) // 2
                        if support_exact((x0, x1, y0, y1), vv, Q(mid, scale)):
                            low = mid
                        else:
                            high = mid
                    improved = Q(low, scale)
                    if improved > rhs:
                        require(
                            support_exact((x0, x1, y0, y1), vv, improved),
                            "Invalid radial support bound",
                        )
                        rhs = improved
                push(
                    rows,
                    ("support", i, sign),
                    dict(zip(range(20 + 3 * i, 23 + 3 * i), vv)),
                    rhs,
                )
            if mode == 3:
                # The chart partials span the tangent plane at the chart midpoint.
                tangents = (
                    (2 * (den - 2 * x * x), -4 * x * y, 4 * x),
                    (-4 * x * y, 2 * (den - 2 * y * y), 4 * y),
                )
                for k, tangent in enumerate(tangents):
                    for sign in (-1, 1):
                        direction = tuple(sign * c / den**2 for c in tangent)
                        lower = sum(
                            min(c * a, c * b1)
                            for c, (a, b1) in zip(
                                direction, bounds[20 + 3 * i : 23 + 3 * i]
                            )
                        )
                        upper = sum(
                            max(c * a, c * b1)
                            for c, (a, b1) in zip(
                                direction, bounds[20 + 3 * i : 23 + 3 * i]
                            )
                        )
                        rhs = support_lower((x0, x1, y0, y1), direction, lower, upper)
                        if rhs > lower:
                            push(
                                rows,
                                ("directional", i, k, sign),
                                dict(zip(range(20 + 3 * i, 23 + 3 * i), direction)),
                                rhs,
                            )
    if mode in (4, 5, 6, 7):
        xyz = [coordinates for _, coordinates in geom]
        centroid = core.centroid_sq(xyz)
        push(rows, ("moment", 1), {i: Q(1) for i in range(10)}, 15 + Q(centroid, D**2))
        # On [l,h], u^2 <= (l+h)*u-l*h; sum and use the known second-moment lower bound.
        push(
            rows,
            ("moment", 2),
            {i: lower + upper for i, (lower, upper) in enumerate(bounds[:10])},
            Q(core.frame_second_lower(xyz, centroid), D**2)
            + sum(lower * upper for lower, upper in bounds[:10]),
        )
    if mode in (5, 6):
        for e, (i, j) in enumerate(PAIRS):
            if j == 4:
                continue
            lo_co, hi_co = {e: Q(1)}, {e: Q(-1)}
            lo_rhs = Q(0)
            hi_rhs = Q(0)
            for k in range(3):
                x, y = 20 + 3 * i + k, 20 + 3 * j + k
                lower = bounds[x][0] + bounds[y][0]
                upper = bounds[x][1] + bounds[y][1]
                t = (lower + upper) / 2
                lo_co[x] = lo_co[y] = -2 * t
                hi_co[x] = hi_co[y] = lower + upper
                lo_rhs -= t * t
                hi_rhs += lower * upper
            # For unit vectors U_ij=|X_i+X_j|^2. Apply a tangent and secant to each square.
            push(rows, ("pair-square", e, 1), lo_co, lo_rhs)
            push(rows, ("pair-square", e, -1), hi_co, hi_rhs)
    return rows, bounds


def exact(rows, bounds, mults):
    rem = [Q(int(10 <= k < 20)) for k in range(50)]
    result = Q(0)
    for index, lam in mults:
        _, co, rhs = rows[index]
        require(lam >= 0, "A dual multiplier is negative")
        result += lam * rhs
        for k, v in co.items():
            rem[k] -= lam * v
    return result + sum(
        min(r * lower, r * upper) for r, (lower, upper) in zip(rem, bounds)
    )


def row_key(label):
    """Use the same key for tuple labels and their JSON list representation."""
    return json.dumps(label, separators=(",", ":"))


def witness_weights(rows, result):
    """Resolve the serialized row labels against the regenerated rational rows."""
    by_name = {row_key(name): i for i, (name, _, _) in enumerate(rows)}
    return [(by_name[row_key(label)], Q(raw)) for label, raw in result["witness"]]


def require_witness(rows, bounds, result, target):
    """Recompute an emitted witness with Fractions; no floating-point solver is called."""
    weights = witness_weights(rows, result)
    require(
        len({i for i, _ in weights}) == len(weights), "Duplicate dual row in witness"
    )
    require(
        all(weight > 0 for _, weight in weights), "Dual multipliers must be positive"
    )
    require(all(lo <= hi for lo, hi in bounds), "Witness bounds are inconsistent")
    margin = exact(rows, bounds, weights) - target
    require(
        margin > 0 and margin == Q(result["margin"]), "Incorrect strict rational margin"
    )


def run_lp(core, box, pot, mode):
    import numpy as np
    from scipy.optimize import linprog

    start = time.perf_counter()
    rows, bounds = rows_for(core, box, pot, mode)
    if any(lower > upper for lower, upper in bounds):
        return {"status": "inconsistentBounds", "seconds": time.perf_counter() - start}
    scales = [
        max(1.0, abs(float(b)), *(abs(float(v)) for v in co.values()))
        for _, co, b in rows
    ]
    matrix = np.zeros((len(rows), 50))
    for j, ((_, co, rhs), scale) in enumerate(zip(rows, scales)):
        for k, v in co.items():
            matrix[j, k] = -float(v) / scale
    c = [int(10 <= k < 20) for k in range(50)]
    res = linprog(
        c,
        A_ub=matrix,
        b_ub=[-float(row[2]) / scale for row, scale in zip(rows, scales)],
        bounds=[(float(lower), float(upper)) for lower, upper in bounds],
        method="highs",
        options={"time_limit": 0.8},
    )
    output = {"status": int(res.status)}
    if res.success:
        terms = [
            max(0.0, -float(lam) / scale)
            for lam, scale in zip(res.ineqlin.marginals, scales)
        ]
        best = None
        for bits in WITNESS_BITS:
            mults = [
                (i, Q(n, 2**bits))
                for i, val in enumerate(terms)
                if (n := round(val * 2**bits))
            ]
            margin = exact(rows, bounds, mults) - TARGET[pot]
            if best is None or margin > best:
                best = margin
            if margin > 0:
                output.update(
                    margin=str(margin),
                    terms=len(mults),
                    bits=bits,
                    witness=[(rows[i][0], str(lam)) for i, lam in mults],
                )
                break
        output["marginApprox"] = float(best)
    output["seconds"] = time.perf_counter() - start
    return output


def source_records(source, potential, *, partial=False):
    """Decode exact branch order and old leaf counts of a structured Replay tree."""
    records = {}
    top = {}
    chunks = sorted(source.glob("Replay*.lean"))
    require(bool(chunks), f"No structured Replay files in {source}")
    head = re.compile(r"\s*\(\.(\w+)(?:\s+([0-6])\b)?")
    terminals = {
        "g4": {"plain", "disk", "determinant", "shape"},
        "g6": {"leaf", "masked", "axisTail", "twoNorth", "determinant"},
    }
    terminal = terminals.get(potential, {"leaf"})
    for file in chunks:
        matches = PATH.findall(file.read_text(encoding="utf-8-sig"))
        if not matches:
            raise ValueError(f"Missing typed subtrees in {file}")
        for raw, code in matches:
            p = tuple(
                (int(a), int(s == "true"))
                for a, s in re.findall(r"\(([0-6]), (false|true)\)", raw)
            )

            def descend(p, i):
                m = head.match(code, i)
                if m is None:
                    raise ValueError(f"Missing node at {code[i : i + 45]} in {file}")
                kind, axis = m.groups()
                j = m.end()
                if kind in terminal:
                    level = 1
                    while level and j < len(code):
                        level += (code[j] == "(") - (code[j] == ")")
                        j += 1
                    if level:
                        raise ValueError(f"Unbalanced leaf in {file}")
                    return (1, j)
                if kind != "split" or axis is None:
                    raise ValueError(f"Unknown tree opcode {kind} in {file}")
                axis = int(axis)
                left, j = descend(p + ((axis, 0),), j)
                right, j = descend(p + ((axis, 1),), j)
                end = re.match(r"\s*\)", code[j:])
                if not end:
                    raise ValueError(f"Unbalanced split in {file}")
                count = left + right
                records[p] = count
                return count, j + end.end()

            if p in top:
                raise ValueError(f"Duplicate chunk {p}")
            top[p], j = descend(p, 0)
            if code[j:].strip():
                raise ValueError(f"Unexpected trailing structured tokens in {file}")
    trie = {}
    for p in top:
        for j, (axis, side) in enumerate(p):
            if trie.setdefault(p[:j], axis) != axis:
                raise ValueError("Incompatible prefixes")

    def combine(p):
        if p in top:
            return top[p]
        axis = trie[p]
        result = combine(p + ((axis, 0),)) + combine(p + ((axis, 1),))
        records[p] = result
        return result

    if partial:
        records.update(top)
        return records, sum(top.values()), chunks
    return records, combine(()), chunks


def main():
    p = argparse.ArgumentParser(description=__doc__)
    p.add_argument("--repo", required=True, type=Path)
    p.add_argument(
        "--source-dir", type=Path, help="Use the selected PR archive Batches directory"
    )
    p.add_argument("--source-head", help="SHA of target PR archive")
    p.add_argument("--out", required=True, type=Path)
    p.add_argument(
        "--n",
        default=8,
        type=int,
        help="Samples per each of three cost strata, per root",
    )
    p.add_argument(
        "--roots",
        default="g10Sharp:0023120,g3:1023031,g4:1023120,g4:1023020,g4:0023120,g4:0133120",
    )
    p.add_argument(
        "--topdown",
        default=0,
        type=int,
        help="Visit at most this many internal ancestors per same-potential tree",
    )
    p.add_argument(
        "--lp-only",
        action="store_true",
        help="Use sparse dual witnesses only in the top-down pass",
    )
    p.add_argument(
        "--directional",
        action="store_true",
        help="Also test exact extra chart tangent support directions",
    )
    p.add_argument(
        "--moments",
        action="store_true",
        help="Also test the shared first/second moment linear constraints",
    )
    p.add_argument(
        "--pair-squares",
        action="store_true",
        help="Test exact bounds from squared pair-resultant norms",
    )
    p.add_argument(
        "--dense-ablation",
        action="store_true",
        help="Separate dense energy contacts from pair-resultants and moments",
    )
    p.add_argument(
        "--topdown-mode",
        choices=(
            "compact",
            "radial",
            "moments",
            "pairSquares",
            "denseTangents",
            "denseMoments",
            "onlyDense",
            "denseNoSupport",
        ),
    )
    args = p.parse_args()
    args.repo = args.repo.resolve()
    require(
        (args.source_dir is None) == (args.source_head is None),
        "--source-dir and --source-head must be supplied together",
    )
    require(args.n >= 0 and args.topdown >= 0, "Search budgets must be nonnegative")
    head = pinned_checkout(args.repo)
    import numpy
    import scipy

    sys.path.insert(0, str(args.repo / "scripts/g6"))
    import certificate_g4_square_pyramid as core
    from shard_manifest import shard_details

    comparators = {}
    if not args.lp_only:
        from certificate_g4_disk_square_pyramid import disk_clip
        from certificate_g5Flat_tbp_1133020 import inspect_g5flat
        from certificate_g10Sharp_tbp_0023120 import _make_g10_solver
        from certificate_grouped_moment_below import (
            determinant_shape,
            make_tree_builder,
        )

        sharp = _make_g10_solver()[0]
        cubic = make_tree_builder(
            "g3", shape_check=lambda b, x, bs: determinant_shape("g3", b, x, bs)
        )[0]
        comparators = {
            "g5Flat": lambda b: inspect_g5flat(core.clip(disk_clip(b))),
            "g10Sharp": lambda b: sharp(core.clip(disk_clip(b))),
            "g3": lambda b: cubic(b)[1],
        }
    rng = random.Random(1915)
    meta = {
        "head": head,
        "seed": 1915,
        "samplesPerStratum": args.n,
        "roots": {},
        "baseline": {
            "g5Flat": "inspect_g5flat in certificate_g5Flat_tbp_1133020.py",
            "g10Sharp": "_make_g10_solver.inspect in certificate_g10Sharp_tbp_0023120.py",
            "g3": "make_tree_builder(g3).analyze with determinant_shape in certificate_grouped_moment_below.py",
        },
        "inputScope": "committed split scaffolds with their original source potential cap, no extra clipping inside LP",
        "boxDecoder": "BinaryMomentReplay 0 maps to chart point 0 x; axes 1–6 map to coordinates 2–7",
        "productionCoupledGrouped": False,
        "variants": {"compact": 0, "radial": 1, "support": 2},
        "topDownBudget": args.topdown,
        "lpOnly": args.lp_only,
        "searchRuntime": {"numpy": numpy.__version__, "scipy": scipy.__version__},
    }
    if args.source_head:
        meta["sourceHead"] = args.source_head
    if args.directional:
        meta["variants"]["directional"] = 3
    if args.moments:
        meta["variants"]["moments"] = 4
    if args.pair_squares:
        meta["variants"].update(pairSquares=5, denseTangents=6)
    if args.dense_ablation:
        meta["variants"].update(denseMoments=7, onlyDense=8, denseNoSupport=9)
    if args.topdown:
        mode_name = args.topdown_mode or ("moments" if args.moments else "radial")
        require(
            mode_name in meta["variants"],
            f"Enable the row family for --topdown-mode {mode_name}",
        )
        meta["topDownVariant"] = mode_name
    with args.out.open("w", encoding="utf-8") as out:
        for ref in args.roots.split(","):
            source, root = split_root(ref)
            src = source_folder(args.repo, ref, args.source_dir)
            records, total, files = source_records(src, source)
            roster = json.loads(
                src.with_suffix(".json").read_text(encoding="utf-8-sig")
            )
            require(
                total == roster["leaf_counts"][0], f"{ref}: incorrect source leaf count"
            )
            if args.source_head:
                verify_archive(args.repo, args.source_head, src, files)
            initial = initial_box(core, shard_details, source, root, src)
            meta["roots"][ref] = {
                "sourceLeafCount": total,
                "filesHash": replay_digest(files),
                "treeHash": tree_digest(src, files),
            }
            if args.topdown:
                if not args.lp_only and source not in comparators:
                    raise ValueError(
                        f"Use --lp-only for an unsupported direct comparator: {source}"
                    )
                by_parent = {}
                for a in records:
                    if a and records[a] >= 8:
                        by_parent.setdefault(a[:-1], []).append(a)
                queue = [(-total, ())]
                residual = 0
                for _ in range(args.topdown):
                    if not queue:
                        break
                    n, addr = heapq.heappop(queue)
                    b = decode_box(core, initial, addr)
                    start = time.perf_counter()
                    fallback = None
                    if not args.lp_only:
                        fallback, _ = comparators[source](b)
                    row = {
                        "root": root,
                        "source": source,
                        "potential": source,
                        "address": addr,
                        "boxGrid": b,
                        "scaffoldLeaves": -n,
                        "baselineRule": fallback[0] if fallback else None,
                        "baselineSeconds": time.perf_counter() - start,
                    }
                    variant = meta["topDownVariant"]
                    mode = meta["variants"][variant]
                    row[variant] = run_lp(core, b, source, mode)
                    if not fallback and "margin" not in row[variant]:
                        for child in by_parent.get(addr, []):
                            heapq.heappush(queue, (-records[child], child))
                        residual += -n - sum(
                            records[child] for child in by_parent.get(addr, [])
                        )
                    out.write(json.dumps(row) + "\n")
                meta["roots"][ref].update(
                    residualUnvisited=sum(-n for n, _ in queue),
                    residualUnderEight=residual,
                )
                print(root, total, "source leaves in top-down trial", flush=True)
                continue
            strata = [
                sorted(p for p, n in records.items() if low <= n <= high)
                for low, high in ((8, 31), (32, 255), (256, total))
            ]
            for bucket in strata:
                picks = rng.sample(bucket, min(len(bucket), args.n))
                for addr in picks:
                    b = decode_box(core, initial, addr)
                    for pot in ("g5Flat", "g10Sharp") if source == "g4" else (source,):
                        begin = time.perf_counter()
                        fallback = None
                        if pot in comparators:
                            fallback, _ = comparators[pot](b)
                        record = {
                            "root": root,
                            "source": source,
                            "potential": pot,
                            "address": addr,
                            "boxGrid": b,
                            "scaffoldLeaves": records[addr],
                            "baselineRule": fallback[0] if fallback else None,
                            "baselineSeconds": time.perf_counter() - begin,
                        }
                        for name, mode in meta["variants"].items():
                            record[name] = run_lp(core, b, pot, mode)
                        out.write(json.dumps(record) + "\n")
                        out.flush()
            print(root, total, "source leaves", flush=True)
    args.out.with_suffix(".meta.json").write_text(
        json.dumps(meta, indent=2) + "\n", encoding="utf-8"
    )


if __name__ == "__main__":
    main()
