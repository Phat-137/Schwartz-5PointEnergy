module

public import FivePointEnergy.PaperV4.PolynomialBounds
import Mathlib.Algebra.Order.Floor.Ring

@[expose] public section

namespace FivePointEnergy.PaperV4

open scoped BigOperators

/-- For a positive integer divisor, the Lean executable's Euclidean
division computes the rounding in B43, including negative coefficients. -/
theorem B43_floor_eq_ediv (coeff maxCoeff : ℤ) (hmax : 0 < maxCoeff) :
    ⌊((10^10 * coeff : ℤ) : ℝ) / (maxCoeff : ℝ)⌋ =
      (10^10 * coeff) / maxCoeff := by
  rw [Int.floor_div_cast_of_nonneg hmax.le, Int.floor_intCast]

/-- Step 1 of B43. The integer coefficients are obtained by rounding down
after multiplying by a positive common scale. -/
theorem B43_rounding_lower_bound {ι : Type*} (terms : Finset ι)
    (coeff monomial : ι → ℝ) (scale : ℝ)
    (hmonomial : ∀ i ∈ terms, 0 ≤ monomial i) :
    (∑ i ∈ terms, (⌊scale * coeff i⌋ : ℝ) * monomial i) ≤
      scale * ∑ i ∈ terms, coeff i * monomial i := by
  rw [Finset.mul_sum]
  refine Finset.sum_le_sum fun i hi => ?_
  rw [← mul_assoc]
  exact mul_le_mul_of_nonneg_right (Int.floor_le _) (hmonomial i hi)

/-- Step 2 of B43. Each removed term has coefficient `-1` and its
monomial lies below at least one of the three quadratic monomials. -/
theorem B43_remove_unit_terms {ι : Type*} (removed : Finset ι)
    (monomial : ι → ℝ) (remainder c d : ℝ) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hdiv : ∀ i ∈ removed,
      monomial i ≤ c^2 ∨ monomial i ≤ d^2 ∨ monomial i ≤ c*d) :
    remainder - (removed.card : ℝ) * (c^2 + d^2 + c*d) ≤
      remainder - ∑ i ∈ removed, monomial i := by
  apply sub_le_sub_left
  calc
    _ ≤ ∑ _i ∈ removed, (c^2 + d^2 + c*d) := by
      refine Finset.sum_le_sum fun i hi => ?_
      have hcd := mul_nonneg hc hd
      rcases hdiv i hi with h | h | h <;> linarith [sq_nonneg c, sq_nonneg d]
    _ = _ := by simp only [Finset.sum_const, nsmul_eq_mul]

/-- Combining the coefficient estimates with the polynomial comparison in
B43. Here `remainder` denotes the sum after deleting the unit terms. -/
theorem B43_of_rounded_polynomial {ι : Type*} (terms removed : Finset ι)
    (coeff monomial : ι → ℝ) (remainder c d : ℝ) {scale : ℝ} (hscale : 0 < scale)
    (hmonomial : ∀ i ∈ terms, 0 ≤ monomial i) (hc : 0 ≤ c) (hd : 0 ≤ d)
    (hdiv : ∀ i ∈ removed,
      monomial i ≤ c^2 ∨ monomial i ≤ d^2 ∨ monomial i ≤ c*d)
    (hsplit : ∑ i ∈ terms, (⌊scale * coeff i⌋ : ℝ) * monomial i =
      remainder - ∑ i ∈ removed, monomial i)
    (hpsi : 0 ≤ remainder - (removed.card : ℝ) * (c^2 + d^2 + c*d)) :
    0 ≤ ∑ i ∈ terms, coeff i * monomial i := by
  apply nonneg_of_mul_nonneg_right _ hscale
  have h := B43_rounding_lower_bound terms coeff monomial scale hmonomial
  rw [hsplit] at h
  exact (hpsi.trans (B43_remove_unit_terms removed monomial remainder c d hc hd hdiv)).trans h

end FivePointEnergy.PaperV4
