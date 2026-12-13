module

public import FivePointEnergy.PaperV4.CriticalWPD
public import FivePointEnergy.Tasks.G4.Task_G4_1
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

@[expose] public section

namespace FivePointEnergy.PaperV4

open FivePointEnergy Contracts TaskStatements.G4 Tasks.G4 CriticalWPD

def criticalX : Poly := 55+X
def criticalY : Poly := 55+Y
def criticalZ : Poly := 64*(criticalX+criticalY)+(criticalX-criticalY)^2

/-- Cleared numerator of the antipodal difference in `LemmaC1.m`, before
dividing by the square of the difference of the two unit-box parameters. -/
def c1Numerator : Poly :=
  let u := criticalX
  let v := criticalY
  let w := criticalZ
  2^14*w^2*((4096+u^2)^2*v^2+(4096+v^2)^2*u^2) - 2*u^2*v^2*(2^26+w^2)^2

/-- The cleared numerator of the reverse cross-base difference in `LemmaC22.m`. -/
def c22Numerator : Poly :=
  let u := criticalX
  let v := criticalY
  let w := criticalZ
  (2^26+w^2)^2*(u^2+v^2)-2^15*w^2*(4096+u^2)*(4096+v^2)

def diagonalQuotient (p : Poly) : Poly := (divDiagonal (divDiagonal p).1).1

def checkDiagonal (p : Poly) : Bool :=
  zeroRow (divDiagonal p).2 && zeroRow (divDiagonal (divDiagonal p).1).2 &&
    checkStrict (diagonalQuotient p)

theorem checkDiagonal_sound {p : Poly} {x y : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1)
    (hy : y ∈ Set.Icc (0:ℝ) 1) (h : checkDiagonal p = true) :
    0 ≤ eval p x y ∧ (0 < eval p x y ↔ x ≠ y) := by
  simp only [checkDiagonal, Bool.and_eq_true] at h
  rw [eval_divDiagonal_twice _ _ _ h.1.1 h.1.2, ← diagonalQuotient]
  have hp := checkStrict_sound _ hx hy h.2
  refine ⟨mul_nonneg (sq_nonneg _) hp.le, ?_⟩
  rw [mul_pos_iff_of_pos_right hp, sq_pos_iff, sub_ne_zero]

set_option maxRecDepth 100000 in
theorem c1Numerator_wpd : checkDiagonal c1Numerator = true := by decide +kernel

set_option maxRecDepth 100000 in
theorem c22Numerator_wpd : checkDiagonal c22Numerator = true := by decide +kernel

theorem critical_unit {x : ℝ} (hx : x ∈ criticalInterval) : 64*x-55 ∈ Set.Icc (0:ℝ) 1 := by
  change x ∈ Set.Icc (55/64) (56/64) at hx
  exact ⟨by linarith [hx.1], by linarith [hx.2]⟩

theorem critical_scaled (x y : ℝ) :
    eval criticalX (64*x-55) (64*y-55) = 64*x ∧
    eval criticalY (64*x-55) (64*y-55) = 64*y ∧
    eval criticalZ (64*x-55) (64*y-55) = 8192*diagonalMap x y := by
  simp only [criticalX, criticalY, criticalZ, eval_ofNat, eval_X, eval_Y, eval_add, eval_mul,
    eval_sub, eval_pow, diagonalMap]
  constructor
  · ring
  constructor <;> ring

private theorem c1Numerator_eq {x y : ℝ} (hx : 0 < x) (hy : 0 < y) (hz : 0 < diagonalMap x y) :
    eval c1Numerator (64*x-55) (64*y-55) =
      (2^30*(64*x)^2*(64*y)^2*(8192*diagonalMap x y)^2) *
        (oppositeBase x + oppositeBase y - 2*oppositeBase (diagonalMap x y)) := by
  obtain ⟨hu,hv,hw⟩ := critical_scaled x y
  simp only [c1Numerator, eval_ofNat, eval_add, eval_sub, eval_mul, eval_pow, hu,hv,hw]
  generalize hz' : diagonalMap x y = z
  have hz0 : 0 < z := hz' ▸ hz
  unfold oppositeBase
  field_simp
  ring

private theorem c22Numerator_eq {x y : ℝ} (hx : 0 < x) (hz : 0 < diagonalMap x y) :
    eval c22Numerator (64*x-55) (64*y-55) =
      (2^29*((64*x)^2+(64*y)^2)*(8192*diagonalMap x y)^2) *
        (crossBase (diagonalMap x y) (diagonalMap x y) - crossBase x y) := by
  obtain ⟨hu,hv,hw⟩ := critical_scaled x y
  simp only [c22Numerator, eval_ofNat, eval_add, eval_sub, eval_mul, eval_pow, hu,hv,hw]
  generalize hz' : diagonalMap x y = z
  have hz0 : 0 < z := hz' ▸ hz
  have hS : 0 < x^2+y^2 := add_pos_of_pos_of_nonneg (sq_pos_of_pos hx) (sq_nonneg _)
  unfold crossBase
  rw [show z^2+z^2 = 2*z^2 by ring]
  field_simp
  ring

/-- C1 at the integer exponent used in the original proof. -/
theorem C1_s2_wpd {x y : ℝ} (hx : x ∈ criticalInterval) (hy : y ∈ criticalInterval) :
    2*oppositeBase (diagonalMap x y) ≤ oppositeBase x + oppositeBase y := by
  have hp : ∀ {t : ℝ}, t ∈ criticalInterval → 0 < t := fun ht =>
    (by norm_num : (0:ℝ) < 55/64).trans_le ht.1
  have hz := Task_G4_1.diagonalMap_mem_criticalInterval hx hy
  have hh := (checkDiagonal_sound (critical_unit hx) (critical_unit hy) c1Numerator_wpd).1
  rw [c1Numerator_eq (hp hx) (hp hy) (hp hz)] at hh
  have hx0 := hp hx
  have hy0 := hp hy
  have hz0 := hp hz
  exact sub_nonneg.mp (nonneg_of_mul_nonneg_right hh (by positivity))

/-- C22's weak cross-base comparison from the published polynomial. -/
theorem C22_cross_le_wpd {x y : ℝ} (hx : x ∈ criticalInterval) (hy : y ∈ criticalInterval) :
    crossBase x y ≤ crossBase (diagonalMap x y) (diagonalMap x y) := by
  have hp : ∀ {t : ℝ}, t ∈ criticalInterval → 0 < t := fun ht =>
    (by norm_num : (0:ℝ) < 55/64).trans_le ht.1
  have hz := hp (Task_G4_1.diagonalMap_mem_criticalInterval hx hy)
  have hx0 := hp hx
  have hh := (checkDiagonal_sound (critical_unit hx) (critical_unit hy) c22Numerator_wpd).1
  rw [c22Numerator_eq hx0 hz] at hh
  exact sub_nonneg.mp (nonneg_of_mul_nonneg_right hh (by positivity))

/-- C22's cross-base comparison reconstructed from the published polynomial.
Off the diagonal, the square factored out by `LemmaC22.m` is strictly positive. -/
theorem C22_cross_wpd {x y : ℝ} (hx : x ∈ criticalInterval) (hy : y ∈ criticalInterval)
    (hne : x ≠ y) : crossBase x y < crossBase (diagonalMap x y) (diagonalMap x y) := by
  have hp : ∀ {t : ℝ}, t ∈ criticalInterval → 0 < t := fun ht =>
    (by norm_num : (0:ℝ) < 55/64).trans_le ht.1
  have hz := hp (Task_G4_1.diagonalMap_mem_criticalInterval hx hy)
  have hx0 := hp hx
  have hdiff : 64*x-55 ≠ 64*y-55 := fun h => hne (by linarith)
  have hh := (checkDiagonal_sound (critical_unit hx) (critical_unit hy) c22Numerator_wpd).2.mpr hdiff
  rw [c22Numerator_eq hx0 hz] at hh
  exact sub_pos.mp (pos_of_mul_pos_right hh (by positivity))

end FivePointEnergy.PaperV4
