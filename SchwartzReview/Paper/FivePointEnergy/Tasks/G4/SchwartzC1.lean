module

public import FivePointEnergy.Tasks.G4.Task_G4_7.Common
import FivePointEnergy.PaperV4.CriticalC1C22
import Mathlib.Analysis.Convex.SpecificFunctions.Basic
import Mathlib.Analysis.Convex.SpecificFunctions.Deriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Lemma 7.1 (C1) of Schwartz v4 on the closed critical square. -/

@[expose] public section

noncomputable section

namespace FivePointEnergy.Tasks.G4.SchwartzC1

open FivePointEnergy (criticalInterval)
open FivePointEnergy.Contracts (diagonalMap)
open FivePointEnergy.TaskStatements.G4 (oppositeBase crossBase)
open FivePointEnergy.Tasks.G4.Task_G4_7.Common

/-- The opposite base is strictly decreasing on `(0, 1)`:
`oppositeBase u − oppositeBase t = (t² − u²)(1 − t²u²) / (16 t² u²) < 0` for `0 < t < u < 1`. -/
private theorem oppositeBase_anti_strict {t u : ℝ} (ht : 0 < t) (htu : t < u) (hu : u < 1) :
    oppositeBase u < oppositeBase t := by
  have hu0 : 0 < u := lt_trans ht htu
  have hid : oppositeBase u - oppositeBase t
      = (t ^ 2 - u ^ 2) * (1 - t ^ 2 * u ^ 2) / (16 * t ^ 2 * u ^ 2) := by
    unfold oppositeBase
    field_simp [ne_of_gt ht, ne_of_gt hu0]
    ring
  have ht1 : t < 1 := lt_trans htu hu
  have h1 : t ^ 2 - u ^ 2 < 0 := by
    have := pow_lt_pow_left₀ htu ht.le (by norm_num : (2 : ℕ) ≠ 0)
    linarith
  have htu1 : t * u < 1 := by
    have := mul_le_mul_of_nonneg_left ht1.le hu0.le
    nlinarith
  have h2 : 0 < 1 - t ^ 2 * u ^ 2 := by
    have h3 : (t * u) ^ 2 < (1 : ℝ) ^ 2 :=
      pow_lt_pow_left₀ htu1 (mul_nonneg ht.le hu0.le) (by norm_num : (2 : ℕ) ≠ 0)
    rw [mul_pow] at h3
    nlinarith
  have key : oppositeBase u - oppositeBase t < 0 := by
    rw [hid, div_lt_iff₀ (by positivity : 0 < 16 * t ^ 2 * u ^ 2)]
    have := mul_neg_of_neg_of_pos h1 h2
    nlinarith
  linarith

/-- Strict midpoint inequality for `t ↦ t ^ p` with `p > 1` on the positive reals
(strict convexity of the power function at the equal-weight midpoint). -/
private theorem rpow_midpoint_lt {a b p : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : a ≠ b) (hp : 1 < p) :
    2 * ((a + b) / 2) ^ p < a ^ p + b ^ p := by
  have h : (((1 : ℝ) / 2) • a + ((1 : ℝ) / 2) • b) ^ p
      < ((1 : ℝ) / 2) • a ^ p + ((1 : ℝ) / 2) • b ^ p :=
    (strictConvexOn_rpow hp).2 ha.le hb.le hab (by norm_num) (by norm_num) (by norm_num)
  simp only [smul_eq_mul] at h
  have hm : (1 : ℝ) / 2 * a + 1 / 2 * b = (a + b) / 2 := by ring
  have h2 : 2 * ((1 : ℝ) / 2 * a + 1 / 2 * b) ^ p < a ^ p + b ^ p := by linarith
  rw [hm] at h2
  exact h2

/-- Strict midpoint convexity of the opposite terms for `s > 2`. -/
private theorem opp_strict {s x y : ℝ} (hs : 2 < s) (hx : x ∈ criticalInterval) (hy : y ∈ criticalInterval)
    (hxy : x ≠ y) :
    2 * oppositeBase (diagonalMap x y) ^ (s / 2) < oppositeBase x ^ (s / 2) + oppositeBase y ^ (s / 2) := by
  have hx0 : 0 < x := criticalInterval_pos hx
  have hy0 : 0 < y := criticalInterval_pos hy
  have hp1 : 1 < s / 2 := by linarith
  have hA : 0 < oppositeBase x := Task_G4_1.oppositeBase_pos hx0
  have hB : 0 < oppositeBase y := Task_G4_1.oppositeBase_pos hy0
  -- Off the diagonal the two opposite bases differ (strict antitonicity on `I ⊂ (0, 1)`).
  have hne : oppositeBase x ≠ oppositeBase y := by
    intro heq
    rcases lt_or_gt_of_ne hxy with hlt | hgt
    · exact (oppositeBase_anti_strict hx0 hlt (criticalInterval_lt_one hy)).ne' heq
    · exact (oppositeBase_anti_strict hy0 hgt (criticalInterval_lt_one hx)).ne heq
  -- Strict convexity of `t ↦ t ^ (s / 2)` at the equal-weight midpoint.
  have hconv := rpow_midpoint_lt hA hB hne hp1
  -- Monotonicity of the power function and `2 * opp z ≤ opp x + opp y`.
  have hmid : oppositeBase (diagonalMap x y) ≤ (oppositeBase x + oppositeBase y) / 2 := by
    have := PaperV4.C1_s2_wpd hx hy
    linarith
  have hz0 : 0 < oppositeBase (diagonalMap x y) :=
    Task_G4_1.oppositeBase_pos (criticalInterval_pos (Task_G4_1.diagonalMap_mem_criticalInterval hx hy))
  have hp0 : 0 ≤ s / 2 := (lt_trans zero_lt_one hp1).le
  have hmono : oppositeBase (diagonalMap x y) ^ (s / 2)
      ≤ ((oppositeBase x + oppositeBase y) / 2) ^ (s / 2) :=
    Real.rpow_le_rpow hz0.le hmid hp0
  linarith

theorem lemma7_1 {s x y : ℝ} (hs : 2 < s) (hx : x ∈ criticalInterval)
    (hy : y ∈ criticalInterval) :
    2 * oppositeBase (diagonalMap x y) ^ (s / 2) ≤
        oppositeBase x ^ (s / 2) + oppositeBase y ^ (s / 2) ∧
      (2 * oppositeBase (diagonalMap x y) ^ (s / 2) =
        oppositeBase x ^ (s / 2) + oppositeBase y ^ (s / 2) ↔ x = y) := by
  by_cases hxy : x = y
  · subst y
    rw [Task_G4_1.diagonalMap_fixed]
    constructor
    · exact le_of_eq (two_mul _)
    · simp [two_mul]
  · have h := opp_strict hs hx hy hxy
    exact ⟨h.le, ⟨fun heq => (h.ne heq).elim, fun heq => (hxy heq).elim⟩⟩

/-- Lemma 7.4 (C22), with equality on the diagonal. -/
theorem lemma7_4_cross {x y : ℝ} (hx : x ∈ criticalInterval) (hy : y ∈ criticalInterval) :
    let z := diagonalMap x y
    crossBase x y ≤ crossBase z z ∧ (crossBase x y = crossBase z z ↔ x = y) := by
  dsimp only
  by_cases hxy : x = y
  · subst y
    rw [Task_G4_1.diagonalMap_fixed]
    exact ⟨le_rfl, ⟨fun _ => rfl, fun _ => rfl⟩⟩
  · have hlt := PaperV4.C22_cross_wpd hx hy hxy
    exact ⟨hlt.le, ⟨fun h => (hlt.ne h).elim, fun h => (hxy h).elim⟩⟩

end FivePointEnergy.Tasks.G4.SchwartzC1
