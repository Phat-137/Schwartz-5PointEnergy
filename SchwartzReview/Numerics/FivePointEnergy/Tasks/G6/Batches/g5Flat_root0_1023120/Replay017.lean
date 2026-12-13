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

theorem part1728 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, true), (3, false), (0, true), (2, false), (4, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (477/256))) (.leaf false (.firstMoment (843/512)))) (by decide +kernel)

theorem part1729 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, true), (3, false), (0, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (2/1))) (by decide +kernel)

theorem part1730 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, true), (3, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (525/256))) (.leaf false (.secondMoment (511/256)))) (by decide +kernel)

theorem part1731 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, false), (6, true), (1, true), (3, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (419/256))) (.split 0 (.leaf false (.secondMoment (455/256))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1732 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (133/64))) (by decide +kernel)

theorem part1733 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, true), (6, true), (3, false), (4, false)]) :=
  sound _ (.split 2 (.split 0 (.split 2 (.split 6 (.leaf false (.secondMoment (133/64))) (.split 4 (.leaf false (.secondMoment (507/256))) (.split 5 (.leaf false (.firstMoment (1735/1024))) (.split 1 (.leaf false (.grouped (797/512) (191/256) (1161/512))) (.leaf false (.grouped (797/512) (213/256) (1127/512))))))) (.leaf false (.secondMoment (527/256)))) (.split 1 (.leaf false (.secondMoment (515/256))) (.split 0 (.leaf false (.secondMoment (515/256))) (.leaf false (.secondMoment (255/128)))))) (.leaf false (.firstMoment (1937/1024)))) (by decide +kernel)

theorem part1734 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, true), (6, true), (3, false), (4, true), (4, false), (6, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.secondMoment (507/256))) (.leaf false (.secondMoment (489/256)))) (.leaf false (.secondMoment (239/128)))) (by decide +kernel)

theorem part1735 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, true), (6, true), (3, false), (4, true), (4, false), (6, true), (0, false), (2, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (1655/1024))) (.split 5 (.leaf false (.firstMoment (1575/1024))) (.leaf false (.secondMoment (433/256))))) (by decide +kernel)

theorem part1736 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, true), (6, true), (3, false), (4, true), (4, false), (6, true), (0, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (491/256))) (by decide +kernel)

theorem part1737 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, true), (6, true), (3, false), (4, true), (4, false), (6, true), (0, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.secondMoment (235/128))) (.leaf false (.firstMoment (1741/1024)))) (.leaf false (.secondMoment (455/256)))) (by decide +kernel)

theorem part1738 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, true), (6, true), (3, false), (4, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1739 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, true), (6, true), (3, true), (4, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (107/64))) (.split 6 (.leaf false (.firstMoment (1813/1024))) (.split 0 (.leaf false (.secondMoment (243/128))) (.leaf false (.firstMoment (1683/1024)))))) (by decide +kernel)

theorem part1740 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false), (1, true), (6, true), (3, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (1737/1024))) (.split 0 (.leaf false (.secondMoment (433/256))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1741 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1713/1024))) (by decide +kernel)

theorem part1742 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, true), (4, false), (6, true)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1743 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, false), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1744 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, false), (0, false), (5, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1745 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, false), (0, false), (5, false), (6, true), (0, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1746 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, false), (0, false), (5, false), (6, true), (0, true)]) :=
  sound _ (.split 3 (.split 1 (.leaf false (.secondMoment (207/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1747 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1748 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1749 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, false), (0, true), (6, true), (5, false), (0, false), (3, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1750 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, false), (0, true), (6, true), (5, false), (0, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1751 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, false), (0, true), (6, true), (5, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1752 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, false), (0, true), (6, true), (5, false), (0, true), (6, true)]) :=
  sound _ (.split 3 (.split 4 (.leaf false (.firstMoment (3/2))) (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1753 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, false), (0, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1754 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, true), (0, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1755 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (389/256)))) (by decide +kernel)

theorem part1756 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (6, true), (4, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1757 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (6, true), (4, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1758 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (6, true), (4, true), (3, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1759 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (6, true), (4, true), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1760 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1761 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, true), (0, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1762 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (6, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1763 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (6, true), (4, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1764 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (6, true), (4, true), (3, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1765 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (6, true), (4, true), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1766 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1767 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, false), (4, false), (3, false), (1, false), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (239/128))) (.leaf false (.secondMoment (243/128)))) (by decide +kernel)

theorem part1768 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, false), (4, false), (3, false), (1, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1769 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, false), (4, false), (3, false), (1, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.secondMoment (493/256))) (.leaf false (.firstMoment (917/512)))) (.leaf false (.secondMoment (59/32)))) (by decide +kernel)

theorem part1770 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, false), (4, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1771 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, false), (4, true), (3, false), (4, false), (3, false), (1, false), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (229/128))) (.leaf false (.secondMoment (481/256)))) (by decide +kernel)

theorem part1772 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, false), (4, true), (3, false), (4, false), (3, false), (1, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1773 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, false), (4, true), (3, false), (4, false), (3, false), (1, true)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (229/128))) (.leaf false (.firstMoment (407/256)))) (by decide +kernel)

theorem part1774 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, false), (4, true), (3, false), (4, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1775 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, false), (4, true), (3, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (197/128))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1776 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, false), (4, true), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1777 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, true), (0, false), (6, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1778 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, true), (0, false), (6, true), (0, false), (5, false), (6, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1779 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, true), (0, false), (6, true), (0, false), (5, false), (6, true), (4, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1780 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, true), (0, false), (6, true), (0, false), (5, false), (6, true), (4, true)]) :=
  sound _ (.split 3 (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1781 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, true), (0, false), (6, true), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1782 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, true), (0, false), (6, true), (0, true), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (407/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1783 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, true), (0, false), (6, true), (0, true), (6, true), (5, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1784 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, true), (0, false), (6, true), (0, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1785 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (51/32))) (by decide +kernel)

theorem part1786 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, true), (0, true), (6, true), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1787 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, false), (0, true), (5, true), (0, true), (6, true), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1788 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, true), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1789 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1790 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1791 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, false)]) :=
  sound _ (.leaf true (.grouped (929/512) (455/256) (487/256))) (by decide +kernel)

theorem part1792 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, false), (6, false), (5, false), (1, false)]) :=
  sound _ (.leaf true (.grouped (441/256) (347/256) (1071/512))) (by decide +kernel)

theorem part1793 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, false), (6, false), (5, false), (1, true), (3, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (973/512) (421/256) (1081/512))) (by decide +kernel)

theorem part1794 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, false), (6, false), (5, false), (1, true), (3, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (243/128) (421/256) (523/256))) (by decide +kernel)

theorem part1795 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, false), (6, false), (5, false), (1, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (875/512) (429/256) (1109/512))) (by decide +kernel)

theorem part1796 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, false), (6, false), (5, false), (1, true), (3, true), (4, true)]) :=
  sound _ (.split 2 (.leaf true (.grouped (27/16) (99/64) (131/64))) (.split 3 (.leaf false (.grouped (885/512) (393/256) (1055/512))) (.leaf false (.grouped (849/512) (409/256) (33/16))))) (by decide +kernel)

theorem part1797 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, false), (6, false), (5, true), (3, false)]) :=
  sound _ (.leaf true (.grouped (241/128) (863/512) (523/256))) (by decide +kernel)

theorem part1798 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, false), (6, false), (5, true), (3, true), (0, false)]) :=
  sound _ (.leaf true (.grouped (217/128) (201/128) (1077/512))) (by decide +kernel)

theorem part1799 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, false), (6, false), (5, true), (3, true), (0, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (867/512) (829/512) (31/16))) (.leaf true (.grouped (859/512) (783/512) (531/256)))) (by decide +kernel)

theorem part1800 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, false), (6, true), (3, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (957/512) (441/256) (271/128))) (by decide +kernel)

theorem part1801 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, false), (6, true), (3, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (227/128) (409/256) (541/256))) (by decide +kernel)

theorem part1802 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, false), (6, true), (3, true), (1, false)]) :=
  sound _ (.leaf true (.grouped (859/512) (53/32) (67/32))) (by decide +kernel)

theorem part1803 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, false), (6, true), (3, true), (1, true), (0, false)]) :=
  sound _ (.split 1 (.leaf true (.grouped (213/128) (853/512) (1057/512))) (.leaf true (.grouped (213/128) (405/256) (273/128)))) (by decide +kernel)

theorem part1804 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, false), (6, true), (3, true), (1, true), (0, true), (2, false)]) :=
  sound _ (.leaf true (.grouped (867/512) (883/512) (1053/512))) (by decide +kernel)

theorem part1805 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, false), (6, true), (3, true), (1, true), (0, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (867/512) (829/512) (1087/512))) (by decide +kernel)

theorem part1806 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, true), (4, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (57/32) (463/256) (133/64))) (by decide +kernel)

theorem part1807 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, true), (4, false), (3, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (827/512) (473/256) (259/128))) (by decide +kernel)

theorem part1808 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, true), (4, false), (3, true), (1, true)]) :=
  sound _ (.leaf true (.grouped (795/512) (225/128) (541/256))) (by decide +kernel)

theorem part1809 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, true), (4, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (913/512) (447/256) (135/64))) (by decide +kernel)

theorem part1810 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, true), (4, true), (3, true), (5, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf true (.grouped (853/512) (899/512) (985/512))) (.leaf true (.grouped (869/512) (455/256) (1045/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1811 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, true), (4, true), (3, true), (5, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (853/512) (929/512) (1049/512))) (.leaf false (.grouped (869/512) (929/512) (1049/512)))) (by decide +kernel)

theorem part1812 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, false), (1, true), (6, true), (4, true), (3, true), (5, true), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (829/512) (227/128) (123/64))) (.leaf false (.grouped (877/512) (897/512) (1041/512)))) (by decide +kernel)

theorem part1813 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, false)]) :=
  sound _ (.leaf true (.grouped (55/32) (435/256) (513/256))) (by decide +kernel)

theorem part1814 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, false), (5, false), (1, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (481/256) (203/128) (65/32))) (by decide +kernel)

theorem part1815 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, false), (5, false), (1, false), (3, true)]) :=
  sound _ (.leaf true (.grouped (857/512) (385/256) (67/32))) (by decide +kernel)

theorem part1816 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, false), (5, false), (1, true), (3, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (481/256) (403/256) (65/32))) (by decide +kernel)

theorem part1817 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, false), (5, false), (1, true), (3, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (481/256) (409/256) (1039/512))) (by decide +kernel)

theorem part1818 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, false), (5, false), (1, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (841/512) (405/256) (551/256))) (by decide +kernel)

theorem part1819 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, false), (5, false), (1, true), (3, true), (4, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (213/128) (405/256) (529/256))) (.leaf false (.grouped (417/256) (389/256) (1055/512)))) (by decide +kernel)

theorem part1820 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, false), (5, false), (1, true), (3, true), (4, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (215/128) (389/256) (243/128))) (.leaf false (.secondMoment (447/256)))) (by decide +kernel)

theorem part1821 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, false), (5, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (955/512) (809/512) (261/128))) (.leaf false (.grouped (485/256) (809/512) (1041/512)))) (by decide +kernel)

theorem part1822 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, false), (5, true), (3, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (409/256) (773/512) (985/512))) (.leaf false (.grouped (833/512) (773/512) (983/512)))) (by decide +kernel)

theorem part1823 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, false), (5, true), (3, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (433/256) (789/512) (543/256))) (.leaf false (.grouped (865/512) (789/512) (1051/512)))) (by decide +kernel)

theorem part1824 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, true), (3, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (481/256) (847/512) (523/256))) (by decide +kernel)

theorem part1825 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, true), (3, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (465/256) (399/256) (1045/512))) (by decide +kernel)

theorem part1826 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, true), (3, true), (2, false), (5, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (409/256) (823/512) (263/128))) (.leaf false (.grouped (833/512) (419/256) (261/128)))) (by decide +kernel)

theorem part1827 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, true), (3, true), (2, false), (5, true)]) :=
  sound _ (.leaf true (.grouped (889/512) (455/256) (1051/512))) (by decide +kernel)

theorem part1828 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, true), (3, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (825/512) (819/512) (259/128))) (by decide +kernel)

theorem part1829 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, true), (3, true), (2, true), (1, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (867/512) (845/512) (1055/512))) (by decide +kernel)

theorem part1830 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, false), (1, true), (6, true), (3, true), (2, true), (1, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (853/512) (845/512) (1057/512))) (.leaf false (.grouped (803/512) (781/512) (1055/512)))) (by decide +kernel)

theorem part1831 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, true), (4, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (455/256) (955/512) (1061/512))) (by decide +kernel)

theorem part1832 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, true), (4, false), (3, true), (2, false)]) :=
  sound _ (.leaf true (.grouped (793/512) (475/256) (521/256))) (by decide +kernel)

theorem part1833 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, true), (4, false), (3, true), (2, true)]) :=
  sound _ (.leaf true (.grouped (833/512) (459/256) (1071/512))) (by decide +kernel)

theorem part1834 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, true), (4, true), (3, false)]) :=
  sound _ (.leaf true (.grouped (927/512) (113/64) (539/256))) (by decide +kernel)

theorem part1835 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, true), (4, true), (3, true), (5, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf true (.grouped (213/128) (461/256) (1041/512))) (.leaf true (.grouped (433/256) (899/512) (1039/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1836 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, true), (4, true), (3, true), (5, true), (3, false)]) :=
  sound _ (.leaf true (.grouped (899/512) (223/128) (539/256))) (by decide +kernel)

theorem part1837 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, false), (0, true), (6, true), (4, true), (3, true), (5, true), (3, true)]) :=
  sound _ (.split 2 (.leaf true (.grouped (815/512) (953/512) (521/256))) (.split 0 (.leaf false (.grouped (105/64) (57/32) (1067/512))) (.leaf false (.grouped (855/512) (57/32) (1035/512))))) (by decide +kernel)

theorem part1838 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, true), (6, false), (0, false)]) :=
  sound _ (.split 0 (.leaf true (.secondMoment (211/128))) (.leaf true (.grouped (413/256) (205/128) (241/128)))) (by decide +kernel)

theorem part1839 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, true), (6, false), (0, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1840 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, true), (6, false), (0, true), (6, true)]) :=
  sound _ (.leaf true (.grouped (27/16) (877/512) (965/512))) (by decide +kernel)

theorem part1841 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, true), (6, true), (0, false)]) :=
  sound _ (.leaf true (.grouped (425/256) (459/256) (969/512))) (by decide +kernel)

theorem part1842 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, true), (6, true), (0, true), (6, false)]) :=
  sound _ (.leaf true (.grouped (55/32) (943/512) (129/64))) (by decide +kernel)

theorem part1843 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, false), (5, true), (6, true), (0, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (53/32) (991/512) (513/256))) (by decide +kernel)

theorem part1844 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, false), (2, false), (3, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (249/128) (861/512) (489/256))) (by decide +kernel)

theorem part1845 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, false), (2, false), (3, false), (1, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (233/128) (795/512) (1047/512))) (by decide +kernel)

theorem part1846 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, false), (2, false), (3, false), (1, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (957/512) (813/512) (263/128))) (.leaf false (.grouped (235/128) (813/512) (131/64)))) (by decide +kernel)

theorem part1847 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, false), (2, false), (3, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (859/512) (861/512) (1077/512))) (by decide +kernel)

theorem part1848 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, false), (2, false), (3, true), (1, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (851/512) (779/512) (547/256))) (by decide +kernel)

theorem part1849 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, false), (2, false), (3, true), (1, true), (1, true), (0, false), (5, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (819/512) (185/128) (1029/512))) (by decide +kernel)

theorem part1850 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, false), (2, false), (3, true), (1, true), (1, true), (0, false), (5, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (891/512) (203/128) (555/256))) (.leaf false (.grouped (867/512) (201/128) (277/128)))) (by decide +kernel)

theorem part1851 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, false), (2, false), (3, true), (1, true), (1, true), (0, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (213/128) (409/256) (1071/512))) (by decide +kernel)

theorem part1852 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, false), (2, false), (3, true), (1, true), (1, true), (0, true), (5, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (835/512) (185/128) (1025/512))) (by decide +kernel)

theorem part1853 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, false), (2, false), (3, true), (1, true), (1, true), (0, true), (5, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (867/512) (197/128) (553/256))) (.leaf false (.grouped (859/512) (193/128) (17/8)))) (by decide +kernel)

theorem part1854 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, false), (2, false), (3, true), (1, true), (1, true), (0, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (803/512) (377/256) (267/128))) (by decide +kernel)

theorem part1855 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, false), (2, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (965/512) (25/16) (1099/512))) (.leaf false (.grouped (245/128) (99/64) (1095/512)))) (by decide +kernel)

theorem part1856 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, false), (2, true), (3, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (795/512) (795/512) (531/256))) (by decide +kernel)

theorem part1857 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, false), (2, true), (3, true), (1, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (843/512) (781/512) (137/64))) (by decide +kernel)

theorem part1858 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, false), (2, true), (3, true), (1, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (225/128) (807/512) (35/16))) (.leaf false (.grouped (899/512) (791/512) (275/128)))) (by decide +kernel)

theorem part1859 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, true), (4, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (57/32) (867/512) (997/512))) (by decide +kernel)

theorem part1860 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, true), (4, false), (3, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (827/512) (463/256) (513/256))) (by decide +kernel)

theorem part1861 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, true), (4, false), (3, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (819/512) (445/256) (529/256))) (.leaf false (.grouped (835/512) (445/256) (33/16)))) (by decide +kernel)

theorem part1862 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, true), (4, true), (3, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (945/512) (495/256) (985/512))) (by decide +kernel)

theorem part1863 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, true), (4, true), (3, false), (1, true)]) :=
  sound _ (.leaf false (.grouped (945/512) (429/256) (539/256))) (by decide +kernel)

theorem part1864 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, true), (4, true), (3, true), (5, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (861/512) (877/512) (1095/512))) (.leaf false (.grouped (877/512) (861/512) (539/256)))) (by decide +kernel)

theorem part1865 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, true), (4, true), (3, true), (5, false), (3, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (835/512) (893/512) (127/64))) (.leaf false (.grouped (867/512) (893/512) (523/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1866 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, true), (4, true), (3, true), (5, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (815/512) (929/512) (129/64))) (by decide +kernel)

theorem part1867 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, false), (6, true), (4, true), (3, true), (5, true), (1, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (839/512) (429/256) (1051/512))) (.leaf false (.grouped (887/512) (461/256) (1049/512)))) (.leaf false (.grouped (879/512) (109/64) (1083/512)))) (by decide +kernel)

theorem part1868 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, true), (6, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (457/256) (893/512) (243/128))) (.split 6 (.leaf false (.grouped (425/256) (191/128) (975/512))) (.leaf false (.grouped (425/256) (831/512) (981/512))))) (by decide +kernel)

theorem part1869 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, true), (6, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (425/256) (1023/512) (959/512))) (by decide +kernel)

theorem part1870 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, false), (5, true), (6, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (907/512) (923/512) (981/512))) (.leaf false (.grouped (461/256) (923/512) (261/128)))) (by decide +kernel)

theorem part1871 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (481/256) (211/128) (243/128))) (by decide +kernel)

theorem part1872 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, false), (3, true), (0, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (425/256) (27/16) (2/1))) (by decide +kernel)

theorem part1873 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, false), (3, true), (0, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (441/256) (431/256) (33/16))) (by decide +kernel)

theorem part1874 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, false), (3, true), (0, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (865/512) (27/16) (1023/512))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
