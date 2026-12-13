module

public import FivePointEnergy.Tasks.G2.Task_G2_3.PowerChecks.Pair23
import FivePointEnergy.Tasks.G2.Task_G2_3.Reflections
import FivePointEnergy.Tasks.G2.Task_G2_3.PowerChecks.North0

/-! Exact replays of truncated products for the north location 2. -/

public section

set_option Elab.async false

namespace FivePointEnergy.Tasks.G2.Task_G2_3.PowerChecks.North2

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl1 : checkJet 6 (readJet northPower2_1)
    (reflectJet 1 0 (readJet northPower0_1)) = true := by decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl2 : checkJet 6 (readJet northPower2_2)
    (reflectJet 1 0 (readJet northPower0_2)) = true := by decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl4 : checkJet 6 (readJet northPower2_4)
    (reflectJet 1 0 (readJet northPower0_4)) = true := by decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl5 : checkJet 6 (readJet northPower2_5)
    (reflectJet 1 0 (readJet northPower0_5)) = true := by decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl6 : checkJet 6 (readJet northPower2_6)
    (reflectJet 1 0 (readJet northPower0_6)) = true := by decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl10 : checkJet 6 (readJet northPower2_10)
    (reflectJet 1 0 (readJet northPower0_10)) = true := by decide +kernel

theorem check2 : checkJet 6 (readJet northPower2_2)
    (mulJet (readJet northPower2_1) (readJet northPower2_1)) = true :=
  checkJet_of_reflected_product refl1 refl1 refl2 North0.check2

theorem check4 : checkJet 6 (readJet northPower2_4)
    (mulJet (readJet northPower2_2) (readJet northPower2_2)) = true :=
  checkJet_of_reflected_product refl2 refl2 refl4 North0.check4

theorem check5 : checkJet 6 (readJet northPower2_5)
    (mulJet (readJet northPower2_4) (readJet northPower2_1)) = true :=
  checkJet_of_reflected_product refl4 refl1 refl5 North0.check5

theorem check6 : checkJet 6 (readJet northPower2_6)
    (mulJet (readJet northPower2_4) (readJet northPower2_2)) = true :=
  checkJet_of_reflected_product refl4 refl2 refl6 North0.check6

theorem check10 : checkJet 6 (readJet northPower2_10)
    (mulJet (readJet northPower2_5) (readJet northPower2_5)) = true :=
  checkJet_of_reflected_product refl5 refl5 refl10 North0.check10

end FivePointEnergy.Tasks.G2.Task_G2_3.PowerChecks.North2
