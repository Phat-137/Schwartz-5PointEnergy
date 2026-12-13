module

public import FivePointEnergy.Contracts.Block
import Mathlib.Topology.Instances.Sign
import Mathlib.Tactic

@[expose] public section

namespace FivePointEnergy.PaperV4

open Contracts Set

private theorem sagitta_unit (u : ℝ) (hu : u ∈ Icc 0 1) :
    (1 - Real.sqrt (1 - u ^ 2)) / 2 ≤ chiSq 1 (u ^ 2) := by
  rcases eq_or_lt_of_le hu.1 with he | h0
  · rw [← he]
    norm_num [chiSq]
  rcases eq_or_lt_of_le hu.2 with he | h1
  · rw [he]
    norm_num [chiSq]
  let A (t : ℝ) := 2 * chiSq 1 (t ^ 2) - 1
  let Astar (t : ℝ) := -Real.sqrt (1 - t ^ 2)
  let f (t : ℝ) := A t - Astar t
  have hf : Continuous f := by
    unfold f A Astar chiSq
    fun_prop
  have hne (t : ℝ) (ht : t ∈ Ioo 0 1) : f t ≠ 0 := by
    have hs : 0 ≤ 1 - t ^ 2 := sub_nonneg.mpr (by simpa using pow_le_pow_left₀ ht.1.le ht.2.le 2)
    have hsquare : Astar t ^ 2 = 1 - t ^ 2 := by
      simp only [Astar, neg_sq, Real.sq_sqrt hs]
    have hfactor : 4 * A t ^ 2 - 4 * Astar t ^ 2 = t ^ 4 * (t - 1) * (t + 1) * (t ^ 2 + 3) := by
      rw [hsquare]
      unfold A chiSq
      ring
    have hnegative : t ^ 4 * (t - 1) * (t + 1) * (t ^ 2 + 3) < 0 := by
      exact mul_neg_of_neg_of_pos
        (mul_neg_of_neg_of_pos (mul_neg_of_pos_of_neg (pow_pos ht.1 4) (sub_neg.mpr ht.2))
          (add_pos ht.1 zero_lt_one))
        (by positivity)
    intro he
    change A t - Astar t = 0 at he
    rw [sub_eq_zero.mp he] at hfactor
    linarith
  have hhalf : 0 < f (1 / 2) := by
    have hroot : 27 / 32 < Real.sqrt (3 / 4 : ℝ) := by
      by_contra! hb
      have hsq := pow_le_pow_left₀ (Real.sqrt_nonneg (3 / 4 : ℝ)) hb 2
      rw [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3 / 4)] at hsq
      norm_num at hsq
    norm_num [f, A, Astar, chiSq] at hroot ⊢
    linarith only [hroot]
  have hsign := isPreconnected_Ioo.sign_eq_of_continuousOn hf.continuousOn hne
    (show u ∈ Ioo (0 : ℝ) 1 from ⟨h0, h1⟩) (show (1 / 2 : ℝ) ∈ Ioo 0 1 by norm_num)
  have hpositive : 0 < f u := by
    rcases (hne u ⟨h0, h1⟩).lt_or_gt with hneg | hpos
    · rw [sign_neg hneg, sign_pos hhalf] at hsign
      cases hsign
    · exact hpos
  unfold f A Astar at hpositive
  linarith only [hpositive]

/-- Lemma 9.7 by the paper's homogeneity, squared difference and continuity. -/
theorem lemma97_via_homogeneity (D d : ℝ) (hD : 0 < D) (hd : d ∈ Icc 0 D) :
    (D - Real.sqrt (D ^ 2 - d ^ 2)) / 2 ≤ chiSq D (d ^ 2) := by
  let u := d / D
  have hu : u ∈ Icc 0 1 := ⟨div_nonneg hd.1 hD.le, (div_le_one hD).2 hd.2⟩
  have he : d = D * u := by dsimp [u]; field_simp [hD.ne']
  have hradicand : D ^ 2 - d ^ 2 = D ^ 2 * (1 - u ^ 2) := by rw [he]; ring
  have hsqrt : Real.sqrt (D ^ 2 - d ^ 2) = D * Real.sqrt (1 - u ^ 2) := by
    rw [hradicand, Real.sqrt_mul (sq_nonneg D), Real.sqrt_sq hD.le]
  have hscale : chiSq D (d ^ 2) = D * chiSq 1 (u ^ 2) := by
    rw [he]
    unfold chiSq
    field_simp [hD.ne']
  rw [hsqrt, hscale, show (D - D * Real.sqrt (1 - u ^ 2)) / 2 =
    D * ((1 - Real.sqrt (1 - u ^ 2)) / 2) by ring]
  exact mul_le_mul_of_nonneg_left (sagitta_unit u hu) hD.le

end FivePointEnergy.PaperV4
