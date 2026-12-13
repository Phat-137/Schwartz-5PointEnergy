module

public import FivePointEnergy.TaskStatements.G1
public import FivePointEnergy.Tasks.G1.Paper45
public import FivePointEnergy.PaperV4.CaseOneCore
public import FivePointEnergy.Tasks.G1.Task_G1_4.Energy
import FivePointEnergy.Tasks.G1.Task_G1_10
import FivePointEnergy.Tasks.G1.Task_G1_2
import FivePointEnergy.Tasks.G1.Task_G1_4
import FivePointEnergy.Tasks.G1.Task_G1_N
import FivePointEnergy.Tasks.G0.Task_G0_4.Auxiliary
import Mathlib.Tactic.Linarith

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open Contracts
open TaskStatements.G1
open Tasks.G0.Task_G0_4.Auxiliary (energy_add_mul)

/-- Section 4.2, with inputs written as squared chord lengths. -/
def interpolationPotential (F H : ℝ → ℝ) (a : Fin 5 → ℝ) (u : ℝ) : ℝ :=
  (((a 0 + a 1 * G 1 u) + a 2 * G 2 u) + a 3 * F u) + a 4 * H u

def Forces (F H : ℝ → ℝ) (I : Set ℝ) : Prop :=
  ∀ s ∈ I, ∀ X : Config 5, Valid X → energy F tbp < energy F X →
    energy H tbp < energy H X → energy (riesz s) tbp < energy (riesz s) X

def SpeciallyForces (F H : ℝ → ℝ) (I : Set ℝ) : Prop :=
  ∀ s ∈ I, 0 < s ∧ ∃ a : Fin 5 → ℝ, (∀ i : Fin 4, 0 < a i.succ) ∧
    (∀ u ∈ Set.Ioc (0 : ℝ) 4, interpolationPotential F H a u ≤ riesz s u) ∧
    interpolationPotential F H a 2 = riesz s 2 ∧
    interpolationPotential F H a 3 = riesz s 3 ∧
    interpolationPotential F H a 4 = riesz s 4

private theorem energyExpansion (F H : ℝ → ℝ) (a : Fin 5 → ℝ) (X : Config 5) :
    energy (interpolationPotential F H a) X =
      10 * a 0 + a 1 * energy (G 1) X + a 2 * energy (G 2) X +
        a 3 * energy F X + a 4 * energy H X := by
  change energy (fun u => (((a 0 + a 1 * G 1 u) + a 2 * G 2 u) + a 3 * F u) + a 4 * H u) X = _
  rw [energy_add_mul, energy_add_mul, energy_add_mul, energy_add_mul]
  have h : energy (fun _ => a 0) X = 10 * a 0 := by
    norm_num [energy, Fin.sum_univ_five]
    ring
  rw [h]

/-- Lemma 4.2 (A1), with arbitrary auxiliary potentials. -/
theorem lemma42 (F H : ℝ → ℝ) (I : Set ℝ) (h : SpeciallyForces F H I) :
    Forces F H I := by
  intro s hs X hX hF hH
  obtain ⟨_, a, ha, hbound, h2, h3, h4⟩ := h s hs
  have hT : energy (G 2) tbp ≤ energy (G 2) X :=
    (Tasks.G1.Task_G1_10.proof X).1
  have hc1 : 0 < a 1 := ha 0
  have hc2 : 0 < a 2 := ha 1
  have hc3 : 0 < a 3 := ha 2
  have hc4 : 0 < a 4 := ha 3
  have sum_lt : energy (interpolationPotential F H a) tbp <
      energy (interpolationPotential F H a) X := by
    rw [energyExpansion, energyExpansion]
    linarith [mul_le_mul_of_nonneg_left (energy_G1_tbp_le X) hc1.le,
      mul_le_mul_of_nonneg_left hT hc2.le, mul_lt_mul_of_pos_left hF hc3,
      mul_lt_mul_of_pos_left hH hc4]
  have equality : energy (interpolationPotential F H a) tbp = energy (riesz s) tbp := by
    rw [energy_tbp, energy_tbp, h2, h3, h4]
  have lower : energy (interpolationPotential F H a) X ≤ energy (riesz s) X := by
    unfold energy
    refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
    by_cases hij : i < j
    · simp only [ite_eq_left hij]
      have hne : (X i : E3) ≠ (X j : E3) := fun heq => (ne_of_lt hij) (hX (Subtype.ext heq))
      have hpos : 0 < dist (X i : E3) (X j : E3) := dist_pos.mpr hne
      exact hbound _ ⟨by simpa only [chordSq] using sq_pos_of_pos hpos, chordSq_le_four _ _⟩
    · simp [hij]
  rw [← equality]
  exact sum_lt.trans_le lower

/-- Lemma 4.5 (A21). The four nonconstant coefficients are positive
for each of the three matrices and its assigned exponent interval. -/
theorem lemma45 (c : Case) (s : ℝ) (hs : s ∈ c.interval) :
    ∀ i : Fin 4, 0 < coeff c s i.succ :=
  Tasks.G1.Task_G1_2.proof.positive c s hs

/-- Lemma 4.6 (A22). The polynomial has exactly the four specified roots
on the closed interval and each root is simple. -/
theorem lemma46 (c : Case) (s : ℝ) (hs : s ∈ c.interval) :
    FourSimpleRoots (psi s (interpolant c s)) :=
  Tasks.G1.Paper45.roots c s hs

/-- Lemma 4.3 (A2). The case index selects exactly the three pairs of Lemma 4.1. -/
theorem lemma43 (c : Case) :
    SpeciallyForces (Tasks.G1.Task_G1_4.Energy.leftPotential c).potential
      (Tasks.G1.Task_G1_4.Energy.rightPotential c).potential c.interval := by
  intro s hs
  have hspos := Tasks.G1.Task_G1_4.exponent_pos c s hs
  refine ⟨hspos, coeff c s, lemma45 c s hs, ?_⟩
  have eq (u : ℝ) : interpolationPotential (Tasks.G1.Task_G1_4.Energy.leftPotential c).potential
      (Tasks.G1.Task_G1_4.Energy.rightPotential c).potential (coeff c s) u =
      (interpolant c s).eval (4 - u) := by
    cases c <;> simp [interpolationPotential, interpolant, Case.basis, Fin.sum_univ_five,
      Tasks.G1.Task_G1_4.Energy.leftPotential, Tasks.G1.Task_G1_4.Energy.rightPotential,
      Auxiliary.potential, G]
  constructor
  · intro u hu
    have hsq := Real.sq_sqrt hu.1.le
    have hroot : Real.sqrt u ∈ Set.Ioc (0 : ℝ) 2 := by
      refine ⟨Real.sqrt_pos.mpr hu.1, ?_⟩
      nlinarith [Real.sqrt_nonneg u, hu.2]
    have hp := Tasks.G1.Paper45.pointwise_lower c s hs (Real.sqrt u) hroot
    rw [hsq] at hp
    rw [eq]
    exact hp
  · simp only [eq]
    have h2 : (interpolant c s).eval 2 = (2 : ℝ) ^ (-s / 2) := by
      simpa [matchingValue, rhs] using Tasks.G1.Task_G1_1.proof.matching c s (0 : Fin 5)
    have h3 : (interpolant c s).eval 1 = (3 : ℝ) ^ (-s / 2) := by
      simpa [matchingValue, rhs] using Tasks.G1.Task_G1_1.proof.matching c s (1 : Fin 5)
    have h4 : (interpolant c s).eval 0 = (4 : ℝ) ^ (-s / 2) := by
      simpa [matchingValue, rhs] using Tasks.G1.Task_G1_1.proof.matching c s (2 : Fin 5)
    norm_num [riesz, hspos, h2, h3, h4]

/-- Lemma 4.1 (A), obtained from A1 and A2 in the paper's order. -/
theorem lemma41 (c : Case) :
    Forces (Tasks.G1.Task_G1_4.Energy.leftPotential c).potential
      (Tasks.G1.Task_G1_4.Energy.rightPotential c).potential c.interval :=
  lemma42 _ _ _ (lemma43 c)

/-- Theorem 3.14, the negative-exponent interpolation. -/
theorem theorem314 (s : ℝ) (hs : s ∈ Set.Ioo (-2 : ℝ) 0) (X : Config 5) (hX : Valid X)
    (h3 : energy (G 3) tbp < energy (G 3) X) (h5 : energy (G 5) tbp < energy (G 5) X) :
    energy (riesz s) tbp < energy (riesz s) X :=
  Tasks.G1.Task_G1_N.closedProof.compare s hs X hX h3 h5

end FivePointEnergy.PaperV4
