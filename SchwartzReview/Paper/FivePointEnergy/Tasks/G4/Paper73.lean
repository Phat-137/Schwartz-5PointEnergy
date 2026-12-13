module

public import FivePointEnergy.Tasks.G4.Task_G4_5
import FivePointEnergy.PaperV4.CriticalC4
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-! Schwartz v4 §7.3 with corrected constants. -/

noncomputable section

namespace FivePointEnergy.Tasks.G4.Paper73

open FivePointEnergy FivePointEnergy.Contracts FivePointEnergy.TaskStatements.G4
open FivePointEnergy.Tasks.G4.Task_G4_5
open FivePointEnergy.Tasks.G4.Task_G4_5.Data
open FivePointEnergy.Tasks.G4.Task_G4_1
open FivePointEnergy.PaperV4

@[expose] public def ds (s t : ℝ) : ℝ := deriv (fun r => difference r t) s

private theorem spatialBox {t : ℝ} (ht : t ∈ criticalInterval) (k : Fin 3) :
    base (Fin.castLE (by decide : 3 ≤ 6) k) t ∈
      Set.Icc ((onInterval k).qLo : ℝ) (onInterval k).qHi := by
  have ht0 : 0 < t := by linarith [ht.1]
  have ht1 : t ≤ 1 := by linarith [ht.2]
  have ha := oppositeBase_antitone ht0 ht.2 (by norm_num : (56/64 : ℝ) ≤ 1)
  have hA := oppositeBase_antitone (by norm_num : (0 : ℝ) < 55/64) ht.1 ht1
  have hb := poleBase_mono (by norm_num : (0 : ℝ) < 55/64) ht.1
  have hB := poleBase_mono ht0 ht.2
  norm_num [oppositeBase, poleBase] at ha hA hb hB
  fin_cases k <;> norm_num [base, onInterval, Fin.castLE, Set.mem_Icc]
  · exact ⟨ha,hA⟩
  · exact ⟨hb,hB⟩
  · unfold oppositeBase; constructor <;> linarith

private theorem spatialBounds {s t : ℝ} (hs : s/2 ∈ Exponents)
    (ht : t ∈ criticalInterval) (k : Fin 3) :
    let q := base (Fin.castLE (by decide : 3 ≤ 6) k) t
    (2*q)^(s/2-1) ∈ Set.Icc ((onInterval k).powLo : ℝ) (onInterval k).powHi ∧
    -Real.log q ∈ Set.Icc ((onInterval k).logLo : ℝ) (onInterval k).logHi ∧
    0 ≤ ((onInterval k).powLo : ℝ) ∧ 0 ≤ ((onInterval k).logLo : ℝ) := by
  dsimp only
  exact box_sound (slopes_checked k) (spatialBox ht k)
    ⟨by norm_num; linarith [hs.1], by norm_num; linarith [hs.2]⟩

private theorem ds_excess {s t : ℝ} (hs : 0 < s) (ht : 0 < t) :
    -(2 * (2 : ℝ) ^ (s/2)) * ds s t = excess (s/2) t := by
  have row (k : Fin 6) :
      coeff k * weight (s/2) (base k t) = -(2:ℝ)^(s/2) *
          (coeff k * base k t ^ (s/2) * Real.log (base k t)) := by
    rw [weight, Real.mul_rpow (by norm_num) (base_pos k ht).le]
    ring
  have sum : excess (s/2) t = ∑ k : Fin 6, coeff k * weight (s/2) (base k t) := by
    rw [Fin.sum_univ_six]
    simp [excess, coeff, base]
    ring
  rw [sum, ds, deriv_difference hs ht]
  simp_rw [row]
  rw [← Finset.mul_sum]
  ring

private theorem ds_eq {s t : ℝ} (hs : 0 < s) (ht : 0 < t) :
    ds s t = (-1 / (2 * (2 : ℝ) ^ (s/2))) * excess (s/2) t := by
  have hn : 2 * (2 : ℝ) ^ (s/2) ≠ 0 := by positivity
  field_simp
  linarith [ds_excess hs ht]

private def sensitivityDeriv (u q : ℝ) :=
  2 * (2*q)^(u-2) * ((u-1)*(u * (-Real.log q) - 1) - u)

private theorem hasDerivAt_sensitivity (u : ℝ) {q : ℝ} (hq : 0 < q) :
    HasDerivAt (sensitivity u) (sensitivityDeriv u q) q := by
  have hq₂ : 0 < 2*q := by positivity
  have hp := ((hasDerivAt_id q).const_mul 2).rpow_const (p := u-1) (Or.inl hq₂.ne')
  have hl := (((Real.hasDerivAt_log hq.ne').neg).const_mul u).sub_const 1
  convert hp.mul hl using 1
  · rfl
  · dsimp [id, sensitivityDeriv]
    have hpw : (2*q)^(u-1) = (2*q)^(u-2)*(2*q) := by
      rw [show u-1 = u-2+1 by ring, Real.rpow_add_one hq₂.ne']
    rw [show u - 1 - 1 = u - 2 by ring, hpw]
    field_simp
    ring

private def oppositeCurv (t : ℝ) := (1 + 3/t^4)/8

private theorem hasDerivAt_oppositeSlope {t : ℝ} (ht : 0 < t) :
    HasDerivAt oppositeSlope (oppositeCurv t) t := by
  have hh : t ^ 3 ≠ 0 := by positivity
  convert ((hasDerivAt_id t).sub (((hasDerivAt_id t).pow 3).inv hh)).div_const 8 using 1
  · funext x
    simp [oppositeSlope, one_div, id]
  · dsimp [id, oppositeCurv]
    field_simp
    ring

private def curvatureTerm (u q d e : ℝ) :=
  sensitivityDeriv u q * d^2 + sensitivity u q * e

private theorem hasDerivAt_curvatureTerm (u : ℝ) {q d : ℝ → ℝ} {t e : ℝ}
    (hq : 0 < q t) (hbase : HasDerivAt q (d t) t) (hd : HasDerivAt d e t) :
    HasDerivAt (fun x => sensitivity u (q x) * d x) (curvatureTerm u (q t) (d t) e) t := by
  convert ((hasDerivAt_sensitivity u hq).comp t hbase).mul hd using 1
  · rfl
  · simp only [curvatureTerm, Function.comp_apply]
    ring

private def excessCurv (t : ℝ) :=
  4 * curvatureTerm (15/2) (oppositeBase t) (oppositeSlope t) (oppositeCurv t) +
  8 * curvatureTerm (15/2) (poleBase t) (t/2) (1/2) +
  8 * curvatureTerm (15/2) (2*oppositeBase t) (2*oppositeSlope t) (2*oppositeCurv t)

private theorem hasDerivAt_excessSlope {t : ℝ} (ht : 0 < t) :
    HasDerivAt (excessSlope (15/2)) (excessCurv t) t := by
  have a := hasDerivAt_curvatureTerm (15/2) (oppositeBase_pos ht)
    (hasDerivAt_opposite ht) (hasDerivAt_oppositeSlope ht)
  have b := hasDerivAt_curvatureTerm (15/2) (poleBase_pos t)
    (hasDerivAt_pole (t := t)) ((hasDerivAt_id t).div_const 2)
  have c := hasDerivAt_curvatureTerm (15/2) (q:=fun x => 2*oppositeBase x)
    (d:=fun x => 2*oppositeSlope x)
    (mul_pos (by norm_num : (0:ℝ)<2) (oppositeBase_pos ht))
    ((hasDerivAt_opposite ht).const_mul 2) ((hasDerivAt_oppositeSlope ht).const_mul 2)
  convert ((a.const_mul 4).add (b.const_mul 8)).add (c.const_mul 8) using 1
  · funext x
    simp only [excessSlope, Pi.add_apply, id_eq]
    ring
  · rfl

private def factor15 : ℝ := -1 / (2 * (2:ℝ) ^ (15/2:ℝ))

private theorem spatial_deriv {t : ℝ} (ht : 0 < t) :
    HasDerivAt (ds 15) (factor15 * excessSlope (15/2) t) t := by
  apply ((hasDerivAt_excess (15/2) ht).const_mul factor15).congr_of_eventuallyEq
  filter_upwards [Ioi_mem_nhds ht] with r hr
  exact ds_eq (by norm_num) hr

private theorem spatial_second {t : ℝ} (ht : 0 < t) :
    HasDerivAt (deriv (ds 15)) (factor15 * excessCurv t) t := by
  apply ((hasDerivAt_excessSlope ht).const_mul factor15).congr_of_eventuallyEq
  filter_upwards [Ioi_mem_nhds ht] with r hr
  exact (spatial_deriv hr).deriv

private def mixedBracket (q d e : ℝ) :=
  (14+195/4*Real.log q)*d^2 + q*(1+15/2*Real.log q)*e

private theorem curvatureTerm_normalized {q d e : ℝ} (hq : 0 < q) :
    curvatureTerm (15/2) q d e = -2*(2*q)^(11/2:ℝ)*mixedBracket q d e := by
  have h : (2*q)^(13/2:ℝ) = (2*q)^(11/2:ℝ)*(2*q) := by
    rw [show (13/2:ℝ) = 11/2+1 by norm_num, Real.rpow_add_one (by positivity : 2*q ≠ 0)]
  unfold curvatureTerm sensitivityDeriv sensitivity mixedBracket
  rw [show (15/2-2:ℝ) = 11/2 by norm_num, show (15/2-1:ℝ) = 13/2 by norm_num,h]
  ring

private theorem c4PoleBracket (t : ℝ) :
    16*mixedBracket (poleBase t) (t/2) (1/2) = -c4BetaStar t := by
  have h : Real.log (poleBase t) = Real.log (1+t^2)-2*Real.log 2 := by
    unfold poleBase
    rw [Real.log_div (by positivity : (1+t^2:ℝ) ≠ 0) (by norm_num),
      show (4:ℝ) = 2^2 by norm_num, Real.log_pow]
    simp
  unfold mixedBracket c4BetaStar
  rw [h]
  unfold poleBase
  ring

private theorem c4OppositeBracket {t : ℝ} (ht : 0 < t) (scale : ℝ) :
    t^6*16^2 * mixedBracket (scale*oppositeBase t) (scale*oppositeSlope t) (scale*oppositeCurv t) =
      -2*scale^2*(1+t^2)^2*
        (-31+56*t^2-29*t^4+15*c4P t*Real.log (scale*oppositeBase t)) := by
  unfold mixedBracket
  generalize hlog : Real.log (scale*oppositeBase t) = L
  unfold oppositeBase oppositeSlope oppositeCurv c4P
  field_simp
  ring

private theorem c4OppositeBase_eq {t : ℝ} (ht : 0 < t) :
    oppositeBase t = c4Q t / 16 := by
  unfold oppositeBase c4Q
  field_simp
  ring

private theorem c4OppositeSign {t : ℝ} (ht : t ∈ criticalInterval) :
    mixedBracket (oppositeBase t) (oppositeSlope t) (oppositeCurv t) < 0 ∧
    mixedBracket (2*oppositeBase t) (2*oppositeSlope t) (2*oppositeCurv t) < 0 := by
  have ht0 : 0 < t := by linarith [ht.1]
  have hq : 0 < c4Q t := by unfold c4Q; positivity
  have ha := c4OppositeBracket ht0 1
  have hc := c4OppositeBracket ht0 2
  simp only [one_mul, one_pow, mul_one] at ha
  have hla : Real.log (oppositeBase t) = Real.log (c4Q t)-4*Real.log 2 := by
    rw [c4OppositeBase_eq ht0, Real.log_div hq.ne' (by norm_num),
      show (16:ℝ) = 2^4 by norm_num, Real.log_pow]
    simp
  have hlc : Real.log (2*oppositeBase t) = Real.log (c4Q t)-3*Real.log 2 := by
    rw [c4OppositeBase_eq ht0, show 2*(c4Q t/16) = c4Q t/8 by ring,
      Real.log_div hq.ne' (by norm_num), show (8:ℝ) = 2^3 by norm_num, Real.log_pow]
    simp
  have hA : -31+56*t^2-29*t^4+15*c4P t*Real.log (oppositeBase t) = c4AlphaStar t := by
    rw [hla]
    unfold c4AlphaStar c4GammaStar c4P
    ring
  have hC : -31+56*t^2-29*t^4+15*c4P t*Real.log (2*oppositeBase t) = c4GammaStar t := by
    rw [hlc]
    unfold c4GammaStar c4P
    ring
  rw [hA] at ha
  rw [hC] at hc
  have ha' : -2*(1+t^2)^2*c4AlphaStar t < 0 :=
    mul_neg_of_neg_of_pos (by
      exact mul_neg_of_neg_of_pos (by norm_num) (by positivity)) (C4_alphaStar_pos ht)
  have hc' : -2*(2:ℝ)^2*(1+t^2)^2*c4GammaStar t < 0 :=
    mul_neg_of_neg_of_pos (by
      exact mul_neg_of_neg_of_pos (by norm_num) (by positivity)) (C4_gammaStar_pos ht)
  exact ⟨neg_of_mul_neg_right (ha ▸ ha') (by positivity),
    neg_of_mul_neg_right (hc ▸ hc') (by positivity)⟩

private theorem curv_pos {t : ℝ} (ht : t ∈ criticalInterval) : 0 < excessCurv t := by
  have ht0 : 0 < t := by linarith [ht.1]
  have hb : mixedBracket (poleBase t) (t/2) (1/2) < 0 := by
    linarith only [c4PoleBracket t, C4_betaStar_pos ht]
  obtain ⟨ha,hc⟩ := c4OppositeSign ht
  have sign {q d e : ℝ} (hq : 0 < q) (h : mixedBracket q d e < 0) :
      0 < curvatureTerm (15/2) q d e := by
    rw [curvatureTerm_normalized hq]
    exact mul_pos_of_neg_of_neg (mul_neg_of_neg_of_pos (by norm_num) (by positivity)) h
  have ha := sign (oppositeBase_pos ht0) ha
  have hb := sign (poleBase_pos t) hb
  have hc := sign (mul_pos (by norm_num : (0:ℝ)<2) (oppositeBase_pos ht0)) hc
  unfold excessCurv
  linarith only [ha,hb,hc]

/-- Lemma 7.8, the spatial second derivative of the exponent derivative at s = 15. -/
public theorem lemma7_8 {t : ℝ} (ht : t ∈ criticalInterval) :
    deriv (deriv (ds 15)) t < 0 := by
  rw [(spatial_second (by linarith [ht.1])).deriv]
  exact mul_neg_of_neg_of_pos (by unfold factor15; exact div_neg_of_neg_of_pos (by norm_num) (by positivity)) (curv_pos ht)

private theorem expDerivative {s t : ℝ} (hs : 0 < s) (ht : 0 < t) :
    HasDerivAt (fun r => ds r t)
      ((1/4:ℝ) * ∑ k : Fin 6, coeff k * base k t ^ (s/2) * (-Real.log (base k t))^2) s := by
  have hterm (k : Fin 6) := (((hasDerivAt_rpow_half (s:=s) (base_pos k ht)).const_mul
    (coeff k)).mul_const (Real.log (base k t))).const_mul (1/2:ℝ)
  have hsum := HasDerivAt.fun_sum (u:=Finset.univ) (fun k _ => hterm k)
  have heq : (fun r => ds r t) =ᶠ[nhds s]
      (fun r => ∑ k : Fin 6, (1/2:ℝ) * (coeff k * base k t^(r/2) * Real.log (base k t))) := by
    filter_upwards [Ioi_mem_nhds hs] with r hr
    rw [ds, deriv_difference hr ht, Finset.mul_sum]
  have hsum' := hsum.congr_of_eventuallyEq heq
  convert hsum' using 1
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  ring

/-- The six signed intervals for 4 · 2^(s/2) · Θss sum to a subinterval
of [-0.05828, 0.21833]. Keep the dyadic bound 1/4 for the final estimate. -/
private theorem normMass {s t : ℝ} (hs : s/2 ∈ Exponents) (ht : t ∈ criticalInterval) :
    |∑ k : Fin 6, coeff k * (2 * base k t)^(s/2) * (-Real.log (base k t))^2| ≤ 1/4 := by
  have square {v a b : ℝ} (h : v ∈ Set.Icc a b) (h0 : 0 ≤ a) :
      v^2 ∈ Set.Icc (a^2) (b^2) :=
    ⟨pow_le_pow_left₀ h0 h.1 2, pow_le_pow_left₀ (h0.trans h.1) h.2 2⟩
  have prod {x y a b c d : ℝ} (hx : x ∈ Set.Icc a b) (hy : y ∈ Set.Icc c d)
      (ha : 0 ≤ a) (hc : 0 ≤ c) : x*y ∈ Set.Icc (a*c) (b*d) :=
    ⟨mul_le_mul hx.1 hy.1 hc (ha.trans hx.1),
      mul_le_mul hx.2 hy.2 (hc.trans hy.1) (ha.trans (hx.1.trans hx.2))⟩
  have bounds (k : Fin 3) :
      let q := base (Fin.castLE (by decide : 3 ≤ 6) k) t
      (2*q)^(s/2) * (-Real.log q)^2 ∈
        Set.Icc ((2*(onInterval k).qLo : ℝ)*(onInterval k).powLo*(onInterval k).logLo^2)
          ((2*(onInterval k).qHi : ℝ)*(onInterval k).powHi*(onInterval k).logHi^2) := by
    dsimp only
    let q := base (Fin.castLE (by decide : 3 ≤ 6) k) t
    have hq : 0 < q := base_pos _ (by linarith [ht.1])
    have hbox := spatialBox ht k
    have hlo : 0 ≤ ((onInterval k).qLo : ℝ) := by fin_cases k <;> norm_num [onInterval]
    have hmul : 2*q ∈ Set.Icc (2*(onInterval k).qLo : ℝ) (2*(onInterval k).qHi : ℝ) :=
      ⟨by linarith [hbox.1], by linarith [hbox.2]⟩
    have hk := spatialBounds hs ht k
    have he : (2*q)^(s/2) = (2*q)*(2*q)^(s/2-1) := by
      rw [Real.rpow_sub_one (by positivity : 2*q ≠ 0)]
      field_simp
    change (2*q)^(s/2) * (-Real.log q)^2 ∈ _
    rw [he]
    exact prod (prod hmul hk.1 (by positivity) hk.2.2.1) (square hk.2.1 hk.2.2.2)
      (mul_nonneg (mul_nonneg (by norm_num) hlo) hk.2.2.1) (sq_nonneg _)
  have rest (k : Fin 6) (hq : base k t ∈ Set.Icc ((atLeft k).qLo : ℝ) (atLeft k).qHi) :=
    let h := box_sound (values_checked k) hq (v := s/2) (by norm_num; exact hs)
    prod h.1 (square h.2.1 h.2.2.2) h.2.2.1 (sq_nonneg _)
  have a := bounds 0; have b := bounds 1; have c := bounds 2
  have d := rest 3 (by norm_num [atLeft, base, Set.mem_Icc])
  have e := rest 4 (by norm_num [atLeft, base, Set.mem_Icc])
  have f := rest 5 (by norm_num [atLeft, base, Set.mem_Icc])
  rw [Fin.sum_univ_six, abs_le]
  have A := a.1; have A' := a.2; have B := b.1; have B' := b.2; have C := c.1; have C' := c.2
  have D := d.1; have D' := d.2; have E := e.1; have E' := e.2; have F := f.1; have F' := f.2
  norm_num [atLeft, onInterval, Fin.castLE, base, coeff] at A A' B B' C C' D D' E E' F F' ⊢
  constructor <;> linarith

/-- On the diagonal Ψ₈♯, the factor 1/(4 · 2^(s/2)) is at most 1/512.
Together with normMass this gives 2⁻¹¹ for 15 ≤ s ≤ 15₊. -/
public theorem secondBound {s t : ℝ} (hs : s ∈ Set.Icc 15 sPlus) (ht : t ∈ criticalInterval) :
    |deriv (fun r => ds r t) s| ≤ 1/2048 := by
  have hu : s/2 ∈ Exponents := ⟨by linarith [hs.1], by unfold sPlus at *; linarith [hs.2]⟩
  have ht0 : 0 < t := by linarith [ht.1]
  have hp : (128 : ℝ) ≤ (2 : ℝ) ^ (s/2) := by
    have h := Real.rpow_le_rpow_of_exponent_le (show (1:ℝ) ≤ 2 by norm_num)
      (show (7:ℝ) ≤ s/2 by linarith [hs.1])
    norm_num [show (7:ℝ) = (7:ℕ) by norm_num, Real.rpow_natCast] at h
    exact h
  have hid : (2:ℝ)^(s/2) *
      (∑ k : Fin 6, coeff k * base k t ^ (s/2) * (-Real.log (base k t))^2) =
      ∑ k : Fin 6, coeff k * (2 * base k t)^(s/2) * (-Real.log (base k t))^2 := by
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [Real.mul_rpow (by norm_num) (base_pos k ht0).le]
    ring
  have h := normMass hu ht
  rw [← hid, abs_mul, abs_of_pos (by positivity)] at h
  rw [(expDerivative (by linarith [hs.1]) ht0).deriv, abs_mul,
    abs_of_nonneg (by norm_num : (0:ℝ) ≤ 1/4)]
  nlinarith only [h, mul_nonneg (sub_nonneg.mpr hp)
    (abs_nonneg (∑ k : Fin 6, coeff k * base k t ^ (s/2) * (-Real.log (base k t))^2))]

/-- Use the margin 2⁻¹⁵ from the 2016 proof, here at the v4 base point s = 15. -/
public theorem left_bound : ds 15 (55/64) < -1/32768 := by
  have h := at_left (u:=15/2) (by norm_num [Exponents])
  have hscale : (2:ℝ)^(15/2:ℝ) < 187 := by
    have he : ((2:ℝ)^(15/2:ℝ))^2 = 32768 := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (by norm_num : (0:ℝ)≤2)]
      norm_num [show (15:ℝ) = (15:ℕ) by norm_num, Real.rpow_natCast]
    nlinarith [Real.rpow_nonneg (by norm_num : (0:ℝ)≤2) (15/2:ℝ)]
  have hi := ds_excess (s:=15) (t:=55/64) (by norm_num) (by norm_num)
  change 3/80 < excess (15/2) (55/64) at h
  by_contra! hf
  nlinarith only [hi, h, hscale,
    mul_nonneg (Real.rpow_nonneg (by norm_num : (0:ℝ) ≤ 2) (15/2:ℝ))
      (sub_nonneg.mpr hf)]

/-- The proposed upper bound in v4 equation (99) fails even at its stated endpoint. -/
public theorem left_gt_printed_bound : -(1 / 128 : ℝ) < ds 15 (55 / 64) := by
  have hupper := (at_left_bounds (u := 15 / 2) (by norm_num [Exponents])).2
  have hpow : (128 : ℝ) ≤ (2 : ℝ) ^ (15 / 2 : ℝ) := by
    have h := Real.rpow_le_rpow_of_exponent_le (x := (2 : ℝ))
      (by norm_num) (show (7 : ℝ) ≤ 15 / 2 by norm_num)
    rw [show (7 : ℝ) = (7 : ℕ) by norm_num, Real.rpow_natCast] at h
    norm_num at h
    exact h
  have hid := ds_excess (s := 15) (t := 55 / 64) (by norm_num) (by norm_num)
  by_contra! hbad
  have hmul := mul_le_mul_of_nonpos_left hbad (show -(2 * (2 : ℝ) ^ (15 / 2 : ℝ)) ≤ 0 by
    linarith)
  linarith only [hpow, hmul, hid, hupper]

/-- V4 equation (101) with the corrected margin 2⁻¹⁵. -/
public theorem firstOnSpatial {t : ℝ} (ht : t ∈ criticalInterval) :
    ds 15 t < -1/32768 := by
  have diff (x : ℝ) (hx : x ∈ criticalInterval) := spatial_deriv (by linarith [hx.1] : 0 < x)
  have diff₂ (x : ℝ) (hx : x ∈ criticalInterval) := spatial_second (by linarith [hx.1] : 0 < x)
  have mono : AntitoneOn (deriv (ds 15)) criticalInterval := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _)
    · exact fun x hx => (diff₂ x hx).continuousAt.continuousWithinAt
    · exact fun x hx => (diff₂ x (interior_subset hx)).differentiableAt.differentiableWithinAt
    · exact fun x hx => (lemma7_8 (interior_subset hx)).le
  have hleft : (55/64 : ℝ) ∈ criticalInterval := by norm_num [criticalInterval]
  have neg : deriv (ds 15) (55/64) < 0 := by
    rw [(diff _ hleft).deriv]
    exact mul_neg_of_neg_of_pos (by unfold factor15; exact div_neg_of_neg_of_pos (by norm_num) (by positivity))
      ((by norm_num : (0:ℝ) < 6/25).trans (slope_lower (by norm_num [Exponents]) hleft))
  have drop : AntitoneOn (ds 15) criticalInterval := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _)
    · exact fun x hx => (diff x hx).continuousAt.continuousWithinAt
    · exact fun x hx => (diff x (interior_subset hx)).differentiableAt.differentiableWithinAt
    · intro x hx
      exact ((mono hleft (interior_subset hx) (interior_subset hx).1).trans_lt neg).le
  exact (drop hleft ht ht.1).trans_lt left_bound

/-- Lemma 7.9 with a corrected left-end constant and exponent remainder. -/
public theorem lemma7_9 : G4_5 := by
  intro s hs t ht
  change ds s t < 0
  have ht0 : 0 < t := by linarith [ht.1]
  have hcont (x : ℝ) (hx : x ∈ Set.Icc (15:ℝ) sPlus) :
      HasDerivAt (fun r => ds r t)
        ((1/4:ℝ) * ∑ k : Fin 6, coeff k * base k t ^ (x/2) * (-Real.log (base k t))^2) x :=
    expDerivative (by linarith [hx.1]) ht0
  have hlin (x : ℝ) : HasDerivAt (fun y : ℝ => y / 2048) (1/2048) x :=
    (hasDerivAt_id x).div_const 2048
  have anti : AntitoneOn (fun s => ds s t - s/2048) (Set.Icc 15 sPlus) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _)
    · intro x hx
      exact ((hcont x hx).sub (hlin x)).continuousAt.continuousWithinAt
    · intro x hx
      exact ((hcont x (interior_subset hx)).sub (hlin x)).differentiableAt.differentiableWithinAt
    · intro x hx
      have h := hcont x (interior_subset hx)
      have hd : HasDerivAt (fun r => ds r t - r/2048)
          ((1/4:ℝ) * ∑ k : Fin 6, coeff k * base k t ^ (x/2) *
            (-Real.log (base k t))^2 - 1/2048) x := h.sub (hlin x)
      rw [hd.deriv]
      have hbound := (abs_le.mp (secondBound (interior_subset hx) ht)).2
      rw [h.deriv] at hbound
      linarith
  have h0 : (15:ℝ) ∈ Set.Icc 15 sPlus := by norm_num [sPlus]
  have h := anti h0 hs hs.1
  have hl := firstOnSpatial ht
  -- (25 / 512) · 2⁻¹¹ = 25 / 2²⁰ < 32 / 2²⁰ = 2⁻¹⁵.
  unfold sPlus at hs
  linarith [hs.2]

#print axioms lemma7_8
#print axioms lemma7_9

end FivePointEnergy.Tasks.G4.Paper73

