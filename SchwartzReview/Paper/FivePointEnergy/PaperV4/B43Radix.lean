module

public import FivePointEnergy.PaperV4.B43Degree
import FivePointEnergy.PaperV4.PackedPolynomialBounds
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity

@[expose] public section

namespace FivePointEnergy.PaperV4
open Polynomial
open scoped BigOperators

set_option exponentiation.threshold 512

/-- A coefficientwise bound for the packed numerator, obtained by bounding
the three factored powers with polynomials with nonnegative coefficients. -/
theorem b43_packed_original_coeff_bound (i : ℕ) :
    ((packPolynomial b43PackingWeight b43OriginalPolynomial).coeff i).natAbs < 2^458 := by
  have hX (axis : Fin 4) :
      packPolynomial b43PackingWeight (MvPolynomial.X axis) = X ^ b43PackingWeight axis := by
    simp [packPolynomial]
  let hVariable (axis : Fin 4) := majorized_X.pow (b43PackingWeight axis)
  have x := (majorized_nat 416).add ((majorized_nat 82).mul (hVariable 1))
  have y := (majorized_nat 348).add ((majorized_nat 117).mul (hVariable 0))
  have s := (majorized_nat 59).neg.mul (hVariable 2)
  have h := (majorized_nat 16).mul (hVariable 3)
  have scale := (majorized_nat 512).pow 2
  have E := (x.pow 2).add (y.pow 2)
  have L := (x.pow 2).add (((h.sub s).add y).pow 2)
  have R := (x.pow 2).add (((h.sub s).sub y).pow 2)
  have first := (scale.add (x.pow 2)).add (h.pow 2)
  have P := ((first.mul (scale.add ((s.sub y).pow 2))).mul E).mul R
  have Q := ((first.mul (scale.add ((s.add y).pow 2))).mul E).mul L
  have T := (((scale.add (x.pow 2)).mul (scale.add (y.pow 2))).mul L).mul R
  have bound := (((P.pow 6).add (Q.pow 6)).sub ((majorized_nat 2).mul (T.pow 6))).le_eval_one i
  simp only [eval_add, eval_mul, eval_pow, eval_X, one_pow, eval_natCast] at bound
  have exactBound : _ < (2:ℕ)^458 := bound.trans_lt (by norm_num)
  convert exactBound using 1
  simp only [b43OriginalPolynomial, b43IntegerNumerator, b43IntegerFactors, map_add,
    map_sub, map_mul, map_pow, map_neg, map_ofNat, hX, Nat.cast_ofNat]

/-- A single sum bound on the submitted table suffices for the signed
coefficient bound in the radix injectivity lemma. -/
theorem b43_packed_residual_small (terms : Finset (Fin 4 → ℕ))
    (coeff : (Fin 4 → ℕ) → ℤ) (htable : (∑ i ∈ terms, (coeff i).natAbs) < 2^494) (n : ℕ) :
    ((packPolynomial b43PackingWeight
      (b43OriginalPolynomial - 65536*b43TablePolynomial terms coeff)).coeff n).natAbs <
        ((2:ℤ)^512).natAbs := by
  rw [map_sub, coeff_sub, map_mul, map_ofNat]
  have hsum : ((packPolynomial b43PackingWeight (b43TablePolynomial terms coeff)).coeff n).natAbs ≤
      ∑ i ∈ terms, (coeff i).natAbs := by
    rw [b43TablePolynomial, map_sum, finsetSum_coeff]
    refine (Int.natAbs_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
    rw [packPolynomial_monomial, coeff_monomial, Finsupp.single_apply]
    split <;> simp
  have hmul : ((65536 * packPolynomial b43PackingWeight (b43TablePolynomial terms coeff)).coeff n).natAbs =
      65536*((packPolynomial b43PackingWeight (b43TablePolynomial terms coeff)).coeff n).natAbs := by
    change ((C (65536:ℤ) * _).coeff n).natAbs = _
    rw [coeff_C_mul, Int.natAbs_mul]
    rfl
  refine (Int.natAbs_sub_le _ _).trans_lt ?_
  rw [hmul]
  have hnum := b43_packed_original_coeff_bound n
  have hbig : (2:ℕ)^458 + 65536 * 2^494 < ((2:ℤ)^512).natAbs := by norm_num
  exact (Nat.add_le_add hnum.le (Nat.mul_le_mul_left _ (hsum.trans htable.le))).trans_lt hbig

/-- Recover the exact multivariate identity using the fixed B43 radix. -/
theorem b43_table_of_certified_encoding (terms : Finset (Fin 4 → ℕ))
    (coeff : (Fin 4 → ℕ) → ℤ)
    (hrange : ∀ i ∈ terms, i 0 < 37 ∧ i 1 < 37 ∧ i 2 < 25 ∧ i 3 < 25)
    (htable : (∑ i ∈ terms, (coeff i).natAbs) < 2^494)
    (hencoded :
      let base := (2:ℤ)^512
      b43IntegerNumerator (base^23125) (base^625) (base^25) base =
        65536 * (packPolynomial b43PackingWeight (b43TablePolynomial terms coeff)).eval base) :
    b43OriginalPolynomial = 65536*b43TablePolynomial terms coeff :=
  b43_table_eq_of_packed terms coeff ((2:ℤ)^512) (by positivity)
    (b43_packed_residual_support terms coeff hrange) (b43_packed_residual_small terms coeff htable)
    (by rw [b43_original_packed_eval]; exact hencoded)

end FivePointEnergy.PaperV4
