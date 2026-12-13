module

public import FivePointEnergy.Tasks.G3.PaperCube
public import FivePointEnergy.Tasks.G3.PaperB43Coefficients

/-! Lemma 6.12 on the whole negative-offset four-dimensional cube. -/

@[expose] public section

noncomputable section

namespace FivePointEnergy.Tasks.G3.PaperB43

open Task_G3_6 PaperB43Coefficients PaperCube

private theorem band {p q : ℝ}
    (hp0 : (416 / 512 : ℝ) ^ 2 ≤ p) (hp1 : p ≤ (498 / 512 : ℝ) ^ 2)
    (hq0 : (348 / 512 : ℝ) ^ 2 ≤ q) (hq1 : q ≤ (465 / 512 : ℝ) ^ 2) :
    ∃ κ : ℝ, 0 ≤ κ ∧ κ ≤ 1 ∧ 0 ≤ psi1 p q ((150 / 1024) ^ 2) κ ∧
      0 ≤ psi2 p q ((150 / 1024) ^ 2) κ := by
  rcases le_total q ((355 / 512 : ℝ) ^ 2) with h | h
  · exact ⟨87 / 100, by norm_num, by norm_num, psi1_band1 hp0 hp1 hq0 h, psi2_band1 hp0 hp1 hq0 h⟩
  rcases le_total q ((365 / 512 : ℝ) ^ 2) with h' | h'
  · exact ⟨83 / 100, by norm_num, by norm_num, psi1_band2 hp0 hp1 h h', psi2_band2 hp0 hp1 h h'⟩
  rcases le_total q ((375 / 512 : ℝ) ^ 2) with h'' | h''
  · exact ⟨78 / 100, by norm_num, by norm_num, psi1_band3 hp0 hp1 h' h'', psi2_band3 hp0 hp1 h' h''⟩
  exact ⟨72 / 100, by norm_num, by norm_num, psi1_band4 hp0 hp1 h'' hq1, psi2_band4 hp0 hp1 h'' hq1⟩

private theorem second_order {x h H τ : ℝ} (hx1 : 416 / 512 ≤ x) (hx2 : x ≤ 498 / 512)
    (hh1 : 0 ≤ h) (hh2 : h ≤ 16 / 512) (hH1 : 348 / 512 ≤ H) (hH2 : H ≤ 465 / 512)
    (hτ1 : h ≤ τ) (hτ2 : τ ≤ 150 / 1024) :
    0 ≤ chI x H * (chA x h H τ + chB x h H τ - 2 * chI x H) +
      6 / 5 * (chA x h H τ - chB x h H τ) ^ 2 := by
  have hx0 : 0 < x := by linarith
  obtain ⟨κ, hκ0, hκ1, hψ1, hψ2⟩ := band
    (pow_le_pow_left₀ (by norm_num) hx1 2) (pow_le_pow_left₀ hx0.le hx2 2)
    (pow_le_pow_left₀ (by norm_num) hH1 2) (pow_le_pow_left₀ (by linarith) hH2 2)
  have hτT : τ ^ 2 ≤ (150 / 1024 : ℝ) ^ 2 := pow_le_pow_left₀ (hh1.trans hτ1) hτ2 2
  have hQ := Q_nonneg_full_box hx1 hx2 hh1 hh2 hH1 hH2 hτ1 hτT le_rfl hκ0 hκ1 hψ1 hψ2
  have hE : 0 < x ^ 2 + H ^ 2 := by positivity
  have hD1 : 0 < x ^ 2 + (H + τ) ^ 2 := by positivity
  have hD2 : 0 < x ^ 2 + (H - τ) ^ 2 := by positivity
  rw [sum_eq hx0, diff_eq hx0, chI]
  obtain ⟨N, hN⟩ : ∃ N, N = numer x h H τ := ⟨_, rfl⟩
  obtain ⟨R, hR⟩ : ∃ R, R = rem x h H τ := ⟨_, rfl⟩
  rw [← hN, ← hR] at hQ ⊢
  have key : (1 + x ^ 2) * (1 + H ^ 2) / (4 * (x ^ 2 + H ^ 2)) *
        (N / (4 * (x ^ 2 + H ^ 2) * (x ^ 2 + (H + τ) ^ 2) * (x ^ 2 + (H - τ) ^ 2))) +
      6 / 5 * (-((1 + x ^ 2 + h ^ 2) * H * R) /
        ((x ^ 2 + (H + τ) ^ 2) * (x ^ 2 + (H - τ) ^ 2))) ^ 2 =
      ((1 + x ^ 2) * (1 + H ^ 2) * ((x ^ 2 + (H + τ) ^ 2) * (x ^ 2 + (H - τ) ^ 2)) * N +
        96 / 5 * (x ^ 2 + H ^ 2) ^ 2 * (1 + x ^ 2 + h ^ 2) ^ 2 * H ^ 2 * R ^ 2) /
      (16 * (x ^ 2 + H ^ 2) ^ 2 * ((x ^ 2 + (H + τ) ^ 2) * (x ^ 2 + (H - τ) ^ 2)) ^ 2) := by
    field_simp
    ring
  rw [key]
  positivity

/-- The inverse-twelfth-power comparison on all of the author's four-dimensional cube,
including the face where the displacement attains 75/512. -/
theorem B43_energy (a b c d : ℝ) (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval)
    (hc : c ∈ UnitInterval) (hd : d ∈ UnitInterval) :
    let x := width b
    let H := height a
    let h := 16 * d / 512
    let τ := h + 59 * c / 512
    2 * chI x H ^ 6 ≤ chA x h H τ ^ 6 + chB x h H τ ^ 6 := by
  dsimp only
  let x := width b
  let H := height a
  let h := 16 * d / 512
  let τ := h + 59 * c / 512
  have hx1 : 416 / 512 ≤ x := by dsimp [x, width]; linarith [hb.1]
  have hx2 : x ≤ 498 / 512 := by dsimp [x, width]; linarith [hb.2]
  have hH1 : 348 / 512 ≤ H := by dsimp [H, height]; linarith [ha.1]
  have hH2 : H ≤ 465 / 512 := by dsimp [H, height]; linarith [ha.2]
  have hh1 : 0 ≤ h := by dsimp [h]; linarith [hd.1]
  have hh2 : h ≤ 16 / 512 := by dsimp [h]; linarith [hd.2]
  have hτ1 : h ≤ τ := by dsimp [τ]; linarith [hc.1]
  have hτ2 : τ ≤ 150 / 1024 := by dsimp [τ, h]; linarith [hd.2, hc.2]
  have hx0 : 0 < x := by linarith
  have hI : 0 < chI x H := by unfold chI; positivity
  exact sixth hI (second_order hx1 hx2 hh1 hh2 hH1 hH2 hτ1 hτ2)
    (diff_bound_full_box hx1 hx2 hh1 hh2 hH1 hH2 hτ1 hτ2)

end FivePointEnergy.Tasks.G3.PaperB43
