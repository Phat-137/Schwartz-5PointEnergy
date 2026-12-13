module

public import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020.Base

/-! Existing flat certificate tree with sparse certificates on selected ancestors. -/

@[expose] public section

namespace FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6

open ShapeReplay
set_option Elab.async false
set_option maxRecDepth 12000
set_option maxHeartbeats 0

theorem part1417 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (875/512))) (.leaf false (.secondMoment (449/256)))) (by decide +kernel)

theorem part1418 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, false), (6, true), (5, false), (0, false), (1, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (779/512))) (.split 1 (.leaf false (.firstMoment (399/256))) (.leaf true (.secondMoment (27/16))))) (by decide +kernel)

theorem part1419 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, false), (6, true), (5, false), (0, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (1739/1024))) (.leaf false (.secondMoment (441/256)))) (by decide +kernel)

theorem part1420 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, false), (6, true), (5, false), (0, true), (2, false), (1, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (773/512))) (.split 1 (.leaf false (.secondMoment (215/128))) (.split 0 (.leaf true (.secondMoment (27/16))) (.split 4 (.leaf false (.firstMoment (199/128))) (.leaf true (.secondMoment (431/256))))))) (by decide +kernel)

theorem part1421 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, false), (6, true), (5, false), (0, true), (2, false), (1, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (221/128))) (.split 6 (.leaf false (.firstMoment (219/128))) (.split 0 (.leaf false (.secondMoment (55/32))) (.leaf false (.secondMoment (439/256)))))) (by decide +kernel)

theorem part1422 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, false), (6, true), (5, false), (0, true), (2, false), (1, true), (4, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (223/128))) (by decide +kernel)

theorem part1423 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, false), (6, true), (5, false), (0, true), (2, false), (1, true), (4, true), (6, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.secondMoment (439/256))) (.split 0 (.leaf false (.secondMoment (219/128))) (.leaf false (.secondMoment (437/256))))) (.leaf false (.firstMoment (1679/1024)))) (by decide +kernel)

theorem part1424 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, false), (6, true), (5, false), (0, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (453/256))) (by decide +kernel)

theorem part1425 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (811/512))) (by decide +kernel)

theorem part1426 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.secondMoment (449/256))) (.split 0 (.leaf false (.secondMoment (223/128))) (.leaf false (.secondMoment (445/256))))) (.leaf false (.firstMoment (1645/1024)))) (by decide +kernel)

theorem part1427 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, false), (5, false), (2, false), (1, false), (6, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (451/256))) (.split 0 (.leaf false (.secondMoment (453/256))) (.leaf false (.secondMoment (57/32))))) (by decide +kernel)

theorem part1428 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, false), (5, false), (2, false), (1, false), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.secondMoment (419/256))) (.split 1 (.leaf false (.secondMoment (431/256))) (.split 4 (.leaf false (.firstMoment (389/256))) (.split 3 (.leaf false (.secondMoment (107/64))) (.split 0 (.leaf false (.secondMoment (431/256))) (.leaf false (.secondMoment (431/256))))))))) (by decide +kernel)

theorem part1429 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, false), (5, false), (2, false), (1, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (447/256))) (by decide +kernel)

theorem part1430 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, false), (5, false), (2, false), (1, true), (4, false), (6, true)]) :=
  sound _ (.split 5 (.split 2 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.firstMoment (845/512))) (.split 3 (.leaf false (.secondMoment (219/128))) (.split 0 (.leaf false (.secondMoment (55/32))) (.leaf false (.secondMoment (439/256))))))) (.leaf false (.secondMoment (449/256)))) (.leaf false (.firstMoment (831/512)))) (by decide +kernel)

theorem part1431 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, false), (5, false), (2, false), (1, true), (4, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (863/512))) (.leaf false (.secondMoment (221/128)))) (by decide +kernel)

theorem part1432 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, false), (5, false), (2, false), (1, true), (4, true), (6, true)]) :=
  sound _ (.split 5 (.split 2 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.firstMoment (421/256))) (.split 5 (.split 3 (.leaf false (.secondMoment (109/64))) (.split 0 (.leaf false (.secondMoment (439/256))) (.leaf false (.secondMoment (219/128))))) (.leaf false (.secondMoment (109/64)))))) (.leaf true (.secondMoment (223/128)))) (.leaf false (.secondMoment (215/128)))) (by decide +kernel)

theorem part1433 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, false), (5, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (225/128))) (.leaf false (.secondMoment (7/4)))) (by decide +kernel)

theorem part1434 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (797/512))) (by decide +kernel)

theorem part1435 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, true), (5, false), (1, false), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (1559/1024))) (by decide +kernel)

theorem part1436 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, true), (5, false), (1, false), (3, true), (2, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (211/128))) (.leaf false (.secondMoment (425/256)))) (by decide +kernel)

theorem part1437 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, true), (5, false), (1, false), (3, true), (2, false), (3, true), (1, false)]) :=
  sound _ (.leaf false (.secondMoment (433/256))) (by decide +kernel)

theorem part1438 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, true), (5, false), (1, false), (3, true), (2, false), (3, true), (1, true)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (97/64))) (.split 6 (.leaf false (.secondMoment (453/256))) (.split 3 (.leaf false (.secondMoment (107/64))) (.split 0 (.leaf false (.firstMoment (819/512))) (.leaf false (.firstMoment (819/512))))))) (by decide +kernel)

theorem part1439 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, true), (5, false), (1, false), (3, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (471/256))) (by decide +kernel)

theorem part1440 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, true), (5, false), (1, true), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (415/256))) (by decide +kernel)

theorem part1441 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, true), (5, false), (1, true), (3, true), (2, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (1671/1024))) (.leaf false (.secondMoment (107/64)))) (by decide +kernel)

theorem part1442 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, true), (5, false), (1, true), (3, true), (2, false), (3, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (445/256))) (by decide +kernel)

theorem part1443 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, true), (5, false), (1, true), (3, true), (2, false), (3, true), (6, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (109/64))) (.split 0 (.leaf false (.secondMoment (437/256))) (.leaf false (.secondMoment (109/64))))) (by decide +kernel)

theorem part1444 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, true), (5, false), (1, true), (3, true), (2, false), (3, true), (6, true), (4, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.secondMoment (217/128))) (.split 0 (.leaf false (.secondMoment (437/256))) (.leaf false (.secondMoment (109/64))))) (.leaf false (.firstMoment (13/8)))) (by decide +kernel)

theorem part1445 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, true), (5, false), (1, true), (3, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (113/64))) (by decide +kernel)

theorem part1446 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, true), (0, true), (6, true), (0, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (1573/1024))) (by decide +kernel)

theorem part1447 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (2/1))) (.split 2 (.split 3 (.leaf false (.secondMoment (483/256))) (.split 3 (.leaf true (.secondMoment (483/256))) (.split 1 (.leaf false (.secondMoment (513/256))) (.leaf false (.secondMoment (125/64)))))) (.leaf false (.secondMoment (503/256))))) (by decide +kernel)

theorem part1448 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, false), (1, true), (4, true), (2, false), (5, false), (4, false), (6, false)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (53/32))) (.leaf true (.secondMoment (113/64)))) (by decide +kernel)

theorem part1449 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, false), (1, true), (4, true), (2, false), (5, false), (4, false), (6, true), (6, false), (6, false)]) :=
  sound _ (.split 2 (.split 4 (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.firstMoment (109/64))) (.split 3 (.leaf true (.firstMoment (437/256))) (.leaf true (.secondMoment (225/128))))))) (.leaf true (.secondMoment (445/256)))) (.leaf true (.secondMoment (469/256)))) (by decide +kernel)

theorem part1450 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, false), (1, true), (4, true), (2, false), (5, false), (4, false), (6, true), (6, false), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.secondMoment (439/256))) (.split 3 (.leaf true (.secondMoment (439/256))) (.split 3 (.leaf true (.secondMoment (439/256))) (.leaf true (.secondMoment (55/32)))))))) (by decide +kernel)

theorem part1451 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, false), (1, true), (4, true), (2, false), (5, false), (4, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.secondMoment (431/256))) (.split 3 (.leaf true (.secondMoment (431/256))) (.split 4 (.leaf true (.secondMoment (217/128))) (.leaf true (.firstMoment (829/512)))))))) (by decide +kernel)

theorem part1452 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, false), (1, true), (4, true), (2, false), (5, false), (4, false), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.secondMoment (423/256))) (.split 5 (.leaf true (.firstMoment (1607/1024))) (.split 3 (.leaf true (.firstMoment (801/512))) (.leaf true (.secondMoment (209/128)))))))) (by decide +kernel)

theorem part1453 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, false), (1, true), (4, true), (2, false), (5, false), (4, true)]) :=
  sound _ (.leaf true (.secondMoment (421/256))) (by decide +kernel)

theorem part1454 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, false), (1, true), (4, true), (2, false), (5, true), (4, false), (6, false)]) :=
  sound _ (.split 5 (.split 5 (.leaf true (.secondMoment (223/128))) (.leaf true (.secondMoment (447/256)))) (.leaf true (.secondMoment (225/128)))) (by decide +kernel)

theorem part1455 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, false), (1, true), (4, true), (2, false), (5, true), (4, false), (6, true), (6, false), (6, false)]) :=
  sound _ (.split 2 (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.secondMoment (445/256))) (.split 3 (.leaf true (.secondMoment (223/128))) (.split 5 (.leaf true (.secondMoment (441/256))) (.leaf true (.secondMoment (439/256)))))))) (.leaf true (.secondMoment (469/256)))) (by decide +kernel)

theorem part1456 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, false), (1, true), (4, true), (2, false), (5, true), (4, false), (6, true), (6, false), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.exclude 6)) (.split 0 (.leaf false (.exclude 6)) (.split 0 (.split 5 (.split 0 (.leaf true (.firstMoment (421/256))) (.leaf true (.firstMoment (1675/1024)))) (.leaf true (.firstMoment (835/512)))) (.split 2 (.split 5 (.split 3 (.leaf false (.firstMoment (13/8))) (.leaf false (.secondMoment (215/128)))) (.split 0 (.leaf false (.secondMoment (215/128))) (.leaf false (.firstMoment (829/512))))) (.leaf false (.secondMoment (457/256)))))))) (by decide +kernel)

theorem part1457 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, false), (1, true), (4, true), (2, false), (5, true), (4, false), (6, true), (6, true), (5, false), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.firstMoment (407/256))) (.split 3 (.leaf true (.secondMoment (211/128))) (.split 5 (.leaf true (.secondMoment (105/64))) (.leaf true (.secondMoment (105/64)))))))) (by decide +kernel)

theorem part1458 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, false), (1, true), (4, true), (2, false), (5, true), (4, false), (6, true), (6, true), (5, false), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.firstMoment (1593/1024))) (.split 3 (.leaf true (.secondMoment (207/128))) (.split 5 (.leaf true (.firstMoment (1589/1024))) (.leaf true (.secondMoment (413/256)))))))) (by decide +kernel)

theorem part1459 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, false), (1, true), (4, true), (2, false), (5, true), (4, false), (6, true), (6, true), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.secondMoment (415/256))) (.split 0 (.leaf false (.exclude 6)) (.split 0 (.split 0 (.leaf true (.firstMoment (101/64))) (.leaf false (.secondMoment (13/8)))) (.split 0 (.leaf false (.secondMoment (415/256))) (.leaf false (.firstMoment (1599/1024))))))))) (by decide +kernel)

theorem part1460 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, false), (1, true), (4, true), (2, false), (5, true), (4, true)]) :=
  sound _ (.split 5 (.leaf true (.secondMoment (411/256))) (.leaf true (.secondMoment (205/128)))) (by decide +kernel)

theorem part1461 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, false), (1, true), (4, true), (2, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.secondMoment (61/32))) (.split 6 (.leaf true (.secondMoment (121/64))) (.split 5 (.leaf true (.secondMoment (465/256))) (.leaf true (.secondMoment (465/256)))))) (.leaf true (.secondMoment (117/64)))) (by decide +kernel)

theorem part1462 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, false), (6, false)]) :=
  sound _ (.leaf true (.secondMoment (221/128))) (by decide +kernel)

theorem part1463 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, false), (6, true), (5, false), (2, false), (1, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (445/256))) (.leaf true (.secondMoment (449/256)))) (by decide +kernel)

theorem part1464 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, false), (6, true), (5, false), (2, false), (1, false), (6, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf true (.secondMoment (433/256))) (.split 1 (.leaf true (.secondMoment (443/256))) (.split 0 (.leaf true (.secondMoment (443/256))) (.leaf true (.secondMoment (443/256))))))) (by decide +kernel)

theorem part1465 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, false), (6, true), (5, false), (2, false), (1, true)]) :=
  sound _ (.split 6 (.leaf true (.secondMoment (221/128))) (.split 5 (.split 0 (.leaf true (.firstMoment (1701/1024))) (.split 0 (.leaf true (.firstMoment (1693/1024))) (.leaf true (.secondMoment (435/256))))) (.leaf true (.firstMoment (1671/1024))))) (by decide +kernel)

theorem part1466 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, false), (6, true), (5, false), (2, true)]) :=
  sound _ (.leaf true (.secondMoment (225/128))) (by decide +kernel)

theorem part1467 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (785/512))) (by decide +kernel)

theorem part1468 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (437/256))) (.leaf false (.secondMoment (437/256)))) (by decide +kernel)

theorem part1469 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, false), (6, true), (5, false), (2, false), (1, false), (1, false)]) :=
  sound _ (.split 6 (.leaf true (.secondMoment (459/256))) (.split 2 (.split 0 (.leaf true (.grouped (1097/512) (209/256) (121/64))) (.leaf true (.grouped (1047/512) (241/256) (511/256)))) (.leaf true (.secondMoment (233/128))))) (by decide +kernel)

theorem part1470 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, false), (6, true), (5, false), (2, false), (1, false), (1, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (447/256))) (.leaf false (.secondMoment (447/256)))) (by decide +kernel)

theorem part1471 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, false), (6, true), (5, false), (2, false), (1, false), (1, true), (6, true)]) :=
  sound _ (.split 5 (.split 4 (.split 2 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.firstMoment (13/8))) (.split 0 (.split 0 (.leaf false (.secondMoment (443/256))) (.leaf false (.secondMoment (443/256)))) (.split 0 (.leaf false (.secondMoment (443/256))) (.leaf false (.secondMoment (443/256))))))) (.leaf false (.secondMoment (457/256)))) (.leaf true (.secondMoment (425/256)))) (.leaf true (.secondMoment (433/256)))) (by decide +kernel)

theorem part1472 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, false), (6, true), (5, false), (2, false), (1, true), (4, false)]) :=
  sound _ (.split 5 (.split 6 (.leaf true (.secondMoment (55/32))) (.split 2 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.firstMoment (831/512))) (.split 3 (.leaf false (.secondMoment (27/16))) (.split 0 (.leaf false (.secondMoment (217/128))) (.leaf false (.secondMoment (433/256))))))) (.leaf true (.secondMoment (443/256))))) (.leaf false (.secondMoment (427/256)))) (by decide +kernel)

theorem part1473 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, false), (6, true), (5, false), (2, false), (1, true), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (1653/1024))) (.leaf true (.secondMoment (107/64)))) (by decide +kernel)

theorem part1474 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, false), (6, true), (5, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (441/256))) (.leaf true (.secondMoment (221/128)))) (by decide +kernel)

theorem part1475 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (1543/1024))) (by decide +kernel)

theorem part1476 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, true), (6, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.secondMoment (219/128))) (.leaf false (.secondMoment (437/256)))) (.leaf false (.firstMoment (803/512)))) (by decide +kernel)

theorem part1477 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, false), (2, false), (1, false), (1, false)]) :=
  sound _ (.split 6 (.leaf true (.secondMoment (115/64))) (.split 2 (.leaf true (.grouped (525/256) (265/256) (1031/512))) (.leaf false (.secondMoment (465/256))))) (by decide +kernel)

theorem part1478 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, false), (2, false), (1, false), (1, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.secondMoment (435/256))) (.split 6 (.leaf false (.secondMoment (451/256))) (.split 5 (.split 3 (.leaf false (.secondMoment (441/256))) (.split 0 (.leaf false (.secondMoment (223/128))) (.leaf false (.secondMoment (223/128))))) (.leaf false (.firstMoment (1649/1024))))))) (by decide +kernel)

theorem part1479 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, false), (2, false), (1, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.secondMoment (213/128))) (.split 6 (.leaf false (.secondMoment (219/128))) (.split 3 (.leaf false (.secondMoment (215/128))) (.split 0 (.leaf false (.secondMoment (27/16))) (.leaf false (.secondMoment (431/256)))))))) (.leaf true (.secondMoment (425/256)))) (by decide +kernel)

theorem part1480 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (221/128))) (.leaf false (.secondMoment (441/256)))) (by decide +kernel)

theorem part1481 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, true), (2, false), (1, false)]) :=
  sound _ (.split 6 (.leaf true (.secondMoment (441/256))) (.split 5 (.split 0 (.leaf true (.secondMoment (211/128))) (.split 0 (.leaf true (.secondMoment (211/128))) (.leaf true (.secondMoment (423/256))))) (.leaf true (.firstMoment (1543/1024))))) (by decide +kernel)

theorem part1482 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, true), (2, false), (1, true)]) :=
  sound _ (.split 6 (.leaf true (.secondMoment (27/16))) (.split 0 (.leaf true (.secondMoment (423/256))) (.split 0 (.leaf true (.secondMoment (421/256))) (.leaf true (.secondMoment (211/128)))))) (by decide +kernel)

theorem part1483 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, true), (2, true)]) :=
  sound _ (.leaf true (.secondMoment (55/32))) (by decide +kernel)

theorem part1484 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, false), (5, true), (0, true), (0, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1485 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, true), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (505/256))) (.split 4 (.split 1 (.leaf true (.secondMoment (257/128))) (.leaf true (.secondMoment (31/16)))) (.leaf true (.secondMoment (487/256))))) (by decide +kernel)

theorem part1486 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (3/2))))) (by decide +kernel)

theorem part1487 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1488 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, false), (2, false), (2, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
