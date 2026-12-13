module

public import FivePointEnergy.PaperV4.PackedPolynomial
public import FivePointEnergy.PaperV4.B43Signs
import Mathlib.Algebra.BigOperators.Fin

@[expose] public section
noncomputable section

namespace FivePointEnergy.PaperV4

open scoped BigOperators

/-- Polynomial represented by a finite table of four-variable integer coefficients. -/
def b43TablePolynomial (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℤ) :
    MvPolynomial (Fin 4) ℤ :=
  ∑ i ∈ terms, MvPolynomial.monomial (Finsupp.equivFunOnFinite.symm i) (coeff i)

/-- The original cleared integer numerator in the four affine variables. -/
def b43OriginalPolynomial : MvPolynomial (Fin 4) ℤ :=
  b43IntegerNumerator (MvPolynomial.X 0) (MvPolynomial.X 1)
    (MvPolynomial.X 2) (MvPolynomial.X 3)

private theorem map_b43IntegerNumerator {R S : Type*} [CommRing R] [CommRing S]
    (f : R →+* S) (a b c d : R) :
    f (b43IntegerNumerator a b c d) = b43IntegerNumerator (f a) (f b) (f c) (f d) := by
  simp only [b43IntegerNumerator, b43IntegerFactors, map_add, map_sub, map_mul, map_neg,
    map_pow, map_ofNat]

/-- The packed value of the original polynomial is calculated directly from its
three factors at the four fixed powers of the packing base. -/
theorem b43_original_packed_eval (base : ℤ) :
    (packPolynomial b43PackingWeight b43OriginalPolynomial).eval base =
      b43IntegerNumerator (base^23125) (base^625) (base^25) base := by
  let f := (Polynomial.evalRingHom base).comp (packPolynomial b43PackingWeight)
  change f b43OriginalPolynomial = _
  rw [b43OriginalPolynomial, map_b43IntegerNumerator]
  have hX (i : Fin 4) : f (MvPolynomial.X i) = base ^ b43PackingWeight i := by
    simp [f, packPolynomial]
  simp only [hX]
  norm_num [b43PackingWeight]

/-- The exact table equality follows from one packed equality of integers,
the degree bounds, and a bound on the absolute residual coefficients. -/
theorem b43_table_eq_of_packed (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℤ)
    (base : ℤ) (hb : base ≠ 0)
    (hdegree : (↑(b43OriginalPolynomial - 65536*b43TablePolynomial terms coeff).support :
        Set (Fin 4 →₀ ℕ)) ⊆
      {e | e 0 < 37 ∧ e 1 < 37 ∧ e 2 < 25 ∧ e 3 < 25})
    (hsmall : ∀ n, ((packPolynomial b43PackingWeight
      (b43OriginalPolynomial - 65536*b43TablePolynomial terms coeff)).coeff n).natAbs < base.natAbs)
    (hpacked : (packPolynomial b43PackingWeight b43OriginalPolynomial).eval base =
      65536 * (packPolynomial b43PackingWeight (b43TablePolynomial terms coeff)).eval base) :
    b43OriginalPolynomial = 65536*b43TablePolynomial terms coeff := by
  apply sub_eq_zero.mp
  refine mvPolynomial_eq_zero_of_packed_eval_eq_zero _ b43PackingWeight base hb
    (b43_packExponent_injOn.mono hdegree) hsmall ?_
  rw [map_sub, map_mul, Polynomial.eval_sub, Polynomial.eval_mul, map_ofNat, Polynomial.eval_ofNat,
    hpacked, sub_self]

private def evalB43 (a b c d : ℝ) : MvPolynomial (Fin 4) ℤ →+* ℝ :=
  MvPolynomial.eval₂Hom (Int.castRingHom ℝ) ![a,b,c,d]

/-- Transport equality of the exact integer polynomials to the numerator of
Lemma 6.12. The division by 65536 is the primitive-content normalization. -/
theorem b43_coefficient_identity_of_table_eq (a b c d : ℝ)
    (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℤ)
    (ht : b43OriginalPolynomial = 65536*b43TablePolynomial terms coeff) :
    B43NumeratorNormalization * B4Numerator 6 false a b c d =
      ∑ i ∈ terms, (coeff i : ℝ) * monomial4 a b c d i := by
  have hl : evalB43 a b c d b43OriginalPolynomial = b43IntegerNumerator a b c d := by
    rw [b43OriginalPolynomial, map_b43IntegerNumerator]
    simp [evalB43]
  have hr : evalB43 a b c d (b43TablePolynomial terms coeff) =
      ∑ i ∈ terms, (coeff i : ℝ) * monomial4 a b c d i := by
    rw [b43TablePolynomial, map_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [evalB43, MvPolynomial.eval₂Hom_monomial, Int.coe_castRingHom]
    rw [Finsupp.prod_fintype _ _ (by simp)]
    simp [Fin.prod_univ_four, monomial4, mul_assoc]
  have hh := congrArg (evalB43 a b c d) ht
  rw [map_mul, map_ofNat, hl, hr] at hh
  rw [b43_factored_normalization, hh]
  ring

/-- Lemma 6.12 assembled from a checked packed table and its rounded signs. -/
theorem B43_from_packed_table (a b c d : ℝ)
    (ha : a ∈ Set.Icc (0:ℝ) 1) (hb : b ∈ Set.Icc (0:ℝ) 1)
    (hc : c ∈ Set.Icc (0:ℝ) 1) (hd : d ∈ Set.Icc (0:ℝ) 1)
    (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℤ)
    (hidentity : b43OriginalPolynomial = 65536*b43TablePolynomial terms coeff)
    (hdegree : ∀ i ∈ terms, ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1 → 2 ≤ i 2 + i 3)
    (hcount : (terms.filter (fun i => ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1)).card = 37760)
    (hsign : 0 ≤
      (∑ i ∈ terms, (if ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1 then (0:ℝ)
        else (⌊B43RoundingScale * (coeff i : ℝ)⌋ : ℝ)) * monomial4 a b c d i) -
        37760 * (c^2+d^2+c*d)) :
    0 ≤ B4Numerator 6 false a b c d :=
  B43_from_exact_table a b c d ha hb hc hd terms coeff
    (b43_coefficient_identity_of_table_eq a b c d terms coeff hidentity) hdegree hcount hsign

end FivePointEnergy.PaperV4
