module

public import FivePointEnergy.PaperV4.WeakPositiveDominance
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring

@[expose] public section

namespace FivePointEnergy.PaperV4

open Set
open scoped BigOperators

/-- A sparse coefficient contribution. A pair adds the mass at the lower
exponent and subtracts it at the larger exponent. -/
inductive PrefixContribution (n m : ℕ)
  | single (mass : ℕ) (exponent : Fin n → Fin (m+1))
  | pair (mass : ℕ) (lower upper : Fin n → Fin (m+1))

def PrefixContribution.ordered {n m : ℕ} : PrefixContribution n m → Bool
  | .single _ _ => true
  | .pair _ lower upper => decide (∀ i, lower i ≤ upper i)

def PrefixContribution.terms {n m : ℕ} (row : PrefixContribution n m) :
    List ((Fin n → Fin (m+1)) × ℤ) :=
  match row with
  | .single mass exponent => [(exponent, (mass : ℤ))]
  | .pair mass lower upper => [(lower, (mass : ℤ)), (upper, -(mass : ℤ))]

private theorem sparsePrefix_append {n m : ℕ}
    (u v : List ((Fin n → Fin (m+1)) × ℤ)) (cut : Fin n → Fin (m+1)) :
    sparsePrefix (m := fun _ => m) (u ++ v) cut = sparsePrefix u cut + sparsePrefix v cut := by
  induction u with
  | nil => simp [sparsePrefix]
  | cons row rows ih =>
    rcases row with ⟨e, c⟩
    simp only [List.cons_append, sparsePrefix, ih, add_assoc]

/-- Every rectangular prefix has nonnegative mass if the order check
passes. In a separately verified pair, each prefix containing the negative
entry also contains its positive entry. -/
theorem paired_prefix_nonneg {n m : ℕ} (rows : List (PrefixContribution n m))
    (h : rows.all PrefixContribution.ordered = true) (cut : Fin n → Fin (m+1)) :
    0 ≤ sparsePrefix (m := fun _ => m) (rows.flatMap PrefixContribution.terms) cut := by
  induction rows with
  | nil => exact le_rfl
  | cons row rows ih =>
    simp only [List.flatMap_cons, sparsePrefix_append]
    apply add_nonneg
    · have hord := List.all_eq_true.mp h row (by simp)
      cases row with
      | single mass e =>
        simp only [PrefixContribution.terms, sparsePrefix, add_zero]
        split
        · exact Int.natCast_nonneg _
        · exact le_rfl
      | pair mass lo hi =>
        have hord : ∀ j, lo j ≤ hi j := of_decide_eq_true hord
        by_cases hh : ∀ j, hi j ≤ cut j
        · have hl (j : Fin n) : lo j ≤ cut j := (hord j).trans (hh j)
          simp [PrefixContribution.terms, sparsePrefix, hh, hl]
        · simp only [PrefixContribution.terms, sparsePrefix, hh, ite_false, add_zero]
          split
          · exact Int.natCast_nonneg _
          · exact le_rfl
    · exact ih (List.all_eq_true.mpr (fun row hr => List.all_eq_true.mp h row (by simp [hr])))

noncomputable def PrefixContribution.evaluate {n m : ℕ}
    (x : Fin n → ℝ) (row : PrefixContribution n m) : ℝ :=
  match row with
  | .single mass e => (mass : ℝ) * ∏ k, x k ^ (e k).val
  | .pair mass lo hi =>
    (mass : ℝ) * (∏ k, x k ^ (lo k).val) - (mass : ℝ) * ∏ k, x k ^ (hi k).val

private theorem sparse_eval_eq {n m : ℕ}
    (rows : List ((Fin n → Fin (m+1)) × ℤ)) (x : Fin n → ℝ) :
    (∑ i, (sparseCoefficients (m := fun _ => m) rows i : ℝ) * ∏ k, x k ^ (i k).val) =
      (rows.map (fun r => (r.2 : ℝ) * ∏ k, x k ^ (r.1 k).val)).sum := by
  induction rows with
  | nil => simp [sparseCoefficients]
  | cons row rest ih =>
    rcases row with ⟨e, c⟩
    simp only [sparseCoefficients, Int.cast_add, add_mul, Finset.sum_add_distrib,
      List.map_cons, List.sum_cons, ih]
    have h (i : Fin n → Fin (m+1)) :
        (((if e = i then c else 0 : ℤ) : ℝ) * ∏ k, x k ^ (i k).val) =
          if i = e then (c : ℝ) * ∏ k, x k ^ (e k).val else 0 := by
      rcases eq_or_ne i e with rfl | he
      · simp
      · simp [he, he.symm]
    simp_rw [h]
    simp

private theorem evaluate_contributions {n m : ℕ} (rows : List (PrefixContribution n m))
    (x : Fin n → ℝ) :
    ((rows.flatMap PrefixContribution.terms).map
      (fun r => (r.2 : ℝ) * ∏ k, x k ^ (r.1 k).val)).sum =
        (rows.map (PrefixContribution.evaluate x)).sum := by
  induction rows with
  | nil => rfl
  | cons row rows ih =>
    simp only [List.flatMap_cons, List.map_append, List.sum_append, List.map_cons, List.sum_cons, ih]
    cases row <;> simp [PrefixContribution.terms, PrefixContribution.evaluate, sub_eq_add_neg]

/-- Apply the coefficient form of weak positive dominance to a sparse list
of certified positive contributions and ordered monomial pairs. -/
theorem nonneg_of_paired_prefixes {n m : ℕ} (rows : List (PrefixContribution n m))
    (h : rows.all PrefixContribution.ordered = true) (x : Fin n → ℝ)
    (hx : ∀ k, x k ∈ Icc 0 1) :
    0 ≤ (rows.map (PrefixContribution.evaluate x)).sum := by
  rw [← evaluate_contributions, ← sparse_eval_eq]
  exact nonneg_of_sparse_prefix _ _ (fun k => (hx k).1) (fun k => (hx k).2)
    (paired_prefix_nonneg rows h)

end FivePointEnergy.PaperV4
