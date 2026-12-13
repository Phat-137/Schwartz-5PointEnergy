module

public import FivePointEnergy.Tasks.G6.NumericalStatements
import FivePointEnergy.Tasks.G6.Regional

/-! Coverage of the ordinary comparison domains from the closed-box numerical comparisons. -/

namespace FivePointEnergy.Tasks.G6

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6 ReducedCoverage

namespace OrdinaryCoverage

private def checkLeaves (paths : List (List (Fin 4))) (p : PotentialId) (r : Region) : Partition → Block → (List (Fin 4) → List (Fin 4)) → Bool
  | .leaf, b, k =>
    !decide (r.retainBox b) || Regional.check p b || decide (k [] ∈ paths)
  | .bisect left right, b, k =>
    checkLeaves paths p r left (xChild b false) (fun p => k (0 :: p)) &&
    checkLeaves paths p r right (xChild b true) (fun p => k (1 :: p))
  | .quarter i sw se ne nw, b, k =>
    checkLeaves paths p r sw (xyChild b i.succ false false) (fun p => k (0 :: p)) &&
    checkLeaves paths p r se (xyChild b i.succ true false) (fun p => k (1 :: p)) &&
    checkLeaves paths p r ne (xyChild b i.succ true true) (fun p => k (2 :: p)) &&
    checkLeaves paths p r nw (xyChild b i.succ false true) (fun p => k (3 :: p))

private theorem checkLeaves_sound {paths : List (List (Fin 4))} {p : PotentialId} {r : Region} {t : Partition} {b child : Block}
    {path : List (Fin 4)} {k : List (Fin 4) → List (Fin 4)}
    (hc : checkLeaves paths p r t b k = true)
    (hd : t.leafBlock b path = some child) :
    !decide (r.retainBox child) || Regional.check p child || decide (k path ∈ paths) := by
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

private theorem retained_of_covers {p : PotentialId} {paths : List (List (Fin 4))} {r : Region} (hr_root : r.root = initial)
    (hc : checkLeaves paths p r preliminaryPartition r.root id = true)
    (comparison : BatchComparison p initial paths) : RetainedComparisons p r := by
  apply Regional.retained_of_remaining
  intro path b hd hret hchk
  have hs := checkLeaves_sound hc hd
  simp only [Region.retains, hd] at hret
  simp only [hret, hchk, id_eq, Bool.not_true, Bool.false_or, decide_eq_true_eq] at hs
  exact comparison.at_path hs (hr_root ▸ hd)

private theorem fullDomain {p : PotentialId} {paths : List (List (Fin 4))}
    (comparison : BatchComparison p initial paths)
    (near : checkLeaves paths p .near preliminaryPartition Region.near.root id = true)
    (lower : checkLeaves paths p .ordinaryLower preliminaryPartition Region.ordinaryLower.root id = true) :
    FullDomainComparison p :=
  Regional.fullDomain_of_two_blocks p
    (strictOnBlock_of_retained (retained_of_covers rfl near comparison))
    (strictOnBlock_of_retained (retained_of_covers rfl lower comparison))

end OrdinaryCoverage


namespace Task_G6_6

/-- Use the strict comparisons on the numerical root boxes to cover the whole domain. -/
public theorem fullDomain_of_numerical (comparison : BatchComparison .g4 initial numericalPaths) :
    FullDomainComparison .g4 :=
  OrdinaryCoverage.fullDomain comparison (by decide +kernel) (by decide +kernel)

end Task_G6_6

namespace Task_G6_7

/-- Use the strict comparisons on the numerical root boxes to cover the whole domain. -/
public theorem fullDomain_of_numerical (comparison : BatchComparison .g5Flat initial numericalPaths) :
    FullDomainComparison .g5Flat :=
  OrdinaryCoverage.fullDomain comparison (by decide +kernel) (by decide +kernel)

end Task_G6_7

namespace Task_G6_8

/-- Use the strict comparisons on the numerical root boxes to cover the whole domain. -/
public theorem fullDomain_of_numerical (comparison : BatchComparison .g6 initial numericalPaths) :
    FullDomainComparison .g6 :=
  OrdinaryCoverage.fullDomain comparison (by decide +kernel) (by decide +kernel)

end Task_G6_8

end FivePointEnergy.Tasks.G6
