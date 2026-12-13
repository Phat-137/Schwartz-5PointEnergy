module

public import FivePointEnergy.PaperV4.L23Bounds
import FivePointEnergy.PaperV4.L23Data.Power1
import FivePointEnergy.PaperV4.L23Data.Power2
import FivePointEnergy.PaperV4.L23Data.Power3
import FivePointEnergy.PaperV4.L23Data.Power4
import FivePointEnergy.PaperV4.L23Data.Power5
import FivePointEnergy.PaperV4.L23Data.Power6
import FivePointEnergy.PaperV4.L23Data.Power10

/-! Kernel verification of the original seventh-derivative coefficient bounds. -/

namespace FivePointEnergy.PaperV4.L23

open TaskStatements.G2

/-- The absolute seventh partials of the finite-pair powers obey the bounds obtained
from the coefficient sums of Schwartz v4 §5.5 (66). -/
public theorem pairBound (k : ℕ) (hk : k ∈ usedExponents) (I : Fin 7 → Fin 4) (q : Coord 4) :
    |mixedPartial I (pairPower k) q| ≤ (maxWeight k : ℝ) := by
  simp only [usedExponents, Finset.mem_insert, Finset.mem_singleton] at hk
  rcases hk with rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact Power1.bound I q
  · exact Power2.bound I q
  · exact Power3.bound I q
  · exact Power4.bound I q
  · exact Power5.bound I q
  · exact Power6.bound I q
  · exact Power10.bound I q

end FivePointEnergy.PaperV4.L23
