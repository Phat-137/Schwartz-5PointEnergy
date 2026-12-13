module

public import FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.Base

@[expose] public section

namespace FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.Tasks.G6.PairBatches

set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 7000000

theorem part459 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 3), (1, 2), (2, 2)]) :=
  DiskMomentReplay.replay_sound .g3 _ 5 [0x44883] (by decide +kernel)


theorem part460 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 3), (1, 2), (2, 3)]) :=
  DiskMomentReplay.replay_sound .g3 _ 9 [0x444434883] (by decide +kernel)


theorem part461 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 3), (1, 3), (2, 0), (0, 0), (1, 0)]) :=
  DiskMomentReplay.replay_sound .g3 _ 1 [0x6] (by decide +kernel)


theorem part477 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 3), (1, 3), (2, 0), (0, 0), (1, 2), (2, 2)]) :=
  DiskMomentReplay.replay_sound .g3 _ 9 [0x444434883] (by decide +kernel)


theorem part478 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 3), (1, 3), (2, 0), (0, 0), (1, 2), (2, 3)]) :=
  DiskMomentReplay.replay_sound .g3 _ 9 [0x444434883] (by decide +kernel)

end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031
