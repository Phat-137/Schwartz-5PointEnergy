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

theorem part1200 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, true), (4, false), (4, true), (1, true), (6, true), (5, false)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.secondMoment (123/64))) (.leaf false (.secondMoment (491/256)))) (.leaf false (.secondMoment (487/256)))) (by decide +kernel)

theorem part1201 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, true), (4, false), (4, true), (1, true), (6, true), (5, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (1047/512) (261/256) (131/64))) (.leaf false (.secondMoment (473/256)))) (.leaf false (.secondMoment (491/256)))) (by decide +kernel)

theorem part1202 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, false), (0, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (237/128))) (.split 0 (.leaf false (.grouped (2/1) (247/256) (1013/512))) (.leaf false (.secondMoment (59/32))))) (by decide +kernel)

theorem part1203 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, false), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (499/256))) (by decide +kernel)

theorem part1204 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, true), (4, false), (3, false), (2, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (479/256))) (.leaf false (.firstMoment (1789/1024)))) (by decide +kernel)

theorem part1205 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, true), (4, false), (3, false), (2, false), (4, true), (0, false), (1, false), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (243/128))) (.leaf false (.secondMoment (31/16)))) (by decide +kernel)

theorem part1206 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, true), (4, false), (3, false), (2, false), (4, true), (0, false), (1, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (119/64))) (.split 2 (.leaf false (.grouped (1025/512) (529/512) (1091/512))) (.leaf false (.firstMoment (889/512))))) (by decide +kernel)

theorem part1207 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, true), (4, false), (3, false), (2, false), (4, true), (0, false), (1, true), (4, false)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.secondMoment (515/256))) (.split 0 (.leaf false (.grouped (523/256) (125/128) (1121/512))) (.leaf false (.grouped (241/128) (117/128) (1081/512))))) (.leaf false (.firstMoment (961/512)))) (by decide +kernel)

theorem part1208 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, true), (4, false), (3, false), (2, false), (4, true), (0, false), (1, true), (4, true), (5, false)]) :=
  sound _ (.leaf false (.secondMoment (237/128))) (by decide +kernel)

theorem part1209 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, true), (4, false), (3, false), (2, false), (4, true), (0, false), (1, true), (4, true), (5, true)]) :=
  sound _ (.split 2 (.split 4 (.split 0 (.leaf false (.grouped (977/512) (237/256) (1079/512))) (.leaf false (.grouped (495/256) (237/256) (1071/512)))) (.leaf false (.grouped (1051/512) (131/128) (1099/512)))) (.leaf false (.secondMoment (513/256)))) (by decide +kernel)

theorem part1210 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, true), (4, false), (3, false), (2, false), (4, true), (0, true), (1, false)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (483/256))) (.split 5 (.leaf false (.firstMoment (1731/1024))) (.split 0 (.leaf false (.grouped (981/512) (235/256) (1049/512))) (.leaf false (.secondMoment (119/64)))))) (by decide +kernel)

theorem part1211 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, true), (4, false), (3, false), (2, false), (4, true), (0, true), (1, true)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.firstMoment (1949/1024))) (.split 4 (.leaf false (.grouped (1015/512) (117/128) (1067/512))) (.split 5 (.leaf false (.firstMoment (879/512))) (.split 0 (.leaf false (.grouped (981/512) (253/256) (543/256))) (.leaf false (.secondMoment (237/128))))))) (.leaf false (.secondMoment (125/64)))) (by decide +kernel)

theorem part1212 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, true), (4, false), (3, false), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (487/256))) (by decide +kernel)

theorem part1213 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, true), (4, false), (3, true), (2, false), (4, false)]) :=
  sound _ (.leaf false (.secondMoment (491/256))) (by decide +kernel)

theorem part1214 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, true), (4, false), (3, true), (2, false), (4, true), (4, false), (0, false)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.secondMoment (525/256))) (.split 0 (.leaf false (.grouped (499/256) (535/512) (567/256))) (.leaf false (.grouped (239/128) (479/512) (1103/512))))) (.leaf false (.secondMoment (513/256)))) (by decide +kernel)

theorem part1215 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, true), (4, false), (3, true), (2, false), (4, true), (4, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (255/128))) (.leaf false (.secondMoment (253/128)))) (by decide +kernel)

theorem part1216 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, true), (4, false), (3, true), (2, false), (4, true), (4, true), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1217 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, true), (4, false), (3, true), (2, false), (4, true), (4, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (481/256))) (.leaf false (.secondMoment (237/128)))) (by decide +kernel)

theorem part1218 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, true), (4, false), (3, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (125/64))) (by decide +kernel)

theorem part1219 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, true), (1, true), (6, true), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (799/512))) (.split 0 (.leaf false (.secondMoment (437/256))) (.leaf false (.firstMoment (1537/1024))))) (by decide +kernel)

theorem part1220 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, false)]) :=
  sound _ (.split 2 (.split 2 (.split 6 (.leaf false (.secondMoment (501/256))) (.split 4 (.split 3 (.split 5 (.leaf false (.secondMoment (501/256))) (.split 0 (.leaf false (.firstMoment (1855/1024))) (.leaf false (.secondMoment (477/256))))) (.split 0 (.leaf false (.secondMoment (261/128))) (.leaf false (.secondMoment (259/128))))) (.leaf false (.empty)))) (.leaf false (.secondMoment (509/256)))) (.leaf false (.firstMoment (1903/1024)))) (by decide +kernel)

theorem part1221 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, false), (1, true), (4, false), (2, false), (6, false)]) :=
  sound _ (.split 0 (.split 2 (.split 6 (.leaf false (.secondMoment (501/256))) (.split 3 (.split 2 (.split 6 (.leaf false (.secondMoment (499/256))) (.split 0 (.split 5 (.leaf false (.secondMoment (497/256))) (.leaf false (.secondMoment (485/256)))) (.split 1 (.leaf false (.secondMoment (501/256))) (.leaf false (.secondMoment (247/128)))))) (.leaf false (.secondMoment (499/256)))) (.split 0 (.leaf false (.secondMoment (253/128))) (.leaf false (.secondMoment (501/256)))))) (.leaf false (.secondMoment (251/128)))) (.split 2 (.split 6 (.leaf false (.secondMoment (247/128))) (.split 3 (.split 0 (.split 0 (.leaf false (.secondMoment (491/256))) (.leaf false (.secondMoment (489/256)))) (.leaf false (.secondMoment (487/256)))) (.split 0 (.leaf false (.secondMoment (249/128))) (.leaf false (.secondMoment (495/256)))))) (.leaf false (.secondMoment (31/16))))) (by decide +kernel)

theorem part1222 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, false), (1, true), (4, false), (2, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1955/1024))) (by decide +kernel)

theorem part1223 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, false), (1, true), (4, false), (2, true), (6, true)]) :=
  sound _ (.split 0 (.split 6 (.leaf false (.secondMoment (251/128))) (.split 2 (.split 3 (.split 6 (.leaf false (.secondMoment (499/256))) (.split 2 (.split 4 (.split 0 (.leaf false (.secondMoment (499/256))) (.leaf false (.secondMoment (31/16)))) (.split 0 (.leaf false (.secondMoment (249/128))) (.leaf false (.secondMoment (31/16))))) (.leaf false (.secondMoment (125/64))))) (.split 0 (.leaf false (.secondMoment (253/128))) (.leaf false (.secondMoment (251/128))))) (.leaf false (.secondMoment (251/128))))) (.split 6 (.leaf false (.secondMoment (497/256))) (.split 2 (.split 3 (.split 4 (.leaf false (.secondMoment (123/64))) (.split 0 (.leaf false (.secondMoment (123/64))) (.leaf false (.secondMoment (245/128))))) (.split 0 (.leaf false (.secondMoment (499/256))) (.leaf false (.secondMoment (497/256))))) (.leaf false (.secondMoment (497/256)))))) (by decide +kernel)

theorem part1224 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, false), (4, false), (1, false), (0, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (133/64))) (by decide +kernel)

theorem part1225 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, false), (4, false), (1, false), (0, false), (6, true)]) :=
  sound _ (.split 2 (.split 4 (.leaf false (.secondMoment (499/256))) (.split 1 (.split 0 (.leaf false (.grouped (929/512) (433/512) (145/64))) (.leaf false (.secondMoment (255/128)))) (.split 6 (.leaf false (.secondMoment (525/256))) (.split 0 (.leaf false (.grouped (961/512) (469/512) (569/256))) (.leaf false (.grouped (61/32) (437/512) (145/64))))))) (.leaf false (.secondMoment (525/256)))) (by decide +kernel)

theorem part1226 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, false), (4, false), (1, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (531/256))) (.split 4 (.leaf false (.secondMoment (123/64))) (.split 1 (.leaf false (.secondMoment (125/64))) (.split 3 (.split 4 (.leaf false (.secondMoment (489/256))) (.split 0 (.leaf false (.secondMoment (495/256))) (.leaf false (.secondMoment (245/128))))) (.leaf false (.secondMoment (505/256))))))) (by decide +kernel)

theorem part1227 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, false), (4, false), (1, true), (0, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (65/32))) (by decide +kernel)

theorem part1228 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, false), (4, false), (1, true), (0, false), (6, true)]) :=
  sound _ (.split 2 (.split 3 (.split 4 (.split 6 (.leaf false (.secondMoment (519/256))) (.split 2 (.split 0 (.leaf false (.grouped (109/64) (379/512) (1111/512))) (.leaf false (.grouped (887/512) (379/512) (1101/512)))) (.leaf false (.secondMoment (515/256))))) (.split 4 (.split 5 (.leaf false (.secondMoment (61/32))) (.split 6 (.leaf false (.secondMoment (499/256))) (.split 2 (.split 1 (.leaf false (.grouped (887/512) (191/256) (1101/512))) (.split 0 (.leaf false (.secondMoment (491/256))) (.leaf false (.grouped (895/512) (377/512) (1101/512))))) (.leaf false (.secondMoment (125/64)))))) (.split 5 (.leaf false (.secondMoment (237/128))) (.split 6 (.leaf false (.secondMoment (485/256))) (.split 5 (.leaf false (.secondMoment (231/128))) (.split 0 (.leaf false (.firstMoment (443/256))) (.leaf false (.firstMoment (1757/1024))))))))) (.split 4 (.leaf false (.secondMoment (257/128))) (.split 4 (.leaf false (.secondMoment (63/32))) (.split 0 (.leaf false (.secondMoment (247/128))) (.leaf false (.secondMoment (245/128))))))) (.leaf false (.secondMoment (65/32)))) (by decide +kernel)

theorem part1229 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, false), (4, false), (1, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (129/64))) (by decide +kernel)

theorem part1230 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, false), (4, false), (1, true), (0, true), (6, true)]) :=
  sound _ (.split 2 (.split 3 (.split 4 (.split 1 (.leaf false (.secondMoment (499/256))) (.split 0 (.split 0 (.leaf false (.secondMoment (505/256))) (.leaf false (.secondMoment (503/256)))) (.leaf false (.secondMoment (125/64))))) (.split 4 (.split 6 (.leaf false (.secondMoment (501/256))) (.split 2 (.split 1 (.leaf false (.grouped (981/512) (381/512) (1079/512))) (.split 0 (.leaf false (.grouped (487/256) (47/64) (17/8))) (.leaf false (.secondMoment (495/256))))) (.leaf false (.secondMoment (63/32))))) (.split 6 (.leaf false (.secondMoment (489/256))) (.split 5 (.leaf false (.firstMoment (1791/1024))) (.split 0 (.leaf false (.secondMoment (463/256))) (.leaf false (.secondMoment (115/64)))))))) (.split 4 (.leaf false (.secondMoment (253/128))) (.split 4 (.leaf false (.secondMoment (123/64))) (.leaf false (.secondMoment (121/64)))))) (.leaf false (.secondMoment (259/128)))) (by decide +kernel)

theorem part1231 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, false), (4, true), (4, false), (6, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (251/128))) (.split 2 (.split 5 (.leaf false (.secondMoment (235/128))) (.split 0 (.split 4 (.leaf false (.secondMoment (477/256))) (.leaf false (.secondMoment (29/16)))) (.split 4 (.leaf false (.secondMoment (471/256))) (.leaf false (.secondMoment (229/128)))))) (.leaf false (.secondMoment (511/256))))) (by decide +kernel)

theorem part1232 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, false), (4, true), (4, false), (6, true), (6, false), (4, false)]) :=
  sound _ (.split 3 (.split 2 (.split 5 (.leaf false (.firstMoment (55/32))) (.split 5 (.leaf false (.secondMoment (457/256))) (.split 0 (.leaf false (.secondMoment (453/256))) (.leaf false (.secondMoment (447/256)))))) (.leaf false (.secondMoment (505/256)))) (.leaf false (.secondMoment (479/256)))) (by decide +kernel)

theorem part1233 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, false), (4, true), (4, false), (6, true), (6, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (1689/1024))) (.split 5 (.leaf false (.secondMoment (221/128))) (.split 0 (.leaf false (.firstMoment (1665/1024))) (.leaf false (.firstMoment (413/256)))))) (by decide +kernel)

theorem part1234 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, false), (4, true), (4, false), (6, true), (6, true), (4, false), (1, false)]) :=
  sound _ (.split 3 (.split 5 (.leaf false (.firstMoment (1575/1024))) (.split 0 (.split 0 (.leaf false (.secondMoment (219/128))) (.leaf false (.firstMoment (1581/1024)))) (.leaf false (.secondMoment (221/128))))) (.leaf false (.secondMoment (481/256)))) (by decide +kernel)

theorem part1235 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, false), (4, true), (4, false), (6, true), (6, true), (4, false), (1, true)]) :=
  sound _ (.split 3 (.split 5 (.leaf false (.firstMoment (869/512))) (.split 0 (.split 0 (.leaf false (.secondMoment (455/256))) (.leaf false (.secondMoment (113/64)))) (.leaf false (.secondMoment (451/256))))) (.leaf false (.secondMoment (119/64)))) (by decide +kernel)

theorem part1236 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, false), (4, true), (4, false), (6, true), (6, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (1637/1024))) (.split 5 (.leaf false (.secondMoment (107/64))) (.split 0 (.leaf false (.firstMoment (1615/1024))) (.leaf false (.firstMoment (801/512)))))) (by decide +kernel)

theorem part1237 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, false), (4, true), (4, true), (4, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (1629/1024))) (by decide +kernel)

theorem part1238 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, false), (4, true), (4, true), (4, false), (5, true)]) :=
  sound _ (.split 3 (.split 2 (.split 6 (.leaf false (.firstMoment (1733/1024))) (.split 6 (.split 0 (.leaf false (.secondMoment (219/128))) (.leaf false (.firstMoment (1673/1024)))) (.split 0 (.leaf false (.firstMoment (1635/1024))) (.leaf false (.firstMoment (1623/1024)))))) (.leaf false (.secondMoment (467/256)))) (.leaf false (.secondMoment (433/256)))) (by decide +kernel)

theorem part1239 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, false), (4, true), (4, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (437/256))) (.leaf false (.firstMoment (1635/1024)))) (by decide +kernel)

theorem part1240 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, true), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (521/256))) (.split 2 (.split 4 (.split 0 (.leaf false (.secondMoment (507/256))) (.leaf false (.secondMoment (495/256)))) (.split 3 (.split 1 (.leaf false (.secondMoment (499/256))) (.leaf false (.secondMoment (249/128)))) (.leaf false (.secondMoment (491/256))))) (.leaf false (.secondMoment (263/128))))) (by decide +kernel)

theorem part1241 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, true), (4, true), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (487/256))) (.split 4 (.leaf false (.secondMoment (469/256))) (.leaf false (.secondMoment (57/32))))) (by decide +kernel)

theorem part1242 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, false), (3, true), (3, true), (4, true), (4, true)]) :=
  sound _ (.leaf false (.secondMoment (219/128))) (by decide +kernel)

theorem part1243 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, true), (3, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (1917/1024))) (.split 4 (.leaf false (.secondMoment (251/128))) (.split 1 (.leaf false (.secondMoment (129/64))) (.leaf false (.secondMoment (495/256)))))) (by decide +kernel)

theorem part1244 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, false), (2, true), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (131/64))) (.split 4 (.split 0 (.leaf false (.secondMoment (517/256))) (.leaf false (.secondMoment (513/256)))) (.leaf false (.secondMoment (247/128))))) (by decide +kernel)

theorem part1245 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, true), (3, false), (2, false), (3, false)]) :=
  sound _ (.split 3 (.split 5 (.leaf false (.firstMoment (391/256))) (.leaf true (.firstMoment (1541/1024)))) (.split 5 (.leaf false (.firstMoment (785/512))) (.split 0 (.leaf false (.firstMoment (1567/1024))) (.leaf false (.firstMoment (1545/1024)))))) (by decide +kernel)

theorem part1246 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, true), (3, false), (2, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (443/256))) (.leaf false (.firstMoment (1635/1024)))) (by decide +kernel)

theorem part1247 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, true), (3, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (969/512))) (by decide +kernel)

theorem part1248 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, false), (4, true), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (789/512))) (by decide +kernel)

theorem part1249 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, false), (2, false), (4, true), (3, false)]) :=
  sound _ (.split 5 (.split 3 (.leaf true (.firstMoment (771/512))) (.leaf false (.secondMoment (105/64)))) (.leaf false (.secondMoment (429/256)))) (by decide +kernel)

theorem part1250 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, false), (2, false), (4, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (207/128)))) (by decide +kernel)

theorem part1251 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, false), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (479/256))) (.split 4 (.split 5 (.split 4 (.leaf false (.secondMoment (479/256))) (.split 3 (.leaf false (.secondMoment (241/128))) (.leaf false (.secondMoment (61/32))))) (.leaf false (.secondMoment (225/128)))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part1252 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, false), (2, false), (4, true)]) :=
  sound _ (.split 2 (.split 3 (.split 5 (.split 0 (.leaf false (.secondMoment (205/128))) (.leaf false (.secondMoment (407/256)))) (.leaf false (.firstMoment (3/2)))) (.split 5 (.leaf false (.secondMoment (415/256))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1253 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, false), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (1857/1024))) (.split 1 (.leaf false (.secondMoment (489/256))) (.leaf false (.secondMoment (233/128))))) (by decide +kernel)

theorem part1254 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (2, false), (6, false), (3, false)]) :=
  sound _ (.split 5 (.split 4 (.leaf false (.secondMoment (61/32))) (.split 6 (.leaf false (.secondMoment (243/128))) (.split 5 (.split 0 (.leaf false (.secondMoment (451/256))) (.leaf false (.secondMoment (7/4)))) (.leaf false (.secondMoment (113/64)))))) (.leaf false (.secondMoment (455/256)))) (by decide +kernel)

theorem part1255 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (2, false), (6, false), (3, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.secondMoment (489/256))) (.leaf false (.secondMoment (487/256)))) (.leaf false (.secondMoment (471/256)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
