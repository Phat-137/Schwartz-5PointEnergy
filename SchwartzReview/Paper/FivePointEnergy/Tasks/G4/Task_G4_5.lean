module

public import FivePointEnergy.Tasks.G4.Task_G4_5_Core
public import FivePointEnergy.Tasks.G4.Task_G4_5_Data
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-! With `u = s/2`, the negative of the parameter derivative times `2 * 2^u`
is an increasing function of `t` on the critical rectangle. Six enclosures prove
its sign at the left endpoint. Three more bound its spatial derivative. -/

noncomputable section

namespace FivePointEnergy.Tasks.G4.Task_G4_5

open FivePointEnergy FivePointEnergy.Contracts FivePointEnergy.TaskStatements.G4
open FivePointEnergy.Tasks.G4.Task_G4_1 Data

public abbrev left : ℝ := 55/64
public abbrev right : ℝ := 56/64
public abbrev Exponents := Set.Icc (15/2 : ℝ) (7705/1024)

@[expose] public def weight (u q : ℝ) := (2*q)^u * (-Real.log q)
@[expose] public def sensitivity (u q : ℝ) := (2*q)^(u-1) * (u * (-Real.log q) - 1)
@[expose] public def excess (u t : ℝ) := 2 * weight u (oppositeBase t) + 4 * weight u (poleBase t) +
  4 * weight u (2*oppositeBase t) - 6 * weight u (1/2) - 3 * weight u (1/3) - weight u (1/4)

public theorem box_sound {b : Box} {m n : ℤ} {q v : ℝ}
    (hc : b.check m n = true) (hq : q ∈ Set.Icc (b.qLo : ℝ) b.qHi)
    (hv : v ∈ Set.Icc ((m : ℝ)/2) ((n : ℝ)/1024)) :
    (2*q)^v ∈ Set.Icc (b.powLo : ℝ) b.powHi ∧
    -Real.log q ∈ Set.Icc (b.logLo : ℝ) b.logHi ∧ 0 ≤ (b.powLo : ℝ) ∧ 0 ≤ (b.logLo : ℝ) := by
  simp only [Box.check, Bool.and_eq_true, decide_eq_true_eq] at hc
  obtain ⟨⟨hp, hl⟩, hn⟩ := hc
  have h := logRectangleCheck_sound hl hq
  push_cast at h
  refine ⟨rpowRectangleCheck_sound hp ?_ hv, ⟨by linarith [h.2], by linarith [h.1]⟩,
    by exact_mod_cast hn.1, by exact_mod_cast hn.2⟩
  push_cast
  exact ⟨by linarith [hq.1], by linarith [hq.2]⟩

private theorem weight_bounds {u q : ℝ} (hu : u ∈ Exponents) (k : Fin 6)
    (hq : q ∈ Set.Icc ((atLeft k).qLo : ℝ) (atLeft k).qHi) :
    weight u q ∈ Set.Icc ((atLeft k).powLo * (atLeft k).logLo : ℝ)
      ((atLeft k).powHi * (atLeft k).logHi) := by
  obtain ⟨hp, hl, hp0, hl0⟩ := box_sound (values_checked k) hq (v := u) (by norm_num; exact hu)
  exact ⟨mul_le_mul hp.1 hl.1 hl0 (hp0.trans hp.1),
    mul_le_mul hp.2 hl.2 (hl0.trans hl.1) ((hp0.trans hp.1).trans hp.2)⟩

public theorem at_left_bounds {u : ℝ} (hu : u ∈ Exponents) :
    3/80 < excess u left ∧ excess u left < 1 := by
  have bounds (k : Fin 6) := weight_bounds hu k (q := base k left) (by
    fin_cases k <;> norm_num [base, atLeft, oppositeBase, poleBase, left, Set.mem_Icc])
  have a := bounds 0
  have b := bounds 1
  have c := bounds 2
  have d := bounds 3
  have e := bounds 4
  have f := bounds 5
  norm_num [atLeft, base] at a b c d e f
  unfold excess
  constructor
  · linarith only [a.1, b.1, c.1, d.2, e.2, f.2]
  · linarith only [a.2, b.2, c.2, d.1, e.1, f.1]

public theorem at_left {u : ℝ} (hu : u ∈ Exponents) : 3/80 < excess u left :=
  (at_left_bounds hu).1

private theorem sensitivity_bounds {u q : ℝ} (hu : u ∈ Exponents) (k : Fin 3)
    (hq : q ∈ Set.Icc ((onInterval k).qLo : ℝ) (onInterval k).qHi) :
    sensitivity u q ∈ Set.Icc
      ((onInterval k).powLo * ((15/2) * (onInterval k).logLo - 1) : ℝ)
      ((onInterval k).powHi * ((7705/1024) * (onInterval k).logHi - 1)) := by
  have hv : u-1 ∈ Set.Icc ((13 : ℤ)/ (2 : ℝ)) ((6681 : ℤ)/ (1024 : ℝ)) :=
    ⟨by linarith [hu.1], by linarith [hu.2]⟩
  obtain ⟨hp, hl, hp0, hl0⟩ := box_sound (slopes_checked k) hq hv
  have u0 : 0 ≤ u := by linarith [hu.1]
  have lo := mul_le_mul hu.1 hl.1 hl0 u0
  have hi := mul_le_mul hu.2 hl.2 (hl0.trans hl.1) (by norm_num)
  have pos : 0 ≤ (15/2 : ℝ) * (onInterval k).logLo - 1 := by
    fin_cases k <;> norm_num [onInterval]
  exact ⟨mul_le_mul hp.1 (sub_le_sub_right lo 1) pos (hp0.trans hp.1),
    mul_le_mul hp.2 (sub_le_sub_right hi 1) (pos.trans (sub_le_sub_right lo 1))
      ((hp0.trans hp.1).trans hp.2)⟩

@[expose] public def oppositeSlope (t : ℝ) := (t - 1/t^3)/8

public theorem hasDerivAt_opposite {t : ℝ} (ht : 0 < t) :
    HasDerivAt oppositeBase (oppositeSlope t) t := by
  have h := (hasDerivAt_id t).pow 2
  convert ((h.const_add 1).pow 2).div (h.const_mul 16) (by dsimp; positivity) using 1
  · rfl
  · dsimp [id, oppositeSlope]
    field_simp
    ring

public theorem hasDerivAt_pole (t : ℝ) : HasDerivAt poleBase (t/2) t := by
  convert (((hasDerivAt_id t).pow 2).const_add 1).div_const 4 using 1
  · rfl
  · dsimp [id]
    ring

private theorem hasDerivAt_weight (u : ℝ) {q : ℝ} (hq : 0 < q) :
    HasDerivAt (weight u) (2 * sensitivity u q) q := by
  have hq₂ : 0 < 2*q := by positivity
  have hp := ((hasDerivAt_id q).const_mul 2).rpow_const (p := u) (Or.inl hq₂.ne')
  have hl := (Real.hasDerivAt_log hq.ne').neg
  convert hp.mul hl using 1
  · rfl
  · dsimp [id, sensitivity]
    rw [Real.rpow_sub_one hq₂.ne']
    field_simp
    ring

@[expose] public def excessSlope (u t : ℝ) := 4 * sensitivity u (oppositeBase t) * oppositeSlope t +
  8 * sensitivity u (poleBase t) * (t/2) + 16 * sensitivity u (2*oppositeBase t) * oppositeSlope t

public theorem hasDerivAt_excess (u : ℝ) {t : ℝ} (ht : 0 < t) :
    HasDerivAt (excess u) (excessSlope u t) t := by
  have ha := hasDerivAt_opposite ht
  have a := (hasDerivAt_weight u (oppositeBase_pos ht)).comp t ha
  have b := (hasDerivAt_weight u (poleBase_pos t)).comp t (hasDerivAt_pole t)
  have c := (hasDerivAt_weight u (mul_pos (by norm_num : (0:ℝ)<2) (oppositeBase_pos ht))).comp t
    (ha.const_mul 2)
  convert (((((a.const_mul 2).add (b.const_mul 4)).add (c.const_mul 4)).sub_const
    (6 * weight u (1/2))).sub_const (3 * weight u (1/3))).sub_const (weight u (1/4)) using 1
  · rfl
  · unfold excessSlope
    ring

/-- The pole term dominates the two terms with negative base derivative. -/
public theorem slope_lower {u t : ℝ} (hu : u ∈ Exponents) (ht : t ∈ criticalInterval) :
    6/25 < excessSlope u t := by
  have ht0 : 0 < t := by linarith [ht.1]
  have ht1 : t ≤ 1 := by linarith [ht.2]
  have ha := oppositeBase_antitone ht0 ht.2 (by norm_num : right ≤ 1)
  have hA := oppositeBase_antitone (by norm_num : 0 < left) ht.1 ht1
  have hb := poleBase_mono (by norm_num : 0 < left) ht.1
  have hB := poleBase_mono ht0 ht.2
  have a := sensitivity_bounds hu 0 (q := oppositeBase t) (by
    norm_num [onInterval, oppositeBase, left, right] at ha hA ⊢; exact ⟨ha,hA⟩)
  have b := sensitivity_bounds hu 1 (q := poleBase t) (by
    norm_num [onInterval, poleBase, left, right] at hb hB ⊢; exact ⟨hb,hB⟩)
  have c := sensitivity_bounds hu 2 (q := 2*oppositeBase t) (by
    norm_num [onInterval, oppositeBase, left, right] at ha hA ⊢
    constructor <;> linarith)
  norm_num [onInterval, Set.mem_Icc] at a b c
  have hd : -(89531/1000000 : ℝ) ≤ oppositeSlope t := by
    have hc : left ^ 3 ≤ t ^ 3 := pow_le_pow_left₀ (by norm_num) ht.1 3
    have hi := one_div_le_one_div_of_le (by norm_num : 0 < left^3) hc
    unfold oppositeSlope
    rw [one_div]
    norm_num [left] at hi
    linarith [ht.1]
  have A : -(1194/10000 * (89531/1000000) : ℝ) ≤ sensitivity u (oppositeBase t) * oppositeSlope t := by
    nlinarith only [mul_nonneg (show 0 ≤ sensitivity u (oppositeBase t) by linarith [a.1])
      (show 0 ≤ oppositeSlope t + 89531/1000000 by linarith), a.2]
  have C : -(47391/10000 * (89531/1000000) : ℝ) ≤ sensitivity u (2*oppositeBase t) * oppositeSlope t := by
    nlinarith only [mul_nonneg (show 0 ≤ sensitivity u (2*oppositeBase t) by linarith [c.1])
      (show 0 ≤ oppositeSlope t + 89531/1000000 by linarith), c.2]
  have B : (20576/10000 : ℝ) * (left/2) ≤ sensitivity u (poleBase t) * (t/2) := by
    apply mul_le_mul (by linarith [b.1]) (by linarith [ht.1]) (by norm_num)
    linarith [b.1]
  unfold excessSlope
  linarith only [A,B,C]

public theorem proof : FivePointEnergy.TaskStatements.G4.G4_5 := by
  intro s hs t ht
  have hu : s/2 ∈ Exponents := ⟨by linarith [hs.1], by unfold sPlus at *; linarith [hs.2]⟩
  have diff (x : ℝ) (hx : x ∈ criticalInterval) := hasDerivAt_excess (s/2) (by linarith [hx.1] : 0 < x)
  have mono : MonotoneOn (excess (s/2)) criticalInterval := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
    · exact fun x hx => (diff x hx).continuousAt.continuousWithinAt
    · exact fun x hx => (diff x (interior_subset hx)).differentiableAt.differentiableWithinAt
    · intro x hx
      rw [(diff x (interior_subset hx)).deriv]
      exact le_trans (by norm_num) (slope_lower hu (interior_subset hx)).le
  have pos := (at_left hu).trans_le (mono (by norm_num [criticalInterval, left]) ht ht.1)
  have ht0 : 0 < t := by linarith [ht.1]
  rw [deriv_difference (by linarith [hs.1]) ht0]
  have identity : excess (s/2) t = -((2:ℝ)^(s/2)) *
      ∑ k : Fin 6, coeff k * base k t ^ (s/2) * Real.log (base k t) := by
    have distribute (k : Fin 6) :
        coeff k * weight (s/2) (base k t) = -(2:ℝ)^(s/2) *
          (coeff k * base k t ^ (s/2) * Real.log (base k t)) := by
      rw [weight, Real.mul_rpow (by norm_num) (base_pos k ht0).le]
      ring
    rw [Finset.mul_sum]
    simp_rw [← distribute]
    rw [Fin.sum_univ_six]
    simp [excess, coeff, base]
    ring
  rw [identity] at pos
  have := neg_of_mul_pos_right (lt_trans (by norm_num) pos)
    (neg_nonpos.mpr (Real.rpow_nonneg (by norm_num) _))
  linarith

end FivePointEnergy.Tasks.G4.Task_G4_5
