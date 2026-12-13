module

public import FivePointEnergy.PaperV4.Energy
import FivePointEnergy.Tasks.G5.Task_G5_1

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open Contracts TaskStatements.G5
open scoped BigOperators InnerProductSpace

/-- Equation (115) with the diameter of a cut circle bounded using `r`. -/
def radiusSquareError (r : ℝ) (lo hi : Plane) : ℝ :=
  let D := 2 / Real.sqrt (1 + r ^ 2)
  let e (a b : Corner) := chiSq D (chordSq (rectangleVertex lo hi a) (rectangleVertex lo hi b))
  max (e ![false, false] ![true, false]) (e ![false, true] ![true, true]) +
    max (e ![false, false] ![false, true]) (e ![true, false] ![true, true])

/-- The averaging weights of §9.4 for a square, at any radius. -/
def radiusSquareWeights (lo hi : Plane) (v : UnitSphere) : Corner → ℝ :=
  diagonalWeights lo hi (nearestWeights v (rectangleVertex lo hi))

theorem radiusSquareWeights_spec (r : ℝ) (lo hi q : Plane)
    (hbox : ∀ d, -r ≤ lo d ∧ hi d ≤ r ∧ 0 ≤ lo d * hi d)
    (hq : ∀ d, lo d ≤ q d ∧ q d ≤ hi d) :
    let w := radiusSquareWeights lo hi (inverseStereo q)
    ConvexWeights w ∧
      ‖(inverseStereo q : E3) - ∑ a, w a • (rectangleVertex lo hi a : E3)‖ ≤
        radiusSquareError r lo hi := by
  let v := inverseStereo q
  let V (a : Corner) : E3 := rectangleVertex lo hi a
  let W := nearestWeights v (rectangleVertex lo hi)
  have hmin := (nearestHullWeights (v : E3) V).choose_spec
  have hdiag := diagonalWeights_spec lo hi W hmin.1
  have hq' : q = plane (q 0) (q 1) := by
    ext d
    fin_cases d <;> rfl
  obtain ⟨u, hu, hdist⟩ := Tasks.G5.Task_G5_1.square_hull_at_radius (r := r)
    (hq 0).1 (hq 0).2 (hq 1).1 (hq 1).2 (hbox 0).2.2 (hbox 1).2.2
    (sq_le_sq' (hbox 1).1 ((hq 1).1.trans ((hq 1).2.trans (hbox 1).2.1)))
    (sq_le_sq' ((hbox 1).1.trans ((hq 1).1.trans (hq 1).2)) (hbox 1).2.1)
    (sq_le_sq' ((hbox 0).1.trans (hq 0).1) ((hq 0).2.trans (hbox 0).2.1))
  have huHull : (∑ a, u a • V a) ∈ convexHull ℝ (Set.range V) :=
    mem_convexHull_of_exists_fintype u V hu.1 hu.2 (fun a => Set.mem_range_self a) rfl
  have hd : ‖(v : E3) - ∑ a, u a • V a‖ ≤ radiusSquareError r lo hi := by
    change ‖(inverseStereo q : E3) - _‖ ≤ _
    rw [hq']
    exact hdist
  refine ⟨hdiag.1, ?_⟩
  change ‖(v : E3) - ∑ a, diagonalWeights lo hi W a • V a‖ ≤ radiusSquareError r lo hi
  rw [hdiag.2.1]
  exact (hmin.2 _ huHull).trans hd

namespace EnergyComponent

/-- A square in `[-r,r]²` contained in a closed quadrant. -/
def ofSquareAtRadius (r : ℝ) (lo hi : Plane) (hle : ∀ d, lo d ≤ hi d)
    (_hsquare : hi 0 - lo 0 = hi 1 - lo 1)
    (hbox : ∀ d, -r ≤ lo d ∧ hi d ≤ r ∧ 0 ≤ lo d * hi d) : EnergyComponent where
  vertex := rectangleVertex lo hi
  points := {v | ∃ q : Plane, (∀ d, lo d ≤ q d ∧ q d ≤ hi d) ∧ inverseStereo q = v}
  delta := radiusSquareError r lo hi
  weights := radiusSquareWeights lo hi
  isPole := false
  vertex_mem a := by
    refine ⟨WithLp.toLp 2 (fun d => if a d then hi d else lo d), ?_, ?_⟩
    · intro d
      change lo d ≤ (if a d then hi d else lo d) ∧ (if a d then hi d else lo d) ≤ hi d
      cases a d <;> simp [hle d]
    · rw [rectangleVertex]
      congr 1
      ext d
      fin_cases d <;> rfl
  weights_convex v hv := by
    obtain ⟨q, hq, rfl⟩ := hv
    exact (radiusSquareWeights_spec r lo hi q hbox hq).1
  weights_distance v hv := by
    obtain ⟨q, hq, rfl⟩ := hv
    exact (radiusSquareWeights_spec r lo hi q hbox hq).2
  pole_vertex h := by cases h
  pole_point h := by cases h
  height_le v hv := by
    let B := componentBlock 0 0 lo hi
    have h := Tasks.G5.Task_G5_4.inner_northPole_le_poleMax B (k := 1) (y := v) hv
    change ⟪(northPole : E3), (v : E3)⟫_ℝ ≤
      maxOver (fun a => ⟪(northPole : E3), (B.sphereCorner 1 a : E3)⟫_ℝ) at h
    have he (a : Corner) : B.sphereCorner 1 a = rectangleVertex lo hi a :=
      (rectangleVertex_eq_sphereCorner B (1 : Fin 4) a).symm
    simpa only [he] using h

end EnergyComponent

open Tasks.G5.Task_G5_2.DirectedReplacement (replacementError)

/-- Equation (122) summed over the directed pairs of any finite family. -/
theorem componentBasisAverage {ι : Type*} [Fintype ι] [LinearOrder ι]
    (Q : ι → EnergyComponent) (z : ι → UnitSphere) (hz : ∀ i, z i ∈ (Q i).points)
    (k : ℕ) (hk : 1 ≤ k) :
    let w (i : ι) := (Q i).weights (z i)
    let d (i j : ι) := replacementError k (2 + 2 * (Q i).dotBound (Q j))
      (Q i).diameterSq (Q i).delta
    (∑ a : ι → Corner, productWeight w a * pairEnergy
      (fun i j => directedPotential k (chordSq ((Q i).vertex (a i)) ((Q j).vertex (a j))))) -
      pairEnergy (fun i j => directedPotential k (chordSq (z i) (z j))) ≤
      ∑ i, ∑ j, if i ≠ j then d i j else 0 := by
  classical
  dsimp only
  let f (i j : ι) (a b : Corner) := directedPotential k (chordSq ((Q i).vertex a) ((Q j).vertex b))
  let old (i j : ι) := directedPotential k (chordSq (z i) (z j))
  let d (i j : ι) := replacementError k (2 + 2 * (Q i).dotBound (Q j))
    (Q i).diameterSq (Q i).delta
  refine lemma92 (fun i => (Q i).weights (z i)) (fun i => (Q i).weights_convex (z i) (hz i))
    f old d ?_
  intro i j _
  have hav₁ := sub_le_iff_le_add.mp (lemma93_components (Q i) (Q j) (z i) (z j) (hz i) (hz j) k hk)
  have hav₂ (a : Corner) := sub_le_iff_le_add.mp (lemma93_components (Q j) (Q i) (z j)
    ((Q i).vertex a) (hz j) ((Q i).vertex_mem a) k hk)
  have hav₂' (a : Corner) : (∑ b, (Q j).weights (z j) b *
      directedPotential k (chordSq ((Q i).vertex a) ((Q j).vertex b))) ≤
      directedPotential k (chordSq ((Q i).vertex a) (z j)) +
        replacementError k (2 + 2 * (Q j).dotBound (Q i)) (Q j).diameterSq (Q j).delta := by
    rw [add_comm]
    simpa only [chordSq_comm ((Q i).vertex a)] using hav₂ a
  simpa only [add_assoc] using
    lemma91 (fun p q => directedPotential k (chordSq p q)) (z i) (z j) (Q i).vertex (Q j).vertex
      ((Q i).weights (z i)) ((Q j).weights (z j)) ((Q i).weights_convex (z i) (hz i))
      ((Q j).weights_convex (z j) (hz j)) _ _ (by simpa only [add_comm] using hav₁) hav₂'

/-- Pointwise Energy Theorem for independently given components. Applying it to
`EnergyComponent.ofSquareAtRadius` gives the corrected radius form of §8.2. -/
theorem theorem81_components {ι : Type*} [Fintype ι] [LinearOrder ι]
    (Q : ι → EnergyComponent) (z : ι → UnitSphere) (hz : ∀ i, z i ∈ (Q i).points)
    (K : Finset ℕ) (c : ℕ → ℝ) (hc : ∀ k ∈ K, 1 ≤ k ∧ 0 ≤ c k) :
    let F (s : ℝ) := ∑ k ∈ K, c k * directedPotential k s
    let E (v : ι → UnitSphere) := pairEnergy (fun i j => F (chordSq (v i) (v j)))
    ∃ a : ι → Corner,
      E (fun i => (Q i).vertex (a i)) ≤ E z + ∑ k ∈ K, c k *
        ∑ i, ∑ j, if i ≠ j then replacementError k (2 + 2 * (Q i).dotBound (Q j))
          (Q i).diameterSq (Q i).delta else 0 := by
  classical
  dsimp only
  let w (i : ι) := (Q i).weights (z i)
  let E (v : ι → UnitSphere) := pairEnergy (fun i j => ∑ k ∈ K, c k * directedPotential k (chordSq (v i) (v j)))
  let Eb (k : ℕ) (v : ι → UnitSphere) := pairEnergy (fun i j => directedPotential k (chordSq (v i) (v j)))
  let D (k : ℕ) := ∑ i, ∑ j, if i ≠ j then replacementError k (2 + 2 * (Q i).dotBound (Q j))
    (Q i).diameterSq (Q i).delta else 0
  let V (a : ι → Corner) (i : ι) := (Q i).vertex (a i)
  have he (v : ι → UnitSphere) : E v = ∑ k ∈ K, c k * Eb k v := by
    simp only [E, Eb, pairEnergy, Finset.mul_sum, mul_ite, mul_zero]
    have splitSum (i j : ι) :
        (if i < j then (∑ k ∈ K, c k * directedPotential k (chordSq (v i) (v j))) else 0) =
          ∑ k ∈ K, if i < j then c k * directedPotential k (chordSq (v i) (v j)) else 0 := by
      by_cases hij : i < j <;> simp [hij]
    simp_rw [splitSum]
    let f (i j : ι) (k : ℕ) := if i < j then c k * directedPotential k (chordSq (v i) (v j)) else 0
    change (∑ i, ∑ j, ∑ k ∈ K, f i j k) = ∑ k ∈ K, ∑ i, ∑ j, f i j k
    calc
      _ = ∑ i, ∑ k ∈ K, ∑ j, f i j k := Finset.sum_congr rfl fun _ _ => Finset.sum_comm
      _ = _ := Finset.sum_comm
  obtain ⟨a, _, hmin⟩ := Finset.exists_min_image Finset.univ (E ∘ V) Finset.univ_nonempty
  refine ⟨a, ?_⟩
  change E (V a) ≤ E z + ∑ k ∈ K, c k * D k
  calc
    _ = ∑ b : ι → Corner, productWeight w b * E (V a) := by
      rw [← Finset.sum_mul, sum_weights w (fun i => (Q i).weights_convex _ (hz i)), one_mul]
    _ ≤ ∑ b : ι → Corner, productWeight w b * E (V b) := by
      exact Finset.sum_le_sum fun b _ => mul_le_mul_of_nonneg_left (hmin b (Finset.mem_univ b))
        (Finset.prod_nonneg fun i _ => (Q i).weights_convex _ (hz i) |>.1 (b i))
    _ = ∑ k ∈ K, c k * ∑ b : ι → Corner, productWeight w b * Eb k (V b) := by
      simp_rw [he, Finset.mul_sum]
      rw [Finset.sum_comm]
      exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun b _ => mul_left_comm _ _ _
    _ ≤ ∑ k ∈ K, c k * (Eb k z + D k) := by
      refine Finset.sum_le_sum fun k hk => mul_le_mul_of_nonneg_left ?_ (hc k hk).2
      rw [add_comm]
      apply sub_le_iff_le_add.mp
      exact componentBasisAverage Q z hz k (hc k hk).1
    _ = _ := by simp_rw [mul_add, Finset.sum_add_distrib, he]

end FivePointEnergy.PaperV4
