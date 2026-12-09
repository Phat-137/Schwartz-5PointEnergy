"""Replace G6's expanded dual certificates with exact checked rule data."""
from argparse import ArgumentParser
from collections import defaultdict
import json
from pathlib import Path
import re
import subprocess

from g6.pilot.generate_rules import lean_rat, rationals, raw_row, row_data

BASELINE = "117569c3547c104d142183cc9003262d15b1a088"
G6 = "FivePointEnergy/Tasks/G6/"
FILENAME = re.compile(r"(Followup|DualBatch)\d+\.lean$")
ROW = re.compile(
    r"^private def r(\d+) : Term ℚ 50 := ⟨⟨sparse(?:Fast)? (\[.*\]), (.+)⟩, (.+)⟩$", re.M)
FORMATS = {
    "g3": ("cubic", "51", "CubicIntervals"),
    "g4": ("quartic", "99", "PowerIntervals"),
    "g5Flat": ("flat", "(-180)", "FlatIntervals"),
    "g6": ("sextic", "387", "PowerIntervals"),
    "g10Sharp": ("sharp", "10518", "SharpIntervals"),
}
DECLARATION = re.compile(r"(?m)^theorem (?:cert\d+|adoptedAddress)\b[\s\S]*? :?=(?: by)?$")


def shape(source):
    # Keep both the fully qualified namespace and the exact original declaration text.
    return re.findall(r"(?m)^namespace .+$|" + DECLARATION.pattern[4:], source)


def render_part(part, count):
    rows = list(ROW.finditer(part))
    if not rows or [int(r[1]) for r in rows] != list(range(len(rows))):
        raise ValueError("Expected consecutive sparse rows")
    potential = re.search(r"^private theorem certificate : StrictOnBlock \.(\w+) box", part, re.M)[1]
    mode, threshold, _ = FORMATS[potential]
    lo, hi, box = (
        rationals(re.search(rf"^private def {name} .*?:= (.+)$", part, re.M)[1])
        for name in ("lo", "hi", "box")
    )
    old_table_end = part.index("private def terms")
    encoded = []
    for i, row in enumerate(rows):
        end = rows[i+1].start() if i+1 < len(rows) else old_table_end
        original = raw_row(rationals(row[2]), rationals(row[3])[0])
        rule = row_data(part[row.end():end], lo, hi, box, original, mode)
        multiplier = rationals(row[4])[0]
        encoded.append(f"  ({rule}, {lean_rat(multiplier)})")
    old_arithmetic = re.search(
        r"^private theorem arithmetic : (?:sparseCheck|check) lo hi objective terms (.+?) = true := by\n"
        r"  decide \+kernel\n", part, re.M)
    if old_arithmetic is None or old_arithmetic[1].strip("()") != threshold.strip("()"):
        raise ValueError("Unknown original arithmetic declaration")
    witnesses = ",\n".join(encoded)
    value_alias = re.search(r"^private (?:abbrev|def) values .*", part, re.M)
    needs_bridge = value_alias is None or "Intervals.values" not in value_alias[0]
    bridge = (
        f"private theorem rules_values (x : Configuration) : Rules.values .{mode} x = values x := by\n"
        "  funext i\n  fin_cases i <;> rfl\n\n"
    ) if needs_bridge else ""
    bounds = "(by rw [rules_values]; exact valueBounds x hx)" if needs_bridge else "(valueBounds x hx)"
    checked = f"Rules.sound (m := .{mode}) hx {bounds} arithmetic"
    if needs_bridge:
        checked = f"by simpa only [rules_values x] using {checked}"
    replacement = bridge + (
        f"private def witnesses : Rules.Witness := [\n{witnesses}]\n\n"
        f"private theorem arithmetic : Rules.check witnesses .{mode} box lo hi objective {threshold} = true := by\n"
        "  decide +kernel\n"
    )
    source = part[:rows[0].start()] + replacement + part[old_arithmetic.end():]
    old_application = re.compile(
        r"^  have h := check_sound lo hi objective \(values x\) terms .*\n"
        r"    \(valueBounds x hx\) \(admissible x hx\)(?: arithmetic|\n    \(by simpa only \[sparseCheck_eq_check\] using arithmetic\))$", re.M)
    source, matches = old_application.subn(
        f"  have h : (({threshold} : ℚ) : ℝ) < dot (fun i => (objective i : ℝ)) (values x) :=\n"
        f"    {checked}", source)
    if matches != 1:
        raise ValueError("Unknown original soundness application")
    count[0] += len(rows)
    return source


def render(original):
    count = [0]
    sections = re.split(r"(?=^private def box : Block := )", original, flags=re.M)
    if len(sections) < 2:
        raise ValueError("No fixed closed box")
    prefix, *parts = sections
    prefix = prefix.replace("module\n", "module\n\n"
                            "public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate\n", 1)
    source = prefix + "".join(render_part(part, count) for part in parts)
    if shape(source) != shape(original):
        raise ValueError("Exported Lean declarations changed")
    return source, count[0]


def originals(paths):
    """Read the pinned Git blobs without one process launch per file."""
    with subprocess.Popen(["git", "cat-file", "--batch"], stdin=subprocess.PIPE, stdout=subprocess.PIPE) as git:
        for path in paths:
            git.stdin.write(f"{BASELINE}:{path.as_posix()}\n".encode())
            git.stdin.flush()
            header = git.stdout.readline().split()
            if len(header) != 3 or header[1] != b"blob":
                raise ValueError(f"Missing baseline blob: {path}")
            data = git.stdout.read(int(header[2]))
            if git.stdout.read(1) != b"\n":
                raise ValueError(f"Bad blob framing: {path}")
            yield path, data.decode().replace("\r\n", "\n")
        git.stdin.close()
        if git.wait():
            raise ValueError("git cat-file failed")


def inventory():
    filenames = subprocess.check_output(["git", "ls-tree", "-r", "--name-only", BASELINE, G6],
                                        text=True).splitlines()
    return [Path(name) for name in filenames if FILENAME.search(name)]


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--root", action="append", help="Only select roots with this directory name")
    parser.add_argument("--write", action="store_true")
    parser.add_argument("--output", type=Path, required=True)
    args = parser.parse_args()
    paths = [p for p in inventory() if not args.root or p.parent.name in args.root]
    plans, errors = defaultdict(list), defaultdict(list)
    for path, original in originals(paths):
        try:
            source, count = render(original)
        except (ValueError, TypeError, IndexError, KeyError) as exc:
            errors[str(exc)[:170]].append(path.as_posix())
            continue
        if args.write:
            path.write_text(source, encoding="utf-8", newline="\n")
        plans[path.parent.as_posix()].append({
            "path": path.as_posix(), "rows": count,
            "original_lines": len(original.splitlines()), "lines": len(source.splitlines()),
            "original_bytes": len(original.encode()), "bytes": len(source.encode()),
        })
    result = {"baseline": BASELINE, "roots": dict(plans), "errors": dict(errors)}
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(json.dumps(result, indent=2) + "\n", encoding="utf-8")
    print(f"Converted {sum(map(len, plans.values()))} files in {len(plans)} roots")
    for problem, candidates in sorted(errors.items(), key=lambda x: -len(x[1])):
        print(f"{len(candidates):4} {problem} ({candidates[0]})")
    return int(bool(errors))


if __name__ == "__main__":
    raise SystemExit(main())
