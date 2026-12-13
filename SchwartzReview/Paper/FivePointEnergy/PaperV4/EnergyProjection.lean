module

public import FivePointEnergy.PaperV4.Energy
import Mathlib.Analysis.InnerProductSpace.Projection.Minimal
import Mathlib.Analysis.Convex.Topology
import Mathlib.Tactic

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open Contracts TaskStatements.G5
open scoped BigOperators InnerProductSpace

/-- An arbitrary nonempty closed convex subset of three-dimensional Euclidean space
has a unique nearest point. -/
theorem nearestPoint_closedConvex (K : Set E3) (p : E3) (hne : K.Nonempty)
    (hclosed : IsClosed K) (hconvex : Convex ℝ K) :
    ∃! x, x ∈ K ∧ ∀ y ∈ K, ‖p - x‖ ≤ ‖p - y‖ := by
  let : Nonempty K := hne.to_subtype
  have hbelow : BddBelow (Set.range (fun z : K => ‖p - z‖)) :=
    ⟨0, Set.forall_mem_range.2 fun _ => norm_nonneg _⟩
  obtain ⟨x, hx, hdist⟩ :=
    exists_norm_eq_iInf_of_complete_convex hne hclosed.isComplete hconvex p
  refine ⟨x, ⟨hx, fun y hy => hdist.trans_le (ciInf_le hbelow ⟨y, hy⟩)⟩, ?_⟩
  rintro y ⟨hy, hmin⟩
  have hnorm : ‖p - y‖ = ‖p - x‖ :=
    le_antisymm (hmin x hx) (hdist.trans_le (ciInf_le hbelow ⟨y, hy⟩))
  have hinner := (norm_eq_iInf_iff_real_inner_le_zero hconvex hx).1 hdist y hy
  have hsq := norm_sub_sq_real (p - x) (y - x)
  rw [sub_sub_sub_cancel_right, hnorm] at hsq
  have hd : ‖y - x‖ = 0 := by
    have : ‖y - x‖ ^ 2 ≤ 0 := by linarith
    nlinarith [norm_nonneg (y - x)]
  exact sub_eq_zero.mp (norm_eq_zero.mp hd)

/-- Uniqueness applies to the convex hull used in §9.4, including degenerate hulls. -/
theorem nearestConvexHullPoint_unique (p : E3) (v : Contracts.Corner → E3) :
    ∃! x, x ∈ convexHull ℝ (Set.range v) ∧
      ∀ y ∈ convexHull ℝ (Set.range v), ‖p - x‖ ≤ ‖p - y‖ :=
  nearestPoint_closedConvex _ p
    ((Set.range_nonempty v).mono (subset_convexHull ℝ _))
    ((Set.finite_range v).isCompact_convexHull ℝ).isClosed (convex_convexHull ℝ _)

private theorem segment_corner_symm (B : Block) (hB : B.admissible) (a : Corner) :
    B.sphereCorner 0 (flipSegmentCorner a) = B.sphereCorner 0 a := by
  rw [← Fin.castSucc_zero, Block.sphereCorner, Fin.lastCases_castSucc,
    Block.sphereCorner, Fin.lastCases_castSucc]
  congr 1
  apply PiLp.ext
  intro i
  fin_cases i
  · rfl
  · simp [Block.corner, hB.2.2.1, hB.2.2.2.1]

private theorem paperWeightedCorner_eq_nearest (B : Block) (hB : B.admissible)
    (i : Fin 5) (v : UnitSphere) :
    weightedCorner B i (paperBlockWeights B i v) =
      weightedCorner B i (nearestWeights v (B.sphereCorner i)) := by
  let w := nearestWeights v (B.sphereCorner i)
  have hw := (nearestHullWeights (v : E3) (fun a => (B.sphereCorner i a : E3))).choose_spec.1
  change ConvexWeights w at hw
  induction i using Fin.lastCases with
  | last =>
    have hsum : (∑ _a : Corner, (1 / 4 : ℝ)) = 1 := by
      have hcard : Fintype.card Corner = 4 := by decide
      norm_num [Finset.sum_const, hcard]
    have hsum' : (∑ a, nearestWeights v (B.sphereCorner (Fin.last 4)) a) = 1 := hw.2
    simp only [weightedCorner, paperBlockWeights_pole, Tasks.G5.Task_G5_4.sphereCorner_last,
      ← Finset.sum_smul, hsum, hsum', one_smul]
  | cast i =>
    have hpole : (i.castSucc : Fin 5) ≠ Fin.last 4 := Fin.castSucc_ne_last i
    by_cases hi : i = 0
    · subst i
      have hflip :
          (∑ a, w (flipSegmentCorner a) • (B.sphereCorner 0 a : E3)) = weightedCorner B 0 w := by
        calc
          _ = ∑ a, (fun b => w b • (B.sphereCorner 0 b : E3)) (flipSegmentCorner a) := by
            apply Finset.sum_congr rfl
            intro a _
            exact congrArg (fun x : UnitSphere => w (flipSegmentCorner a) • (x : E3))
              (segment_corner_symm B hB a).symm
          _ = _ := flipSegmentCorner.sum_comp (fun b => w b • (B.sphereCorner 0 b : E3))
      change weightedCorner B 0 (fun a => (1 / 2 : ℝ) * (w a + w (flipSegmentCorner a))) =
        weightedCorner B 0 w
      simp only [weightedCorner, mul_smul, add_smul, ← Finset.smul_sum,
        Finset.sum_add_distrib, hflip]
      change (1 / 2 : ℝ) • (weightedCorner B 0 w + weightedCorner B 0 w) = _
      rw [← two_smul ℝ, smul_smul]
      norm_num [weightedCorner]
    · have hi' : (i.castSucc : Fin 5) ≠ 0 := by
        intro h
        exact hi (Fin.castSucc_injective 4 (h.trans Fin.castSucc_zero.symm))
      have hdiag := diagonalWeights_spec (B.lower i) (B.upper i) w hw
      simp_rw [rectangleVertex_eq_sphereCorner] at hdiag
      have hweights : paperAveragingWeights (B.sphereCorner i.castSucc)
          (decide (i.castSucc = Fin.last 4)) (decide (i.castSucc = 0)) v = w := by
        rw [decide_eq_false hpole, decide_eq_false hi']
        rfl
      simpa only [paperBlockWeights, Fin.lastCases_castSucc, hi, ite_false, hweights,
        weightedCorner] using hdiag.2.1

/-- The square, repeated segment endpoints, and north pole use the unique
nearest point even when several systems of vertex weights represent it. -/
theorem paperBlockWeights_nearestPoint (B : Block) (hB : B.admissible) (i : Fin 5) (v : UnitSphere) :
    let K := convexHull ℝ (Set.range fun a : Corner => (B.sphereCorner i a : E3))
    let x := weightedCorner B i (paperBlockWeights B i v)
    x ∈ K ∧ (∀ y ∈ K, ‖(v : E3) - x‖ ≤ ‖(v : E3) - y‖) ∧
      ∀ y ∈ K, (∀ z ∈ K, ‖(v : E3) - y‖ ≤ ‖(v : E3) - z‖) → y = x := by
  dsimp only
  rw [paperWeightedCorner_eq_nearest B hB i v]
  let V (a : Corner) : E3 := B.sphereCorner i a
  let w := nearestWeights v (B.sphereCorner i)
  have hmin := (nearestHullWeights (v : E3) V).choose_spec
  have hmem : weightedCorner B i w ∈ convexHull ℝ (Set.range V) :=
    mem_convexHull_of_exists_fintype w V hmin.1.1 hmin.1.2 (Set.mem_range_self) rfl
  obtain ⟨x, hx, huniq⟩ := nearestConvexHullPoint_unique (v : E3) V
  refine ⟨hmem, hmin.2, fun y hy hymin => ?_⟩
  exact (huniq y ⟨hy, hymin⟩).trans (huniq _ ⟨hmem, hmin.2⟩).symm

end FivePointEnergy.PaperV4
