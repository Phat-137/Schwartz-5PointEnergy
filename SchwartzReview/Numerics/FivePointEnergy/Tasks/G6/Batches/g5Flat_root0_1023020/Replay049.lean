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

theorem part2158 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, false), (1, true), (2, true), (0, false), (4, true), (1, true), (3, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2159 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, false), (1, true), (2, true), (0, false), (4, true), (1, true), (3, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (537/256) (131/128) (251/128))) (.leaf false (.grouped (1087/512) (131/128) (997/512)))) (by decide +kernel)

theorem part2160 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, false), (1, true), (2, true), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (1105/512) (267/256) (123/64))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2161 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, true), (1, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2162 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2163 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, true), (1, true), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2164 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, true), (1, true), (6, true), (2, false), (6, true), (0, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (2/1) (169/128) (509/256))) (by decide +kernel)

theorem part2165 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, true), (1, true), (6, true), (2, false), (6, true), (0, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (2/1) (5/4) (1047/512))) (by decide +kernel)

theorem part2166 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, true), (1, true), (6, true), (2, false), (6, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (541/256) (625/512) (1005/512))) (by decide +kernel)

theorem part2167 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, true), (1, true), (6, true), (2, true), (0, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2168 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, true), (1, true), (6, true), (2, true), (0, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1017/512) (585/512) (525/256))) (.leaf false (.grouped (1063/512) (553/512) (253/128)))) (by decide +kernel)

theorem part2169 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, true), (1, true), (6, true), (2, true), (0, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2170 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, true), (1, true), (6, true), (2, true), (0, true), (4, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2171 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, false), (2, true), (3, true), (1, true), (6, true), (2, true), (0, true), (4, true), (1, true)]) :=
  sound _ (.leaf false (.grouped (263/128) (139/128) (2/1))) (by decide +kernel)

theorem part2172 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2173 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2174 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2175 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, false), (0, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (1149/512) (685/512) (959/512))) (by decide +kernel)

theorem part2176 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, false), (0, false), (2, true), (1, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (537/256) (683/512) (1029/512))) (.leaf false (.grouped (9/4) (619/512) (15/8)))) (by decide +kernel)

theorem part2177 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, false), (0, false), (2, true), (1, false), (4, true)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.grouped (17/8) (683/512) (955/512))) (.leaf false (.grouped (521/256) (683/512) (31/16)))) (.leaf false (.grouped (547/256) (683/512) (475/256)))) (by decide +kernel)

theorem part2178 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, false), (0, false), (2, true), (1, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (17/8) (673/512) (961/512))) (.split 0 (.leaf false (.grouped (1067/512) (673/512) (485/256))) (.leaf false (.grouped (1145/512) (609/512) (965/512))))) (by decide +kernel)

theorem part2179 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, false), (0, false), (2, true), (1, true), (4, true)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.grouped (17/8) (673/512) (239/128))) (.split 0 (.leaf false (.grouped (519/256) (705/512) (963/512))) (.leaf false (.grouped (1077/512) (673/512) (15/8))))) (.leaf false (.grouped (531/256) (705/512) (119/64)))) (by decide +kernel)

theorem part2180 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (1079/512) (89/64) (945/512))) (by decide +kernel)

theorem part2181 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1017/512) (733/512) (243/128))) (.leaf false (.grouped (1063/512) (685/512) (121/64)))) (by decide +kernel)

theorem part2182 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, false), (2, true), (1, false), (1, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (1051/512) (687/512) (973/512))) (by decide +kernel)

theorem part2183 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, false), (2, true), (1, false), (1, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1051/512) (687/512) (1031/512))) (.leaf false (.grouped (1065/512) (687/512) (481/256)))) (by decide +kernel)

theorem part2184 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, false), (2, true), (1, false), (1, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1049/512) (349/256) (517/256))) (.leaf false (.grouped (1063/512) (317/256) (965/512)))) (by decide +kernel)

theorem part2185 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, false), (2, true), (1, false), (1, true), (2, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (261/128) (661/512) (1041/512))) (.leaf false (.grouped (529/256) (597/512) (243/128)))) (by decide +kernel)

theorem part2186 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, false), (2, true), (1, false), (1, true), (2, true), (4, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1059/512) (661/512) (1029/512))) (.leaf false (.grouped (1073/512) (597/512) (15/8)))) (by decide +kernel)

theorem part2187 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, false), (2, true), (1, false), (1, true), (2, true), (4, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (257/128) (709/512) (1019/512))) (.leaf false (.grouped (529/256) (661/512) (483/256)))) (by decide +kernel)

theorem part2188 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, false), (2, true), (1, true), (4, false)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (253/128) (181/128) (979/512))) (.split 3 (.split 0 (.leaf false (.grouped (1017/512) (343/256) (977/512))) (.leaf false (.grouped (33/16) (295/256) (487/256)))) (.split 1 (.leaf false (.grouped (1005/512) (703/512) (507/256))) (.split 5 (.leaf false (.grouped (1005/512) (705/512) (999/512))) (.split 0 (.leaf false (.grouped (1001/512) (343/256) (983/512))) (.leaf false (.grouped (65/32) (295/256) (245/128)))))))) (.split 0 (.leaf false (.grouped (511/256) (705/512) (487/256))) (.leaf false (.grouped (1061/512) (673/512) (971/512))))) (by decide +kernel)

theorem part2189 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, false), (2, true), (1, true), (4, true), (3, false), (4, false)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (35/16) (157/128) (973/512))) (.split 0 (.split 0 (.leaf false (.grouped (1051/512) (351/256) (487/256))) (.leaf false (.grouped (527/256) (327/256) (243/128)))) (.leaf false (.grouped (265/128) (327/256) (969/512))))) (.leaf false (.grouped (535/256) (673/512) (483/256)))) (by decide +kernel)

theorem part2190 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, false), (2, true), (1, true), (4, true), (3, false), (4, true)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (1061/512) (157/128) (121/64))) (.split 0 (.split 5 (.split 0 (.leaf false (.grouped (33/16) (699/512) (121/64))) (.leaf false (.grouped (265/128) (651/512) (483/256)))) (.leaf false (.grouped (529/256) (43/32) (121/64)))) (.leaf false (.grouped (1065/512) (343/256) (241/128))))) (.leaf false (.grouped (1075/512) (673/512) (15/8)))) (by decide +kernel)

theorem part2191 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, false), (2, true), (1, true), (4, true), (3, true), (2, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (1009/512) (181/128) (61/32))) (.leaf false (.grouped (131/64) (157/128) (973/512)))) (.leaf false (.grouped (529/256) (157/128) (969/512)))) (by decide +kernel)

theorem part2192 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, false), (2, true), (1, true), (4, true), (3, true), (2, true), (4, false)]) :=
  sound _ (.split 0 (.split 5 (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (503/256) (43/32) (245/128))) (.leaf false (.grouped (261/128) (37/32) (977/512))))) (.split 0 (.split 3 (.leaf false (.grouped (1041/512) (41/32) (489/256))) (.leaf false (.grouped (493/256) (11/8) (981/512)))) (.leaf false (.grouped (253/128) (43/32) (61/32))))) (.leaf false (.grouped (511/256) (343/256) (485/256)))) (by decide +kernel)

theorem part2193 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, false), (2, true), (1, true), (4, true), (3, true), (2, true), (4, true), (5, false)]) :=
  sound _ (.split 0 (.split 6 (.leaf false (.exclude 5)) (.split 3 (.leaf false (.grouped (509/256) (43/32) (971/512))) (.leaf false (.grouped (1011/512) (11/8) (487/256))))) (.leaf false (.grouped (265/128) (651/512) (965/512)))) (by decide +kernel)

theorem part2194 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, false), (2, true), (1, true), (4, true), (3, true), (2, true), (4, true), (5, true)]) :=
  sound _ (.split 0 (.split 1 (.split 0 (.split 0 (.leaf false (.grouped (1041/512) (705/512) (975/512))) (.leaf false (.grouped (1045/512) (657/512) (487/256)))) (.leaf false (.grouped (525/256) (657/512) (971/512)))) (.split 0 (.split 3 (.leaf false (.grouped (1047/512) (327/256) (973/512))) (.leaf false (.grouped (1039/512) (351/256) (61/32)))) (.leaf false (.grouped (509/256) (343/256) (485/256))))) (.leaf false (.grouped (257/128) (11/8) (965/512)))) (by decide +kernel)

theorem part2195 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, true), (2, false)]) :=
  sound _ (.leaf false (.secondMoment (235/128))) (by decide +kernel)

theorem part2196 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, true), (2, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (269/128) (683/512) (1021/512))) (.leaf false (.grouped (1089/512) (619/512) (119/64)))) (by decide +kernel)

theorem part2197 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, true), (2, true), (1, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (1045/512) (673/512) (481/256))) (by decide +kernel)

theorem part2198 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (3, true), (0, true), (2, true), (1, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (523/256) (705/512) (957/512))) (.leaf false (.grouped (1091/512) (609/512) (951/512)))) (by decide +kernel)

theorem part2199 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, true), (0, false), (3, true), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2200 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, true), (0, false), (3, true), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2201 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, true), (0, false), (3, true), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2202 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, false), (6, true), (5, false), (1, true), (2, true), (0, false), (3, true), (6, false), (2, true), (2, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.split 3 (.leaf false (.secondMoment (471/256))) (.split 0 (.leaf false (.secondMoment (475/256))) (.leaf false (.secondMoment (473/256))))) (.leaf false (.secondMoment (235/128)))))) (by decide +kernel)

theorem part2203 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2204 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2205 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2206 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2207 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2208 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1099/512) (685/512) (473/256))) (.split 0 (.split 1 (.leaf false (.grouped (1009/512) (89/64) (983/512))) (.leaf false (.grouped (1033/512) (89/64) (497/256)))) (.leaf false (.grouped (1079/512) (685/512) (477/256))))) (by decide +kernel)

theorem part2209 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, false), (1, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1093/512) (687/512) (1007/512))) (.leaf false (.grouped (553/256) (623/512) (469/256)))) (by decide +kernel)

theorem part2210 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, false), (1, false), (1, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1093/512) (349/256) (947/512))) (.leaf false (.grouped (585/256) (317/256) (471/256)))) (by decide +kernel)

theorem part2211 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, false), (1, false), (1, true), (2, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf true (.grouped (1039/512) (677/512) (497/256))) (.leaf false (.grouped (137/64) (661/512) (503/256)))) (.leaf false (.grouped (553/256) (661/512) (937/512)))) (by decide +kernel)

theorem part2212 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, false), (1, true), (4, false)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.grouped (145/64) (609/512) (949/512))) (.split 0 (.leaf false (.grouped (1047/512) (705/512) (239/128))) (.leaf false (.grouped (543/256) (673/512) (953/512))))) (.leaf false (.grouped (551/256) (673/512) (945/512)))) (by decide +kernel)

theorem part2213 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, false), (1, true), (4, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf true (.grouped (1087/512) (705/512) (949/512))) (.leaf false (.grouped (275/128) (705/512) (943/512)))) (.leaf false (.grouped (555/256) (673/512) (469/256)))) (by decide +kernel)

theorem part2214 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2215 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, true), (5, false), (6, true), (3, false), (1, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (259/128) (179/128) (959/512))) (.leaf false (.grouped (573/256) (155/128) (477/256)))) (.leaf false (.grouped (1083/512) (179/128) (931/512)))) (by decide +kernel)

theorem part2216 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, true), (5, false), (6, true), (3, false), (1, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (259/128) (353/256) (961/512))) (.leaf false (.secondMoment (109/64)))) (.leaf false (.grouped (1083/512) (337/256) (475/256)))) (by decide +kernel)

theorem part2217 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, true), (5, false), (6, true), (3, true), (4, false)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.grouped (1009/512) (729/512) (931/512))) (.split 0 (.leaf false (.grouped (1015/512) (713/512) (117/64))) (.leaf false (.grouped (527/256) (681/512) (483/256))))) (.leaf false (.grouped (1067/512) (681/512) (479/256)))) (by decide +kernel)

theorem part2218 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, true), (5, false), (6, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1015/512) (729/512) (231/128))) (.leaf false (.firstMoment (1631/1024)))) (by decide +kernel)

theorem part2219 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, true), (5, true), (1, false), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (67/32) (707/512) (1019/512))) (.split 0 (.leaf false (.grouped (1065/512) (671/512) (255/128))) (.leaf false (.grouped (1079/512) (607/512) (951/512))))) (by decide +kernel)

theorem part2220 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, true), (5, true), (1, false), (1, true), (2, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (531/256) (699/512) (961/512))) (.leaf false (.grouped (1069/512) (635/512) (959/512)))) (.leaf false (.grouped (1079/512) (635/512) (955/512)))) (by decide +kernel)

theorem part2221 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, true), (5, true), (1, false), (1, true), (2, true), (4, false)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.grouped (267/128) (599/512) (15/8))) (.leaf false (.grouped (511/256) (695/512) (515/256)))) (.leaf false (.grouped (537/256) (663/512) (239/128)))) (by decide +kernel)

theorem part2222 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, true), (5, true), (1, false), (1, true), (2, true), (4, true)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.grouped (269/128) (663/512) (953/512))) (.split 0 (.leaf false (.grouped (1059/512) (663/512) (2/1))) (.leaf false (.grouped (533/256) (599/512) (479/256))))) (.leaf false (.grouped (1083/512) (663/512) (1013/512)))) (by decide +kernel)

theorem part2223 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, true), (5, true), (1, true), (4, false), (0, false), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (283/128) (629/512) (963/512))) (.leaf false (.grouped (527/256) (693/512) (121/64)))) (by decide +kernel)

theorem part2224 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, true), (5, true), (1, true), (4, false), (0, false), (2, true), (1, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.grouped (1065/512) (657/512) (963/512))) (.leaf false (.grouped (67/32) (593/512) (15/8)))) (.split 0 (.split 1 (.leaf false (.grouped (525/256) (329/256) (129/64))) (.leaf false (.grouped (525/256) (655/512) (1033/512)))) (.leaf false (.grouped (1009/512) (705/512) (997/512))))) (by decide +kernel)

theorem part2225 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, true), (5, true), (1, true), (4, false), (0, false), (2, true), (1, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (267/128) (327/256) (15/8))) (.split 0 (.leaf false (.grouped (509/256) (343/256) (125/64))) (.leaf false (.grouped (1057/512) (327/256) (965/512))))) (by decide +kernel)

theorem part2226 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, true), (5, true), (1, true), (4, false), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (541/256) (337/256) (239/128))) (.split 0 (.leaf false (.grouped (129/64) (353/256) (963/512))) (.leaf false (.grouped (1071/512) (337/256) (15/8))))) (by decide +kernel)

theorem part2227 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, true), (5, true), (1, true), (4, true), (3, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (1073/512) (353/256) (957/512))) (.leaf false (.grouped (135/64) (337/256) (477/256)))) (.leaf false (.grouped (545/256) (337/256) (475/256)))) (by decide +kernel)

theorem part2228 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, false), (2, true), (3, true), (5, true), (1, true), (4, true), (3, true)]) :=
  sound _ (.split 0 (.split 5 (.split 0 (.leaf false (.grouped (1011/512) (45/32) (465/256))) (.leaf false (.secondMoment (13/8)))) (.leaf false (.grouped (1015/512) (181/128) (929/512)))) (.split 0 (.leaf false (.grouped (1041/512) (353/256) (239/128))) (.leaf false (.grouped (1079/512) (305/256) (953/512))))) (by decide +kernel)

theorem part2229 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, true), (3, false)]) :=
  sound _ (.split 4 (.split 3 (.leaf true (.secondMoment (431/256))) (.split 5 (.leaf false (.secondMoment (417/256))) (.split 0 (.leaf false (.grouped (1099/512) (713/512) (879/512))) (.leaf false (.firstMoment (49/32)))))) (.leaf true (.grouped (1123/512) (89/64) (925/512)))) (by decide +kernel)

theorem part2230 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, true), (3, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 4 (.split 3 (.leaf false (.secondMoment (209/128))) (.leaf false (.secondMoment (209/128)))) (.leaf false (.firstMoment (1545/1024))))) (by decide +kernel)

theorem part2231 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, true), (3, true), (5, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 4 (.split 3 (.leaf false (.secondMoment (205/128))) (.leaf false (.grouped (1047/512) (187/128) (853/512)))) (.leaf false (.grouped (1065/512) (187/128) (421/256))))) (by decide +kernel)

theorem part2232 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, true), (3, true), (5, true), (5, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (1091/512) (47/32) (883/512))) (by decide +kernel)

theorem part2233 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, false), (4, true), (3, true), (5, true), (5, true), (2, true)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.grouped (1059/512) (715/512) (219/128))) (.split 0 (.leaf false (.grouped (1027/512) (731/512) (441/256))) (.leaf false (.firstMoment (3/2))))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (405/256))))) (by decide +kernel)

theorem part2234 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, true), (4, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1119/512) (89/64) (935/512))) (.leaf false (.secondMoment (111/64)))) (by decide +kernel)

theorem part2235 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, true), (4, false), (3, true), (2, false)]) :=
  sound _ (.leaf false (.secondMoment (467/256))) (by decide +kernel)

theorem part2236 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, true), (4, false), (3, true), (2, true), (1, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (265/128) (711/512) (471/256))) (.leaf false (.secondMoment (109/64)))) (by decide +kernel)

theorem part2237 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, true), (4, false), (3, true), (2, true), (1, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (265/128) (685/512) (977/512))) (.leaf false (.grouped (69/32) (621/512) (235/128)))) (by decide +kernel)

theorem part2238 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, true), (4, false), (3, true), (2, true), (1, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1055/512) (705/512) (475/256))) (.leaf false (.grouped (275/128) (609/512) (945/512)))) (by decide +kernel)

theorem part2239 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, true), (4, false), (3, true), (2, true), (1, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (131/64) (705/512) (959/512))) (.leaf false (.grouped (1109/512) (609/512) (469/256)))) (by decide +kernel)

theorem part2240 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, true), (4, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (71/32) (89/64) (115/64))) (.leaf false (.secondMoment (27/16)))) (by decide +kernel)

theorem part2241 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, false), (6, true), (6, true), (6, true), (6, true), (0, true), (4, true), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.grouped (1069/512) (181/128) (223/128))) (.split 4 (.split 0 (.leaf false (.grouped (529/256) (729/512) (445/256))) (.leaf false (.firstMoment (1555/1024)))) (.leaf false (.grouped (1091/512) (745/512) (431/256))))) (by decide +kernel)

theorem part2242 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, false), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (469/256)))))) (by decide +kernel)

theorem part2243 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, false), (5, false), (4, false), (0, false)]) :=
  sound _ (.split 4 (.split 5 (.leaf true (.firstMoment (3/2))) (.split 2 (.split 4 (.split 2 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2244 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, false), (5, false), (4, false), (0, true)]) :=
  sound _ (.split 4 (.split 5 (.leaf true (.firstMoment (3/2))) (.split 2 (.split 3 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2245 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, false), (5, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2246 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, false), (5, true), (4, false), (0, false), (5, false)]) :=
  sound _ (.split 4 (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf true (.firstMoment (3/2))) (.split 6 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2247 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, false), (5, true), (4, false), (0, false), (5, true), (2, false), (1, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2248 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, false), (5, true), (4, false), (0, false), (5, true), (2, false), (1, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2249 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, false), (5, true), (4, false), (0, false), (5, true), (2, true)]) :=
  sound _ (.split 4 (.split 4 (.split 1 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.secondMoment (393/256)))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
