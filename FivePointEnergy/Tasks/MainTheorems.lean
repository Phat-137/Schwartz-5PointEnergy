module

public import FivePointEnergy.TaskStatements.G0
import FivePointEnergy.Tasks.G0.Task_G0_1
import FivePointEnergy.Tasks.G0.Task_G0_2
import FivePointEnergy.Tasks.G0.Task_G0_3
import FivePointEnergy.Tasks.G0.Task_G0_4
import FivePointEnergy.Tasks.G0.Task_G0_N
import FivePointEnergy.Tasks.G0.Task_G0_N_A.Assembly
import FivePointEnergy.Tasks.G1.Task_G1_4
import FivePointEnergy.Tasks.G1.Task_G1_10
import FivePointEnergy.Tasks.G1.Task_G1_N
import FivePointEnergy.Tasks.G2.Task_G2_5
import FivePointEnergy.Tasks.G2.Task_G2_N
import FivePointEnergy.Tasks.G3.Task_G3_5
import FivePointEnergy.Tasks.G4.Task_G4_2
import FivePointEnergy.Tasks.G4.Task_G4_6
import FivePointEnergy.Tasks.G4.Task_G4_9
import FivePointEnergy.Tasks.G6.Task_G6_5
import FivePointEnergy.Tasks.G6.Task_G6_N

namespace FivePointEnergy.Tasks.MainTheorems

open FivePointEnergy.Contracts FivePointEnergy.TaskStatements.G0

/-- The positive-exponent phase transition and the closed right endpoint. -/
public theorem positive : AuxiliaryComparisons ∧ PhaseTransition ∧ UpperEndpoint :=
  G0.Task_G0_4.proof G0.Task_G0_1.proof {
    containment := G0.Task_G0_2.proof.containment
    existence := G0.Task_G0_3.proof
    tumanov := G1.Task_G1_10.proof
    interpolation := G1.Task_G1_4.closedProof
    localAnalysis := G2.Task_G2_5.proof
    symmetrization := G3.Task_G3_5.proof
    criticalI := G4.Task_G4_2.proof
    criticalII := G4.Task_G4_9.proof.2
    criticalIII := G4.Task_G4_6.closedProof
    calculation := G6.Task_G6_5.proof }

/-- The negative-exponent theorem and auxiliary minimizing cases. -/
public theorem negativeAndAuxiliary : G0_N_A :=
  G0.Task_G0_N_A.Assembly.assemble G0.Task_G0_N.proof G2.Task_G2_N.proof
    G6.Task_G6_N.proof G1.Task_G1_N.closedProof G1.Task_G1_10.proof positive.1

end FivePointEnergy.Tasks.MainTheorems
