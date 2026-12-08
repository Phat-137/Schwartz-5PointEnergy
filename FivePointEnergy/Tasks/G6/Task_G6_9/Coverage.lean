module

public import FivePointEnergy.TaskStatements.G6
public import FivePointEnergy.Tasks.G6.Batch
import FivePointEnergy.Tasks.G6.Regional
namespace FivePointEnergy.Tasks.G6.Task_G6_9

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.Tasks.G6.ReducedCoverage

@[expose] public def numericalPaths : List (List (Fin 4)) :=
  [[0, 0, 2, 2, 0, 2, 0], [0, 0, 2, 2, 0, 3, 1], [0, 0, 2, 3, 1, 2, 0], [0, 0, 2, 3, 1, 3, 1], [0, 1, 3, 2, 0, 3, 1], [0, 1, 3, 3, 1, 2, 0], [0, 1, 3, 3, 1, 3, 1], [1, 0, 1, 2, 0, 2, 0], [1, 0, 1, 2, 0, 2, 3], [1, 0, 1, 2, 0, 3, 0], [1, 0, 1, 2, 0, 3, 1], [1, 0, 1, 2, 0, 3, 2], [1, 0, 3, 2, 0, 2, 0], [1, 0, 3, 2, 0, 2, 3], [1, 0, 3, 2, 0, 3, 2], [1, 0, 3, 3, 1, 2, 3], [1, 1, 0, 2, 0, 3, 0], [1, 1, 0, 2, 0, 3, 2], [1, 1, 0, 3, 1, 3, 0], [1, 0, 1, 3, 0, 2, 0], [1, 0, 1, 3, 0, 3, 1], [1, 0, 1, 3, 1, 2, 3], [1, 0, 1, 3, 1, 3, 2], [1, 0, 1, 3, 1, 2, 0], [1, 0, 1, 3, 1, 3, 0], [1, 0, 2, 2, 0, 2, 0], [1, 0, 2, 2, 0, 2, 3], [1, 0, 3, 3, 1, 3, 2], [1, 1, 0, 3, 1, 2, 3], [1, 0, 1, 3, 1, 3, 1], [1, 0, 2, 2, 0, 3, 0], [1, 0, 2, 2, 0, 3, 2], [1, 0, 2, 3, 1, 3, 0], [1, 0, 2, 2, 0, 3, 1], [1, 0, 2, 3, 0, 2, 0], [1, 0, 2, 3, 0, 2, 3], [1, 0, 2, 3, 0, 3, 2], [1, 0, 2, 3, 0, 3, 1], [1, 0, 2, 3, 1, 2, 0], [1, 0, 2, 3, 1, 2, 3], [1, 0, 2, 3, 1, 3, 1], [1, 0, 2, 3, 1, 3, 2], [1, 0, 3, 2, 0, 3, 1], [1, 0, 3, 3, 1, 2, 0], [1, 0, 3, 3, 1, 3, 1], [1, 1, 0, 2, 0, 3, 1], [1, 1, 0, 3, 0, 2, 0], [1, 1, 0, 3, 0, 3, 1], [1, 1, 0, 3, 1, 3, 2], [1, 1, 0, 3, 1, 2, 0], [1, 1, 0, 3, 1, 3, 1], [1, 1, 3, 2, 0, 3, 0], [1, 1, 3, 2, 0, 3, 2], [1, 1, 3, 3, 1, 3, 0], [1, 1, 3, 2, 0, 3, 1], [1, 1, 3, 3, 0, 2, 0], [1, 1, 3, 3, 0, 2, 3], [1, 1, 3, 3, 0, 3, 2], [1, 1, 3, 3, 0, 3, 1], [1, 1, 3, 3, 1, 2, 0], [1, 1, 3, 3, 1, 2, 3], [1, 1, 3, 3, 1, 3, 1], [1, 1, 3, 3, 1, 3, 2]]

private def checkLeaves (r : Region) : Partition → Block → (List (Fin 4) → List (Fin 4)) → Bool
  | .leaf, b, k =>
    !decide (r.retainBox b) || Regional.check .g10Sharp b || decide (k [] ∈ numericalPaths)
  | .bisect left right, b, k =>
    checkLeaves r left (xChild b false) (fun p => k (0 :: p)) &&
    checkLeaves r right (xChild b true) (fun p => k (1 :: p))
  | .quarter i sw se ne nw, b, k =>
    checkLeaves r sw (xyChild b i.succ false false) (fun p => k (0 :: p)) &&
    checkLeaves r se (xyChild b i.succ true false) (fun p => k (1 :: p)) &&
    checkLeaves r ne (xyChild b i.succ true true) (fun p => k (2 :: p)) &&
    checkLeaves r nw (xyChild b i.succ false true) (fun p => k (3 :: p))

private theorem checkLeaves_sound {r : Region} {t : Partition} {b child : Block}
    {path : List (Fin 4)} {k : List (Fin 4) → List (Fin 4)}
    (hc : checkLeaves r t b k = true)
    (hd : t.leafBlock b path = some child) :
    !decide (r.retainBox child) || Regional.check .g10Sharp child || decide (k path ∈ numericalPaths) := by
  induction t generalizing b path k with
  | leaf =>
    cases path with
    | nil =>
      simp only [Partition.leafBlock, Option.some.injEq] at hd
      subst hd
      exact hc
    | cons d rest => simp [Partition.leafBlock] at hd
  | bisect left right ihl ihr =>
    cases path with
    | nil => simp [Partition.leafBlock] at hd
    | cons d rest =>
      simp only [checkLeaves, Bool.and_eq_true] at hc
      simp only [Partition.leafBlock] at hd
      split_ifs at hd with h0 h1
      · subst h0; exact ihl (k := fun p => k (0 :: p)) hc.1 hd
      · subst h1; exact ihr (k := fun p => k (1 :: p)) hc.2 hd
  | quarter i sw se ne nw ih0 ih1 ih2 ih3 =>
    cases path with
    | nil => simp [Partition.leafBlock] at hd
    | cons d rest =>
      simp only [checkLeaves, Bool.and_eq_true] at hc
      simp only [Partition.leafBlock] at hd
      split_ifs at hd with h0 h1 h2
      · subst h0; exact ih0 (k := fun p => k (0 :: p)) hc.1.1.1 hd
      · subst h1; exact ih1 (k := fun p => k (1 :: p)) hc.1.1.2 hd
      · subst h2; exact ih2 (k := fun p => k (2 :: p)) hc.1.2 hd
      · have h3 : d = 3 := by omega
        subst h3; exact ih3 (k := fun p => k (3 :: p)) hc.2 hd

private theorem covers_near :
    checkLeaves .near preliminaryPartition Region.near.root id = true := by
  decide +kernel

private theorem covers_ordinaryLower :
    checkLeaves .ordinaryLower preliminaryPartition Region.ordinaryLower.root id = true := by
  decide +kernel

private theorem retained_of_covers {r : Region} (hr_root : r.root = initial)
    (hc : checkLeaves r preliminaryPartition r.root id = true)
    (comparison : BatchComparison .g10Sharp initial numericalPaths) : RetainedComparisons .g10Sharp r := by
  apply Regional.retained_of_remaining
  intro path b hd hret hchk
  have hs := checkLeaves_sound hc hd
  simp only [Region.retains, hd] at hret
  simp only [hret, hchk, id_eq, Bool.not_true, Bool.false_or, decide_eq_true_eq] at hs
  exact comparison.at_path hs (hr_root ▸ hd)

/-- Strict comparison for `.g10Sharp` throughout `Ω \ (Ω₀ ∪ Υ)`. -/
public theorem fullDomain_of_numerical (comparison : BatchComparison .g10Sharp initial numericalPaths) :
    FullDomainComparison .g10Sharp :=
  Regional.fullDomain_of_two_blocks .g10Sharp
    (strictOnBlock_of_retained (retained_of_covers rfl covers_near comparison))
    (strictOnBlock_of_retained (retained_of_covers rfl covers_ordinaryLower comparison))

end FivePointEnergy.Tasks.G6.Task_G6_9
