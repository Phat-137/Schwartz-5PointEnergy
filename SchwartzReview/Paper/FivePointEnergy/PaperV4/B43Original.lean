module

public import B43ConcreteSigns

@[expose] public section

namespace FivePointEnergy.PaperV4.B43Actual

open B43CoefficientsChecked
open FivePointEnergy.Tasks.G3.PaperCube (UnitInterval)

set_option maxHeartbeats 0
set_option maxRecDepth 40000

theorem signs : B43CoefficientSigns data :=
  B43CoefficientSigns.of_checked_rows data rawRows roundedRows noDuplicate
    checkedRounding.symm rfl rfl checkedSigns

/-- Lemma 6.12 from the checked integer coefficient table and all twelve signs. -/
theorem lemma612 (a b c d : ℝ)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (hd : d ∈ UnitInterval) : 0 ≤ B4Numerator 6 false a b c d :=
  lemma612_from_paper_coefficients data signs a b c d ha hb hc hd

/-- B43 in the coordinates of the negative-offset group of B4. -/
theorem proof : TaskStatements.G3.G3_6 :=
  B43_via_coefficients data signs

end FivePointEnergy.PaperV4.B43Actual
