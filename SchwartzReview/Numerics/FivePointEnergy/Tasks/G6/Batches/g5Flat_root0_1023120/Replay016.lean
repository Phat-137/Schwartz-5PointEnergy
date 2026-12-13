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

theorem part1601 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, true), (0, true), (6, true), (5, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (99/64))) (by decide +kernel)

theorem part1602 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, true), (0, true), (6, true), (5, true), (4, false), (6, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (103/64)))) (.leaf false (.secondMoment (415/256)))) (by decide +kernel)

theorem part1603 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (5, true), (0, true), (6, true), (5, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1604 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (211/128))) (by decide +kernel)

theorem part1605 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, false), (5, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (1629/1024))) (.leaf false (.firstMoment (819/512)))) (by decide +kernel)

theorem part1606 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, false), (5, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (803/512))) (.leaf false (.firstMoment (101/64)))) (by decide +kernel)

theorem part1607 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, true), (5, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (419/256))) (by decide +kernel)

theorem part1608 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, true), (5, false), (4, false), (6, true), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (477/256))) (.leaf false (.secondMoment (233/128)))) (by decide +kernel)

theorem part1609 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, true), (5, false), (4, false), (6, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.split 1 (.leaf false (.secondMoment (427/256))) (.leaf false (.grouped (881/512) (573/512) (257/128))))) (by decide +kernel)

theorem part1610 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, true), (5, false), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (215/128))) (.leaf false (.firstMoment (1585/1024)))) (by decide +kernel)

theorem part1611 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, true), (5, true), (5, false), (4, false), (0, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (403/256))) (by decide +kernel)

theorem part1612 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, true), (5, true), (5, false), (4, false), (0, false), (6, true)]) :=
  sound _ (.split 3 (.split 6 (.leaf false (.secondMoment (53/32))) (.split 5 (.leaf false (.secondMoment (417/256))) (.leaf false (.secondMoment (417/256))))) (.leaf false (.secondMoment (419/256)))) (by decide +kernel)

theorem part1613 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, true), (5, true), (5, false), (4, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (405/256))) (.split 5 (.leaf false (.secondMoment (13/8))) (.split 0 (.leaf false (.firstMoment (387/256))) (.leaf false (.firstMoment (775/512)))))) (by decide +kernel)

theorem part1614 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, true), (5, true), (5, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (775/512))) (by decide +kernel)

theorem part1615 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, true), (5, true), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1616 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, true), (5, true), (5, true), (0, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (797/512))) (by decide +kernel)

theorem part1617 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, true), (5, true), (5, true), (0, false), (4, false), (6, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (769/512)))) (.leaf false (.secondMoment (207/128)))) (by decide +kernel)

theorem part1618 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, true), (5, true), (5, true), (0, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1619 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, true), (5, true), (5, true), (0, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (1569/1024))) (.leaf false (.firstMoment (1573/1024)))) (by decide +kernel)

theorem part1620 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true), (6, true), (5, true), (5, true), (0, true), (6, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.secondMoment (417/256))) (.leaf false (.firstMoment (779/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1621 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, true), (6, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (845/512))) (.leaf false (.secondMoment (217/128)))) (by decide +kernel)

theorem part1622 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, true), (6, true), (4, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (423/256))) (.leaf false (.firstMoment (1591/1024)))) (by decide +kernel)

theorem part1623 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, true), (6, true), (4, false), (5, true), (0, false), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1624 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, true), (6, true), (4, false), (5, true), (0, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1625 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, true), (6, true), (4, false), (5, true), (0, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1626 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, true), (6, true), (4, false), (5, true), (0, true), (5, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1627 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, true), (6, true), (4, true), (6, false)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (429/256))) (.leaf false (.firstMoment (1571/1024)))) (by decide +kernel)

theorem part1628 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, true), (6, true), (4, true), (6, true), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1629 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, true), (6, true), (4, true), (6, true), (5, true), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1630 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, false), (3, true), (6, true), (4, true), (6, true), (5, true), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1631 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1603/1024))) (by decide +kernel)

theorem part1632 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, true), (6, true), (4, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1633 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, true), (6, true), (4, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1634 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, false), (3, true), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1635 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1636 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (5, true), (0, false), (5, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1637 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (5, true), (0, false), (5, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1638 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (5, true), (0, false), (5, true), (0, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1639 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (5, true), (0, false), (5, true), (0, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (195/128)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1640 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (5, true), (0, true), (5, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1641 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (5, true), (0, true), (5, true), (0, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.secondMoment (195/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1642 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (5, true), (0, true), (5, true), (0, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1643 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, true), (3, false), (4, false), (3, true), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1644 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, true), (3, false), (4, false), (3, true), (5, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1645 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, true), (3, false), (4, true), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1646 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, true), (3, false), (4, true), (5, true), (0, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1647 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, true), (3, false), (4, true), (5, true), (0, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1648 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, false), (4, true), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1649 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1650 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, false), (0, false), (5, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1651 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, false), (0, false), (5, false), (4, false), (6, true), (0, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1652 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, false), (0, false), (5, false), (4, false), (6, true), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1653 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, false), (0, false), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1654 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1655 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, false), (0, true), (5, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1656 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, false), (0, true), (5, false), (4, false), (6, true), (0, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1657 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, false), (0, true), (5, false), (4, false), (6, true), (0, false), (6, true)]) :=
  sound _ (.split 3 (.split 4 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1658 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, false), (0, true), (5, false), (4, false), (6, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1659 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, false), (0, true), (5, false), (4, false), (6, true), (0, true), (6, true)]) :=
  sound _ (.split 3 (.split 4 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1660 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, false), (0, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1661 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, false), (0, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1662 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, true), (0, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1663 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (4, false), (6, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1664 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (4, false), (6, true), (4, false), (3, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (401/256)))) (by decide +kernel)

theorem part1665 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (4, false), (6, true), (4, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1666 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (4, false), (6, true), (4, true), (3, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1667 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (4, false), (6, true), (4, true), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1668 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1669 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1670 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, true), (0, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1671 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, false), (6, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1672 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, false), (6, true), (4, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (201/128))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1673 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, false), (6, true), (4, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1674 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, false), (6, true), (4, true), (3, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1675 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, false), (6, true), (4, true), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1676 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1677 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1678 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (447/256))) (by decide +kernel)

theorem part1679 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (6, true), (4, false), (1, false)]) :=
  sound _ (.split 0 (.split 2 (.split 1 (.leaf false (.grouped (807/512) (81/64) (2/1))) (.leaf false (.grouped (903/512) (359/256) (519/256)))) (.leaf false (.secondMoment (223/128)))) (.leaf false (.secondMoment (113/64)))) (by decide +kernel)

theorem part1680 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (6, true), (4, false), (1, true)]) :=
  sound _ (.split 0 (.split 5 (.leaf false (.firstMoment (411/256))) (.split 2 (.leaf false (.grouped (903/512) (703/512) (1007/512))) (.split 1 (.leaf false (.grouped (807/512) (463/512) (1097/512))) (.leaf false (.grouped (807/512) (449/512) (1117/512)))))) (.leaf false (.secondMoment (445/256)))) (by decide +kernel)

theorem part1681 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (6, true), (4, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (109/64))) (by decide +kernel)

theorem part1682 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, false), (4, false), (3, false), (3, false), (0, false), (6, true), (4, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (1541/1024))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1683 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, false), (4, false), (3, false), (3, false), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (1651/1024))) (by decide +kernel)

theorem part1684 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, false), (4, false), (3, false), (3, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1639/1024))) (by decide +kernel)

theorem part1685 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, false), (4, false), (3, false), (3, true), (6, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.secondMoment (433/256))) (.leaf false (.firstMoment (1627/1024)))) (.leaf false (.secondMoment (209/128)))) (by decide +kernel)

theorem part1686 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, false), (4, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1687 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (4, false), (0, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1688 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (4, false), (0, false), (5, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1689 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (4, false), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (1547/1024))) (by decide +kernel)

theorem part1690 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, false), (4, true), (3, false), (4, false), (3, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1691 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, false), (4, true), (3, false), (4, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1692 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, false), (4, true), (3, false), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1693 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, false), (4, true), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1694 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1695 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, false), (0, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1696 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, false), (0, false), (6, true), (4, false), (6, false), (5, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1697 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, false), (0, false), (6, true), (4, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1698 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, false), (0, false), (6, true), (4, false), (6, true), (5, false), (4, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1699 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, false), (0, false), (6, true), (4, false), (6, true), (5, false), (4, true), (3, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1700 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, false), (0, false), (6, true), (4, false), (6, true), (5, false), (4, true), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1701 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, false), (0, false), (6, true), (4, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1702 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, false), (0, false), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1703 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, false), (0, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1704 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, false), (0, true), (6, true), (4, false), (6, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1705 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, false), (0, true), (6, true), (4, false), (6, true), (5, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1706 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, false), (0, true), (6, true), (4, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1707 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, false), (0, true), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1708 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, true), (4, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1709 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, true), (4, false), (6, true), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1710 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, true), (4, false), (6, true), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1711 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, false), (0, true), (5, true), (0, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1712 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (273/128))) (.leaf false (.secondMoment (135/64)))) (by decide +kernel)

theorem part1713 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, false), (3, false), (0, false), (4, false)]) :=
  sound _ (.leaf false (.secondMoment (509/256))) (by decide +kernel)

theorem part1714 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, false), (3, false), (0, false), (4, true), (4, false), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (523/256))) (.split 4 (.leaf false (.secondMoment (121/64))) (.leaf false (.secondMoment (489/256))))) (by decide +kernel)

theorem part1715 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, false), (3, false), (0, false), (4, true), (4, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (215/128))) (by decide +kernel)

theorem part1716 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, false), (3, false), (0, false), (4, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1717 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, false), (3, false), (0, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (905/512))) (by decide +kernel)

theorem part1718 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, false), (3, false), (0, true), (4, true)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.secondMoment (487/256))) (.leaf false (.firstMoment (829/512)))) (.leaf false (.secondMoment (475/256)))) (by decide +kernel)

theorem part1719 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, false), (3, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (517/256))) (.leaf false (.firstMoment (887/512)))) (by decide +kernel)

theorem part1720 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, false), (3, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (399/256))) (.split 0 (.leaf false (.secondMoment (457/256))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1721 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, true), (3, false), (0, false), (2, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (263/128))) (.leaf false (.secondMoment (261/128)))) (by decide +kernel)

theorem part1722 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, true), (3, false), (0, false), (2, false), (4, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (527/256))) (by decide +kernel)

theorem part1723 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, true), (3, false), (0, false), (2, false), (4, true), (4, false), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.secondMoment (465/256))) (.leaf false (.secondMoment (233/128))))) (by decide +kernel)

theorem part1724 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, true), (3, false), (0, false), (2, false), (4, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1725 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, true), (3, false), (0, false), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (261/128))) (by decide +kernel)

theorem part1726 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, true), (3, false), (0, true), (2, false), (4, false)]) :=
  sound _ (.leaf false (.secondMoment (127/64))) (by decide +kernel)

theorem part1727 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, true), (3, false), (0, true), (2, false), (4, true), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (515/256))) (.split 0 (.leaf false (.secondMoment (251/128))) (.leaf false (.secondMoment (495/256))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
