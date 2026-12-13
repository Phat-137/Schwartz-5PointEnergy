module

public import FivePointEnergy.Tasks.G1.Task_G1_7.Algebra
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! The explicit root count at the left endpoint of Schwartz v4, §4.8. -/

noncomputable section

open Set Polynomial

namespace FivePointEnergy.Tasks.G1.Task_G1_7.Continuation

open Certificate

private def atSix : Polynomial ℝ :=
  -1200577 + 56894*X + 1928877*X^2 - 350660*X^3 - 189125*X^4 -
    77430*X^5 - 3115*X^6 + 46280*X^7

set_option maxHeartbeats 1000000 in
private theorem atSix_eq (t : ℝ) :
    38669184 * (beta 6).derivative.eval t = atSix.eval t := by
  have hu : u 6 = 8/27 := by
    rw [u, show (6 : ℝ) / 2 = ((3 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
    norm_num
  have hv : v 6 = 1/8 := by
    rw [v, show (6 : ℝ) / 2 = ((3 : ℕ) : ℝ) by norm_num, Real.rpow_natCast]
    norm_num
  have hs : scale 6 = 1/2148288 := by
    rw [scale, show -(6 : ℝ) / 2 = -((3 : ℕ) : ℝ) by norm_num,
      Real.rpow_neg (by norm_num), Real.rpow_natCast]
    norm_num
  simp only [beta, derivative_sum, derivative_C_mul_X_pow, eval_finsetSum,
    eval_mul, eval_C, eval_pow, eval_X]
  simp [atSix, betaRows, Row.eval, Row.evalAt, Quad.eval, hu, hv, hs,
    Fin.sum_univ_succ, eval_ofNat]
  ring

private theorem atSix_deriv (t : ℝ) : atSix.derivative.eval t =
    56894 + 3857754*t - 1051980*t^2 - 756500*t^3 - 387150*t^4 - 18690*t^5 +
      323960*t^6 := by
  simp [atSix, derivative_add, derivative_sub, derivative_mul, eval_ofNat]
  ring

private theorem atSix_continuous : Continuous atSix.eval :=
  continuous_iff_continuousAt.mpr fun t => (atSix.hasDerivAt t).continuousAt

private theorem atSix_strictMono : StrictMonoOn atSix.eval (Icc (0 : ℝ) 1) := by
  apply strictMonoOn_of_deriv_pos (convex_Icc 0 1) atSix_continuous.continuousOn
  intro t ht
  have ht' := interior_subset (s := Icc (0 : ℝ) 1) ht
  rw [(atSix.hasDerivAt t).deriv, atSix_deriv]
  have pow_le (n : ℕ) (hn : 1 ≤ n) : t^n ≤ t := by
    simpa using pow_le_pow_of_le_one ht'.1 ht'.2 hn
  linarith [pow_le 2 (by decide), pow_le 3 (by decide), pow_le 4 (by decide),
    pow_le 5 (by decide), ht'.1, pow_nonneg ht'.1 6]

private theorem atSix_pos_of_one_le {t : ℝ} (ht : 1 ≤ t) : 0 < atSix.eval t := by
  let x := t - 1
  have hx : 0 ≤ x := sub_nonneg.mpr ht
  have h : atSix.eval t = 211144 + 2024288*x - 106998*x^2 - 323960*x^3 +
      996800*x^4 + 875760*x^5 + 320845*x^6 + 46280*x^7 := by
    simp [atSix, x, eval_ofNat]
    ring
  rw [h]
  by_cases hx₁ : x ≤ 1
  · have pow_le (n : ℕ) (hn : 1 ≤ n) : x^n ≤ x := by
      simpa using pow_le_pow_of_le_one hx hx₁ hn
    linarith [pow_le 2 (by decide), pow_le 3 (by decide), pow_nonneg hx 4,
      pow_nonneg hx 5, pow_nonneg hx 6, pow_nonneg hx 7]
  · have hx₁' := le_of_not_ge hx₁
    linarith [pow_le_pow_right₀ hx₁' (show 2 ≤ 4 by decide),
      pow_le_pow_right₀ hx₁' (show 3 ≤ 4 by decide), pow_nonneg hx 4,
      pow_nonneg hx 5, pow_nonneg hx 6, pow_nonneg hx 7]

/-- The polynomial at exponent six has exactly one derivative root in `[0,4]`. -/
public theorem base_root_count :
    ∃! t : Icc (0 : ℝ) 4, (beta 6).derivative.eval (t : ℝ) = 0 := by
  have h0 : atSix.eval 0 < 0 := by norm_num [atSix, eval_ofNat]
  have h1 : 0 < atSix.eval 1 := atSix_pos_of_one_le (by norm_num)
  obtain ⟨t, ht, hz⟩ := intermediate_value_Icc (by norm_num : (0 : ℝ) ≤ 1)
    atSix_continuous.continuousOn (show 0 ∈ Icc (atSix.eval 0) (atSix.eval 1) from ⟨h0.le, h1.le⟩)
  have he {x : ℝ} : (beta 6).derivative.eval x = 0 ↔ atSix.eval x = 0 := by
    rw [← atSix_eq, mul_eq_zero]
    norm_num
  refine ⟨⟨t, ht.1, ht.2.trans (by norm_num)⟩, he.mpr hz, ?_⟩
  intro y hy
  have hyz := he.mp hy
  have hy₁ : (y : ℝ) ≤ 1 := by
    by_contra! hh
    exact (atSix_pos_of_one_le hh.le).ne' hyz
  exact Subtype.ext (atSix_strictMono.injOn ⟨y.property.1, hy₁⟩ ht (hyz.trans hz.symm))

end FivePointEnergy.Tasks.G1.Task_G1_7.Continuation
