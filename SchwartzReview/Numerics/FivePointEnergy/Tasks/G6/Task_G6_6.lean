module

public import FivePointEnergy.TaskStatements.G6
import FivePointEnergy.Tasks.G6.Task_G6_6.Certificate
import FivePointEnergy.Tasks.G6.OrdinaryCoverage

namespace FivePointEnergy.Tasks.G6.Task_G6_6

open FivePointEnergy.TaskStatements.G6

/-- Strict comparison for `.g4` throughout `Ω \ Ω₀`. -/
public theorem proof : FullDomainComparison .g4 :=
  fullDomain_of_numerical numericalComparison

end FivePointEnergy.Tasks.G6.Task_G6_6
