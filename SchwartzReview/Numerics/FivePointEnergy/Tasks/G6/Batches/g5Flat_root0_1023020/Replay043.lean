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

theorem part1809 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, true), (2, true), (0, false), (5, true)]) :=
  sound _ (.split 5 (.split 1 (.leaf false (.grouped (249/128) (743/512) (497/256))) (.split 0 (.leaf false (.grouped (1021/512) (187/128) (481/256))) (.split 1 (.leaf false (.grouped (1031/512) (749/512) (31/16))) (.leaf false (.grouped (999/512) (373/256) (479/256)))))) (.leaf false (.grouped (273/128) (383/256) (247/128)))) (by decide +kernel)

theorem part1810 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, true), (2, true), (0, true), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1143/512) (187/128) (491/256))) (.split 3 (.split 1 (.leaf false (.grouped (133/64) (687/512) (523/256))) (.split 0 (.leaf false (.grouped (561/256) (185/128) (247/128))) (.leaf false (.grouped (283/128) (185/128) (123/64))))) (.split 1 (.split 3 (.leaf false (.grouped (1011/512) (719/512) (527/256))) (.leaf false (.grouped (249/128) (719/512) (1057/512)))) (.split 4 (.split 3 (.leaf false (.grouped (519/256) (185/128) (249/128))) (.split 0 (.leaf false (.grouped (1019/512) (185/128) (501/256))) (.leaf false (.grouped (545/256) (185/128) (125/64))))) (.split 3 (.split 0 (.leaf false (.grouped (1009/512) (177/128) (31/16))) (.leaf false (.grouped (1113/512) (185/128) (991/512)))) (.split 6 (.split 2 (.leaf false (.grouped (515/256) (185/128) (995/512))) (.split 0 (.split 3 (.leaf false (.grouped (515/256) (703/512) (497/256))) (.leaf false (.grouped (967/512) (727/512) (249/128)))) (.leaf false (.grouped (517/256) (703/512) (993/512))))) (.leaf false (.grouped (515/256) (761/512) (499/256))))))))) (by decide +kernel)

theorem part1811 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, true), (2, true), (0, true), (5, true)]) :=
  sound _ (.split 5 (.split 1 (.leaf false (.grouped (1017/512) (727/512) (247/128))) (.split 3 (.leaf false (.firstMoment (409/256))) (.split 3 (.leaf false (.grouped (141/64) (187/128) (983/512))) (.leaf false (.grouped (1035/512) (187/128) (463/256)))))) (.leaf false (.grouped (1049/512) (383/256) (979/512)))) (by decide +kernel)

theorem part1812 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (505/256) (369/256) (2/1))) (by decide +kernel)

theorem part1813 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, false), (1, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (67/32) (335/256) (1029/512))) (by decide +kernel)

theorem part1814 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, false), (1, true), (3, true), (3, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (1043/512) (351/256) (1039/512))) (by decide +kernel)

theorem part1815 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, false), (1, true), (3, true), (3, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (65/32) (343/256) (261/128))) (by decide +kernel)

theorem part1816 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, false), (1, true), (3, true), (3, true), (2, false), (6, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1021/512) (11/8) (1043/512))) (.leaf false (.grouped (1035/512) (11/8) (519/256)))) (by decide +kernel)

theorem part1817 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, false), (1, true), (3, true), (3, true), (2, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (257/128) (721/512) (1043/512))) (by decide +kernel)

theorem part1818 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, false), (1, true), (3, true), (3, true), (2, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (257/128) (731/512) (1047/512))) (by decide +kernel)

theorem part1819 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, false), (1, true), (3, true), (3, true), (2, true), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1017/512) (359/256) (523/256))) (.leaf false (.grouped (2/1) (359/256) (261/128)))) (by decide +kernel)

theorem part1820 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, false), (1, true), (3, true), (3, true), (2, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (1035/512) (359/256) (519/256))) (by decide +kernel)

theorem part1821 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (521/256) (707/512) (1021/512))) (by decide +kernel)

theorem part1822 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, true), (1, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (67/32) (663/512) (2/1))) (by decide +kernel)

theorem part1823 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, true), (1, true), (3, true), (3, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (259/128) (663/512) (1043/512))) (.leaf false (.grouped (1047/512) (663/512) (259/128)))) (by decide +kernel)

theorem part1824 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, true), (1, true), (3, true), (3, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (529/256) (663/512) (515/256))) (.leaf false (.grouped (267/128) (663/512) (2/1)))) (by decide +kernel)

theorem part1825 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, true), (1, true), (3, true), (3, true), (3, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (1025/512) (663/512) (1045/512))) (.leaf false (.grouped (129/64) (663/512) (521/256)))) (.leaf false (.grouped (1043/512) (663/512) (259/128)))) (by decide +kernel)

theorem part1826 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, true), (1, true), (3, true), (3, true), (3, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (505/256) (695/512) (1051/512))) (.leaf false (.grouped (1017/512) (663/512) (131/64)))) (.leaf false (.grouped (257/128) (663/512) (521/256)))) (by decide +kernel)

theorem part1827 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, false), (6, false), (5, false), (1, true), (3, false)]) :=
  sound _ (.leaf true (.grouped (143/64) (291/256) (243/128))) (by decide +kernel)

theorem part1828 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, false), (6, true), (0, false), (5, false), (1, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1021/512) (745/512) (1055/512))) (.leaf false (.grouped (1031/512) (745/512) (525/256)))) (by decide +kernel)

theorem part1829 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, false), (6, true), (0, false), (5, false), (1, false), (1, true), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1043/512) (691/512) (263/128))) (.split 3 (.leaf false (.grouped (1029/512) (691/512) (33/16))) (.split 0 (.leaf false (.grouped (521/256) (723/512) (1063/512))) (.leaf false (.grouped (1017/512) (691/512) (1061/512))))))) (by decide +kernel)

theorem part1830 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, false), (6, true), (0, false), (5, false), (1, false), (1, true), (2, true), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1023/512) (359/256) (33/16))) (.split 0 (.split 0 (.leaf false (.grouped (253/128) (713/512) (1063/512))) (.leaf false (.grouped (509/256) (713/512) (1061/512)))) (.leaf false (.grouped (1027/512) (713/512) (33/16))))) (by decide +kernel)

theorem part1831 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, false), (6, true), (0, false), (5, false), (1, false), (1, true), (2, true), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1045/512) (179/128) (1049/512))) (.split 3 (.leaf false (.grouped (515/256) (175/128) (527/256))) (.split 0 (.leaf false (.grouped (253/128) (179/128) (531/256))) (.leaf false (.grouped (1019/512) (179/128) (265/128))))))) (by decide +kernel)

theorem part1832 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, false), (6, true), (0, false), (5, true), (5, false), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1043/512) (725/512) (461/256))) (.split 5 (.split 1 (.leaf false (.grouped (1021/512) (727/512) (993/512))) (.split 3 (.leaf false (.grouped (981/512) (729/512) (959/512))) (.split 0 (.leaf false (.grouped (505/256) (745/512) (483/256))) (.leaf false (.grouped (1017/512) (713/512) (931/512)))))) (.leaf false (.grouped (1021/512) (727/512) (927/512)))))) (by decide +kernel)

theorem part1833 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, false), (6, true), (0, false), (5, true), (5, false), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (257/128) (11/8) (497/256))) (.split 5 (.split 0 (.leaf false (.grouped (1021/512) (737/512) (241/128))) (.leaf false (.grouped (983/512) (737/512) (15/8)))) (.leaf false (.grouped (257/128) (757/512) (927/512))))) (by decide +kernel)

theorem part1834 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, false), (6, true), (0, false), (5, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (257/128) (755/512) (921/512))) (by decide +kernel)

theorem part1835 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, false), (5, false), (1, true), (2, false), (3, false)]) :=
  sound _ (.leaf true (.grouped (143/64) (521/512) (965/512))) (by decide +kernel)

theorem part1836 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, false), (5, false), (1, true), (2, true), (6, false), (0, false), (4, false), (3, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1837 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, false), (5, false), (1, true), (2, true), (6, true), (0, false), (4, false), (3, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1838 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, false), (5, false), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (257/128) (43/32) (131/64))) (.split 0 (.leaf false (.grouped (1021/512) (325/256) (1051/512))) (.leaf false (.grouped (1031/512) (325/256) (1045/512))))) (by decide +kernel)

theorem part1839 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, false), (5, false), (1, true), (2, false), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1023/512) (339/256) (527/256))) (.split 6 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (519/256) (327/256) (987/512))) (.split 0 (.leaf false (.grouped (253/128) (327/256) (1061/512))) (.leaf false (.grouped (1019/512) (327/256) (529/256)))))) (.leaf false (.grouped (1023/512) (363/256) (33/16))))) (by decide +kernel)

theorem part1840 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, false), (5, false), (1, true), (2, false), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1045/512) (169/128) (131/64))) (.split 1 (.leaf false (.grouped (1023/512) (339/256) (1055/512))) (.split 3 (.leaf false (.grouped (515/256) (673/512) (527/256))) (.split 0 (.leaf false (.grouped (253/128) (673/512) (1063/512))) (.leaf false (.grouped (1019/512) (673/512) (265/128)))))))) (by decide +kernel)

theorem part1841 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, false), (5, false), (1, true), (2, true), (4, false), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (127/64) (639/512) (1057/512))) (.split 0 (.leaf false (.grouped (253/128) (681/512) (265/128))) (.leaf false (.grouped (509/256) (681/512) (1057/512))))) (by decide +kernel)

theorem part1842 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, false), (5, false), (1, true), (2, true), (4, false), (0, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1027/512) (639/512) (1051/512))) (.split 0 (.leaf false (.grouped (1023/512) (665/512) (527/256))) (.leaf false (.grouped (257/128) (665/512) (1051/512))))) (by decide +kernel)

theorem part1843 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, false), (5, false), (1, true), (2, true), (4, true), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1023/512) (639/512) (527/256))) (.split 2 (.leaf true (.grouped (511/256) (675/512) (33/16))) (.leaf true (.grouped (511/256) (655/512) (1055/512))))) (by decide +kernel)

theorem part1844 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, false), (5, false), (1, true), (2, true), (4, true), (0, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1033/512) (639/512) (131/64))) (.split 2 (.leaf false (.grouped (1033/512) (675/512) (525/256))) (.leaf true (.grouped (1033/512) (655/512) (1049/512))))) (by decide +kernel)

theorem part1845 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, false), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (257/128) (341/256) (263/128))) (.split 5 (.split 2 (.leaf false (.grouped (257/128) (179/128) (2/1))) (.split 0 (.leaf false (.grouped (1021/512) (161/128) (497/256))) (.leaf false (.grouped (1031/512) (161/128) (989/512))))) (.leaf false (.grouped (273/128) (305/256) (989/512))))) (by decide +kernel)

theorem part1846 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, true), (1, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (521/256) (349/256) (1043/512))) (.leaf false (.grouped (1053/512) (349/256) (519/256)))) (by decide +kernel)

theorem part1847 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, true), (1, false), (2, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (1143/512) (595/512) (121/64))) (by decide +kernel)

theorem part1848 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, true), (1, false), (2, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (521/256) (659/512) (65/32))) (.leaf false (.grouped (1053/512) (659/512) (1035/512)))) (by decide +kernel)

theorem part1849 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, true), (1, true), (5, false), (2, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (1143/512) (153/128) (243/128))) (by decide +kernel)

theorem part1850 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, true), (1, true), (5, false), (2, false), (3, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (133/64) (169/128) (519/256))) (.split 0 (.leaf false (.grouped (129/64) (169/128) (263/128))) (.leaf false (.grouped (1039/512) (169/128) (1049/512))))) (by decide +kernel)

theorem part1851 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, true), (1, true), (5, false), (2, true), (4, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (569/256) (143/128) (971/512))) (by decide +kernel)

theorem part1852 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, true), (1, true), (5, false), (2, true), (4, false), (3, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (265/128) (159/128) (1037/512))) (.split 0 (.leaf false (.grouped (1027/512) (159/128) (1053/512))) (.leaf false (.grouped (517/256) (159/128) (525/256))))) (by decide +kernel)

theorem part1853 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, true), (1, true), (5, false), (2, true), (4, true), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (261/128) (639/512) (521/256))) (.split 2 (.leaf false (.grouped (253/128) (659/512) (261/128))) (.leaf false (.grouped (257/128) (655/512) (1043/512))))) (by decide +kernel)

theorem part1854 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, true), (1, true), (5, false), (2, true), (4, true), (0, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1055/512) (639/512) (1037/512))) (.split 0 (.leaf true (.grouped (509/256) (665/512) (1041/512))) (.leaf false (.grouped (2/1) (665/512) (519/256))))) (by decide +kernel)

theorem part1855 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, false), (0, true), (1, true), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1143/512) (605/512) (243/128))) (.split 3 (.leaf false (.grouped (133/64) (669/512) (61/32))) (.split 0 (.leaf false (.grouped (129/64) (669/512) (1053/512))) (.leaf false (.grouped (1039/512) (669/512) (493/256)))))) (by decide +kernel)

theorem part1856 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, false), (0, false), (2, true), (4, false), (6, false), (1, false), (1, false), (0, false), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (129/64) (167/128) (529/256))) (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1095/512) (277/256) (495/256))) (.split 2 (.leaf false (.grouped (261/128) (671/512) (1061/512))) (.leaf false (.grouped (259/128) (661/512) (265/128))))))) (by decide +kernel)

theorem part1857 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, false), (0, false), (2, true), (4, false), (6, false), (1, false), (1, false), (0, false), (2, true)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1031/512) (599/512) (263/128))) (.split 3 (.leaf false (.grouped (263/128) (599/512) (1057/512))) (.leaf false (.grouped (259/128) (599/512) (133/64)))))) (by decide +kernel)

theorem part1858 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, false), (0, false), (2, true), (4, false), (6, false), (1, false), (1, false), (0, true), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (521/256) (619/512) (123/64))) (.split 0 (.leaf false (.grouped (509/256) (619/512) (529/256))) (.leaf false (.grouped (1021/512) (619/512) (33/16)))))) (by decide +kernel)

theorem part1859 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, false), (0, false), (2, true), (4, false), (6, false), (1, false), (1, false), (0, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1035/512) (81/64) (1051/512))) (.split 5 (.split 6 (.split 0 (.leaf false (.grouped (1055/512) (617/512) (1053/512))) (.leaf false (.grouped (265/128) (617/512) (525/256)))) (.leaf false (.grouped (1043/512) (637/512) (263/128)))) (.leaf false (.grouped (1035/512) (327/256) (527/256))))) (by decide +kernel)

theorem part1860 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, false), (0, false), (2, true), (4, false), (6, false), (1, false), (1, true), (0, false), (2, false), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1031/512) (645/512) (511/256))) (.split 3 (.split 4 (.split 6 (.split 3 (.leaf false (.grouped (511/256) (317/256) (1025/512))) (.split 0 (.leaf false (.grouped (1013/512) (317/256) (515/256))) (.leaf false (.grouped (1017/512) (269/256) (249/128))))) (.leaf false (.grouped (1051/512) (655/512) (257/128)))) (.split 6 (.split 3 (.leaf false (.grouped (33/16) (317/256) (1025/512))) (.split 0 (.leaf false (.grouped (1047/512) (317/256) (515/256))) (.leaf false (.grouped (509/256) (301/256) (265/128))))) (.leaf false (.grouped (263/128) (655/512) (257/128))))) (.split 4 (.split 1 (.leaf false (.grouped (1019/512) (645/512) (517/256))) (.split 6 (.split 3 (.leaf false (.grouped (1023/512) (317/256) (1033/512))) (.leaf false (.grouped (1015/512) (317/256) (259/128)))) (.leaf false (.grouped (1019/512) (327/256) (1035/512))))) (.split 6 (.split 1 (.leaf false (.grouped (1037/512) (603/512) (533/256))) (.split 3 (.leaf false (.grouped (1041/512) (325/256) (131/64))) (.leaf false (.grouped (1033/512) (325/256) (263/128))))) (.leaf false (.grouped (1029/512) (671/512) (1043/512)))))))) (by decide +kernel)

theorem part1861 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, false), (0, false), (2, true), (4, false), (6, false), (1, false), (1, true), (0, false), (2, false), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1095/512) (69/64) (991/512))) (.split 3 (.split 3 (.leaf false (.grouped (2/1) (77/64) (497/256))) (.leaf false (.grouped (123/64) (83/64) (1013/512)))) (.split 6 (.split 2 (.leaf false (.grouped (255/128) (161/128) (517/256))) (.leaf false (.grouped (255/128) (633/512) (517/256)))) (.leaf false (.grouped (251/128) (659/512) (1003/512))))))) (by decide +kernel)

theorem part1862 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, false), (0, false), (2, true), (4, false), (6, false), (1, false), (1, true), (0, false), (2, true), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.split 0 (.leaf false (.grouped (1059/512) (39/32) (511/256))) (.leaf false (.grouped (1065/512) (39/32) (255/128)))) (.split 3 (.split 4 (.split 3 (.split 2 (.leaf false (.grouped (527/256) (629/512) (1025/512))) (.leaf false (.grouped (527/256) (643/512) (129/64)))) (.split 6 (.split 0 (.leaf false (.grouped (1029/512) (307/256) (1029/512))) (.leaf false (.grouped (1017/512) (307/256) (1027/512)))) (.leaf false (.grouped (983/512) (317/256) (1029/512))))) (.split 6 (.split 1 (.leaf false (.grouped (263/128) (583/512) (1057/512))) (.split 3 (.leaf false (.grouped (33/16) (613/512) (2/1))) (.split 0 (.leaf false (.grouped (1047/512) (613/512) (1029/512))) (.leaf false (.grouped (525/256) (581/512) (1059/512)))))) (.leaf false (.grouped (263/128) (325/256) (1043/512))))) (.split 4 (.split 3 (.split 6 (.split 2 (.leaf false (.grouped (1007/512) (619/512) (129/64))) (.leaf false (.grouped (1023/512) (609/512) (1031/512)))) (.leaf false (.grouped (1007/512) (317/256) (1033/512)))) (.split 6 (.split 2 (.leaf false (.grouped (999/512) (619/512) (259/128))) (.leaf false (.grouped (1015/512) (609/512) (1035/512)))) (.leaf false (.grouped (999/512) (317/256) (259/128))))) (.split 3 (.split 6 (.split 0 (.leaf false (.grouped (1039/512) (315/256) (1049/512))) (.leaf false (.grouped (1043/512) (307/256) (1063/512)))) (.leaf false (.grouped (1041/512) (301/256) (1065/512)))) (.split 6 (.split 0 (.leaf false (.grouped (1031/512) (307/256) (1037/512))) (.leaf false (.grouped (1035/512) (307/256) (1035/512)))) (.leaf false (.grouped (1033/512) (317/256) (1069/512))))))))) (by decide +kernel)

theorem part1863 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, false), (0, false), (2, true), (4, false), (6, false), (1, false), (1, true), (0, false), (2, true), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1031/512) (149/128) (989/512))) (.split 3 (.split 3 (.leaf false (.grouped (2/1) (161/128) (1025/512))) (.split 0 (.leaf false (.grouped (495/256) (161/128) (1013/512))) (.leaf false (.grouped (509/256) (149/128) (249/128))))) (.split 6 (.split 5 (.split 2 (.leaf false (.grouped (251/128) (637/512) (509/256))) (.leaf false (.grouped (253/128) (627/512) (1017/512)))) (.leaf false (.grouped (267/128) (523/512) (1001/512)))) (.leaf false (.grouped (255/128) (319/256) (517/256))))))) (by decide +kernel)

theorem part1864 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, false), (0, false), (2, true), (4, false), (6, false), (1, false), (1, true), (0, true), (2, false), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (521/256) (645/512) (127/64))) (.split 3 (.split 2 (.leaf false (.grouped (1059/512) (325/256) (1023/512))) (.leaf false (.grouped (1043/512) (655/512) (1039/512)))) (.split 3 (.leaf false (.grouped (129/64) (661/512) (1045/512))) (.leaf false (.grouped (2/1) (661/512) (131/64))))))) (by decide +kernel)

theorem part1865 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, false), (0, false), (2, true), (4, false), (6, false), (1, false), (1, true), (0, true), (2, false), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (553/256) (69/64) (985/512))) (.split 3 (.leaf false (.grouped (995/512) (81/64) (2/1))) (.split 0 (.leaf false (.grouped (493/256) (83/64) (127/64))) (.leaf false (.grouped (491/256) (81/64) (499/256))))))) (by decide +kernel)

theorem part1866 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, false), (0, false), (2, true), (4, false), (6, false), (1, false), (1, true), (0, true), (2, true), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.split 0 (.leaf false (.grouped (1039/512) (37/32) (1049/512))) (.leaf false (.grouped (261/128) (37/32) (523/256)))) (.split 3 (.split 3 (.leaf false (.grouped (1047/512) (5/4) (255/128))) (.split 0 (.leaf false (.grouped (527/256) (39/32) (1025/512))) (.leaf false (.grouped (1025/512) (37/32) (1055/512))))) (.split 6 (.split 3 (.leaf false (.grouped (131/64) (307/256) (1027/512))) (.leaf false (.grouped (2/1) (307/256) (1031/512)))) (.leaf false (.grouped (261/128) (317/256) (515/256))))))) (by decide +kernel)

theorem part1867 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, false), (0, false), (2, true), (4, false), (6, false), (1, false), (1, true), (0, true), (2, true), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (521/256) (149/128) (123/64))) (.split 3 (.split 0 (.leaf false (.grouped (1009/512) (157/128) (2/1))) (.leaf false (.grouped (1029/512) (149/128) (495/256)))) (.split 2 (.leaf false (.grouped (253/128) (633/512) (515/256))) (.leaf false (.grouped (257/128) (623/512) (515/256))))))) (by decide +kernel)

theorem part1868 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, true), (5, false), (0, false), (2, false), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1043/512) (655/512) (123/64))) (.split 5 (.split 4 (.split 3 (.leaf false (.grouped (2/1) (653/512) (929/512))) (.split 0 (.leaf false (.grouped (251/128) (653/512) (469/256))) (.leaf false (.grouped (253/128) (653/512) (999/512))))) (.split 3 (.leaf false (.grouped (515/256) (685/512) (463/256))) (.split 0 (.leaf false (.grouped (253/128) (653/512) (935/512))) (.leaf false (.grouped (1019/512) (653/512) (233/128)))))) (.leaf false (.grouped (1021/512) (329/256) (927/512)))))) (by decide +kernel)

theorem part1869 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, true), (5, false), (0, false), (2, false), (6, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1107/512) (157/128) (989/512))) (.split 0 (.leaf false (.grouped (1017/512) (181/128) (467/256))) (.leaf false (.grouped (2/1) (173/128) (995/512)))))) (.leaf false (.grouped (257/128) (697/512) (495/256)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
