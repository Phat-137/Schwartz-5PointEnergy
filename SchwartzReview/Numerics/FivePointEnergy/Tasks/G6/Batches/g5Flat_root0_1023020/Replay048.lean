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

theorem part2059 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, true), (2, false), (0, false), (4, false), (5, false), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (127/64) (75/64) (527/256))) (.split 2 (.leaf false (.grouped (129/64) (651/512) (33/16))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part2060 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, true), (2, false), (0, false), (4, false), (5, false), (0, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1027/512) (75/64) (131/64))) (.split 2 (.leaf false (.grouped (1027/512) (635/512) (525/256))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part2061 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, true), (2, false), (0, false), (4, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (1023/512) (329/256) (527/256))) (by decide +kernel)

theorem part2062 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, true), (2, false), (0, false), (4, true), (5, false), (0, false)]) :=
  sound _ (.split 6 (.split 2 (.split 0 (.leaf false (.grouped (1051/512) (587/512) (527/256))) (.leaf false (.grouped (2/1) (587/512) (1051/512)))) (.leaf true (.grouped (523/256) (39/32) (265/128)))) (.leaf false (.grouped (1023/512) (649/512) (527/256)))) (by decide +kernel)

theorem part2063 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, true), (2, false), (0, false), (4, true), (5, false), (0, true)]) :=
  sound _ (.split 6 (.split 1 (.leaf false (.grouped (1033/512) (145/128) (1045/512))) (.split 0 (.leaf false (.grouped (523/256) (311/256) (133/64))) (.leaf false (.grouped (1035/512) (311/256) (1045/512))))) (.leaf false (.grouped (1033/512) (617/512) (131/64)))) (by decide +kernel)

theorem part2064 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, true), (2, false), (0, false), (4, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1023/512) (305/256) (1057/512))) (.leaf false (.grouped (1033/512) (305/256) (1051/512)))) (by decide +kernel)

theorem part2065 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, true), (2, false), (0, true), (4, false), (5, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (569/256) (533/512) (483/256))) (by decide +kernel)

theorem part2066 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, true), (2, false), (0, true), (4, false), (5, false), (3, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.grouped (1053/512) (597/512) (519/256))) (.leaf false (.grouped (133/64) (597/512) (129/64)))) (.split 0 (.leaf false (.grouped (1027/512) (597/512) (525/256))) (.leaf false (.grouped (517/256) (597/512) (1047/512))))) (by decide +kernel)

theorem part2067 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, true), (2, false), (0, true), (4, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (257/128) (329/256) (1043/512))) (by decide +kernel)

theorem part2068 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, true), (2, false), (0, true), (4, true), (5, false), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (261/128) (75/64) (65/32))) (.split 2 (.leaf false (.grouped (257/128) (635/512) (521/256))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part2069 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, true), (2, false), (0, true), (4, true), (5, false), (0, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1055/512) (75/64) (517/256))) (.split 0 (.leaf true (.grouped (509/256) (641/512) (519/256))) (.leaf false (.grouped (2/1) (641/512) (1035/512))))) (by decide +kernel)

theorem part2070 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, true), (2, false), (0, true), (4, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (261/128) (305/256) (523/256))) (.leaf false (.grouped (1055/512) (305/256) (65/32)))) (by decide +kernel)

theorem part2071 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2072 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, true), (5, false), (2, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2073 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, true), (5, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2074 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, true), (5, true), (2, false), (5, false), (0, false), (6, false), (4, false), (5, false), (1, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (127/64) (583/512) (497/256))) (.leaf false (.grouped (995/512) (615/512) (247/128)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2075 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, true), (5, true), (2, false), (5, false), (0, false), (6, false), (4, false), (5, false), (1, true)]) :=
  sound _ (.split 2 (.split 2 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (551/256) (519/512) (491/256))) (.split 0 (.leaf false (.grouped (253/128) (615/512) (481/256))) (.leaf false (.grouped (987/512) (615/512) (463/256)))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2076 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, true), (5, true), (2, false), (5, false), (0, false), (6, false), (4, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (127/64) (9/8) (463/256))) (.leaf false (.grouped (995/512) (19/16) (919/512)))) (by decide +kernel)

theorem part2077 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, true), (5, true), (2, false), (5, false), (0, false), (6, false), (4, true)]) :=
  sound _ (.split 2 (.split 5 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1045/512) (259/256) (981/512))) (.split 3 (.leaf false (.grouped (515/256) (319/256) (957/512))) (.split 0 (.leaf false (.grouped (245/128) (307/256) (935/512))) (.leaf false (.grouped (1019/512) (291/256) (931/512))))))) (.leaf false (.grouped (491/256) (317/256) (119/64)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2078 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, true), (5, true), (2, false), (5, false), (0, false), (6, true)]) :=
  sound _ (.split 2 (.split 5 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1107/512) (557/512) (983/512))) (.split 3 (.leaf false (.grouped (1029/512) (621/512) (925/512))) (.split 0 (.leaf false (.grouped (505/256) (621/512) (935/512))) (.leaf false (.grouped (1017/512) (621/512) (995/512))))))) (.leaf false (.grouped (257/128) (625/512) (921/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2079 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, true), (5, true), (2, false), (5, false), (0, true), (6, false), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (403/256))) (by decide +kernel)

theorem part2080 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, true), (5, true), (2, false), (5, false), (0, true), (6, false), (3, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (513/256) (303/256) (939/512))) (.leaf false (.grouped (267/128) (303/256) (933/512)))) (by decide +kernel)

theorem part2081 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, true), (5, true), (2, false), (5, false), (0, true), (6, false), (3, true), (3, true), (4, false)]) :=
  sound _ (.split 2 (.split 3 (.leaf false (.grouped (503/256) (77/64) (949/512))) (.split 0 (.leaf false (.grouped (987/512) (77/64) (29/16))) (.leaf false (.grouped (513/256) (73/64) (247/128))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2082 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, true), (5, true), (2, false), (5, false), (0, true), (6, false), (3, true), (3, true), (4, true)]) :=
  sound _ (.split 2 (.split 3 (.leaf false (.grouped (1013/512) (77/64) (949/512))) (.split 0 (.leaf false (.grouped (995/512) (77/64) (927/512))) (.leaf false (.grouped (517/256) (73/64) (987/512))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2083 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, true), (5, true), (2, false), (5, false), (0, true), (6, true), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (1625/1024))) (by decide +kernel)

theorem part2084 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, true), (5, true), (2, false), (5, false), (0, true), (6, true), (3, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (129/64) (645/512) (469/256))) (.split 2 (.split 0 (.leaf false (.grouped (125/64) (655/512) (477/256))) (.leaf false (.grouped (1039/512) (623/512) (919/512)))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part2085 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, true), (5, true), (2, false), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.grouped (1057/512) (159/128) (113/64))) (.split 0 (.leaf false (.grouped (1021/512) (151/128) (923/512))) (.leaf false (.grouped (1035/512) (151/128) (229/128)))))) (by decide +kernel)

theorem part2086 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, true), (5, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2087 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2088 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, true), (2, false), (1, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (257/128) (711/512) (131/64))) (.leaf false (.grouped (1049/512) (711/512) (519/256)))) (by decide +kernel)

theorem part2089 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, true), (2, false), (1, false), (1, true), (0, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (1021/512) (357/256) (1057/512))) (.leaf false (.grouped (1031/512) (357/256) (263/128)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2090 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, true), (2, false), (1, false), (1, true), (0, true), (6, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (521/256) (341/256) (1045/512))) (.leaf false (.grouped (1053/512) (341/256) (65/32)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2091 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, true), (2, false), (1, false), (1, true), (0, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (1049/512) (733/512) (261/128))) (by decide +kernel)

theorem part2092 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, true), (2, false), (1, true), (2, false), (5, false), (6, false), (0, false), (1, false)]) :=
  sound _ (.split 2 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1043/512) (353/256) (525/256))) (.split 1 (.leaf false (.grouped (1021/512) (169/128) (529/256))) (.split 3 (.leaf false (.grouped (1029/512) (11/8) (1057/512))) (.leaf false (.grouped (511/256) (45/32) (1047/512))))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2093 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, true), (2, false), (1, true), (2, false), (5, false), (6, false), (0, false), (1, true), (4, false)]) :=
  sound _ (.split 2 (.split 2 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (519/256) (353/256) (495/256))) (.split 6 (.split 2 (.split 3 (.split 0 (.leaf false (.grouped (247/128) (345/256) (997/512))) (.leaf false (.grouped (1027/512) (329/256) (497/256)))) (.split 5 (.split 0 (.leaf false (.grouped (251/128) (11/8) (255/128))) (.leaf false (.grouped (253/128) (41/32) (1001/512)))) (.leaf false (.grouped (63/32) (707/512) (985/512))))) (.leaf false (.exclude 5))) (.leaf false (.grouped (127/64) (741/512) (1031/512)))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2094 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, true), (2, false), (1, true), (2, false), (5, false), (6, false), (0, false), (1, true), (4, true)]) :=
  sound _ (.split 2 (.split 2 (.split 6 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1045/512) (37/32) (495/256))) (.split 3 (.leaf false (.grouped (515/256) (11/8) (1029/512))) (.split 0 (.leaf false (.grouped (247/128) (11/8) (1021/512))) (.leaf false (.grouped (1019/512) (41/32) (501/256))))))) (.leaf true (.grouped (997/512) (741/512) (507/256)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2095 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, true), (2, false), (1, true), (2, false), (5, false), (6, false), (0, true), (1, false)]) :=
  sound _ (.split 2 (.split 3 (.leaf false (.grouped (1143/512) (305/256) (973/512))) (.split 3 (.leaf false (.grouped (133/64) (337/256) (65/32))) (.leaf false (.grouped (1035/512) (361/256) (263/128))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2096 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, true), (2, false), (1, true), (2, false), (5, false), (6, false), (0, true), (1, true), (4, false)]) :=
  sound _ (.split 2 (.split 3 (.leaf false (.grouped (569/256) (605/512) (61/32))) (.split 3 (.leaf false (.grouped (253/128) (701/512) (995/512))) (.split 3 (.leaf false (.grouped (503/256) (701/512) (1021/512))) (.split 0 (.leaf false (.grouped (979/512) (709/512) (507/256))) (.leaf false (.grouped (513/256) (669/512) (995/512))))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2097 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, true), (2, false), (1, true), (2, false), (5, false), (6, false), (0, true), (1, true), (4, true)]) :=
  sound _ (.split 2 (.split 2 (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.grouped (533/256) (337/256) (491/256))) (.split 0 (.leaf false (.grouped (501/256) (353/256) (257/128))) (.leaf false (.grouped (1041/512) (337/256) (993/512)))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2098 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, true), (2, false), (1, true), (2, false), (5, false), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (463/256))) (.split 3 (.leaf false (.grouped (1057/512) (367/256) (983/512))) (.split 1 (.leaf false (.grouped (257/128) (735/512) (1057/512))) (.split 0 (.leaf false (.grouped (1021/512) (365/256) (999/512))) (.leaf false (.grouped (1099/512) (333/256) (497/256))))))) (by decide +kernel)

theorem part2099 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, true), (2, false), (1, true), (2, false), (5, true), (6, false)]) :=
  sound _ (.split 2 (.split 3 (.leaf false (.firstMoment (209/128))) (.split 5 (.split 3 (.leaf false (.grouped (1057/512) (711/512) (473/256))) (.split 0 (.split 0 (.leaf false (.grouped (1017/512) (711/512) (241/128))) (.leaf false (.grouped (31/16) (711/512) (929/512)))) (.leaf false (.grouped (1003/512) (711/512) (247/128))))) (.leaf false (.grouped (505/256) (719/512) (913/512))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2100 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, true), (2, false), (1, true), (2, false), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (257/128) (339/256) (31/16))) (.leaf false (.grouped (1049/512) (339/256) (983/512)))) (by decide +kernel)

theorem part2101 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, true), (2, false), (1, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2102 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2103 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, true), (6, false), (6, false)]) :=
  sound _ (.split 6 (.split 5 (.split 1 (.leaf false (.secondMoment (2/1))) (.leaf false (.secondMoment (245/128)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2104 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, true), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2105 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, true), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2106 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, true), (2, true), (6, false)]) :=
  sound _ (.split 6 (.split 6 (.split 1 (.leaf true (.secondMoment (127/64))) (.split 0 (.leaf true (.secondMoment (123/64))) (.leaf true (.secondMoment (487/256))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2107 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, true), (2, true), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2108 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2109 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, true), (6, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2110 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, true), (6, true), (6, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2111 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, false), (4, false), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 2 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2112 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, false), (4, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2113 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, false), (4, true), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (1105/512) (191/128) (445/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2114 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, false), (4, true), (1, true), (2, false), (4, false), (2, false), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2115 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, false), (4, true), (1, true), (2, false), (4, false), (2, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (539/256) (361/256) (491/256))) (.leaf false (.grouped (1155/512) (361/256) (915/512)))) (by decide +kernel)

theorem part2116 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, false), (4, true), (1, true), (2, false), (4, false), (2, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (135/64) (369/256) (489/256))) (.leaf false (.grouped (267/128) (353/256) (121/64)))) (by decide +kernel)

theorem part2117 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, false), (4, true), (1, true), (2, false), (4, false), (2, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (33/16) (721/512) (489/256))) (.leaf false (.grouped (265/128) (705/512) (125/64)))) (by decide +kernel)

theorem part2118 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, false), (4, true), (1, true), (2, false), (4, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (541/256) (723/512) (125/64))) (by decide +kernel)

theorem part2119 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, false), (4, true), (1, true), (2, false), (4, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (527/256) (691/512) (1003/512))) (.leaf false (.grouped (1073/512) (691/512) (995/512)))) (by decide +kernel)

theorem part2120 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, false), (4, true), (1, true), (2, true), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2121 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, false), (4, true), (1, true), (2, true), (3, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2122 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, false), (4, true), (1, true), (2, true), (3, true), (3, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (555/256) (691/512) (971/512))) (.leaf false (.grouped (1123/512) (691/512) (483/256)))) (by decide +kernel)

theorem part2123 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, false), (4, true), (1, true), (2, true), (3, true), (3, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2124 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, false), (4, true), (1, true), (2, true), (3, true), (3, true), (4, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (1091/512) (45/32) (977/512))) (.leaf false (.grouped (1091/512) (335/256) (975/512)))) (by decide +kernel)

theorem part2125 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, true), (4, false), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2126 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, true), (4, false), (3, true)]) :=
  sound _ (.split 2 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2127 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, true), (4, true), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.split 2 (.split 0 (.leaf false (.grouped (563/256) (331/256) (945/512))) (.leaf false (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part2128 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, true), (4, true), (3, true), (2, false), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.split 2 (.leaf false (.grouped (1111/512) (361/256) (453/256))) (.split 0 (.leaf false (.grouped (1105/512) (369/256) (121/64))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2129 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, true), (4, true), (3, true), (2, false), (4, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2130 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, true), (4, true), (3, true), (2, false), (4, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1075/512) (679/512) (1003/512))) (.leaf false (.grouped (1135/512) (727/512) (969/512)))) (by decide +kernel)

theorem part2131 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, true), (4, true), (3, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2132 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, true), (4, true), (3, true), (2, true), (1, true), (3, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (101/64)))) (by decide +kernel)

theorem part2133 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, true), (4, true), (3, true), (2, true), (1, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2134 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, false), (0, true), (4, true), (3, true), (2, true), (1, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1111/512) (691/512) (485/256))) (.leaf false (.secondMoment (203/128)))) (by decide +kernel)

theorem part2135 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2136 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, false), (2, true), (3, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (409/256))) (.split 0 (.leaf false (.secondMoment (53/32))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2137 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2138 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2139 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2140 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, false), (2, true), (2, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.split 0 (.leaf false (.secondMoment (481/256))) (.leaf false (.secondMoment (239/128)))) (.leaf false (.secondMoment (473/256))))))) (by decide +kernel)

theorem part2141 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2142 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2143 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2144 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, false), (6, true), (6, true), (6, true), (2, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (1063/512) (179/128) (1023/512))) (.leaf false (.grouped (1077/512) (179/128) (239/128)))) (.leaf false (.grouped (137/64) (179/128) (947/512)))) (by decide +kernel)

theorem part2145 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, false), (6, true), (6, true), (6, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (541/256) (733/512) (1001/512))) (by decide +kernel)

theorem part2146 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, false), (6, true), (6, true), (6, true), (2, true), (1, true), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1031/512) (45/32) (1035/512))) (.leaf false (.grouped (1077/512) (11/8) (507/256)))) (by decide +kernel)

theorem part2147 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, false), (6, true), (6, true), (6, true), (2, true), (1, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (137/64) (11/8) (1005/512))) (by decide +kernel)

theorem part2148 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2149 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, false), (1, true), (2, false), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2150 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, false), (1, true), (2, false), (4, true), (0, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2151 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, false), (1, true), (2, false), (4, true), (0, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2152 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, false), (1, true), (2, false), (4, true), (0, false), (6, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (135/64) (625/512) (63/32))) (.leaf false (.grouped (547/256) (625/512) (1003/512)))) (by decide +kernel)

theorem part2153 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, false), (1, true), (2, false), (4, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2154 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, false), (1, true), (2, false), (4, true), (0, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1107/512) (303/256) (495/256))) (.leaf false (.grouped (35/16) (271/256) (921/512)))) (by decide +kernel)

theorem part2155 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, false), (1, true), (2, true), (0, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2156 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, false), (1, true), (2, true), (0, false), (4, true), (1, false)]) :=
  sound _ (.leaf false (.secondMoment (423/256))) (by decide +kernel)

theorem part2157 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, false), (1, true), (2, true), (0, false), (4, true), (1, true), (3, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (17/8) (131/128) (249/128))) (.leaf false (.firstMoment (387/256))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
