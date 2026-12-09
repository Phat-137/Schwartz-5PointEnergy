module

public import FivePointEnergy.TaskStatements.G6
import FivePointEnergy.Tasks.G6.Task_G6_6
import FivePointEnergy.Tasks.G6.Task_G6_7
import FivePointEnergy.Tasks.G6.Task_G6_8
import FivePointEnergy.Tasks.G6.Task_G6_9
import FivePointEnergy.Tasks.G6.Task_G6_10

namespace FivePointEnergy.Tasks.G6.Task_G6_5

/-- The five whole-domain comparisons required by the phase theorem. -/
public theorem proof : Contracts.Calculation :=
  TaskStatements.G6.calculation_of_comparisons Task_G6_6.proof Task_G6_7.proof
    Task_G6_8.proof Task_G6_9.proof Task_G6_10.proof

end FivePointEnergy.Tasks.G6.Task_G6_5
