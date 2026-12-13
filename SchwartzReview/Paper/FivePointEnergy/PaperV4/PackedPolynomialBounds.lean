module

public import Mathlib.Algebra.Polynomial.Eval.Defs
import Mathlib.Algebra.Polynomial.Coeff
import Mathlib.Data.Int.Basic

@[expose] public section

namespace FivePointEnergy.PaperV4

open Polynomial
open scoped BigOperators

/-- A polynomial over the naturals whose coefficients bound the absolute values of the signed integer coefficients. -/
def Majorized (p : Polynomial ℤ) (q : Polynomial ℕ) : Prop :=
  ∀ n, (p.coeff n).natAbs ≤ q.coeff n

theorem majorized_int (k : ℤ) : Majorized (C k) (C k.natAbs) := by
  intro i
  rw [coeff_C, coeff_C]
  split <;> simp

theorem majorized_nat (k : ℕ) : Majorized (k : Polynomial ℤ) (k : Polynomial ℕ) := by
  intro i
  rcases i with _ | i <;> simp

theorem majorized_X : Majorized (X : Polynomial ℤ) (X : Polynomial ℕ) := by
  intro i
  by_cases hi : 1 = i <;> simp [coeff_X, hi]

theorem Majorized.add {p r : Polynomial ℤ} {q s : Polynomial ℕ}
    (hp : Majorized p q) (hr : Majorized r s) : Majorized (p+r) (q+s) := by
  intro i
  rw [coeff_add, coeff_add]
  exact (Int.natAbs_add_le _ _).trans (Nat.add_le_add (hp i) (hr i))

theorem Majorized.sub {p r : Polynomial ℤ} {q s : Polynomial ℕ}
    (hp : Majorized p q) (hr : Majorized r s) : Majorized (p-r) (q+s) := by
  intro i
  rw [coeff_sub, coeff_add]
  exact (Int.natAbs_sub_le _ _).trans (Nat.add_le_add (hp i) (hr i))

theorem Majorized.neg {p : Polynomial ℤ} {q : Polynomial ℕ} (hp : Majorized p q) :
    Majorized (-p) q := by
  intro i
  simpa only [coeff_neg, Int.natAbs_neg] using hp i

theorem Majorized.mul {p r : Polynomial ℤ} {q s : Polynomial ℕ}
    (hp : Majorized p q) (hr : Majorized r s) : Majorized (p*r) (q*s) := by
  intro i
  rw [coeff_mul, coeff_mul]
  refine (Int.natAbs_sum_le _ _).trans (Finset.sum_le_sum fun pair _ => ?_)
  rw [Int.natAbs_mul]
  exact Nat.mul_le_mul (hp pair.1) (hr pair.2)

theorem Majorized.pow {p : Polynomial ℤ} {q : Polynomial ℕ}
    (hp : Majorized p q) (k : ℕ) : Majorized (p^k) (q^k) := by
  induction k with
  | zero => simpa using majorized_nat 1
  | succ k ih => simpa only [pow_succ] using ih.mul hp

theorem Majorized.le_eval_one {p : Polynomial ℤ} {q : Polynomial ℕ}
    (hp : Majorized p q) (i : ℕ) : (p.coeff i).natAbs ≤ q.eval 1 := by
  apply (hp i).trans
  by_cases hi : i ∈ q.support
  · rw [eval_eq_sum, Polynomial.sum]
    simp only [one_pow, mul_one]
    exact Finset.single_le_sum (f := q.coeff) (fun _ _ => Nat.zero_le _) hi
  · rw [notMem_support_iff.mp hi]
    exact Nat.zero_le _

end FivePointEnergy.PaperV4
