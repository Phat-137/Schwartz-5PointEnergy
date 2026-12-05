module

public import FivePointEnergy.Tasks.G6.Batch
import FivePointEnergy.Tasks.G6.Task_G6_10.Coverage
import FivePointEnergy.Tasks.G6.Task_G6_10.HeightComparison

namespace FivePointEnergy.Tasks.G6.Batches.g10SharpSharp_root0_0133131

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.Tasks.G6.Task_G6_10

/-- Strict comparison on the registered competition root `0133131`. -/
public theorem proof : BatchComparison .g10SharpSharp initial [[0, 1, 3, 3, 1, 3, 1]] := by
  intro path hp
  obtain rfl := List.mem_singleton.mp hp
  exact ⟨Coverage.shardRoot true false, Coverage.leaf_decoded true false,
    HeightComparison.strictOnBlock _⟩

end FivePointEnergy.Tasks.G6.Batches.g10SharpSharp_root0_0133131
