module

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp

@[expose] public section

namespace FivePointEnergy.G6.GeometryDual.Flat

open FivePointEnergy.TaskStatements.G6 FivePointEnergy.Tasks.G6
open FivePointEnergy.G6.GeometryDual.Cubic

noncomputable section

/-- The pair energy of the flat quintic in the chord base. -/
def flatEnergy (u : ℝ) : ℝ := u ^ 5 - 25 * u

theorem flat_mem (x : Configuration) (i j : Fin 5) :
    -100 ≤ flatEnergy (chordBase x i j) ∧ flatEnergy (chordBase x i j) ≤ 1024 := by
  have hlo := base_nonneg x i j
  have hhi : chordBase x i j ≤ 4 := sub_le_self _ (chordSq_nonneg _ _)
  have hpow := pow_le_pow_left₀ hlo hhi 5
  have hpow_nonneg := pow_nonneg hlo 5
  unfold flatEnergy
  exact ⟨by linarith only [hhi, hpow_nonneg], by linarith only [hlo, hpow]⟩

theorem flat_tangent (x : Configuration) (i j : Fin 5) {t : ℝ} (ht : 0 ≤ t) :
    -(4 * t ^ 5) ≤ flatEnergy (chordBase x i j) -
      (5 * t ^ 4 - 25) * chordBase x i j := by
  have h := PairTangent.tangent .g5Flat ht (base_nonneg x i j)
  simp [PairTangent.slope, PairTangent.offset, PotentialId.potential,
    Contracts.Auxiliary.potential, G, flatEnergy] at h ⊢
  linarith only [h]

theorem flat_energy_eq (x : Configuration) :
    Contracts.avatarEnergy PotentialId.g5Flat.potential (parametersOf x) =
      flatEnergy (chordBase x 0 1) + flatEnergy (chordBase x 0 2) +
      flatEnergy (chordBase x 0 3) + flatEnergy (chordBase x 0 4) +
      flatEnergy (chordBase x 1 2) + flatEnergy (chordBase x 1 3) +
      flatEnergy (chordBase x 1 4) + flatEnergy (chordBase x 2 3) +
      flatEnergy (chordBase x 2 4) + flatEnergy (chordBase x 3 4) := by
  simp [Contracts.avatarEnergy, FivePointEnergy.energy, PotentialId.potential,
    Contracts.Auxiliary.potential, G, chordBase, flatEnergy, Fin.sum_univ_succ, add_assoc]

end
end FivePointEnergy.G6.GeometryDual.Flat
