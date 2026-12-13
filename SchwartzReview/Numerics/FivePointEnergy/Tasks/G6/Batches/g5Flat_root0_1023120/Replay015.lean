module

public import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120.Base

/-! Existing flat certificate tree with sparse certificates on selected ancestors. -/

@[expose] public section

namespace FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6

open ShapeReplay
set_option Elab.async false
set_option maxRecDepth 12000
set_option maxHeartbeats 0

theorem part1477 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, false), (4, false), (0, true), (1, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf true (.secondMoment (477/256))) (.leaf false (.secondMoment (471/256)))) (.leaf false (.secondMoment (123/64)))) (by decide +kernel)

theorem part1478 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, false), (4, false), (0, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (485/256))) (by decide +kernel)

theorem part1479 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, false), (4, false), (0, true), (1, true), (6, true), (2, false)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (479/256))) (.leaf false (.grouped (877/512) (821/512) (1043/512)))) (by decide +kernel)

theorem part1480 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, false), (4, false), (0, true), (1, true), (6, true), (2, true)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (463/256))) (.leaf false (.grouped (893/512) (697/512) (537/256)))) (by decide +kernel)

theorem part1481 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, false), (4, true), (4, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1482 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, false), (4, true), (4, false), (5, true), (5, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1483 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, false), (4, true), (4, false), (5, true), (5, true), (0, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1484 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, false), (4, true), (4, false), (5, true), (5, true), (0, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1485 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, false), (4, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1486 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (871/512))) (by decide +kernel)

theorem part1487 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, true), (4, false), (6, true), (4, false), (3, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (249/128))) (.leaf false (.firstMoment (463/256)))) (by decide +kernel)

theorem part1488 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, true), (4, false), (6, true), (4, false), (3, false), (1, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.secondMoment (501/256))) (.leaf false (.secondMoment (491/256)))) (.leaf false (.secondMoment (229/128)))) (by decide +kernel)

theorem part1489 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, true), (4, false), (6, true), (4, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (461/256))) (.leaf false (.firstMoment (217/128)))) (by decide +kernel)

theorem part1490 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, true), (4, false), (6, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (831/512))) (.split 2 (.leaf false (.secondMoment (467/256))) (.leaf false (.secondMoment (225/128))))) (by decide +kernel)

theorem part1491 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (3/2)))) (by decide +kernel)

theorem part1492 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, true), (0, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (519/256))) (by decide +kernel)

theorem part1493 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, true), (0, false), (6, true), (3, false), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (245/128))) (.split 0 (.leaf false (.secondMoment (123/64))) (.leaf false (.secondMoment (483/256))))) (by decide +kernel)

theorem part1494 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, true), (0, false), (6, true), (3, false), (4, true), (4, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (1627/1024))) (.split 0 (.leaf false (.firstMoment (811/512))) (.leaf false (.firstMoment (1629/1024))))) (by decide +kernel)

theorem part1495 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, true), (0, false), (6, true), (3, false), (4, true), (4, false), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.secondMoment (109/64))) (.leaf false (.secondMoment (217/128))))) (by decide +kernel)

theorem part1496 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, true), (0, false), (6, true), (3, false), (4, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1497 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, true), (0, false), (6, true), (3, true), (4, false), (1, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (499/256))) (.leaf false (.secondMoment (483/256)))) (by decide +kernel)

theorem part1498 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, true), (0, false), (6, true), (3, true), (4, false), (1, true)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (1601/1024))) (.split 0 (.leaf false (.secondMoment (459/256))) (.leaf false (.firstMoment (103/64))))) (by decide +kernel)

theorem part1499 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, true), (0, false), (6, true), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1500 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (127/64))) (by decide +kernel)

theorem part1501 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, true), (0, true), (6, true), (3, false), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (447/256))) (.leaf false (.firstMoment (431/256)))) (by decide +kernel)

theorem part1502 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, true), (0, true), (6, true), (3, false), (4, true), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (117/64))) (.split 4 (.leaf false (.secondMoment (111/64))) (.leaf false (.secondMoment (443/256))))) (by decide +kernel)

theorem part1503 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, true), (0, true), (6, true), (3, false), (4, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (57/32))) (.leaf false (.firstMoment (817/512)))) (by decide +kernel)

theorem part1504 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, true), (0, true), (6, true), (3, true), (4, false)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (469/256))) (.leaf false (.secondMoment (469/256)))) (by decide +kernel)

theorem part1505 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, true), (0, true), (6, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (437/256))) (.leaf false (.firstMoment (1559/1024)))) (by decide +kernel)

theorem part1506 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (101/64))) (by decide +kernel)

theorem part1507 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, true), (4, false), (6, true), (4, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (193/128))) (by decide +kernel)

theorem part1508 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, true), (4, false), (6, true), (4, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1509 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, true), (4, false), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1510 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1511 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1512 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, false), (0, false), (5, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1513 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, false), (0, false), (5, false), (4, false), (6, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.split 2 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1514 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, false), (0, false), (5, false), (4, false), (6, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1515 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, false), (0, false), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1516 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1517 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, false), (0, true), (5, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1518 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, false), (0, true), (5, false), (4, false), (6, true), (2, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (3/2))))) (by decide +kernel)

theorem part1519 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, false), (0, true), (5, false), (4, false), (6, true), (2, false), (0, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1520 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, false), (0, true), (5, false), (4, false), (6, true), (2, false), (0, true), (2, true)]) :=
  sound _ (.split 3 (.split 6 (.leaf false (.firstMoment (195/128))) (.split 1 (.leaf false (.firstMoment (773/512))) (.leaf false (.secondMoment (213/128))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1521 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, false), (0, true), (5, false), (4, false), (6, true), (2, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (419/256)))) (by decide +kernel)

theorem part1522 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, false), (0, true), (5, false), (4, false), (6, true), (2, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1523 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, false), (0, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1524 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, false), (0, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1525 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, false), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1526 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (4, false), (2, false), (0, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1527 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (4, false), (2, false), (0, false), (6, true)]) :=
  sound _ (.split 3 (.split 2 (.leaf false (.secondMoment (409/256))) (.split 1 (.leaf false (.firstMoment (1537/1024))) (.leaf false (.secondMoment (425/256))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1528 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (4, false), (2, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1529 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (4, false), (2, false), (0, true), (6, true)]) :=
  sound _ (.split 3 (.split 2 (.leaf true (.secondMoment (411/256))) (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (857/512) (3/2) (983/512))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1530 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (4, false), (2, true), (3, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (1623/1024))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1531 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (4, false), (2, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1532 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1533 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1534 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, true), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (107/64))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1535 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, false), (2, false), (6, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1536 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, false), (2, false), (6, true), (4, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1537 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, false), (2, false), (6, true), (4, true), (3, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1538 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, false), (2, false), (6, true), (4, true), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1539 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, false), (2, true), (3, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (811/512))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1540 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, false), (2, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1541 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1542 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1543 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (2, false), (1, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.secondMoment (29/16))) (.leaf false (.firstMoment (1679/1024)))) (.leaf false (.secondMoment (15/8)))) (by decide +kernel)

theorem part1544 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (2, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1803/1024))) (by decide +kernel)

theorem part1545 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (2, false), (1, true), (6, true), (2, false)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (231/128))) (.leaf false (.grouped (27/16) (797/512) (1011/512)))) (by decide +kernel)

theorem part1546 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (2, false), (1, true), (6, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (241/128))) (.leaf false (.firstMoment (443/256)))) (by decide +kernel)

theorem part1547 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (235/128))) (by decide +kernel)

theorem part1548 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (1679/1024))) (by decide +kernel)

theorem part1549 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, false), (3, false), (3, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1647/1024))) (by decide +kernel)

theorem part1550 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, false), (3, false), (3, true), (6, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.secondMoment (7/4))) (.leaf false (.firstMoment (1649/1024)))) (.leaf false (.secondMoment (421/256)))) (by decide +kernel)

theorem part1551 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1552 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (2, false), (0, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1679/1024))) (by decide +kernel)

theorem part1553 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (2, false), (0, false), (4, false), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (51/32))) (.leaf false (.firstMoment (773/512)))) (by decide +kernel)

theorem part1554 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (2, false), (0, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (427/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1555 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (2, false), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1556 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (1551/1024))) (.leaf false (.secondMoment (427/256)))) (by decide +kernel)

theorem part1557 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, true), (3, false), (4, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1558 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, true), (3, false), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1559 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, false), (4, true), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1560 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1561 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, false), (0, false), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (213/128))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1562 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, false), (0, false), (6, true), (4, false), (5, false), (6, false)]) :=
  sound _ (.split 3 (.split 1 (.leaf false (.firstMoment (97/64))) (.leaf false (.secondMoment (419/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1563 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, false), (0, false), (6, true), (4, false), (5, false), (6, true), (4, false)]) :=
  sound _ (.split 3 (.split 1 (.leaf false (.firstMoment (389/256))) (.leaf false (.secondMoment (105/64)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1564 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, false), (0, false), (6, true), (4, false), (5, false), (6, true), (4, true), (3, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1565 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, false), (0, false), (6, true), (4, false), (5, false), (6, true), (4, true), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1566 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, false), (0, false), (6, true), (4, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1567 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, false), (0, false), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1568 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, false), (0, true), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1569 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, false), (0, true), (6, true), (4, false), (6, false)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1570 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, false), (0, true), (6, true), (4, false), (6, true), (2, false), (5, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1571 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, false), (0, true), (6, true), (4, false), (6, true), (2, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1572 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, false), (0, true), (6, true), (4, false), (6, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1573 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, false), (0, true), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1574 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, true), (4, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1575 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, true), (4, false), (6, true), (2, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1576 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, true), (4, false), (6, true), (2, false), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1577 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, true), (4, false), (6, true), (2, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1578 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, true), (5, true), (0, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1579 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (857/512))) (by decide +kernel)

theorem part1580 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, false), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (221/128))) (by decide +kernel)

theorem part1581 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, false), (4, false), (6, true), (6, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (213/128))) (.leaf false (.firstMoment (1581/1024)))) (by decide +kernel)

theorem part1582 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, false), (4, false), (6, true), (6, true), (5, true), (0, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (417/256))) (.leaf false (.secondMoment (13/8)))) (by decide +kernel)

theorem part1583 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, false), (4, false), (6, true), (6, true), (5, true), (0, false), (5, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.secondMoment (105/64))) (.leaf false (.secondMoment (105/64)))) (.leaf false (.firstMoment (97/64)))) (by decide +kernel)

theorem part1584 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, false), (4, false), (6, true), (6, true), (5, true), (0, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (829/512))) (.leaf false (.secondMoment (229/128)))) (by decide +kernel)

theorem part1585 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, false), (4, false), (6, true), (6, true), (5, true), (0, true), (2, true)]) :=
  sound _ (.split 4 (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1586 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (831/512))) (by decide +kernel)

theorem part1587 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (399/256))) (.split 4 (.leaf false (.secondMoment (211/128))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1588 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, true), (0, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (1611/1024))) (.leaf false (.firstMoment (1587/1024)))) (by decide +kernel)

theorem part1589 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, true), (0, false), (6, true), (5, false), (4, false), (5, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1575/1024))) (by decide +kernel)

theorem part1590 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, true), (0, false), (6, true), (5, false), (4, false), (5, false), (6, true)]) :=
  sound _ (.split 3 (.split 4 (.split 0 (.leaf false (.firstMoment (1543/1024))) (.leaf false (.secondMoment (419/256)))) (.leaf false (.firstMoment (385/256)))) (.leaf false (.firstMoment (773/512)))) (by decide +kernel)

theorem part1591 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, true), (0, false), (6, true), (5, false), (4, false), (5, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (49/32))) (by decide +kernel)

theorem part1592 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, true), (0, false), (6, true), (5, false), (4, false), (5, true), (6, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (1565/1024))) (.leaf false (.secondMoment (209/128)))) (.leaf false (.firstMoment (1539/1024)))) (by decide +kernel)

theorem part1593 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, true), (0, false), (6, true), (5, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (25/16))))) (by decide +kernel)

theorem part1594 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, true), (0, false), (6, true), (5, true), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (1575/1024))) (.split 0 (.leaf false (.secondMoment (419/256))) (.split 3 (.leaf false (.secondMoment (423/256))) (.leaf false (.firstMoment (773/512)))))) (by decide +kernel)

theorem part1595 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, true), (0, false), (6, true), (5, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1596 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, true), (0, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (405/256))) (.leaf false (.firstMoment (399/256)))) (by decide +kernel)

theorem part1597 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, true), (0, true), (6, true), (5, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (423/256))) (by decide +kernel)

theorem part1598 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, true), (0, true), (6, true), (5, false), (4, false), (6, true), (5, false)]) :=
  sound _ (.split 3 (.split 0 (.split 2 (.leaf false (.secondMoment (441/256))) (.leaf false (.secondMoment (415/256)))) (.leaf false (.secondMoment (419/256)))) (.leaf false (.firstMoment (1555/1024)))) (by decide +kernel)

theorem part1599 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, true), (0, true), (6, true), (5, false), (4, false), (6, true), (5, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.secondMoment (209/128))) (.leaf false (.secondMoment (209/128)))) (.leaf false (.firstMoment (387/256)))) (by decide +kernel)

theorem part1600 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, true), (0, true), (6, true), (5, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.secondMoment (25/16))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
