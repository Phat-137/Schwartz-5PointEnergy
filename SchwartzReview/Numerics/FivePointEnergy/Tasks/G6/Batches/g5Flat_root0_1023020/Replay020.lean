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

theorem part1232 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1233 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, true), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.grouped (1037/512) (537/512) (511/256))))) (by decide +kernel)

theorem part1234 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, true), (1, false)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1235 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, true), (1, true), (2, false), (0, false), (4, false), (5, false), (4, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (1005/512) (319/256) (507/256))) (by decide +kernel)

theorem part1236 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, true), (1, true), (2, false), (0, false), (4, false), (5, false), (4, false), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (989/512) (655/512) (511/256))))) (by decide +kernel)

theorem part1237 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, true), (1, true), (2, false), (0, false), (4, false), (5, false), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1039/512) (305/256) (507/256))) (.split 2 (.leaf true (.grouped (257/128) (613/512) (1023/512))) (.leaf true (.grouped (257/128) (9/8) (511/256))))) (by decide +kernel)

theorem part1238 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, true), (1, true), (2, false), (0, false), (4, false), (5, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1239 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, true), (1, true), (2, false), (0, false), (4, true), (2, false)]) :=
  sound _ (.leaf true (.grouped (1031/512) (169/128) (247/128))) (by decide +kernel)

theorem part1240 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, true), (1, true), (2, false), (0, false), (4, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1107/512) (537/512) (949/512))) (.leaf true (.grouped (1031/512) (73/64) (1021/512)))) (by decide +kernel)

theorem part1241 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, true), (1, true), (2, false), (0, true), (4, false), (5, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1242 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, true), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1243 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, true), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (6, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (259/128) (307/256) (511/256))) (.leaf true (.grouped (1009/512) (323/256) (1019/512)))) (by decide +kernel)

theorem part1244 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, true), (1, true), (2, false), (0, true), (4, false), (5, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1245 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, true), (1, true), (2, false), (0, true), (4, true), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1117/512) (571/512) (945/512))) (.leaf true (.grouped (521/256) (155/128) (127/64)))) (by decide +kernel)

theorem part1246 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, true), (1, true), (2, false), (0, true), (4, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1117/512) (537/512) (943/512))) (.leaf true (.grouped (505/256) (77/64) (1015/512)))) (by decide +kernel)

theorem part1247 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, true), (1, true), (2, true), (0, false)]) :=
  sound _ (.split 1 (.leaf true (.firstMoment (3/2))) (.split 2 (.split 4 (.split 2 (.leaf true (.grouped (1029/512) (145/128) (255/128))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.grouped (1031/512) (547/512) (1021/512)))) (.leaf true (.secondMoment (13/8))))) (by decide +kernel)

theorem part1248 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, true), (1, true), (2, true), (0, true), (1, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1249 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, true), (1, true), (2, true), (0, true), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.grouped (519/256) (537/512) (1019/512))) (.leaf true (.grouped (261/128) (537/512) (1015/512)))))) (by decide +kernel)

theorem part1250 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, true), (5, false), (1, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1251 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, true), (5, false), (1, true), (2, false), (2, false)]) :=
  sound _ (.leaf true (.grouped (495/256) (689/512) (995/512))) (by decide +kernel)

theorem part1252 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, true), (5, false), (1, true), (2, false), (2, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.grouped (1049/512) (299/256) (505/256)))) (by decide +kernel)

theorem part1253 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, true), (5, false), (1, true), (2, true), (4, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.grouped (131/64) (281/256) (1011/512)))) (.leaf true (.grouped (1045/512) (263/256) (253/128)))) (by decide +kernel)

theorem part1254 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, true), (5, false), (1, true), (2, true), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1255 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, true), (5, true)]) :=
  sound _ (.split 2 (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf true (.grouped (523/256) (621/512) (947/512)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1256 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1257 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, true), (2, false), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1258 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, true), (2, false), (5, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1259 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, true), (2, false), (5, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1260 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, true), (2, false), (5, false), (6, true), (6, true), (6, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (523/256) (751/512) (447/256))) (.leaf true (.grouped (1047/512) (751/512) (481/256)))) (by decide +kernel)

theorem part1261 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, true), (2, false), (5, false), (6, true), (6, true), (6, true), (2, true), (1, false), (4, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (259/128) (11/8) (121/64))) (.leaf false (.grouped (1047/512) (11/8) (241/128)))) (by decide +kernel)

theorem part1262 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, true), (2, false), (5, false), (6, true), (6, true), (6, true), (2, true), (1, false), (4, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (995/512) (45/32) (995/512))) (.split 0 (.leaf true (.grouped (499/256) (695/512) (469/256))) (.split 0 (.leaf false (.grouped (995/512) (711/512) (233/128))) (.leaf true (.grouped (1043/512) (663/512) (965/512)))))) (by decide +kernel)

theorem part1263 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, true), (2, false), (5, false), (6, true), (6, true), (6, true), (2, true), (1, false), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (197/128))) (.leaf true (.grouped (1017/512) (717/512) (447/256)))) (by decide +kernel)

theorem part1264 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, true), (2, false), (5, false), (6, true), (6, true), (6, true), (2, true), (1, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.leaf false (.grouped (509/256) (175/128) (443/256)))) (by decide +kernel)

theorem part1265 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, true), (2, false), (5, false), (6, true), (6, true), (6, true), (2, true), (1, true), (6, true), (4, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (499/256) (179/128) (227/128))) (.leaf true (.grouped (985/512) (185/128) (459/256)))) (by decide +kernel)

theorem part1266 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, true), (2, false), (5, false), (6, true), (6, true), (6, true), (2, true), (1, true), (6, true), (4, true)]) :=
  sound _ (.leaf true (.grouped (555/256) (155/128) (965/512))) (by decide +kernel)

theorem part1267 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, true), (2, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (3/2))) (.leaf true (.secondMoment (3/2)))) (by decide +kernel)

theorem part1268 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, true), (2, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (3/2))) (.leaf true (.secondMoment (3/2)))) (by decide +kernel)

theorem part1269 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, false), (4, false), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1270 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, false), (4, false), (5, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1271 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, false), (4, false), (5, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1272 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, false), (4, false), (5, false), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (141/64) (359/256) (955/512))) (.split 0 (.leaf false (.grouped (1009/512) (23/16) (119/64))) (.leaf true (.grouped (531/256) (45/32) (951/512))))) (by decide +kernel)

theorem part1273 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, false), (4, false), (5, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1274 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, false), (4, true), (5, false), (1, false)]) :=
  sound _ (.leaf true (.grouped (519/256) (743/512) (121/64))) (by decide +kernel)

theorem part1275 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, false), (4, true), (5, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (525/256) (45/32) (935/512))) (by decide +kernel)

theorem part1276 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, false), (4, true), (5, false), (1, true), (2, true), (4, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (513/256) (719/512) (59/32))) (.leaf true (.grouped (1037/512) (719/512) (235/128)))) (by decide +kernel)

theorem part1277 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, false), (4, true), (5, false), (1, true), (2, true), (4, true)]) :=
  sound _ (.leaf false (.grouped (17/8) (353/256) (467/256))) (by decide +kernel)

theorem part1278 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1279 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, false), (5, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1280 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, false), (5, false), (1, true), (2, false), (0, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1281 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, false), (5, false), (1, true), (2, false), (0, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1282 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, false), (5, false), (1, true), (2, false), (0, false), (6, true), (6, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (1021/512) (669/512) (1015/512))) (.leaf true (.grouped (1047/512) (601/512) (1017/512)))) (by decide +kernel)

theorem part1283 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, false), (5, false), (1, true), (2, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1284 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, false), (5, false), (1, true), (2, false), (0, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1285 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, false), (5, false), (1, true), (2, false), (0, true), (6, true), (6, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (127/64) (685/512) (1009/512))) (.leaf true (.grouped (529/256) (601/512) (1011/512)))) (by decide +kernel)

theorem part1286 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, false), (5, false), (1, true), (2, true), (0, false), (1, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1287 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, false), (5, false), (1, true), (2, true), (0, false), (1, true), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.grouped (523/256) (537/512) (509/256))))) (by decide +kernel)

theorem part1288 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, false), (5, false), (1, true), (2, true), (0, false), (1, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.grouped (131/64) (537/512) (127/64))))) (by decide +kernel)

theorem part1289 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, false), (5, false), (1, true), (2, true), (0, true), (1, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1290 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, false), (5, false), (1, true), (2, true), (0, true), (1, true), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.grouped (33/16) (537/512) (253/128))))) (by decide +kernel)

theorem part1291 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, false), (5, false), (1, true), (2, true), (0, true), (1, true), (4, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1292 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, false), (5, false), (1, true), (2, true), (0, true), (1, true), (4, true), (2, false), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (533/256) (555/512) (503/256)))) (by decide +kernel)

theorem part1293 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, false), (5, false), (1, true), (2, true), (0, true), (1, true), (4, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf true (.secondMoment (209/128)))) (by decide +kernel)

theorem part1294 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1295 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, false)]) :=
  sound _ (.split 2 (.leaf true (.grouped (1059/512) (637/512) (499/256))) (.leaf false (.grouped (259/128) (605/512) (1019/512)))) (by decide +kernel)

theorem part1296 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, false), (2, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1297 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, false), (2, false), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1298 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, false), (2, false), (4, false), (6, true), (6, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (999/512) (333/256) (127/64))) (.leaf true (.grouped (249/128) (337/256) (1013/512)))) (by decide +kernel)

theorem part1299 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, false), (2, false), (4, true), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (141/64) (571/512) (939/512))) (.leaf true (.grouped (1005/512) (167/128) (505/256)))) (by decide +kernel)

theorem part1300 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, false), (2, false), (4, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (133/64) (537/512) (937/512))) (by decide +kernel)

theorem part1301 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, false), (2, false), (4, true), (2, true), (1, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (133/64) (147/128) (501/256))) (.leaf true (.grouped (1053/512) (145/128) (1009/512)))) (by decide +kernel)

theorem part1302 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, false), (2, true), (1, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1303 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, false), (2, true), (1, true), (4, false), (2, false)]) :=
  sound _ (.split 5 (.split 2 (.split 1 (.leaf false (.grouped (1059/512) (549/512) (501/256))) (.leaf true (.grouped (525/256) (135/128) (63/32)))) (.leaf true (.grouped (501/256) (291/256) (1007/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1304 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, false), (2, true), (1, true), (4, false), (2, true)]) :=
  sound _ (.leaf true (.secondMoment (207/128))) (by decide +kernel)

theorem part1305 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, false), (2, true), (1, true), (4, true)]) :=
  sound _ (.split 2 (.leaf true (.grouped (1021/512) (579/512) (1007/512))) (.leaf true (.secondMoment (417/256)))) (by decide +kernel)

theorem part1306 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1307 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1308 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, true), (2, false), (6, true), (6, true)]) :=
  sound _ (.split 2 (.leaf true (.grouped (1063/512) (637/512) (1007/512))) (.leaf true (.grouped (1031/512) (633/512) (1005/512)))) (by decide +kernel)

theorem part1309 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, true), (2, true), (1, false)]) :=
  sound _ (.leaf true (.grouped (1031/512) (571/512) (513/256))) (by decide +kernel)

theorem part1310 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, true), (2, true), (1, true), (4, false), (2, false), (5, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1311 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, true), (2, true), (1, true), (4, false), (2, false), (5, false), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (535/256) (69/64) (501/256)))) (by decide +kernel)

theorem part1312 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, true), (2, true), (1, true), (4, false), (2, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (519/256) (287/256) (995/512))) (by decide +kernel)

theorem part1313 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, true), (2, true), (1, true), (4, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (535/256) (253/256) (993/512))) (.leaf true (.secondMoment (421/256)))) (by decide +kernel)

theorem part1314 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, true), (2, true), (1, true), (4, true), (2, false)]) :=
  sound _ (.leaf true (.grouped (133/64) (595/512) (1033/512))) (by decide +kernel)

theorem part1315 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, false), (1, true), (0, true), (2, true), (1, true), (4, true), (2, true)]) :=
  sound _ (.leaf true (.grouped (133/64) (255/256) (125/64))) (by decide +kernel)

theorem part1316 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, false), (4, true), (5, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1317 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, true), (5, false), (0, false), (1, false)]) :=
  sound _ (.leaf true (.grouped (531/256) (155/128) (249/128))) (by decide +kernel)

theorem part1318 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, true), (5, false), (0, false), (1, true), (2, false), (2, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (1057/512) (637/512) (941/512))) (.leaf true (.grouped (133/64) (637/512) (1001/512)))) (by decide +kernel)

theorem part1319 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, true), (5, false), (0, false), (1, true), (2, false), (2, true), (4, false)]) :=
  sound _ (.leaf true (.grouped (513/256) (633/512) (1005/512))) (by decide +kernel)

theorem part1320 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, true), (5, false), (0, false), (1, true), (2, false), (2, true), (4, true)]) :=
  sound _ (.leaf false (.grouped (1145/512) (139/128) (933/512))) (by decide +kernel)

theorem part1321 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, true), (5, false), (0, false), (1, true), (2, true), (4, false)]) :=
  sound _ (.split 2 (.leaf true (.grouped (529/256) (565/512) (251/128))) (.leaf true (.grouped (529/256) (529/512) (251/128)))) (by decide +kernel)

theorem part1322 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, true), (5, false), (0, false), (1, true), (2, true), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1323 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, true), (5, false), (0, true), (1, false)]) :=
  sound _ (.leaf true (.grouped (521/256) (163/128) (255/128))) (by decide +kernel)

theorem part1324 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, true), (5, false), (0, true), (1, true), (2, false), (2, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (1023/512) (685/512) (249/128))) (.leaf true (.grouped (257/128) (685/512) (497/256)))) (by decide +kernel)

theorem part1325 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, true), (5, false), (0, true), (1, true), (2, false), (2, true), (4, false)]) :=
  sound _ (.leaf true (.grouped (1021/512) (649/512) (999/512))) (by decide +kernel)

theorem part1326 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, true), (5, false), (0, true), (1, true), (2, false), (2, true), (4, true)]) :=
  sound _ (.leaf false (.grouped (1091/512) (139/128) (927/512))) (by decide +kernel)

theorem part1327 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, true), (5, false), (0, true), (1, true), (2, true), (4, false), (2, false)]) :=
  sound _ (.leaf true (.grouped (1037/512) (597/512) (499/256))) (by decide +kernel)

theorem part1328 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, true), (5, false), (0, true), (1, true), (2, true), (4, false), (2, true)]) :=
  sound _ (.leaf true (.grouped (1069/512) (529/512) (499/256))) (by decide +kernel)

theorem part1329 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, true), (5, false), (0, true), (1, true), (2, true), (4, true)]) :=
  sound _ (.leaf true (.grouped (1139/512) (501/512) (935/512))) (by decide +kernel)

theorem part1330 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, false), (2, true), (4, true), (5, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1331 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, false), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1332 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, false), (5, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1333 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, false), (5, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1334 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, false), (5, false), (6, true), (6, true), (6, true), (2, false)]) :=
  sound _ (.leaf true (.grouped (529/256) (751/512) (447/256))) (by decide +kernel)

theorem part1335 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, false), (5, false), (6, true), (6, true), (6, true), (2, true), (1, false), (4, false)]) :=
  sound _ (.split 1 (.leaf true (.grouped (511/256) (721/512) (963/512))) (.split 0 (.leaf true (.grouped (999/512) (729/512) (467/256))) (.split 0 (.leaf false (.grouped (253/128) (729/512) (29/16))) (.leaf false (.grouped (1017/512) (729/512) (941/512)))))) (by decide +kernel)

theorem part1336 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, false), (5, false), (6, true), (6, true), (6, true), (2, true), (1, false), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (1005/512) (733/512) (29/16))) (.split 0 (.leaf true (.grouped (257/128) (717/512) (957/512))) (.leaf true (.grouped (1033/512) (717/512) (955/512))))) (by decide +kernel)

theorem part1337 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, false), (5, false), (6, true), (6, true), (6, true), (2, true), (1, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.leaf false (.grouped (129/64) (175/128) (883/512)))) (by decide +kernel)

theorem part1338 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, false), (5, false), (6, true), (6, true), (6, true), (2, true), (1, true), (6, true), (4, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (1015/512) (179/128) (451/256))) (.leaf true (.grouped (505/256) (183/128) (29/16)))) (by decide +kernel)

theorem part1339 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, false), (5, false), (6, true), (6, true), (6, true), (2, true), (1, true), (6, true), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (1053/512) (171/128) (899/512))) (.leaf true (.grouped (1031/512) (179/128) (447/256)))) (by decide +kernel)

theorem part1340 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, false), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.grouped (513/256) (743/512) (879/512))))) (by decide +kernel)

theorem part1341 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, false), (2, false)]) :=
  sound _ (.leaf true (.grouped (531/256) (733/512) (441/256))) (by decide +kernel)

theorem part1342 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, false), (2, true), (1, false), (5, false), (4, false), (5, false), (4, false)]) :=
  sound _ (.split 2 (.leaf true (.grouped (2/1) (89/64) (887/512))) (.split 1 (.leaf true (.grouped (33/16) (81/64) (949/512))) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (267/128) (297/256) (953/512)))))))) (by decide +kernel)

theorem part1343 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, false), (2, true), (1, false), (5, false), (4, false), (5, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1344 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, false), (2, true), (1, false), (5, false), (4, false), (5, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.grouped (253/128) (713/512) (881/512)))) (by decide +kernel)

theorem part1345 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, false), (2, true), (1, false), (5, false), (4, true)]) :=
  sound _ (.leaf false (.grouped (1033/512) (365/256) (227/128))) (by decide +kernel)

theorem part1346 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, false), (2, true), (1, false), (5, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1347 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, false), (2, true), (1, true), (5, false), (4, false), (1, false), (5, false), (4, false)]) :=
  sound _ (.split 2 (.leaf true (.grouped (35/16) (607/512) (119/64))) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (259/128) (171/128) (951/512))))))) (by decide +kernel)

theorem part1348 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, false), (2, true), (1, true), (5, false), (4, false), (1, false), (5, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1349 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, false), (2, true), (1, true), (5, false), (4, false), (1, false), (5, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.grouped (257/128) (687/512) (457/256)))) (by decide +kernel)

theorem part1350 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, false), (2, true), (1, true), (5, false), (4, false), (1, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (1007/512) (349/256) (245/128))) (.leaf true (.grouped (251/128) (353/256) (481/256)))) (by decide +kernel)

theorem part1351 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, false), (2, true), (1, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.grouped (1049/512) (703/512) (471/256))) (by decide +kernel)

theorem part1352 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, false), (2, true), (1, true), (5, true)]) :=
  sound _ (.leaf true (.secondMoment (395/256))) (by decide +kernel)

theorem part1353 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, true), (2, false)]) :=
  sound _ (.split 1 (.leaf true (.grouped (537/256) (735/512) (877/512))) (.leaf true (.grouped (537/256) (727/512) (941/512)))) (by decide +kernel)

theorem part1354 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, true), (2, true), (1, false), (4, false), (5, false), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (1049/512) (717/512) (469/256))) (.split 0 (.leaf true (.grouped (1065/512) (325/256) (943/512))) (.leaf true (.grouped (535/256) (325/256) (941/512))))) (by decide +kernel)

theorem part1355 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, true), (2, true), (1, false), (4, false), (5, false), (1, true), (0, false)]) :=
  sound _ (.split 2 (.leaf true (.grouped (1065/512) (339/256) (473/256))) (.split 4 (.split 1 (.leaf true (.grouped (1031/512) (675/512) (947/512))) (.split 1 (.leaf true (.grouped (1031/512) (21/16) (237/128))) (.leaf true (.grouped (1015/512) (343/256) (245/128))))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part1356 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, true), (2, true), (1, false), (4, false), (5, false), (1, true), (0, true)]) :=
  sound _ (.split 2 (.leaf true (.grouped (535/256) (339/256) (59/32))) (.split 4 (.split 1 (.leaf true (.grouped (259/128) (675/512) (945/512))) (.split 1 (.leaf true (.grouped (259/128) (21/16) (489/256))) (.leaf true (.grouped (253/128) (347/256) (977/512))))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part1357 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, true), (2, true), (1, false), (4, false), (5, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1358 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, true), (2, true), (1, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1359 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, true), (2, true), (1, true), (4, false), (5, false), (1, false), (0, false)]) :=
  sound _ (.split 4 (.split 2 (.leaf true (.grouped (1127/512) (19/16) (949/512))) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (1075/512) (327/256) (237/128))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1360 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, true), (2, true), (1, true), (4, false), (5, false), (1, false), (0, true)]) :=
  sound _ (.split 4 (.split 2 (.leaf true (.grouped (283/128) (19/16) (947/512))) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (135/64) (327/256) (945/512))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1361 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, true), (2, true), (1, true), (4, false), (5, false), (1, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf true (.grouped (1031/512) (341/256) (947/512))) (.leaf true (.grouped (255/128) (349/256) (61/32)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1362 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, true), (2, true), (1, true), (4, false), (5, true)]) :=
  sound _ (.leaf true (.grouped (1037/512) (691/512) (877/512))) (by decide +kernel)

theorem part1363 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, false), (0, true), (2, true), (1, true), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1364 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, true), (1, true), (2, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1365 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1366 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (1561/1024))) (.leaf false (.secondMoment (451/256)))) (by decide +kernel)

theorem part1367 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, false), (4, true), (4, false), (2, false), (4, false)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (3/2))) (.leaf true (.secondMoment (437/256)))) (by decide +kernel)

theorem part1368 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, false), (4, true), (4, false), (2, false), (4, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf true (.firstMoment (401/256))) (.split 0 (.leaf true (.firstMoment (1565/1024))) (.leaf false (.secondMoment (57/32))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
