module

public import FivePointEnergy.Tasks.G6.Batch
import FivePointEnergy.Tasks.G6.FirstOctant

namespace FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_0202020

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6

/-- The common-octant comparison on the retained A root. -/
public theorem proof : BatchComparison .g5Flat initial [[0, 2, 0, 2, 0, 2, 0]] :=
  FirstOctant.comparison .g5Flat

end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_0202020
