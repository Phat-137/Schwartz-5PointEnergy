module

public import FivePointEnergy.TaskStatements.G6
import FivePointEnergy.Tasks.G6.Task_G6_9.Coverage
import FivePointEnergy.Tasks.G6.Task_G6_9.Certificate

namespace FivePointEnergy.Tasks.G6.Task_G6_9

open FivePointEnergy.TaskStatements.G6

/-- Strict comparison throughout the sharp decic calculation domain. -/
public theorem proof : FullDomainComparison .g10Sharp :=
  fullDomain_of_numerical numericalComparison

end FivePointEnergy.Tasks.G6.Task_G6_9
