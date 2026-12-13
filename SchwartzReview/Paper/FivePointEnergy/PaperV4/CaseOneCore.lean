module

public import FivePointEnergy.TaskStatements.G1
import FivePointEnergy.Tasks.G1.Task_G1_2
import FivePointEnergy.Tasks.G1.IntervalRootMultiplicity
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FieldSimp

/-! The endpoint signs and the sum of the roots in Schwartz v4, §4.8, Case 1. -/

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open TaskStatements.G1 Polynomial Set
open Tasks.G1.Task_G1_3.CaseOne (interpolant_eval interpolant_derivative_eval)

/-- The leading coefficients after the normalization in equation (40), Case 1. -/
theorem equation40 (s : ℝ) (hs : s ∈ Set.Ioc (0 : ℝ) 6) (z : ℝ) :
    let L := (s + 12) * coeff .low s 4
    0 < L ∧
    (psi s (interpolant .low s)).eval z / L =
      z ^ 6 - (48 / (s + 12)) * z ^ 5 +
        ((s + 8) * coeff .low s 3 / L) * z ^ 4 - (32 * coeff .low s 3 / L) * z ^ 3 +
        ((s + 4) * coeff .low s 2 / L) * z ^ 2 +
        (((s + 2) * coeff .low s 1 - 16 * coeff .low s 2) / L) * z +
        ((s * coeff .low s 0 - 8 * coeff .low s 1) / L) := by
  dsimp only
  have h12 : 0 < s + 12 := by linarith [hs.1]
  have hc : 0 < coeff .low s 4 :=
      Tasks.G1.Task_G1_2.proof.positive .low s hs (3 : Fin 4)
  refine ⟨mul_pos h12 hc, ?_⟩
  rw [Tasks.G1.Task_G1_1.psi_eval, interpolant_eval, interpolant_derivative_eval]
  field_simp [h12.ne', hc.ne']
  ring

/-- Lemma 4.6, Case 1, from the total multiplicity, the sum of all six
roots when the sextic splits, and the two endpoint signs. -/
theorem lemma46_caseOne (s : ℝ) (hs : s ∈ Case.low.interval) :
    FourSimpleRoots (psi s (interpolant .low s)) := by
  let P := psi s (interpolant .low s)
  let L := (s + 12) * coeff .low s 4
  let g := -48 * coeff .low s 4
  have hL : 0 < L := (equation40 s hs 0).1
  have hP : P =
      C L * X^6 + C g * X^5 + C ((s+8)*coeff .low s 3)*X^4 +
      C (-32*coeff .low s 3)*X^3 + C ((s+4)*coeff .low s 2)*X^2 +
      C ((s+2)*coeff .low s 1-16*coeff .low s 2)*X +
      C (s*coeff .low s 0-8*coeff .low s 1) := by
    apply Polynomial.funext
    intro x
    simp only [P, Tasks.G1.Task_G1_1.psi_eval, interpolant_eval, interpolant_derivative_eval,
      eval_add, eval_mul, eval_pow, eval_C, eval_X, L, g]
    ring
  have hc6 : P.coeff 6 = L := by
    rw [hP]
    norm_num only [coeff_add, coeff_C_mul_X_pow, coeff_C_mul_X, coeff_C, ite_true, ite_false, add_zero]
  have hc5 : P.coeff 5 = g := by
    rw [hP]
    norm_num only [coeff_add, coeff_C_mul_X_pow, coeff_C_mul_X, coeff_C, ite_true, ite_false, add_zero, zero_add]
  have hdeg : P.natDegree = 6 := by
    refine le_antisymm (natDegree_le_iff_coeff_eq_zero.mpr ?_) (le_natDegree_of_ne_zero (hc6 ▸ hL.ne'))
    intro n hn
    have h0 : n ≠ 0 := by omega
    have h1 : n ≠ 1 := by omega
    have h2 : n ≠ 2 := by omega
    have h3 : n ≠ 3 := by omega
    have h4 : n ≠ 4 := by omega
    have h5 : n ≠ 5 := by omega
    have h6 : n ≠ 6 := by omega
    rw [hP]
    simp only [coeff_add, coeff_C_mul_X_pow, coeff_C_mul_X, coeff_C, ite_eq_right h0,
      ite_eq_right h1, ite_eq_right h2, ite_eq_right h3, ite_eq_right h4, ite_eq_right h5,
      ite_eq_right h6, add_zero]
  have hlc : P.leadingCoeff = L := by rw [← coeff_natDegree, hdeg, hc6]
  have hnc : P.nextCoeff = g := by
    rw [nextCoeff_of_natDegree_pos (hdeg ▸ (by decide : 0 < 6)), hdeg]
    exact hc5
  have hc : 0 < coeff .low s 4 :=
    Tasks.G1.Task_G1_2.proof.positive .low s hs (3 : Fin 4)
  have hbound : -P.nextCoeff < 4 * P.leadingCoeff := by
    rw [hnc, hlc]
    dsimp [L, g]
    nlinarith [mul_pos hs.1 hc]
  obtain ⟨h0, h4⟩ := Tasks.G1.Task_G1_2.proof.endpoints s hs
  exact Tasks.G1.IntervalRootMultiplicity.four_of_sextic hdeg (hlc ▸ hL) hbound h0 h4
    (Tasks.G1.Task_G1_1.roots_field .low s)

end FivePointEnergy.PaperV4

