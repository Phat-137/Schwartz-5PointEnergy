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

theorem part1097 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (1, true), (4, true), (6, true), (2, false), (0, false), (1, true), (6, true), (3, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (133/64) (121/128) (531/256))) (.leaf false (.grouped (67/32) (121/128) (1057/512)))) (.leaf false (.grouped (267/128) (449/512) (1063/512)))) (by decide +kernel)

theorem part1098 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (1, true), (4, true), (6, true), (2, false), (0, false), (1, true), (6, true), (3, true)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (1039/512) (247/256) (1093/512)))) (.leaf false (.grouped (1039/512) (449/512) (1097/512)))) (by decide +kernel)

theorem part1099 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (1, true), (4, true), (6, true), (2, false), (0, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (257/128)))) (by decide +kernel)

theorem part1100 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (1, true), (4, true), (6, true), (2, false), (0, true), (6, true), (3, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (67/32) (63/64) (273/128))) (.split 2 (.split 0 (.leaf false (.grouped (1051/512) (537/512) (269/128))) (.leaf false (.grouped (1051/512) (521/512) (67/32)))) (.leaf false (.secondMoment (257/128))))) (by decide +kernel)

theorem part1101 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (1, true), (4, true), (6, true), (2, false), (0, true), (6, true), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (65/32) (59/64) (547/256))) (.split 2 (.split 5 (.leaf false (.secondMoment (241/128))) (.leaf false (.grouped (1037/512) (491/512) (537/256)))) (.leaf false (.secondMoment (63/32))))) (by decide +kernel)

theorem part1102 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (1, true), (4, true), (6, true), (2, true)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (257/128))) (.leaf true (.secondMoment (517/256)))) (by decide +kernel)

theorem part1103 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf true (.firstMoment (1543/1024))) (.leaf true (.secondMoment (59/32)))) (.leaf false (.secondMoment (119/64)))) (by decide +kernel)

theorem part1104 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, true), (4, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (223/128))) (.leaf false (.secondMoment (447/256)))) (by decide +kernel)

theorem part1105 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, true), (4, false), (4, true), (0, false), (5, false), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (1859/1024))) (.split 2 (.leaf false (.grouped (1017/512) (521/512) (517/256))) (.leaf false (.firstMoment (1891/1024))))) (by decide +kernel)

theorem part1106 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, true), (4, false), (4, true), (0, false), (5, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (237/128))) (by decide +kernel)

theorem part1107 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, true), (4, false), (4, true), (0, false), (5, false), (1, true), (6, true)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.secondMoment (481/256))) (.leaf false (.grouped (1033/512) (129/128) (1047/512)))) (.leaf false (.secondMoment (123/64)))) (by decide +kernel)

theorem part1108 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, true), (4, false), (4, true), (0, false), (5, true)]) :=
  sound _ (.leaf false (.secondMoment (457/256))) (by decide +kernel)

theorem part1109 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, true), (4, false), (4, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (483/256))) (by decide +kernel)

theorem part1110 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, true), (4, false), (4, true), (0, true), (6, true), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (481/256))) (.leaf false (.grouped (1049/512) (61/64) (133/64)))) (by decide +kernel)

theorem part1111 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, true), (4, false), (4, true), (0, true), (6, true), (1, true), (5, false)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.secondMoment (481/256))) (.leaf false (.grouped (1033/512) (129/128) (519/256)))) (.leaf false (.secondMoment (493/256)))) (by decide +kernel)

theorem part1112 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, true), (4, false), (4, true), (0, true), (6, true), (1, true), (5, true)]) :=
  sound _ (.leaf false (.secondMoment (115/64))) (by decide +kernel)

theorem part1113 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, true), (4, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (501/256) (139/128) (515/256))) (.leaf false (.grouped (1001/512) (139/128) (511/256)))) (.leaf false (.secondMoment (253/128)))) (by decide +kernel)

theorem part1114 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, false), (4, false), (1, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (231/128))) (by decide +kernel)

theorem part1115 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, false), (4, false), (1, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (253/128))) (by decide +kernel)

theorem part1116 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, false), (4, false), (1, false), (4, true), (6, true), (2, false)]) :=
  sound _ (.split 6 (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (511/256)))) (.split 3 (.leaf false (.grouped (529/256) (33/32) (1061/512))) (.split 0 (.leaf false (.grouped (1005/512) (31/32) (533/256))) (.leaf false (.grouped (239/128) (31/32) (1059/512)))))) (by decide +kernel)

theorem part1117 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, false), (4, false), (1, false), (4, true), (6, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (257/128))) (by decide +kernel)

theorem part1118 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, false), (4, false), (1, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (241/128))) (.leaf false (.secondMoment (15/8)))) (by decide +kernel)

theorem part1119 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, false), (4, false), (1, true), (4, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (127/64))) (by decide +kernel)

theorem part1120 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, false), (4, false), (1, true), (4, true), (6, true), (2, false), (0, false), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (511/256)))) (by decide +kernel)

theorem part1121 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, false), (4, false), (1, true), (4, true), (6, true), (2, false), (0, false), (6, true)]) :=
  sound _ (.split 3 (.split 2 (.split 0 (.leaf false (.grouped (1031/512) (489/512) (521/256))) (.leaf false (.grouped (519/256) (489/512) (519/256)))) (.leaf false (.grouped (1035/512) (455/512) (1043/512)))) (.split 2 (.split 0 (.leaf false (.grouped (517/256) (521/512) (1105/512))) (.leaf false (.grouped (1009/512) (489/512) (1069/512)))) (.leaf false (.grouped (1005/512) (455/512) (269/128))))) (by decide +kernel)

theorem part1122 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, false), (4, false), (1, true), (4, true), (6, true), (2, false), (0, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (509/256)))) (by decide +kernel)

theorem part1123 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, false), (4, false), (1, true), (4, true), (6, true), (2, false), (0, true), (6, true)]) :=
  sound _ (.split 2 (.split 3 (.leaf false (.grouped (1049/512) (489/512) (515/256))) (.leaf false (.grouped (267/128) (537/512) (1077/512)))) (.split 0 (.leaf false (.grouped (1027/512) (487/512) (1055/512))) (.leaf false (.secondMoment (63/32))))) (by decide +kernel)

theorem part1124 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, false), (4, false), (1, true), (4, true), (6, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (255/128))) (by decide +kernel)

theorem part1125 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, false), (4, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf true (.secondMoment (239/128))) (.leaf false (.secondMoment (239/128)))) (.leaf false (.firstMoment (1687/1024)))) (by decide +kernel)

theorem part1126 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, true), (4, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (7/4))) (.leaf false (.secondMoment (7/4)))) (by decide +kernel)

theorem part1127 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, true), (4, false), (4, true), (0, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (121/64))) (by decide +kernel)

theorem part1128 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, true), (4, false), (4, true), (0, false), (6, true), (1, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (249/128) (497/512) (525/256))) (.leaf false (.grouped (1003/512) (497/512) (523/256)))) (.leaf false (.firstMoment (117/64)))) (by decide +kernel)

theorem part1129 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, true), (4, false), (4, true), (0, false), (6, true), (1, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (239/128))) (.leaf false (.secondMoment (239/128)))) (by decide +kernel)

theorem part1130 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, true), (4, false), (4, true), (0, false), (6, true), (1, true), (6, true)]) :=
  sound _ (.split 2 (.split 2 (.leaf false (.grouped (125/64) (509/512) (249/128))) (.leaf false (.grouped (129/64) (411/512) (251/128)))) (.leaf false (.secondMoment (493/256)))) (by decide +kernel)

theorem part1131 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, true), (4, false), (4, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (121/64))) (by decide +kernel)

theorem part1132 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, true), (4, false), (4, true), (0, true), (6, true), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (507/256) (497/512) (1039/512))) (.leaf false (.firstMoment (937/512)))) (by decide +kernel)

theorem part1133 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, true), (4, false), (4, true), (0, true), (6, true), (1, true)]) :=
  sound _ (.split 5 (.split 2 (.split 6 (.leaf false (.secondMoment (241/128))) (.split 0 (.leaf false (.grouped (979/512) (105/128) (31/16))) (.leaf false (.grouped (493/256) (105/128) (247/128))))) (.leaf false (.firstMoment (1921/1024)))) (.leaf false (.secondMoment (461/256)))) (by decide +kernel)

theorem part1134 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, true), (5, true), (4, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (125/64) (131/128) (523/256))) (.leaf false (.grouped (1015/512) (131/128) (519/256)))) (.leaf false (.secondMoment (505/256)))) (by decide +kernel)

theorem part1135 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.secondMoment (515/256))) (.leaf false (.secondMoment (513/256)))) (.leaf false (.secondMoment (127/64)))) (by decide +kernel)

theorem part1136 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, false), (2, false), (4, false), (4, false), (1, false)]) :=
  sound _ (.leaf false (.secondMoment (241/128))) (by decide +kernel)

theorem part1137 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, false), (2, false), (4, false), (4, false), (1, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.secondMoment (247/128))) (.leaf false (.firstMoment (929/512)))) (.leaf false (.secondMoment (31/16)))) (by decide +kernel)

theorem part1138 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, false), (2, false), (4, false), (4, true), (0, false), (5, false), (4, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (527/256))) (.leaf false (.secondMoment (33/16)))) (by decide +kernel)

theorem part1139 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, false), (2, false), (4, false), (4, true), (0, false), (5, false), (4, false), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (453/256))) (.split 4 (.leaf false (.secondMoment (423/256))) (.split 0 (.leaf false (.secondMoment (213/128))) (.leaf false (.secondMoment (427/256)))))) (by decide +kernel)

theorem part1140 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, false), (2, false), (4, false), (4, true), (0, false), (5, false), (4, true)]) :=
  sound _ (.split 4 (.split 5 (.leaf false (.firstMoment (1561/1024))) (.split 0 (.leaf false (.secondMoment (109/64))) (.leaf false (.secondMoment (109/64))))) (.leaf false (.secondMoment (29/16)))) (by decide +kernel)

theorem part1141 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, false), (2, false), (4, false), (4, true), (0, false), (5, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (123/64))) (.leaf false (.secondMoment (123/64)))) (by decide +kernel)

theorem part1142 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, false), (2, false), (4, false), (4, true), (0, false), (5, true), (6, true), (6, false)]) :=
  sound _ (.split 5 (.split 2 (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (501/256)))) (.leaf false (.firstMoment (1751/1024)))) (.leaf false (.secondMoment (115/64)))) (by decide +kernel)

theorem part1143 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, false), (2, false), (4, false), (4, true), (0, false), (5, true), (6, true), (6, true)]) :=
  sound _ (.split 2 (.split 1 (.leaf false (.grouped (981/512) (129/128) (1111/512))) (.split 2 (.split 0 (.leaf false (.grouped (909/512) (445/512) (1059/512))) (.leaf false (.grouped (925/512) (445/512) (525/256)))) (.leaf false (.grouped (981/512) (411/512) (1065/512))))) (.split 0 (.leaf false (.secondMoment (495/256))) (.leaf false (.secondMoment (495/256))))) (by decide +kernel)

theorem part1144 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, false), (2, false), (4, false), (4, true), (0, true), (5, false), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (65/32))) (.split 4 (.leaf false (.secondMoment (59/32))) (.split 1 (.leaf false (.firstMoment (1623/1024))) (.leaf false (.secondMoment (483/256)))))) (by decide +kernel)

theorem part1145 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, false), (2, false), (4, false), (4, true), (0, true), (5, false), (4, true)]) :=
  sound _ (.split 4 (.split 1 (.leaf false (.secondMoment (475/256))) (.leaf false (.secondMoment (485/256)))) (.leaf false (.firstMoment (209/128)))) (by decide +kernel)

theorem part1146 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, false), (2, false), (4, false), (4, true), (0, true), (5, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (123/64))) (.leaf false (.secondMoment (123/64)))) (by decide +kernel)

theorem part1147 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, false), (2, false), (4, false), (4, true), (0, true), (5, true), (6, true), (6, false)]) :=
  sound _ (.split 2 (.split 1 (.leaf false (.grouped (1001/512) (479/512) (1097/512))) (.split 0 (.leaf false (.grouped (497/256) (455/512) (277/128))) (.leaf false (.grouped (1009/512) (455/512) (275/128))))) (.leaf false (.secondMoment (503/256)))) (by decide +kernel)

theorem part1148 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, false), (2, false), (4, false), (4, true), (0, true), (5, true), (6, true), (6, true)]) :=
  sound _ (.split 2 (.split 1 (.leaf false (.grouped (1011/512) (129/128) (1031/512))) (.split 0 (.leaf false (.grouped (251/128) (123/128) (553/256))) (.leaf false (.grouped (509/256) (123/128) (549/256))))) (.leaf false (.grouped (1067/512) (491/512) (563/256)))) (by decide +kernel)

theorem part1149 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, false), (2, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (25/16))) (.split 0 (.leaf false (.secondMoment (445/256))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1150 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (509/256))) (.leaf false (.secondMoment (501/256)))) (by decide +kernel)

theorem part1151 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, true), (4, false), (2, false), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (251/128))) (.leaf false (.secondMoment (511/256)))) (by decide +kernel)

theorem part1152 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, true), (4, false), (2, false), (4, true), (4, false), (0, false), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (499/256))) (.leaf false (.secondMoment (493/256)))) (by decide +kernel)

theorem part1153 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, true), (4, false), (2, false), (4, true), (4, false), (0, false), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (519/256))) (.split 2 (.split 0 (.leaf false (.grouped (819/512) (421/512) (547/256))) (.leaf false (.grouped (835/512) (421/512) (1085/512)))) (.leaf false (.firstMoment (199/128))))) (by decide +kernel)

theorem part1154 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, true), (4, false), (2, false), (4, true), (4, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (133/64))) (by decide +kernel)

theorem part1155 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, true), (4, false), (2, false), (4, true), (4, false), (0, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (1567/1024))) (.split 2 (.leaf false (.grouped (953/512) (485/512) (567/256))) (.leaf false (.firstMoment (1623/1024))))) (by decide +kernel)

theorem part1156 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, true), (4, false), (2, false), (4, true), (4, true), (4, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1157 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, true), (4, false), (2, false), (4, true), (4, true), (4, false), (5, true)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.firstMoment (3/2))) (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.secondMoment (253/128)))) (by decide +kernel)

theorem part1158 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, true), (4, false), (2, false), (4, true), (4, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.secondMoment (443/256))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1159 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, true), (4, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (65/32))) (.leaf false (.secondMoment (257/128)))) (by decide +kernel)

theorem part1160 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, true), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (775/512))) (by decide +kernel)

theorem part1161 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (61/32))) (by decide +kernel)

theorem part1162 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, false), (2, false), (0, false), (4, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (1729/1024))) (by decide +kernel)

theorem part1163 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, false), (2, false), (0, false), (4, false), (4, true), (1, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (1775/1024))) (.split 0 (.leaf false (.grouped (979/512) (555/512) (261/128))) (.leaf false (.grouped (31/16) (523/512) (503/256))))) (by decide +kernel)

theorem part1164 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, false), (2, false), (0, false), (4, false), (4, true), (1, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (119/64))) (.leaf false (.secondMoment (59/32)))) (by decide +kernel)

theorem part1165 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, false), (2, false), (0, false), (4, false), (4, true), (1, true), (4, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (1011/512) (275/256) (523/256))) (.leaf false (.grouped (31/16) (259/256) (1007/512)))) (.leaf false (.firstMoment (961/512)))) (by decide +kernel)

theorem part1166 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, false), (2, false), (0, false), (4, true)]) :=
  sound _ (.leaf false (.grouped (255/128) (577/512) (521/256))) (by decide +kernel)

theorem part1167 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, false), (2, false), (0, true), (4, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (427/256))) (by decide +kernel)

theorem part1168 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, false), (2, false), (0, true), (4, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (1827/1024))) (.split 2 (.leaf false (.grouped (1013/512) (141/128) (515/256))) (.leaf false (.firstMoment (1845/1024))))) (by decide +kernel)

theorem part1169 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, false), (2, false), (0, true), (4, true)]) :=
  sound _ (.leaf false (.grouped (515/256) (577/512) (515/256))) (by decide +kernel)

theorem part1170 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (453/256))) (by decide +kernel)

theorem part1171 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, true), (4, false), (3, false), (2, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (211/128))) (by decide +kernel)

theorem part1172 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, true), (4, false), (3, false), (2, false), (4, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (463/256))) (.split 0 (.leaf false (.secondMoment (15/8))) (.leaf false (.firstMoment (223/128))))) (by decide +kernel)

theorem part1173 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, true), (4, false), (3, false), (2, false), (4, true), (4, true), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (1537/1024))) (.split 0 (.leaf false (.grouped (1015/512) (1/1) (265/128))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1174 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, true), (4, false), (3, false), (2, false), (4, true), (4, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (1551/1024))) (.split 0 (.leaf false (.grouped (939/512) (531/512) (527/256))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1175 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, true), (4, false), (3, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (441/256))) (by decide +kernel)

theorem part1176 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, true), (4, false), (3, true), (2, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (1761/1024))) (by decide +kernel)

theorem part1177 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, true), (4, false), (3, true), (2, false), (4, true), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (243/128))) (.split 0 (.leaf false (.secondMoment (501/256))) (.leaf false (.secondMoment (493/256))))) (by decide +kernel)

theorem part1178 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, true), (4, false), (3, true), (2, false), (4, true), (4, true)]) :=
  sound _ (.split 4 (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.secondMoment (239/128)))) (by decide +kernel)

theorem part1179 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, true), (4, false), (3, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1787/1024))) (by decide +kernel)

theorem part1180 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, false), (6, true), (3, true), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (231/128))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1181 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (253/128))) (.leaf false (.secondMoment (501/256)))) (by decide +kernel)

theorem part1182 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, false), (4, false), (1, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (449/256))) (by decide +kernel)

theorem part1183 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, false), (4, false), (1, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (31/16))) (by decide +kernel)

theorem part1184 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, false), (4, false), (1, false), (4, true), (6, true), (5, false), (2, false)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.secondMoment (251/128))) (.leaf false (.secondMoment (499/256)))) (.leaf false (.grouped (1035/512) (33/32) (265/128)))) (by decide +kernel)

theorem part1185 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, false), (4, false), (1, false), (4, true), (6, true), (5, false), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (127/64))) (by decide +kernel)

theorem part1186 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, false), (4, false), (1, false), (4, true), (6, true), (5, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (249/128) (497/512) (1031/512))) (.leaf false (.grouped (505/256) (497/512) (2/1)))) (.leaf false (.secondMoment (245/128)))) (by decide +kernel)

theorem part1187 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, false), (4, false), (1, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (471/256))) (.leaf false (.secondMoment (465/256)))) (by decide +kernel)

theorem part1188 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, false), (4, false), (1, true), (4, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (503/256))) (by decide +kernel)

theorem part1189 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, false), (4, false), (1, true), (4, true), (5, false), (6, true), (2, false), (3, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (501/256))) (.split 0 (.leaf false (.grouped (257/128) (59/64) (1025/512))) (.leaf false (.grouped (1035/512) (59/64) (1021/512))))) (by decide +kernel)

theorem part1190 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, false), (4, false), (1, true), (4, true), (5, false), (6, true), (2, false), (3, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (249/128))) (.leaf false (.grouped (1013/512) (59/64) (1013/512)))) (by decide +kernel)

theorem part1191 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, false), (4, false), (1, true), (4, true), (5, false), (6, true), (2, false), (3, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.secondMoment (245/128))) (.leaf false (.grouped (497/256) (63/64) (1093/512)))) (.split 6 (.leaf false (.secondMoment (489/256))) (.split 0 (.leaf false (.secondMoment (121/64))) (.leaf false (.secondMoment (481/256)))))) (by decide +kernel)

theorem part1192 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, false), (4, false), (1, true), (4, true), (5, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (253/128))) (by decide +kernel)

theorem part1193 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, false), (4, false), (1, true), (4, true), (5, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (245/128))) (by decide +kernel)

theorem part1194 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, false), (4, false), (1, true), (4, true), (5, true), (6, true), (0, false)]) :=
  sound _ (.split 2 (.split 6 (.split 0 (.leaf false (.secondMoment (239/128))) (.leaf false (.secondMoment (239/128)))) (.leaf false (.grouped (257/128) (123/128) (1043/512)))) (.leaf false (.secondMoment (491/256)))) (by decide +kernel)

theorem part1195 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, false), (4, false), (1, true), (4, true), (5, true), (6, true), (0, true)]) :=
  sound _ (.split 2 (.split 2 (.leaf false (.grouped (513/256) (523/512) (1025/512))) (.leaf false (.secondMoment (241/128)))) (.leaf false (.firstMoment (1905/1024)))) (by decide +kernel)

theorem part1196 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, false), (4, true)]) :=
  sound _ (.split 2 (.split 5 (.split 0 (.leaf false (.grouped (1029/512) (63/64) (1023/512))) (.leaf false (.secondMoment (479/256)))) (.leaf false (.grouped (259/128) (139/128) (33/16)))) (.leaf false (.secondMoment (257/128)))) (by decide +kernel)

theorem part1197 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, true), (4, false), (4, false)]) :=
  sound _ (.leaf false (.secondMoment (29/16))) (by decide +kernel)

theorem part1198 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, true), (4, false), (4, true), (1, false)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.firstMoment (473/256))) (.split 0 (.leaf false (.grouped (1015/512) (539/512) (1039/512))) (.leaf false (.grouped (251/128) (491/512) (125/64))))) (.leaf false (.secondMoment (123/64)))) (by decide +kernel)

theorem part1199 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, true), (4, false), (4, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (495/256))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
