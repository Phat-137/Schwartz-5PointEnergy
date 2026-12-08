module

public import FivePointEnergy.Tasks.MainTheorems.Positive
import FivePointEnergy.Tasks.AnalyticalTheorems
import FivePointEnergy.Tasks.G1.Task_G1_N
import FivePointEnergy.Tasks.G2.Task_G2_N
import FivePointEnergy.Tasks.G6.Task_G6_N

namespace FivePointEnergy.Tasks.MainTheorems

open FivePointEnergy.TaskStatements.G0

/-- The negative-exponent theorem and auxiliary minimizing cases. -/
public theorem negativeAndAuxiliary : G0_N_A :=
  AnalyticalTheorems.negative_and_auxiliary_from_comparisons
    G2.Task_G2_N.proof G1.Task_G1_N.closedProof positive.1 G6.Task_G6_N.proof

end FivePointEnergy.Tasks.MainTheorems
