"""Audit disjoint subtree replacements and exact margins from a bounded top-down G6 search."""

import argparse
import json
from pathlib import Path
import sys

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
    require_witness,
    rows_for,
    source_records,
    witness_weights,
)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--repo", required=True, type=Path)
    parser.add_argument("--input", required=True, type=Path)
    parser.add_argument("--mode", required=True)
    parser.add_argument(
        "--source-dir", type=Path, help="Batches folder for the recorded source commit"
    )
    parser.add_argument(
        "--fixture-out", type=Path, help="Export checked witnesses for C++ row pruning"
    )
    args = parser.parse_args()

    meta = json.loads(args.input.with_suffix(".meta.json").read_text(encoding="utf-8"))
    require(bool(meta["topDownBudget"]), "The input must be a top-down search")
    require(
        (args.source_dir is None) == ("sourceHead" not in meta),
        "Supply --source-dir exactly when the search used a separate Git source",
    )
    pinned_checkout(args.repo, meta["head"])

    sys.path.insert(0, str(args.repo / "scripts/g6"))
    import certificate_g4_square_pyramid as core
    from shard_manifest import shard_details

    require(
        meta.get("topDownVariant", args.mode) == args.mode,
        "Use the recorded top-down variant",
    )
    mode_index = meta["variants"][args.mode]
    by_root = {ref: [] for ref in meta["roots"]}
    potentials = {split_root(ref)[0] for ref in by_root}
    fixtures = []
    if args.fixture_out:
        require(len(potentials) == 1, "C++ fixture export expects a single potential")
    with args.input.open(encoding="utf-8") as stream:
        for line in stream:
            case = json.loads(line)
            by_root[f"{case['source']}:{case['root']}"].append(case)

    for ref, cases in by_root.items():
        potential, root = split_root(ref)
        source = source_folder(args.repo, ref, args.source_dir)
        records, old_leaves, files = source_records(source, potential)
        root_meta = meta["roots"][ref]
        verify_fingerprint(source, files, root_meta, old_leaves)
        if "sourceHead" in meta:
            verify_archive(args.repo, meta["sourceHead"], source, files)
        initial = initial_box(core, shard_details, potential, root, source)

        accepted = {}
        witnesses = []
        for case in cases:
            require(
                case["potential"] == potential,
                f"{ref}: candidate uses a different potential",
            )
            address = tuple(map(tuple, case["address"]))
            require(
                records[address] == case["scaffoldLeaves"],
                f"{ref}: inaccurate subtree count",
            )
            box = decode_box(core, initial, address)
            require(
                box == tuple(map(tuple, case["boxGrid"])),
                f"{ref}: inaccurate replay box",
            )
            result = case[args.mode]
            if "witness" in result:
                rows, bounds = rows_for(core, box, potential, mode_index)
                require_witness(rows, bounds, result, TARGET[potential])
                if args.fixture_out and not case["baselineRule"]:
                    fixture_rows = []
                    for row, multiplier in witness_weights(rows, result):
                        _, coefficients, rhs = rows[row]
                        fixture_rows.append(
                            {
                                "multiplier": str(multiplier),
                                "rhs": str(rhs),
                                "entries": [
                                    [i, str(value)]
                                    for i, value in sorted(coefficients.items())
                                ],
                            }
                        )
                    fixtures.append(
                        {
                            "root": root,
                            "address": address,
                            "oldLeaves": records[address],
                            "bounds": [[str(lo), str(hi)] for lo, hi in bounds],
                            "margin": result["margin"],
                            "witness": fixture_rows,
                        }
                    )

            if case["baselineRule"] or "witness" in result:
                require(
                    address not in accepted,
                    f"{ref}: duplicate replacement at {address}",
                )
                accepted[address] = records[address]
            if not case["baselineRule"] and "witness" in result:
                witnesses.append(records[address])

        require(
            all(
                address[:i] not in accepted
                for address in accepted
                for i in range(len(address))
            ),
            f"{ref}: overlapping replacements",
        )
        total = (
            sum(accepted.values())
            + root_meta["residualUnvisited"]
            + root_meta["residualUnderEight"]
        )
        require(total == old_leaves, f"{ref}: incomplete subtree accounting")
        reduction = sum(witnesses) - len(witnesses)
        print(
            f"{ref:>17} scanned={len(cases):>3} old_leaves={old_leaves:>6} "
            f"new_witnesses={len(witnesses):>3} covered={sum(witnesses):>6} "
            f"net_savings={reduction:>6} ({reduction / old_leaves:.2%}) "
            f"largest={max(witnesses, default=0)}"
        )

    if args.fixture_out:
        (potential,) = potentials
        output = {
            "target": TARGET[potential],
            "head": meta["head"],
            "fixtures": fixtures,
        }
        if "sourceHead" in meta:
            output["sourceHead"] = meta["sourceHead"]
        args.fixture_out.write_text(
            json.dumps(output, indent=2) + "\n", encoding="utf-8"
        )


if __name__ == "__main__":
    main()
