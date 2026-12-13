module

public import FivePointEnergy.Tasks.G1.Task_G1_7.Algebra
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! The coefficient partial sums on the sixteen quarter-intervals of §4.8. -/

@[expose] public section

open scoped BigOperators
open Set Polynomial

namespace FivePointEnergy.Tasks.G1.Task_G1_7.Certificate

/-- The columns of Schwartz's matrices `M₆`, `M₄`, and `M₃` in equation (41). -/
def paperGammaRows : Fin 8 → Row := ![
  ⟨⟨892440, -73350, 1473⟩, ⟨-345600, -199296, 7104⟩, ⟨-546840, 18366, 0⟩⟩,
  ⟨⟨3376800, -246888, 4092⟩, ⟨-1576320, -698784, 8432⟩, ⟨-1800480, 17112, 0⟩⟩,
  ⟨⟨410040, -228942, 10557⟩, ⟨-509760, 75216, 33960⟩, ⟨99720, 80766, 0⟩⟩,
  ⟨⟨1157760, -165792, 5808⟩, ⟨-760320, -149376, 11968⟩, ⟨-397440, 24288, 0⟩⟩,
  ⟨⟨683400, -110370, 4455⟩, ⟨-448800, -79960, 9180⟩, ⟨-234600, 18630, 0⟩⟩,
  ⟨⟨96480, -41688, 2772⟩, ⟨-63360, 5856, 5712⟩, ⟨-33120, 11592, 0⟩⟩,
  ⟨⟨-506520, 27510, 1155⟩, ⟨332640, 94920, 2380⟩, ⟨173880, 4830, 0⟩⟩,
  ⟨⟨64320, -2064, -264⟩, ⟨-42240, -12992, -544⟩, ⟨-22080, -1104, 0⟩⟩]

theorem paperGammaRows_eq (i : Fin 8) : gammaRow i = paperGammaRows i := by
  fin_cases i <;> decide +kernel

/-- Equation (42), with the paper's three powers and exact coefficient tables. -/
theorem equation42 (s t : ℝ) :
    268536 * (12 : ℝ)^(s/2) *
          ((beta s).derivative.derivative - (beta s).derivative).eval t =
      ∑ i : Fin 8, (((paperGammaRows i).half.eval s * (3 : ℝ)^(s/2) +
        (paperGammaRows i).twoThirds.eval s * (4 : ℝ)^(s/2) +
        (paperGammaRows i).one.eval s * (6 : ℝ)^(s/2)) * t^i.val) := by
  have h₆ : (12 : ℝ)^(s/2) * (2 : ℝ)^(-s/2) = (6 : ℝ)^(s/2) := by
    rw [show -s / 2 = -(s / 2) by ring, Real.rpow_neg (by norm_num),
      ← div_eq_mul_inv, ← Real.div_rpow (by norm_num) (by norm_num)]
    norm_num
  have h₄ : (6 : ℝ)^(s/2) * u s = (4 : ℝ)^(s/2) := by
    rw [u, ← Real.mul_rpow (by norm_num) (by norm_num)]
    norm_num
  have h₃ : (6 : ℝ)^(s/2) * v s = (3 : ℝ)^(s/2) := by
    rw [v, ← Real.mul_rpow (by norm_num) (by norm_num)]
    norm_num
  rw [gamma_eq, scale, ← mul_assoc]
  conv_lhs =>
    congr
    · rw [show 268536 * (12 : ℝ)^(s/2) * ((2 : ℝ)^(-s/2) / 268536) =
          (12 : ℝ)^(s/2) * (2 : ℝ)^(-s/2) by ring, h₆]
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro i _
  rw [paperGammaRows_eq]
  unfold Row.eval Row.evalAt
  linear_combination t ^ i.val * (paperGammaRows i).twoThirds.eval s * h₄ +
    t ^ i.val * (paperGammaRows i).half.eval s * h₃

/-- The partial sum through degree `j` after the affine substitution
`t = (k + w)/4`. The common multiplier `4^7` clears the denominators. -/
def paperPrefixRow (k : Fin 16) (j : Fin 8) : Row :=
  sumRows fun i => if i ≤ j then affineRow k.val 1 i else default

private noncomputable def paperWeight (j : Fin 8) (w : ℝ) : ℝ :=
  if j.val = 7 then w ^ j.val else (1 - w) * w ^ j.val

private theorem paperWeight_nonneg {w : ℝ} (hw : w ∈ Icc (0 : ℝ) 1) (j : Fin 8) :
    0 ≤ paperWeight j w := by
  unfold paperWeight
  split
  · exact pow_nonneg hw.1 _
  · exact mul_nonneg (sub_nonneg.mpr hw.2) (pow_nonneg hw.1 _)

set_option maxHeartbeats 2000000 in
private theorem paperPrefix_eq (s w : ℝ) (k : Fin 16) :
    (∑ i : Fin 8, (affineRow k.val 1 i).eval s * w ^ i.val) =
      ∑ j : Fin 8, (paperPrefixRow k j).eval s * paperWeight j w := by
  unfold paperPrefixRow paperWeight
  simp only [sumRows_eval, Fin.sum_univ_succ]
  norm_num
  ring

/-- Abel's partial-sum expansion gives strict positivity on the whole
quarter-interval from the eight coefficient partial sums. -/
theorem gamma_paper_cell_positive {s w : ℝ} (k : Fin 16) (hw : w ∈ Icc (0 : ℝ) 1)
    (h : ∀ j : Fin 8, 0 < (paperPrefixRow k j).eval s) :
    0 < ((beta s).derivative.derivative - (beta s).derivative).eval
      (((k.val : ℝ) + w) / 4) := by
  have hex : ∃ j : Fin 8, 0 < paperWeight j w := by
    by_cases hzero : w = 0
    · exact ⟨0, by norm_num [paperWeight, hzero]⟩
    · exact ⟨7, by simpa [paperWeight] using pow_pos (lt_of_le_of_ne hw.1 fun he => hzero he.symm) 7⟩
  obtain ⟨j, hj⟩ := hex
  have hp : 0 < ∑ j : Fin 8, (paperPrefixRow k j).eval s * paperWeight j w :=
    Finset.sum_pos' (s := Finset.univ)
      (fun i _ => mul_nonneg (h i).le (paperWeight_nonneg hw i))
      ⟨j, Finset.mem_univ _, mul_pos (h j) hj⟩
  rw [← paperPrefix_eq] at hp
  have hscaled := affine_eq s w k.val 1
  norm_num only [Nat.cast_one, one_mul] at hscaled
  rw [← hscaled] at hp
  rw [gamma_eq]
  refine mul_pos (scale_pos s) ?_
  exact pos_of_mul_pos_right hp (by norm_num)

/-- The sixteen consecutive quarter-intervals cover the closed range `[0,4]`. -/
theorem gamma_of_paper_prefixes {s t : ℝ} (ht : t ∈ Icc (0 : ℝ) 4)
    (h : ∀ (k : Fin 16) (j : Fin 8), 0 < (paperPrefixRow k j).eval s) :
    0 < ((beta s).derivative.derivative - (beta s).derivative).eval t := by
  by_cases hlt : t < 4
  · have ht₀ : 0 ≤ 4*t := mul_nonneg (by norm_num) ht.1
    have hk : ⌊4*t⌋₊ < 16 := (Nat.floor_lt ht₀).mpr (by norm_num; linarith)
    let k : Fin 16 := ⟨⌊4*t⌋₊, hk⟩
    let w : ℝ := 4*t - k.val
    have hw₀ : 0 ≤ w := sub_nonneg.mpr (Nat.floor_le ht₀)
    have hw₁ : w ≤ 1 := by
      have hh := Nat.lt_floor_add_one (4*t)
      dsimp [w, k]
      linarith
    have he : ((k.val : ℝ) + w) / 4 = t := by dsimp [w]; ring
    rw [← he]
    exact gamma_paper_cell_positive k ⟨hw₀, hw₁⟩ (h k)
  · have he : t = 4 := le_antisymm ht.2 (le_of_not_gt hlt)
    subst t
    convert gamma_paper_cell_positive 15 (w := 1) (by norm_num) (h 15) using 3; norm_num

end FivePointEnergy.Tasks.G1.Task_G1_7.Certificate
