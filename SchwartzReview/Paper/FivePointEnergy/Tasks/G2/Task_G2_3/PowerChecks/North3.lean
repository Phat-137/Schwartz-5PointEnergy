module

public import FivePointEnergy.Tasks.G2.Task_G2_3.PowerChecks.North2
import FivePointEnergy.Tasks.G2.Task_G2_3.Reflections
import FivePointEnergy.Tasks.G2.Task_G2_3.PowerChecks.North1

/-! Exact replays of truncated products for the north location 3. -/

public section

set_option Elab.async false

namespace FivePointEnergy.Tasks.G2.Task_G2_3.PowerChecks.North3

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl1 : checkJet 6 (readJet northPower3_1)
    (reflectJet 0 1 (readJet northPower1_1)) = true := by decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl2 : checkJet 6 (readJet northPower3_2)
    (reflectJet 0 1 (readJet northPower1_2)) = true := by decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl4 : checkJet 6 (readJet northPower3_4)
    (reflectJet 0 1 (readJet northPower1_4)) = true := by decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl5 : checkJet 6 (readJet northPower3_5)
    (reflectJet 0 1 (readJet northPower1_5)) = true := by decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl6 : checkJet 6 (readJet northPower3_6)
    (reflectJet 0 1 (readJet northPower1_6)) = true := by decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl10 : checkJet 6 (readJet northPower3_10)
    (reflectJet 0 1 (readJet northPower1_10)) = true := by decide +kernel

theorem check2 : checkJet 6 (readJet northPower3_2)
    (mulJet (readJet northPower3_1) (readJet northPower3_1)) = true :=
  checkJet_of_reflected_product refl1 refl1 refl2 North1.check2

theorem check4 : checkJet 6 (readJet northPower3_4)
    (mulJet (readJet northPower3_2) (readJet northPower3_2)) = true :=
  checkJet_of_reflected_product refl2 refl2 refl4 North1.check4

theorem check5 : checkJet 6 (readJet northPower3_5)
    (mulJet (readJet northPower3_4) (readJet northPower3_1)) = true :=
  checkJet_of_reflected_product refl4 refl1 refl5 North1.check5

theorem check6 : checkJet 6 (readJet northPower3_6)
    (mulJet (readJet northPower3_4) (readJet northPower3_2)) = true :=
  checkJet_of_reflected_product refl4 refl2 refl6 North1.check6

theorem check10 : checkJet 6 (readJet northPower3_10)
    (mulJet (readJet northPower3_5) (readJet northPower3_5)) = true :=
  checkJet_of_reflected_product refl5 refl5 refl10 North1.check10

end FivePointEnergy.Tasks.G2.Task_G2_3.PowerChecks.North3
