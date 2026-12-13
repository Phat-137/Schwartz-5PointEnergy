module

public import FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.Base

@[expose] public section

namespace FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.Tasks.G6.PairBatches

set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 7000000

theorem part566 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 1), (1, 2), (2, 0), (0, 1), (1, 0)]) :=
  DiskMomentReplay.replay_sound .g3 _ 1 [0x4] (by decide +kernel)


theorem part567 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 1), (1, 2), (2, 0), (0, 1), (1, 1)]) :=
  DiskMomentReplay.replay_sound .g3 _ 1 [0x4] (by decide +kernel)


theorem part568 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 1), (1, 2), (2, 0), (0, 1), (1, 2)]) :=
  DiskMomentReplay.replay_sound .g3 _ 9 [0x444424442] (by decide +kernel)


theorem part569 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 1), (1, 2), (2, 0), (0, 1), (1, 3)]) :=
  DiskMomentReplay.replay_sound .g3 _ 19 [0x4434424444244042, 0x444] (by decide +kernel)


theorem part570 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 1), (1, 2), (2, 1)]) :=
  DiskMomentReplay.replay_sound .g3 _ 7 [0x4404442] (by decide +kernel)


theorem part571 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 1), (1, 2), (2, 2)]) :=
  DiskMomentReplay.replay_sound .g3 _ 5 [0x44442] (by decide +kernel)


theorem part586 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 1), (1, 3), (2, 0), (0, 0), (2, 0), (3, 0)]) :=
  DiskMomentReplay.replay_sound .g3 _ 9 [0x555545353] (by decide +kernel)


theorem part588 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 1), (1, 3), (2, 0), (0, 0), (2, 0), (3, 2)]) :=
  DiskMomentReplay.replay_sound .g3 _ 9 [0x555545353] (by decide +kernel)


theorem part589 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 1), (1, 3), (2, 0), (0, 0), (2, 0), (3, 3)]) :=
  DiskMomentReplay.replay_sound .g3 _ 1 [0x5] (by decide +kernel)

end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031
