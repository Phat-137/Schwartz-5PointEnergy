module

public import FivePointEnergy.PaperV4.MainResults
import FivePointEnergy.Tasks.G4.Task_G4_9
import FivePointEnergy.Tasks.G6.Task_G6_6
import FivePointEnergy.Tasks.G6.Task_G6_7
import FivePointEnergy.Tasks.G6.Task_G6_8
import FivePointEnergy.Tasks.G6.Task_G6_9
import FivePointEnergy.Tasks.G6.Task_G6_10
import FivePointEnergy.Tasks.G6.Task_G6_N

/-! Entry point for a Lean environment that already contains the accepted numerical modules. -/

public section

namespace FivePointEnergy.PaperV4.RepositoryBridge

theorem theorem39 : Theorem39 := criticalII_iff.mp Tasks.G4.Task_G4_9.proof.2

theorem theorem312 : Theorem312 :=
  theorem312_of_comparisons Tasks.G6.Task_G6_6.proof Tasks.G6.Task_G6_7.proof
    Tasks.G6.Task_G6_8.proof Tasks.G6.Task_G6_9.proof Tasks.G6.Task_G6_10.proof

theorem theorem315 : Theorem315 := Tasks.G6.Task_G6_N.proof

theorem mainTheorems : Theorem11 ∧ Theorem12 ∧ Theorem13 :=
  ⟨PaperV4.theorem11 theorem39 theorem312,
    PaperV4.theorem12_and_theorem13 theorem312 theorem315⟩

/-- The assembled phase transition with the strengthened lower bound from the abstract. -/
theorem phaseTransitionNarrow :
    ∃ s ∈ Set.Ioo (15 + 24 / 512 : ℝ) sPlus, Contracts.PhaseTransitionAt s :=
  PaperV4.theorem11_narrow theorem39 theorem312

end FivePointEnergy.PaperV4.RepositoryBridge
