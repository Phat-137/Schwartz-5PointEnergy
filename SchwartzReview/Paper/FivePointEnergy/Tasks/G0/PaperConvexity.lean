module

public import Mathlib.Analysis.Convex.SpecificFunctions.Basic

public section

namespace FivePointEnergy.Tasks.PaperConvexity

/-- Schwartz v4, Lemma 2.4, including its equality case on the nonnegative axis. -/
theorem power_comparison {a b c s : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (hs : 1 < s) (hcavg : 2 * c ≤ a + b) :
    2 * c ^ s ≤ a ^ s + b ^ s ∧
      (2 * c ^ s = a ^ s + b ^ s ↔ a = b ∧ b = c) := by
  have hp : 0 < s := zero_lt_one.trans hs
  have hmono := Real.strictMonoOn_rpow_Ici_of_exponent_pos hp
  by_cases hab : a = b
  · subst b
    have hca : c ≤ a := by linarith
    refine ⟨by linarith [hmono.monotoneOn hc ha hca], ?_⟩
    constructor
    · intro h
      refine ⟨rfl, ?_⟩
      by_contra! hne
      have hlt := hmono hc ha (lt_of_le_of_ne hca (Ne.symm hne))
      linarith
    · rintro ⟨_, rfl⟩
      ring
  · have hhalf : (1 : ℝ) / 2 + 1 / 2 = 1 := by norm_num
    have hj := (strictConvexOn_rpow hs).2 ha hb hab
      (by norm_num : 0 < (1 : ℝ) / 2) (by norm_num : 0 < (1 : ℝ) / 2) hhalf
    simp only [smul_eq_mul] at hj
    have hm : c ≤ (1 / 2 : ℝ) * a + (1 / 2 : ℝ) * b := by linarith
    have hmid : 0 ≤ (1 / 2 : ℝ) * a + (1 / 2 : ℝ) * b := hc.trans hm
    have hle := hmono.monotoneOn hc hmid hm
    have hstrict : 2 * c ^ s < a ^ s + b ^ s := by linarith
    exact ⟨hstrict.le, ⟨fun h => (hstrict.ne h).elim, fun h => (hab h.1).elim⟩⟩

end FivePointEnergy.Tasks.PaperConvexity
