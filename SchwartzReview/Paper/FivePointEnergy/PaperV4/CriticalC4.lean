module

public import FivePointEnergy.Geometry.Regions
public import FivePointEnergy.Shared.PowerLogBounds
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

@[expose] public section

namespace FivePointEnergy.PaperV4

noncomputable section

/-- The polynomial coefficient of the logarithm in the proof of C4. -/
def c4P (t : ℝ) : ℝ := -8 + 13*t^2 - 7*t^4

/-- The logarithm argument in the proof of C4. -/
def c4Q (t : ℝ) : ℝ := 2 + t^2 + 1/t^2

/-- The normalized factor `β*` in Lemma C4. -/
def c4BetaStar (t : ℝ) : ℝ :=
  (-2 + 30*Real.log 2) + t^2*(-58 + 420*Real.log 2) -
    15*(1+14*t^2)*Real.log (1+t^2)

/-- The normalized factor `γ*` in Lemma C4. -/
def c4GammaStar (t : ℝ) : ℝ :=
  (-31 + 360*Real.log 2) + t^2*(56 - 585*Real.log 2) +
    t^4*(-29 + 315*Real.log 2) + 15*c4P t*Real.log (c4Q t)

/-- The normalized factor `α*` in Lemma C4. -/
def c4AlphaStar (t : ℝ) : ℝ := c4GammaStar t - 15*Real.log 2*c4P t

private theorem logTwoBounds : (69/100:ℝ) ≤ Real.log 2 ∧ Real.log 2 ≤ 7/10 := by
  have h := logCheck_sound (x := 2) (n := 5) (lo := 69/100) (hi := 7/10) (by decide +kernel)
  norm_num at h
  exact h

theorem C4_betaStar_pos {t : ℝ} (ht : t ∈ criticalInterval) : 0 < c4BetaStar t := by
  have ht0 : 0 < t := by linarith [ht.1]
  have ht1 : t ≤ 1 := by linarith [ht.2]
  have hlog : Real.log (1+t^2) ≤ Real.log 2 := by
    apply Real.log_le_log (by positivity)
    nlinarith [mul_nonneg ht0.le (sub_nonneg.mpr ht1)]
  have h1 := mul_le_mul_of_nonneg_left logTwoBounds.1 (sq_nonneg t)
  have h2 := mul_le_mul_of_nonneg_left (hlog.trans logTwoBounds.2) (sq_nonneg t)
  unfold c4BetaStar
  nlinarith only [h1, h2, logTwoBounds.1, hlog.trans logTwoBounds.2, sq_nonneg t]

theorem C4_p_neg (t : ℝ) : c4P t < 0 := by
  unfold c4P
  nlinarith only [sq_nonneg (14*t^2-13)]

private theorem c4GammaAtLeft : 16 < c4GammaStar (55/64) := by
  have hq : 0 < c4Q (55/64) / 4 := by norm_num [c4Q]
  have hlog := Real.log_le_sub_one_of_pos hq
  rw [Real.log_div (by norm_num [c4Q]) (by norm_num), show (4:ℝ) = 2^2 by norm_num,
    Real.log_pow] at hlog
  unfold c4GammaStar
  norm_num [c4P, c4Q] at hlog ⊢
  linarith only [hlog, logTwoBounds.1]

private def c4P' (t : ℝ) : ℝ := 26*t-28*t^3
private def c4Q' (t : ℝ) : ℝ := 2*t-2/t^3

private theorem c4P_hasDerivAt (t : ℝ) : HasDerivAt c4P (c4P' t) t := by
  unfold c4P c4P'
  convert (((((hasDerivAt_id t).pow 2).const_mul 13).const_add (-8)).sub
    (((hasDerivAt_id t).pow 4).const_mul 7)) using 1
  · funext x
    simp [id, Pi.sub_apply]
  · simp [id]
    ring

private theorem c4Q_hasDerivAt {t : ℝ} (ht : 0 < t) : HasDerivAt c4Q (c4Q' t) t := by
  have hs : t^2 ≠ 0 := by positivity
  unfold c4Q c4Q'
  convert ((((hasDerivAt_id t).pow 2).const_add 2).add (((hasDerivAt_id t).pow 2).inv hs))
    using 1
  · funext x
    simp [id, one_div]
  · dsimp [id]
    field_simp
    ring

private theorem c4Gamma_hasDerivAt {t : ℝ} (ht : 0 < t) :
    HasDerivAt c4GammaStar
      (2*t*(56-585*Real.log 2) + 4*t^3*(-29+315*Real.log 2) +
        15*(c4P' t*Real.log (c4Q t)+c4P t*(c4Q' t/c4Q t))) t := by
  have hq : 0 < c4Q t := by unfold c4Q; positivity
  have hlog := (c4Q_hasDerivAt ht).log hq.ne'
  have h2 := ((hasDerivAt_id t).pow 2).mul_const (56-585*Real.log 2)
  have h4 := ((hasDerivAt_id t).pow 4).mul_const (-29+315*Real.log 2)
  have h := ((((h2.const_add (-31+360*Real.log 2)).add h4)).add
    (((c4P_hasDerivAt t).mul hlog).const_mul 15))
  convert h using 1
  · funext x
    simp [c4GammaStar, id]
    ring
  · simp [id]

private theorem c4Gamma_derivBound {t : ℝ} (ht : t ∈ criticalInterval) :
    -(2^10:ℝ) < deriv c4GammaStar t := by
  have ht0 : 0 < t := by linarith [ht.1]
  have ht1 : t ≤ 1 := by linarith [ht.2]
  have ht₂ : t^2 ≤ (56/64:ℝ)^2 := pow_le_pow_left₀ ht0.le ht.2 2
  have hP : 0 ≤ c4P' t := by
    unfold c4P'
    nlinarith only [mul_nonneg ht0.le (show 0 ≤ 26-28*t^2 by linarith only [ht₂])]
  have hQ : c4Q' t ≤ 0 := by
    unfold c4Q'
    have ht4 : t^4 ≤ (1:ℝ)^4 := pow_le_pow_left₀ ht0.le ht1 4
    apply sub_nonpos.mpr
    apply (le_div_iff₀ (by positivity : 0 < t^3)).2
    nlinarith only [ht4]
  have hQ1 : 1 ≤ c4Q t := by
    unfold c4Q
    linarith only [sq_nonneg t, (show 0 ≤ 1/t^2 by positivity)]
  have hprod := add_nonneg (mul_nonneg hP (Real.log_nonneg hQ1))
    (mul_nonneg_of_nonpos_of_nonpos (C4_p_neg t).le
      (div_nonpos_of_nonpos_of_nonneg hQ (by linarith only [hQ1])))
  have h4 : 0 ≤ 4*t^3*(-29+315*Real.log 2) :=
    mul_nonneg (by positivity) (by linarith only [logTwoBounds.1])
  have h2 : -(2^10:ℝ) < 2*t*(56-585*Real.log 2) := by
    have hlow := mul_le_mul_of_nonneg_left logTwoBounds.2 ht0.le
    have h := mul_le_mul_of_nonneg_right ht1 (show (0:ℝ) ≤ 707 by norm_num)
    nlinarith only [hlow,h]
  rw [(c4Gamma_hasDerivAt ht0).deriv]
  linarith only [hprod,h4,h2]

theorem C4_gammaStar_pos {t : ℝ} (ht : t ∈ criticalInterval) : 0 < c4GammaStar t := by
  let f (t : ℝ) := c4GammaStar t+2^10*t
  have hd (a : ℝ) (ha : a ∈ criticalInterval) :
      HasDerivAt f (deriv c4GammaStar a+2^10) a := by
    have ha0 : 0 < a := by linarith [ha.1]
    rw [(c4Gamma_hasDerivAt ha0).deriv]
    have hlin : HasDerivAt (fun x : ℝ => 2^10*x) (2^10) a := by
      simpa only [id, mul_one] using (hasDerivAt_id a).const_mul (2^10:ℝ)
    exact (c4Gamma_hasDerivAt ha0).add hlin
  have hm : MonotoneOn f criticalInterval := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc _ _)
    · exact fun a ha => (hd a ha).continuousAt.continuousWithinAt
    · exact fun a ha => (hd a (interior_subset ha)).differentiableAt.differentiableWithinAt
    · intro a ha
      rw [(hd a (interior_subset ha)).deriv]
      linarith only [c4Gamma_derivBound (interior_subset ha)]
  have hl : (55/64:ℝ) ∈ criticalInterval := by norm_num [criticalInterval]
  have h := hm hl ht ht.1
  dsimp only [f] at h
  linarith only [h, c4GammaAtLeft, ht.2]

theorem C4_alphaStar_pos {t : ℝ} (ht : t ∈ criticalInterval) : 0 < c4AlphaStar t := by
  unfold c4AlphaStar
  have h := mul_neg_of_pos_of_neg (show 0 < 15*Real.log (2:ℝ) by
    linarith only [logTwoBounds.1]) (C4_p_neg t)
  linarith only [h, C4_gammaStar_pos ht]

end

end FivePointEnergy.PaperV4
