module

public import FivePointEnergy.PaperV4.Calculation
public import FivePointEnergy.PaperV4.B43Assembly
public import FivePointEnergy.PaperV4.PhaseAssembly
public import FivePointEnergy.TaskStatements.G0
import FivePointEnergy.PaperV4.Interpolation
import FivePointEnergy.PaperV4.CriticalAbstractBound
import FivePointEnergy.Tasks.G0.Task_G0_N_A.Assembly
import FivePointEnergy.Tasks.G0.Task_G0_P
import FivePointEnergy.Tasks.G0.Task_G0_2
import FivePointEnergy.Tasks.G0.Task_G0_4.Auxiliary
import FivePointEnergy.Tasks.G1.Task_G1_4
import FivePointEnergy.Tasks.G1.Task_G1_10
import FivePointEnergy.Tasks.G2.Task_G2_N.Hessian
import FivePointEnergy.Tasks.G2.Task_G2_5
import FivePointEnergy.PaperV4.Symmetrization

@[expose] public section

namespace FivePointEnergy.PaperV4

open Contracts
open TaskStatements.G0 (AuxiliaryComparisons GlobalStrict)
open Tasks.G0.Task_G0_N_A.Assembly (cubic_minimizes_iff minimizes_iff_of_globalStrict)

/-- Theorem 1.1 uses an existential quantifier and the open right interval. -/
def Theorem11 : Prop := ∃ s, PhaseTransitionAt s

/-- Theorem 1.2. Configurations are identified up to congruence. -/
def Theorem12 : Prop :=
  ∀ s ∈ Set.Ioo (-2 : ℝ) 0, ∀ X : Config 5,
    Minimizes (riesz s) X ↔ Congruent X tbp

def UniqueTBP (F : ℝ → ℝ) : Prop :=
  ∀ X : Config 5, Minimizes F X ↔ Congruent X tbp

/-- Exactly the six minimizing potentials and the non-minimizing cases of Theorem 1.3. -/
structure Theorem13 : Prop where
  cubic : UniqueTBP (G 3)
  quartic : UniqueTBP (G 4)
  quintic : UniqueTBP (G 5)
  sextic : UniqueTBP (G 6)
  shiftedQuintic : UniqueTBP Auxiliary.g5Flat.potential
  doublySharpDecic : UniqueTBP Auxiliary.g10SharpSharp.potential
  higher : ∀ k : ℕ, 7 ≤ k → ¬ Minimizes (G k) tbp

theorem corollary313 (calculation : Theorem312) : AuxiliaryComparisons :=
  Tasks.G0.Task_G0_4.Auxiliary.auxiliaryComparisons Tasks.G0.Task_G0_2.proof.containment
    Tasks.G2.Task_G2_5.proof
    (TaskStatements.G6.calculation_of_comparisons calculation.quartic calculation.shiftedQuintic
      calculation.sextic calculation.sharpComparison calculation.doublySharpDecic)
    Tasks.G1.Task_G1_10.proof

theorem theorem11 (critical : Theorem39) (calculation : Theorem312) : Theorem11 :=
  phaseTransition_from_regions Tasks.G1.Task_G1_4.closedProof
    (corollary313_regions calculation) (corollary311_region critical)

/-- Theorem 1.1 with the narrower lower bound on the transition exponent. -/
theorem theorem11_narrow (critical : Theorem39) (calculation : Theorem312) :
    ∃ s ∈ Set.Ioo (15 + 24 / 512 : ℝ) sPlus, PhaseTransitionAt s := by
  obtain ⟨s, hphase, t, ht, htie⟩ := phaseTransition_and_tie_from_regions
    Tasks.G1.Task_G1_4.closedProof (corollary313_regions calculation) (corollary311_region critical)
  have hIII := criticalIII_from_C31 (criticalII_iff.mpr critical)
  have hLower := abstract_lower_bound hIII ⟨hphase.1.1.le, hphase.1.2.le⟩ ht htie
  exact ⟨s, ⟨hLower, hphase.1.2⟩, hphase⟩

/-- The phase transition theorem assembled with the coefficient proof of B43. -/
theorem theorem11_from_B43_coefficients (data : B43CoefficientData) (signs : B43CoefficientSigns data)
    (critical : Theorem39) (calculation : Theorem312) : Theorem11 :=
  phaseTransition_from_regions Tasks.G1.Task_G1_4.closedProof (corollary313_regions calculation)
    (corollary311_region_from_symmetrization (symmetrization_of_paper_coefficients data signs) critical)

theorem theorem13 (calculation : Theorem312) (cubic : Theorem315) : Theorem13 := by
  have aux := corollary313 calculation
  refine ⟨cubic_minimizes_iff cubicContainment Tasks.G2.Task_G2_N.localComparison_of_hessian cubic,
    minimizes_iff_of_globalStrict aux.g4, minimizes_iff_of_globalStrict aux.g5,
    minimizes_iff_of_globalStrict aux.g6,
    minimizes_iff_of_globalStrict aux.g5Flat, minimizes_iff_of_globalStrict aux.g10SharpSharp, ?_⟩
  intro k hk hmin
  obtain ⟨hvalid, _, hlt⟩ := Tasks.G0.Task_G0_P.proof k hk
  exact (not_lt_of_ge (hmin.2 _ hvalid)) hlt

private theorem strict_of_uniqueTBP {F : ℝ → ℝ} (h : UniqueTBP F) : GlobalStrict F := by
  intro X hX hne
  have hmin := (h tbp).mpr ⟨LinearIsometryEquiv.refl ℝ E3, Equiv.refl _, fun _ => rfl⟩
  apply lt_of_not_ge
  intro hle
  exact hne ((h X).mp ⟨hX, fun Y hY => hle.trans (hmin.2 Y hY)⟩)

/-- Theorem 1.2 from the cubic and quintic cases of Theorem 1.3 and the
special interpolation of Theorem 3.14. -/
theorem theorem12_from_theorem13 (auxiliary : Theorem13) : Theorem12 := by
  intro s hs
  apply minimizes_iff_of_globalStrict
  intro X hX hne
  exact theorem314 s hs X hX (strict_of_uniqueTBP auxiliary.cubic X hX hne)
    (strict_of_uniqueTBP auxiliary.quintic X hX hne)

theorem theorem12 (calculation : Theorem312) (cubic : Theorem315) : Theorem12 :=
  theorem12_from_theorem13 (theorem13 calculation cubic)

theorem theorem12_and_theorem13 (calculation : Theorem312)
    (cubic : Theorem315) : Theorem12 ∧ Theorem13 :=
  let auxiliary := theorem13 calculation cubic
  ⟨theorem12_from_theorem13 auxiliary, auxiliary⟩

end FivePointEnergy.PaperV4
