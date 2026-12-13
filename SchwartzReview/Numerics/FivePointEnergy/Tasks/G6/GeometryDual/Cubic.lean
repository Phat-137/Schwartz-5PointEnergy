module

public import FivePointEnergy.Tasks.G6.GeometryDual.Dual
public import FivePointEnergy.Tasks.G6.TightPairBounds
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
public import FivePointEnergy.Tasks.G6.PairTangent
import Mathlib.Tactic.FinCases

@[expose] public section

namespace FivePointEnergy.G6.GeometryDual.Cubic

open scoped BigOperators InnerProductSpace
open FivePointEnergy.TaskStatements.G6
open FivePointEnergy.Tasks.G6
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
  (chord_base_eq_dot mulBounds mulBounds_mem normBounds normBounds_mem sumSquares_nonneg)

noncomputable section

def chordBase (x : Configuration) (i j : Fin 5) : ℝ :=
  4 - FivePointEnergy.chordSq (avatar (parametersOf x) i) (avatar (parametersOf x) j)

def coord (x : Configuration) (i : Fin 4) (k : Fin 3) : ℝ :=
  (avatar (parametersOf x) i.castSucc : E3) k

def product (x : Configuration) (i j : Fin 4) (k : Fin 3) : ℝ :=
  coord x i k * coord x j k

theorem base_mem {b : Block} {x : Configuration} (hx : Contains b x) (i j : Fin 5) :
    ((TightPairBounds.pairBounds b i j).1 : ℝ) ≤ chordBase x i j ∧
      chordBase x i j ≤ ((TightPairBounds.pairBounds b i j).2 : ℝ) :=
  TightPairBounds.pairBounds_mem hx i j

theorem coord_mem {b : Block} {x : Configuration} (hx : Contains b x) (i : Fin 4) (k : Fin 3) :
    ((TightPairBounds.stereo (b i) k).1 : ℝ) ≤ coord x i k ∧
      coord x i k ≤ ((TightPairBounds.stereo (b i) k).2 : ℝ) := by
  simpa only [coord, avatar_castSucc, parametersOf] using TightPairBounds.stereo_mem (hx i) k

def productBounds (b : Block) (i j : Fin 4) (k : Fin 3) : ℚ × ℚ :=
  mulBounds (TightPairBounds.stereo (b i) k) (TightPairBounds.stereo (b j) k)

theorem product_mem {b : Block} {x : Configuration} (hx : Contains b x) (i j : Fin 4) (k : Fin 3) :
    ((productBounds b i j k).1 : ℝ) ≤ product x i j k ∧
      product x i j k ≤ ((productBounds b i j k).2 : ℝ) :=
  mulBounds_mem (coord_mem hx i k) (coord_mem hx j k)

theorem base_nonneg (x : Configuration) (i j : Fin 5) : 0 ≤ chordBase x i j :=
  sub_nonneg.mpr (chordSq_le_four _ _)

theorem cube_mem (x : Configuration) (i j : Fin 5) :
    0 ≤ chordBase x i j ^ 3 ∧ chordBase x i j ^ 3 ≤ 64 := by
  refine ⟨pow_nonneg (base_nonneg x i j) _, ?_⟩
  have h : chordBase x i j ≤ 4 := sub_le_self _ (chordSq_nonneg _ _)
  linarith only [pow_le_pow_left₀ (base_nonneg x i j) h 3]

theorem tangent (x : Configuration) (i j : Fin 5) {t : ℝ} (ht : 0 ≤ t) :
    -(2 * t ^ 3) ≤ chordBase x i j ^ 3 - (3 * t ^ 2) * chordBase x i j := by
  have h := PairTangent.power_tangent 2 ht (base_nonneg x i j)
  norm_num at h
  linarith only [h]

theorem pair_eq (x : Configuration) (i j : Fin 4) :
    chordBase x i.castSucc j.castSucc =
      2 + 2 * (product x i j 0 + product x i j 1 + product x i j 2) := by
  exact chord_base_eq_dot _ _

theorem north_eq (x : Configuration) (i : Fin 4) :
    chordBase x i.castSucc (Fin.last 4) = 2 + 2 * coord x i 2 := by
  rw [chordBase, chord_base_eq_dot, avatar_last]
  simp [coord, SphericalGeometry.vec3]

def center (r : Rect) : Plane :=
  plane (((r.xlo + r.xhi) / 2 : ℚ) : ℝ) (((r.ylo + r.yhi) / 2 : ℚ) : ℝ)

def centerCoord (r : Rect) (k : Fin 3) : ℝ :=
  (inverseStereo (center r) : E3) k

def centerDot (x : Configuration) (b : Block) (i : Fin 4) : ℝ :=
  centerCoord (b i) 0 * coord x i 0 + centerCoord (b i) 1 * coord x i 1
    + centerCoord (b i) 2 * coord x i 2

def halfDiagSq (r : Rect) : ℝ :=
  (((r.xhi : ℝ) - r.xlo) / 2)^2 + (((r.yhi : ℝ) - r.ylo) / 2)^2

theorem center_dist {r : Rect} {z : ℝ × ℝ} (h : r.Contains z) :
    dist (center r) (plane z.1 z.2) ^ 2 ≤ halfDiagSq r := by
  rw [dist_eq_norm, plane_sub_norm_sq]
  simp only [center, halfDiagSq, plane_zero, plane_one, Rat.cast_div, Rat.cast_add, Rat.cast_ofNat]
  apply add_le_add
  · nlinarith only [mul_nonneg (sub_nonneg.mpr h.1) (sub_nonneg.mpr h.2.1)]
  · nlinarith only [mul_nonneg (sub_nonneg.mpr h.2.2.1) (sub_nonneg.mpr h.2.2.2)]

theorem support {b : Block} {x : Configuration} (hx : Contains b x) (i : Fin 4) :
    1 - 2 * halfDiagSq (b i) /
        ((1 + ‖center (b i)‖^2) * (1 + ((normBounds (b i)).1 : ℝ))) ≤ centerDot x b i
      ∧ -1 ≤ -centerDot x b i := by
  let r := b i
  let p := center r
  let q := parametersOf x i
  have hn := normBounds_mem (hx i)
  have n0 : 0 ≤ ((normBounds r).1 : ℝ) :=
    Rat.cast_nonneg.mpr (sumSquares_nonneg _ _ _ _)
  have hd : dist p q ^ 2 ≤ halfDiagSq r := center_dist (hx i)
  have denom : (1 + ‖p‖^2) * (1 + ((normBounds r).1 : ℝ)) ≤
      (1 + ‖p‖^2) * (1 + ‖q‖ ^ 2) :=
    mul_le_mul_of_nonneg_left (add_le_add_right hn.1 1) (by positivity)
  have hch := chordSq_inverseStereo p q
  have hnon := chordSq_nonneg (inverseStereo p) (inverseStereo q)
  have hdot : 4 - FivePointEnergy.chordSq (inverseStereo p) (inverseStereo q) =
      2 + 2 * centerDot x b i := by
    simpa [centerDot, centerCoord, coord, p, q, r] using
      chord_base_eq_dot (inverseStereo p) (inverseStereo q)
  have hf : FivePointEnergy.chordSq (inverseStereo p) (inverseStereo q) ≤
      4 * halfDiagSq r / ((1 + ‖p‖^2) * (1 + ((normBounds r).1 : ℝ))) := by
    rw [hch]
    apply le_trans (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hd (by norm_num))
      (by positivity))
    exact div_le_div_of_nonneg_left (by unfold halfDiagSq; positivity) (by positivity) denom
  constructor
  · have he : 4 * halfDiagSq r / ((1 + ‖p‖^2) * (1 + ((normBounds r).1 : ℝ))) =
        2 * (2 * halfDiagSq r / ((1 + ‖p‖^2) * (1 + ((normBounds r).1 : ℝ)))) := by
      ring
    rw [he] at hf
    dsimp only [p, r] at hf
    linarith only [hdot, hf]
  · linarith only [hdot, hnon]

theorem energy_eq (x : Configuration) :
    Contracts.avatarEnergy PotentialId.g3.potential (parametersOf x) =
      chordBase x 0 1 ^ 3 + chordBase x 0 2 ^ 3 + chordBase x 0 3 ^ 3
      + chordBase x 0 4 ^ 3 + chordBase x 1 2 ^ 3 + chordBase x 1 3 ^ 3
      + chordBase x 1 4 ^ 3 + chordBase x 2 3 ^ 3 + chordBase x 2 4 ^ 3
      + chordBase x 3 4 ^ 3 := by
  simp [Contracts.avatarEnergy, FivePointEnergy.energy, PotentialId.potential,
    G, chordBase, Fin.sum_univ_succ]
  ring

end
end FivePointEnergy.G6.GeometryDual.Cubic
