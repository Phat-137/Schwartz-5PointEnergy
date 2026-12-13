module

public import FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.Base

@[expose] public section

namespace FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.Tasks.G6.PairBatches

set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 7000000

theorem part516 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 3), (1, 3), (2, 2)]) :=
  DiskMomentReplay.replay_sound .g3 _ 5 [0x44883] (by decide +kernel)


theorem part517 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 3), (1, 3), (2, 3)]) :=
  DiskMomentReplay.replay_sound .g3 _ 9 [0x444434883] (by decide +kernel)


theorem part518 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 1), (1, 0)]) :=
  DiskMomentReplay.replay_sound .g3 _ 19 [0x444444442bb102, 0x444] (by decide +kernel)


theorem part519 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 1), (1, 1)]) :=
  DiskMomentReplay.replay_sound .g3 _ 15 [0x44044444004bb12] (by decide +kernel)


theorem part520 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 1), (1, 2), (2, 0), (0, 0), (2, 0), (3, 0)]) :=
  DiskMomentReplay.replay_sound .g3 _ 9 [0x555545353] (by decide +kernel)


theorem part522 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 1), (1, 2), (2, 0), (0, 0), (2, 0), (3, 2)]) :=
  DiskMomentReplay.replay_sound .g3 _ 9 [0x555545353] (by decide +kernel)


theorem part523 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 1), (1, 2), (2, 0), (0, 0), (2, 0), (3, 3)]) :=
  DiskMomentReplay.replay_sound .g3 _ 1 [0x5] (by decide +kernel)

end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031
