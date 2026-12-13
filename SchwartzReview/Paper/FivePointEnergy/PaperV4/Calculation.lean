module

public import FivePointEnergy.TaskStatements.G6
public import FivePointEnergy.TaskStatements.G4

/-! Mathematical outputs of the large calculations in Schwartz v4. -/

@[expose] public section

namespace FivePointEnergy.PaperV4

open Contracts
open TaskStatements.G6 (FullDomainComparison)

/-- The strict comparisons in Theorem 3.12, using the TBP as the reference energy. -/
structure Theorem312 : Prop where
  quartic : ∀ p ∈ omega \ omega0, energy (G 4) tbp < avatarEnergy (G 4) p
  shiftedQuintic : ∀ p ∈ omega \ omega0,
    energy Auxiliary.g5Flat.potential tbp < avatarEnergy Auxiliary.g5Flat.potential p
  sextic : ∀ p ∈ omega \ omega0, energy (G 6) tbp < avatarEnergy (G 6) p
  sharpDecic : ∀ p ∈ (omega \ omega0) \ upsilon,
    energy Auxiliary.g10Sharp.potential tbp < avatarEnergy Auxiliary.g10Sharp.potential p
  doublySharpDecic : ∀ p ∈ upsilon,
    energy Auxiliary.g10SharpSharp.potential tbp < avatarEnergy Auxiliary.g10SharpSharp.potential p

/-- The exterior cubic comparison in Theorem 3.15. -/
def Theorem315 : Prop :=
  ∀ p ∈ omegaStar \ omega0, energy (G 3) tbp < avatarEnergy (G 3) p

/-- The two domains of Theorem 3.9 in the planar coordinates of §3.5. -/
structure Theorem39 : Prop where
  lower : ∀ s ∈ Set.Icc (13 : ℝ) 15, ∀ x ∈ broadInterval, ∀ y ∈ broadInterval,
    energy (riesz s) tbp < axisEnergy s x y
  upper : ∀ s ∈ Set.Icc (15 : ℝ) sPlus, ∀ x ∈ broadInterval, ∀ y ∈ broadInterval,
    (x ∉ criticalInterval ∨ y ∉ criticalInterval) →
    energy (riesz s) tbp < axisEnergy s x y

theorem criticalII_iff : CriticalII ↔ Theorem39 := by
  constructor
  · intro h
    exact ⟨fun s hs x hx y hy => (h x hx y hy).1 s hs,
      fun s hs x hx y hy hout => (h x hx y hy).2 hout s hs⟩
  · intro h x hx y hy
    exact ⟨fun s hs => h.lower s hs x hx y hy,
      fun hout s hs => h.upper s hs x hx y hy hout⟩

private theorem outsideBoth_iff {p : Parameters} :
    p ∈ (omega \ omega0) \ upsilon ↔ p ∈ CalculationDomain .g10Sharp := by
  change (p ∈ omega ∧ p ∉ omega0) ∧ p ∉ upsilon ↔
    p ∈ omega ∧ p ∉ omega0 ∪ upsilon
  simp only [Set.mem_union, not_or]
  exact and_assoc

theorem theorem312_of_comparisons
    (h4 : FullDomainComparison .g4) (h5 : FullDomainComparison .g5Flat)
    (h6 : FullDomainComparison .g6) (h10 : FullDomainComparison .g10Sharp)
    (h10' : FullDomainComparison .g10SharpSharp) : Theorem312 :=
  ⟨h4, h5, h6, fun p hp => h10 p (outsideBoth_iff.mp hp), h10'⟩

theorem Theorem312.sharpComparison (h : Theorem312) : FullDomainComparison .g10Sharp :=
  fun p hp => h.sharpDecic p (outsideBoth_iff.mpr hp)

end FivePointEnergy.PaperV4
