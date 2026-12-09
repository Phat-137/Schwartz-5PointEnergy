"""Convert the exact stored rows of two accepted witnesses into trial data."""
from argparse import ArgumentParser
from pathlib import Path
import re
import subprocess

SAMPLES = {
    "g3_root0_1023031/Followup0000.lean": ("g3", "51", "CubicIntervals", "Cubic.energy_eq"),
    "g10Sharp_root0_0023120/DualBatch387.lean": ("g10Sharp", "10518", "SharpIntervals", "sharp_energy_eq"),
}
BASE = Path("FivePointEnergy/Tasks/G6/Batches")
ROW = re.compile(
    r"^private def r(\d+) : Term ℚ 50 := ⟨⟨sparseFast (\[.*\]), (.+)⟩, (.+)⟩$",
    re.M,
)


def source_before(path):
    return subprocess.check_output(
        ["git", "show", f"117569c35:{path.as_posix()}"], encoding="utf-8"
    )


def relation(body):
    # The same original geometric lemma is checked against the unchanged row.
    h = re.search(r"^  have h := (.+)$", body, re.M)
    if not h:
        raise ValueError("Expected one geometric inequality")
    result = h[1]
    if "productRows h1 h2" in result:
        for name in ("h1", "h2"):
            proof = re.search(rf"^  have {name} := (.+)$", body, re.M)[1]
            claim = re.search(rf"^  change (.+) at {name}$", body, re.M)[1]
            result = result.replace(f" {name}", f" (show {claim} from {proof})", 1)
    if result.endswith(" hq"):
        q = re.search(r"^  have hq : (.+) :=\n\s+(.+)$", body, re.M)
        result = result.removesuffix(" hq") + f" (show {q[1]} from {q[2]})"
    return result.replace("_hx", "hx")


def convert(relative, potential, value, intervals, energy, *, check):
    path = BASE / relative
    old = source_before(path)
    fields = [re.search(rf"^private def {name} .+$", old, re.M)[0] for name in ("box", "lo", "hi", "objective")]
    address = re.search(r"^private def address .+$", old, re.M)[0]
    imports = [line for line in old.splitlines() if line.startswith("public import ") and line.endswith(".Base")]
    imports += ["import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval"]
    opens = [line for line in old.splitlines() if line.startswith("open ")]
    namespace = re.search(r"^namespace (.+)$", old, re.M)[1]
    declared = re.search(r"^theorem (cert\d+) : (.+) := by$", old, re.M)
    rows = list(ROW.finditer(old))
    assert rows and list(map(int, (m[1] for m in rows))) == list(range(len(rows)))
    recipes = [
        relation(old[m.end():rows[i+1].start() if i+1<len(rows) else old.index("private def terms")])
        for i,m in enumerate(rows)
    ]
    terms = "\n".join(f"  ⟨{m[2]}, {m[3]}, {m[4]}⟩{',' if i+1<len(rows) else ''}"
                      for i,m in enumerate(rows))
    commands = "\n".join(f"    row ({recipe}){',' if i+1<len(rows) else ''}"
                         for i,recipe in enumerate(recipes))
    rules = ("CubicIntervals.values, CubicIntervals.slots, CubicIntervals.Slot.value"
             if potential == "g3" else
             "SharpIntervals.values, SharpIntervals.value, CubicIntervals.slots, CubicIntervals.Slot.value")
    p = f"""module

public import FivePointEnergy.Tasks.G6.GeometryDual.CompactCertificate
{chr(10).join(imports)}

@[expose] public section
{chr(10).join(opens)}

namespace {namespace}
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 10000000

{chr(10).join(fields)}
private abbrev values := {intervals}.values
{address}

private def rows : List (SparseWitness 50) := [
{terms}]

private theorem bounds_checked : {intervals}.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  {intervals}.check_sound hx bounds_checked i

local macro "row " "(" h:term ")" : tactic =>
  `(tactic| check_sparse_row ($h) unfolding
    [values, {rules}, lo, hi, product, centerDot, centerCoord_zero,
      centerCoord_one, centerCoord_two, center_norm_sq, halfDiagSq, box])

private theorem valid (x : Configuration) (hx : Contains box x) :
    RowsValid (values x) rows := by
  unfold rows
  check_sparse_rows [
{commands}]

private theorem arithmetic : sparseCheck lo hi objective (rows.map SparseWitness.term) ({value}) = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .{potential} box := by
  intro x hx _
  have h := sparseWitness_sound lo hi objective (values x) rows {value}
    (valueBounds x hx) (valid x hx) arithmetic
  rw [PotentialId.tbpEnergy_eq, {energy}]
  rw [show objective = sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1),
    (16,1), (17,1), (18,1), (19,1)] by rfl, dot_sparseFast] at h
  norm_num [values, {rules}, add_assoc] at h ⊢
  exact h

private theorem box_decoded : boxAt address = box :=
  blockEq_sound (by decide +kernel)

theorem {declared[1]} : {declared[2]} := by
  change StrictOnBlock .{potential} (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms {declared[1]}

end
end {namespace}
"""
    if check:
        if path.read_text(encoding="utf-8") != p:
            raise ValueError(f"{path} differs from the exact generated trial certificate")
    else:
        path.write_text(p,encoding="utf-8")
    print(relative,len(old.splitlines()),len(p.splitlines()),len(rows),flush=True)


if __name__ == "__main__":
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    options = parser.parse_args()
    for relative, args in SAMPLES.items():
        convert(relative, *args, check=options.check)
