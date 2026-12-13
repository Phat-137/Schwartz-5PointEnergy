module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
import Mathlib.Tactic

@[expose] public section

namespace FivePointEnergy.PaperV4

open scoped BigOperators

private noncomputable def tailWeight (x : ℝ) {m : ℕ} (j : Fin (m+1)) : ℝ :=
  if j.val = m then x^m else x^j.val * (1-x)

private theorem tailWeight_nonneg {x : ℝ} (hx : 0 ≤ x) (hx' : x ≤ 1)
    {m : ℕ} (j : Fin (m+1)) : 0 ≤ tailWeight x j := by
  unfold tailWeight
  split
  · exact pow_nonneg hx _
  · exact mul_nonneg (pow_nonneg hx _) (sub_nonneg.mpr hx')

private theorem tailWeight_succ (x : ℝ) {m : ℕ} (j : Fin (m+1)) :
    tailWeight x j.succ = x * tailWeight x j := by
  by_cases h : j.val = m
  · simp [tailWeight,h,pow_succ,mul_comm]
  · simp [tailWeight,h,pow_succ]
    ring

private theorem sum_tailWeight (x : ℝ) {m : ℕ} (i : Fin (m+1)) :
    (∑ j : Fin (m+1), if i ≤ j then tailWeight x j else 0) = x^i.val := by
  classical
  induction m with
  | zero =>
    have hi : i = 0 := by apply Fin.ext; omega
    subst i
    simp [tailWeight]
  | succ m ih =>
    cases i using Fin.cases with
    | zero =>
      rw [Fin.sum_univ_succ]
      simp only [Fin.zero_le, ite_true, Fin.val_zero, pow_zero]
      have h0 : tailWeight x (0 : Fin (m+2)) = 1-x := by simp [tailWeight]
      rw [h0]
      simp_rw [tailWeight_succ, ← Finset.mul_sum]
      have hall := ih (0 : Fin (m+1))
      simp only [Fin.zero_le, ite_true, Fin.val_zero, pow_zero] at hall
      rw [hall]
      ring
    | succ i =>
      rw [Fin.sum_univ_succ]
      have hfalse : ¬ i.succ ≤ (0 : Fin (m+2)) := by
        change ¬ (i.val+1) ≤ 0
        omega
      simp only [hfalse, ite_false, zero_add, Fin.succ_le_succ_iff, Fin.val_succ, tailWeight_succ]
      have he : (∑ j : Fin (m+1), if i ≤ j then x * tailWeight x j else 0) =
          x * (∑ j : Fin (m+1), if i ≤ j then tailWeight x j else 0) := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun j _ => by split <;> simp_all
      rw [he, ih, pow_succ]
      ring

/-- The closed-cube form of Lemma 2.3. Componentwise prefix sums of the
coefficient array multiply nonnegative product weights. -/
theorem nonneg_of_coefficient_prefix {ι : Type*} [Fintype ι] [DecidableEq ι]
    (m : ι → ℕ) (c : (∀ i, Fin (m i + 1)) → ℝ) (x : ι → ℝ)
    (hx : ∀ i, 0 ≤ x i) (hx' : ∀ i, x i ≤ 1)
    (hp : ∀ j : (∀ k, Fin (m k + 1)), 0 ≤ ∑ i, if ∀ k, i k ≤ j k then c i else 0) :
    0 ≤ ∑ i, c i * ∏ k, x k ^ (i k).val := by
  classical
  let w (j : ∀ k, Fin (m k+1)) := ∏ k, tailWeight (x k) (j k)
  have hw (j) : 0 ≤ w j := Finset.prod_nonneg fun k _ => tailWeight_nonneg (hx k) (hx' k) _
  have hsum (i : ∀ k, Fin (m k+1)) :
      ∏ k, x k ^ (i k).val = ∑ j, if ∀ k, i k ≤ j k then w j else 0 := by
    simp_rw [← sum_tailWeight]
    rw [Fintype.prod_sum]
    apply Finset.sum_congr rfl
    intro j _
    simp only [Finset.prod_ite_zero,Finset.mem_univ,true_implies,w]
  simp_rw [hsum, Finset.mul_sum, mul_ite, mul_zero]
  rw [Finset.sum_comm]
  refine Finset.sum_nonneg fun j _ => ?_
  have he : (∑ i, if ∀ k, i k ≤ j k then c i * w j else 0) =
      (∑ i, if ∀ k, i k ≤ j k then c i else 0) * w j := by
    rw [Finset.sum_mul]
    exact Finset.sum_congr rfl fun i _ => by split <;> simp_all
  rw [he]
  exact mul_nonneg (hp j) (hw j)

/-- Integer coefficients of a sparse list, with repeated exponents added. -/
def sparseCoefficients {ι : Type*} [Fintype ι] [DecidableEq ι] {m : ι → ℕ} :
    List ((∀ i, Fin (m i+1)) × ℤ) → (∀ i, Fin (m i+1)) → ℤ
  | [], _ => 0
  | (e,c) :: ts, i => (if e = i then c else 0) + sparseCoefficients ts i

/-- The integer prefix sum calculated directly from a sparse list. -/
def sparsePrefix {ι : Type*} [Fintype ι] [DecidableEq ι] {m : ι → ℕ} :
    List ((∀ i, Fin (m i+1)) × ℤ) → (∀ i, Fin (m i+1)) → ℤ
  | [], _ => 0
  | (e,c) :: ts, j => (if ∀ k, e k ≤ j k then c else 0) + sparsePrefix ts j

theorem sparsePrefix_eq {ι : Type*} [Fintype ι] [DecidableEq ι] {m : ι → ℕ}
    (ts : List ((∀ i, Fin (m i+1)) × ℤ)) (j : ∀ i, Fin (m i+1)) :
    sparsePrefix ts j = ∑ i, if ∀ k, i k ≤ j k then sparseCoefficients ts i else 0 := by
  induction ts with
  | nil => simp [sparsePrefix, sparseCoefficients]
  | cons term ts ih =>
    obtain ⟨e,c⟩ := term
    rw [sparsePrefix, ih]
    have splitSum :
        (∑ i, if ∀ k, i k ≤ j k then sparseCoefficients ((e,c) :: ts) i else 0) =
        (∑ i, if i = e then (if ∀ k, e k ≤ j k then c else 0) else 0) +
        (∑ i, if ∀ k, i k ≤ j k then sparseCoefficients ts i else 0) := by
      rw [← Finset.sum_add_distrib]
      apply Finset.sum_congr rfl
      intro i _
      by_cases h : i = e
      · subst i
        by_cases h' : ∀ k, e k ≤ j k <;> simp [sparseCoefficients, h']
      · have hne : e ≠ i := Ne.symm h
        by_cases h' : ∀ k, i k ≤ j k <;> simp [sparseCoefficients, h, hne, h']
    rw [splitSum]
    simp


/-- The sparse integer interface to the coefficient form of Lemma 2.3. -/
theorem nonneg_of_sparse_prefix {ι : Type*} [Fintype ι] [DecidableEq ι] {m : ι → ℕ}
    (ts : List ((∀ i, Fin (m i+1)) × ℤ)) (x : ι → ℝ)
    (hx : ∀ i, 0 ≤ x i) (hx' : ∀ i, x i ≤ 1)
    (hp : ∀ j, 0 ≤ sparsePrefix ts j) :
    0 ≤ ∑ i, (sparseCoefficients ts i : ℝ) * ∏ k, x k ^ (i k).val := by
  apply nonneg_of_coefficient_prefix m _ x hx hx'
  intro j
  have h : (0 : ℝ) ≤ (sparsePrefix ts j : ℝ) := by exact_mod_cast hp j
  rw [sparsePrefix_eq] at h
  simpa only [Int.cast_sum, apply_ite Int.cast, Int.cast_zero] using h

end FivePointEnergy.PaperV4
