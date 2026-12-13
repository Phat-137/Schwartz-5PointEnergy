module

public import FivePointEnergy.Tasks.G6.NumericalStatements
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_0022020
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_0022031
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_0023120
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_0023131
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_0132031
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_0133120
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_0133131
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1012020
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1012023
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1012030
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1012031
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1012032
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1013020
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1013031
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1013120
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1013123
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1013131
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1013132
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1022020
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1022030
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1022031
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1022032
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023023
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023031
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023032
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023123
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023130
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023131
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023132
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1032031
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1032032
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1033120
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1033131
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1102030
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1102031
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1103020
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1103031
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1103120
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1103131
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1132030
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1132031
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1132032
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133020
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133023
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133031
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133120
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133123
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133130
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133131
import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133132

namespace FivePointEnergy.Tasks.G6.Task_G6_7

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6

private theorem batch_append {p : PotentialId} {root : Block} {xs ys : List (List (Fin 4))}
    (hx : BatchComparison p root xs) (hy : BatchComparison p root ys) :
    BatchComparison p root (xs ++ ys) := fun path hm =>
  (List.mem_append.mp hm).elim (hx path) (hy path)

/-- The energy is strictly above the TBP energy on the target part of every numerical root box. -/
public theorem numericalComparison : BatchComparison .g5Flat initial numericalPaths :=
  (batch_append Batches.g5Flat_root0_0022020.proof
    (batch_append Batches.g5Flat_root0_0022031.proof
    (batch_append Batches.g5Flat_root0_0023120.proof
    (batch_append Batches.g5Flat_root0_0023131.proof
    (batch_append Batches.g5Flat_root0_0132031.proof
    (batch_append Batches.g5Flat_root0_0133120.proof
    (batch_append Batches.g5Flat_root0_0133131.proof
    (batch_append Batches.g5Flat_root0_1012020.proof
    (batch_append Batches.g5Flat_root0_1012023.proof
    (batch_append Batches.g5Flat_root0_1012030.proof
    (batch_append Batches.g5Flat_root0_1012031.proof
    (batch_append Batches.g5Flat_root0_1012032.proof
    (batch_append Batches.g5Flat_root0_1013020.proof
    (batch_append Batches.g5Flat_root0_1013031.proof
    (batch_append Batches.g5Flat_root0_1013120.proof
    (batch_append Batches.g5Flat_root0_1013123.proof
    (batch_append Batches.g5Flat_root0_1013131.proof
    (batch_append Batches.g5Flat_root0_1013132.proof
    (batch_append Batches.g5Flat_root0_1022020.proof
    (batch_append Batches.g5Flat_root0_1022030.proof
    (batch_append Batches.g5Flat_root0_1022031.proof
    (batch_append Batches.g5Flat_root0_1022032.proof
    (batch_append Batches.g5Flat_root0_1023020.proof
    (batch_append Batches.g5Flat_root0_1023023.proof
    (batch_append Batches.g5Flat_root0_1023031.proof
    (batch_append Batches.g5Flat_root0_1023032.proof
    (batch_append Batches.g5Flat_root0_1023120.proof
    (batch_append Batches.g5Flat_root0_1023123.proof
    (batch_append Batches.g5Flat_root0_1023130.proof
    (batch_append Batches.g5Flat_root0_1023131.proof
    (batch_append Batches.g5Flat_root0_1023132.proof
    (batch_append Batches.g5Flat_root0_1032031.proof
    (batch_append Batches.g5Flat_root0_1032032.proof
    (batch_append Batches.g5Flat_root0_1033120.proof
    (batch_append Batches.g5Flat_root0_1033131.proof
    (batch_append Batches.g5Flat_root0_1102030.proof
    (batch_append Batches.g5Flat_root0_1102031.proof
    (batch_append Batches.g5Flat_root0_1103020.proof
    (batch_append Batches.g5Flat_root0_1103031.proof
    (batch_append Batches.g5Flat_root0_1103120.proof
    (batch_append Batches.g5Flat_root0_1103131.proof
    (batch_append Batches.g5Flat_root0_1132030.proof
    (batch_append Batches.g5Flat_root0_1132031.proof
    (batch_append Batches.g5Flat_root0_1132032.proof
    (batch_append Batches.g5Flat_root0_1133020.proof
    (batch_append Batches.g5Flat_root0_1133023.proof
    (batch_append Batches.g5Flat_root0_1133031.proof
    (batch_append Batches.g5Flat_root0_1133120.proof
    (batch_append Batches.g5Flat_root0_1133123.proof
    (batch_append Batches.g5Flat_root0_1133130.proof
    (batch_append Batches.g5Flat_root0_1133131.proof
    Batches.g5Flat_root0_1133132.proof)))))))))))))))))))))))))))))))))))))))))))))))))))

end FivePointEnergy.Tasks.G6.Task_G6_7
