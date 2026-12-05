module

public import FivePointEnergy.Tasks.G6.Batch
import FivePointEnergy.Tasks.G6.Task_G6_3
import FivePointEnergy.Tasks.G6.Task_G6_4.Closure

@[expose] public section

namespace FivePointEnergy.Tasks.G6.Batches.g4_root0_1012333

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6

def rootPath : List (Fin 4) := [1, 0, 1, 2, 3, 3, 3]
private def rootBox : Block := (preliminaryPartition.leafBlock initial rootPath).getD initial

-- Replay bounded subtrees separately and reassemble them along the recorded closed splits.
set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay0 : PackedShardReplay .g4 (xyChild (rootBox) 1 false false) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (rootBox) 1 false false)
      1 [0x7] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay1 : PackedShardReplay .g4 (xyChild (rootBox) 1 true false) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (rootBox) 1 true false)
      1 [0x7] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay200 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 false false) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 false false)
      1 [0x7] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay20100 : PackedShardReplay .g4 (xChild (xyChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true false) 2 false false) false) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xChild (xyChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true false) 2 false false) false)
      13 [0x66b6366b63bb1] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay20101 : PackedShardReplay .g4 (xChild (xyChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true false) 2 false false) true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xChild (xyChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true false) 2 false false) true)
      5 [0xbbbb1] = true
    decide +kernel)

private theorem replay2010 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true false) 2 false false) :=
  .bisect replay20100 replay20101

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay20110 : PackedShardReplay .g4 (xChild (xyChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true false) 2 true false) false) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xChild (xyChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true false) 2 true false) false)
      13 [0x66b6366b63bb1] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay20111 : PackedShardReplay .g4 (xChild (xyChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true false) 2 true false) true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xChild (xyChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true false) 2 true false) true)
      5 [0xbbbb1] = true
    decide +kernel)

private theorem replay2011 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true false) 2 true false) :=
  .bisect replay20110 replay20111

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay2012 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true false) 2 true true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true false) 2 true true)
      7 [0xbbbbb10] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay2013 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true false) 2 false true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true false) 2 false true)
      7 [0xbbbbb10] = true
    decide +kernel)

private theorem replay201 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true false) :=
  .quarter 1 replay2010 replay2011 replay2012 replay2013

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay202 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 true true)
      1 [0x7] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay203 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 false true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 false false) 3 false true)
      1 [0x6] = true
    decide +kernel)

private theorem replay20 : PackedShardReplay .g4 (xyChild (xyChild (rootBox) 1 true true) 2 false false) :=
  .quarter 2 replay200 replay201 replay202 replay203

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay210 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 false false) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 false false)
      1 [0x7] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay21100 : PackedShardReplay .g4 (xyChild (xChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 true false) false) 2 false false) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 true false) false) 2 false false)
      5 [0xbbbb1] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay21101 : PackedShardReplay .g4 (xyChild (xChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 true false) false) 2 true false) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 true false) false) 2 true false)
      5 [0xbbbb1] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay21102 : PackedShardReplay .g4 (xyChild (xChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 true false) false) 2 true true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 true false) false) 2 true true)
      5 [0xbbbb1] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay21103 : PackedShardReplay .g4 (xyChild (xChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 true false) false) 2 false true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 true false) false) 2 false true)
      5 [0xbbbb1] = true
    decide +kernel)

private theorem replay2110 : PackedShardReplay .g4 (xChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 true false) false) :=
  .quarter 1 replay21100 replay21101 replay21102 replay21103

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay2111 : PackedShardReplay .g4 (xChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 true false) true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xChild (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 true false) true)
      9 [0xbbbbbbb12] = true
    decide +kernel)

private theorem replay211 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 true false) :=
  .bisect replay2110 replay2111

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay212 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 true true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 true true)
      1 [0x7] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay213 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 false true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (rootBox) 1 true true) 2 true false) 3 false true)
      1 [0x6] = true
    decide +kernel)

private theorem replay21 : PackedShardReplay .g4 (xyChild (xyChild (rootBox) 1 true true) 2 true false) :=
  .quarter 2 replay210 replay211 replay212 replay213

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay22 : PackedShardReplay .g4 (xyChild (xyChild (rootBox) 1 true true) 2 true true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (rootBox) 1 true true) 2 true true)
      1 [0x7] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay23 : PackedShardReplay .g4 (xyChild (xyChild (rootBox) 1 true true) 2 false true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (rootBox) 1 true true) 2 false true)
      1 [0x7] = true
    decide +kernel)

private theorem replay2 : PackedShardReplay .g4 (xyChild (rootBox) 1 true true) :=
  .quarter 1 replay20 replay21 replay22 replay23

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay300 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 false false) 3 false false) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 false false) 3 false false)
      1 [0x7] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay3010 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 false false) 3 true false) 2 false false) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 false false) 3 true false) 2 false false)
      15 [0xbbbb1b66b63bb10] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay3011 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 false false) 3 true false) 2 true false) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 false false) 3 true false) 2 true false)
      11 [0xbbbb1bbbb10] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay3012 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 false false) 3 true false) 2 true true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 false false) 3 true false) 2 true true)
      7 [0xbbbbb10] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay3013 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 false false) 3 true false) 2 false true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 false false) 3 true false) 2 false true)
      7 [0xbbbbb10] = true
    decide +kernel)

private theorem replay301 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 false false) 3 true false) :=
  .quarter 1 replay3010 replay3011 replay3012 replay3013

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay302 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 false false) 3 true true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 false false) 3 true true)
      1 [0x7] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay303 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 false false) 3 false true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 false false) 3 false true)
      1 [0x6] = true
    decide +kernel)

private theorem replay30 : PackedShardReplay .g4 (xyChild (xyChild (rootBox) 1 false true) 2 false false) :=
  .quarter 2 replay300 replay301 replay302 replay303

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay310 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 true false) 3 false false) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 true false) 3 false false)
      1 [0x7] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay3110 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 true false) 3 true false) 2 false false) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 true false) 3 true false) 2 false false)
      7 [0xbbbbb10] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay3111 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 true false) 3 true false) 2 true false) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 true false) 3 true false) 2 true false)
      7 [0xbbbbb10] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay3112 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 true false) 3 true false) 2 true true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 true false) 3 true false) 2 true true)
      7 [0xbbbbb10] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay3113 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 true false) 3 true false) 2 false true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 true false) 3 true false) 2 false true)
      7 [0xbbbbb10] = true
    decide +kernel)

private theorem replay311 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 true false) 3 true false) :=
  .quarter 1 replay3110 replay3111 replay3112 replay3113

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay312 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 true false) 3 true true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 true false) 3 true true)
      1 [0x7] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay313 : PackedShardReplay .g4 (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 true false) 3 false true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (xyChild (rootBox) 1 false true) 2 true false) 3 false true)
      1 [0x6] = true
    decide +kernel)

private theorem replay31 : PackedShardReplay .g4 (xyChild (xyChild (rootBox) 1 false true) 2 true false) :=
  .quarter 2 replay310 replay311 replay312 replay313

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay32 : PackedShardReplay .g4 (xyChild (xyChild (rootBox) 1 false true) 2 true true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (rootBox) 1 false true) 2 true true)
      1 [0x7] = true
    decide +kernel)

set_option maxRecDepth 8192 in
set_option maxHeartbeats 5000000 in
private theorem replay33 : PackedShardReplay .g4 (xyChild (xyChild (rootBox) 1 false true) 2 false true) :=
  .packed Task_G6_3.energyLeafImplementation.sound (by
    show checkPacked Task_G6_3.energyLeafImplementation.check .g4 (xyChild (xyChild (rootBox) 1 false true) 2 false true)
      1 [0x7] = true
    decide +kernel)

private theorem replay3 : PackedShardReplay .g4 (xyChild (rootBox) 1 false true) :=
  .quarter 1 replay30 replay31 replay32 replay33

private theorem replay : PackedShardReplay .g4 (rootBox) :=
  .quarter 0 replay0 replay1 replay2 replay3

theorem proof : BatchComparison .g4 initial [rootPath] := by
  intro path hp
  simp only [List.mem_singleton] at hp
  subst path
  exact ⟨rootBox, rfl, Task_G6_4.strictOnBlock_of_replay replay⟩

end FivePointEnergy.Tasks.G6.Batches.g4_root0_1012333
