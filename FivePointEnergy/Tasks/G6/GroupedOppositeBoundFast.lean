module

public import FivePointEnergy.Tasks.G6.GroupedOppositeBound
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! An equivalent grouped checker that shares per-point enclosures and checks
the minimizing endpoint of each affine edge. -/

@[expose] public section

namespace FivePointEnergy.Tasks.G6.GroupedOppositeBoundFast

open scoped BigOperators
open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open GroupedOppositeBound (model residues horizontal opposite)
open Batches.g4_root0_0022020.PairInterval (Interval residualQ slopeQ tbpQ)

structure PointBounds where
  rect : Rect
  norm : Interval
  x : Interval
  y : Interval
  z : Interval

def pointBounds (r : Rect) : PointBounds :=
  let sx := Batches.g4_root0_0022020.PairInterval.square r.xlo r.xhi
  let sy := Batches.g4_root0_0022020.PairInterval.square r.ylo r.yhi
  let n := (sx.1 + sy.1, sx.2 + sy.2)
  { rect := r
    norm := n
    x := TightPairBounds.coordinate r.xlo r.xhi n sy
    y := TightPairBounds.coordinate r.ylo r.yhi n sx
    z := (1 - 2 / (1 + n.1), 1 - 2 / (1 + n.2)) }

def coordBounds (p : PointBounds) : Fin 3 → Interval := ![p.x, p.y, p.z]

def northFrom (p : PointBounds) : Interval :=
  (4 - 4 / (1 + p.norm.1), 4 - 4 / (1 + p.norm.2))

def productBounds (a b : Interval) : Interval :=
  let ll := a.1 * b.1
  let lu := a.1 * b.2
  let ul := a.2 * b.1
  let uu := a.2 * b.2
  (min (min ll lu) (min ul uu), max (max ll lu) (max ul uu))

def planarFrom (p q : PointBounds) : Interval :=
  let n := Batches.g4_root0_0022020.PairInterval.diffBounds p.rect q.rect
  let chord : Interval :=
    (max 0 (4 - 4 * n.2 / ((1 + p.norm.1) * (1 + q.norm.1))),
     min 4 (4 - 4 * n.1 / ((1 + p.norm.2) * (1 + q.norm.2))))
  let terms (k : Fin 3) := productBounds (coordBounds p k) (coordBounds q k)
  (max chord.1 (2 + 2 * ∑ k, (terms k).1), min chord.2 (2 + 2 * ∑ k, (terms k).2))

def addBounds (a b : Interval) : Interval := (a.1 + b.1, a.2 + b.2)

structure CheckInputs where
  p : Interval
  q : Interval
  horiz : Interval
  residue : ℚ

def inputs (potential : PotentialId) (b : Block) (tp tq ta sp sq sa : ℚ) : CheckInputs :=
  let b0 := pointBounds (b 0)
  let b1 := pointBounds (b 1)
  let b2 := pointBounds (b 2)
  let b3 := pointBounds (b 3)
  let s0 := slopeQ potential 0
  let d02 := planarFrom b0 b2
  let d13 := planarFrom b1 b3
  let x := productBounds (addBounds b0.x b2.x) (addBounds b1.x b3.x)
  let y := productBounds (addBounds b0.y b2.y) (addBounds b1.y b3.y)
  let rem := residualQ potential
  { p := addBounds b0.z b2.z
    q := addBounds b1.z b3.z
    horiz := addBounds x y
    residue := rem ta sa (planarFrom b0 b1) + rem 0 s0 d02 +
      rem ta sa (planarFrom b0 b3) + rem tp sp (northFrom b0) +
      rem ta sa (planarFrom b1 b2) + rem 0 s0 d13 +
      rem tq sq (northFrom b1) + rem ta sa (planarFrom b2 b3) +
      rem tp sp (northFrom b2) + rem tq sq (northFrom b3) +
      s0 * (d02.2 + d13.2) }

private theorem planarFrom_eq (r s : Rect) :
    planarFrom (pointBounds r) (pointBounds s) = TightPairBounds.planar r s := by
  rfl

private theorem inputs_eq (potential : PotentialId) (b : Block) (tp tq ta : ℚ) :
    inputs potential b tp tq ta (slopeQ potential tp) (slopeQ potential tq) (slopeQ potential ta) =
      ⟨opposite b 0 2 2, opposite b 1 3 2, horizontal b, residues potential b tp tq ta⟩ := by
  simp only [inputs, planarFrom_eq]
  rfl

def lowCorner (c sp sq sa d p qlo qhi : ℚ) : ℚ :=
  let q := if 0 ≤ sq + sa*p then min qlo qhi else max qlo qhi
  model c sp sq sa d p q

private theorem lowCorner_eq_min (c sp sq sa d p qlo qhi : ℚ) :
    lowCorner c sp sq sa d p qlo qhi =
      min (model c sp sq sa d p qlo) (model c sp sq sa d p qhi) := by
  have affine (q : ℚ) :
      model c sp sq sa d p q = model c sp sq sa d p 0 + 2 * (sq + sa*p)*q := by
    simp only [model]
    ring
  by_cases hs : 0 ≤ sq + sa*p
  · have mono : Monotone (model c sp sq sa d p) := by
      intro a b hab
      rw [affine a, affine b]
      exact add_le_add (le_refl _) (mul_le_mul_of_nonneg_left hab (mul_nonneg (by norm_num : (0 : ℚ) ≤ 2) hs))
    by_cases hq : qlo ≤ qhi
    · simp only [lowCorner, ite_eq_left hs, min_eq_left hq, min_eq_left (mono hq)]
    · have hr := le_of_not_ge hq
      simp only [lowCorner, ite_eq_left hs, min_eq_right hr, min_eq_right (mono hr)]
  · have anti : Antitone (model c sp sq sa d p) := by
      intro a b hab
      rw [affine a, affine b]
      exact add_le_add (le_refl _) (mul_le_mul_of_nonpos_left hab (mul_nonpos_of_nonneg_of_nonpos (by norm_num : (0 : ℚ) ≤ 2) (le_of_not_ge hs)))
    by_cases hq : qlo ≤ qhi
    · simp only [lowCorner, ite_eq_right hs, max_eq_right hq, min_eq_right (anti hq)]
    · have hr := le_of_not_ge hq
      simp only [lowCorner, ite_eq_right hs, max_eq_left hr, min_eq_left (anti hr)]

/-- Share the coordinate and chord intervals and minimize along each of the two affine edges. -/
def check (potential : PotentialId) (b : Block) (tp tq ta : ℚ) : Bool :=
  let sp := slopeQ potential tp
  let sq := slopeQ potential tq
  let sa := slopeQ potential ta
  let data := inputs potential b tp tq ta sp sq sa
  let d := if 0 ≤ sa then data.horiz.1 else data.horiz.2
  let edge := lowCorner data.residue sp sq sa d
  let target := tbpQ potential
  decide (0 ≤ tp ∧ 0 ≤ tq ∧ 0 ≤ ta ∧
    target < edge data.p.1 data.q.1 data.q.2 ∧
    target < edge data.p.2 data.q.1 data.q.2)

private theorem check_eq_baseline (potential : PotentialId) (b : Block) (tp tq ta : ℚ) :
    check potential b tp tq ta = GroupedOppositeBound.check potential b tp tq ta := by
  simp only [check, GroupedOppositeBound.check, inputs_eq, lowCorner_eq_min, lt_min_iff, and_assoc]

theorem sound (potential : PotentialId) {b : Block} {tp tq ta : ℚ}
    (h : check potential b tp tq ta = true) : StrictOnBlock potential b := by
  rw [check_eq_baseline] at h
  exact GroupedOppositeBound.sound potential h

end FivePointEnergy.Tasks.G6.GroupedOppositeBoundFast
