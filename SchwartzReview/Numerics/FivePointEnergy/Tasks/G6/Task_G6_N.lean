module

public import FivePointEnergy.TaskStatements.G6
public import FivePointEnergy.Tasks.G6.Task_G6_N.Coverage
import FivePointEnergy.Tasks.G6.Task_G6_N.Certificate

namespace FivePointEnergy.Tasks.G6.Task_G6_N

open FivePointEnergy.TaskStatements.G6

/-- The cubic energy exceeds its triangular-bipyramid value throughout the target domain. -/
public theorem proof : FullDomainComparison .g3 :=
  fullDomain_of_batches numericalComparison

end FivePointEnergy.Tasks.G6.Task_G6_N
