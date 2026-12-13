module

public import FivePointEnergy.PaperV4.Calculation
import FivePointEnergy.PaperV4.CriticalC21WPD
import FivePointEnergy.PaperV4.CriticalC3
public import FivePointEnergy.Tasks.G4.Task_G4_2
public import FivePointEnergy.TaskStatements.Numerics.G4
import FivePointEnergy.Tasks.G4.Task_G4_3.SpatialBounds
import FivePointEnergy.Tasks.G4.Task_G4_5_Core
import FivePointEnergy.Tasks.G4.SchwartzC1
import FivePointEnergy.Tasks.G4.Task_G4_7.Common
import FivePointEnergy.Tasks.G4.Task_G4_4.BoxSoundness
import FivePointEnergy.Tasks.G4.Task_G4_8
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Calculus.Deriv.MeanValue

@[expose] public section

namespace FivePointEnergy.PaperV4

open Contracts TaskStatements.G4
open Tasks.G4
open Task_G4_2 (hDiff)
open Task_G4_7.Common (criticalInterval_pos poleBase_lt_half crossBase_gt_half)
open Set
open scoped BigOperators

/-- Theorem 3.8, restricted to points off the diagonal. -/
theorem theorem38 (s : ℝ) (hs : s ∈ Icc 14 16) (x y : ℝ)
    (hx : x ∈ criticalInterval) (hy : y ∈ criticalInterval) (hne : x ≠ y) :
    diagonalEnergy s (diagonalMap x y) < axisEnergy s x y :=
  (Task_G4_2.proof s hs x hx y hy).2 hne

private theorem zeroBetween {f : ℝ → ℝ} (hf : Continuous f) {a b : ℝ} (hab : a < b)
    (ha : f a < 0) (hb : 0 < f b) : ∃ x ∈ Ioo a b, f x = 0 := by
  obtain ⟨x, hx, hzero⟩ := intermediate_value_Icc hab.le hf.continuousOn ⟨ha.le, hb.le⟩
  refine ⟨x, ⟨lt_of_le_of_ne hx.1 ?_, lt_of_le_of_ne hx.2 ?_⟩, hzero⟩
  · rintro rfl
    exact ha.ne hzero
  · rintro rfl
    exact hb.ne' hzero

/-- Lemma 7.1 (C1). Each base is the square of the inverse chord length. -/
theorem lemma71 {s x y : ℝ} (hs : 2 < s) (hx : x ∈ criticalInterval)
    (hy : y ∈ criticalInterval) :
    let z := diagonalMap x y
    2 * oppositeBase z ^ (s / 2) ≤ oppositeBase x ^ (s / 2) + oppositeBase y ^ (s / 2) ∧
      (2 * oppositeBase z ^ (s / 2) = oppositeBase x ^ (s / 2) + oppositeBase y ^ (s / 2) ↔ x = y) :=
  SchwartzC1.lemma7_1 hs hx hy

/-- Lemma 7.2 (C2), including the diagonal. -/
theorem lemma72 {s x y : ℝ} (hs : s ∈ Icc (14 : ℝ) 16)
    (hx : x ∈ criticalInterval) (hy : y ∈ criticalInterval) : 0 ≤ hDiff s x y := by
  by_cases hxy : x = y
  · subst y
    rw [hDiff, Task_G4_1.proof.diagonal_fixed x hx, sub_self]
  · exact Task_G4_2.hDiff_nonneg hx hy hxy hs.1 hs.2

private theorem lemma74_of_cross_lt {x y : ℝ} (hx : x ∈ criticalInterval)
    (hy : y ∈ criticalInterval)
    (hcross : crossBase x y < crossBase (diagonalMap x y) (diagonalMap x y)) :
    let z := diagonalMap x y
    Real.sqrt (poleBase x) < Real.sqrt (1 / 2) ∧
    Real.sqrt (poleBase y) < Real.sqrt (1 / 2) ∧
    Real.sqrt (poleBase z) < Real.sqrt (1 / 2) ∧
    Real.sqrt (1 / 2) < Real.sqrt (crossBase x y) ∧
    Real.sqrt (1 / 2) < Real.sqrt (crossBase z z) ∧
    Real.sqrt (crossBase x y) < Real.sqrt (crossBase z z) := by
  dsimp only
  have hz := Task_G4_1.diagonalMap_mem_criticalInterval hx hy
  exact ⟨Real.sqrt_lt_sqrt (Task_G4_1.poleBase_pos _).le (poleBase_lt_half hx),
    Real.sqrt_lt_sqrt (Task_G4_1.poleBase_pos _).le (poleBase_lt_half hy),
    Real.sqrt_lt_sqrt (Task_G4_1.poleBase_pos _).le (poleBase_lt_half hz),
    Real.sqrt_lt_sqrt (by norm_num) (crossBase_gt_half hx hy),
    Real.sqrt_lt_sqrt (by norm_num) (crossBase_gt_half hz hz),
    Real.sqrt_lt_sqrt (Task_G4_1.crossBase_pos (criticalInterval_pos hx)).le
      hcross⟩

/-- Lemma 7.4 (C22) off the diagonal, where the cross-length comparison is strict. -/
theorem lemma74 {x y : ℝ} (hx : x ∈ criticalInterval) (hy : y ∈ criticalInterval)
    (hne : x ≠ y) :
    let z := diagonalMap x y
    Real.sqrt (poleBase x) < Real.sqrt (1 / 2) ∧
    Real.sqrt (poleBase y) < Real.sqrt (1 / 2) ∧
    Real.sqrt (poleBase z) < Real.sqrt (1 / 2) ∧
    Real.sqrt (1 / 2) < Real.sqrt (crossBase x y) ∧
    Real.sqrt (1 / 2) < Real.sqrt (crossBase z z) ∧
    Real.sqrt (crossBase x y) < Real.sqrt (crossBase z z) :=
  lemma74_of_cross_lt hx hy (C22_cross_wpd hx hy hne)

/-- Lemma 7.4 in its original context, under the C2 contradiction hypothesis. -/
theorem lemma74_via_C21 {x y s₀ : ℝ} (hx : x ∈ criticalInterval) (hy : y ∈ criticalInterval)
    (hs₀ : s₀ ∈ Icc (14 : ℝ) 16) (hbad : hDiff s₀ x y < 0) :
    let z := diagonalMap x y
    Real.sqrt (poleBase x) < Real.sqrt (1 / 2) ∧
    Real.sqrt (poleBase y) < Real.sqrt (1 / 2) ∧
    Real.sqrt (poleBase z) < Real.sqrt (1 / 2) ∧
    Real.sqrt (1 / 2) < Real.sqrt (crossBase x y) ∧
    Real.sqrt (1 / 2) < Real.sqrt (crossBase z z) ∧
    Real.sqrt (crossBase x y) < Real.sqrt (crossBase z z) :=
  lemma74_of_cross_lt hx hy (Task_G4_2.C22_cross_lt_of_negative hx hy hs₀ hbad)

/-- Lemma 7.3 (C21), under the contradiction assumption of (92). -/
theorem lemma73 {x y s₀ : ℝ} (hx : x ∈ criticalInterval) (hy : y ∈ criticalInterval)
    (hs₀ : s₀ ∈ Icc (14 : ℝ) 16) (hbad : hDiff s₀ x y < 0) :
    (∃ s ∈ Ioo (2 : ℝ) 14, hDiff s x y = 0) ∧
    (∃ s ∈ Ioo 14 s₀, hDiff s x y = 0) ∧
    (∃ s ∈ Ioo s₀ 16, hDiff s x y = 0) := by
  have hxy : x ≠ y := by
    rintro rfl
    rw [hDiff, Task_G4_1.proof.diagonal_fixed x hx, sub_self] at hbad
    exact (lt_irrefl _ hbad)
  obtain ⟨h2, h14, h16⟩ := C21_energy_wpd hx hy hxy
  have h2 : hDiff 2 x y < 0 := sub_neg.mpr h2
  have h14 : 0 < hDiff 14 x y := sub_pos.mpr h14
  have h16 : 0 < hDiff 16 x y := sub_pos.mpr h16
  have hl : 14 < s₀ := lt_of_le_of_ne hs₀.1 (by rintro rfl; exact (not_lt_of_ge h14.le) hbad)
  have hr : s₀ < 16 := lt_of_le_of_ne hs₀.2 (by rintro rfl; exact (not_lt_of_ge h16.le) hbad)
  have hc : Continuous (fun s => hDiff s x y) := by
    have hc' (i : Fin 5) :
        Continuous (fun s : ℝ => Task_G4_2.coeffs i * Task_G4_2.bases x y i ^ s) :=
      continuous_const.mul (Real.continuous_const_rpow (Task_G4_2.bases_pos hx hy i).ne')
    simp_rw [← Task_G4_2.sum_eq, Fin.sum_univ_five]
    exact ((((hc' 0).add (hc' 1)).add (hc' 2)).add (hc' 3)).add (hc' 4)
  refine ⟨zeroBetween hc (by norm_num) h2 h14, ?_, zeroBetween hc hr hbad h16⟩
  obtain ⟨s, hs, heq⟩ := zeroBetween hc.neg hl (neg_neg_of_pos h14) (neg_pos.mpr hbad)
  exact ⟨s, hs, neg_eq_zero.mp heq⟩

/-- Exponent reduction for the spatial part of C3. In equation (101),
`A` is a squared first partial and `B` a nonnegative second partial. -/
theorem C3_rpow_second_antitone {a A B : ℝ} (ha : 0 < a) (ha' : a ≤ 3/5)
    (hA : 0 ≤ A) (hB : 0 ≤ B) :
    AntitoneOn (fun u : ℝ => u * (u - 1) * a ^ (u - 2) * A +
      u * a ^ (u - 1) * B) (Ici 6) := by
  let F (u : ℝ) := u * (u - 1) * a ^ (u - 2) * A + u * a ^ (u - 1) * B
  let dF (u : ℝ) := (2 * u - 1 + u * (u - 1) * Real.log a) * a ^ (u - 2) * A +
    (1 + u * Real.log a) * a ^ (u - 1) * B
  have hd (u : ℝ) : HasDerivAt F (dF u) u := by
    have h0 : HasDerivAt (fun u : ℝ => u) 1 u := hasDerivAt_id u
    have h1 := h0.sub_const 1
    have h2 := h0.sub_const 2
    have h := (((h0.mul h1).mul (h2.const_rpow ha)).mul_const A).add
      ((h0.mul (h1.const_rpow ha)).mul_const B)
    convert h using 1
    dsimp [dF]
    ring
  refine antitoneOn_of_deriv_nonpos (convex_Ici 6)
    (fun x _ => (hd x).continuousAt.continuousWithinAt)
    (fun x _ => (hd x).differentiableAt.differentiableWithinAt) ?_
  intro u hu
  have hu6 : 6 ≤ u := interior_subset hu
  have hlog : Real.log a ≤ -(2/5) := by linarith [Real.log_le_sub_one_of_pos ha]
  have hlin := mul_le_mul_of_nonneg_left hlog (show 0 ≤ u by linarith)
  have hquad := mul_le_mul_of_nonneg_left hlog (show 0 ≤ u * (u - 1) by
    exact mul_nonneg (by linarith) (by linarith))
  have hfirst : 2 * u - 1 + u * (u - 1) * Real.log a ≤ 0 := by
    nlinarith [sq_nonneg (u - 6)]
  have hsecond : 1 + u * Real.log a ≤ 0 := by linarith
  rw [(hd u).deriv]
  exact add_nonpos (mul_nonpos_of_nonpos_of_nonneg
    (mul_nonpos_of_nonpos_of_nonneg hfirst (Real.rpow_pos_of_pos ha _).le) hA)
    (mul_nonpos_of_nonpos_of_nonneg
      (mul_nonpos_of_nonpos_of_nonneg hsecond (Real.rpow_pos_of_pos ha _).le) hB)

open Task_G4_3.C31 (rpowSecond oppositeD crossDx crossDxx thetaXX_eq
  thetaYY_eq_thetaXX crossDxx_nonneg)
open Task_G4_3.SpatialBounds (opposite_bounds cross_bounds)

/-- The spatial derivative in C3 is antitone in the exponent from 12 onward. -/
theorem C3_thetaXX_antitone {x y : ℝ} (hx : x ∈ broadInterval)
    (hy : y ∈ broadInterval) : AntitoneOn (fun s => thetaXX s x y) (Ici 12) := by
  intro s hs t ht hst
  change (12 : ℝ) ≤ s at hs
  change (12 : ℝ) ≤ t at ht
  have hx0 := Task_G4_1.broadInterval_pos hx
  have hy0 := Task_G4_1.broadInterval_pos hy
  have hmono {q d e : ℝ} (hq : 0 < q) (hQ : q ≤ 3/5) (he : 0 ≤ e) :
      rpowSecond (t / 2) q d e ≤ rpowSecond (s / 2) q d e :=
    C3_rpow_second_antitone hq hQ (sq_nonneg d) he
      (mem_Ici.mpr (by linarith only [hs]))
      (mem_Ici.mpr (by linarith only [ht]))
      (by linarith)
  have hOpp := hmono (Task_G4_1.oppositeBase_pos hx0)
    ((opposite_bounds hx).1.trans (by norm_num)) (d := oppositeD x)
    (show 0 ≤ (3 + x ^ 4) / (8 * x ^ 4) by positivity)
  have hPole := hmono (Task_G4_1.poleBase_pos x)
    ((Task_G4_5.poleBase_mono hx0 hx.2).trans (by norm_num [poleBase]))
    (d := x / 2) (show 0 ≤ (1 / 2 : ℝ) by norm_num)
  have hCross := hmono (Task_G4_1.crossBase_pos (y := y) hx0)
    (cross_bounds hx hy).1 (d := crossDx x y) (crossDxx_nonneg hx hy)
  change thetaXX t x y ≤ thetaXX s x y
  rw [thetaXX_eq (by linarith only [ht]) hx0 hy0,
    thetaXX_eq (by linarith only [hs]) hx0 hy0]
  linarith only [hOpp, hPole, hCross]

/-- The endpoint bound of C3 from the polynomial in `LemmaC3.m`. -/
theorem C3_thetaXX_twelve {x y : ℝ} (hx : x ∈ broadInterval) (hy : y ∈ broadInterval) :
    thetaXX 12 x y ≤ 4 :=
  C3_thetaXX_twelve_wpd hx hy

/-- Lemma 7.5 (C3), using the exponent reduction for the spatial estimates. -/
theorem lemma75 {s x y : ℝ} (hs : s ∈ Icc (13 : ℝ) 16)
    (hx : x ∈ broadInterval) (hy : y ∈ broadInterval) :
    |thetaXX s x y| ≤ 4 ∧ |thetaYY s x y| ≤ 4 ∧ |thetaSS s x y| ≤ 1 / 64 := by
  have h12 : 12 ≤ s := by linarith [hs.1]
  have hxx (a b : ℝ) (ha : a ∈ broadInterval) (hb : b ∈ broadInterval) :
      thetaXX s a b ≤ 4 :=
    (C3_thetaXX_antitone ha hb (mem_Ici.mpr le_rfl) (mem_Ici.mpr h12) h12).trans
      (C3_thetaXX_twelve ha hb)
  rw [abs_of_pos (Task_G4_3.C31.thetaXX_pos hs hx hy),
    abs_of_pos (Task_G4_3.C31.thetaYY_pos hs hx hy),
    thetaYY_eq_thetaXX (by linarith) (Task_G4_1.broadInterval_pos hx)
      (Task_G4_1.broadInterval_pos hy)]
  exact ⟨hxx x y hx hy, hxx y x hy hx, Task_G4_8.proof s hs x hx y hy⟩

/-- The pointwise form of Lemma 7.6, before passing to the minima. -/
theorem lemma76_pointwise : vertexRemainder :=
  (Task_G4_4.BoxSoundness.proof Task_G4_1.proof (fun s hs x hx y hy =>
    let h := Task_G4_3.C31.proof s hs x hx y hy
    let hC3 := lemma75 hs hx hy
    ⟨h.1, h.2.1, h.2.2, hC3.1, hC3.2.1⟩) Task_G4_8.proof).remainder

/-- Lemma 7.6 in its minimum-value formulation. -/
theorem lemma76 (B : TaskStatements.Numerics.G4.ClosedBox) (hB : B.Admissible)
    (whole vertices : ℝ)
    (hWhole : IsLeast {v | ∃ s x y, B.Contains s x y ∧ theta s x y = v} whole)
    (hVertices : IsLeast {v | ∃ s ∈ ({B.sLower, B.sUpper} : Set ℝ),
      ∃ x ∈ ({B.xLower, B.xLower + B.side} : Set ℝ),
      ∃ y ∈ ({B.yLower, B.yLower + B.side} : Set ℝ), theta s x y = v} vertices) :
    vertices - ((B.sUpper - B.sLower) ^ 2 / 512 + B.side ^ 2) ≤ whole := by
  obtain ⟨s, x, y, ⟨hs, hx, hy⟩, rfl⟩ := hWhole.1
  obtain ⟨hs₀, hs₁, hss, hside, hx₀, hx₁, hy₀, hy₁⟩ := hB
  obtain ⟨sv, hsv, xv, hxv, yv, hyv, hle⟩ := lemma76_pointwise
    B.sLower B.sUpper B.xLower B.yLower B.side hs₀ hs₁ hss hside hx₀ hx₁ hy₀ hy₁
    s hs x hx y hy
  exact (sub_le_sub_right (hVertices.2 ⟨sv, hsv, xv, hxv, yv, hyv, rfl⟩) _).trans hle

/-- Lemma 7.7 (C31). -/
theorem lemma77 {s x y : ℝ} (hs : s ∈ Icc (13 : ℝ) 16)
    (hx : x ∈ broadInterval) (hy : y ∈ broadInterval) :
    0 < thetaXX s x y ∧ 0 < thetaYY s x y ∧ 0 < thetaXY s x y :=
  Task_G4_3.C31.proof s hs x hx y hy

/-- The Hessian chain rule in the proof following Lemma 7.7. The diagonal
contributes the two pure second derivatives and twice the mixed second derivative. -/
theorem diagonal_second_derivative {F : ℝ × ℝ → ℝ} (hF : ContDiff ℝ 2 F) (t : ℝ) :
    let H := fderiv ℝ (fderiv ℝ F) (t, t)
    iteratedDeriv 2 (fun u : ℝ => F (u, u)) t =
      H (1, 0) (1, 0) + 2 * H (1, 0) (0, 1) + H (0, 1) (0, 1) := by
  let L : ℝ →L[ℝ] ℝ × ℝ :=
    (ContinuousLinearMap.id ℝ ℝ).prod (ContinuousLinearMap.id ℝ ℝ)
  let H := fderiv ℝ (fderiv ℝ F) (t, t)
  change iteratedDeriv 2 (F ∘ L) t = H (1, 0) (1, 0) + 2 * H (1, 0) (0, 1) + H (0, 1) (0, 1)
  rw [iteratedDeriv_eq_iteratedFDeriv, L.iteratedFDeriv_comp_right hF t (by norm_num)]
  change iteratedFDeriv ℝ 2 F (t, t) (fun _ => (1, 1)) = _
  rw [iteratedFDeriv_two_apply]
  change H (1, 1) (1, 1) = _
  have hv : ((1, 1) : ℝ × ℝ) = (1, 0) + (0, 1) := by ext <;> norm_num
  have hsym : H (0, 1) (1, 0) = H (1, 0) (0, 1) :=
    (hF.contDiffAt.isSymmSndFDerivAt (by simp)) (0, 1) (1, 0)
  rw [hv]
  simp only [map_add, add_apply, hsym]
  ring

end FivePointEnergy.PaperV4
