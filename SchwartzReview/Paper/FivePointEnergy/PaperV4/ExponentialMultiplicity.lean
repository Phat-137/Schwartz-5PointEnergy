module

public import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.LocalExtr.Rolle
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

@[expose] public section

namespace FivePointEnergy.PaperV4

open Set Real Filter
open scoped BigOperators Topology

private theorem hasDerivAt_exp_rate (k x : ℝ) :
    HasDerivAt (fun t => exp (k * t)) (k * exp (k * x)) x := by
  convert ((hasDerivAt_id x).const_mul k).exp using 1 <;> simp [id, mul_comm]

private theorem exp_rate_mul (k l x : ℝ) :
    exp (k * x) * exp (l * x) = exp ((k + l) * x) := by
  rw [← exp_add, add_mul]

private theorem rootBetween {f : ℝ → ℝ} (hf : Continuous f)
    {a b : ℝ} (hab : a < b) (ha : f a < 0) (hb : 0 < f b) :
    ∃ x ∈ Ioo a b, f x = 0 := by
  obtain ⟨x, hx, hzero⟩ := intermediate_value_Icc hab.le hf.continuousOn ⟨ha.le, hb.le⟩
  refine ⟨x, ⟨lt_of_le_of_ne hx.1 ?_, lt_of_le_of_ne hx.2 ?_⟩, hzero⟩
  · rintro rfl
    exact ha.ne hzero
  · rintro rfl
    exact hb.ne' hzero

private theorem rootBetween' {f : ℝ → ℝ} (hf : Continuous f)
    {a b : ℝ} (hab : a < b) (ha : 0 < f a) (hb : f b < 0) :
    ∃ x ∈ Ioo a b, f x = 0 := by
  obtain ⟨x, hx, hz⟩ := rootBetween hf.neg hab (neg_neg_of_pos ha) (neg_pos.mpr hb)
  exact ⟨x, hx, neg_eq_zero.mp hz⟩

/-- The Rolle-theoretic root bounds for the normalized sign pattern
`+, -, -, +`. The two middle rates may coincide. -/
private theorem normalized_rootBounds (A B C D p q r : ℝ)
    (hB : 0 < B) (hC : 0 < C) (hp : 0 < p) (hpq : p ≤ q) (hqr : q < r)
    (f : ℝ → ℝ) (hf : ∀ s, f s = A - B * exp (p*s) - C * exp (q*s) + D * exp (r*s)) :
    (∀ ⦃x y z⦄, x < y → y < z → f x = 0 → f y = 0 → f z = 0 → False) ∧
    (∀ ⦃x y⦄, f x = 0 → deriv f x = 0 → f y = 0 → x = y) ∧
    (∀ ⦃x⦄, deriv f x = 0 → 0 < deriv (deriv f) x) := by
  have hq := hp.trans_le hpq
  have hpr := hpq.trans_lt hqr
  have hd (s : ℝ) : HasDerivAt f
      (-(B*p) * exp (p*s) - (C*q) * exp (q*s) + (D*r) * exp (r*s)) s := by
    rw [show f = _ from funext hf]
    convert ((((hasDerivAt_exp_rate p s).const_mul B).const_sub A).sub
      ((hasDerivAt_exp_rate q s).const_mul C)).add
      ((hasDerivAt_exp_rate r s).const_mul D) using 1
    ring
  have hdf : Differentiable ℝ f := fun s => (hd s).differentiableAt
  have hc : Continuous f := hdf.continuous
  let g (s : ℝ) := D*r - (B*p) * exp ((p-r)*s) - (C*q) * exp ((q-r)*s)
  have factor (s : ℝ) : deriv f s = exp (r*s) * g s := by
    rw [(hd s).deriv]
    dsimp [g]
    have ep := exp_rate_mul r (p-r) s
    have eq := exp_rate_mul r (q-r) s
    rw [show r+(p-r) = p by ring] at ep
    rw [show r+(q-r) = q by ring] at eq
    calc
      _ = -(B*p) * (exp (r*s) * exp ((p-r)*s)) -
          (C*q) * (exp (r*s) * exp ((q-r)*s)) + (D*r) * exp (r*s) := by rw [ep, eq]
      _ = _ := by ring
  let dg (s : ℝ) := (B*p*(r-p)) * exp ((p-r)*s) + (C*q*(r-q)) * exp ((q-r)*s)
  have hgd (s : ℝ) : HasDerivAt g (dg s) s := by
    dsimp [g, dg]
    convert (((hasDerivAt_exp_rate (p-r) s).const_mul (B*p)).const_sub (D*r)).sub
      ((hasDerivAt_exp_rate (q-r) s).const_mul (C*q)) using 1
    ring
  have hgd_pos (s : ℝ) : 0 < dg s := by
    dsimp [dg]
    have hp' := sub_pos.mpr hpr
    have hq' := sub_pos.mpr hqr
    positivity
  have hgmono : StrictMono g :=
    strictMono_of_deriv_pos (fun s => by rw [(hgd s).deriv]; exact hgd_pos s)
  have hd_zero {x : ℝ} (hx : deriv f x = 0) : g x = 0 := by
    rw [factor x] at hx
    exact (mul_eq_zero.mp hx).resolve_left (exp_pos _).ne'
  have hd_unique {x y : ℝ} (hx : deriv f x = 0) (hy : deriv f y = 0) : x = y :=
    hgmono.injective ((hd_zero hx).trans (hd_zero hy).symm)
  refine ⟨?_, ?_, ?_⟩
  · intro x y z hxy hyz hx hy hz
    obtain ⟨u, hu, hu'⟩ := exists_deriv_eq_zero hxy hc.continuousOn (hx.trans hy.symm)
    obtain ⟨v, hv, hv'⟩ := exists_deriv_eq_zero hyz hc.continuousOn (hy.trans hz.symm)
    exact (hu.2.trans hv.1).ne (hd_unique hu' hv')
  · intro x y hx hdx hy
    rcases lt_trichotomy x y with hlt | heq | hgt
    · obtain ⟨z, hz, hdz⟩ := exists_deriv_eq_zero hlt hc.continuousOn (hx.trans hy.symm)
      exact (hz.1.ne (hd_unique hdx hdz)).elim
    · exact heq
    · obtain ⟨z, hz, hdz⟩ := exists_deriv_eq_zero hgt hc.continuousOn (hy.trans hx.symm)
      exact (hz.2.ne (hd_unique hdz hdx)).elim
  · intro x hx
    have h := ((hasDerivAt_exp_rate r x).mul (hgd x)).deriv
    change deriv (fun t => exp (r*t) * g t) x = _ at h
    rw [show deriv f = _ from funext factor, h, hd_zero hx, mul_zero, zero_add]
    exact mul_pos (exp_pos _) (hgd_pos x)

/-- Descartes' bound of two real roots, counted with multiplicity, for B22's
four-term sign pattern. Each positive weight `m x` is bounded by the order
of vanishing at that root. The first two derivatives suffice to exclude
all multiplicities above two. -/
theorem B22_normalized_root_count (A B C D p q r : ℝ)
    (hB : 0 < B) (hC : 0 < C) (hp : 0 < p) (hpq : p ≤ q) (hqr : q < r)
    (f : ℝ → ℝ) (hf : ∀ s, f s = A - B * exp (p*s) - C * exp (q*s) + D * exp (r*s))
    (S : Finset ℝ) (m : ℝ → ℕ)
    (hroot : ∀ x ∈ S, f x = 0)
    (hdouble : ∀ x ∈ S, 2 ≤ m x → deriv f x = 0)
    (htriple : ∀ x ∈ S, 3 ≤ m x → deriv (deriv f) x = 0) :
    ∑ x ∈ S, m x ≤ 2 := by
  classical
  obtain ⟨three, double_unique, second_pos⟩ := normalized_rootBounds A B C D p q r hB hC hp hpq hqr f hf
  have hcap (x : ℝ) (hx : x ∈ S) : m x ≤ 2 := by
    by_contra! h
    exact (second_pos (hdouble x hx (by omega))).ne' (htriple x hx (by omega))
  by_cases h : ∃ x ∈ S, 2 ≤ m x
  · obtain ⟨x, hx, hm⟩ := h
    have eq : S = {x} := by
      ext y
      simp only [Finset.mem_singleton]
      exact ⟨fun hy => (double_unique (hroot x hx) (hdouble x hx hm) (hroot y hy)).symm,
        fun h => h ▸ hx⟩
    simpa [eq] using hcap x hx
  · have hcard : S.card ≤ 2 := by
      by_contra! h'
      rcases Finset.two_lt_card.mp h' with ⟨x, hx, y, hy, z, hz, hxy, hxz, hyz⟩
      have hx₀ := hroot x hx
      have hy₀ := hroot y hy
      have hz₀ := hroot z hz
      rcases lt_or_gt_of_ne hxy with hxy | hyx
      · rcases lt_or_gt_of_ne hyz with hyz | hzy
        · exact three hxy hyz hx₀ hy₀ hz₀
        · rcases lt_or_gt_of_ne hxz with hxz | hzx
          · exact three hxz hzy hx₀ hz₀ hy₀
          · exact three hzx hxy hz₀ hx₀ hy₀
      · rcases lt_or_gt_of_ne hxz with hxz | hzx
        · exact three hyx hxz hy₀ hx₀ hz₀
        · rcases lt_or_gt_of_ne hyz with hyz | hzy
          · exact three hyz hzx hy₀ hz₀ hx₀
          · exact three hzy hyx hz₀ hy₀ hx₀
    calc
      _ ≤ ∑ _x ∈ S, 1 := Finset.sum_le_sum fun x hx => by
        have hm : ¬2 ≤ m x := fun hx' => h ⟨x, hx, hx'⟩
        omega
      _ = S.card := by simp
      _ ≤ 2 := hcard

private theorem eventually_exp_rate_atBot {k : ℝ} (hk : 0 < k) :
    Tendsto (fun t : ℝ => exp (k*t)) atBot (𝓝 0) :=
  tendsto_exp_atBot.comp ((tendsto_const_mul_atBot_of_pos hk).mpr tendsto_id)

private theorem eventually_exp_rate_atTop {k : ℝ} (hk : k < 0) :
    Tendsto (fun t : ℝ => exp (k*t)) atTop (𝓝 0) :=
  tendsto_exp_atBot.comp ((tendsto_const_mul_atBot_of_neg hk).mpr tendsto_id)

/-- B22's original endpoint argument. A later nonpositive value would give
two roots to the right of 2, counted with multiplicity, in addition to the
root strictly to the left of -2. -/
theorem B22_normalized_via_roots (A B C D p q r : ℝ)
    (hA : 0 < A) (hB : 0 < B) (hC : 0 < C) (hD : 0 < D)
    (hp : 0 < p) (hpq : p ≤ q) (hqr : q < r)
    (f : ℝ → ℝ) (hf : ∀ s, f s = A - B * exp (p*s) - C * exp (q*s) + D * exp (r*s))
    (hm : f (-2) < 0) (h2 : 0 < f 2) :
    ∀ s ≥ 2, 0 < f s := by
  have hq := hp.trans_le hpq
  have hr := hq.trans hqr
  have hpr := hpq.trans_lt hqr
  have ef : f = _ := funext hf
  have hc : Continuous f := by rw [ef]; fun_prop
  have left : Tendsto f atBot (𝓝 A) := by
    rw [ef]
    simpa using (((tendsto_const_nhds.sub ((eventually_exp_rate_atBot hp).const_mul B)).sub
      ((eventually_exp_rate_atBot hq).const_mul C)).add ((eventually_exp_rate_atBot hr).const_mul D))
  have factor (x : ℝ) : exp (-r*x) * f x =
      A * exp (-r*x) - B * exp ((p-r)*x) - C * exp ((q-r)*x) + D := by
    have ep := exp_rate_mul (-r) p x
    have eq := exp_rate_mul (-r) q x
    have er := exp_rate_mul (-r) r x
    rw [show -r+p = p-r by ring] at ep
    rw [show -r+q = q-r by ring] at eq
    rw [neg_add_cancel, zero_mul, exp_zero] at er
    rw [hf x]
    calc
      _ = A * exp (-r*x) - B * (exp (-r*x) * exp (p*x)) -
          C * (exp (-r*x) * exp (q*x)) + D * (exp (-r*x) * exp (r*x)) := by ring
      _ = _ := by rw [ep, eq, er, mul_one]
  have right : Tendsto (fun x => exp (-r*x) * f x) atTop (𝓝 D) := by
    simp_rw [factor]
    simpa using (((eventually_exp_rate_atTop (neg_neg_of_pos hr)).const_mul A).sub
      ((eventually_exp_rate_atTop (sub_neg.mpr hpr)).const_mul B)).sub
        ((eventually_exp_rate_atTop (sub_neg.mpr hqr)).const_mul C) |>.add_const D
  obtain ⟨a, ha, ha'⟩ := ((eventually_lt_atBot (-2 : ℝ)).and (left.eventually
    (eventually_gt_nhds hA))).exists
  obtain ⟨x, hx, hx₀⟩ := rootBetween' hc ha ha' hm
  classical
  have count := B22_normalized_root_count A B C D p q r hB hC hp hpq hqr f hf
  intro s hs
  by_contra! hs'
  have hs₂ : 2 < s := lt_of_le_of_ne hs (fun h => (not_lt_of_ge (h ▸ hs')) h2)
  obtain ⟨t, ht, ht'⟩ := ((eventually_gt_atTop s).and (right.eventually
    (eventually_gt_nhds hD))).exists
  have ht₀ : 0 < f t := pos_of_mul_pos_right ht' (exp_pos _).le
  have hxs : x < s := hx.2.trans ((by norm_num : (-2 : ℝ) < 2).trans hs₂)
  by_cases hneg : ∃ u ∈ Ioo 2 t, f u < 0
  · obtain ⟨u, hu, hu₀⟩ := hneg
    obtain ⟨y, hy, hy₀⟩ := rootBetween' hc hu.1 h2 hu₀
    obtain ⟨z, hz, hz₀⟩ := rootBetween hc hu.2 hu₀ ht₀
    have hxy : x < y := hx.2.trans ((by norm_num : (-2 : ℝ) < 2).trans hy.1)
    have hyz : y < z := hy.2.trans hz.1
    have hroots : ∀ v ∈ ({x, y, z} : Finset ℝ), f v = 0 := by
      intro v hv
      simp only [Finset.mem_insert, Finset.mem_singleton] at hv
      rcases hv with rfl | rfl | rfl <;> assumption
    have hcount := count {x, y, z} (fun _ => 1) hroots (by simp) (by simp)
    simp [hxy.ne, hyz.ne, (hxy.trans hyz).ne] at hcount
  · have hs₀ : f s = 0 := le_antisymm hs' (le_of_not_gt (fun h => hneg ⟨s, ⟨hs₂, ht⟩, h⟩))
    have hm : IsLocalMin f s := by
      filter_upwards [Ioo_mem_nhds hs₂ ht] with u hu
      rw [hs₀]
      exact le_of_not_gt (fun h => hneg ⟨u, hu, h⟩)
    have hroots : ∀ v ∈ ({s, x} : Finset ℝ), f v = 0 := by
      intro v hv
      simp only [Finset.mem_insert, Finset.mem_singleton] at hv
      rcases hv with rfl | rfl <;> assumption
    let multiplicity (v : ℝ) := if v = s then 2 else 1
    have ht₂ (u : ℝ) (_ : u ∈ ({s, x} : Finset ℝ)) (hu : 2 ≤ multiplicity u) :
        deriv f u = 0 := by
      by_cases eq : u = s
      · subst u
        exact hm.deriv_eq_zero
      · simp [multiplicity, eq] at hu
    have ht₃ (u : ℝ) (_ : u ∈ ({s, x} : Finset ℝ)) (hu : 3 ≤ multiplicity u) :
        deriv (deriv f) u = 0 := by
      by_cases eq : u = s <;> simp [multiplicity, eq] at hu
    have hcount := count {s, x} multiplicity hroots ht₂ ht₃
    simp [multiplicity, hxs.ne, hxs.ne.symm] at hcount

end FivePointEnergy.PaperV4
