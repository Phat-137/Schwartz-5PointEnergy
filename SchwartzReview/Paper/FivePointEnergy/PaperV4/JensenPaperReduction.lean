module

public import FivePointEnergy.PaperV4.JensenEndpoints
public import Mathlib.Data.Fintype.Fin
import Mathlib.Analysis.Convex.Jensen
import Mathlib.Analysis.Convex.Mul
import Mathlib.Data.Finset.Max
import Mathlib.Tactic

@[expose] public section

namespace FivePointEnergy.PaperV4

open Set
open scoped BigOperators

/-- Transfer the weight at one label to two retained labels. The total weight and
first moment are fixed, and the power sum increases by convexity. -/
private theorem eliminate_weight {ι : Type*} [DecidableEq ι] (s : Finset ι) (w x : ι → ℝ)
    (k : ℕ) {i l r : ι} (hi : i ∈ s) (hl : l ∈ s.erase i) (hr : r ∈ s.erase i)
    (hx : ∀ j ∈ s, 0 ≤ x j) (hw : ∀ j ∈ s, 0 ≤ w j)
    (hli : x l ≤ x i) (hir : x i ≤ x r) :
    ∃ w' : ι → ℝ, (∀ j ∈ s.erase i, 0 ≤ w' j) ∧
      (∑ j ∈ s.erase i, w' j) = ∑ j ∈ s, w j ∧
      (∑ j ∈ s.erase i, w' j * x j) = ∑ j ∈ s, w j * x j ∧
      (∑ j ∈ s, w j * x j ^ k) ≤ ∑ j ∈ s.erase i, w' j * x j ^ k := by
  obtain ⟨a, b, ha, hb, hab, hmean⟩ : ∃ a b : ℝ, 0 ≤ a ∧ 0 ≤ b ∧ a + b = 1 ∧
      a * x l + b * x r = x i := by
    rcases (hli.trans hir).eq_or_lt with h | h
    · exact ⟨1, 0, zero_le_one, le_rfl, by simp, by simpa using hli.antisymm (hir.trans_eq h.symm)⟩
    · have hden := sub_pos.mpr h
      refine ⟨(x r - x i) / (x r - x l), (x i - x l) / (x r - x l),
        div_nonneg (sub_nonneg.mpr hir) hden.le,
        div_nonneg (sub_nonneg.mpr hli) hden.le, ?_, ?_⟩
      · field_simp [hden.ne']
        ring
      · field_simp [hden.ne']
        ring
  have hp := (convexOn_pow (𝕜 := ℝ) k).2
    (mem_Ici.mpr (hx l (Finset.mem_of_mem_erase hl)))
    (mem_Ici.mpr (hx r (Finset.mem_of_mem_erase hr))) ha hb hab
  have hpower : x i ^ k ≤ a * x l ^ k + b * x r ^ k := by
    simpa only [smul_eq_mul, hmean] using hp
  let w' (j : ι) := w j + (if j = l then w i * a else 0) + (if j = r then w i * b else 0)
  have hsum (f : ι → ℝ) :
      (∑ j ∈ s.erase i, w' j * f j) =
        (∑ j ∈ s.erase i, w j * f j) + w i * (a * f l + b * f r) := by
    simp only [w', add_mul, ite_mul, zero_mul, Finset.sum_add_distrib, Finset.sum_ite_eq', hl, hr,
      ite_true]
    ring
  have restore (f : ι → ℝ) :
      (∑ j ∈ s.erase i, w j * f j) + w i * f i = ∑ j ∈ s, w j * f j :=
    Finset.sum_erase_add _ (fun j => w j * f j) hi
  refine ⟨w', fun j hj => ?_, ?_, ?_, ?_⟩
  · unfold w'
    refine add_nonneg (add_nonneg (hw j (Finset.mem_of_mem_erase hj)) ?_) ?_
    · split
      · exact mul_nonneg (hw i hi) ha
      · exact le_rfl
    · split
      · exact mul_nonneg (hw i hi) hb
      · exact le_rfl
  · have h := hsum (fun _ => 1)
    simp only [mul_one, hab] at h
    exact h.trans (by simpa only [mul_one] using restore (fun _ => 1))
  · exact (hsum x).trans (by rw [hmean]; exact restore x)
  · rw [hsum (fun j => x j ^ k), ← restore (fun j => x j ^ k)]
    exact add_le_add le_rfl (mul_le_mul_of_nonneg_left hpower (hw i hi))

/-- The finite reduction in the proof of (141). Delete a label from a triple and
iterate until two labels carry the weight. The surviving values come from the
original set, so their spread is bounded by the original spread. -/
theorem lemma96_support_reduction {ι : Type*} (s : Finset ι) (w x : ι → ℝ)
    (k : ℕ) (hx : ∀ j ∈ s, 0 ≤ x j) (hw : ∀ j ∈ s, 0 ≤ w j)
    (hwSum : ∑ j ∈ s, w j = 1) :
    ∃ l ∈ s, ∃ r ∈ s, ∃ a b : ℝ, x l ≤ x r ∧ 0 ≤ a ∧ 0 ≤ b ∧ a + b = 1 ∧
      a * x l + b * x r = (∑ j ∈ s, w j * x j) ∧
      (∑ j ∈ s, w j * x j ^ k) ≤ a * x l ^ k + b * x r ^ k := by
  classical
  induction s using Finset.strongInductionOn generalizing w with
  | _ s ih =>
    have hs : s.Nonempty := by
      rw [Finset.nonempty_iff_ne_empty]
      intro h
      simp [h] at hwSum
    by_cases hsmall : s.card ≤ 2
    · obtain ⟨l, hl, hlmin⟩ := Finset.exists_min_image s x hs
      obtain ⟨r, hr, hrmax⟩ := Finset.exists_max_image s x hs
      by_cases he : x l = x r
      · have hx' (j : ι) (hj : j ∈ s) : x j = x l :=
          ((hrmax j hj).trans_eq he.symm).antisymm (hlmin j hj)
        refine ⟨l, hl, l, hl, 1, 0, le_rfl, zero_le_one, le_rfl, by simp, ?_, ?_⟩
        · rw [Finset.sum_congr rfl (fun j hj => by rw [hx' j hj]), ← Finset.sum_mul, hwSum]
          simp
        · rw [Finset.sum_congr rfl (fun j hj => by rw [hx' j hj]), ← Finset.sum_mul, hwSum]
          simp
      · have hlr : l ≠ r := fun h => he (congrArg x h)
        have hpair : ({l, r} : Finset ι) ⊆ s := by
          intro j hj
          rcases Finset.mem_insert.mp hj with rfl | hj
          · exact hl
          · rw [Finset.mem_singleton.mp hj]
            exact hr
        have hset : s = {l, r} := by
          apply (Finset.eq_of_subset_of_card_le hpair ?_).symm
          simpa [Finset.card_pair hlr] using hsmall
        rw [hset, Finset.sum_pair hlr] at hwSum
        refine ⟨l, hl, r, hr, w l, w r, hlmin r hr, hw l hl, hw r hr, hwSum, ?_, ?_⟩
        · rw [hset, Finset.sum_pair hlr]
        · rw [hset, Finset.sum_pair hlr]
    · obtain ⟨u, hu, hthree⟩ := Finset.exists_subset_card_eq (show 3 ≤ s.card by omega)
      have hu' : u.Nonempty := Finset.card_pos.mp (by omega)
      obtain ⟨l, hl, hlmin⟩ := Finset.exists_min_image u x hu'
      obtain ⟨r, hr, hrmax⟩ := Finset.exists_max_image u x hu'
      have hex : ∃ i ∈ u, i ≠ l ∧ i ≠ r := by
        by_contra! h
        have hsub : u ⊆ {l, r} := by
          intro i hi
          rw [Finset.mem_insert, Finset.mem_singleton]
          by_cases hil : i = l
          · exact Or.inl hil
          · exact Or.inr (h i hi hil)
        exact (by omega : ¬ u.card ≤ 2)
          ((Finset.card_le_card hsub).trans Finset.card_le_two)
      obtain ⟨i, hi, hil, hir⟩ := hex
      have hli : l ∈ s.erase i := Finset.mem_erase.mpr ⟨Ne.symm hil, hu hl⟩
      have hri : r ∈ s.erase i := Finset.mem_erase.mpr ⟨Ne.symm hir, hu hr⟩
      obtain ⟨w', hw', hm, hmean, hpower⟩ :=
        eliminate_weight s w x k (hu hi) hli hri hx hw (hlmin i hi) (hrmax i hi)
      obtain ⟨l', hl', r', hr', a, b, horder, ha, hb, hab, hmean', hp⟩ :=
        ih _ (Finset.erase_ssubset (hu hi)) w'
          (fun j hj => hx j (Finset.mem_of_mem_erase hj)) hw' (hm.trans hwSum)
      exact ⟨l', Finset.mem_of_mem_erase hl', r', Finset.mem_of_mem_erase hr',
        a, b, horder, ha, hb, hab, hmean'.trans hmean, hpower.trans hp⟩

/-- The power gap via support reduction and the two Cauchy mean value theorems. -/
theorem lemma96_via_support {ι : Type*} [Fintype ι] (w x : ι → ℝ)
    (m M : ℝ) (n : ℕ) (hm : 0 ≤ m) (hmM : m ≤ M) (hw : ∀ i, 0 ≤ w i)
    (hwSum : ∑ i, w i = 1) (hx : ∀ i, x i ∈ Icc m M) :
    let u := ∑ i, w i * x i
    0 ≤ (∑ i, w i * x i ^ (n + 2)) - u ^ (n + 2) ∧
      (∑ i, w i * x i ^ (n + 2)) - u ^ (n + 2) ≤
        ((n + 2 : ℝ) * (n + 1) / 8) * M ^ n * (M - m) ^ 2 := by
  classical
  have hx0 (i : ι) : 0 ≤ x i := hm.trans (hx i).1
  obtain ⟨l, _, r, _, a, b, horder, ha, hb, hab, hmean, hpower⟩ :=
    lemma96_support_reduction Finset.univ w x (n + 2) (fun j _ => hx0 j) (fun j _ => hw j) hwSum
  have hspread : (x r - x l) ^ 2 ≤ (M - m) ^ 2 :=
    pow_le_pow_left₀ (sub_nonneg.mpr horder) (sub_le_sub (hx r).2 (hx l).1) _
  have hrpow : x r ^ n ≤ M ^ n := pow_le_pow_left₀ (hx0 r) (hx r).2 _
  have hscale : 0 ≤ ((n + 2 : ℝ) * (n + 1) / 8) := by positivity
  have hbound := lemma96_two_endpoints ha hb hab (hx0 l) horder n
  have hcompare := mul_le_mul (mul_le_mul_of_nonneg_left hrpow hscale) hspread
    (sq_nonneg _) (mul_nonneg hscale (pow_nonneg (hm.trans hmM) n))
  have hlower : 0 ≤ (∑ i, w i * x i ^ (n + 2)) - (∑ i, w i * x i) ^ (n + 2) :=
    sub_nonneg.mpr (by
      simpa only [smul_eq_mul] using (convexOn_pow (𝕜 := ℝ) (n + 2)).map_sum_le
        (fun i _ => hw i) hwSum (fun i _ => mem_Ici.mpr (hx0 i)))
  refine ⟨hlower, ?_⟩
  simpa only [hmean] using (sub_le_sub_right hpower ((a * x l + b * x r) ^ (n + 2))).trans
    (hbound.trans hcompare)

/-- Lemma 9.6 with the two extrema taken over the input list. -/
theorem lemma96_paper_reduction {m k : ℕ} (w x : Fin (m + 2) → ℝ)
    (hk : 2 ≤ k) (hx : ∀ i, 0 ≤ x i) (hw : ∀ i, 0 ≤ w i) (hwSum : ∑ i, w i = 1) :
    let xMin := Finset.univ.inf' Finset.univ_nonempty x
    let xMax := Finset.univ.sup' Finset.univ_nonempty x
    let u := ∑ i, w i * x i
    0 ≤ (∑ i, w i * x i ^ k) - u ^ k ∧
      (∑ i, w i * x i ^ k) - u ^ k ≤
        ((k : ℝ) * (k - 1 : ℕ) / 8) * xMax ^ (k - 2) * (xMax - xMin) ^ 2 := by
  obtain ⟨n, rfl⟩ : ∃ n : ℕ, k = n + 2 := ⟨k - 2, by omega⟩
  let xMin := Finset.univ.inf' Finset.univ_nonempty x
  let xMax := Finset.univ.sup' Finset.univ_nonempty x
  have hm : 0 ≤ xMin := Finset.le_inf' _ _ (fun i _ => hx i)
  have hbounds (i : Fin (m + 2)) : x i ∈ Icc xMin xMax :=
    ⟨Finset.inf'_le _ (Finset.mem_univ i), Finset.le_sup' _ (Finset.mem_univ i)⟩
  have hmM := (hbounds 0).1.trans (hbounds 0).2
  have he₁ : n + 2 - 1 = n + 1 := by omega
  have he₂ : n + 2 - 2 = n := by omega
  simpa only [he₁, he₂, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat] using
    lemma96_via_support w x xMin xMax n hm hmM hw hwSum hbounds

end FivePointEnergy.PaperV4
