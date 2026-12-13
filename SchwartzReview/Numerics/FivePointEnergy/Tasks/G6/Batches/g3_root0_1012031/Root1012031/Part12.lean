module

public import FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.Base

@[expose] public section

namespace FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.Tasks.G6.PairBatches

set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 7000000

theorem part372 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 1)]) :=
  DiskMomentReplay.replay_sound .g3 _ 7 [0x4404442] (by decide +kernel)


theorem part374 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 3), (1, 0)]) :=
  DiskMomentReplay.replay_sound .g3 _ 11 [0x44444266160] (by decide +kernel)

end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031
