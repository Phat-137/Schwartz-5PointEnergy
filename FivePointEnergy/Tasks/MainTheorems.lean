module

public import FivePointEnergy.TaskStatements.G0
import FivePointEnergy.Tasks.AnalyticalTheorems
import FivePointEnergy.Tasks.G1.Task_G1_4
import FivePointEnergy.Tasks.G1.Task_G1_N
import FivePointEnergy.Tasks.G2.Task_G2_5
import FivePointEnergy.Tasks.G2.Task_G2_N
import FivePointEnergy.Tasks.G4.Task_G4_2
import FivePointEnergy.Tasks.G4.Task_G4_6
import FivePointEnergy.Tasks.G4.Task_G4_9
import FivePointEnergy.Tasks.G6.NumericalTheorems

namespace FivePointEnergy.Tasks.MainTheorems

open FivePointEnergy.Contracts FivePointEnergy.TaskStatements.G0
open FivePointEnergy.Tasks.G6.NumericalTheorems

/-- The positive-exponent phase transition and the closed right endpoint. -/
public theorem positive : AuxiliaryComparisons ∧ PhaseTransition ∧ UpperEndpoint :=
  AnalyticalTheorems.positive_from_comparisons
    G1.Task_G1_4.closedProof G2.Task_G2_5.proof G4.Task_G4_2.proof G4.Task_G4_9.proof.2
    G4.Task_G4_6.closedProof quartic shiftedQuintic sextic sharpDecic doublySharpDecic

/-- The negative-exponent theorem and auxiliary minimizing cases. -/
public theorem negativeAndAuxiliary : G0_N_A :=
  AnalyticalTheorems.negative_and_auxiliary_from_comparisons
    G2.Task_G2_N.proof G1.Task_G1_N.closedProof positive.1 cubic

end FivePointEnergy.Tasks.MainTheorems
