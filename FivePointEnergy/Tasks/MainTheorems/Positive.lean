module

public import FivePointEnergy.TaskStatements.G0
import FivePointEnergy.Tasks.AnalyticalTheorems
import FivePointEnergy.Tasks.G1.Task_G1_4
import FivePointEnergy.Tasks.G2.Task_G2_5
import FivePointEnergy.Tasks.G4.Task_G4_2
import FivePointEnergy.Tasks.G4.Task_G4_6
import FivePointEnergy.Tasks.G4.Task_G4_9
import FivePointEnergy.Tasks.G6.Task_G6_6
import FivePointEnergy.Tasks.G6.Task_G6_7
import FivePointEnergy.Tasks.G6.Task_G6_8
import FivePointEnergy.Tasks.G6.Task_G6_9
import FivePointEnergy.Tasks.G6.Task_G6_10

namespace FivePointEnergy.Tasks.MainTheorems

open FivePointEnergy.Contracts FivePointEnergy.TaskStatements.G0
open FivePointEnergy.Tasks.G6

/-- The positive-exponent phase transition and the closed right endpoint. -/
public theorem positive : AuxiliaryComparisons ∧ PhaseTransition ∧ UpperEndpoint :=
  AnalyticalTheorems.positive_from_comparisons
    G1.Task_G1_4.closedProof G2.Task_G2_5.proof G4.Task_G4_2.proof G4.Task_G4_9.proof.2
    G4.Task_G4_6.closedProof Task_G6_6.proof Task_G6_7.proof Task_G6_8.proof
    Task_G6_9.proof Task_G6_10.proof

end FivePointEnergy.Tasks.MainTheorems
