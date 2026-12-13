module

public import FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.Base

@[expose] public section

namespace FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.Tasks.G6.PairBatches

set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 7000000

theorem part0 : StrictOnBlock .g3 (boxAt [(1, 0)]) :=
  DiskMomentReplay.replay_sound .g3 _ 1 [0x7] (by decide +kernel)


theorem part1 : StrictOnBlock .g3 (boxAt [(1, 1)]) :=
  DiskMomentReplay.replay_sound .g3 _ 1 [0x7] (by decide +kernel)


theorem part2 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 0), (1, 0)]) :=
  DiskMomentReplay.replay_sound .g3 _ 15 [0x444442444266160] (by decide +kernel)


theorem part3 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 0), (1, 1)]) :=
  DiskMomentReplay.replay_sound .g3 _ 23 [0x4244442444266160, 0x4444244] (by decide +kernel)


theorem part4 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 0), (1, 2), (2, 0), (3, 0)]) :=
  DiskMomentReplay.replay_sound .g3 _ 13 [0x5555554535353] (by decide +kernel)


theorem part9 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 0), (1, 2), (2, 0), (3, 1), (3, 1)]) :=
  DiskMomentReplay.replay_sound .g3 _ 1 [0x4] (by decide +kernel)


theorem part10 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 0), (1, 2), (2, 0), (3, 1), (3, 2)]) :=
  DiskMomentReplay.replay_sound .g3 _ 9 [0x444444342] (by decide +kernel)


theorem part18 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 0), (1, 2), (2, 0), (3, 2)]) :=
  DiskMomentReplay.replay_sound .g3 _ 9 [0x555545353] (by decide +kernel)


theorem part19 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 0), (1, 2), (2, 0), (3, 3)]) :=
  DiskMomentReplay.replay_sound .g3 _ 1 [0x5] (by decide +kernel)

end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031
