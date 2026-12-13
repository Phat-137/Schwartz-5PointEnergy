module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Data.Fintype.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Data.Finset.Lattice.Fold
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.Convex.Jensen
import Mathlib.Analysis.Convex.Mul
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic

@[expose] public section

namespace FivePointEnergy.PaperV4

open Set
open scoped BigOperators

/-- Lemma 9.6 reduces the support one weight at a time. At an interior value,
transfer its mass to the two endpoints along the line preserving total mass
and the first moment. Each transfer removes one label and raises the power sum. -/
theorem lemma96_endpoint_reduction {ι : Type*} [Fintype ι] (w x : ι → ℝ)
    (m M : ℝ) (k : ℕ) (hm : 0 ≤ m) (hmM : m < M) (hw : ∀ i, 0 ≤ w i)
    (hwSum : ∑ i, w i = 1) (hx : ∀ i, x i ∈ Set.Icc m M) :
    ∃ a b : ℝ, 0 ≤ a ∧ 0 ≤ b ∧ a + b = 1 ∧
      a * m + b * M = ∑ i, w i * x i ∧
      (∑ i, w i * x i ^ k) ≤ a * m ^ k + b * M ^ k := by
  let l (i : ι) := (M - x i) / (M - m)
  let r (i : ι) := (x i - m) / (M - m)
  have hden := sub_pos.mpr hmM
  have hl (i : ι) : 0 ≤ l i := div_nonneg (sub_nonneg.mpr (hx i).2) hden.le
  have hr (i : ι) : 0 ≤ r i := div_nonneg (sub_nonneg.mpr (hx i).1) hden.le
  have hsum (i : ι) : l i + r i = 1 := by
    dsimp [l, r]
    rw [← add_div]
    rw [show M - x i + (x i - m) = M - m by ring, div_self hden.ne']
  have hmean (i : ι) : l i * m + r i * M = x i := by
    dsimp [l, r]
    field_simp [hden.ne']
    ring
  have hconvex (i : ι) : x i ^ k ≤ l i * m ^ k + r i * M ^ k := by
    have h := (convexOn_pow (𝕜 := ℝ) k).2
      (Set.mem_Ici.mpr hm) (Set.mem_Ici.mpr (hm.trans hmM.le)) (hl i) (hr i) (hsum i)
    simpa only [smul_eq_mul, hmean i] using h
  classical
  have hreduce (s : Finset ι) : ∃ a b : ℝ, 0 ≤ a ∧ 0 ≤ b ∧
      a + b = ∑ i ∈ s, w i ∧ a * m + b * M = ∑ i ∈ s, w i * x i ∧
      (∑ i ∈ s, w i * x i ^ k) ≤ a * m ^ k + b * M ^ k := by
    induction s using Finset.induction_on with
    | empty => exact ⟨0, 0, le_rfl, le_rfl, by simp, by simp, by simp⟩
    | @insert i s hi ih =>
      obtain ⟨a, b, ha, hb, hmass, hmoment, hpower⟩ := ih
      refine ⟨a + w i * l i, b + w i * r i, add_nonneg ha (mul_nonneg (hw i) (hl i)),
        add_nonneg hb (mul_nonneg (hw i) (hr i)), ?_, ?_, ?_⟩
      · rw [Finset.sum_insert hi, ← hmass]
        calc
          _ = a + b + w i * (l i + r i) := by ring
          _ = _ := by rw [hsum, mul_one, add_comm]
      · rw [Finset.sum_insert hi, ← hmoment]
        calc
          _ = a * m + b * M + w i * (l i * m + r i * M) := by ring
          _ = _ := by rw [hmean, add_comm]
      · rw [Finset.sum_insert hi]
        calc
          _ ≤ w i * (l i * m ^ k + r i * M ^ k) + (a * m ^ k + b * M ^ k) :=
            add_le_add (mul_le_mul_of_nonneg_left (hconvex i) (hw i)) hpower
          _ = _ := by ring
  obtain ⟨a, b, ha, hb, hmass, hmoment, hpower⟩ := hreduce Finset.univ
  exact ⟨a, b, ha, hb, hmass.trans hwSum, hmoment, hpower⟩

/-- Equations (142)–(143), written using the difference between the bounding
quadratic and the two-point gap. Apply Cauchy's mean value theorem twice. -/
theorem lemma96_two_endpoints {a b m M : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hab : a + b = 1) (hm : 0 ≤ m) (hmM : m ≤ M) (n : ℕ) :
    a * m ^ (n + 2) + b * M ^ (n + 2) - (a*m + b*M) ^ (n + 2) ≤
      ((n + 2 : ℝ) * (n + 1) / 8) * M ^ n * (M - m) ^ 2 := by
  let K : ℝ := (n + 2 : ℝ) * (n + 1)
  let C := K / 8 * M ^ n
  let L (x : ℝ) := a*x + b*M
  let F (x : ℝ) := C * (M-x)^2 - (a*x^(n+2) + b*M^(n+2) - L x^(n+2))
  let D (x : ℝ) := -(2*C)*(M-x) - (n+2 : ℝ)*a*(x^(n+1) - L x^(n+1))
  let D₂ (x : ℝ) := 2*C - K*a*(x^n - a*L x^n)
  have hL (x : ℝ) : HasDerivAt L a x := by
    simpa [L] using ((hasDerivAt_id x).const_mul a).add_const (b*M)
  have hMsub (x : ℝ) : HasDerivAt (fun u : ℝ => M-u) (-1) x := by
    simpa using (hasDerivAt_id x).const_sub M
  have hD (x : ℝ) : HasDerivAt F (D x) x := by
    have hh := (((hMsub x).pow 2).const_mul C).sub
      ((((hasDerivAt_id x).pow (n+2)).const_mul a).add_const (b*M^(n+2))
        |>.sub ((hL x).pow (n+2)))
    convert hh using 1
    · funext u
      simp [F, Pi.sub_apply]
    · simp [D, show n+2-1 = n+1 by omega]
      ring
  have hD₂ (x : ℝ) : HasDerivAt D (D₂ x) x := by
    have hh := ((hMsub x).const_mul (-(2*C))).sub
      ((((hasDerivAt_id x).pow (n+1)).sub ((hL x).pow (n+1))).const_mul ((n+2 : ℝ)*a))
    convert hh using 1
    · funext u
      simp [D, Pi.sub_apply]
    · simp [D₂, K, show n+1-1 = n by omega]
      ring
  have he : L M = M := by dsimp [L]; rw [← add_mul, hab, one_mul]
  have hDM : D M = 0 := by simp [D, he]
  have hFM : F M = 0 := by
    simp only [F, he, sub_self, zero_pow (by decide : (2 : ℕ) ≠ 0), mul_zero, zero_sub]
    rw [← add_mul, hab, one_mul, sub_self, neg_zero]
  have hD₂_nonneg (x : ℝ) (hx : x ∈ Icc m M) : 0 ≤ D₂ x := by
    have hx0 := hm.trans hx.1
    have hxL : x ≤ L x := by
      calc
        x = a*x + b*x := by rw [← add_mul, hab, one_mul]
        _ ≤ L x := add_le_add le_rfl (mul_le_mul_of_nonneg_left hx.2 hb)
    have h₁ := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hx0 hxL n) ha
    have h₂ := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hx0 hx.2 n) hb
    have hgap : x^n - a*L x^n ≤ b*M^n := by
      nlinarith only [h₁, h₂, show (a+b)*x^n = x^n by rw [hab, one_mul]]
    have hK : 0 ≤ K := by positivity
    have hp := mul_le_mul_of_nonneg_left hgap (mul_nonneg hK ha)
    have hab' : a*b ≤ 1/4 := by nlinarith [sq_nonneg (a-b), congrArg (fun u : ℝ => u^2) hab]
    have hq := mul_le_mul_of_nonneg_right hab' (mul_nonneg hK (pow_nonneg (hm.trans hmM) n))
    dsimp [D₂, C]
    nlinarith only [hp, hq]
  have hF : 0 ≤ F m := by
    rcases hmM.eq_or_lt with rfl | hlt
    · rw [hFM]
    · let G (x : ℝ) := C * (M-x)^2
      let Dg (x : ℝ) := -(2*C) * (M-x)
      have hC : 0 < C := by
        have hM : 0 < M := hm.trans_lt hlt
        dsimp [C, K]
        positivity
      have hG (x : ℝ) : HasDerivAt G (Dg x) x := by
        convert ((hMsub x).pow 2).const_mul C using 1
        simp [Dg]
        ring
      have hDg (x : ℝ) : HasDerivAt Dg (2*C) x := by
        convert (hMsub x).const_mul (-(2*C)) using 1
        simp
      have hGM : G M = 0 := by simp [G]
      have hDgM : Dg M = 0 := by simp [Dg]
      obtain ⟨y, hy, hyEq⟩ := exists_ratio_hasDerivAt_eq_ratio_slope F D hlt
        ((continuous_iff_continuousAt.mpr fun x => (hD x).continuousAt).continuousOn)
        (fun x _ => hD x) G Dg
        ((continuous_iff_continuousAt.mpr fun x => (hG x).continuousAt).continuousOn)
        (fun x _ => hG x)
      obtain ⟨z, hz, hzEq⟩ := exists_ratio_hasDerivAt_eq_ratio_slope D D₂ hy.2
        ((continuous_iff_continuousAt.mpr fun x => (hD₂ x).continuousAt).continuousOn)
        (fun x _ => hD₂ x) Dg (fun _ => 2*C)
        ((continuous_iff_continuousAt.mpr fun x => (hDg x).continuousAt).continuousOn)
        (fun x _ => hDg x)
      have hDgNeg : Dg y < 0 :=
        mul_neg_of_neg_of_pos (neg_neg_of_pos (by positivity)) (sub_pos.mpr hy.2)
      have hDy : D y ≤ 0 := by
        rw [hDgM, hDM, zero_sub, zero_sub, neg_mul, neg_mul, neg_inj] at hzEq
        apply nonpos_of_mul_nonpos_left _ (by positivity : 0 < 2*C)
        rw [← hzEq]
        exact mul_nonpos_of_nonpos_of_nonneg hDgNeg.le (hD₂_nonneg z ⟨(hy.1.trans hz.1).le, hz.2.le⟩)
      rw [hGM, hFM, zero_sub, zero_sub, neg_mul, neg_mul, neg_inj] at hyEq
      apply nonneg_of_mul_nonpos_left _ hDgNeg
      rw [← hyEq]
      exact mul_nonpos_of_nonneg_of_nonpos (mul_nonneg hC.le (sq_nonneg _)) hDy
  exact sub_nonneg.mp hF

/-- Lemma 9.6 via the endpoint reduction followed by the two-point
calculation. The constant is the same as in (141). -/
theorem lemma96_via_endpoints {ι : Type*} [Fintype ι] (w x : ι → ℝ)
    (m M : ℝ) (n : ℕ) (hm : 0 ≤ m) (hmM : m ≤ M) (hw : ∀ i, 0 ≤ w i)
    (hwSum : ∑ i, w i = 1) (hx : ∀ i, x i ∈ Icc m M) :
    let u := ∑ i, w i * x i
    0 ≤ (∑ i, w i * x i ^ (n + 2)) - u ^ (n + 2) ∧
      (∑ i, w i * x i ^ (n + 2)) - u ^ (n + 2) ≤
        ((n + 2 : ℝ) * (n + 1) / 8) * M ^ n * (M - m) ^ 2 := by
  classical
  dsimp only
  refine ⟨sub_nonneg.mpr ?_, ?_⟩
  · simpa only [smul_eq_mul] using (convexOn_pow (𝕜 := ℝ) (n+2)).map_sum_le
      (fun i _ => hw i) hwSum (fun i _ => mem_Ici.mpr (hm.trans (hx i).1))
  · rcases hmM.eq_or_lt with rfl | hlt
    · have he (i : ι) : x i = m := (hx i).2.antisymm (hx i).1
      simp only [he, ← Finset.sum_mul, hwSum, one_mul, sub_self, zero_pow two_ne_zero, mul_zero]
      exact le_rfl
    · obtain ⟨a,b,ha,hb,hab,hmean,hupper⟩ :=
        lemma96_endpoint_reduction w x m M (n+2) hm hlt hw hwSum hx
      rw [← hmean]
      exact (sub_le_sub_right hupper _).trans (lemma96_two_endpoints ha hb hab hm hmM n)

/-- Lemma 9.6 with the minimum and maximum taken over the input values. -/
theorem lemma96_extrema {ι : Type*} [Fintype ι] [Nonempty ι] (w x : ι → ℝ) (k : ℕ)
    (hk : 2 ≤ k) (hx : ∀ i, 0 ≤ x i) (hw : ∀ i, 0 ≤ w i) (hwSum : ∑ i, w i = 1) :
    let m := Finset.univ.inf' Finset.univ_nonempty x
    let M := Finset.univ.sup' Finset.univ_nonempty x
    let u := ∑ i, w i * x i
    0 ≤ (∑ i, w i * x i ^ k) - u ^ k ∧
      (∑ i, w i * x i ^ k) - u ^ k ≤
        ((k : ℝ) * (k - 1 : ℕ) / 8) * M ^ (k - 2) * (M - m) ^ 2 := by
  let m := Finset.univ.inf' Finset.univ_nonempty x
  let M := Finset.univ.sup' Finset.univ_nonempty x
  have hm : 0 ≤ m := Finset.le_inf' _ _ (fun i _ => hx i)
  have hbounds (i : ι) : x i ∈ Icc m M :=
    ⟨Finset.inf'_le _ (Finset.mem_univ i), Finset.le_sup' _ (Finset.mem_univ i)⟩
  obtain ⟨i⟩ := ‹Nonempty ι›
  have hmM := (hbounds i).1.trans (hbounds i).2
  obtain ⟨n, rfl⟩ : ∃ n : ℕ, k = n + 2 := ⟨k - 2, by omega⟩
  have he₁ : n + 2 - 1 = n + 1 := by omega
  have he₂ : n + 2 - 2 = n := by omega
  simpa only [he₁, he₂, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat] using
    lemma96_via_endpoints w x m M n hm hmM hw hwSum hbounds

end FivePointEnergy.PaperV4
