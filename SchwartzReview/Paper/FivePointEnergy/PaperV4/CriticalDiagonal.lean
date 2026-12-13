module

public import FivePointEnergy.PaperV4.Critical
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import FivePointEnergy.Tasks.G4.Task_G4_6.Conditional

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open Set Filter Contracts TaskStatements.G4
open scoped Topology

private def spatialTheta (s : ℝ) (p : ℝ × ℝ) : ℝ := theta s p.1 p.2

private theorem spatialTheta_smooth {s : ℝ} (hs : 0 < s) {p : ℝ × ℝ}
    (hx : 0 < p.1) (hy : 0 < p.2) : ContDiffAt ℝ 2 (spatialTheta s) p := by
  let a (u : ℝ) := oppositeBase u ^ (s / 2)
  let b (u : ℝ) := 2 * poleBase u ^ (s / 2)
  let c (q : ℝ × ℝ) := 4 * crossBase q.1 q.2 ^ (s / 2)
  have ha {u : ℝ} (hu : 0 < u) : ContDiffAt ℝ 2 a u := by
    apply ContDiffAt.rpow_const_of_ne _ (Tasks.G4.Task_G4_1.oppositeBase_pos hu).ne'
    unfold oppositeBase
    fun_prop (disch := positivity)
  have hb (u : ℝ) : ContDiffAt ℝ 2 b u := by
    unfold b
    apply contDiffAt_const.mul
    apply ContDiffAt.rpow_const_of_ne _ (Tasks.G4.Task_G4_1.poleBase_pos u).ne'
    unfold poleBase
    fun_prop
  have hc : ContDiffAt ℝ 2 c p := by
    unfold c
    apply contDiffAt_const.mul
    apply ContDiffAt.rpow_const_of_ne (f := fun q : ℝ × ℝ => crossBase q.1 q.2)
      _ (Tasks.G4.Task_G4_1.crossBase_pos (y := p.2) hx).ne'
    unfold crossBase
    fun_prop (disch := positivity)
  have h :
      ContDiffAt ℝ 2 (fun q : ℝ × ℝ => a q.1 + b q.1 + a q.2 + b q.2 + c q -
        energy (riesz s) tbp) p :=
    (((((ha hx).comp p contDiffAt_fst).add ((hb p.1).comp p contDiffAt_fst)).add
      ((ha hy).comp p contDiffAt_snd)).add ((hb p.2).comp p contDiffAt_snd)).add hc
      |>.sub contDiffAt_const
  apply h.congr_of_eventuallyEq
  filter_upwards [continuous_fst.continuousAt.eventually (lt_mem_nhds hx),
    continuous_snd.continuousAt.eventually (lt_mem_nhds hy)] with q hqx hqy
  change 0 < q.1 at hqx
  change 0 < q.2 at hqy
  rw [spatialTheta, theta, Tasks.G4.Task_G4_1.proof.axis_formula _ _ _ hqx hqy hs]
  unfold a b c otherPairEnergy
  ring

private theorem spatialAlong {s t : ℝ} (hs : 0 < s) {g : ℝ → ℝ × ℝ} {v w : ℝ × ℝ}
    (hg : HasDerivAt g v t) (hx : 0 < (g t).1) (hy : 0 < (g t).2) :
    HasDerivAt (fun u => fderiv ℝ (spatialTheta s) (g u) w)
      (fderiv ℝ (fderiv ℝ (spatialTheta s)) (g t) v w) t := by
  have hd := ((spatialTheta_smooth hs hx hy).fderiv_right (m := 1) (by norm_num))
    |>.differentiableAt (by norm_num)
  simpa [Function.comp_def] using
    (hd.hasFDerivAt.comp_hasDerivAt t hg).clm_apply (hasDerivAt_const t w)

private theorem spatialFirst {s t : ℝ} (hs : 0 < s) {g : ℝ → ℝ × ℝ} {v : ℝ × ℝ}
    (hg : HasDerivAt g v t) (hx : 0 < (g t).1) (hy : 0 < (g t).2) :
    deriv (fun u => spatialTheta s (g u)) t = fderiv ℝ (spatialTheta s) (g t) v :=
  (((spatialTheta_smooth hs hx hy).differentiableAt (by norm_num)).hasFDerivAt
    |>.comp_hasDerivAt t hg).deriv

private theorem axisX {s x y : ℝ} (hs : 0 < s) (hx : 0 < x) (hy : 0 < y) :
    deriv (fun v => theta s v y) x = fderiv ℝ (spatialTheta s) (x,y) (1,0) :=
  spatialFirst (g := fun u => (u, y)) hs ((hasDerivAt_id x).prodMk (hasDerivAt_const x y)) hx hy

private theorem axisY {s x y : ℝ} (hs : 0 < s) (hx : 0 < x) (hy : 0 < y) :
    deriv (fun v => theta s x v) y = fderiv ℝ (spatialTheta s) (x,y) (0,1) :=
  spatialFirst (g := fun u => (x, u)) hs ((hasDerivAt_const y x).prodMk (hasDerivAt_id y)) hx hy

/-- The second derivative along the diagonal in terms of the three derivatives in C31. -/
theorem C31_diagonal_deriv {s t : ℝ} (hs : 0 < s) (ht : 0 < t) :
    deriv (deriv (difference s)) t = thetaXX s t t + 2 * thetaXY s t t + thetaYY s t t := by
  let H := fderiv ℝ (fderiv ℝ (spatialTheta s)) (t,t)
  have hxx : thetaXX s t t = H (1,0) (1,0) := by
    have he : (fun u => deriv (fun v => theta s v t) u) =ᶠ[𝓝 t]
        (fun u => fderiv ℝ (spatialTheta s) (u,t) (1,0)) :=
      (lt_mem_nhds ht).mono fun _ hu => axisX hs hu ht
    exact he.deriv_eq.trans
      (spatialAlong (w := (1,0)) hs ((hasDerivAt_id t).prodMk (hasDerivAt_const t t)) ht ht).deriv
  have hyy : thetaYY s t t = H (0,1) (0,1) := by
    have he : (fun u => deriv (fun v => theta s t v) u) =ᶠ[𝓝 t]
        (fun u => fderiv ℝ (spatialTheta s) (t,u) (0,1)) :=
      (lt_mem_nhds ht).mono fun _ hu => axisY hs ht hu
    exact he.deriv_eq.trans
      (spatialAlong (w := (0,1)) hs ((hasDerivAt_const t t).prodMk (hasDerivAt_id t)) ht ht).deriv
  have hyx : thetaXY s t t = H (0,1) (1,0) := by
    have he : (fun u => deriv (fun v => theta s v u) t) =ᶠ[𝓝 t]
        (fun u => fderiv ℝ (spatialTheta s) (t,u) (1,0)) :=
      (lt_mem_nhds ht).mono fun _ hu => axisX hs ht hu
    exact he.deriv_eq.trans
      (spatialAlong (w := (1,0)) hs ((hasDerivAt_const t t).prodMk (hasDerivAt_id t)) ht ht).deriv
  have he : deriv (difference s) =ᶠ[𝓝 t]
      (fun u => fderiv ℝ (spatialTheta s) (u,u) (1,1)) :=
    (lt_mem_nhds ht).mono fun u hu =>
      spatialFirst (g := fun v => (v,v)) hs ((hasDerivAt_id u).prodMk (hasDerivAt_id u)) hu hu
  have hdiag := he.deriv_eq.trans
    (spatialAlong (w := (1,1)) hs ((hasDerivAt_id t).prodMk (hasDerivAt_id t)) ht ht).deriv
  rw [hdiag, hxx, hyy, hyx]
  change H (1,1) (1,1) = _
  have hv : ((1,1) : ℝ × ℝ) = (1,0) + (0,1) := by ext <;> norm_num
  have hsym : H (1,0) (0,1) = H (0,1) (1,0) :=
    (spatialTheta_smooth (p := (t,t)) hs ht ht).isSymmSndFDerivAt (by simp) (1,0) (0,1)
  rw [hv]
  simp only [map_add, add_apply, hsym]
  ring

private theorem continuousAt_diagonal_difference {s t : ℝ} (hs : 0 < s) (ht : 0 < t) :
    ContinuousAt (difference s) t := by
  change ContinuousAt (fun u : ℝ => spatialTheta s (u,u)) t
  have hpair : ContinuousAt (fun u : ℝ => (u,u)) t := continuousAt_id.prodMk continuousAt_id
  have hF : ContinuousAt (spatialTheta s) (t,t) := (spatialTheta_smooth hs ht ht).continuousAt
  exact ContinuousAt.comp' (f := fun u : ℝ => (u,u)) (g := spatialTheta s) hF hpair

/-- The full exponent interval of the strict convexity argument following C31. -/
theorem C31_diagonal_strictConvex {s : ℝ} (hs : s ∈ Icc (13 : ℝ) 16) :
    StrictConvexOn ℝ criticalInterval (difference s) := by
  have hs0 : 0 < s := by linarith [hs.1]
  have hpos {t : ℝ} (ht : t ∈ criticalInterval) : 0 < t := by linarith [ht.1]
  refine strictConvexOn_of_deriv2_pos' (convex_Icc _ _)
    (fun t ht => (continuousAt_diagonal_difference hs0 (hpos ht)).continuousWithinAt) ?_
  intro t ht
  have ht' : t ∈ criticalInterval := ht
  have hb : t ∈ broadInterval :=
    ⟨(by norm_num : (43 : ℝ) / 64 ≤ 55 / 64).trans ht'.1,
      ht'.2.trans (by norm_num : (56 : ℝ) / 64 ≤ 1)⟩
  have h := lemma77 hs hb hb
  change 0 < deriv (deriv (difference s)) t
  rw [C31_diagonal_deriv hs0 (hpos ht')]
  linarith only [h.1, h.2.1, h.2.2]

/-- The minimum asserted after C31 exists and is unique on the entire exponent interval. -/
theorem C31_diagonal_unique_minimum {s : ℝ} (hs : s ∈ Icc (13 : ℝ) 16) :
    ∃! t : ℝ, t ∈ criticalInterval ∧ IsMinOn (difference s) criticalInterval t := by
  have hs0 : 0 < s := by linarith [hs.1]
  have hcontinuous : ContinuousOn (difference s) criticalInterval := by
    intro t ht
    have ht0 : 0 < t := by linarith [ht.1]
    exact (continuousAt_diagonal_difference hs0 ht0).continuousWithinAt
  obtain ⟨t, ht, hminimum⟩ := isCompact_Icc.exists_isMinOn
    ⟨55/64, by norm_num [criticalInterval]⟩ hcontinuous
  exact ⟨t, ⟨ht, hminimum⟩, fun u hu =>
    (C31_diagonal_strictConvex hs).eq_of_isMinOn hu.2 hminimum hu.1 ht⟩

/-- Critical III from Critical II using the paper's C31 convexity argument. -/
theorem criticalIII_from_C31 (h : CriticalII) : CriticalIII := by
  apply Tasks.G4.Task_G4_6.proof
  · intro s hs
    exact C31_diagonal_strictConvex ⟨(by norm_num : (13 : ℝ) ≤ 15).trans hs.1,
      hs.2.trans (by norm_num [sPlus])⟩
  · intro t ht
    have hb : t ∈ broadInterval :=
      ⟨(by norm_num : (43 : ℝ) / 64 ≤ 55 / 64).trans ht.1,
        ht.2.trans (by norm_num : (56 : ℝ) / 64 ≤ 1)⟩
    exact sub_pos.mpr ((h t hb t hb).1 15 (by norm_num))

/-- The three conclusions of Theorem 3.10 on the diagonal interval. -/
theorem theorem310 (critical : Theorem39) :
    ∃ sStar ∈ Ioo (15 : ℝ) sPlus,
      (∀ s ∈ Ico 15 sStar, ∀ t ∈ criticalInterval, 0 < difference s t) ∧
      (∃ t ∈ criticalInterval, ∀ s ∈ Ioc sStar sPlus, difference s t < 0) ∧
      (∀ s ∈ Ioc 15 sPlus, ∃! t : ℝ, t ∈ criticalInterval ∧
        ∀ u ∈ criticalInterval, diagonalEnergy s t ≤ diagonalEnergy s u) := by
  obtain ⟨sStar, hs, tMin, hmin, _, _, _, hbelow, habove⟩ :=
    criticalIII_from_C31 (criticalII_iff.mpr critical)
  refine ⟨sStar, hs, hbelow, ⟨tMin sStar, (hmin sStar ⟨hs.1.le, hs.2.le⟩).1, habove⟩, ?_⟩
  intro s hs'
  obtain ⟨hm, hcompare⟩ := hmin s ⟨hs'.1.le, hs'.2⟩
  refine ⟨tMin s, ⟨hm, fun u hu => (sub_le_sub_iff_right _).mp (hcompare u hu).1⟩, ?_⟩
  rintro t ⟨ht, hu⟩
  have rev : difference s t ≤ difference s (tMin s) := sub_le_sub_right (hu _ hm) _
  exact (hcompare t ht).2.mp ((hcompare t ht).1.antisymm rev)

end FivePointEnergy.PaperV4
