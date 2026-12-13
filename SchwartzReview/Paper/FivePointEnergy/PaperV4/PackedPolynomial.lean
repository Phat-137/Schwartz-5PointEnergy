module

public import Mathlib.Algebra.Polynomial.Inductions
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Algebra.MvPolynomial.Eval
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Int.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section

namespace FivePointEnergy.PaperV4

/-- Packed evaluation at an integer base detects the zero polynomial when
every signed coefficient is smaller in magnitude than the base. -/
theorem intPolynomial_eq_zero_of_eval_eq_zero (p : Polynomial ℤ) (base : ℤ)
    (hb : base ≠ 0) (hsmall : ∀ i, (p.coeff i).natAbs < base.natAbs)
    (heval : p.eval base = 0) : p = 0 := by
  suffices h : ∀ i, p.coeff i = 0 by
    ext i
    simpa using h i
  intro i
  induction i generalizing p with
  | zero =>
      have h := congrArg (Polynomial.eval base) (Polynomial.divX_mul_X_add p)
      simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_X, Polynomial.eval_C,
        heval] at h
      have hdvd : base ∣ p.coeff 0 := ⟨-p.divX.eval base, by linarith⟩
      exact Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hdvd (hsmall 0)
  | succ i ih =>
      have h := congrArg (Polynomial.eval base) (Polynomial.divX_mul_X_add p)
      simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_X, Polynomial.eval_C,
        heval] at h
      have hdvd : base ∣ p.coeff 0 := ⟨-p.divX.eval base, by linarith⟩
      rw [Int.eq_zero_of_dvd_of_natAbs_lt_natAbs hdvd (hsmall 0), add_zero] at h
      have htail := (mul_eq_zero.mp h).resolve_right hb
      have hi := ih p.divX (fun j => by simpa only [Polynomial.coeff_divX] using hsmall (j+1)) htail
      simpa only [Polynomial.coeff_divX] using hi

/-- Exact packed certificate for a polynomial product. The coefficient
bound concerns the residual, and includes indices missing from the table. -/
theorem intPolynomial_mul_eq_of_packed_eval (p q table : Polynomial ℤ) (base : ℤ)
    (hb : base ≠ 0)
    (hsmall : ∀ i, ((p*q-table).coeff i).natAbs < base.natAbs)
    (hpacked : p.eval base * q.eval base = table.eval base) :
    p * q = table := by
  apply sub_eq_zero.mp
  apply intPolynomial_eq_zero_of_eval_eq_zero _ base hb hsmall
  simp only [Polynomial.eval_sub, Polynomial.eval_mul, hpacked, sub_self]

/-- The exponent of the univariate image of a monomial under packing. -/
def packedExponent {σ : Type*} (weight : σ → ℕ) (exponents : σ →₀ ℕ) : ℕ :=
  exponents.sum fun i n => weight i * n

/-- Substitute a power of one indeterminate for each variable. -/
noncomputable def packPolynomial {σ : Type*} (weight : σ → ℕ) :
    MvPolynomial σ ℤ →+* Polynomial ℤ :=
  MvPolynomial.eval₂Hom Polynomial.C fun i => Polynomial.X ^ weight i

theorem packPolynomial_monomial {σ : Type*} (weight : σ → ℕ) (exponents : σ →₀ ℕ) (c : ℤ) :
    packPolynomial weight (MvPolynomial.monomial exponents c) =
      Polynomial.monomial (packedExponent weight exponents) c := by
  rw [packPolynomial, MvPolynomial.eval₂Hom_monomial]
  simp only [Finsupp.prod, Finsupp.sum, ← pow_mul, Finset.prod_pow_eq_pow_sum,
    packedExponent, Polynomial.C_mul_X_pow_eq_monomial]

/-- If exponent packing is injective on the support, a zero packed integer
proves the original multivariate identity under the stated coefficient bound. -/
theorem mvPolynomial_eq_zero_of_packed_eval_eq_zero {σ : Type*} (p : MvPolynomial σ ℤ)
    (weight : σ → ℕ) (base : ℤ) (hb : base ≠ 0)
    (hindex : Set.InjOn (packedExponent weight) (↑p.support : Set (σ →₀ ℕ)))
    (hsmall : ∀ i, ((packPolynomial weight p).coeff i).natAbs < base.natAbs)
    (heval : (packPolynomial weight p).eval base = 0) : p = 0 := by
  classical
  have hz := intPolynomial_eq_zero_of_eval_eq_zero _ base hb hsmall heval
  ext i
  by_cases hi : i ∈ p.support
  · have hc := congrArg (fun q : Polynomial ℤ => q.coeff (packedExponent weight i)) hz
    have hp : packPolynomial weight p =
        ∑ j ∈ p.support, Polynomial.monomial (packedExponent weight j) (p.coeff j) := by
      conv_lhs => rw [p.as_sum]
      simp only [map_sum, packPolynomial_monomial]
    rw [hp, Polynomial.finsetSum_coeff] at hc
    simp only [Polynomial.coeff_monomial, Finsupp.single_apply,
      AddMonoidAlgebra.coeff_zero, Finsupp.zero_apply] at hc ⊢
    have he : (∑ j ∈ p.support, if packedExponent weight j = packedExponent weight i
        then p.coeff j else 0) = p.coeff i := by
      rw [Finset.sum_eq_single i]
      · simp
      · intro j hj hji
        have hne : packedExponent weight j ≠ packedExponent weight i :=
          fun h => hji (hindex hj hi h)
        simp [hne]
      · simp [hi]
    exact he.symm.trans hc
  · simpa [MvPolynomial.mem_support_iff] using hi

/-- The row-major exponent strides for the B43 degree bounds. -/
def b43PackingWeight (i : Fin 4) : ℕ :=
  if i = 0 then 37*25*25 else if i = 1 then 25*25 else if i = 2 then 25 else 1

theorem b43_packExponent_injOn :
    Set.InjOn (packedExponent b43PackingWeight)
      {e : Fin 4 →₀ ℕ | e 0 < 37 ∧ e 1 < 37 ∧ e 2 < 25 ∧ e 3 < 25} := by
  intro e he f hf eq
  change e 0 < 37 ∧ e 1 < 37 ∧ e 2 < 25 ∧ e 3 < 25 at he
  change f 0 < 37 ∧ f 1 < 37 ∧ f 2 < 25 ∧ f 3 < 25 at hf
  have hex (g : Fin 4 →₀ ℕ) : packedExponent b43PackingWeight g =
      23125*(g 0) + 625*(g 1) + 25*(g 2) + g 3 := by
    unfold packedExponent
    rw [Finsupp.sum_fintype _ _ (by simp)]
    norm_num [Fin.sum_univ_four, b43PackingWeight]
  rw [hex, hex] at eq
  obtain ⟨_,he₁,he₂,he₃⟩ := he
  obtain ⟨_,hf₁,hf₂,hf₃⟩ := hf
  have h₀ : e 0 = f 0 := by omega
  have h₁ : e 1 = f 1 := by omega
  have h₂ : e 2 = f 2 := by omega
  have h₃ : e 3 = f 3 := by omega
  ext i
  fin_cases i <;> assumption

end FivePointEnergy.PaperV4
