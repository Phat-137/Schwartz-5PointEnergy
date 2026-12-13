module

public import FivePointEnergy.Tasks.G2.Task_G2_3.PowerChecks.Pair03
import FivePointEnergy.Tasks.G2.Task_G2_3.Reflections

/-! Exact replays of truncated products for the pair location 1, 2. -/

public section

set_option Elab.async false

namespace FivePointEnergy.Tasks.G2.Task_G2_3.PowerChecks.Pair12

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl1 : checkJet 6 (readJet pairPower1_2_1)
    (swapJet (reflectJet 1 0 (readJet pairPower0_1_1))) = true := by decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl2 : checkJet 6 (readJet pairPower1_2_2)
    (swapJet (reflectJet 1 0 (readJet pairPower0_1_2))) = true := by decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl4 : checkJet 6 (readJet pairPower1_2_4)
    (swapJet (reflectJet 1 0 (readJet pairPower0_1_4))) = true := by decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl5 : checkJet 6 (readJet pairPower1_2_5)
    (swapJet (reflectJet 1 0 (readJet pairPower0_1_5))) = true := by decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl6 : checkJet 6 (readJet pairPower1_2_6)
    (swapJet (reflectJet 1 0 (readJet pairPower0_1_6))) = true := by decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 8000000 in
private theorem refl10 : checkJet 6 (readJet pairPower1_2_10)
    (swapJet (reflectJet 1 0 (readJet pairPower0_1_10))) = true := by decide +kernel

theorem check2 : checkJet 6 (readJet pairPower1_2_2)
    (mulJet (readJet pairPower1_2_1) (readJet pairPower1_2_1)) = true :=
  checkJet_of_swapped_reflected_product refl1 refl1 refl2 Pair01.check2

theorem check4 : checkJet 6 (readJet pairPower1_2_4)
    (mulJet (readJet pairPower1_2_2) (readJet pairPower1_2_2)) = true :=
  checkJet_of_swapped_reflected_product refl2 refl2 refl4 Pair01.check4

theorem check5 : checkJet 6 (readJet pairPower1_2_5)
    (mulJet (readJet pairPower1_2_4) (readJet pairPower1_2_1)) = true :=
  checkJet_of_swapped_reflected_product refl4 refl1 refl5 Pair01.check5

theorem check6 : checkJet 6 (readJet pairPower1_2_6)
    (mulJet (readJet pairPower1_2_4) (readJet pairPower1_2_2)) = true :=
  checkJet_of_swapped_reflected_product refl4 refl2 refl6 Pair01.check6

theorem check10 : checkJet 6 (readJet pairPower1_2_10)
    (mulJet (readJet pairPower1_2_5) (readJet pairPower1_2_5)) = true :=
  checkJet_of_swapped_reflected_product refl5 refl5 refl10 Pair01.check10

end FivePointEnergy.Tasks.G2.Task_G2_3.PowerChecks.Pair12
