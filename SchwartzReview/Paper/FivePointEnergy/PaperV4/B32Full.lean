module

public import FivePointEnergy.PaperV4.B32Coefficients
public import FivePointEnergy.PaperV4.B32SecondCoefficients.BothPositive
public import FivePointEnergy.PaperV4.B32SecondCoefficients.PositiveNegative
public import FivePointEnergy.PaperV4.B32SecondCoefficients.NegativePositive
public import FivePointEnergy.PaperV4.B32SecondCoefficients.BothNegative
import Mathlib.Tactic.FinCases

@[expose] public section
noncomputable section

namespace FivePointEnergy.PaperV4

open FivePointEnergy.Tasks.G3.PaperCube
open B32SecondCoefficients

/-- Weak positive dominance of the pure second d derivative. -/
def B32SecondD_wpd (s t : Bool) : B32WeakPositiveDominance
    (fun x => B32SecondD (x 0) (x 1) (x 2) (x 3) (x 4) s t) := by
  cases s <;> cases t
  · exact BothNegative.secondD
  · exact NegativePositive.secondD
  · exact PositiveNegative.secondD
  · exact BothPositive.secondD

/-- Weak positive dominance of the pure second e derivative. -/
def B32SecondE_wpd (s t : Bool) : B32WeakPositiveDominance
    (fun x => B32SecondE (x 0) (x 1) (x 2) (x 3) (x 4) s t) := by
  cases s <;> cases t
  · exact BothNegative.secondE
  · exact NegativePositive.secondE
  · exact PositiveNegative.secondE
  · exact BothPositive.secondE

/-- The a-weighted d derivative test in the companion Mathematica code. -/
def B32SecondD_times_a_wpd (s t : Bool) : B32WeakPositiveDominance
    (fun x => x 0 * B32SecondD (x 0) (x 1) (x 2) (x 3) (x 4) s t) := by
  cases s <;> cases t
  · exact BothNegative.secondDTimesA
  · exact NegativePositive.secondDTimesA
  · exact PositiveNegative.secondDTimesA
  · exact BothPositive.secondDTimesA

/-- The a-weighted e derivative test in the companion Mathematica code. -/
def B32SecondE_times_a_wpd (s t : Bool) : B32WeakPositiveDominance
    (fun x => x 0 * B32SecondE (x 0) (x 1) (x 2) (x 3) (x 4) s t) := by
  cases s <;> cases t
  · exact BothNegative.secondETimesA
  · exact NegativePositive.secondETimesA
  · exact PositiveNegative.secondETimesA
  · exact BothPositive.secondETimesA

/-- Weak positive dominance of the directional derivative in (1,2). -/
def B32Direction_wpd (s t : Bool) : B32WeakPositiveDominance
    (fun x => B32Direction (x 0) (x 1) (x 2) (x 3) (x 4) s t) := by
  cases s <;> cases t
  · exact B32Coefficients.bothNegativeWpd
  · exact B32Coefficients.negativePositiveWpd
  · exact B32Coefficients.positiveNegativeWpd
  · exact B32Coefficients.bothPositiveWpd

/-- The a-weighted directional derivative test in the companion code. -/
def B32Direction_times_a_wpd (s t : Bool) : B32WeakPositiveDominance
    (fun x => x 0 * B32Direction (x 0) (x 1) (x 2) (x 3) (x 4) s t) := by
  cases s <;> cases t
  · exact B32Coefficients.bothNegativeTimesA
  · exact B32Coefficients.negativePositiveTimesA
  · exact B32Coefficients.positiveNegativeTimesA
  · exact B32Coefficients.bothPositiveTimesA

/-- Item 2 of the proof of Lemma 6.9 on the entire five-dimensional cube. -/
theorem B32_pure_derivatives_nonneg (a b c d e : ℝ) (s t : Bool)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (hd : d ∈ UnitInterval) (he : e ∈ UnitInterval) :
    0 ≤ deriv (deriv (fun u => B32Numerator a b c u e s t)) d ∧
      0 ≤ deriv (deriv (fun u => B32Numerator a b c d u s t)) e := by
  rw [B32SecondD_eq, B32SecondE_eq]
  have hx : ∀ i : Fin 5, ![a,b,c,d,e] i ∈ UnitInterval := by
    intro i
    fin_cases i <;> assumption
  exact ⟨(B32SecondD_wpd s t).nonneg ![a,b,c,d,e] hx,
    (B32SecondE_wpd s t).nonneg ![a,b,c,d,e] hx⟩

/-- Lemma 6.9, using the full-cube weak positive dominance of the two pure
second derivatives and of the directional derivative before integration. -/
theorem lemma69_via_full_coefficients (a b c d e : ℝ) (s t : Bool)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (hd : d ∈ UnitInterval) (he : e ∈ UnitInterval) :
    0 ≤ B32Numerator a b c d e s t := by
  have hz : (0 : ℝ) ∈ UnitInterval := ⟨le_rfl, zero_le_one⟩
  refine B32_numerator_from_signs a b c s t
    (fun u hu => (B32_pure_derivatives_nonneg a b c u 0 s t ha hb hc hu hz).1)
    (fun u hu => (B32_pure_derivatives_nonneg a b c 0 u s t ha hb hc hz hu).2)
    ?_ d hd e he
  intro x y v hx hy
  rw [(B32Direction_hasDerivAt a b c x y v s t).deriv]
  apply (B32Direction_wpd s t).nonneg ![a,b,c,x+v,y+2*v]
  intro i
  fin_cases i <;> assumption

end FivePointEnergy.PaperV4
