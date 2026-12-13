module

public import FivePointEnergy.TaskStatements.G4
public import FivePointEnergy.Geometry.TBP
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! Chord lengths and Riesz energies of square pyramids and the triangular bipyramid. -/

@[expose] public section

noncomputable section
open scoped BigOperators

namespace FivePointEnergy.Tasks.G4.Task_G4_10

open FivePointEnergy.TaskStatements.G4 (oppositeBase poleBase crossBase)

/-! ### The chord table of the square pyramid -/

/-- Squared chord lengths of `pyramid t`, written as inverse bases; index 4 is the north pole.
Points 0 and 2 (resp. 1 and 3) are antipodal, the other four planar pairs are the cross pairs. -/
def pyramidChords (t : ℝ) : Fin 5 → Fin 5 → ℝ :=
  ![![0, (crossBase t t)⁻¹, (oppositeBase t)⁻¹, (crossBase t t)⁻¹, (poleBase t)⁻¹],
    ![(crossBase t t)⁻¹, 0, (crossBase t t)⁻¹, (oppositeBase t)⁻¹, (poleBase t)⁻¹],
    ![(oppositeBase t)⁻¹, (crossBase t t)⁻¹, 0, (crossBase t t)⁻¹, (poleBase t)⁻¹],
    ![(crossBase t t)⁻¹, (oppositeBase t)⁻¹, (crossBase t t)⁻¹, 0, (poleBase t)⁻¹],
    ![(poleBase t)⁻¹, (poleBase t)⁻¹, (poleBase t)⁻¹, (poleBase t)⁻¹, 0]]

theorem pyramid_chord_table (t : ℝ) (ht : 0 < t) (i j : Fin 5) :
    chordSq (pyramid t i) (pyramid t j) = pyramidChords t i j := by
  refine Fin.lastCases ?_ (fun i => ?_) i
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · simp [pyramidChords]
    · rw [pyramid, avatar_last, avatar_castSucc, chordSq_comm,
        chordSq_inverseStereo_northPole, plane_norm_sq]
      fin_cases j <;>
        norm_num [axisParameters, pyramidChords, Fin.last, poleBase, inv_div]
  · refine Fin.lastCases ?_ (fun j => ?_) j
    · rw [pyramid, avatar_last, avatar_castSucc, chordSq_inverseStereo_northPole,
        plane_norm_sq]
      fin_cases i <;>
        norm_num [axisParameters, pyramidChords, Fin.last, poleBase, inv_div]
    · rw [pyramid, avatar_castSucc, avatar_castSucc, chordSq_inverseStereo, dist_eq_norm,
        plane_sub_norm_sq, plane_norm_sq, plane_norm_sq]
      fin_cases i <;> fin_cases j <;>
        norm_num [axisParameters, pyramidChords, crossBase, oppositeBase] <;>
        field_simp <;> ring

/-! ### Energies in terms of the bases -/

/-- The Riesz potential of the inverse of a base, for a positive exponent. -/
theorem riesz_inv {s q : ℝ} (hs : 0 < s) : riesz s q⁻¹ = q ^ (s / 2) := by
  unfold riesz
  rw [ite_eq_left hs, neg_div, Real.rpow_neg_eq_inv_rpow, inv_inv]

/-- On the diagonal the cross base is twice the opposite base. -/
theorem crossBase_self (t : ℝ) : crossBase t t = 2 * oppositeBase t := by
  unfold crossBase oppositeBase
  field_simp
  ring

/-- The energy of the square pyramid: two antipodal, four north-pole and four cross pairs. -/
theorem pyramid_energy (s t : ℝ) (hs : 0 < s) (ht : 0 < t) :
    energy (riesz s) (pyramid t) =
      2 * oppositeBase t ^ (s / 2) + 4 * poleBase t ^ (s / 2) + 4 * crossBase t t ^ (s / 2) := by
  have h1 : riesz s (oppositeBase t)⁻¹ = oppositeBase t ^ (s / 2) := riesz_inv hs
  have h2 : riesz s (poleBase t)⁻¹ = poleBase t ^ (s / 2) := riesz_inv hs
  have h3 : riesz s (crossBase t t)⁻¹ = crossBase t t ^ (s / 2) := riesz_inv hs
  simp only [energy, pyramid_chord_table t ht, Fin.sum_univ_succ, Fin.sum_univ_zero]
  norm_num [pyramidChords]
  rw [h1, h2, h3]
  ring

/-- The energy of the triangular bipyramid for the Riesz potential. -/
theorem tbp_energy_riesz (s : ℝ) (hs : 0 < s) :
    energy (riesz s) tbp =
      6 * (1 / 2 : ℝ) ^ (s / 2) + 3 * (1 / 3 : ℝ) ^ (s / 2) + (1 / 4 : ℝ) ^ (s / 2) := by
  rw [energy_tbp]
  have key (q : ℝ) : riesz s q = q⁻¹ ^ (s / 2) := by
    conv_lhs => rw [← inv_inv q]
    exact riesz_inv hs
  rw [key 2, key 3, key 4]
  simp only [one_div]

end FivePointEnergy.Tasks.G4.Task_G4_10
