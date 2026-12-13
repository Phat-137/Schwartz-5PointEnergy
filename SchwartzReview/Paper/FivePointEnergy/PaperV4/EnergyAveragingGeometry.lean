module

public import FivePointEnergy.PaperV4.EnergyProjection
public import FivePointEnergy.PaperV4.EnergyRealCoefficients

/-! The mixture in (125) and the geometric statements of Lemmas 9.8 and 9.9. -/

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open Contracts TaskStatements.G5
open Tasks.G5.Task_G5_2.DirectedReplacement (replacementError)
open scoped BigOperators InnerProductSpace

/-- Equation (125) for a nonnegative finite mixture of basis potentials.
The same averaging weights apply to every term of the mixture. -/
theorem componentHybridAverage {ι : Type*} [Fintype ι] [LinearOrder ι]
    (Q : ι → EnergyComponent) (z : ι → UnitSphere) (hz : ∀ i, z i ∈ (Q i).points)
    (K : Finset ℕ) (c : ℕ → ℝ) (hc : ∀ k ∈ K, 1 ≤ k ∧ 0 ≤ c k) :
    let w (i : ι) := (Q i).weights (z i)
    let E (p : ι → UnitSphere) := pairEnergy (fun i j => realHybridPotential K c (chordSq (p i) (p j)))
    let ε (i j : ι) := ∑ k ∈ K, c k * replacementError k
      (2 + 2 * (Q i).dotBound (Q j)) (Q i).diameterSq (Q i).delta
    (∑ a : ι → Corner, productWeight w a * E (fun i => (Q i).vertex (a i))) - E z ≤
      ∑ i, ∑ j, if i ≠ j then ε i j else 0 := by
  classical
  let w (i : ι) := (Q i).weights (z i)
  let E (p : ι → UnitSphere) := pairEnergy (fun i j => realHybridPotential K c (chordSq (p i) (p j)))
  let Eb (k : ℕ) (p : ι → UnitSphere) :=
    pairEnergy (fun i j => directedPotential k (chordSq (p i) (p j)))
  let V (a : ι → Corner) (i : ι) := (Q i).vertex (a i)
  let d (k : ℕ) (i j : ι) :=
    replacementError k (2 + 2 * (Q i).dotBound (Q j)) (Q i).diameterSq (Q i).delta
  have he (p : ι → UnitSphere) : E p = ∑ k ∈ K, c k * Eb k p := by
    let f (i j : ι) (k : ℕ) := if i < j then c k * directedPotential k (chordSq (p i) (p j)) else 0
    have hsplit (i j : ι) :
        (if i < j then realHybridPotential K c (chordSq (p i) (p j)) else 0) =
          ∑ k ∈ K, f i j k := by
      by_cases hij : i < j <;> simp [hij, f, realHybridPotential]
    calc
      E p = ∑ i, ∑ j, ∑ k ∈ K, f i j k := by simp only [E, pairEnergy, hsplit]
      _ = ∑ i, ∑ k ∈ K, ∑ j, f i j k := Finset.sum_congr rfl fun _ _ => Finset.sum_comm
      _ = ∑ k ∈ K, ∑ i, ∑ j, f i j k := Finset.sum_comm
      _ = _ := by simp only [f, Eb, pairEnergy, Finset.mul_sum, mul_ite, mul_zero]
  have havg :
      (∑ a, productWeight w a * E (V a)) =
        ∑ k ∈ K, c k * ∑ a, productWeight w a * Eb k (V a) := by
    simp_rw [he, Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => mul_left_comm _ _ _
  have herr :
      (∑ i, ∑ j, if i ≠ j then ∑ k ∈ K, c k * d k i j else 0) =
        ∑ k ∈ K, c k * ∑ i, ∑ j, if i ≠ j then d k i j else 0 := by
    let f (i j : ι) (k : ℕ) := c k * (if i ≠ j then d k i j else 0)
    have hsplit (i j : ι) :
        (if i ≠ j then ∑ k ∈ K, c k * d k i j else 0) = ∑ k ∈ K, f i j k := by
      by_cases hij : i = j <;> simp [hij, f]
    calc
      _ = ∑ i, ∑ j, ∑ k ∈ K, f i j k := by simp only [hsplit]
      _ = ∑ i, ∑ k ∈ K, ∑ j, f i j k := Finset.sum_congr rfl fun _ _ => Finset.sum_comm
      _ = ∑ k ∈ K, ∑ i, ∑ j, f i j k := Finset.sum_comm
      _ = _ := by simp only [f, Finset.mul_sum]
  change (∑ a, productWeight w a * E (V a)) - E z ≤
    ∑ i, ∑ j, if i ≠ j then ∑ k ∈ K, c k * d k i j else 0
  rw [havg, he z, herr, ← Finset.sum_sub_distrib]
  refine Finset.sum_le_sum fun k hk => ?_
  rw [← mul_sub]
  exact mul_le_mul_of_nonneg_left (componentBasisAverage Q z hz k (hc k hk).1) (hc k hk).2

/-- The flat approximation `Q^•` of (111), including repeated vertices. -/
def blockVertexHull (B : Block) (i : Fin 5) : Set E3 :=
  convexHull ℝ (Set.range fun a : Corner => (B.sphereCorner i a : E3))

/-- Lemma 9.8 (G1), with the distance to the convex hull as a set. -/
theorem lemma98_setDistance (B : Block) (hB : B.admissible) (i : Fin 5)
    (v : UnitSphere) (hv : InComponent B i v) :
    Metric.infDist (v : E3) (blockVertexHull B i) ≤ B.delta i := by
  let x := weightedCorner B i (paperBlockWeights B i v)
  have hx : x ∈ blockVertexHull B i := (paperBlockWeights_nearestPoint B hB i v).1
  have hdist : ‖(v : E3) - x‖ ≤ B.delta i :=
    (paperBlockWeights_spec B hB i v hv).2
  exact (Metric.infDist_le_dist_of_mem hx).trans (by simpa only [dist_eq_norm] using hdist)

private theorem nearest_eq_weightedCorner (B : Block) (hB : B.admissible) (i : Fin 5)
    (v : UnitSphere) (p : E3) (hp : p ∈ blockVertexHull B i)
    (hnear : dist (v : E3) p = Metric.infDist (v : E3) (blockVertexHull B i)) :
    p = weightedCorner B i (paperBlockWeights B i v) := by
  apply (paperBlockWeights_nearestPoint B hB i v).2.2 p hp
  intro q hq
  simpa only [dist_eq_norm] using hnear.trans_le (Metric.infDist_le_dist_of_mem hq)

/-- Lemma 9.9 (G2), for points on the two closed segments to their respective
nearest points in the two vertex hulls, with the dot bound of (139). -/
theorem lemma99_nearestSegments (B C : Block) (hB : B.admissible) (hC : C.admissible)
    (i j : Fin 5) (v z : UnitSphere) (hv : InComponent B i v) (hz : InComponent C j z)
    (p q a b : E3) (hp : p ∈ blockVertexHull B i) (hq : q ∈ blockVertexHull C j)
    (hpNear : dist (v : E3) p = Metric.infDist (v : E3) (blockVertexHull B i))
    (hqNear : dist (z : E3) q = Metric.infDist (z : E3) (blockVertexHull C j))
    (ha : a ∈ segment ℝ (v : E3) p) (hb : b ∈ segment ℝ (z : E3) q) :
    ⟪a, b⟫_ℝ ≤ (EnergyComponent.ofBlock B hB i).dotBound (EnergyComponent.ofBlock C hC j) := by
  rw [nearest_eq_weightedCorner B hB i v p hp hpNear, segment_symm, segment_eq_image'] at ha
  rw [nearest_eq_weightedCorner C hC j z q hq hqNear, segment_symm, segment_eq_image'] at hb
  obtain ⟨s, hs, rfl⟩ := ha
  obtain ⟨t, ht, rfl⟩ := hb
  have hvWeight := paperBlockWeights_spec B hB i v hv
  have hzWeight := paperBlockWeights_spec C hC j z hz
  exact lemma99_components (EnergyComponent.ofBlock B hB i) (EnergyComponent.ofBlock C hC j)
    v z hv hz (paperBlockWeights B i v) (paperBlockWeights C j z)
    hvWeight.1 hzWeight.1 hvWeight.2 hzWeight.2 s t hs ht

end FivePointEnergy.PaperV4
