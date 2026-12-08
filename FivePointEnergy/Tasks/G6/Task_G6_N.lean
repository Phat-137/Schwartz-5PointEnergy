module

public import FivePointEnergy.Tasks.G6.Task_G6_N.Coverage
import FivePointEnergy.Tasks.G6.Batches.g3_root0_0022020
import FivePointEnergy.Tasks.G6.Batches.g3_root0_0022031
import FivePointEnergy.Tasks.G6.Batches.g3_root0_0023120
import FivePointEnergy.Tasks.G6.Batches.g3_root0_0023131
import FivePointEnergy.Tasks.G6.Batches.g3_root0_0132031
import FivePointEnergy.Tasks.G6.Batches.g3_root0_0133120
import FivePointEnergy.Tasks.G6.Batches.g3_root0_0133131
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1012020
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1012023
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1012030
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1012032
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1013120
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1013130
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1013131
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1022020
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1022030
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1022031
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1022032
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1023020
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1023123
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1023130
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1023131
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1023132
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1032031
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1032032
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1033131
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1102031
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1103120
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1103123
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1132030
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1132031
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1132032
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1133020
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1133023
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1133031
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1133120
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1133123
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1133131
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1133132
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031
import FivePointEnergy.Tasks.G6.Batches.g3_root0_1023120

/-! Cubic comparison on the extended domain of the negative-exponent calculation. -/

@[expose] public section

namespace FivePointEnergy.Tasks.G6.Task_G6_N

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6

/-- The cubic energy exceeds its triangular-bipyramid value throughout the target domain. -/
theorem proof : FullDomainComparison .g3 := by
  apply fullDomain_of_batches
  simp only [cubicBatches, List.forall_mem_cons]
  exact ⟨Batches.g3_root0_0022020.proof,
    Batches.g3_root0_0022031.proof,
    Batches.g3_root0_0023120.proof,
    Batches.g3_root0_0023131.proof,
    Batches.g3_root0_0132031.proof,
    Batches.g3_root0_0133120.proof,
    Batches.g3_root0_0133131.proof,
    Batches.g3_root0_1012020.proof,
    Batches.g3_root0_1012023.proof,
    Batches.g3_root0_1012030.proof,
    Batches.g3_root0_1012031.proof,
    Batches.g3_root0_1012032.proof,
    Batches.g3_root0_1013120.proof,
    Batches.g3_root0_1013130.proof,
    Batches.g3_root0_1013131.proof,
    Batches.g3_root0_1022020.proof,
    Batches.g3_root0_1022030.proof,
    Batches.g3_root0_1022031.proof,
    Batches.g3_root0_1022032.proof,
    Batches.g3_root0_1023020.proof,
    Batches.g3_root0_1023123.proof,
    Batches.g3_root0_1023130.proof,
    Batches.g3_root0_1023131.proof,
    Batches.g3_root0_1023132.proof,
    Batches.g3_root0_1032031.proof,
    Batches.g3_root0_1032032.proof,
    Batches.g3_root0_1033131.proof,
    Batches.g3_root0_1102031.proof,
    Batches.g3_root0_1103120.proof,
    Batches.g3_root0_1103123.proof,
    Batches.g3_root0_1132030.proof,
    Batches.g3_root0_1132031.proof,
    Batches.g3_root0_1132032.proof,
    Batches.g3_root0_1133020.proof,
    Batches.g3_root0_1133023.proof,
    Batches.g3_root0_1133031.proof,
    Batches.g3_root0_1133120.proof,
    Batches.g3_root0_1133123.proof,
    Batches.g3_root0_1133131.proof,
    Batches.g3_root0_1133132.proof,
    Batches.g3_root0_1023031.proof,
    Batches.g3_root0_1023120.proof, List.forall_mem_nil _⟩

end FivePointEnergy.Tasks.G6.Task_G6_N
