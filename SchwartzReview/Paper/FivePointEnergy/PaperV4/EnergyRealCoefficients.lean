module

public import FivePointEnergy.PaperV4.EnergyRadius
public import FivePointEnergy.PaperV4.BlockMinima

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open Contracts TaskStatements.G5
open Tasks.G5.Task_G5_2.DirectedReplacement
open scoped BigOperators

/-- Finite hybrid of the signed first basis potential and positive powers in §8.1. -/
def realHybridPotential (K : Finset ℕ) (c : ℕ → ℝ) (s : ℝ) : ℝ :=
  ∑ k ∈ K, c k * directedPotential k s

/-- Equation (121) with arbitrary real coefficients of finite support. -/
def realHybridError (B : Block) (K : Finset ℕ) (c : ℕ → ℝ) : ℝ :=
  ∑ k ∈ K, c k * ∑ i : Fin 5, ∑ j : Fin 5, directedErrorWith Block.delta B k i j

private theorem componentError_eq (B : Block) (hB : B.admissible) (k : ℕ) (i j : Fin 5) :
    (if i ≠ j then
      replacementError k
        (2 + 2 * (EnergyComponent.ofBlock B hB i).dotBound (EnergyComponent.ofBlock B hB j))
        (EnergyComponent.ofBlock B hB i).diameterSq (EnergyComponent.ofBlock B hB i).delta
    else 0) = directedErrorWith Block.delta B k i j := by
  by_cases hij : i = j
  · simp [hij, directedErrorWith]
  by_cases hi : i = Fin.last 4
  · have hij' : Fin.last 4 ≠ j := hi ▸ hij
    rw [hi, ite_eq_left hij', directedErrorWith, ite_eq_left (Or.inl rfl)]
    have hdiam : (EnergyComponent.ofBlock B hB (Fin.last 4)).diameterSq = 0 := by
      change B.diameterSq (Fin.last 4) = 0
      unfold Block.diameterSq
      simp_rw [Tasks.G5.Task_G5_4.sphereCorner_last]
      simp [chordSq, maxOver]
    have hdelta : (EnergyComponent.ofBlock B hB (Fin.last 4)).delta = 0 := by
      change B.delta (Fin.last 4) = 0
      rw [Block.delta, ite_eq_left rfl]
    rw [hdiam, hdelta]
    by_cases hk : k = 1 <;> simp [replacementError, hk]
  · rw [ite_eq_left hij, directedErrorWith, ite_eq_right (not_or_intro hi hij)]
    simp [replacementError, EnergyComponent.ofBlock,
      EnergyComponent.diameterSq, EnergyComponent.dotBound, EnergyComponent.cornerDot,
      dotBoundWith, Block.diameterSq, Bool.or_eq_true]

private theorem continuous_realHybridPotential (K : Finset ℕ) (c : ℕ → ℝ) :
    Continuous (realHybridPotential K c) := by
  unfold realHybridPotential
  apply continuous_finsetSum
  intro k _
  apply continuous_const.mul
  have hG (n : ℕ) : Continuous (G n) := (continuous_const.sub continuous_id).pow n
  by_cases hk : k = 1
  · subst k
    change Continuous (fun s => directedPotential 1 s)
    simp only [directedPotential]
    exact (hG 1).neg
  · change Continuous (fun s => directedPotential k s)
    simp only [directedPotential, hk, ite_false]
    exact hG k

/-- Pointwise form of Theorem 8.1 for nonnegative real coefficients. -/
theorem theorem81_realCoefficients_pointwise (B : Block) (hB : B.admissible) (K : Finset ℕ)
    (c : ℕ → ℝ) (hc : ∀ k ∈ K, 1 ≤ k ∧ 0 ≤ c k) (p : Parameters) (hp : B.contains p) :
    B.minVertexEnergy (realHybridPotential K c) - realHybridError B K c ≤
      energy (realHybridPotential K c) (avatar p) := by
  let Q := EnergyComponent.ofBlock B hB
  have hz (i : Fin 5) : avatar p i ∈ (Q i).points := avatar_inComponent B hp i
  obtain ⟨a, ha⟩ := theorem81_components Q (avatar p) hz K c hc
  let a' : Fin 4 → Corner := fun i => a i.castSucc
  have hvertex : (fun i => (Q i).vertex (a i)) = avatar (B.vertex a') := by
    funext i
    refine Fin.lastCases ?_ (fun j => ?_) i
    · change B.sphereCorner (Fin.last 4) (a (Fin.last 4)) =
        avatar (B.vertex a') (Fin.last 4)
      rw [Tasks.G5.Task_G5_4.sphereCorner_last, avatar_last]
    · rw [avatar_castSucc, show (Q j.castSucc).vertex = B.sphereCorner j.castSucc from rfl,
        Block.sphereCorner, Fin.lastCases_castSucc]
      rfl
  change energy (realHybridPotential K c) (fun i => (Q i).vertex (a i)) ≤
    energy (realHybridPotential K c) (avatar p) + _ at ha
  rw [hvertex] at ha
  dsimp only [Q] at ha
  simp_rw [componentError_eq] at ha
  have hle := (blockVertexEnergy_isLeast B (realHybridPotential K c)).2 ⟨a', rfl⟩
  linarith [show realHybridError B K c =
    (∑ k ∈ K, c k * ∑ i : Fin 5, ∑ j : Fin 5, directedErrorWith Block.delta B k i j) from rfl]

/-- Theorem 8.1 with attained minima and nonnegative real coefficients. -/
theorem theorem81_realCoefficients (B : Block) (hB : B.admissible) (K : Finset ℕ)
    (c : ℕ → ℝ) (hc : ∀ k ∈ K, 1 ≤ k ∧ 0 ≤ c k) :
    ∃ v, IsLeast {e : ℝ | ∃ p, B.contains p ∧ energy (realHybridPotential K c) (avatar p) = e} v ∧
      B.minVertexEnergy (realHybridPotential K c) - realHybridError B K c ≤ v := by
  obtain ⟨v, hv⟩ := blockEnergy_exists_isLeast B hB (continuous_realHybridPotential K c)
  obtain ⟨p, hp, he⟩ := hv.1
  exact ⟨v, hv, he ▸ theorem81_realCoefficients_pointwise B hB K c hc p hp⟩

/-- The powers occurring in the original integer-coefficient version. -/
def hybridDegrees (m : ℕ) : Finset ℕ :=
  insert 1 ((Finset.range (m + 1)).filter (fun k => 2 ≤ k))

theorem realHybrid_integerSpecialization (B : Block) (m : ℕ) (c : ℕ → ℕ) :
    (∀ k ∈ hybridDegrees m, 1 ≤ k ∧ 0 ≤ (c k : ℝ)) ∧
    realHybridPotential (hybridDegrees m) (fun k => (c k : ℝ)) = mixedPotential m c ∧
    realHybridError B (hybridDegrees m) (fun k => (c k : ℝ)) = B.energyError m c := by
  let S := (Finset.range (m + 1)).filter (fun k => 2 ≤ k)
  have hdeg {k : ℕ} (hk : k ∈ S) : 2 ≤ k := (Finset.mem_filter.mp hk).2
  have h1 : 1 ∉ S := fun h => (by decide : ¬ 2 ≤ (1 : ℕ)) (hdeg h)
  refine ⟨?_, ?_, ?_⟩
  · intro k hk
    change k ∈ insert 1 S at hk
    rcases Finset.mem_insert.mp hk with rfl | h
    · exact ⟨le_rfl, Nat.cast_nonneg _⟩
    · exact ⟨(by decide : 1 ≤ (2 : ℕ)).trans (hdeg h), Nat.cast_nonneg _⟩
  · funext s
    change (∑ k ∈ insert 1 S, (c k : ℝ) * directedPotential k s) = mixedPotential m c s
    rw [Finset.sum_insert h1, mixedPotential]
    rw [show directedPotential 1 s = -G 1 s from rfl, mul_neg, neg_mul]
    congr 1
    apply Finset.sum_congr rfl
    intro k hk
    have := hdeg hk
    have hne : k ≠ 1 := by omega
    simp [directedPotential, hne]
  · change (∑ k ∈ insert 1 S, (c k : ℝ) * ∑ i : Fin 5, ∑ j : Fin 5,
      directedErrorWith Block.delta B k i j) = B.energyError m c
    rw [Finset.sum_insert h1]
    rfl

end FivePointEnergy.PaperV4
