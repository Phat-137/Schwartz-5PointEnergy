import FivePointEnergy.PaperV4.Symmetrization
import FivePointEnergy.Tasks.G5.Task_G5_1
import FivePointEnergy.Tasks.G4.Paper73
import FivePointEnergy.Tasks.G0.Task_G0_2

/-! Lean counterexamples for the confirmed corrections. -/

namespace FivePointEnergy.PaperV4.Errata

open Contracts
open TaskStatements.G5 (ConvexWeights)
open Tasks.G5.Task_G5_1 (smallSquareCorner)
open scoped BigOperators

/-- §8.2, the proposed bound fails for every convex combination at the test point. -/
theorem remark82_counterexample (w : Corner → ℝ) (hw : ConvexWeights w) :
    let D := 4 / (1 + (1 / 10 : ℝ) ^ 2)
    let edge (a b : Corner) := chiSq D (‖smallSquareCorner a - smallSquareCorner b‖ ^ 2)
    max (edge ![false, false] ![true, false]) (edge ![false, true] ![true, true]) +
      max (edge ![false, false] ![false, true]) (edge ![true, false] ![true, true]) <
      ‖(inverseStereo (plane (1 / 20) (1 / 20)) : E3) -
        ∑ a, w a • smallSquareCorner a‖ :=
  Tasks.G5.Task_G5_1.smallSquare_refutes_paper_bound w hw

/-- Equation (105), in the paper's diagonal coordinates. -/
theorem equation105_counterexample :
    ¬ deriv (fun s => difference s (55 / 64)) 15 < -(1 / 128 : ℝ) :=
  not_lt_of_ge Tasks.G4.Paper73.left_gt_printed_bound.le

/-- The right endpoint printed on the abstract page differs from equation (3). -/
theorem abstract_endpoint_ne : (15 + 512 / 25 : ℝ) ≠ sPlus := by
  norm_num [sPlus]

private noncomputable def counterexampleAvatar : Parameters :=
  ![plane (433 / 512) 0, plane 0 (-349 / 512), plane (-400 / 512) 0, plane 0 (349 / 512)]

/-- The map of equation (20) can leave the domain of its input. -/
theorem symmetrization_leaves_upsilon :
    ∃ p ∈ upsilon, symmetrize p ∉ upsilon := by
  let p := counterexampleAvatar
  have hnorm (j : Fin 3) : ‖p j.succ‖ ≤ ‖p 0‖ := by
    apply (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    rw [plane_norm_sq, plane_norm_sq]
    fin_cases j <;> norm_num [p, counterexampleAvatar, plane_zero, plane_one]
  have hp : p ∈ upsilon := by
    refine ⟨hnorm, ?_⟩
    norm_num [p, counterexampleAvatar, plane_zero, plane_one]
  refine ⟨p, hp, ?_⟩
  intro him
  have hcoord : (433 : ℝ) ≤ 512 * (symmetrize p) 0 0 := him.2.1
  change (433 : ℝ) ≤ 512 * (‖p 0 - p 2‖ / 2) at hcoord
  have hlength : ‖p 0 - p 2‖ = (833 : ℝ) / 512 := by
    apply (sq_eq_sq₀ (norm_nonneg _) (by norm_num)).mp
    rw [plane_sub_norm_sq]
    norm_num [p, counterexampleAvatar, plane_zero, plane_one]
  rw [hlength] at hcoord
  norm_num at hcoord

private noncomputable def b31Avatar : Parameters :=
  ![plane (450 / 512) 0, plane 0 (-400 / 512), plane (-450 / 512) 0, plane 0 (400 / 512)]

/-- The literal projection used in the definition of D in §6.5 misses all four charts. -/
theorem b31_literal_projection_counterexample :
    ∃ p ∈ TaskStatements.G3.rotatedBox,
      ∀ (σ₁ σ₂ : Bool) (a b c d e : ℝ), c ∈ Set.Icc (0 : ℝ) 1 →
        horizontalCoordinates σ₁ σ₂ a b c d e ≠ ![p 0, p 1, p 2] := by
  refine ⟨b31Avatar, ⟨?_, ?_⟩, ?_⟩
  · intro j
    apply (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    rw [plane_norm_sq, plane_norm_sq]
    fin_cases j <;> norm_num [b31Avatar, plane_zero, plane_one]
  · norm_num [b31Avatar, plane_zero, plane_one, Set.mem_Icc]
  · intro σ₁ σ₂ a b c d e hc heq
    have hy := congrArg (fun q : Fin 3 → Plane => q 1 1) heq
    simp [horizontalCoordinates, TaskStatements.G3.lerp512, b31Avatar, plane_one] at hy
    linarith [hc.1]

end FivePointEnergy.PaperV4.Errata
