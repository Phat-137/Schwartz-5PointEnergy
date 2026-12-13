module

public import FivePointEnergy.PaperV4.EnergyProjection

/-! The geometric statements of Lemmas 9.4 and 9.5 in Schwartz v4. -/

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open Contracts TaskStatements.G5
open Tasks.G5.Task_G5_2.DirectedReplacement (base replacementSegmentPowers)
open scoped BigOperators InnerProductSpace

/-- Equation (140) at the source component's chosen hull point. The first
basis potential is `Γ₁ = -G₁`. -/
def energyXBullet (Q : EnergyComponent) (v z : UnitSphere) (k : ℕ) : ℝ :=
  let x := base (Q.weighted (Q.weights v)) z
  if k = 1 then -x else x ^ k

/-- On an actual component, equation (140) uses the unique nearest point in
its spherical vertex hull. -/
theorem energyXBullet_of_nearest (B : Block) (hB : B.admissible) (i : Fin 5)
    (v z : UnitSphere) (k : ℕ) (p : E3)
    (hp : p ∈ convexHull ℝ (Set.range fun a : Corner => (B.sphereCorner i a : E3)))
    (hmin : ∀ q ∈ convexHull ℝ (Set.range fun a : Corner => (B.sphereCorner i a : E3)),
      ‖(v : E3) - p‖ ≤ ‖(v : E3) - q‖) :
    energyXBullet (EnergyComponent.ofBlock B hB i) v z k =
      if k = 1 then -(2 + 2 * ⟪p, (z : E3)⟫_ℝ) else (2 + 2 * ⟪p, (z : E3)⟫_ℝ) ^ k := by
  have he := (paperBlockWeights_nearestPoint B hB i v).2.2 p hp hmin
  change (if k = 1 then -base (weightedCorner B i (paperBlockWeights B i v)) z
    else base (weightedCorner B i (paperBlockWeights B i v)) z ^ k) = _
  rw [← he]
  rfl

private theorem chordBase_eq (v z : UnitSphere) : base (v : E3) z = 4 - chordSq v z := by
  simp only [base, chordSq, dist_eq_norm, norm_sub_sq_real, SphericalGeometry.sphere_norm]
  ring

private theorem chordBase_nonneg (v z : UnitSphere) : 0 ≤ base (v : E3) z := by
  rw [chordBase_eq]
  exact sub_nonneg.mpr (chordSq_le_four v z)

private theorem chordBase_difference (x y : E3) (z : UnitSphere) :
    |base x z - base y z| ≤ 2 * ‖x - y‖ := by
  have he : base x z - base y z = 2 * ⟪x - y, (z : E3)⟫_ℝ := by
    simp only [base, inner_sub_left]
    ring
  rw [he, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
  apply mul_le_mul_of_nonneg_left _ (by norm_num)
  simpa only [SphericalGeometry.sphere_norm, mul_one] using abs_real_inner_le_norm (x - y) (z : E3)

private theorem chordBase_mean (Q : EnergyComponent) (w : Corner → ℝ) (hw : ConvexWeights w)
    (z : UnitSphere) : base (Q.weighted w) z = ∑ a, w a * base (Q.vertex a : E3) z := by
  simp only [base, EnergyComponent.weighted, sum_inner, real_inner_smul_left,
    mul_add, Finset.sum_add_distrib, ← Finset.sum_mul, hw.2, one_mul, Finset.mul_sum]
  congr 1
  exact Finset.sum_congr rfl (fun a _ => by ring)

private theorem chordBase_upper (Q R : EnergyComponent) (v z : UnitSphere)
    (hv : v ∈ Q.points) (hz : z ∈ R.points) :
    base (v : E3) z ≤ 2 + 2 * Q.dotBound R := by
  have h := lemma99_components Q R v z hv hz (Q.weights v) (R.weights z)
    (Q.weights_convex v hv) (R.weights_convex z hz) (Q.weights_distance v hv)
    (R.weights_distance z hz) 1 1 (by norm_num) (by norm_num)
  simp only [EnergyComponent.segmentPoint, one_smul, add_sub_cancel] at h
  unfold base
  linarith

private theorem lemma94_for_components (Q R : EnergyComponent) (v z : UnitSphere)
    (hv : v ∈ Q.points) (hz : z ∈ R.points) (k : ℕ) (hk : 1 ≤ k) :
    let T := 2 + 2 * Q.dotBound R
    let e := (∑ a, Q.weights v a * directedPotential k (chordSq (Q.vertex a) z)) -
      energyXBullet Q v z k
    e ≤ (k : ℝ) * (k - 1 : ℕ) / 2 * T ^ (k - 2) * Q.diameterSq ∧
      (k = 1 → e = 0) := by
  classical
  let w := Q.weights v
  let x (a : Corner) := base (Q.vertex a : E3) z
  let T := 2 + 2 * Q.dotBound R
  have hw := Q.weights_convex v hv
  have hmean : base (Q.weighted w) z = ∑ a, w a * x a := chordBase_mean Q w hw z
  by_cases h1 : k = 1
  · subst k
    have hzero : (∑ a, w a * directedPotential 1 (chordSq (Q.vertex a) z)) -
        energyXBullet Q v z 1 = 0 := by
      simp [directedPotential, G, ← chordBase_eq, energyXBullet, hmean, w, x]
    exact ⟨by simp [hzero, w], fun _ => hzero⟩
  obtain ⟨n, rfl⟩ : ∃ n, k = n + 2 := ⟨k - 2, by omega⟩
  have hne : n + 2 ≠ 1 := by omega
  refine ⟨?_, fun h => (hne h).elim⟩
  obtain ⟨a, _, ha⟩ := Finset.exists_min_image Finset.univ x Finset.univ_nonempty
  obtain ⟨b, _, hb⟩ := Finset.exists_max_image Finset.univ x Finset.univ_nonempty
  have hx (c : Corner) : x c ∈ Set.Icc (x a) (x b) :=
    ⟨ha c (Finset.mem_univ c), hb c (Finset.mem_univ c)⟩
  have hdiam : chordSq (Q.vertex b) (Q.vertex a) ≤ Q.diameterSq :=
    Tasks.G5.Task_G5_4.le_maxOver
      (fun p : Corner × Corner => chordSq (Q.vertex p.1) (Q.vertex p.2)) (b, a)
  have hD : 0 ≤ Q.diameterSq := (chordSq_nonneg _ _).trans hdiam
  have hspan : (x b - x a) ^ 2 ≤ 4 * (Real.sqrt Q.diameterSq) ^ 2 := by
    have h := chordBase_difference (Q.vertex b : E3) (Q.vertex a : E3) z
    change |x b - x a| ≤ 2 * ‖(Q.vertex b : E3) - (Q.vertex a : E3)‖ at h
    rw [abs_of_nonneg (sub_nonneg.mpr (hx b).1)] at h
    have hs := pow_le_pow_left₀ (sub_nonneg.mpr (hx b).1) h 2
    rw [chordSq, dist_eq_norm] at hdiam
    rw [Real.sq_sqrt hD]
    nlinarith only [hs, hdiam]
  have he := lemma94_powers w x (x a) (x b) T (Real.sqrt Q.diameterSq) n hw
    (chordBase_nonneg _ _) (hx b).1 (chordBase_upper Q R _ z (Q.vertex_mem b) hz) hx hspan
  rw [show n + 2 - 1 = n + 1 by omega, show n + 2 - 2 = n by omega]
  simpa only [directedPotential, hne, ite_false, G, ← chordBase_eq, energyXBullet, hmean, w, x, T,
    Real.sq_sqrt hD, Nat.cast_add, Nat.cast_one, Nat.cast_ofNat] using he

/-- Lemma 9.4 (E11). The two components belong to independently chosen
acceptable blocks. The signed linear basis has exactly zero flat error. -/
theorem lemma94_geometric (B C : Block) (hB : B.admissible) (hC : C.admissible)
    (i j : Fin 5) (v z : UnitSphere) (hv : InComponent B i v) (hz : InComponent C j z)
    (k : ℕ) (hk : 1 ≤ k) :
    let Q := EnergyComponent.ofBlock B hB i
    let R := EnergyComponent.ofBlock C hC j
    let T := 2 + 2 * Q.dotBound R
    let e := (∑ a, paperBlockWeights B i v a * directedPotential k (chordSq (B.sphereCorner i a) z)) -
      energyXBullet Q v z k
    e ≤ (k : ℝ) * (k - 1 : ℕ) / 2 * T ^ (k - 2) * B.diameterSq i ∧
      (k = 1 → e = 0) :=
  lemma94_for_components (EnergyComponent.ofBlock B hB i) (EnergyComponent.ofBlock C hC j)
    v z hv hz k hk

private theorem lemma95_for_components (Q R : EnergyComponent) (v z : UnitSphere)
    (hv : v ∈ Q.points) (hz : z ∈ R.points) (k : ℕ) :
    let T := 2 + 2 * Q.dotBound R
    energyXBullet Q v z k - directedPotential k (chordSq v z) ≤
      2 * (k : ℝ) * T ^ (k - 1) * Q.delta := by
  dsimp only
  let w := Q.weights v
  let u := base (Q.weighted w) z
  let y := base (v : E3) z
  let T := 2 + 2 * Q.dotBound R
  let L := ‖(v : E3) - Q.weighted w‖
  have hw := Q.weights_convex v hv
  have hmean : u = ∑ a, w a * base (Q.vertex a : E3) z := chordBase_mean Q w hw z
  have hu : u ∈ Set.Icc (0 : ℝ) T := by
    rw [hmean]
    refine ⟨Finset.sum_nonneg (fun a _ => mul_nonneg (hw.1 a) (chordBase_nonneg _ _)), ?_⟩
    calc
      _ ≤ ∑ a, w a * T := Finset.sum_le_sum fun a _ =>
        mul_le_mul_of_nonneg_left (chordBase_upper Q R _ z (Q.vertex_mem a) hz) (hw.1 a)
      _ = T := by rw [← Finset.sum_mul, hw.2, one_mul]
  have hy : y ∈ Set.Icc (0 : ℝ) T := ⟨chordBase_nonneg _ _, chordBase_upper Q R v z hv hz⟩
  have hLδ : L ≤ Q.delta := Q.weights_distance v hv
  have hmove : |u - y| ≤ 2 * L := by
    rw [show L = ‖Q.weighted w - (v : E3)‖ from norm_sub_rev _ _]
    exact chordBase_difference (Q.weighted w) v z
  by_cases h1 : k = 1
  · subst k
    have h : -u - (-y) ≤ 2 * Q.delta := by
      calc
        -u - (-y) = -(u - y) := by ring
        _ ≤ |u - y| := neg_le_abs _
        _ ≤ 2 * Q.delta := hmove.trans (by gcongr)
    simpa [energyXBullet, directedPotential, G, ← chordBase_eq, u, y, w] using h
  have h := replacementSegmentPowers k u y T L Q.delta hu hy (norm_nonneg _) hLδ hmove
  simpa only [energyXBullet, directedPotential, h1, ite_false, G, ← chordBase_eq, u, w, y, T]
    using h

/-- Lemma 9.5 (E12), with the flat and spherical energies at the actual
points and the original directed displacement error. -/
theorem lemma95_geometric (B C : Block) (hB : B.admissible) (hC : C.admissible)
    (i j : Fin 5) (v z : UnitSphere) (hv : InComponent B i v) (hz : InComponent C j z)
    (k : ℕ) (_hk : 1 ≤ k) :
    let Q := EnergyComponent.ofBlock B hB i
    let R := EnergyComponent.ofBlock C hC j
    let T := 2 + 2 * Q.dotBound R
    energyXBullet Q v z k - directedPotential k (chordSq v z) ≤
      2 * (k : ℝ) * T ^ (k - 1) * B.delta i :=
  lemma95_for_components (EnergyComponent.ofBlock B hB i) (EnergyComponent.ofBlock C hC j) v z hv hz k

end FivePointEnergy.PaperV4
