module

public import FivePointEnergy.Tasks.G6.GeometryDual.Cubic
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.Positivity

@[expose] public section

namespace FivePointEnergy.G6.GeometryDual.Sharp

open FivePointEnergy.TaskStatements.G6 FivePointEnergy.Tasks.G6
open FivePointEnergy.G6.GeometryDual.Cubic
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)

noncomputable section

/-- The pair energy written in the chord base (u=4-d). -/
def sharpEnergy (u : ℝ) : ℝ := u ^ 10 + 13 * u ^ 5 + 68 * u ^ 2

theorem sharp_mem (x : Configuration) (i j : Fin 5) :
    0 ≤ sharpEnergy (chordBase x i j) ∧
      sharpEnergy (chordBase x i j) ≤ sharpEnergy 4 := by
  have hlo := base_nonneg x i j
  have hhi : chordBase x i j ≤ 4 := sub_le_self _ (chordSq_nonneg _ _)
  unfold sharpEnergy
  constructor
  · positivity
  · have h2 := pow_le_pow_left₀ hlo hhi 2
    have h5 := pow_le_pow_left₀ hlo hhi 5
    have h10 := pow_le_pow_left₀ hlo hhi 10
    linarith only [h2, h5, h10]

theorem sharp_tangent (x : Configuration) (i j : Fin 5) {t : ℝ} (ht : 0 ≤ t) :
    -(9 * t ^ 10 + 52 * t ^ 5 + 68 * t ^ 2) ≤ sharpEnergy (chordBase x i j)
      - (10 * t ^ 9 + 65 * t ^ 4 + 136 * t) * chordBase x i j := by
  have h := PairTangent.tangent .g10Sharp ht (base_nonneg x i j)
  simp [PairTangent.slope, PairTangent.offset, PotentialId.potential,
    Contracts.Auxiliary.potential, G, sharpEnergy] at h ⊢
  linarith only [h]

theorem sharp_energy_eq (x : Configuration) :
    Contracts.avatarEnergy PotentialId.g10Sharp.potential (parametersOf x) =
      sharpEnergy (chordBase x 0 1) + sharpEnergy (chordBase x 0 2) +
      sharpEnergy (chordBase x 0 3) + sharpEnergy (chordBase x 0 4) +
      sharpEnergy (chordBase x 1 2) + sharpEnergy (chordBase x 1 3) +
      sharpEnergy (chordBase x 1 4) + sharpEnergy (chordBase x 2 3) +
      sharpEnergy (chordBase x 2 4) + sharpEnergy (chordBase x 3 4) := by
  simp [Contracts.avatarEnergy, FivePointEnergy.energy, PotentialId.potential,
    Contracts.Auxiliary.potential, G, chordBase, sharpEnergy, Fin.sum_univ_succ, add_assoc]

theorem center_norm_sq (r : Rect) :
    ‖center r‖ ^ 2 =
      (((r.xlo + r.xhi) / 2 : ℚ) : ℝ) ^ 2 +
      (((r.ylo + r.yhi) / 2 : ℚ) : ℝ) ^ 2 := by
  rw [plane_norm_sq]
  simp [center, plane_zero, plane_one]

theorem centerCoord_zero (r : Rect) :
    centerCoord r 0 = 2 * (((r.xlo + r.xhi) / 2 : ℚ) : ℝ) / (1 + ‖center r‖ ^ 2) := by
  rw [centerCoord, inverseStereo_coord_zero]
  simp [center, plane_zero]

theorem centerCoord_one (r : Rect) :
    centerCoord r 1 = 2 * (((r.ylo + r.yhi) / 2 : ℚ) : ℝ) / (1 + ‖center r‖ ^ 2) := by
  rw [centerCoord, inverseStereo_coord_one]
  simp [center, plane_one]

theorem centerCoord_two (r : Rect) :
    centerCoord r 2 = 1 - 2 / (1 + ‖center r‖ ^ 2) :=
  inverseStereo_coord_two (center r)

/-- A rounded lower endpoint for the squared radius gives a valid support inequality. -/
theorem support_lower {b : Block} {x : Configuration} (hx : Contains b x) (i : Fin 4)
    {q : ℝ} (hq : 0 ≤ q) (hq_le : q ≤ ((normBounds (b i)).1 : ℝ)) :
    1 - 2 * halfDiagSq (b i) / ((1 + ‖center (b i)‖ ^ 2) * (1 + q)) ≤
      centerDot x b i := by
  apply le_trans _ (support hx i).1
  apply sub_le_sub_left
  exact div_le_div_of_nonneg_left (by unfold halfDiagSq; positivity) (by positivity)
    (mul_le_mul_of_nonneg_left (add_le_add_right hq_le 1) (by positivity))

end
end FivePointEnergy.G6.GeometryDual.Sharp
