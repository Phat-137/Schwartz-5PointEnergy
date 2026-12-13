module

public import Mathlib.Algebra.Polynomial.Splits
public import FivePointEnergy.TaskStatements.G1
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Topology.Algebra.Polynomial
import Mathlib.Algebra.Order.BigOperators.Ring.Multiset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

@[expose] public section

open Polynomial Set

namespace FivePointEnergy.Tasks.G1.IntervalRootMultiplicity

open FivePointEnergy.TaskStatements.G1

private theorem neg_prod (s : Multiset ℝ) :
    (s.map fun x => -x).prod = (-1 : ℝ) ^ s.card * s.prod := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons x s ih => simp only [Multiset.map_cons, Multiset.prod_cons, Multiset.card_cons, ih, pow_succ]; ring

private theorem prod_positive (s : Multiset ℝ) (hp : ∀ x ∈ s, 0 < x) : 0 < s.prod := by
  induction s using Multiset.induction_on with
  | empty => simp
  | cons x s ih =>
    rw [Multiset.prod_cons]
    exact mul_pos (hp x (Multiset.mem_cons_self _ _)) (ih fun y hy => hp y (Multiset.mem_cons_of_mem hy))

/-- Equal positive endpoint signs give an even number of interior roots,
with each root counted according to its multiplicity. -/
theorem even_interior {P : Polynomial ℝ} {b : ℝ} (hb : 0 < b)
    (h0 : 0 < P.eval 0) (hB : 0 < P.eval b) :
    Even (P.roots.filter (fun x => x ∈ Ioo (0 : ℝ) b)).card := by
  classical
  let T := P.roots.filter (fun x => x ∈ Ioo (0 : ℝ) b)
  let L := (T.map fun x => X - C x).prod
  have hp : P ≠ 0 := by intro h; simp [h] at h0
  obtain ⟨Q, hQ⟩ := (Multiset.prod_X_sub_C_dvd_iff_le_roots hp T).2 (Multiset.filter_le _ _)
  change P = L * Q at hQ
  have hL (x : ℝ) : L.eval x = (T.map fun t => x - t).prod := by
    simp [L, eval_multiset_prod, Multiset.map_map]
  have hT {t : ℝ} (ht : t ∈ T) : t ∈ Ioo (0 : ℝ) b := (Multiset.mem_filter.mp ht).2
  have hLB : 0 < L.eval b := by
    rw [hL]
    apply prod_positive
    intro x hx
    obtain ⟨t, ht, rfl⟩ := Multiset.mem_map.mp hx
    exact sub_pos.mpr (hT ht).2
  have hQB : 0 < Q.eval b := by
    rw [hQ, eval_mul] at hB
    exact pos_of_mul_pos_right hB hLB.le
  have hroots : P.roots = T + Q.roots := by
    have hmul : L * Q ≠ 0 := hQ ▸ hp
    have h := congrArg Polynomial.roots hQ
    rw [roots_mul hmul] at h
    simpa only [L, roots_multiset_prod_X_sub_C] using h
  have he : Q.roots.filter (fun x => x ∈ Ioo (0 : ℝ) b) = 0 := by
    have h := congrArg (Multiset.filter fun x : ℝ => x ∈ Ioo (0 : ℝ) b) hroots
    change T = (T + Q.roots).filter (fun x => x ∈ Ioo (0 : ℝ) b) at h
    rw [Multiset.filter_add, Multiset.filter_eq_self.mpr (fun _ hx => hT hx)] at h
    exact (add_left_cancel (show T + 0 = T + _ from (add_zero T).trans h)).symm
  have hQ0 : 0 < Q.eval 0 := by
    by_contra! hn
    rw [hQ, eval_mul] at h0
    have h0' : Q.eval 0 < 0 := lt_of_le_of_ne hn (by intro hz; rw [hz, mul_zero] at h0; exact (lt_irrefl _ h0))
    obtain ⟨t, ht, hz⟩ := intermediate_value_Icc hb.le
      (Polynomial.continuous Q).continuousOn ⟨h0'.le, hQB.le⟩
    have hti : t ∈ Ioo 0 b := ⟨lt_of_le_of_ne ht.1 (by rintro rfl; exact h0'.ne hz),
      lt_of_le_of_ne ht.2 (by rintro rfl; exact hQB.ne' hz)⟩
    have hQne : Q ≠ 0 := by intro h; simp [h] at hQB
    have hh : t ∈ Q.roots.filter (fun x => x ∈ Ioo (0 : ℝ) b) :=
      Multiset.mem_filter.mpr ⟨(mem_roots hQne).mpr hz, hti⟩
    rw [he] at hh
    exact Multiset.notMem_zero t hh
  rw [hQ, eval_mul, hL] at h0
  simp only [zero_sub, neg_prod] at h0
  have hprod : 0 < T.prod := prod_positive T fun x hx => (hT hx).1
  have hsign : 0 < (-1 : ℝ) ^ T.card :=
    pos_of_mul_pos_left (pos_of_mul_pos_left h0 hQ0.le) hprod.le
  by_contra hn
  have ho := Nat.not_even_iff_odd.mp hn
  rw [ho.neg_one_pow] at hsign
  norm_num at hsign

/-- If there were six interior roots, the four known roots alone would already
exceed the sum of all six given by Viète. Parity leaves exactly four. -/
theorem four_of_sextic {P : Polynomial ℝ} (hdeg : P.natDegree = 6)
    (hl : 0 < P.leadingCoeff) (hsum_bound : -P.nextCoeff < 4 * P.leadingCoeff)
    (h0 : 0 < P.eval 0) (h4 : 0 < P.eval 4) (hr : FourRolleRoots P) :
    FourSimpleRoots P := by
  classical
  let T := P.roots.filter (fun x => x ∈ Ioo (0 : ℝ) 4)
  obtain ⟨h1, h2, ⟨u, hu, hur⟩, ⟨v, hv, hvr⟩⟩ := hr
  let W : Multiset ℝ := {u, 1, v, 2}
  have hmem (x : ℝ) : x ∈ W ↔ x = u ∨ x = 1 ∨ x = v ∨ x = 2 := by simp [W]
  have hW : W.Nodup := by
    have hu1 : u ≠ 1 := hu.2.ne
    have hu2 : u ≠ 2 := by linarith [hu.2]
    have huv : u ≠ v := (hu.2.trans hv.1).ne
    have h1v : (1 : ℝ) ≠ v := hv.1.ne
    have hv2 : v ≠ 2 := hv.2.ne
    norm_num [W, hu1, hu2, huv, h1v, hv2]
  have hp : P ≠ 0 := by intro h; simp [h] at h0
  have hsub : W ≤ T := (Multiset.le_iff_subset hW).mpr (by
    intro x hx
    apply Multiset.mem_filter.mpr
    rcases (hmem x).1 hx with rfl | rfl | rfl | rfl
    · exact ⟨(mem_roots hp).mpr hur, ⟨hu.1, hu.2.trans (by norm_num)⟩⟩
    · exact ⟨(mem_roots hp).mpr h1, by norm_num⟩
    · exact ⟨(mem_roots hp).mpr hvr, ⟨(by norm_num : (0 : ℝ) < 1).trans hv.1, hv.2.trans (by norm_num)⟩⟩
    · exact ⟨(mem_roots hp).mpr h2, by norm_num⟩)
  have hTle : T ≤ P.roots := Multiset.filter_le _ _
  have hNle : T.card ≤ 6 := (Multiset.card_le_card hTle).trans (hdeg ▸ card_roots' P)
  have hNge : 4 ≤ T.card := by simpa [W] using Multiset.card_le_card hsub
  have hNne : T.card ≠ 6 := by
    intro hN
    have hTR : T = P.roots := Multiset.eq_of_le_of_card_le hTle (hN ▸ hdeg ▸ card_roots' P)
    have hsplit : P.Splits := splits_iff_card_roots.mpr (by rw [← hTR, hN, hdeg])
    have hviète := hsplit.nextCoeff_eq_neg_sum_roots_mul_leadingCoeff
    have hsum : P.roots.sum < 4 := by
      rw [hviète, neg_mul, neg_neg] at hsum_bound
      rw [mul_comm (4 : ℝ)] at hsum_bound
      exact lt_of_mul_lt_mul_left hsum_bound hl.le
    obtain ⟨U, hU⟩ := Multiset.le_iff_exists_add.mp hsub
    have hU_sum : 0 ≤ U.sum := Multiset.sum_nonneg (by
      intro x hx
      have ht : x ∈ T := by rw [hU]; exact Multiset.mem_add.mpr (Or.inr hx)
      exact (Multiset.mem_filter.mp ht).2.1.le)
    rw [← hTR, hU, Multiset.sum_add] at hsum
    have hsumW : 4 < W.sum := by
      simp [W]
      linarith [hu.1, hv.1]
    linarith
  have hEven : Even T.card := even_interior (by norm_num) h0 h4
  have heqN : T.card = 4 := by rcases hEven with ⟨k, hk⟩; omega
  have hWT : W = T := Multiset.eq_of_le_of_card_le hsub (by simp [W, heqN])
  refine ⟨u, hu, v, hv, ?_, ?_⟩
  · intro x hx
    constructor
    · intro hz
      have hxi : x ∈ Ioo (0 : ℝ) 4 := ⟨lt_of_le_of_ne hx.1 (by rintro rfl; exact h0.ne' hz),
        lt_of_le_of_ne hx.2 (by rintro rfl; exact h4.ne' hz)⟩
      exact (hmem x).1 (hWT ▸ Multiset.mem_filter.mpr ⟨(mem_roots hp).mpr hz, hxi⟩)
    · intro hxw
      have ht : x ∈ T := hWT ▸ (hmem x).2 hxw
      exact (mem_roots hp).mp (Multiset.mem_filter.mp ht).1
  · intro x hx hd
    have hxw : x ∈ W := (hmem x).2 (by simpa using hx)
    have hxt : x ∈ T := hWT ▸ hxw
    have hxfilter := Multiset.mem_filter.mp hxt
    have hcount : T.count x = 1 := by
      rw [← hWT]
      exact Multiset.count_eq_one_of_mem hW hxw
    have hm : P.rootMultiplicity x = 1 := by
      rw [← count_roots]
      simpa only [T, Multiset.count_filter_of_pos hxfilter.2] using hcount
    have hmultiple : 1 < P.rootMultiplicity x :=
      (one_lt_rootMultiplicity_iff_isRoot hp).2 ⟨(mem_roots hp).1 hxfilter.1, hd⟩
    omega

end FivePointEnergy.Tasks.G1.IntervalRootMultiplicity
