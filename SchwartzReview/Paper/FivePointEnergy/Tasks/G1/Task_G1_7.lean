module

public import FivePointEnergy.TaskStatements.G1
import FivePointEnergy.Tasks.G1.Task_G1_1
import FivePointEnergy.Tasks.G1.Task_G1_7.Continuation
import FivePointEnergy.Tasks.G1.Task_G1_7.Roots

/-! Four simple roots for Schwartz's middle and upper interpolation cases. -/

namespace FivePointEnergy.Tasks.G1.Task_G1_7

open FivePointEnergy.TaskStatements.G1
open Certificate

public theorem proof : G1_7 := by
  intro s hs
  obtain ⟨r, _, hroot⟩ := Continuation.root_continuation
  obtain ⟨hzero, hfour⟩ := Certificate.endpoint_signs s hs
  refine ⟨beta s, factor s, Certificate.gamma_positive s hs, hzero, hfour,
    Roots.of_unique_critical_point (factor s) (Task_G1_1.roots_field .middle s) ?_⟩
  intro a b ha hb hza hzb
  have h := (hroot ⟨s, hs⟩).2.2
  exact congrArg Subtype.val (((h ⟨a, ha⟩).mp hza).trans ((h ⟨b, hb⟩).mp hzb).symm)

end FivePointEnergy.Tasks.G1.Task_G1_7
