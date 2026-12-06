module

public import FivePointEnergy.Tasks.G6.Batch
public import FivePointEnergy.Tasks.G6.Regional
import Mathlib.Tactic.FinCases

/-! Reduction of the cubic comparison to its non-analytic ordinary leaves. -/

@[expose] public section

namespace FivePointEnergy.Tasks.G6.Task_G6_N

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6 ReducedCoverage

/-- Traverse the fixed tree with its exact boxes. A selected leaf contributes its path. -/
def selectedPaths (keep : Block → Bool) : Partition → Block → List (List (Fin 4))
  | .leaf, b => if keep b then [[]] else []
  | .bisect l r, b =>
    ((selectedPaths keep l (xChild b false)).map (0 :: ·)) ++
    ((selectedPaths keep r (xChild b true)).map (1 :: ·))
  | .quarter i sw se ne nw, b =>
    (((selectedPaths keep sw (xyChild b i.succ false false)).map (0 :: ·)) ++
     ((selectedPaths keep se (xyChild b i.succ true false)).map (1 :: ·))) ++
    (((selectedPaths keep ne (xyChild b i.succ true true)).map (2 :: ·)) ++
     ((selectedPaths keep nw (xyChild b i.succ false true)).map (3 :: ·)))

private theorem mem_selectedPaths (keep : Block → Bool) (t : Partition) (root b : Block)
    (path : List (Fin 4)) (hd : t.leafBlock root path = some b) (hk : keep b = true) :
    path ∈ selectedPaths keep t root := by
  induction t generalizing root path with
  | leaf =>
    cases path with
    | nil =>
      have he : root = b := Option.some.inj hd
      simp [selectedPaths, he, hk]
    | cons => simp [Partition.leafBlock] at hd
  | bisect l r ihl ihr =>
    cases path with
    | nil => simp [Partition.leafBlock] at hd
    | cons k path =>
      simp only [selectedPaths, List.mem_append]
      fin_cases k
      · exact Or.inl (List.mem_map.mpr ⟨path, ihl _ _ hd, rfl⟩)
      · exact Or.inr (List.mem_map.mpr ⟨path, ihr _ _ hd, rfl⟩)
      all_goals simp [Partition.leafBlock] at hd
  | quarter i sw se ne nw ihsw ihse ihne ihnw =>
    cases path with
    | nil => simp [Partition.leafBlock] at hd
    | cons k path =>
      simp only [selectedPaths, List.mem_append]
      fin_cases k
      · exact Or.inl (Or.inl (List.mem_map.mpr ⟨path, ihsw _ _ hd, rfl⟩))
      · exact Or.inl (Or.inr (List.mem_map.mpr ⟨path, ihse _ _ hd, rfl⟩))
      · exact Or.inr (Or.inl (List.mem_map.mpr ⟨path, ihne _ _ hd, rfl⟩))
      · exact Or.inr (Or.inr (List.mem_map.mpr ⟨path, ihnw _ _ hd, rfl⟩))

def needsComparison (b : Block) : Bool :=
  (decide (Region.near.retainBox b) || decide (Region.ordinaryLower.retainBox b)) &&
    !Regional.check .g3 b

/-- The numerical proof obligations, computed from the two ordinary regions on root0. -/
def ordinaryPaths : List (List (Fin 4)) :=
  selectedPaths needsComparison preliminaryPartition initial

/-- Assemble the ordinary batches; the upper ordinary region and the extended root
are discharged by the regional theorem, including the common faces. -/
theorem fullDomain_of_ordinaryPaths (hb : BatchComparison .g3 initial ordinaryPaths) :
    FullDomainComparison .g3 := by
  have region (r : Region) (hr : r = .near ∨ r = .ordinaryLower) : StrictOnBlock .g3 r.box := by
    apply strictOnBlock_of_retained
    apply Regional.retained_of_remaining
    intro path b hd retained hc
    have hk : r.retainBox b := by simpa [Region.retains, hd] using retained
    have hroot : r.root = initial := by rcases hr with rfl | rfl <;> rfl
    rw [hroot] at hd
    apply hb.at_path _ hd
    apply mem_selectedPaths needsComparison preliminaryPartition initial b path hd
    rcases hr with rfl | rfl <;> simp [needsComparison, hk, hc]
  exact Regional.fullDomain_of_two_blocks .g3 (region .near (Or.inl rfl))
    (region .ordinaryLower (Or.inr rfl))

/-- Paths grouped by the upstream cubic batch declarations. Each row can be discharged
by a single comparison on the ordinary mother root. -/
def cubicBatches : List (List (List (Fin 4))) :=
  [[[0, 0, 2, 2, 0, 2, 0]],
   [[0, 0, 2, 2, 0, 3, 1]],
   [[0, 0, 2, 3, 1, 2, 0]],
   [[0, 0, 2, 3, 1, 3, 1]],
   [[0, 1, 3, 2, 0, 3, 1]],
   [[0, 1, 3, 3, 1, 2, 0]],
   [[0, 1, 3, 3, 1, 3, 1]],
   [[1, 0, 1, 2, 0, 2, 0]],
   [[1, 0, 1, 2, 0, 2, 3],
    [1, 0, 3, 2, 0, 2, 0],
    [1, 0, 3, 2, 0, 2, 3],
    [1, 1, 0, 2, 0, 3, 0],
    [1, 1, 0, 2, 0, 3, 2],
    [1, 1, 0, 3, 1, 3, 0]],
   [[1, 0, 1, 2, 0, 3, 0]],
   [[1, 0, 1, 2, 0, 3, 1], [1, 0, 2, 3, 0, 2, 3], [1, 0, 2, 3, 0, 3, 2]],
   [[1, 0, 1, 2, 0, 3, 2],
    [1, 0, 1, 3, 0, 2, 0],
    [1, 0, 1, 3, 0, 3, 1],
    [1, 0, 1, 3, 1, 2, 3],
    [1, 0, 1, 3, 1, 3, 2]],
   [[1, 0, 1, 3, 1, 2, 0]],
   [[1, 0, 1, 3, 1, 3, 0], [1, 0, 2, 2, 0, 2, 3], [1, 1, 3, 3, 0, 3, 2]],
   [[1, 0, 1, 3, 1, 3, 1]],
   [[1, 0, 2, 2, 0, 2, 0]],
   [[1, 0, 2, 2, 0, 3, 0]],
   [[1, 0, 2, 2, 0, 3, 1]],
   [[1, 0, 2, 2, 0, 3, 2]],
   [[1, 0, 2, 3, 0, 2, 0]],
   [[1, 0, 2, 3, 1, 2, 3]],
   [[1, 0, 2, 3, 1, 3, 0]],
   [[1, 0, 2, 3, 1, 3, 1]],
   [[1, 0, 2, 3, 1, 3, 2]],
   [[1, 0, 3, 2, 0, 3, 1], [1, 0, 3, 3, 1, 2, 0]],
   [[1, 0, 3, 2, 0, 3, 2], [1, 0, 3, 3, 1, 2, 3], [1, 0, 3, 3, 1, 3, 2]],
   [[1, 0, 3, 3, 1, 3, 1]],
   [[1, 1, 0, 2, 0, 3, 1], [1, 1, 0, 3, 0, 2, 0], [1, 1, 0, 3, 0, 3, 1]],
   [[1, 1, 0, 3, 1, 2, 0], [1, 1, 0, 3, 1, 3, 1]],
   [[1, 1, 0, 3, 1, 2, 3], [1, 1, 0, 3, 1, 3, 2]],
   [[1, 1, 3, 2, 0, 3, 0]],
   [[1, 1, 3, 2, 0, 3, 1]],
   [[1, 1, 3, 2, 0, 3, 2], [1, 1, 3, 3, 1, 3, 0]],
   [[1, 1, 3, 3, 0, 2, 0]],
   [[1, 1, 3, 3, 0, 2, 3]],
   [[1, 1, 3, 3, 0, 3, 1]],
   [[1, 1, 3, 3, 1, 2, 0]],
   [[1, 1, 3, 3, 1, 2, 3]],
   [[1, 1, 3, 3, 1, 3, 1]],
   [[1, 1, 3, 3, 1, 3, 2]],
   [[1, 0, 2, 3, 0, 3, 1]],
   [[1, 0, 2, 3, 1, 2, 0]]]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 25000000 in
private theorem batches_cover : ordinaryPaths.all (fun path => cubicBatches.flatten.contains path) = true := by
  decide +kernel

/-- All numerical leaves selected by the proved reduction occur in the batch roster. -/
theorem fullDomain_of_batches (hb : ∀ paths ∈ cubicBatches, BatchComparison .g3 initial paths) :
    FullDomainComparison .g3 := by
  apply fullDomain_of_ordinaryPaths
  intro path hp
  have hm : path ∈ cubicBatches.flatten :=
    List.contains_iff_mem.mp (List.all_eq_true.mp batches_cover path hp)
  obtain ⟨paths, hbatch, hpath⟩ := List.mem_flatten.mp hm
  exact hb paths hbatch path hpath

end FivePointEnergy.Tasks.G6.Task_G6_N
