module

public import FivePointEnergy.Tasks.G4.Task_G4_6.Conditional
import FivePointEnergy.Tasks.G4.Task_G4_1
import FivePointEnergy.Tasks.G4.Task_G4_3
import FivePointEnergy.Tasks.G4.Task_G4_4.BoxSoundness
import FivePointEnergy.Tasks.G4.Task_G4_4.UpperExponent
import FivePointEnergy.Tasks.G4.Task_G4_8
import Mathlib.Tactic.NormNum

namespace FivePointEnergy.Tasks.G4.Task_G4_6

open Set FivePointEnergy.Contracts FivePointEnergy.TaskStatements.G4

/-- Close Critical III using the verified upper-exponent certificate at `s = 15`. -/
public theorem closedProof : G4_6 := by
  apply proof diagonal_strictConvex_critical
  intro t ht
  have hb : t ∈ broadInterval :=
    ⟨(by norm_num : (43 : ℝ) / 64 ≤ 55 / 64).trans ht.1,
      ht.2.trans (by norm_num : (56 : ℝ) / 64 ≤ 1)⟩
  have boxes := Task_G4_4.BoxSoundness.proof Task_G4_1.proof Task_G4_3.proof Task_G4_8.proof
  exact Task_G4_4.UpperExponent.proof boxes 15 (by norm_num : (15 : ℝ) ∈ Icc (59 / 4) 15)
    t hb t hb

end FivePointEnergy.Tasks.G4.Task_G4_6
