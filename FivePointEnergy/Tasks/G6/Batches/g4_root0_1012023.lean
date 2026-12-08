module

public import FivePointEnergy.Tasks.G6.PairBatches.PairReplay
import FivePointEnergy.Tasks.G6.Batches.g4_root0_1012023.WholeRoot_g10Sharp
import FivePointEnergy.Tasks.G6.Batches.g4_root0_1012023.WholeRoot_g6
import FivePointEnergy.Tasks.G6.Batches.g4_root0_1012023.WholeRoot_g4

/-! Strict comparison for the complete retained root 1012023, using the
three whole-box dual certificates for the quartic, sextic and sharp potentials. -/

@[expose] public section
namespace FivePointEnergy.Tasks.G6.Batches.g4_root0_1012023

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.Tasks.G6.PairBatches.PairReplay (SharedComparison)

set_option Elab.async false
set_option maxRecDepth 8192
set_option maxHeartbeats 5000000

def rootPath : List (Fin 4) := [1, 0, 1, 2, 0, 2, 3]

def shardRoot : Block := (preliminaryPartition.leafBlock initial rootPath).getD initial

theorem leaf_decoded : preliminaryPartition.leafBlock initial rootPath = some shardRoot := rfl

def subBox (path : List (Fin 4 × Fin 4)) : Block := PairBatches.PairReplay.subBox shardRoot path

def potentials : List PotentialId := [.g4, .g6, .g10Sharp]

theorem rootComparisons : SharedComparison potentials shardRoot := by
  intro p hp
  simp only [potentials, List.mem_cons, List.not_mem_nil, or_false] at hp
  rcases hp with rfl | rfl | rfl
  · exact WholeRoot_g4.proof
  · exact WholeRoot_g6.proof
  · exact WholeRoot_g10Sharp.proof

theorem rootComparison : StrictOnBlock .g4 shardRoot :=
  rootComparisons .g4 (by simp [potentials])

theorem comparison (p : PotentialId) (hp : p ∈ potentials) :
    BatchComparison p initial [[1, 0, 1, 2, 0, 2, 3]] := by
  intro path hpath
  have h : path = rootPath := List.mem_singleton.mp hpath
  subst path
  exact ⟨shardRoot, leaf_decoded, rootComparisons p hp⟩

theorem proof : BatchComparison .g4 initial [[1, 0, 1, 2, 0, 2, 3]] :=
  comparison .g4 (by simp [potentials])

end FivePointEnergy.Tasks.G6.Batches.g4_root0_1012023
