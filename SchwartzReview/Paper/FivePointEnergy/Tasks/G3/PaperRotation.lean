module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

public section

namespace FivePointEnergy.Tasks.PaperRotation

/-- Lemma 6.1, together with the identification of the trigonometric rotation
with the two algebraic coefficients used in the normalized avatar. -/
theorem rotation_angle {dx dy len : ℝ} (hdx : 833 / 512 ≤ dx) (hdy : 0 ≤ dy)
    (hdy' : dy ≤ 24 / 512) (hlen : 0 < len) (hlenSq : len ^ 2 = dx ^ 2 + dy ^ 2) :
    let theta := Real.arctan (dy / dx)
    (0 ≤ theta ∧ theta < 1 / 34) ∧
      Real.cos theta = dx / len ∧ Real.sin theta = dy / len := by
  dsimp
  have hx : 0 < dx := lt_of_lt_of_le (by norm_num) hdx
  have hratio : 0 ≤ dy / dx := div_nonneg hdy hx.le
  have hratio' : dy / dx ≤ 24 / 833 := by
    rw [div_le_iff₀ hx]
    linarith
  have hsq : Real.sqrt (1 + (dy / dx) ^ 2) = len / dx := by
    have hs : (Real.sqrt (1 + (dy / dx) ^ 2)) ^ 2 = (len / dx) ^ 2 := by
      rw [Real.sq_sqrt (by positivity), div_pow, div_pow]
      field_simp [hx.ne']
      nlinarith
    exact le_antisymm
      ((sq_le_sq₀ (Real.sqrt_nonneg _) (div_nonneg hlen.le hx.le)).mp hs.le)
      ((sq_le_sq₀ (div_nonneg hlen.le hx.le) (Real.sqrt_nonneg _)).mp hs.ge)
  refine ⟨⟨Real.arctan_nonneg.mpr hratio,
    (Real.arctan_le_self hratio).trans_lt (hratio'.trans_lt (by norm_num))⟩, ?_, ?_⟩
  · rw [Real.cos_arctan, hsq]
    field_simp
  · rw [Real.sin_arctan, hsq]
    field_simp

/-- The cosine-difference estimate in the proof of Lemma B1. -/
theorem height_cos_bound {φ θ : ℝ} (hφ : 0 ≤ φ) (hφ' : φ < 1 / 21)
    (hθ : 0 ≤ θ) (hθ' : θ < 1 / 34) : Real.cos φ - Real.cos (φ + θ) < 1 / 512 := by
  have hsin_le {t : ℝ} (ht : 0 ≤ t) : Real.sin t ≤ t :=
    (le_abs_self _).trans (by simpa [abs_of_nonneg ht] using (Real.abs_sin_le_abs (x := t)))
  have hsinθ : 0 ≤ Real.sin θ := Real.sin_nonneg_of_nonneg_of_le_pi hθ (by linarith [Real.two_le_pi])
  have hprod := mul_le_mul (hsin_le hφ) (hsin_le hθ) hsinθ hφ
  have hφθ := mul_le_mul hφ'.le hθ'.le hθ (by norm_num : (0 : ℝ) ≤ 1 / 21)
  have hθ2 := pow_le_pow_left₀ hθ hθ'.le 2
  have hcos : Real.cos φ * (1 - Real.cos θ) ≤ θ ^ 2 / 2 :=
    (mul_le_of_le_one_left (sub_nonneg.mpr (Real.cos_le_one θ)) (Real.cos_le_one φ)).trans (by
      linarith [Real.one_sub_sq_div_two_le_cos (x := θ)])
  rw [Real.cos_add]
  linarith

/-- The height bound obtained from the angle of the point with the nearer
vertical axis and the cosine-difference estimate. -/
theorem rotated_height_bound {θ X Y : ℝ} (hθ : 0 ≤ θ) (hθ' : θ < 1 / 34)
    (hX : |X| ≤ 16) (hY₀ : 349 ≤ |Y|) (hY₁ : |Y| ≤ 464) :
    |Real.sin θ * X + Real.cos θ * Y - Y| < 1 := by
  let r := Real.sqrt (|Y| ^ 2 + |X| ^ 2)
  let φ := Real.arctan (|X| / |Y|)
  have hY : 0 < |Y| := by linarith
  have hX₀ := abs_nonneg X
  have hr : 0 < r := Real.sqrt_pos.mpr (by positivity)
  have hrsq : r ^ 2 = |Y| ^ 2 + |X| ^ 2 := Real.sq_sqrt (by positivity)
  have hr512 : r ≤ 512 := (sq_le_sq₀ hr.le (by norm_num)).mp (by
    rw [hrsq]
    nlinarith [pow_le_pow_left₀ hX₀ hX 2, pow_le_pow_left₀ hY.le hY₁ 2])
  have hratio := div_nonneg hX₀ hY.le
  have hφ : 0 ≤ φ := Real.arctan_nonneg.mpr hratio
  have hφ' : φ < 1 / 21 := by
    apply (Real.arctan_le_self hratio).trans_lt
    exact (div_lt_iff₀ hY).mpr (by linarith)
  have hroot : Real.sqrt (1 + (|X| / |Y|) ^ 2) = r / |Y| := by
    have h2 : (Real.sqrt (1 + (|X| / |Y|) ^ 2)) ^ 2 = (r / |Y|) ^ 2 := by
      rw [Real.sq_sqrt (by positivity), div_pow, div_pow, hrsq]
      field_simp [hY.ne']
      <;> ring
    exact le_antisymm
      ((sq_le_sq₀ (Real.sqrt_nonneg _) (div_nonneg hr.le hY.le)).mp h2.le)
      ((sq_le_sq₀ (div_nonneg hr.le hY.le) (Real.sqrt_nonneg _)).mp h2.ge)
  have hcos : Real.cos φ = |Y| / r := by
    rw [show φ = Real.arctan (|X| / |Y|) by rfl, Real.cos_arctan, hroot]
    field_simp
  have hsin : Real.sin φ = |X| / r := by
    rw [show φ = Real.arctan (|X| / |Y|) by rfl, Real.sin_arctan, hroot]
    field_simp
  have hsinθ : 0 ≤ Real.sin θ := Real.sin_nonneg_of_nonneg_of_le_pi hθ (by linarith [Real.two_le_pi])
  have hproduct : Real.sin θ * |X| + (1 - Real.cos θ) * |Y| =
      r * (Real.cos φ - Real.cos (φ + θ)) := by
    rw [Real.cos_add, hcos, hsin]
    field_simp [hr.ne']
    ring
  calc
    _ = |Real.sin θ * X + (Real.cos θ - 1) * Y| := by congr 1; ring
    _ ≤ |Real.sin θ * X| + |(Real.cos θ - 1) * Y| := abs_add_le ..
    _ = Real.sin θ * |X| + (1 - Real.cos θ) * |Y| := by
      rw [abs_mul, abs_mul, abs_of_nonneg hsinθ, abs_of_nonpos (sub_nonpos.mpr (Real.cos_le_one θ)), neg_sub]
    _ = _ := hproduct
    _ < r * (1 / 512) := mul_lt_mul_of_pos_left (height_cos_bound hφ hφ' hθ hθ') hr
    _ ≤ 1 := by linarith

end FivePointEnergy.Tasks.PaperRotation
