module

public import FivePointEnergy.Tasks.G4.Task_G4_7.Common
public import FivePointEnergy.Tasks.G4.Task_G4_7.H14
public import FivePointEnergy.Tasks.G4.Task_G4_7.H16
import FivePointEnergy.PaperV4.CriticalC21WPD

/-!
# G4-7: the integer-exponent signs of Critical I (Schwartz v4 §7.1, Lemmas 7.1–7.4)

Delivery for `FivePointEnergy.Tasks.G4.Task_G4_7.proof`, target path
`FivePointEnergy/Tasks/G4/Task_G4_7.lean`.

For `x, y` in the critical interval `I = [55/64, 56/64]` and `z = diagonalMap x y` the task
records five rational signs at the exponents `s = 2, 14, 16`:

* `2 * a z ≤ a x + a y` and `c x y ≤ c z z` (weak, with strictness off the diagonal for the
  cross bases), together with `b < 1 / 2` and `c > 1 / 2`;
* `H₂ (x, y) ≤ H₂ (z, z)`, `H₁₄ (z, z) ≤ H₁₄ (x, y)` and `H₁₆ (z, z) ≤ H₁₆ (x, y)` on the closed
  square, strict when `x ≠ y`.

The opposite-base, cross-base and three integer-exponent comparisons use the original
coefficient-prefix proofs of C1, C22 and C21. On the diagonal the three energy
differences vanish.
-/

@[expose] public section

noncomputable section

namespace FivePointEnergy.Tasks.G4.Task_G4_7

open FivePointEnergy (criticalInterval)
open FivePointEnergy.TaskStatements.G4 (oppositeBase poleBase crossBase otherPairEnergy)
open FivePointEnergy.Contracts (diagonalMap)
open FivePointEnergy.Tasks.G4.Task_G4_1 (diagonalMap_mem_criticalInterval diagonalMap_fixed)
open FivePointEnergy.Tasks.G4.Task_G4_7.Common

/-- Weak sign of the exponent-2 difference on the closed critical square. -/
theorem H2_weak {x y : ℝ} (hx : x ∈ criticalInterval) (hy : y ∈ criticalInterval) :
    otherPairEnergy 2 x y ≤ otherPairEnergy 2 (diagonalMap x y) (diagonalMap x y) := by
  by_cases hxy : x = y
  · subst y
    rw [diagonalMap_fixed]
  · exact (PaperV4.C21_two_wpd hx hy hxy).le

/-- Strict sign of the exponent-2 difference off the diagonal. -/
theorem H2_strict {x y : ℝ} (hx : x ∈ criticalInterval) (hy : y ∈ criticalInterval)
    (hxy : x ≠ y) :
    otherPairEnergy 2 x y < otherPairEnergy 2 (diagonalMap x y) (diagonalMap x y) :=
  PaperV4.C21_two_wpd hx hy hxy

theorem proof : FivePointEnergy.TaskStatements.G4.G4_7 := by
  intro x hx y hy
  dsimp only
  have hz := diagonalMap_mem_criticalInterval hx hy
  refine ⟨PaperV4.C1_s2_wpd hx hy, ?_,
    poleBase_lt_half hx, poleBase_lt_half hy, poleBase_lt_half hz,
    crossBase_gt_half hx hy, crossBase_gt_half hz hz,
    ?_, ?_, ?_, fun _ _ hxy => PaperV4.C21_energy_wpd hx hy hxy⟩
  all_goals
    by_cases hxy : x = y
    · subst y
      rw [diagonalMap_fixed]
  · exact (PaperV4.C22_cross_wpd hx hy hxy).le
  · exact (PaperV4.C21_energy_wpd hx hy hxy).1.le
  · exact (PaperV4.C21_energy_wpd hx hy hxy).2.1.le
  · exact (PaperV4.C21_energy_wpd hx hy hxy).2.2.le

end FivePointEnergy.Tasks.G4.Task_G4_7

-- Local axiom audit (the project's `verify_task.py` repeats this on the delivered module).
#print axioms FivePointEnergy.Tasks.G4.Task_G4_7.proof
