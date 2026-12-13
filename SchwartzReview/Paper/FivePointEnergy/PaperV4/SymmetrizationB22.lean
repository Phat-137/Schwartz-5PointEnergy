module

public import FivePointEnergy.PaperV4.ExponentialSums
public import FivePointEnergy.Tasks.G3.SchwartzB22
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-! Schwartz v4, B22, using the four ordered inverse chord lengths. -/

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open Real Tasks.G3.SchwartzB22

private def threshold : ℝ := 1 / √3

private theorem threshold_pos : 0 < threshold := by unfold threshold; positivity

private theorem threshold_sq : threshold ^ 2 = 1 / 3 := by
  rw [threshold, div_pow, one_pow, sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)]

private theorem opposite_pos {a b : ℝ} (ha : 0 < a) (hb : 0 < b) : 0 < opposite a b := by
  unfold opposite
  positivity

private theorem north_pos (a : ℝ) : 0 < north a := by unfold north; positivity

private theorem opposite_below_north {a b : ℝ} (ha : threshold < a) (hb : threshold < b) :
    opposite a b < north a := by
  have ha₀ := threshold_pos.trans ha
  have hb₀ := threshold_pos.trans hb
  have hthreshold := threshold_pos.le
  have hac : threshold ^ 2 < a ^ 2 := by gcongr
  have hab : threshold ^ 2 < a*b := by rw [pow_two]; gcongr
  rw [threshold_sq] at hac hab
  have hnum : 1+b^2 < (a+b)^2 := by nlinarith
  unfold opposite north
  rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
  nlinarith [mul_pos (show 0 < 1+a^2 by positivity) (sub_pos.mpr hnum)]

private theorem opposite_decreases {a c b : ℝ} (hc : 0 < c) (hb : 0 < b)
    (hca : c < a) (ha : a < 1) (hb1 : b < 1) :
    opposite a b < opposite c b := by
  have ha₀ := hc.trans hca
  have hc1 := hca.trans ha
  have hbb : 0 < 1-b^2 := sub_pos.mpr (by nlinarith [mul_pos (sub_pos.mpr hb1) (show 0 < 1+b by positivity)])
  have hac : 0 < 1-a*c := by
    have h := mul_lt_mul_of_pos_right ha hc
    rw [one_mul] at h
    exact sub_pos.mpr (h.trans hc1)
  have h : 0 < (a-c)*((a+c)*(1-b^2)+2*b*(1-a*c)) := by positivity
  unfold opposite
  rw [div_lt_div_iff₀ (by positivity) (by positivity)]
  have hp : 0 < (4*(1+b^2))*((a-c)*((a+c)*(1-b^2)+2*b*(1-a*c))) :=
    mul_pos (by positivity) h
  nlinarith only [hp]

/-- Beyond the radii used in §6.4, the order of the opposite chords can reverse. -/
theorem B22_opposite_order_outside_radius_range : opposite 2 2 < opposite 3 2 := by
  norm_num [opposite]

private theorem negative_endpoint {a c b : ℝ}
    (hc : threshold < c) (hb : threshold < b) (hca : c < a) :
    (opposite a b)⁻¹ - (opposite c b)⁻¹ - (north c)⁻¹ + (north a)⁻¹ < 0 := by
  have ha := hc.trans hca
  have ha₀ := threshold_pos.trans ha
  have hb₀ := threshold_pos.trans hb
  have hc₀ := threshold_pos.trans hc
  have hthreshold := threshold_pos.le
  have hac : threshold ^ 2 < a*c := by rw [pow_two]; gcongr
  have hab : threshold ^ 2 < a*b := by rw [pow_two]; gcongr
  have hcb : threshold ^ 2 < c*b := by rw [pow_two]; gcongr
  rw [threshold_sq] at hac hab hcb
  have hneg : 1-a*c-b*(a+c) < 0 := by nlinarith
  have h : (opposite a b)⁻¹ - (opposite c b)⁻¹ - (north c)⁻¹ + (north a)⁻¹ =
      8*b*(a-c)*(1-a*c-b*(a+c))/((1+a^2)*(1+c^2)*(1+b^2)) := by
    unfold opposite north
    have ha' : 0 < 1+a^2 := by positivity
    have hb' : 0 < 1+b^2 := by positivity
    have hc' : 0 < 1+c^2 := by positivity
    have hab' : 0 < a+b := by positivity
    have hcb' : 0 < c+b := by positivity
    field_simp [ha'.ne', hb'.ne', hc'.ne', hab'.ne', hcb'.ne']
    ring
  rw [h]
  exact div_neg_of_neg_of_pos (mul_neg_of_pos_of_neg (by positivity) hneg) (by positivity)

private theorem sqrt_rpow {x : ℝ} (hx : 0 ≤ x) (s : ℝ) :
    (√x) ^ s = x ^ (s/2) := by
  rw [sqrt_eq_rpow, ← rpow_mul hx]
  congr 1
  ring

/-- The strict one-radius step in the paper's range. The two endpoint
comparisons and the order of the four bases are checked before applying B22's
exponential-sum argument. -/
theorem B22_one_radius {a c b s : ℝ}
    (hc : 1 / √3 < c) (hb : 1 / √3 < b) (hca : c < a)
    (ha1 : a < 1) (hb1 : b < 1) (hs : 2 ≤ s) :
    triple (s/2) c b < triple (s/2) a b := by
  change threshold < c at hc
  change threshold < b at hb
  have ha₀ := threshold_pos.trans (hc.trans hca)
  have hb₀ := threshold_pos.trans hb
  have hc₀ := threshold_pos.trans hc
  have A := opposite_pos ha₀ hb₀
  have C := opposite_pos hc₀ hb₀
  have h₁ := sqrt_lt_sqrt A.le (opposite_decreases hc₀ hb₀ hca ha1 hb1)
  have h₂ := sqrt_lt_sqrt C.le (opposite_below_north hc hb)
  have h₃ : √(north c) < √(north a) := by
    apply sqrt_lt_sqrt (north_pos c).le
    unfold north
    have hh : c^2 < a^2 := by gcongr
    linarith
  have form (t : ℝ) : √(opposite a b)^t - √(opposite c b)^t - √(north c)^t + √(north a)^t =
      triple (t/2) a b - triple (t/2) c b := by
    rw [sqrt_rpow A.le, sqrt_rpow C.le, sqrt_rpow (north_pos c).le, sqrt_rpow (north_pos a).le]
    unfold triple
    ring
  have hm : √(opposite a b)^(-2 : ℝ) - √(opposite c b)^(-2 : ℝ) -
      √(north c)^(-2 : ℝ) + √(north a)^(-2 : ℝ) < 0 := by
    rw [sqrt_rpow A.le, sqrt_rpow C.le, sqrt_rpow (north_pos c).le, sqrt_rpow (north_pos a).le]
    norm_num [rpow_neg_one]
    exact negative_endpoint hc hb hca
  have hp : 0 < √(opposite a b)^(2 : ℝ) - √(opposite c b)^(2 : ℝ) -
      √(north c)^(2 : ℝ) + √(north a)^(2 : ℝ) := by
    rw [form]
    norm_num only [show (2 : ℝ)/2 = 1 by norm_num]
    exact sub_pos.mpr (strictMono_left (u := 1) le_rfl hb hc (hc.trans hca) hca)
  have h := B22_exponential_sum (sqrt_pos.mpr A) h₁ h₂.le h₃ hm hp s hs
  rw [form] at h
  exact sub_pos.mp h

private theorem triple_exchange (s a b : ℝ) : triple s a b = triple s b a := by
  have h : opposite a b = opposite b a := by unfold opposite; rw [mul_comm (1+a^2), add_comm a b]
  unfold triple
  rw [h]
  ring

/-- Lemma 6.7 in the geometric range of §6.4, from two applications of
the ordered four-term argument. -/
theorem B22_exponential_route {s a₁ a₂ b₁ b₂ : ℝ} (hs : 2 ≤ s)
    (hb₁ : 1 / √3 < b₁) (hb₂ : 1 / √3 < b₂)
    (h₁ : b₁ ≤ a₁) (h₂ : b₂ ≤ a₂) (ha₁ : a₁ < 1) (ha₂ : a₂ < 1) :
    triple (s/2) b₁ b₂ ≤ triple (s/2) a₁ a₂ ∧
      (triple (s/2) b₁ b₂ = triple (s/2) a₁ a₂ ↔ b₁ = a₁ ∧ b₂ = a₂) := by
  have step₁ (h : b₁ < a₁) := B22_one_radius hb₁ hb₂ h ha₁ (h₂.trans_lt ha₂) hs
  have step₂ (h : b₂ < a₂) : triple (s/2) a₁ b₂ < triple (s/2) a₁ a₂ := by
    rw [triple_exchange (s/2) a₁ b₂, triple_exchange (s/2) a₁ a₂]
    exact B22_one_radius hb₂ (hb₁.trans_le h₁) h ha₂ ha₁ hs
  have hl : triple (s/2) b₁ b₂ ≤ triple (s/2) a₁ b₂ := by
    rcases h₁.lt_or_eq with h | rfl
    · exact (step₁ h).le
    · rfl
  have hr : triple (s/2) a₁ b₂ ≤ triple (s/2) a₁ a₂ := by
    rcases h₂.lt_or_eq with h | rfl
    · exact (step₂ h).le
    · rfl
  refine ⟨hl.trans hr, ?_⟩
  constructor
  · intro he
    exact ⟨h₁.eq_of_not_lt (fun h => (ne_of_lt ((step₁ h).trans_le hr)) he),
      h₂.eq_of_not_lt (fun h => (ne_of_lt (hl.trans_lt (step₂ h))) he)⟩
  · rintro ⟨rfl, rfl⟩
    rfl

end FivePointEnergy.PaperV4
