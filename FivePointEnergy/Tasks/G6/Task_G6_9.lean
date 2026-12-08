module

public import FivePointEnergy.TaskStatements.G6
import FivePointEnergy.Tasks.G6.Batch
import FivePointEnergy.Tasks.G6.Task_G6_9.Coverage
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0022020
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0022031
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023120
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023131
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0132031
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0133120
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0133131
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1012020
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1012023
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1012030
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1012031
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1012032
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1013020
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1013120
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1013130
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1013131
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1022030
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1022031
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023020
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023023
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023031
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023120
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023123
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023131
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023132
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1032031
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1102031
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1103120
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1132030
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1132031
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1133020
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1133023
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1133031
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1133120
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1133123
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1133131
import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1133132

/-! G6-9: full-domain strict comparison for `.g10Sharp` on `Ω \ (Ω₀ ∪ Υ)`. -/

namespace FivePointEnergy.Tasks.G6.Task_G6_9

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.Tasks.G6.ReducedCoverage

private theorem batch_append {p : PotentialId} {root : Block} {xs ys : List (List (Fin 4))}
    (hx : BatchComparison p root xs) (hy : BatchComparison p root ys) :
    BatchComparison p root (xs ++ ys) := fun path hm =>
  (List.mem_append.mp hm).elim (hx path) (hy path)

private theorem numericalComparison : BatchComparison .g10Sharp initial numericalPaths :=
  (batch_append Batches.g10Sharp_root0_0022020.proof
    (batch_append Batches.g10Sharp_root0_0022031.proof
    (batch_append Batches.g10Sharp_root0_0023120.proof
    (batch_append Batches.g10Sharp_root0_0023131.proof
    (batch_append Batches.g10Sharp_root0_0132031.proof
    (batch_append Batches.g10Sharp_root0_0133120.proof
    (batch_append Batches.g10Sharp_root0_0133131.proof
    (batch_append Batches.g10Sharp_root0_1012020.proof
    (batch_append Batches.g10Sharp_root0_1012023.proof
    (batch_append Batches.g10Sharp_root0_1012030.proof
    (batch_append Batches.g10Sharp_root0_1012031.proof
    (batch_append Batches.g10Sharp_root0_1012032.proof
    (batch_append Batches.g10Sharp_root0_1013020.proof
    (batch_append Batches.g10Sharp_root0_1013120.proof
    (batch_append Batches.g10Sharp_root0_1013130.proof
    (batch_append Batches.g10Sharp_root0_1013131.proof
    (batch_append Batches.g10Sharp_root0_1022030.proof
    (batch_append Batches.g10Sharp_root0_1022031.proof
    (batch_append Batches.g10Sharp_root0_1023020.proof
    (batch_append Batches.g10Sharp_root0_1023023.proof
    (batch_append Batches.g10Sharp_root0_1023031.proof
    (batch_append Batches.g10Sharp_root0_1023120.proof
    (batch_append Batches.g10Sharp_root0_1023123.proof
    (batch_append Batches.g10Sharp_root0_1023131.proof
    (batch_append Batches.g10Sharp_root0_1023132.proof
    (batch_append Batches.g10Sharp_root0_1032031.proof
    (batch_append Batches.g10Sharp_root0_1102031.proof
    (batch_append Batches.g10Sharp_root0_1103120.proof
    (batch_append Batches.g10Sharp_root0_1132030.proof
    (batch_append Batches.g10Sharp_root0_1132031.proof
    (batch_append Batches.g10Sharp_root0_1133020.proof
    (batch_append Batches.g10Sharp_root0_1133023.proof
    (batch_append Batches.g10Sharp_root0_1133031.proof
    (batch_append Batches.g10Sharp_root0_1133120.proof
    (batch_append Batches.g10Sharp_root0_1133123.proof
    (batch_append Batches.g10Sharp_root0_1133131.proof
    Batches.g10Sharp_root0_1133132.proof))))))))))))))))))))))))))))))))))))

public theorem proof : FullDomainComparison .g10Sharp :=
  fullDomain_of_numerical numericalComparison

end FivePointEnergy.Tasks.G6.Task_G6_9
