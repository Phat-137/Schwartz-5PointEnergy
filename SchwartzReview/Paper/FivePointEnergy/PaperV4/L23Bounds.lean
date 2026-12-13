module

public import FivePointEnergy.TaskStatements.G2
public import FivePointEnergy.PaperV4.L23Representatives
public import FivePointEnergy.PaperV4.L23Cache
import FivePointEnergy.PaperV4.L23BaseShape

/-! The finite checks for Schwartz v4 equation (66). -/

@[expose] public section

namespace FivePointEnergy.PaperV4.L23

open TaskStatements.G2

/-- The paper's unscaled coefficient bounds for the seventh pair derivatives. -/
def maxWeight : ℕ → ℕ
  | 1 => 76809600
  | 2 => 14623096320
  | 3 => 1495518474240
  | 4 => 109755985328640
  | 5 => 6497021863180800
  | 6 => 330689126761943040
  | 10 => 888439349673244199577600
  | _ => 0

private theorem uniformShape (k : ℕ) : UniformShape k :=
  fun T hT => Or.inr (pairTerms_power_shape k T hT)

/-- Reduction of a global seventh-derivative bound to the thirty representative checks. -/
theorem pairBound_of_weights (k W : ℕ)
    (hW : ∀ w ∈ representativeWords, certificateWeight k w ≤ W * 2^(2*(k+7)))
    (I : Fin 7 → Fin 4) (q : Coord 4) :
    |mixedPartial I (pairPower k) q| ≤ (W : ℝ) := by
  obtain ⟨J, q', hsorted, hrep, he⟩ := representative_mixedPartial k I q
  rw [he]
  apply (abs_pairPartial_le_coefficientWeight k J q').trans
  rw [div_le_iff₀ (by positivity)]
  have hw := hW _ (ofFn_mem_representativeWords J hsorted hrep)
  exact_mod_cast hw

/-- A finite family of checked cache projections proves the global derivative inequality. -/
theorem pairBound_of_cache (k W : ℕ) (tables : List (CheckedSideTable k))
    (h : representativeWords.all (checkWeight k tables (W * 2^(2*(k+7)))) = true)
    (I : Fin 7 → Fin 4) (q : Coord 4) :
    |mixedPartial I (pairPower k) q| ≤ (W : ℝ) :=
  pairBound_of_weights k W (fun w hw =>
    checkWeight_sound (uniformShape k) (List.all_eq_true.mp h w hw)) I q

end FivePointEnergy.PaperV4.L23
