module

public import FivePointEnergy.PaperV4.B32SecondDerivatives
public import FivePointEnergy.PaperV4.PairedPrefixes
import Mathlib.Tactic.FinCases

@[expose] public section
noncomputable section

namespace FivePointEnergy.PaperV4

open scoped BigOperators

abbrev B32Exponent := Fin 5 → Fin 8
abbrev B32Term := B32Exponent × ℤ

def B32TableValue (rows : List B32Term) (x : Fin 5 → ℝ) : ℝ :=
  (rows.map (fun r => (r.2 : ℝ) * ∏ i, x i ^ (r.1 i).val)).sum

/-- A positively scaled exact coefficient table satisfying Lemma 2.3. -/
structure B32WeakPositiveDominance (f : (Fin 5 → ℝ) → ℝ) where
  scale : ℝ
  rows : List B32Term
  scale_pos : 0 < scale
  eval_eq : ∀ x, f x = scale * B32TableValue rows x
  prefix_nonneg : ∀ cut, 0 ≤ sparsePrefix rows cut
  total_pos : 0 < (rows.map Prod.snd).sum

theorem sparsePrefix_append_B32 (u v : List B32Term) (cut : B32Exponent) :
    sparsePrefix (u ++ v) cut = sparsePrefix u cut + sparsePrefix v cut := by
  induction u with
  | nil => simp [sparsePrefix]
  | cons row rows ih => obtain ⟨e, c⟩ := row; simp [sparsePrefix, ih, add_assoc]

theorem B32TableValue_pairs (rows : List (PrefixContribution 5 7)) (x : Fin 5 → ℝ) :
    B32TableValue (rows.flatMap PrefixContribution.terms) x =
      (rows.map (PrefixContribution.evaluate x)).sum := by
  induction rows with
  | nil => rfl
  | cons row rows ih =>
    unfold B32TableValue at ih ⊢
    simp only [List.flatMap_cons, List.map_append, List.sum_append,
      List.map_cons, List.sum_cons, ih]
    cases row <;> simp [PrefixContribution.terms,
      PrefixContribution.evaluate, sub_eq_add_neg]

private theorem B32TableValue_eq_sum (rows : List B32Term) (x : Fin 5 → ℝ) :
    (∑ i, (sparseCoefficients rows i : ℝ) * ∏ k, x k ^ (i k).val) =
      B32TableValue rows x := by
  unfold B32TableValue
  induction rows with
  | nil => simp [sparseCoefficients]
  | cons row rest ih =>
    rcases row with ⟨e, c⟩
    simp only [sparseCoefficients, Int.cast_add, add_mul, Finset.sum_add_distrib,
      List.map_cons, List.sum_cons, ih]
    have h (i : B32Exponent) :
        (((if e = i then c else 0 : ℤ) : ℝ) * ∏ k, x k ^ (i k).val) =
          if i = e then (c : ℝ) * ∏ k, x k ^ (e k).val else 0 := by
      rcases eq_or_ne i e with rfl | he
      · simp
      · simp [he, he.symm]
    simp_rw [h]
    simp

theorem B32WeakPositiveDominance.nonneg {f : (Fin 5 → ℝ) → ℝ}
    (cert : B32WeakPositiveDominance f) (x : Fin 5 → ℝ)
    (hx : ∀ i, x i ∈ Set.Icc (0 : ℝ) 1) : 0 ≤ f x := by
  rw [cert.eval_eq x, ← B32TableValue_eq_sum]
  exact mul_nonneg cert.scale_pos.le
    (nonneg_of_sparse_prefix cert.rows x (fun i => (hx i).1) (fun i => (hx i).2)
      cert.prefix_nonneg)

/-- Shifting the a-exponent multiplies the polynomial by its first coordinate.
Each affected prefix is the corresponding unshifted prefix, or zero. -/
def B32WeakPositiveDominance.mulFirst {f : (Fin 5 → ℝ) → ℝ}
    (cert : B32WeakPositiveDominance f) (hdeg : ∀ r ∈ cert.rows, (r.1 0).val < 7) :
    B32WeakPositiveDominance (fun x => x 0 * f x) := by
  let shift (r : B32Term) : B32Term :=
    ⟨fun i => if i = 0 then ⟨min ((r.1 0).val + 1) 7, Nat.lt_succ_of_le (min_le_right ..)⟩
        else r.1 i, r.2⟩
  refine ⟨cert.scale, cert.rows.map shift, cert.scale_pos, ?_, ?_, ?_⟩
  · intro x
    rw [cert.eval_eq, mul_left_comm]
    have ht (rows : List B32Term) (hrows : ∀ r ∈ rows, (r.1 0).val < 7) :
        x 0 * B32TableValue rows x = B32TableValue (rows.map shift) x := by
      unfold B32TableValue
      rw [List.map_map]
      induction rows with
      | nil => simp
      | cons r rs ih =>
        have hr := hrows r (by simp)
        simp only [List.map_cons, List.sum_cons, mul_add, Function.comp_apply]
        rw [ih (fun y hy => hrows y (List.mem_cons_of_mem _ hy))]
        congr 1
        simp [shift, Fin.prod_univ_succ, Nat.min_eq_left hr, pow_succ]
        ring
    rw [ht _ hdeg]
  · intro cut
    by_cases hcut : (cut 0).val = 0
    · suffices hh : ∀ rows : List B32Term, sparsePrefix (rows.map shift) cut = 0 from
        (hh cert.rows).ge
      intro rows
      induction rows with
      | nil => rfl
      | cons r rs ih =>
        have hh : ¬ ∀ i, (shift r).1 i ≤ cut i := by
          intro hall
          have h0 := hall 0
          simp [shift, Fin.le_iff_val_le_val, hcut] at h0
        simp [sparsePrefix, ih, hh]
    · let pred (i : Fin 5) : Fin 8 :=
        if i = 0 then ⟨(cut 0).val-1, lt_of_le_of_lt (Nat.sub_le ..) (cut 0).isLt⟩ else cut i
      suffices hh : sparsePrefix (cert.rows.map shift) cut = sparsePrefix cert.rows pred by
        rw [hh]
        exact cert.prefix_nonneg pred
      have hp (rows : List B32Term) (hrows : ∀ r ∈ rows, (r.1 0).val < 7) :
          sparsePrefix (rows.map shift) cut = sparsePrefix rows pred := by
        induction rows with
        | nil => rfl
        | cons r rs ih =>
          have hr := hrows r (by simp)
          have hh : (∀ i, (shift r).1 i ≤ cut i) ↔ ∀ i, r.1 i ≤ pred i := by
            constructor <;> intro h i <;> specialize h i
            all_goals
              by_cases hi : i = 0
              · subst i
                simp [shift, pred, Fin.le_iff_val_le_val, Nat.min_eq_left hr] at h ⊢
                omega
              · simpa [shift, pred, hi] using h
          simp [sparsePrefix, hh, ih (fun y hy => hrows y (List.mem_cons_of_mem _ hy)), shift]
      exact hp cert.rows hdeg
  · simpa [List.map_map, Function.comp_def, shift] using cert.total_pos

end FivePointEnergy.PaperV4
