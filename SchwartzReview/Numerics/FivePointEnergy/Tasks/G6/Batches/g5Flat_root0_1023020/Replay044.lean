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

theorem part1870 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, true), (5, false), (0, false), (2, true), (6, false), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (519/256) (307/256) (115/64))) (.split 5 (.split 3 (.split 0 (.leaf false (.grouped (255/128) (153/128) (465/256))) (.leaf false (.grouped (1027/512) (153/128) (495/256)))) (.split 0 (.split 0 (.leaf false (.grouped (1003/512) (153/128) (469/256))) (.leaf false (.grouped (503/256) (153/128) (117/64)))) (.leaf false (.grouped (245/128) (161/128) (965/512))))) (.leaf false (.grouped (127/64) (617/512) (29/16)))))) (by decide +kernel)

theorem part1871 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, true), (5, false), (0, false), (2, true), (6, false), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1045/512) (307/256) (459/256))) (.split 5 (.split 3 (.split 0 (.leaf false (.grouped (1027/512) (153/128) (29/16))) (.leaf false (.grouped (517/256) (153/128) (247/128)))) (.split 5 (.split 0 (.split 0 (.leaf false (.grouped (505/256) (611/512) (117/64))) (.leaf false (.grouped (507/256) (611/512) (467/256)))) (.leaf false (.grouped (987/512) (643/512) (963/512)))) (.leaf false (.grouped (123/64) (645/512) (241/128))))) (.leaf false (.grouped (1023/512) (617/512) (463/256)))))) (by decide +kernel)

theorem part1872 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, true), (5, false), (0, false), (2, true), (6, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1107/512) (587/512) (985/512))) (.split 3 (.leaf false (.grouped (997/512) (683/512) (927/512))) (.split 0 (.leaf false (.grouped (505/256) (651/512) (117/64))) (.leaf false (.grouped (1017/512) (651/512) (933/512))))))) (.leaf false (.grouped (249/128) (43/32) (923/512)))) (by decide +kernel)

theorem part1873 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, true), (5, false), (0, true), (2, false), (6, false), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (205/128))) (by decide +kernel)

theorem part1874 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, true), (5, false), (0, true), (2, false), (6, false), (3, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (133/64) (655/512) (243/128))) (.split 3 (.leaf false (.grouped (1011/512) (687/512) (951/512))) (.split 0 (.leaf false (.grouped (1025/512) (655/512) (29/16))) (.leaf false (.grouped (129/64) (655/512) (989/512)))))) (by decide +kernel)

theorem part1875 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, true), (5, false), (0, true), (2, false), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (1653/1024))) (.split 3 (.leaf false (.grouped (141/64) (315/256) (489/256))) (.leaf false (.grouped (979/512) (367/256) (957/512))))) (by decide +kernel)

theorem part1876 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, true), (5, false), (0, true), (2, true), (6, false), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (813/512))) (by decide +kernel)

theorem part1877 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, true), (5, false), (0, true), (2, true), (6, false), (3, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.grouped (529/256) (275/256) (975/512))) (.leaf false (.grouped (267/128) (275/256) (969/512)))) (.split 5 (.split 4 (.split 3 (.leaf false (.grouped (503/256) (161/128) (115/64))) (.split 0 (.leaf false (.grouped (1019/512) (153/128) (465/256))) (.leaf false (.grouped (513/256) (153/128) (495/256))))) (.split 3 (.leaf false (.grouped (1013/512) (161/128) (475/256))) (.split 0 (.leaf false (.grouped (995/512) (161/128) (29/16))) (.leaf false (.grouped (517/256) (153/128) (247/128)))))) (.leaf false (.grouped (1035/512) (617/512) (919/512))))) (by decide +kernel)

theorem part1878 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, true), (5, false), (0, true), (2, true), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (1639/1024))) (.split 3 (.leaf false (.grouped (133/64) (295/256) (487/256))) (.split 0 (.leaf false (.grouped (123/64) (351/256) (239/128))) (.leaf false (.grouped (1007/512) (343/256) (921/512)))))) (by decide +kernel)

theorem part1879 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (6, true), (1, true), (5, true), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.grouped (1057/512) (89/64) (907/512))) (.split 0 (.leaf false (.grouped (1021/512) (87/64) (231/128))) (.leaf false (.grouped (1035/512) (83/64) (459/256)))))) (by decide +kernel)

theorem part1880 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (521/256) (55/32) (1053/512))) (.split 0 (.leaf false (.grouped (257/128) (427/256) (531/256))) (.leaf false (.grouped (1017/512) (427/256) (1057/512))))) (by decide +kernel)

theorem part1881 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, true), (1, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (521/256) (757/512) (487/256))) (by decide +kernel)

theorem part1882 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, true), (1, false), (2, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (249/128) (733/512) (263/128))) (.leaf false (.grouped (1049/512) (717/512) (261/128)))) (by decide +kernel)

theorem part1883 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, true), (1, true), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (67/32) (13/8) (999/512))) (.split 3 (.split 0 (.leaf false (.grouped (1043/512) (97/64) (501/256))) (.leaf false (.grouped (129/64) (25/16) (499/256)))) (.split 5 (.split 1 (.split 2 (.leaf false (.grouped (257/128) (867/512) (1005/512))) (.split 0 (.leaf false (.grouped (1021/512) (399/256) (1067/512))) (.leaf false (.grouped (1035/512) (399/256) (1001/512))))) (.split 2 (.leaf false (.grouped (257/128) (429/256) (1009/512))) (.split 0 (.split 3 (.leaf false (.grouped (1029/512) (787/512) (503/256))) (.leaf false (.grouped (507/256) (787/512) (1009/512)))) (.leaf false (.grouped (1035/512) (787/512) (251/128)))))) (.split 0 (.leaf false (.grouped (1021/512) (779/512) (241/128))) (.leaf false (.grouped (1003/512) (803/512) (469/256))))))) (by decide +kernel)

theorem part1884 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, true), (3, false)]) :=
  sound _ (.leaf false (.exclude 6)) (by decide +kernel)

theorem part1885 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, true), (3, true), (6, true), (5, false), (2, false)]) :=
  sound _ (.split 1 (.split 1 (.leaf false (.grouped (517/256) (421/256) (1043/512))) (.split 0 (.leaf true (.grouped (1043/512) (53/32) (529/256))) (.leaf true (.grouped (259/128) (51/32) (525/256))))) (.split 4 (.split 3 (.leaf true (.grouped (67/32) (413/256) (249/128))) (.split 5 (.leaf false (.grouped (253/128) (793/512) (931/512))) (.split 3 (.leaf false (.grouped (1019/512) (795/512) (935/512))) (.split 0 (.leaf false (.grouped (499/256) (795/512) (939/512))) (.leaf false (.grouped (261/128) (827/512) (1001/512))))))) (.leaf true (.secondMoment (209/128))))) (by decide +kernel)

theorem part1886 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, true), (3, true), (6, true), (5, false), (2, true), (1, false), (2, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (1043/512) (767/512) (1047/512))) (.leaf true (.grouped (255/128) (719/512) (267/128)))) (by decide +kernel)

theorem part1887 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, true), (3, true), (6, true), (5, false), (2, true), (1, false), (2, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (1011/512) (183/128) (1043/512))) (.leaf true (.grouped (259/128) (175/128) (531/256)))) (by decide +kernel)

theorem part1888 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, true), (3, true), (6, true), (5, false), (2, true), (1, true), (2, false), (1, false)]) :=
  sound _ (.split 4 (.split 1 (.leaf true (.grouped (1051/512) (91/64) (525/256))) (.split 0 (.split 0 (.leaf false (.grouped (259/128) (359/256) (265/128))) (.leaf false (.grouped (1047/512) (359/256) (1057/512)))) (.leaf true (.grouped (529/256) (359/256) (1053/512))))) (.leaf true (.grouped (133/64) (723/512) (981/512)))) (by decide +kernel)

theorem part1889 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, true), (3, true), (6, true), (5, false), (2, true), (1, true), (2, false), (1, true)]) :=
  sound _ (.split 4 (.split 3 (.leaf true (.grouped (71/32) (387/256) (495/256))) (.split 6 (.split 5 (.split 0 (.leaf false (.grouped (1037/512) (369/256) (233/128))) (.leaf false (.grouped (1115/512) (369/256) (31/16)))) (.split 3 (.leaf false (.grouped (1051/512) (741/512) (465/256))) (.split 0 (.leaf false (.grouped (515/256) (741/512) (937/512))) (.leaf false (.grouped (277/128) (741/512) (997/512)))))) (.leaf false (.grouped (261/128) (747/512) (125/64))))) (.leaf true (.grouped (133/64) (387/256) (247/128)))) (by decide +kernel)

theorem part1890 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, true), (3, true), (6, true), (5, false), (2, true), (1, true), (2, true), (1, false), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1029/512) (179/128) (265/128))) (.split 2 (.leaf true (.grouped (1043/512) (723/512) (1055/512))) (.leaf true (.grouped (1043/512) (747/512) (527/256))))) (by decide +kernel)

theorem part1891 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, true), (3, true), (6, true), (5, false), (2, true), (1, true), (2, true), (1, false), (0, true)]) :=
  sound _ (.split 4 (.split 2 (.split 0 (.leaf false (.grouped (1025/512) (349/256) (131/64))) (.leaf false (.grouped (1067/512) (365/256) (261/128)))) (.leaf true (.grouped (513/256) (353/256) (1045/512)))) (.leaf true (.grouped (567/256) (709/512) (977/512)))) (by decide +kernel)

theorem part1892 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, true), (3, true), (6, true), (5, false), (2, true), (1, true), (2, true), (1, true), (2, false)]) :=
  sound _ (.split 4 (.split 3 (.leaf true (.grouped (71/32) (713/512) (987/512))) (.split 6 (.split 5 (.split 0 (.leaf false (.grouped (1037/512) (371/256) (931/512))) (.leaf false (.grouped (1115/512) (339/256) (495/256)))) (.split 0 (.split 3 (.leaf false (.grouped (261/128) (745/512) (995/512))) (.leaf false (.grouped (515/256) (745/512) (117/64)))) (.leaf false (.grouped (1003/512) (745/512) (59/32))))) (.leaf false (.grouped (277/128) (751/512) (499/256))))) (.leaf true (.grouped (141/64) (713/512) (987/512)))) (by decide +kernel)

theorem part1893 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, true), (3, true), (6, true), (5, false), (2, true), (1, true), (2, true), (1, true), (2, true)]) :=
  sound _ (.split 4 (.split 3 (.leaf true (.grouped (67/32) (23/16) (985/512))) (.split 6 (.split 5 (.split 0 (.leaf false (.grouped (1005/512) (733/512) (481/256))) (.leaf false (.grouped (1051/512) (701/512) (247/128)))) (.split 4 (.split 3 (.leaf false (.grouped (1015/512) (23/16) (929/512))) (.split 0 (.leaf false (.grouped (993/512) (23/16) (469/256))) (.leaf false (.grouped (65/32) (5/4) (997/512))))) (.leaf false (.grouped (127/64) (23/16) (29/16))))) (.leaf false (.grouped (277/128) (355/256) (997/512))))) (.leaf true (.grouped (133/64) (23/16) (461/256)))) (by decide +kernel)

theorem part1894 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, true), (3, true), (6, true), (5, true), (2, false)]) :=
  sound _ (.split 3 (.leaf true (.grouped (67/32) (107/64) (929/512))) (.split 1 (.split 0 (.leaf true (.grouped (505/256) (837/512) (993/512))) (.leaf false (.grouped (1029/512) (837/512) (495/256)))) (.split 6 (.split 0 (.leaf true (.grouped (505/256) (193/128) (233/128))) (.leaf false (.grouped (1061/512) (201/128) (29/16)))) (.leaf false (.grouped (527/256) (109/64) (937/512)))))) (by decide +kernel)

theorem part1895 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, true), (3, true), (6, true), (5, true), (2, true), (1, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (533/256) (761/512) (1033/512))) (.split 0 (.leaf false (.grouped (1053/512) (721/512) (261/128))) (.leaf false (.grouped (1073/512) (721/512) (1037/512))))) (by decide +kernel)

theorem part1896 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, true), (3, true), (6, true), (5, true), (2, true), (1, true), (2, false)]) :=
  sound _ (.split 3 (.leaf true (.grouped (71/32) (99/64) (989/512))) (.split 6 (.split 5 (.split 4 (.split 1 (.leaf false (.grouped (261/128) (95/64) (31/16))) (.split 0 (.leaf false (.grouped (1037/512) (747/512) (499/256))) (.leaf false (.grouped (1115/512) (747/512) (497/256))))) (.leaf false (.grouped (1063/512) (189/128) (919/512)))) (.leaf false (.grouped (527/256) (191/128) (231/128)))) (.leaf false (.grouped (511/256) (733/512) (465/256))))) (by decide +kernel)

theorem part1897 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, true), (3, true), (6, true), (5, true), (2, true), (1, true), (2, true), (1, false)]) :=
  sound _ (.split 1 (.leaf true (.grouped (1061/512) (725/512) (1045/512))) (.split 0 (.leaf true (.grouped (1043/512) (89/64) (1057/512))) (.leaf true (.grouped (259/128) (89/64) (127/64))))) (by decide +kernel)

theorem part1898 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, true), (3, true), (6, true), (5, true), (2, true), (1, true), (2, true), (1, true)]) :=
  sound _ (.split 3 (.leaf true (.grouped (71/32) (351/256) (987/512))) (.split 6 (.split 5 (.split 4 (.split 0 (.split 0 (.leaf true (.grouped (515/256) (365/256) (117/64))) (.leaf false (.grouped (65/32) (365/256) (931/512)))) (.leaf false (.grouped (1019/512) (365/256) (959/512)))) (.leaf false (.grouped (1063/512) (365/256) (231/128)))) (.leaf false (.grouped (527/256) (369/256) (461/256)))) (.leaf false (.grouped (527/256) (739/512) (995/512))))) (by decide +kernel)

theorem part1899 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, true), (6, false)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.firstMoment (3/2))) (.split 5 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1900 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, true), (6, true), (6, false), (5, false), (2, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1901 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, true), (6, true), (6, false), (5, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1045/512) (193/128) (909/512))) (.leaf false (.grouped (1033/512) (177/128) (451/256)))) (by decide +kernel)

theorem part1902 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, true), (6, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1903 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, true), (6, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1013/512) (807/512) (55/32))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1904 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1905 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, false), (3, false), (2, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1906 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, false), (3, false), (2, false), (1, true), (5, false), (2, false), (6, false)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (1043/512) (297/256) (1035/512))) (.leaf false (.grouped (129/64) (313/256) (1053/512))))) (by decide +kernel)

theorem part1907 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, false), (3, false), (2, false), (1, true), (5, false), (2, false), (6, true)]) :=
  sound _ (.leaf true (.grouped (1057/512) (371/256) (485/256))) (by decide +kernel)

theorem part1908 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, false), (3, false), (2, false), (1, true), (5, false), (2, true)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1909 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, false), (3, false), (2, false), (1, true), (5, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1910 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, false), (3, false), (2, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1911 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, false), (3, true), (2, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1912 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, false), (3, true), (2, false), (1, true), (5, false), (0, false), (2, false)]) :=
  sound _ (.split 6 (.split 1 (.leaf false (.grouped (499/256) (303/256) (131/64))) (.split 0 (.leaf false (.grouped (1015/512) (307/256) (1097/512))) (.split 0 (.leaf false (.grouped (499/256) (291/256) (529/256))) (.leaf false (.grouped (505/256) (307/256) (525/256)))))) (.leaf false (.grouped (515/256) (371/256) (1053/512)))) (by decide +kernel)

theorem part1913 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, false), (3, true), (2, false), (1, true), (5, false), (0, false), (2, true)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (3/2))) (.split 4 (.leaf false (.firstMoment (3/2))) (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf true (.secondMoment (407/256)))))) (by decide +kernel)

theorem part1914 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, false), (3, true), (2, false), (1, true), (5, false), (0, true), (6, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (249/128) (305/256) (1063/512))) (.split 4 (.leaf false (.firstMoment (3/2))) (.split 2 (.split 0 (.leaf false (.grouped (991/512) (307/256) (537/256))) (.leaf false (.grouped (1037/512) (291/256) (1035/512)))) (.leaf false (.grouped (515/256) (551/512) (1065/512)))))) (by decide +kernel)

theorem part1915 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, false), (3, true), (2, false), (1, true), (5, false), (0, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1021/512) (713/512) (1047/512))) (.leaf false (.grouped (1035/512) (713/512) (1043/512)))) (by decide +kernel)

theorem part1916 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, false), (3, true), (2, false), (1, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1917 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, false), (3, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1918 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, false), (4, false), (2, false), (5, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (507/256) (687/512) (981/512))) (.split 0 (.leaf false (.grouped (1027/512) (687/512) (33/16))) (.leaf false (.grouped (131/64) (671/512) (263/128))))) (by decide +kernel)

theorem part1919 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, false), (4, false), (2, false), (5, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1920 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, false), (4, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1921 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, false), (4, true), (2, false), (5, false)]) :=
  sound _ (.split 2 (.leaf true (.grouped (133/64) (713/512) (1015/512))) (.leaf true (.grouped (133/64) (165/128) (509/256)))) (by decide +kernel)

theorem part1922 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, false), (4, true), (2, false), (5, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1923 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, false), (4, true), (2, true)]) :=
  sound _ (.leaf true (.firstMoment (1575/1024))) (by decide +kernel)

theorem part1924 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, false), (5, false), (6, false), (2, false)]) :=
  sound _ (.split 2 (.split 1 (.leaf true (.grouped (539/256) (279/256) (983/512))) (.leaf true (.grouped (507/256) (631/512) (1079/512)))) (.leaf true (.grouped (515/256) (625/512) (547/256)))) (by decide +kernel)

theorem part1925 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, false), (5, false), (6, false), (2, true)]) :=
  sound _ (.split 1 (.leaf true (.firstMoment (1571/1024))) (.leaf true (.grouped (523/256) (551/512) (1081/512)))) (by decide +kernel)

theorem part1926 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, false), (5, false), (6, true)]) :=
  sound _ (.leaf true (.grouped (507/256) (713/512) (529/256))) (by decide +kernel)

theorem part1927 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, false), (5, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1928 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, true), (5, false), (6, false), (0, false), (2, false), (1, false)]) :=
  sound _ (.leaf true (.grouped (1011/512) (319/256) (33/16))) (by decide +kernel)

theorem part1929 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, true), (5, false), (6, false), (0, false), (2, false), (1, true), (4, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (507/256) (307/256) (1069/512))) (.leaf true (.grouped (1009/512) (307/256) (1063/512)))) (by decide +kernel)

theorem part1930 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, true), (5, false), (6, false), (0, false), (2, false), (1, true), (4, true)]) :=
  sound _ (.split 1 (.leaf true (.grouped (523/256) (147/128) (1029/512))) (.leaf true (.grouped (507/256) (609/512) (1061/512)))) (by decide +kernel)

theorem part1931 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, true), (5, false), (6, false), (0, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1021/512) (289/256) (523/256))) (.split 0 (.leaf true (.grouped (1033/512) (551/512) (535/256))) (.leaf true (.grouped (1031/512) (567/512) (529/256))))) (by decide +kernel)

theorem part1932 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, true), (5, false), (6, false), (0, true), (2, false), (4, false), (3, false)]) :=
  sound _ (.leaf true (.grouped (1041/512) (313/256) (131/64))) (by decide +kernel)

theorem part1933 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, true), (5, false), (6, false), (0, true), (2, false), (4, false), (3, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (1019/512) (643/512) (1057/512))) (.leaf false (.grouped (1019/512) (609/512) (1057/512)))) (by decide +kernel)

theorem part1934 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, true), (5, false), (6, false), (0, true), (2, false), (4, true), (5, false), (5, false)]) :=
  sound _ (.split 2 (.leaf true (.grouped (519/256) (631/512) (261/128))) (.leaf true (.grouped (519/256) (299/256) (1045/512)))) (by decide +kernel)

theorem part1935 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, true), (5, false), (6, false), (0, true), (2, false), (4, true), (5, false), (5, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (515/256) (309/256) (1053/512))) (.leaf true (.grouped (521/256) (309/256) (1045/512)))) (by decide +kernel)

theorem part1936 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, true), (5, false), (6, false), (0, true), (2, false), (4, true), (5, true)]) :=
  sound _ (.leaf true (.grouped (519/256) (631/512) (1047/512))) (by decide +kernel)

theorem part1937 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, true), (5, false), (6, false), (0, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1033/512) (297/256) (131/64))) (.split 4 (.split 0 (.leaf false (.grouped (1025/512) (567/512) (1067/512))) (.leaf true (.grouped (515/256) (551/512) (525/256)))) (.leaf true (.grouped (515/256) (559/512) (1061/512))))) (by decide +kernel)

theorem part1938 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, true), (5, false), (6, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1053/512) (371/256) (517/256))) (.leaf false (.grouped (1073/512) (371/256) (2/1)))) (by decide +kernel)

theorem part1939 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, true), (5, false), (6, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1053/512) (681/512) (1035/512))) (.leaf false (.grouped (1073/512) (681/512) (1023/512)))) (by decide +kernel)

theorem part1940 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, false), (0, true), (5, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (533/256) (341/256) (967/512)))) (by decide +kernel)

theorem part1941 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, false), (3, true), (4, true), (1, true), (2, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (51/32))) (.split 5 (.split 6 (.split 6 (.leaf true (.secondMoment (513/256))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part1942 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, false), (4, false), (6, false), (5, false), (1, true), (6, false), (4, false), (2, false), (3, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1943 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, false), (4, false), (6, false), (5, false), (1, true), (6, false), (4, false), (2, true), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1944 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, false), (4, false), (6, false), (5, false), (1, true), (6, false), (4, true), (2, false), (3, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1945 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, false), (4, false), (6, false), (5, false), (1, true), (6, false), (4, true), (2, true)]) :=
  sound _ (.split 6 (.split 6 (.split 5 (.split 5 (.split 5 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.split 4 (.split 3 (.leaf true (.secondMoment (115/64))) (.split 4 (.split 2 (.split 3 (.leaf true (.secondMoment (117/64))) (.leaf true (.secondMoment (471/256)))) (.leaf true (.secondMoment (471/256)))) (.leaf true (.secondMoment (229/128))))) (.leaf true (.firstMoment (441/256)))) (.split 0 (.split 4 (.split 6 (.split 4 (.split 3 (.leaf true (.secondMoment (471/256))) (.split 0 (.leaf true (.secondMoment (475/256))) (.split 0 (.leaf false (.secondMoment (473/256))) (.leaf false (.secondMoment (59/32)))))) (.leaf true (.secondMoment (117/64)))) (.leaf false (.exclude 5))) (.leaf true (.firstMoment (1797/1024)))) (.split 4 (.split 6 (.split 5 (.split 3 (.split 4 (.split 0 (.leaf false (.secondMoment (467/256))) (.leaf false (.secondMoment (465/256)))) (.leaf false (.secondMoment (461/256)))) (.split 0 (.split 0 (.leaf false (.secondMoment (469/256))) (.leaf false (.secondMoment (467/256)))) (.leaf false (.secondMoment (233/128))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.split 0 (.leaf false (.secondMoment (457/256))) (.leaf false (.secondMoment (455/256))))))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
