module

public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import FivePointEnergy.PaperV4.ExponentialMultiplicity
public import FivePointEnergy.Shared.ExponentialSignChanges
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

@[expose] public section

namespace FivePointEnergy.PaperV4

open Set Real
open scoped BigOperators

/-- Lemma 2.5 on the paper's domain of ordered bases in `(0, 1)`. A sequence
with `m + 1` increasing samples of alternating sign witnesses `m` sign changes. -/
theorem lemma25 {n m : ℕ} (r c : Fin (n + 1) → ℝ)
    (hr : ∀ i, r i ∈ Ioo 0 1) (horder : Monotone r) (hc : ∀ i, c i ≠ 0)
    (s : Fin (m + 1) → ℝ) (hs : StrictMono s)
    (halt : ∀ i : Fin m,
      (∑ j, c j * (r j) ^ (s i.castSucc)) * (∑ j, c j * (r j) ^ (s i.succ)) < 0) :
    m ≤ (List.ofFn c).signVariations :=
  exponentialSum_signChanges_le r c (fun i => (hr i).1) horder hc s hs halt

/-- The B22 four-term argument after dividing by the exponential
with the smallest rate. The middle rates may coincide. -/
theorem B22_normalized (A B C D p q r : ℝ)
    (hB : 0 < B) (hC : 0 < C) (hp : 0 < p) (hpq : p ≤ q) (hqr : q < r)
    (f : ℝ → ℝ) (hf : ∀ s, f s = A - B * exp (p*s) - C * exp (q*s) + D * exp (r*s))
    (hm : f (-2) < 0) (h2 : 0 < f 2) :
    ∀ s ≥ 2, 0 < f s := by
  have hq := hp.trans_le hpq
  have hpr := hpq.trans_lt hqr
  have diff (s : ℝ) : HasDerivAt f
      (-(B*p) * exp (p*s) - (C*q) * exp (q*s) + (D*r) * exp (r*s)) s := by
    have ex (k : ℝ) : HasDerivAt (fun x => exp (k*x)) (k * exp (k*s)) s := by
      convert ((hasDerivAt_id s).const_mul k).exp using 1 <;> simp [id, mul_comm]
    have eqf : f = fun x => A - B * exp (p*x) - C * exp (q*x) + D * exp (r*x) :=
      funext hf
    rw [eqf]
    convert ((((ex p).const_mul B).const_sub A).sub ((ex q).const_mul C)).add
      ((ex r).const_mul D) using 1 <;> ring
  have hder : Differentiable ℝ f := fun s => (diff s).differentiableAt
  obtain ⟨t, ht, hdt⟩ := exists_deriv_eq_slope f (by norm_num : (-2 : ℝ) < 2)
    hder.continuous.continuousOn hder.differentiableOn
  have hpos : 0 < deriv f t := by rw [hdt]; exact div_pos (by linarith) (by norm_num)
  let g (s : ℝ) := D*r - (B*p) * exp ((p-r)*s) - (C*q) * exp ((q-r)*s)
  have normalized (s : ℝ) : exp (-r*s) * deriv f s = g s := by
    rw [(diff s).deriv]
    dsimp [g]
    have eq (k : ℝ) : exp (-r*s) * exp (k*s) = exp ((k-r)*s) := by
      rw [← exp_add]
      congr 1
      ring
    calc
      _ = -(B*p) * (exp (-r*s) * exp (p*s)) -
          (C*q) * (exp (-r*s) * exp (q*s)) +
          (D*r) * (exp (-r*s) * exp (r*s)) := by ring
      _ = _ := by rw [eq p, eq q, eq r, sub_self, zero_mul, exp_zero]; ring
  have gmono : Monotone g := by
    intro x y hxy
    have h₁ := exp_le_exp.mpr (mul_le_mul_of_nonpos_left hxy (sub_nonpos.mpr hpr.le))
    have h₂ := exp_le_exp.mpr (mul_le_mul_of_nonpos_left hxy (sub_nonpos.mpr hqr.le))
    dsimp [g]
    linarith [mul_le_mul_of_nonneg_left h₁ (mul_nonneg hB.le hp.le),
      mul_le_mul_of_nonneg_left h₂ (mul_nonneg hC.le hq.le)]
  have hf' (s : ℝ) (hs : 2 ≤ s) : 0 < deriv f s := by
    have hgt : 0 < g t := by rw [← normalized]; positivity
    have hgs := hgt.trans_le (gmono (ht.2.le.trans hs))
    rw [← normalized] at hgs
    exact pos_of_mul_pos_right hgs (exp_pos _).le
  have mono : MonotoneOn f (Ici 2) :=
    monotoneOn_of_deriv_nonneg (convex_Ici 2) hder.continuous.continuousOn
      hder.differentiableOn fun s hs => (hf' s (interior_subset hs)).le
  intro s hs
  exact h2.trans_le (mono (le_refl 2) hs hs)

/-- B22's unnormalized four-term sum, with the ordering and two endpoint signs
supplied by the geometric and finite-parameter parts of that proof. -/
theorem B22_exponential_sum {a b c d : ℝ} (ha : 0 < a) (hab : a < b)
    (hbc : b ≤ c) (hcd : c < d)
    (hminus : a ^ (-2 : ℝ) - b ^ (-2 : ℝ) - c ^ (-2 : ℝ) + d ^ (-2 : ℝ) < 0)
    (hplus : 0 < a ^ (2 : ℝ) - b ^ (2 : ℝ) - c ^ (2 : ℝ) + d ^ (2 : ℝ)) :
    ∀ s : ℝ, 2 ≤ s → 0 < a ^ s - b ^ s - c ^ s + d ^ s := by
  have hb := ha.trans hab
  have hc := hb.trans_le hbc
  have hd := hc.trans hcd
  let p := log b - log a
  let q := log c - log a
  let r := log d - log a
  have hp : 0 < p := sub_pos.mpr (strictMonoOn_log ha hb hab)
  have hpq : p ≤ q := sub_le_sub_right (strictMonoOn_log.monotoneOn hb hc hbc) _
  have hqr : q < r := sub_lt_sub_right (strictMonoOn_log hc hd hcd) _
  let f (s : ℝ) := 1 - exp (p*s) - exp (q*s) + exp (r*s)
  have factor (s : ℝ) : a ^ s - b ^ s - c ^ s + d ^ s = a ^ s * f s := by
    have rate (x : ℝ) (hx : 0 < x) : a ^ s * exp ((log x - log a) * s) = x ^ s := by
      rw [rpow_def_of_pos ha, ← exp_add, rpow_def_of_pos hx]
      congr 1
      ring
    dsimp [f, p, q, r]
    rw [mul_add, mul_sub, mul_sub, mul_one, rate b hb, rate c hc, rate d hd]
  rw [factor] at hminus hplus
  have hminus' : f (-2) < 0 := by
    by_contra! h
    exact (not_lt_of_ge (mul_nonneg (rpow_nonneg ha.le _) h)) hminus
  have hplus' : 0 < f 2 := pos_of_mul_pos_right hplus (rpow_nonneg ha.le _)
  intro s hs
  rw [factor]
  exact mul_pos (rpow_pos_of_pos ha _) (B22_normalized_via_roots 1 1 1 1 p q r
    (by norm_num) (by norm_num) (by norm_num) (by norm_num)
    hp hpq hqr f (by intro; simp [f]) hminus' hplus' s hs)

end FivePointEnergy.PaperV4
