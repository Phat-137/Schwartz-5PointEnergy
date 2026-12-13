module

public import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020.ShapeReplay
public import FivePointEnergy.Tasks.G6.PairBatches.BelowReplay

/-! Generated using the existing quartic partition and target flat witnesses. -/

@[expose] public section

namespace FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6

def rootPath : List (Fin 4) := [1, 0, 2, 3, 0, 2, 0]
def shardRoot : Block := (preliminaryPartition.leafBlock initial rootPath).getD initial
theorem leaf_decoded : preliminaryPartition.leafBlock initial rootPath = some shardRoot := rfl
def checkedRoot : Block := PairBatches.BelowReplay.checkedRoot shardRoot (3/2)
def boxAt := PairBatches.BinaryMomentReplay.subBox checkedRoot

end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
