module

public import FivePointEnergy.Tasks.G6.GeometryDual.Cubic
import Mathlib.Tactic.Positivity

@[expose] public section

namespace FivePointEnergy.G6.GeometryDual.Power

open FivePointEnergy.TaskStatements.G6 FivePointEnergy.Tasks.G6
open FivePointEnergy.G6.GeometryDual.Cubic

noncomputable section

theorem power_mem (n : ℕ) (x : Configuration) (i j : Fin 5) :
    0 ≤ chordBase x i j ^ n ∧ chordBase x i j ^ n ≤ (4 : ℝ) ^ n := by
  have hlo := base_nonneg x i j
  have hhi : chordBase x i j ≤ 4 := sub_le_self _ (chordSq_nonneg _ _)
  exact ⟨pow_nonneg hlo _, pow_le_pow_left₀ hlo hhi _⟩

abbrev quarticEnergy (u : ℝ) : ℝ := u ^ 4

theorem quartic_mem (x : Configuration) (i j : Fin 5) :
    0 ≤ quarticEnergy (chordBase x i j) ∧
      quarticEnergy (chordBase x i j) ≤ quarticEnergy 4 := power_mem 4 x i j

theorem quartic_tangent (x : Configuration) (i j : Fin 5) {t : ℝ} (ht : 0 ≤ t) :
    -(3 * t ^ 4) ≤ quarticEnergy (chordBase x i j)
      - (4 * t ^ 3) * chordBase x i j := by
  have h := PairTangent.power_tangent 3 ht (base_nonneg x i j)
  norm_num at h
  linarith only [h]

theorem quartic_energy_eq (x : Configuration) :
    Contracts.avatarEnergy PotentialId.g4.potential (parametersOf x) =
      quarticEnergy (chordBase x 0 1) + quarticEnergy (chordBase x 0 2)
      + quarticEnergy (chordBase x 0 3) + quarticEnergy (chordBase x 0 4)
      + quarticEnergy (chordBase x 1 2) + quarticEnergy (chordBase x 1 3)
      + quarticEnergy (chordBase x 1 4) + quarticEnergy (chordBase x 2 3)
      + quarticEnergy (chordBase x 2 4) + quarticEnergy (chordBase x 3 4) := by
  simp [Contracts.avatarEnergy, FivePointEnergy.energy, PotentialId.potential,
    Contracts.Auxiliary.potential, G, chordBase, Fin.sum_univ_succ, add_assoc]

abbrev sexticEnergy (u : ℝ) : ℝ := u ^ 6

theorem sextic_mem (x : Configuration) (i j : Fin 5) :
    0 ≤ sexticEnergy (chordBase x i j) ∧
      sexticEnergy (chordBase x i j) ≤ sexticEnergy 4 := power_mem 6 x i j

theorem sextic_tangent (x : Configuration) (i j : Fin 5) {t : ℝ} (ht : 0 ≤ t) :
    -(5 * t ^ 6) ≤ sexticEnergy (chordBase x i j)
      - (6 * t ^ 5) * chordBase x i j := by
  have h := PairTangent.power_tangent 5 ht (base_nonneg x i j)
  norm_num at h
  linarith only [h]

theorem sextic_energy_eq (x : Configuration) :
    Contracts.avatarEnergy PotentialId.g6.potential (parametersOf x) =
      sexticEnergy (chordBase x 0 1) + sexticEnergy (chordBase x 0 2)
      + sexticEnergy (chordBase x 0 3) + sexticEnergy (chordBase x 0 4)
      + sexticEnergy (chordBase x 1 2) + sexticEnergy (chordBase x 1 3)
      + sexticEnergy (chordBase x 1 4) + sexticEnergy (chordBase x 2 3)
      + sexticEnergy (chordBase x 2 4) + sexticEnergy (chordBase x 3 4) := by
  simp [Contracts.avatarEnergy, FivePointEnergy.energy, PotentialId.potential,
    Contracts.Auxiliary.potential, G, chordBase, Fin.sum_univ_succ, add_assoc]

end
end FivePointEnergy.G6.GeometryDual.Power
