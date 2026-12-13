module

public import FivePointEnergy.PaperV4.B32AxisPrefixes
public import FivePointEnergy.PaperV4.B32Coefficients.BothPositive
public import FivePointEnergy.PaperV4.B32Coefficients.PositiveNegative
public import FivePointEnergy.PaperV4.B32Coefficients.NegativePositive
public import FivePointEnergy.PaperV4.B32Coefficients.BothNegative

@[expose] public section

namespace FivePointEnergy.PaperV4

open FivePointEnergy.Tasks.G3.PaperCube

/-- The four coefficient certificates give the directional estimate on the whole affine cube. -/
theorem B32_direction_nonneg (a b c d e : ℝ) (s t : Bool)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (hd : d ∈ UnitInterval) (he : e ∈ UnitInterval) :
    0 ≤ B32Direction a b c d e s t := by
  cases s <;> cases t
  · exact B32Coefficients.bothNegative a b c d e ha hb hc hd he
  · exact B32Coefficients.negativePositive a b c d e ha hb hc hd he
  · exact B32Coefficients.positiveNegative a b c d e ha hb hc hd he
  · exact B32Coefficients.bothPositive a b c d e ha hb hc hd he

/-- Lemma 6.9 by integrating along the two axes and then in direction (1,2). -/
theorem lemma69_via_coefficients (a b c d e : ℝ) (s t : Bool)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (hd : d ∈ UnitInterval) (he : e ∈ UnitInterval) :
    0 ≤ B32Numerator a b c d e s t := by
  refine B32_numerator_from_signs a b c s t
    (B32_axis_d_via_prefixes a b c s t ha hb hc)
    (B32_axis_e_via_prefixes a b c s t ha hb hc) ?_ d hd e he
  intro x y v hx hy
  rw [(B32Direction_hasDerivAt a b c x y v s t).deriv]
  exact B32_direction_nonneg a b c (x+v) (y+2*v) s t ha hb hc hx hy

end FivePointEnergy.PaperV4
