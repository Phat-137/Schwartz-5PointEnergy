module

public import FivePointEnergy.TaskStatements.G5Aggregation
public import FivePointEnergy.PaperV4.JensenPaperReduction
public import FivePointEnergy.PaperV4.EnergyDiagonal
public import FivePointEnergy.PaperV4.Sagitta
import FivePointEnergy.Tasks.G5.Task_G5_1
public import FivePointEnergy.Tasks.G5.Task_G5_2.DirectedReplacement
public import FivePointEnergy.Tasks.G5.Task_G5_4
import Mathlib.Analysis.Convex.Mul
import Mathlib.Analysis.Convex.Topology
import Mathlib.Topology.MetricSpace.HausdorffDistance

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open Contracts TaskStatements.G5
open scoped BigOperators InnerProductSpace

open Tasks.G5.Task_G5_4 (convex_sum_le le_maxOver)

/-- The weights of §9.4: a closest point in the convex hull is a weighted
average of the given vertices. This includes a singleton with repeated vertices. -/
theorem nearestHullWeights (p : E3) (v : Corner → E3) :
    ∃ w : Corner → ℝ, ConvexWeights w ∧
      ∀ z ∈ convexHull ℝ (Set.range v), ‖p - ∑ i, w i • v i‖ ≤ ‖p - z‖ := by
  classical
  have hcompact := (Set.finite_range v).isCompact_convexHull ℝ
  have hne : (convexHull ℝ (Set.range v)).Nonempty :=
    (Set.range_nonempty v).mono (subset_convexHull ℝ _)
  obtain ⟨x, hx, hdist⟩ := hcompact.exists_infDist_eq_dist hne p
  rw [convexHull_range_eq_exists_affineCombination] at hx
  obtain ⟨s, w, hw, hsum, hcomb⟩ := hx
  let u (i : Corner) := if i ∈ s then w i else 0
  have hunonneg (i : Corner) : 0 ≤ u i := by
    by_cases hi : i ∈ s <;> simp [u, hi, hw]
  have husum : ∑ i, u i = 1 := by
    simpa [u, ← Finset.sum_filter] using hsum
  have hucomb : ∑ i, u i • v i = x := by
    rw [s.affineCombination_eq_linear_combination v w hsum] at hcomb
    change ∑ i ∈ s, w i • v i = x at hcomb
    simpa [u, ite_smul, ← Finset.sum_filter] using hcomb
  refine ⟨u, ⟨hunonneg, husum⟩, fun z hz => ?_⟩
  rw [hucomb, ← dist_eq_norm, ← dist_eq_norm, ← hdist]
  exact Metric.infDist_le_dist_of_mem hz

/-- Lemma 9.8 supplies an admissible error bound for the nearest-point weights. -/
theorem nearestHullWeights_admissible (B : Block) (i : Fin 5) (v : UnitSphere)
    (h : ∃ w : Corner → ℝ, HullWeights B i v w) :
    ∃ w : Corner → ℝ, HullWeights B i v w ∧
      ∀ u : Corner → ℝ, ConvexWeights u →
        ‖(v : E3) - weightedCorner B i w‖ ≤ ‖(v : E3) - weightedCorner B i u‖ := by
  let V (a : Corner) : E3 := B.sphereCorner i a
  obtain ⟨w, hw, hmin⟩ := nearestHullWeights (v : E3) V
  have hcompare (u : Corner → ℝ) (hu : ConvexWeights u) :
      ‖(v : E3) - weightedCorner B i w‖ ≤ ‖(v : E3) - weightedCorner B i u‖ :=
    hmin _ (mem_convexHull_of_exists_fintype u V hu.1 hu.2 (fun a => Set.mem_range_self a) rfl)
  obtain ⟨u, hu, hδ⟩ := h
  exact ⟨w, ⟨hw, (hcompare u hu).trans hδ⟩, hcompare⟩

/-- Lemma 9.8 with the closest point written as a convex combination. -/
theorem lemma98 (B : Block) (hB : B.admissible) (i : Fin 5) (v : UnitSphere)
    (hv : InComponent B i v) :
    ∃ w : Corner → ℝ, HullWeights B i v w ∧
      ∀ u : Corner → ℝ, ConvexWeights u →
        ‖(v : E3) - weightedCorner B i w‖ ≤ ‖(v : E3) - weightedCorner B i u‖ :=
  nearestHullWeights_admissible B i v (Tasks.G5.Task_G5_1.proof B hB i v hv)

theorem flipLastBit_involutive :
    Function.Involutive (fun (a : Corner) => ![a 0, !(a 1)]) := by
  intro a
  funext i
  fin_cases i <;> simp

/-- Exchange the repeated copies of each endpoint of the segment. -/
def flipSegmentCorner : Corner ≃ Corner where
  toFun a := ![a 0, !(a 1)]
  invFun a := ![a 0, !(a 1)]
  left_inv := flipLastBit_involutive
  right_inv := flipLastBit_involutive

private theorem segmentCorner_flip (B : Block) (hB : B.admissible) (a : Corner) :
    B.sphereCorner 0 (flipSegmentCorner a) = B.sphereCorner 0 a := by
  change inverseStereo (B.corner 0 (flipSegmentCorner a)) = inverseStereo (B.corner 0 a)
  congr 1
  ext i
  fin_cases i
  · rfl
  · simp [Block.corner, hB.2.2.1, hB.2.2.2.1]

def nearestWeights (v : UnitSphere) (vertex : Corner → UnitSphere) : Corner → ℝ :=
  (nearestHullWeights (v : E3) (fun a => (vertex a : E3))).choose

/-- A fixed choice of averaging weights on a component, determined by its
vertices, the point and the repeated-vertex convention. -/
def paperAveragingWeights (vertex : Corner → UnitSphere)
    (isNorth isSegment : Bool) (v : UnitSphere) (a : Corner) : ℝ :=
  if isNorth then 1/4 else
  let w := nearestWeights v vertex
  if isSegment then (1/2) * (w a + w (flipSegmentCorner a)) else w a

/-- The component weights preserve the hull error, give equal weights to
copies of each segment endpoint and weight one quarter to each north-pole copy. -/
theorem paperAveragingWeights_spec (B : Block) (hB : B.admissible)
    (i : Fin 5) (v : UnitSphere) (hv : InComponent B i v) :
    let w := paperAveragingWeights (B.sphereCorner i) (decide (i = Fin.last 4)) (decide (i = 0)) v
    HullWeights B i v w ∧
      (i = 0 → ∀ a, w (flipSegmentCorner a) = w a) ∧
      (i = Fin.last 4 → ∀ a, w a = 1/4) := by
  let w := nearestWeights v (B.sphereCorner i)
  have hmin := (nearestHullWeights (v : E3) (fun a => (B.sphereCorner i a : E3))).choose_spec
  have hw : HullWeights B i v w := by
    obtain ⟨u, hu, hδ⟩ := Tasks.G5.Task_G5_1.proof B hB i v hv
    have hu' : weightedCorner B i u ∈ convexHull ℝ (Set.range (fun a => (B.sphereCorner i a : E3))) :=
      mem_convexHull_of_exists_fintype u _ hu.1 hu.2 (fun a => Set.mem_range_self a) rfl
    exact ⟨hmin.1, (hmin.2 _ hu').trans hδ⟩
  by_cases hn : i = Fin.last 4
  · subst i
    have hv' : v = northPole := by simpa only [InComponent, Fin.lastCases_last] using hv
    subst v
    have hc : Fintype.card Corner = 4 := by decide
    have hsum : (∑ _a : Corner, (1/4 : ℝ)) = 1 := by
      norm_num [Finset.sum_const, hc]
    have hweights : paperAveragingWeights (B.sphereCorner (Fin.last 4))
        (decide (Fin.last 4 = Fin.last 4)) (decide (Fin.last 4 = 0)) northPole = fun _ => 1/4 := rfl
    dsimp only
    rw [hweights]
    refine ⟨⟨⟨fun _ => by norm_num, hsum⟩, ?_⟩, fun _ _ => rfl, fun _ _ => rfl⟩
    have hweighted : weightedCorner B (Fin.last 4) (fun _ => 1/4) = (northPole : E3) := by
      unfold weightedCorner
      simp only [Tasks.G5.Task_G5_4.sphereCorner_last, ← Finset.sum_smul, hsum, one_smul]
    rw [hweighted, sub_self, norm_zero]
    simp [Block.delta]
  · by_cases hz : i = 0
    · subst i
      let ws (a : Corner) := (1/2 : ℝ) * (w a + w (flipSegmentCorner a))
      have hs : ConvexWeights ws := by
        refine ⟨fun a => mul_nonneg (by norm_num) (add_nonneg (hw.1.1 a) (hw.1.1 _)), ?_⟩
        simp only [ws, ← Finset.mul_sum, Finset.sum_add_distrib,
          flipSegmentCorner.sum_comp w, hw.1.2]
        norm_num
      have hp :
          (∑ a, w (flipSegmentCorner a) • (B.sphereCorner 0 a : E3)) = weightedCorner B 0 w := by
        calc
          _ = ∑ a, (fun b => w b • (B.sphereCorner 0 b : E3)) (flipSegmentCorner a) := by
            apply Finset.sum_congr rfl
            intro a _
            exact congrArg (fun x : UnitSphere => w (flipSegmentCorner a) • (x : E3))
              (segmentCorner_flip B hB a).symm
          _ = _ := flipSegmentCorner.sum_comp (fun b => w b • (B.sphereCorner 0 b : E3))
      have hsame : weightedCorner B 0 ws = weightedCorner B 0 w := by
        simp only [weightedCorner, ws, mul_smul, add_smul, ← Finset.smul_sum,
          Finset.sum_add_distrib, hp]
        change (1/2 : ℝ) • (weightedCorner B 0 w + weightedCorner B 0 w) = _
        rw [← two_smul ℝ, smul_smul]
        norm_num [weightedCorner]
      have hweights : paperAveragingWeights (B.sphereCorner 0)
          (decide ((0 : Fin 5) = Fin.last 4)) (decide ((0 : Fin 5) = 0)) v = ws := by
        funext a
        simp [paperAveragingWeights, ws, w]
      dsimp only
      rw [hweights]
      refine ⟨⟨hs, by rw [hsame]; exact hw.2⟩, ?_, fun h => (hn h).elim⟩
      intro _ a
      change (1/2 : ℝ) * (w (flipSegmentCorner a) +
        w (flipSegmentCorner (flipSegmentCorner a))) = ws a
      rw [show flipSegmentCorner (flipSegmentCorner a) = a from flipSegmentCorner.left_inv a]
      simp [ws, add_comm]
    · have hw' : paperAveragingWeights (B.sphereCorner i) (decide (i = Fin.last 4))
          (decide (i = 0)) v = w := by
        funext a
        have hNorth : decide (i = Fin.last 4) = false := decide_eq_false hn
        have hSegment : decide (i = 0) = false := decide_eq_false hz
        simp only [paperAveragingWeights, hNorth, hSegment, Bool.false_eq_true, ite_false, w]
      dsimp only
      rw [hw']
      exact ⟨hw, fun h => (hz h).elim, fun h => (hn h).elim⟩

/-- The normalized weights satisfy the hull error on every admissible component. -/
theorem paperHullWeights (B : Block) (hB : B.admissible) (i : Fin 5) (v : UnitSphere)
    (hv : InComponent B i v) :
    ∃ w : Corner → ℝ, HullWeights B i v w ∧
      (i = 0 → ∀ a, w (flipSegmentCorner a) = w a) ∧
      (i = Fin.last 4 → ∀ a, w a = 1/4) :=
  ⟨_, paperAveragingWeights_spec B hB i v hv⟩

/-- Averaging weights of §9.4, including the diagonal barycentric rule for squares. -/
def paperBlockWeights (B : Block) (i : Fin 5) (v : UnitSphere) : Corner → ℝ :=
  let w := paperAveragingWeights (B.sphereCorner i) (decide (i = Fin.last 4)) (decide (i = 0)) v
  Fin.lastCases w (fun j => if j = 0 then w else diagonalWeights (B.lower j) (B.upper j) w) i

theorem paperBlockWeights_spec (B : Block) (hB : B.admissible) (i : Fin 5)
    (v : UnitSphere) (hv : InComponent B i v) : HullWeights B i v (paperBlockWeights B i v) := by
  let w := paperAveragingWeights (B.sphereCorner i) (decide (i = Fin.last 4)) (decide (i = 0)) v
  have h := (paperAveragingWeights_spec B hB i v hv).1
  change HullWeights B i v w at h
  induction i using Fin.lastCases with
  | last => simpa only [paperBlockWeights, Fin.lastCases_last, w] using h
  | cast j =>
    by_cases hj : j = 0
    · simpa only [paperBlockWeights, Fin.lastCases_castSucc, hj, ite_true, w] using h
    · have hdiag := diagonalWeights_spec (B.lower j) (B.upper j) w h.1
      simp_rw [rectangleVertex_eq_sphereCorner] at hdiag
      simp only [paperBlockWeights, Fin.lastCases_castSucc, hj, ite_false]
      refine ⟨hdiag.1, ?_⟩
      change ‖(v : E3) - ∑ a, diagonalWeights (B.lower j) (B.upper j) w a •
        (B.sphereCorner j.castSucc a : E3)‖ ≤ B.delta j.castSucc
      rw [hdiag.2.1]
      exact h.2

theorem paperBlockWeights_square (B : Block) (hB : B.admissible) (i : Fin 4) (hi : i ≠ 0)
    (v : UnitSphere) (hv : InComponent B i.castSucc v) :
    paperBlockWeights B i.castSucc v ![false, true] = 0 ∨
      paperBlockWeights B i.castSucc v ![true, false] = 0 := by
  let w := paperAveragingWeights (B.sphereCorner i.castSucc) (decide (i.castSucc = Fin.last 4))
    (decide (i.castSucc = 0)) v
  have hw : ConvexWeights w := (paperAveragingWeights_spec B hB i.castSucc v hv).1.1
  simpa only [paperBlockWeights, Fin.lastCases_castSucc, hi, ite_false, w] using
    (diagonalWeights_spec (B.lower i) (B.upper i) w hw).2.2

theorem paperBlockWeights_segment (B : Block) (hB : B.admissible) (v : UnitSphere)
    (hv : InComponent B 0 v) (a : Corner) :
    paperBlockWeights B 0 v (flipSegmentCorner a) = paperBlockWeights B 0 v a := by
  have h := (paperAveragingWeights_spec B hB 0 v hv).2.1 rfl a
  simpa only [paperBlockWeights, ← Fin.castSucc_zero, Fin.lastCases_castSucc, ite_true] using h

theorem paperBlockWeights_pole (B : Block) (v : UnitSphere) (a : Corner) :
    paperBlockWeights B (Fin.last 4) v a = 1/4 := rfl

private theorem closestHull : G5_1 :=
  fun B hB i v hv => ⟨_, paperBlockWeights_spec B hB i v hv⟩

/-- Lemma 9.9 for two finite components, after the convex-hull comparison at
their starting points. Each error term is controlled on the full segment. -/
theorem lemma99_segments (X Y e₁ e₂ : E3) (T δ₁ δ₂ t u : ℝ)
    (hX : ‖X‖ ≤ 1) (hY : ‖Y‖ ≤ 1) (hXY : ⟪X, Y⟫_ℝ ≤ T)
    (h₁ : ‖e₁‖ ≤ δ₁) (h₂ : ‖e₂‖ ≤ δ₂)
    (ht : t ∈ Set.Icc (0 : ℝ) 1) (hu : u ∈ Set.Icc (0 : ℝ) 1) :
    ⟪X + t • e₁, Y + u • e₂⟫_ℝ ≤ T + (δ₁ + δ₂ + δ₁ * δ₂) := by
  have hδ₁ := (norm_nonneg e₁).trans h₁
  have step {s I R : ℝ} (hs : s ∈ Set.Icc (0 : ℝ) 1)
      (h : I ≤ R) (hR : 0 ≤ R) : s * I ≤ R :=
    (mul_le_mul_of_nonneg_left h hs.1).trans (by simpa using mul_le_mul_of_nonneg_right hs.2 hR)
  have hleft : t * ⟪e₁, Y⟫_ℝ ≤ δ₁ := by
    refine step ht ((real_inner_le_norm e₁ Y).trans ?_) hδ₁
    exact (mul_le_mul_of_nonneg_left hY (norm_nonneg e₁)).trans (by simpa using h₁)
  have hright : u * ⟪X, e₂⟫_ℝ ≤ δ₂ := by
    refine step hu ((real_inner_le_norm X e₂).trans ?_) ((norm_nonneg e₂).trans h₂)
    exact (mul_le_mul_of_nonneg_right hX (norm_nonneg e₂)).trans (by simpa using h₂)
  have hcross : (t*u) * ⟪e₁, e₂⟫_ℝ ≤ δ₁ * δ₂ := by
    refine step ⟨mul_nonneg ht.1 hu.1, ?_⟩
      ((real_inner_le_norm e₁ e₂).trans (mul_le_mul h₁ h₂ (norm_nonneg e₂) hδ₁))
      (mul_nonneg hδ₁ ((norm_nonneg e₂).trans h₂))
    exact (mul_le_mul_of_nonneg_left hu.2 ht.1).trans (by simpa using ht.2)
  simp only [inner_add_left, inner_add_right, real_inner_smul_left, real_inner_smul_right]
  linarith [hXY, hleft, hright, hcross]

/-- One component of the energy estimate, with its own fixed averaging system. -/
structure EnergyComponent where
  vertex : Corner → UnitSphere
  points : Set UnitSphere
  delta : ℝ
  weights : UnitSphere → Corner → ℝ
  isPole : Bool
  vertex_mem : ∀ a, vertex a ∈ points
  weights_convex : ∀ v ∈ points, ConvexWeights (weights v)
  weights_distance : ∀ v ∈ points, ‖(v : E3) - ∑ a, weights v a • (vertex a : E3)‖ ≤ delta
  pole_vertex : isPole = true → ∀ a, vertex a = northPole
  pole_point : isPole = true → ∀ v ∈ points, v = northPole
  height_le : ∀ v ∈ points, ⟪(northPole : E3), (v : E3)⟫_ℝ ≤
    maxOver fun a => ⟪(northPole : E3), (vertex a : E3)⟫_ℝ

namespace EnergyComponent

def ofBlock (B : Block) (hB : B.admissible) (i : Fin 5) : EnergyComponent where
  vertex := B.sphereCorner i
  points := {v | InComponent B i v}
  delta := B.delta i
  weights := paperBlockWeights B i
  isPole := decide (i = Fin.last 4)
  vertex_mem := Tasks.G5.Task_G5_2.DirectedReplacement.corner_mem B hB i
  weights_convex v hv := (paperBlockWeights_spec B hB i v hv).1
  weights_distance v hv := (paperBlockWeights_spec B hB i v hv).2
  pole_vertex h a := by rw [of_decide_eq_true h]; exact Tasks.G5.Task_G5_4.sphereCorner_last B a
  pole_point h v hv := by
    have h' : i = Fin.last 4 := of_decide_eq_true h
    subst i
    exact Tasks.G5.Task_G5_4.eq_northPole_of_inComponent_last B hv
  height_le v hv := Tasks.G5.Task_G5_4.inner_northPole_le_poleMax B hv

def componentBlock (l u : ℝ) (lo hi : Plane) : Block where
  lower i := if i = 0 then plane l 0 else lo
  upper i := if i = 0 then plane u 0 else hi

theorem componentBlock_admissible (l u : ℝ) (lo hi : Plane) (hl : 0 ≤ l) (hlu : l ≤ u)
    (hle : ∀ d, lo d ≤ hi d) (hsquare : hi 0 - lo 0 = hi 1 - lo 1)
    (hbox : ∀ d, -(3 : ℝ)/2 ≤ lo d ∧ hi d ≤ (3 : ℝ)/2 ∧ 0 ≤ lo d * hi d) :
    (componentBlock l u lo hi).admissible := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro i d
    induction i using Fin.cases with
    | zero => fin_cases d <;> simp [componentBlock, plane_zero, plane_one, hlu]
    | succ i => simpa [componentBlock, Fin.succ_ne_zero] using hle d
  · simpa [componentBlock, plane_zero] using hl
  · simp [componentBlock, plane_one]
  · simp [componentBlock, plane_one]
  · intro j
    simpa [componentBlock, Fin.succ_ne_zero] using hsquare
  · intro j d
    simpa [componentBlock, Fin.succ_ne_zero] using hbox d

theorem zero_coordinates_admissible (d : Fin 2) :
    -(3 : ℝ)/2 ≤ (plane 0 0) d ∧ (plane 0 0) d ≤ (3 : ℝ)/2 ∧
      0 ≤ (plane 0 0) d * (plane 0 0) d := by
  have h : (plane 0 0) d = 0 := by
    fin_cases d
    · exact plane_zero 0 0
    · exact plane_one 0 0
  rw [h]
  norm_num

/-- An independent axis segment, using the duplicated endpoint convention. -/
def ofSegment (l u : ℝ) (hl : 0 ≤ l) (hlu : l ≤ u) : EnergyComponent :=
  ofBlock (componentBlock l u (plane 0 0) (plane 0 0))
    (componentBlock_admissible l u _ _ hl hlu (fun _ => le_rfl) rfl zero_coordinates_admissible) 0

/-- An independent acceptable square in the stereographic plane. -/
def ofSquare (lo hi : Plane) (hle : ∀ d, lo d ≤ hi d) (hsquare : hi 0 - lo 0 = hi 1 - lo 1)
    (hbox : ∀ d, -(3 : ℝ)/2 ≤ lo d ∧ hi d ≤ (3 : ℝ)/2 ∧ 0 ≤ lo d * hi d) : EnergyComponent :=
  ofBlock (componentBlock 0 0 lo hi) (componentBlock_admissible 0 0 lo hi le_rfl le_rfl hle hsquare hbox) 1

/-- The singleton component at the north pole. -/
def atNorthPole : EnergyComponent :=
  ofBlock (componentBlock 0 0 (plane 0 0) (plane 0 0))
    (componentBlock_admissible 0 0 _ _ le_rfl le_rfl (fun _ => le_rfl) rfl zero_coordinates_admissible)
    (Fin.last 4)

/-- Squared diameter of the convex hull, attained by two vertices. -/
def diameterSq (Q : EnergyComponent) : ℝ :=
  maxOver fun a : Corner × Corner => chordSq (Q.vertex a.1) (Q.vertex a.2)

def weighted (Q : EnergyComponent) (w : Corner → ℝ) : E3 :=
  ∑ a, w a • (Q.vertex a : E3)

def segmentPoint (Q : EnergyComponent) (v : UnitSphere) (w : Corner → ℝ) (t : ℝ) : E3 :=
  Q.weighted w + t • ((v : E3) - Q.weighted w)

def cornerDot (Q R : EnergyComponent) : ℝ :=
  maxOver fun a : Corner × Corner => ⟪(Q.vertex a.1 : E3), (R.vertex a.2 : E3)⟫_ℝ

/-- Equation (139), with the polar correction from (116). -/
def dotBound (Q R : EnergyComponent) : ℝ :=
  Q.cornerDot R + if Q.isPole || R.isPole then 0 else Q.delta + R.delta + Q.delta * R.delta

theorem norm_weighted_le (Q : EnergyComponent) (w : Corner → ℝ) (hw : ConvexWeights w) :
    ‖Q.weighted w‖ ≤ 1 := by
  calc
    _ ≤ ∑ a, ‖w a • (Q.vertex a : E3)‖ := norm_sum_le _ _
    _ = 1 := by
      simp only [norm_smul, SphericalGeometry.sphere_norm, mul_one, Real.norm_eq_abs]
      simp_rw [abs_of_nonneg (hw.1 _)]
      exact hw.2

theorem inner_weighted_le (Q R : EnergyComponent) (w u : Corner → ℝ)
    (hw : ConvexWeights w) (hu : ConvexWeights u) :
    ⟪Q.weighted w, R.weighted u⟫_ℝ ≤ Q.cornerDot R := by
  unfold weighted cornerDot
  rw [sum_inner]
  simp_rw [real_inner_smul_left, inner_sum, real_inner_smul_right]
  exact convex_sum_le hw fun a => convex_sum_le hu fun b =>
    le_maxOver (fun p : Corner × Corner => ⟪(Q.vertex p.1 : E3), (R.vertex p.2 : E3)⟫_ℝ) (a, b)

theorem pole_segment (Q : EnergyComponent) (hp : Q.isPole = true) (v : UnitSphere)
    (hv : v ∈ Q.points) (w : Corner → ℝ) (hw : ConvexWeights w) (t : ℝ) :
    Q.segmentPoint v w t = (northPole : E3) := by
  simp only [segmentPoint, weighted, Q.pole_vertex hp, ← Finset.sum_smul, hw.2, one_smul,
    Q.pole_point hp v hv, sub_self, smul_zero, add_zero]

theorem height_segment_le (Q : EnergyComponent) (v : UnitSphere) (hv : v ∈ Q.points)
    (w : Corner → ℝ) (hw : ConvexWeights w) (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 1) :
    ⟪(northPole : E3), Q.segmentPoint v w t⟫_ℝ ≤
      maxOver (fun a => ⟪(northPole : E3), (Q.vertex a : E3)⟫_ℝ) := by
  have hx : ⟪(northPole : E3), Q.weighted w⟫_ℝ ≤
      maxOver (fun a => ⟪(northPole : E3), (Q.vertex a : E3)⟫_ℝ) := by
    simp only [weighted, inner_sum, real_inner_smul_right]
    exact convex_sum_le hw fun a => le_maxOver (fun c => ⟪(northPole : E3), (Q.vertex c : E3)⟫_ℝ) a
  have hy := Q.height_le v hv
  rw [segmentPoint, inner_add_right, real_inner_smul_right, inner_sub_right]
  nlinarith [ht.1, ht.2]

end EnergyComponent

/-- Lemma 9.9, for two independently chosen components and any points on the
segments connecting their hull points to their spherical images. -/
theorem lemma99_components (Q R : EnergyComponent) (v z : UnitSphere)
    (hv : v ∈ Q.points) (hz : z ∈ R.points) (w u : Corner → ℝ)
    (hw : ConvexWeights w) (hu : ConvexWeights u)
    (hwδ : ‖(v : E3) - Q.weighted w‖ ≤ Q.delta) (huδ : ‖(z : E3) - R.weighted u‖ ≤ R.delta)
    (s t : ℝ) (hs : s ∈ Set.Icc (0 : ℝ) 1) (ht : t ∈ Set.Icc (0 : ℝ) 1) :
    ⟪Q.segmentPoint v w s, R.segmentPoint z u t⟫_ℝ ≤ Q.dotBound R := by
  by_cases hp : Q.isPole = true
  · rw [Q.pole_segment hp v hv w hw]
    simp only [EnergyComponent.dotBound, hp, Bool.true_or, ↓reduceIte, add_zero]
    refine (R.height_segment_le z hz u hu t ht).trans ?_
    obtain ⟨b, hb⟩ := Tasks.G5.Task_G5_4.exists_maxOver_eq
      (fun b => ⟪(northPole : E3), (R.vertex b : E3)⟫_ℝ)
    rw [hb, ← Q.pole_vertex hp (fun _ => false)]
    exact le_maxOver (fun p : Corner × Corner => ⟪(Q.vertex p.1 : E3), (R.vertex p.2 : E3)⟫_ℝ)
      (fun _ => false, b)
  by_cases hq : R.isPole = true
  · rw [R.pole_segment hq z hz u hu, real_inner_comm]
    simp only [EnergyComponent.dotBound, hq, Bool.or_true, ↓reduceIte, add_zero]
    refine (Q.height_segment_le v hv w hw s hs).trans ?_
    obtain ⟨a, ha⟩ := Tasks.G5.Task_G5_4.exists_maxOver_eq
      (fun a => ⟪(northPole : E3), (Q.vertex a : E3)⟫_ℝ)
    rw [ha, real_inner_comm, ← R.pole_vertex hq (fun _ => false)]
    exact le_maxOver (fun p : Corner × Corner => ⟪(Q.vertex p.1 : E3), (R.vertex p.2 : E3)⟫_ℝ)
      (a, fun _ => false)
  simp only [EnergyComponent.dotBound, Bool.or_eq_true, hp, hq, or_self,
    EnergyComponent.segmentPoint]
  exact lemma99_segments _ _ _ _ (Q.cornerDot R) Q.delta R.delta s t
    (Q.norm_weighted_le w hw) (R.norm_weighted_le u hu) (Q.inner_weighted_le R w u hw hu)
    hwδ huδ hs ht

open Tasks.G5.Task_G5_2.DirectedReplacement (base replacementError)

/-- Lemma 9.3, for a chosen hull approximation and any point in a second component. -/
theorem lemma93_components_of_weights (Q R : EnergyComponent) (v z : UnitSphere)
    (hv : v ∈ Q.points) (hz : z ∈ R.points) (w : Corner → ℝ)
    (hw : ConvexWeights w) (hwδ : ‖(v : E3) - Q.weighted w‖ ≤ Q.delta)
    (k : ℕ) (hk : 1 ≤ k) :
    (∑ a, w a * directedPotential k (chordSq (Q.vertex a) z)) -
      directedPotential k (chordSq v z) ≤
      replacementError k (2 + 2 * Q.dotBound R) Q.diameterSq Q.delta := by
  have hbase (x : UnitSphere) (hx : x ∈ Q.points) : base (x : E3) z ≤ 2 + 2 * Q.dotBound R := by
    have h := lemma99_components Q R x z hx hz (Q.weights x) (R.weights z)
      (Q.weights_convex x hx) (R.weights_convex z hz) (Q.weights_distance x hx)
      (R.weights_distance z hz) 1 1 (by norm_num) (by norm_num)
    simp only [EnergyComponent.segmentPoint, one_smul, add_sub_cancel] at h
    unfold base
    linarith
  exact Tasks.G5.Task_G5_2.DirectedReplacement.replacement_of_geometry Q.vertex v z w
    hw _ Q.diameterSq Q.delta k hk hwδ
    (fun a => hbase _ (Q.vertex_mem a)) (hbase _ hv)
    (fun a b => le_maxOver (fun p : Corner × Corner => chordSq (Q.vertex p.1) (Q.vertex p.2)) (a, b))
    (fun w x m M n hm hmM hw hx => (lemma96_via_support w x m M n hm hmM hw.1 hw.2 hx).2)

/-- Lemma 9.3, using the averaging system of §9.4. -/
theorem lemma93_components (Q R : EnergyComponent) (v z : UnitSphere)
    (hv : v ∈ Q.points) (hz : z ∈ R.points) (k : ℕ) (hk : 1 ≤ k) :
    (∑ a, Q.weights v a * directedPotential k (chordSq (Q.vertex a) z)) -
      directedPotential k (chordSq v z) ≤
      replacementError k (2 + 2 * Q.dotBound R) Q.diameterSq Q.delta :=
  lemma93_components_of_weights Q R v z hv hz (Q.weights v)
    (Q.weights_convex v hv) (Q.weights_distance v hv) k hk

/-- Lemma 9.1. A single family of weights works for all component pairs and basis potentials. -/
theorem lemma91_components : ∃ w : EnergyComponent → UnitSphere → Corner → ℝ,
    (∀ Q v, v ∈ Q.points → ConvexWeights (w Q v)) ∧
    ∀ (Q R : EnergyComponent) (v z : UnitSphere), v ∈ Q.points → z ∈ R.points →
      ∀ (k : ℕ), 1 ≤ k →
      (∑ a, w Q v a * directedPotential k (chordSq (Q.vertex a) z)) -
        directedPotential k (chordSq v z) ≤
        replacementError k (2 + 2 * Q.dotBound R) Q.diameterSq Q.delta :=
  ⟨EnergyComponent.weights, EnergyComponent.weights_convex, lemma93_components⟩

/-- Combine two applications of Lemma 9.1, one in each direction. The inputs are two
arbitrary weighted components. A singleton component has repeated vertices. -/
theorem lemma91 {X : Type*} (F : X → X → ℝ)
    (v z : X) (a b : Corner → X) (w u : Corner → ℝ)
    (hw : ConvexWeights w) (_hu : ConvexWeights u) (e₁ e₂ : ℝ)
    (first : (∑ i, w i * F (a i) z) ≤ F v z + e₁)
    (second : ∀ i, (∑ j, u j * F (a i) (b j)) ≤ F (a i) z + e₂) :
    (∑ i, w i * ∑ j, u j * F (a i) (b j)) ≤ F v z + e₁ + e₂ := by
  calc
    _ ≤ ∑ i, w i * (F (a i) z + e₂) :=
      Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (second i) (hw.1 i)
    _ = (∑ i, w i * F (a i) z) + e₂ := by
      simp_rw [mul_add, Finset.sum_add_distrib, ← Finset.sum_mul, hw.2, one_mul]
    _ ≤ _ := add_le_add first le_rfl

/-- Pair-energy sum with each unordered pair counted once. -/
def pairEnergy {ι : Type*} [Fintype ι] [LinearOrder ι] (f : ι → ι → ℝ) : ℝ :=
  ∑ i, ∑ j, if i < j then f i j else 0

private theorem directed_sum {ι : Type*} [Fintype ι] [LinearOrder ι]
    (e : ι → ι → ℝ) :
    pairEnergy (fun i j => e i j + e j i) = ∑ i, ∑ j, if i ≠ j then e i j else 0 := by
  classical
  unfold pairEnergy
  have splitPair (i j : ι) :
      (if i < j then e i j + e j i else 0) =
        (if i < j then e i j else 0) + (if i < j then e j i else 0) := by
    by_cases h : i < j <;> simp [h]
  simp_rw [splitPair, Finset.sum_add_distrib]
  rw [Finset.sum_comm (f := fun i j : ι => if i < j then e j i else 0), ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun j _ => ?_
  rcases lt_trichotomy i j with h | rfl | h
  · simp [h, h.ne, not_lt_of_ge h.le]
  · simp
  · simp [h, h.ne', not_lt_of_ge h.le]

/-- Lemma 9.2 (E2). In the paper the finite index type is `Fin (N + 1)`.
The pair inequalities are Lemma 9.1; this proof is the product-weight summation of §9.3. -/
theorem lemma92 {ι : Type*} [Fintype ι] [LinearOrder ι]
    (w : ι → Corner → ℝ) (hw : ∀ i, ConvexWeights (w i))
    (f : ι → ι → Corner → Corner → ℝ) (current e : ι → ι → ℝ)
    (hpair : ∀ i j, i < j → (∑ a, w i a * ∑ b, w j b * f i j a b) ≤
      current i j + (e i j + e j i)) :
    (∑ v : ι → Corner, productWeight w v * pairEnergy (fun i j => f i j (v i) (v j))) -
      pairEnergy current ≤ ∑ i, ∑ j, if i ≠ j then e i j else 0 := by
  classical
  apply sub_le_iff_le_add.mpr
  calc
    _ = ∑ v : ι → Corner, ∑ i, ∑ j,
        if i < j then productWeight w v * f i j (v i) (v j) else 0 := by
      simp_rw [pairEnergy, Finset.mul_sum, mul_ite, mul_zero]
    _ = ∑ i, ∑ j, if i < j then
        ∑ v : ι → Corner, productWeight w v * f i j (v i) (v j) else 0 := by
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun i _ => ?_
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun j _ => ?_
      by_cases h : i < j <;> simp [h]
    _ ≤ pairEnergy (fun i j => current i j + (e i j + e j i)) := by
      unfold pairEnergy
      refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
      by_cases h : i < j
      · simp only [h, ite_true]
        rw [productWeight_pairAverage w hw h.ne]
        exact hpair i j h
      · simp [h]
    _ = _ := by
      have splitPair (i j : ι) :
          (if i < j then current i j + (e i j + e j i) else 0) =
            (if i < j then current i j else 0) + (if i < j then e i j + e j i else 0) := by
        by_cases h : i < j <;> simp [h]
      have h : pairEnergy (fun i j => current i j + (e i j + e j i)) =
          pairEnergy current + pairEnergy (fun i j => e i j + e j i) := by
        unfold pairEnergy
        simp_rw [splitPair, Finset.sum_add_distrib]
      rw [h, directed_sum, add_comm]

private theorem directedReplacement : G5_2 := by
  intro B hB i v hv w hw j z hij hz k hk
  by_cases hi : i = Fin.last 4
  · subst i
    have hv' := Tasks.G5.Task_G5_4.eq_northPole_of_inComponent_last B hv
    subst v
    simp only [directedErrorWith, true_or, ite_true, Block.sphereCorner,
      Fin.lastCases_last, ← Finset.sum_mul, hw.1.2, one_mul, sub_self, le_refl]
  simpa only [EnergyComponent.ofBlock, EnergyComponent.dotBound, EnergyComponent.cornerDot,
    EnergyComponent.diameterSq, Bool.or_eq_true, decide_eq_true_eq, directedErrorWith, hi,
    hij, or_false, false_or, ite_false, replacementError, dotBoundWith, Block.diameterSq] using
    lemma93_components_of_weights (EnergyComponent.ofBlock B hB i) (EnergyComponent.ofBlock B hB j)
      v z hv hz w hw.1 hw.2 k hk

/-- Lemma 9.1 (E1). A single averaging system on the block works for every
partner and every basis potential. The chosen weights realize the hull bound. -/
theorem lemma91_averaging (B : Block) (hB : B.admissible) :
    ∃ w : (i : Fin 5) → {v : UnitSphere // InComponent B i v} → Corner → ℝ,
      (∀ i v, HullWeights B i v.val (w i v)) ∧
      ∀ (i j : Fin 5) (v : {v : UnitSphere // InComponent B i v})
        (z : UnitSphere), i ≠ j → InComponent B j z → ∀ k : ℕ, 1 ≤ k →
        (∑ a, w i v a * directedPotential k (chordSq (B.sphereCorner i a) z)) -
          directedPotential k (chordSq v.val z) ≤ directedErrorWith Block.delta B k i j := by
  let w (i : Fin 5) (v : {v : UnitSphere // InComponent B i v}) :=
    paperBlockWeights B i v.val
  have hw (i : Fin 5) (v : {v : UnitSphere // InComponent B i v}) :
      HullWeights B i v.val (w i v) := paperBlockWeights_spec B hB i v.val v.property
  exact ⟨w, hw, fun i j v z hij hz k hk =>
    directedReplacement B hB i v.val v.property (w i v) (hw i v) j z hij hz k hk⟩

/-- Theorem 8.1 in pointwise form. -/
theorem theorem81_pointwise : EnergyBlockLowerBound :=
  energyBlockLowerBound_of_hull_and_replacement closestHull directedReplacement

/-- Theorem 8.1 expressed with the attained minimum of the energy on the block. -/
theorem theorem81 (B : Block) (m : ℕ) (c : ℕ → ℕ) (hB : B.admissible) (v : ℝ)
    (hv : IsLeast {e : ℝ | ∃ p, B.contains p ∧ energy (mixedPotential m c) (avatar p) = e} v) :
    B.minVertexEnergy (mixedPotential m c) - B.energyError m c ≤ v := by
  obtain ⟨p, hp, rfl⟩ := hv.1
  exact theorem81_pointwise B m c p hB hp

/-- Lemma 9.6 with the upper and lower endpoints of the data as inputs. -/
theorem lemma96 {ι : Type*} [Fintype ι] (w x : ι → ℝ) (m M : ℝ) (k : ℕ)
    (hk : 2 ≤ k) (hm : 0 ≤ m) (hmM : m ≤ M) (hw : ∀ i, 0 ≤ w i)
    (hwSum : ∑ i, w i = 1) (hx : ∀ i, x i ∈ Set.Icc m M) :
    let u := ∑ i, w i * x i
    0 ≤ (∑ i, w i * x i ^ k) - u ^ k ∧
      (∑ i, w i * x i ^ k) - u ^ k ≤
        ((k : ℝ) * (k - 1 : ℕ) / 8) * M ^ (k - 2) * (M - m) ^ 2 := by
  obtain ⟨n, rfl⟩ : ∃ n : ℕ, k = n + 2 := ⟨k - 2, by omega⟩
  have he₁ : n + 2 - 1 = n + 1 := by omega
  have he₂ : n + 2 - 2 = n := by omega
  simpa only [he₁, he₂, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat] using
    lemma96_via_support w x m M n hm hmM hw hwSum hx

/-- Lemma 9.4 when the potential is minus the affine chord base. -/
theorem lemma94_linear (w x : Corner → ℝ) :
    (∑ a, w a * (-x a)) - (-(∑ a, w a * x a)) = 0 := by
  simp only [mul_neg, Finset.sum_neg_distrib, sub_self]

/-- Lemma 9.7, in the paper's diameter and chord-length variables. -/
theorem lemma97 (D d : ℝ) (hD : 0 < D) (hd : d ∈ Set.Icc (0 : ℝ) D) :
    (D - Real.sqrt (D ^ 2 - d ^ 2)) / 2 ≤ chiSq D (d ^ 2) :=
  lemma97_via_homogeneity D d hD hd

/-- Lemma 9.5 (E12) for the two nonnegative bases along the replacement segment. -/
theorem lemma95_powers (k : ℕ) (_hk : 1 ≤ k) (u y T δ : ℝ)
    (hu : u ∈ Set.Icc (0 : ℝ) T) (hy : y ∈ Set.Icc (0 : ℝ) T)
    (hmove : |u - y| ≤ 2 * δ) :
    u ^ k - y ^ k ≤ 2 * (k : ℝ) * T ^ (k - 1) * δ := by
  have hδ : 0 ≤ δ := by linarith [(abs_nonneg (u - y)).trans hmove]
  exact Tasks.G5.Task_G5_2.DirectedReplacement.replacementSegmentPowers k u y T δ δ
    hu hy hδ le_rfl hmove

/-- Lemma 9.4 (E11) for the nonnegative bases at the component vertices. -/
theorem lemma94_powers (w x : Corner → ℝ) (m M T d : ℝ) (n : ℕ)
    (hw : ConvexWeights w) (hm : 0 ≤ m) (hmM : m ≤ M) (hMT : M ≤ T)
    (hx : ∀ a, x a ∈ Set.Icc m M) (hspan : (M - m) ^ 2 ≤ 4 * d ^ 2) :
    (∑ a, w a * x a ^ (n + 2)) - (∑ a, w a * x a) ^ (n + 2) ≤
      ((n + 2 : ℝ) * (n + 1) / 2) * T ^ n * d ^ 2 := by
  have hM : 0 ≤ M := hm.trans hmM
  have hT : 0 ≤ T := hM.trans hMT
  calc
    _ ≤ ((n + 2 : ℝ) * (n + 1) / 8) * M ^ n * (M - m) ^ 2 :=
      (lemma96_via_support w x m M n hm hmM hw.1 hw.2 hx).2
    _ ≤ ((n + 2 : ℝ) * (n + 1) / 8) * T ^ n * (4 * d ^ 2) := by gcongr
    _ = _ := by ring

/-- Lemma 9.3 (E1′) for the powers, from E11 and E12. -/
theorem lemma93_powers (w x : Corner → ℝ) (m M T d δ y : ℝ) (n : ℕ)
    (hw : ConvexWeights w) (hm : 0 ≤ m) (hmM : m ≤ M) (hMT : M ≤ T)
    (hx : ∀ a, x a ∈ Set.Icc m M) (hspan : (M - m) ^ 2 ≤ 4 * d ^ 2)
    (hu : (∑ a, w a * x a) ∈ Set.Icc (0 : ℝ) T) (hy : y ∈ Set.Icc (0 : ℝ) T)
    (hmove : |(∑ a, w a * x a) - y| ≤ 2 * δ) :
    (∑ a, w a * x a ^ (n + 2)) - y ^ (n + 2) ≤
      ((n + 2 : ℝ) * (n + 1) / 2) * T ^ n * d ^ 2 +
        2 * (n + 2 : ℝ) * T ^ (n + 1) * δ := by
  have h₁ := lemma94_powers w x m M T d n hw hm hmM hMT hx hspan
  have h₂ := lemma95_powers (n + 2) (by omega) (∑ a, w a * x a) y T δ hu hy hmove
  rw [show n + 2 - 1 = n + 1 by omega, Nat.cast_add, Nat.cast_ofNat] at h₂
  linarith only [h₁, h₂]

end FivePointEnergy.PaperV4
