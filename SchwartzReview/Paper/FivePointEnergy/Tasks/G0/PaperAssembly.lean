module

public import FivePointEnergy.Contracts.SevenGroups

public section

namespace FivePointEnergy.Tasks.PaperAssembly

open FivePointEnergy FivePointEnergy.Contracts

/-- Schwartz v4, Theorem 3.1(1), in the paper's unsplit interval. -/
theorem interpolation_low (h : Interpolation) (s : ℝ) (hs : s ∈ Set.Ioc 0 13)
    (X : Config 5) (hX : Valid X)
    (h4 : energy (G 4) tbp < energy (G 4) X)
    (h5 : energy (G 5) tbp < energy (G 5) X)
    (h6 : energy (G 6) tbp < energy (G 6) X)
    (h10 : energy Auxiliary.g10SharpSharp.potential tbp <
      energy Auxiliary.g10SharpSharp.potential X) :
    energy (riesz s) tbp < energy (riesz s) X := by
  by_cases hsplit : s ≤ 6
  · exact h.1 s ⟨hs.1, hsplit⟩ X hX h4 h6
  · exact h.2.1 s ⟨le_of_not_ge hsplit, hs.2⟩ X hX h5 h10

/-- Schwartz v4, Theorem 3.1(2). -/
theorem interpolation_high (h : Interpolation) :
    Interpolates .g5Flat .g10Sharp (Set.Icc 13 sPlus) :=
  h.2.2

private theorem interpolate_all (h : Interpolation) {s : ℝ}
    (hs : s ∈ Set.Ioc 0 sPlus) {X : Config 5} (hX : Valid X)
    (hpot : ∀ a : Auxiliary, energy a.potential tbp < energy a.potential X) :
    energy (riesz s) tbp < energy (riesz s) X := by
  by_cases hc : s ≤ 13
  · exact interpolation_low h s ⟨hs.1, hc⟩ X hX (hpot .g4) (hpot .g5) (hpot .g6)
      (hpot .g10SharpSharp)
  · exact interpolation_high h s ⟨le_of_not_ge hc, hs.2⟩ X hX (hpot .g5Flat) (hpot .g10Sharp)

/-- Schwartz v4, Corollary 3.3, for configurations outside the normalization domain. -/
theorem outside_omega (hc : Containment) (hi : Interpolation) {X : Config 5} (hX : Valid X)
    (hout : ¬ ∃ p ∈ omega, Congruent X (avatar p))
    {s : ℝ} (hs : s ∈ Set.Ioc 0 sPlus) :
    energy (riesz s) tbp < energy (riesz s) X := by
  apply interpolate_all hi hs hX
  intro a
  exact lt_of_not_ge fun ha => hout (hc a X hX ha)

/-- Schwartz v4, Corollary 3.6, with the normalized TBP point omitted from the comparison. -/
theorem local_riesz (hl : LocalAnalysis) (hi : Interpolation) {p : Parameters}
    (hp : p ∈ omega0) (hne : p ≠ fromCoordinates tbpCenter) (hvalid : Valid (avatar p))
    {s : ℝ} (hs : s ∈ Set.Ioc 0 sPlus) :
    energy (riesz s) tbp < avatarEnergy (riesz s) p :=
  interpolate_all hi hs hvalid fun a => hl a p hp hne

end FivePointEnergy.Tasks.PaperAssembly
