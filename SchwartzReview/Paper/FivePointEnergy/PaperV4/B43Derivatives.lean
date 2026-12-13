module

public import FivePointEnergy.PaperV4.B43Calculus
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Data.Nat.Factorial.Basic
import Mathlib.Tactic.Ring

@[expose] public section
noncomputable section

namespace FivePointEnergy.PaperV4

open Set
open scoped BigOperators
open Tasks.G3.PaperCube (UnitInterval)

/-- The k-th derivative of a monomial with unit coefficient. -/
def monomialDerivative (n k : ℕ) (x : ℝ) : ℝ :=
  (n.descFactorial k : ℝ) * x^(n-k)

private theorem monomialDerivative_affine (n k : ℕ) (x u t : ℝ) :
    HasDerivAt (fun t => monomialDerivative n k (x+u*t))
      (u*monomialDerivative n (k+1) (x+u*t)) t := by
  have h := (hasDerivAt_const t x).fun_add ((hasDerivAt_id t).const_mul u)
  simp only [id_eq, mul_one, zero_add] at h
  have hp := ((h.fun_pow (n-k)).const_mul (n.descFactorial k : ℝ))
  simp only [monomialDerivative, Nat.descFactorial_succ, Nat.cast_mul, ← Nat.sub_sub]
  convert hp using 1
  ring

/-- Evaluate a mixed partial derivative from the original coefficient table. -/
def b43Derivative (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℝ)
    (i j k : ℕ) (a b c d : ℝ) : ℝ :=
  ∑ e ∈ terms, coeff e * monomialDerivative (e 0) i a * b^(e 1) *
    monomialDerivative (e 2) j c * monomialDerivative (e 3) k d

private theorem b43Derivative_affine
    (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℝ)
    (i j k : ℕ) (a b c d u v w t : ℝ) :
    HasDerivAt (fun t => b43Derivative terms coeff i j k (a+u*t) b (c+v*t) (d+w*t))
      (u*b43Derivative terms coeff (i+1) j k (a+u*t) b (c+v*t) (d+w*t) +
       v*b43Derivative terms coeff i (j+1) k (a+u*t) b (c+v*t) (d+w*t) +
       w*b43Derivative terms coeff i j (k+1) (a+u*t) b (c+v*t) (d+w*t)) t := by
  unfold b43Derivative
  simp only [Finset.mul_sum, ← Finset.sum_add_distrib]
  apply HasDerivAt.fun_sum
  intro e _
  have ha := (monomialDerivative_affine (e 0) i a u t).const_mul (coeff e)
  have hb := ha.mul_const (b^(e 1))
  have hc := hb.fun_mul (monomialDerivative_affine (e 2) j c v t)
  have hd := hc.fun_mul (monomialDerivative_affine (e 3) k d w t)
  convert hd using 1
  ring

/-- The concrete polynomial derivatives used by the 12 sign tests in Lemma 6.12. -/
def b43FaceDirection (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℝ)
    (i : ℕ) (b c d : ℝ) : ℝ :=
  4*b43Derivative terms coeff i 1 0 0 b c d + b43Derivative terms coeff i 0 1 0 b c d

def b43FaceDirectionD (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℝ)
    (b c d : ℝ) : ℝ :=
  4*b43Derivative terms coeff 0 1 1 0 b c d + b43Derivative terms coeff 0 0 2 0 b c d

theorem b43Derivative_zero (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℝ)
    (a b c d : ℝ) :
    b43Derivative terms coeff 0 0 0 a b c d =
      ∑ e ∈ terms, coeff e * monomial4 a b c d e := by
  simp only [b43Derivative, monomialDerivative, Nat.descFactorial_zero, Nat.cast_one, one_mul,
    Nat.sub_zero, monomial4, mul_assoc]

/-- Give the twelve signs of the formal coefficient derivatives to obtain
the compensated polynomial's sign. The derivative identities follow from
the monomial formula. -/
theorem b43_nonneg_of_coefficient_derivative_signs
    (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℝ)
    (faceC : ∀ i : Fin 3, ∀ {b d : ℝ},
      b ∈ UnitInterval → d ∈ UnitInterval → 0 ≤ b43Derivative terms coeff i.val 0 0 0 b 0 d)
    (faceD : ∀ i : Fin 3, ∀ {b c : ℝ},
      b ∈ UnitInterval → c ∈ UnitInterval → 0 ≤ b43Derivative terms coeff i.val 0 0 0 b c 0)
    (firstDirection : ∀ {b c d : ℝ}, b ∈ UnitInterval → c ∈ UnitInterval → d ∈ UnitInterval →
      0 ≤ b43FaceDirection terms coeff 1 b c d)
    (secondDirection : ∀ {b c d : ℝ}, b ∈ UnitInterval → c ∈ UnitInterval → d ∈ UnitInterval →
      0 ≤ b43FaceDirection terms coeff 2 b c d)
    (thirdA : ∀ {a b c d : ℝ}, a ∈ UnitInterval → b ∈ UnitInterval → c ∈ UnitInterval →
      d ∈ UnitInterval → 0 ≤ b43Derivative terms coeff 3 0 0 a b c d)
    (directionD : ∀ {b c d : ℝ}, b ∈ UnitInterval → c ∈ UnitInterval → d ∈ UnitInterval →
      0 ≤ b43FaceDirectionD terms coeff b c d)
    (halfLow : ∀ {b c : ℝ}, b ∈ Icc 0 (1/2) → c ∈ UnitInterval →
      0 ≤ b43FaceDirection terms coeff 0 b c 0)
    (halfHigh : ∀ {b c : ℝ}, b ∈ Icc (1/2) 1 → c ∈ UnitInterval →
      0 ≤ b43FaceDirection terms coeff 0 b c 0)
    {a b c d : ℝ} (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval)
    (hc : c ∈ UnitInterval) (hd : d ∈ UnitInterval) :
    0 ≤ ∑ e ∈ terms, coeff e * monomial4 a b c d e := by
  rw [← b43Derivative_zero]
  let f (i : Fin 4) := b43Derivative terms coeff i.val 0 0
  let g (i : Fin 3) := b43FaceDirection terms coeff i.val
  have h : B43DerivativeSigns f g (b43FaceDirectionD terms coeff) := {
    stepA := by
      intro i a b c d
      simpa [f] using b43Derivative_affine terms coeff i.val 0 0 0 b c d 1 0 0 a
    direction := by
      intro i b c d t
      have hp := b43Derivative_affine terms coeff i.val 0 0 0 b c d 0 1 (1/4) t
      simp only [zero_mul, zero_add, one_mul] at hp
      convert hp using 1
      · simp [f, div_eq_mul_inv, mul_comm]
      · simp only [g, b43FaceDirection]
        ring_nf
    stepD := by
      intro b c d
      have h1 := b43Derivative_affine terms coeff 0 1 0 0 b c 0 0 0 1 d
      have h2 := b43Derivative_affine terms coeff 0 0 1 0 b c 0 0 0 1 d
      change HasDerivAt (fun d => 4*b43Derivative terms coeff 0 1 0 0 b c d +
        b43Derivative terms coeff 0 0 1 0 b c d) (b43FaceDirectionD terms coeff b c d) d
      simpa [b43FaceDirectionD] using (h1.const_mul 4).fun_add h2
    faceC := faceC
    faceD := faceD
    firstDirection := firstDirection
    secondDirection := secondDirection
    thirdA := thirdA
    directionD := directionD
    halfLow := halfLow
    halfHigh := halfHigh }
  exact b43_compensated_nonneg_of_derivative_signs h ha hb hc hd

/-- The three indices of the quadratic correction in Lemma 6.12. -/
def b43CompensationTerms : Finset (Fin 4 → ℕ) :=
  {![0,0,2,0], ![0,0,0,2], ![0,0,1,1]}

/-- Coefficients after rounding, dropping -1, and subtracting the quadratic correction. -/
def b43CompensatedCoeff (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℤ)
    (i : Fin 4 → ℕ) : ℝ :=
  (if i ∈ terms then
    if ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1 then 0
    else (⌊B43RoundingScale * (coeff i : ℝ)⌋ : ℝ)
  else 0) - if i ∈ b43CompensationTerms then 37760 else 0

theorem b43_compensated_coeff_eq (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℤ)
    (a b c d : ℝ) :
    (∑ i ∈ terms ∪ b43CompensationTerms, b43CompensatedCoeff terms coeff i * monomial4 a b c d i) =
      (∑ i ∈ terms, (if ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1 then (0:ℝ)
        else (⌊B43RoundingScale * (coeff i : ℝ)⌋ : ℝ)) * monomial4 a b c d i) -
        37760 * (c^2+d^2+c*d) := by
  classical
  unfold b43CompensatedCoeff
  simp only [sub_mul, Finset.sum_sub_distrib]
  have hraw :
      (∑ i ∈ terms ∪ b43CompensationTerms,
        (if i ∈ terms then
          if ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1 then (0:ℝ)
          else (⌊B43RoundingScale * (coeff i : ℝ)⌋ : ℝ)
        else 0) * monomial4 a b c d i) =
      ∑ i ∈ terms, (if ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1 then (0:ℝ)
        else (⌊B43RoundingScale * (coeff i : ℝ)⌋ : ℝ)) * monomial4 a b c d i := by
    rw [← Finset.sum_subset Finset.subset_union_left (fun i _ hi => by simp only [ite_eq_right hi, zero_mul])]
    exact Finset.sum_congr rfl (fun i hi => by simp only [ite_eq_left hi])
  have hcorrection :
      (∑ i ∈ terms ∪ b43CompensationTerms, (if i ∈ b43CompensationTerms then (37760:ℝ)
        else 0) * monomial4 a b c d i) = 37760*(c^2+d^2+c*d) := by
    rw [← Finset.sum_subset Finset.subset_union_right (fun i _ hi => by simp only [ite_eq_right hi, zero_mul])]
    calc
      _ = ∑ i ∈ b43CompensationTerms, 37760 * monomial4 a b c d i :=
        Finset.sum_congr rfl (fun i hi => by simp only [ite_eq_left hi])
      _ = _ := by
        rw [← Finset.mul_sum]
        congr 1
        unfold b43CompensationTerms
        have h1 : (![0,0,2,0] : Fin 4 → ℕ) ∉
            ({![0,0,0,2], ![0,0,1,1]} : Finset (Fin 4 → ℕ)) := by decide
        have h2 : (![0,0,0,2] : Fin 4 → ℕ) ≠ ![0,0,1,1] := by decide
        simp [Finset.sum_insert h1, Finset.sum_insert (Finset.notMem_singleton.mpr h2), monomial4, add_assoc]
  rw [hraw, hcorrection]

/-- Recover the original B43 conclusion from the packed numerator and the
sign of the polynomial with the coefficients produced by the paper's rounding. -/
theorem B43_from_compensated_coefficients
    (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℤ)
    (hrange : ∀ i ∈ terms, i 0 < 37 ∧ i 1 < 37 ∧ i 2 < 25 ∧ i 3 < 25)
    (htable : (∑ i ∈ terms, (coeff i).natAbs) < 2^494)
    (hencoded :
      let base := (2:ℤ)^512
      b43IntegerNumerator (base^23125) (base^625) (base^25) base =
        65536 * (packPolynomial b43PackingWeight (b43TablePolynomial terms coeff)).eval base)
    (hdegree : ∀ i ∈ terms, ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1 → 2 ≤ i 2 + i 3)
    (hcount : (terms.filter (fun i => ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1)).card = 37760)
    {a b c d : ℝ} (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval)
    (hc : c ∈ UnitInterval) (hd : d ∈ UnitInterval)
    (hsign : 0 ≤ ∑ i ∈ terms ∪ b43CompensationTerms,
      b43CompensatedCoeff terms coeff i * monomial4 a b c d i) :
    0 ≤ B4Numerator 6 false a b c d := by
  have heq := b43_table_of_certified_encoding terms coeff hrange htable hencoded
  rw [b43_compensated_coeff_eq] at hsign
  exact B43_from_packed_table a b c d ha hb hc hd terms coeff heq hdegree hcount hsign

end FivePointEnergy.PaperV4
