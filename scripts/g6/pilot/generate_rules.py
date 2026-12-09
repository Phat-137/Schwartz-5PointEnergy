"""Re-encode the exact witnesses of the four G6 trial fragments."""
from argparse import ArgumentParser
from fractions import Fraction
from itertools import combinations
from pathlib import Path
import re
import subprocess
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
from generate_compact_g6_pilot import ROW, source_before

BATCHES = Path("FivePointEnergy/Tasks/G6/Batches")
CUBIC = BATCHES / "g3_root0_1023031"
SHARP = BATCHES / "g10Sharp_root0_0023120"
PAIRS = list(combinations(range(5), 2))
INNER = list(combinations(range(4), 2))


def rationals(text):
    return [Fraction(n.replace(" ", "")) for n in re.findall(r"-?\d+(?:\s*/\s*\d+)?", text)]


def lean_rat(q):
    value = str(q)
    return f"({value})" if q < 0 or q.denominator != 1 else value


def raw_row(entries, rhs):
    row = {}
    for index, value in zip(entries[::2], entries[1::2]):
        row[int(index)] = row.get(int(index), Fraction(0)) + value
    return {k: v for k, v in row.items() if v}, rhs


def row_data(body, lo, hi, box, original, potential):
    proof = re.search(r"^  have h := (.+)$", body, re.M)[1]
    coeff, rhs = original
    if match := re.match(r"(?:Cubic\.tangent|tangent|sharp_tangent|quartic_tangent|flat_tangent|sextic_tangent) x (\d) (\d) \(t := (.+?) : ℝ\)", proof):
        i, j, t = int(match[1]), int(match[2]), rationals(match[3])[0]
        p = PAIRS.index((i, j))
        if potential == "sharp":
            a, c = 10*t**9 + 65*t**4 + 136*t, -(9*t**10 + 52*t**5 + 68*t**2)
        elif potential == "flat":
            a, c = 5*t**4 - 25, -4*t**5
        else:
            degree = {"cubic": 3, "quartic": 4, "sextic": 6}[potential]
            a, c = degree*t**(degree-1), -(degree-1)*t**degree
        result = (f".tangent {p} {lean_rat(t)}", {10+p: 1, p: -a}, c)
    elif match := re.fullmatch(r"pair_eq x (\d) (\d)", proof):
        i, j = map(int, match.groups())
        p, k = PAIRS.index((i,j)), INNER.index((i,j))
        s = coeff[p]
        result = (f".pair {k} {str(s == 1).lower()}", {p:s, **{32+3*k+i: -2*s for i in range(3)}}, 2*s)
    elif match := re.fullmatch(r"north_eq x (\d)", proof):
        i = int(match[1])
        p, k = PAIRS.index((i,4)), 22+3*i
        s = coeff[p]
        result = (f".north {i} {str(s == 1).lower()}", {p:s, k:-2*s}, 2*s)
    elif "productRows" in proof:
        k = next(i for i in coeff if i >= 32) - 32
        p, axis = divmod(k, 3)
        i, j = INNER[p]
        a, c = 20+3*i+axis, 20+3*j+axis
        side = [".1",".2.1",".2.2.1",".2.2.2"].index(proof[proof.rindex(")")+1:])
        u, v, s = [(lo[a],lo[c],1),(hi[a],hi[c],1),(hi[a],lo[c],-1),(lo[a],hi[c],-1)][side]
        result = (f".product {p} {axis} {side}", {k+32:s,a:-s*v,c:-s*u}, -s*u*v)
    elif match := re.match(r"(?:support_lower _?hx (\d) |\(support _?hx (\d)\)\.2)", proof):
        i = int(match[1] or match[2])
        lx, hx, ly, hy = box[4*i:4*i+4]
        u, v = (lx+hx)/2, (ly+hy)/2
        n = 1+u*u+v*v
        d = ((hx-lx)/2)**2 + ((hy-ly)/2)**2
        weights = {20+3*i:2*u/n,21+3*i:2*v/n,22+3*i:1-2/n}
        if match[1]:
            q = rationals(proof[proof.index("(q :="):])[0]
            result = (f".supportLower {i} {lean_rat(q)}", weights, 1-2*d/(n*(1+q)))
        else:
            result = (f".supportUpper {i}", {k:-weight for k,weight in weights.items()}, -1)
    elif match := re.fullmatch(r"PairSquare.tangent x (\d) (\d) (.+)", proof):
        i, j = int(match[1]), int(match[2])
        ts = rationals(match[3])
        coeffs = {PAIRS.index((i,j)): 1}
        for k, t in enumerate(ts):
            coeffs[20+3*i+k] = coeffs[20+3*j+k] = -2*t
        code = " ".join(map(lean_rat, ts))
        result = (f".pairSquare {INNER.index((i,j))} {code}", coeffs, -sum(t*t for t in ts))
    elif "TightPairBounds.firstMoment_le" in proof:
        result = (f".firstMoment {lean_rat(rhs)}", dict.fromkeys(range(10), 1), rhs)
    else:
        raise ValueError(f"Unrecognized geometry rule: {proof}")
    code, generated, bound = result
    actual = {i:q for i,q in generated.items() if q}
    if (actual, bound) != original:
        raise ValueError(f"{code}: regenerated {actual, bound}, original {original}")
    return code


def rules(path, previous):
    old = source_before(path)
    compact = previous
    fields = {key: re.search(rf"^private def {key} .*?:= (.+)$", old, re.M)[1]
              for key in ("box", "lo", "hi")}
    lo, hi, box = (rationals(fields[key]) for key in ("lo", "hi", "box"))
    rows = list(ROW.finditer(old))
    assert rows and [int(row[1]) for row in rows] == list(range(len(rows)))
    encoded = []
    for i, row in enumerate(rows):
        end = rows[i+1].start() if i+1 < len(rows) else old.index("private def terms")
        bound = raw_row(rationals(row[2]), rationals(row[3])[0])
        recipe = row_data(old[row.end():end], lo, hi, box, bound, "sharp" if path.parent == SHARP else "cubic")
        encoded.append(f"  ({recipe}, {lean_rat(rationals(row[4])[0])})")
    mode = ".sharp" if path.parent == SHARP else ".cubic"
    compact = compact.replace("GeometryDual.CompactCertificate", "GeometryDual.RuleCertificate")
    compact = re.sub(r"^import all .*\.PairInterval\n|^open .*PairInterval \(normBounds\)\n",
                     "", compact, flags=re.M)
    compact = compact.replace("private abbrev values := ", "private abbrev intervalValues := ", 1)
    compact = re.sub(r"^private abbrev intervalValues.*$",
                     f"private abbrev values := Rules.values {mode}", compact, flags=re.M)
    start = compact.index("private def rows :")
    end = compact.index("private theorem bounds_checked", start)
    table = ",\n".join(encoded)
    compact = compact[:start] + f"private def witnesses : Rules.Witness := [\n{table}]\n\n" + compact[end:]
    start = (compact.index("private theorem moment_lower")
             if "private theorem moment_lower" in compact else compact.index("local macro"))
    end = compact.index("private theorem certificate", start)
    threshold = 10518 if path.parent == SHARP else 51
    compact = compact[:start] + (
        f"private theorem arithmetic : Rules.check witnesses {mode} box lo hi objective {threshold} = true := by\n"
        "  decide +kernel\n\n") + compact[end:]
    compact = re.sub(r"  have h := sparseWitness_sound.*\n    .*arithmetic",
                     "  have h := Rules.sound hx (valueBounds x hx) arithmetic", compact)
    compact = compact.replace("norm_num [values,", "norm_num [values, Rules.values,")
    return compact


def compact_moment(path):
    original = source_before(path)
    reference = subprocess.check_output(["git","show",f"67be3981c:{(SHARP / 'DualBatch387.lean').as_posix()}"],
                                        encoding="utf-8")
    old_rows = list(ROW.finditer(original))
    from generate_compact_g6_pilot import relation

    fields = ("box", "lo", "hi", "objective", "address")
    for field in fields:
        pattern = rf"^private def {field} .+$"
        updated = re.search(pattern, original, re.M)[0]
        reference = re.sub(pattern, lambda _: updated, reference, flags=re.M)
    data, proofs = [], []
    for i, row in enumerate(old_rows):
        data.append(f"  ⟨{row[2]}, {row[3]}, {row[4]}⟩")
        end = old_rows[i+1].start() if i+1 < len(old_rows) else original.index("private def terms")
        body = original[row.end():end]
        if "TightPairBounds.firstMoment_le" in body:
            proofs.append("    row (moment_lower x hx)")
        else:
            proofs.append(f"    row ({relation(body)})")
    table = ",\n".join(data)
    reference = re.sub(r"(private def rows .+? := \[)\n.*?]\n\n",lambda m:f"{m[1]}\n{table}]\n\n",
                       reference, flags=re.S)
    moment = (
        "private theorem moment_lower (x : Configuration) (hx : Contains box x) :\n"
        "    (15 : ℝ) ≤ " + " + ".join(f"chordBase x {i} {j}" for i, j in PAIRS) + " := by\n"
        "  have hb := (Rat.cast_le.mpr (show (15 : ℚ) ≤ TightPairBounds.firstMoment box from\n"
        "    by decide +kernel)).trans (TightPairBounds.firstMoment_le hx)\n"
        "  simpa [FivePointEnergy.energy, G, chordBase, Fin.sum_univ_succ, add_assoc] using hb\n\n"
    )
    reference = reference.replace("local macro", moment+"local macro")
    body = ",\n".join(proofs)
    reference = re.sub(r"  check_sparse_rows \[\n.*?]\n\n",lambda _:f"  check_sparse_rows [\n{body}]\n\n",
                       reference, flags=re.S)
    decl = r"^theorem (cert\d+) : StrictOnBlock .+$"
    statement = re.search(decl, original, re.M)
    reference = re.sub(decl, lambda _:statement[0], reference, flags=re.M)
    return reference.replace("#print axioms cert387", f"#print axioms {statement[1]}")


def replay(path):
    original = source_before(path)
    pattern = re.compile(r"(^theorem part\d+ : .*? :=\n)  sound _ (.*?)\n    \(by decide \+kernel\)", re.M | re.S)
    def pack(match):
        tokens = re.findall(r"\.split|\.leaf|\.grouped|false|true|\d+(?:/\d+)?", match[2])
        stripped = re.sub(r"[()\s]", "", match[2])
        if "".join(tokens) != stripped:
            raise ValueError("The replay contains a constructor outside the sample format")
        numbers = []
        def seek(i):
            if tokens[i] == ".split":
                numbers.append(int(tokens[i+1]))
                return seek(seek(i+2))
            if tokens[i:i+3] != [".leaf","false",".grouped"]:
                raise ValueError(f"Unexpected leaf: {tokens[i:i+3]}")
            numbers.append(7)
            for token in tokens[i+3:i+6]:
                q = Fraction(token) * (1 << 36)
                if q.denominator != 1 or q < 0:
                    raise ValueError(f"Nonrepresentable dyadic: {token}")
                numbers.append(int(q))
            return i+6
        if seek(0) != len(tokens):
            raise ValueError("Trailing tokens after the replay tree")
        return f"{match[1]}  PackedReplay.sound _ [{', '.join(map(str, numbers))}] (by decide +kernel)"
    result, count = pattern.subn(pack, original)
    if count != len(re.findall(r"^theorem part\d+ ", original, re.M)):
        raise ValueError(f"Only converted {count} declarations")
    lines = result.splitlines(keepends=True)
    lines.insert(3, "import FivePointEnergy.Tasks.G6.GeometryDual.PackedSharpReplay\n")
    return "".join(lines)


def table_audit(outputs):
    """Generate an independent Lean equality check against the original stored tables."""
    snippets = [
        "module\nimport FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate\n"
        "open FivePointEnergy.G6 FivePointEnergy.G6.GeometryDual\n"
        "noncomputable section\n"
        "set_option maxRecDepth 12000\nset_option maxHeartbeats 0\n"
        "private def rowKey (r : SparseWitness 50) : List ℚ × ℚ × ℚ :=\n"
        "  (List.ofFn (sparseFast r.entries), r.rhs, r.multiplier)\n"
    ]
    for path, source in outputs.items():
        if path.stem.startswith("Replay"):
            continue
        original_rows = [f"  ⟨{r[2]}, {r[3]}, {r[4]}⟩" for r in ROW.finditer(source_before(path))]
        data = re.findall(r"^private def (?:box|lo|hi) .+$", source, re.M)
        data.append(re.search(r"^private def witnesses :.*?]\n", source, re.M | re.S)[0])
        data.append("private def original : List (SparseWitness 50) := [\n" +
                    ",\n".join(original_rows) + "]")
        mode = ".sharp" if path.parent == SHARP else ".cubic"
        data.append(
            f"example : (Rules.Witness.rows witnesses {mode} box lo hi).map rowKey =\n"
            "    original.map rowKey := by decide +kernel")
        snippets.append(f"namespace {path.stem}\n" + "\n".join(data) + f"\nend {path.stem}\n")
    return "\n".join(snippets)


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--table-audit", type=Path, help="Write a Lean check of exact row migration")
    args = parser.parse_args()
    moment = SHARP / "DualBatch027.lean"
    compact = compact_moment(moment)
    outputs = {
        moment: rules(moment, compact),
        SHARP / "Replay598.lean": replay(SHARP / "Replay598.lean"),
    }
    for path in (CUBIC / "Followup0000.lean", SHARP / "DualBatch387.lean"):
        previous = subprocess.check_output(["git", "show", f"67be3981c:{path.as_posix()}"], encoding="utf-8")
        outputs[path] = rules(path, previous)
    for path, contents in outputs.items():
        if args.check:
            if path.read_text(encoding="utf-8") != contents:
                raise ValueError(f"Generated output differs from {path}")
        else:
            path.parent.mkdir(parents=True, exist_ok=True)
            path.write_text(contents, encoding="utf-8", newline="\n")
        print(path, len(contents.encode()))
    if args.table_audit:
        args.table_audit.write_text(table_audit(outputs), encoding="utf-8", newline="\n")


if __name__ == "__main__":
    main()
