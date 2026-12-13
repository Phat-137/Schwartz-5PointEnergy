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

theorem part1256 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (2, false), (6, true), (4, false), (1, false)]) :=
  sound _ (.split 2 (.split 3 (.split 1 (.leaf false (.grouped (481/256) (227/256) (1141/512))) (.split 6 (.split 0 (.leaf false (.secondMoment (485/256))) (.leaf false (.secondMoment (485/256)))) (.leaf false (.grouped (509/256) (505/512) (1119/512))))) (.leaf false (.grouped (221/128) (223/256) (1119/512)))) (.leaf false (.secondMoment (489/256)))) (by decide +kernel)

theorem part1257 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (2, false), (6, true), (4, false), (1, true), (3, false)]) :=
  sound _ (.split 2 (.split 0 (.split 5 (.split 4 (.leaf false (.secondMoment (467/256))) (.split 6 (.leaf false (.secondMoment (481/256))) (.split 5 (.split 0 (.leaf false (.secondMoment (459/256))) (.leaf false (.secondMoment (457/256)))) (.leaf false (.secondMoment (457/256)))))) (.leaf false (.firstMoment (879/512)))) (.split 5 (.split 6 (.leaf false (.secondMoment (479/256))) (.split 2 (.split 3 (.split 0 (.leaf false (.grouped (1019/512) (487/512) (1047/512))) (.leaf false (.grouped (513/256) (487/512) (1043/512)))) (.leaf false (.secondMoment (483/256)))) (.leaf false (.secondMoment (15/8))))) (.leaf false (.firstMoment (1751/1024))))) (.leaf false (.secondMoment (123/64)))) (by decide +kernel)

theorem part1258 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (2, false), (6, true), (4, false), (1, true), (3, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.secondMoment (123/64))) (.leaf false (.secondMoment (491/256)))) (.leaf false (.secondMoment (475/256)))) (by decide +kernel)

theorem part1259 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (2, false), (6, true), (4, true), (3, false), (5, false), (4, false), (1, false)]) :=
  sound _ (.split 2 (.split 0 (.split 6 (.split 4 (.leaf false (.secondMoment (235/128))) (.leaf false (.secondMoment (57/32)))) (.split 5 (.split 0 (.leaf false (.secondMoment (431/256))) (.leaf false (.secondMoment (27/16)))) (.leaf false (.secondMoment (213/128))))) (.split 6 (.split 4 (.leaf false (.secondMoment (235/128))) (.leaf false (.secondMoment (57/32)))) (.split 5 (.split 0 (.leaf false (.secondMoment (27/16))) (.leaf false (.secondMoment (27/16)))) (.leaf false (.secondMoment (427/256)))))) (.leaf false (.secondMoment (509/256)))) (by decide +kernel)

theorem part1260 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (2, false), (6, true), (4, true), (3, false), (5, false), (4, false), (1, true), (6, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (1707/1024))) (.leaf false (.firstMoment (1699/1024)))) (.leaf false (.secondMoment (445/256)))) (by decide +kernel)

theorem part1261 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (2, false), (6, true), (4, true), (3, false), (5, false), (4, false), (1, true), (6, true)]) :=
  sound _ (.split 2 (.split 5 (.split 0 (.leaf false (.secondMoment (431/256))) (.leaf false (.secondMoment (107/64)))) (.split 0 (.leaf false (.firstMoment (823/512))) (.leaf false (.firstMoment (1639/1024))))) (.leaf false (.secondMoment (475/256)))) (by decide +kernel)

theorem part1262 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (2, false), (6, true), (4, true), (3, false), (5, false), (4, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.secondMoment (107/64))) (.leaf false (.secondMoment (213/128)))) (.split 3 (.split 5 (.leaf false (.secondMoment (417/256))) (.leaf false (.secondMoment (13/8)))) (.leaf false (.secondMoment (415/256))))) (by decide +kernel)

theorem part1263 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (2, false), (6, true), (4, true), (3, false), (5, true), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (1653/1024))) (.split 0 (.leaf false (.secondMoment (213/128))) (.leaf false (.secondMoment (425/256))))) (by decide +kernel)

theorem part1264 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (2, false), (6, true), (4, true), (3, false), (5, true), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (433/256))) (.split 0 (.leaf false (.secondMoment (53/32))) (.leaf false (.secondMoment (53/32))))) (by decide +kernel)

theorem part1265 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (2, false), (6, true), (4, true), (3, true), (4, false)]) :=
  sound _ (.split 5 (.split 6 (.leaf false (.secondMoment (111/64))) (.leaf false (.secondMoment (27/16)))) (.split 0 (.leaf false (.firstMoment (1583/1024))) (.leaf false (.secondMoment (427/256))))) (by decide +kernel)

theorem part1266 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (2, false), (6, true), (4, true), (3, true), (4, true)]) :=
  sound _ (.split 4 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1267 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (2, true)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (253/128))) (.split 6 (.leaf false (.firstMoment (1911/1024))) (.split 1 (.leaf false (.secondMoment (255/128))) (.leaf false (.secondMoment (121/64)))))) (by decide +kernel)

theorem part1268 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, false), (6, true), (5, true), (0, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1269 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, true), (6, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.secondMoment (487/256))) (.leaf false (.secondMoment (483/256)))) (.leaf false (.secondMoment (127/64)))) (by decide +kernel)

theorem part1270 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, true), (6, true), (3, false), (2, false), (1, false), (4, true), (5, false)]) :=
  sound _ (.split 3 (.split 3 (.split 0 (.leaf false (.secondMoment (219/128))) (.leaf false (.firstMoment (399/256)))) (.leaf false (.secondMoment (441/256)))) (.leaf false (.firstMoment (1627/1024)))) (by decide +kernel)

theorem part1271 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, true), (6, true), (3, false), (2, false), (1, false), (4, true), (5, true), (3, false)]) :=
  sound _ (.split 2 (.split 0 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.secondMoment (433/256))) (.leaf false (.firstMoment (1563/1024))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1272 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, true), (6, true), (3, false), (2, false), (1, false), (4, true), (5, true), (3, true)]) :=
  sound _ (.split 2 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1273 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, true), (6, true), (3, false), (2, false), (1, true), (4, true), (5, false)]) :=
  sound _ (.split 3 (.split 3 (.leaf false (.secondMoment (107/64))) (.leaf false (.firstMoment (403/256)))) (.leaf false (.firstMoment (821/512)))) (by decide +kernel)

theorem part1274 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, true), (6, true), (3, false), (2, false), (1, true), (4, true), (5, true), (3, false)]) :=
  sound _ (.split 2 (.split 2 (.split 2 (.split 0 (.split 5 (.leaf false (.secondMoment (105/64))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (1575/1024))) (.leaf false (.firstMoment (391/256))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1275 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, true), (6, true), (3, false), (2, false), (1, true), (4, true), (5, true), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (421/256))) (.split 0 (.leaf false (.firstMoment (769/512))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1276 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, true), (6, true), (3, false), (2, true), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (125/64))) (.split 2 (.split 4 (.split 0 (.leaf false (.secondMoment (123/64))) (.leaf false (.secondMoment (489/256)))) (.split 1 (.leaf false (.secondMoment (505/256))) (.split 0 (.leaf false (.secondMoment (493/256))) (.leaf false (.firstMoment (1897/1024)))))) (.leaf false (.secondMoment (485/256))))) (by decide +kernel)

theorem part1277 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, true), (6, true), (3, false), (2, true), (4, true)]) :=
  sound _ (.leaf false (.secondMoment (127/64))) (by decide +kernel)

theorem part1278 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, true), (0, true), (6, true), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (97/64))) (.split 0 (.leaf false (.secondMoment (411/256))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1279 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, false), (0, false), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (385/256))) (.split 1 (.leaf false (.secondMoment (205/128))) (.split 6 (.leaf false (.firstMoment (3/2))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))))) (by decide +kernel)

theorem part1280 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1281 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, false), (0, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1282 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, false), (0, true), (5, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.split 2 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1283 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, false), (0, true), (5, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1284 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, false), (0, true), (5, false), (6, true), (1, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1285 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, false), (0, true), (5, false), (6, true), (1, true), (2, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (419/256)))) (by decide +kernel)

theorem part1286 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, false), (0, true), (5, false), (6, true), (1, true), (2, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1287 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, false), (0, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1288 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, true), (0, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1289 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (1, false), (2, false), (0, false)]) :=
  sound _ (.split 2 (.leaf true (.secondMoment (405/256))) (.leaf false (.secondMoment (411/256)))) (by decide +kernel)

theorem part1290 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (1, false), (2, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (405/256))))) (by decide +kernel)

theorem part1291 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (1, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1292 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (1, true), (2, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 5 (.leaf false (.secondMoment (195/128))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1293 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (1, true), (2, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1294 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (1, true), (2, true), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (1551/1024))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1295 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, false), (1, true), (2, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (103/64))) (.split 1 (.leaf false (.secondMoment (105/64))) (.leaf false (.firstMoment (1543/1024))))) (by decide +kernel)

theorem part1296 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, true), (0, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1297 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, true), (0, true), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1298 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (199/128)))) (by decide +kernel)

theorem part1299 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (419/256))) (.split 2 (.leaf false (.secondMoment (209/128))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1300 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1301 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (6, true), (1, true), (2, false)]) :=
  sound _ (.split 5 (.split 4 (.split 5 (.split 0 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1302 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, false), (6, true), (1, true), (2, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.secondMoment (99/64))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1303 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, true), (0, true), (0, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1304 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1305 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (249/128) (197/128) (127/64))) (by decide +kernel)

theorem part1306 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1307 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, true), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1308 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, true), (1, true), (2, false), (6, true), (4, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1009/512) (755/512) (997/512))) (.leaf false (.secondMoment (455/256)))) (by decide +kernel)

theorem part1309 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, true), (1, true), (2, false), (6, true), (4, false), (2, true), (5, false), (1, false)]) :=
  sound _ (.leaf false (.secondMoment (467/256))) (by decide +kernel)

theorem part1310 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, true), (1, true), (2, false), (6, true), (4, false), (2, true), (5, false), (1, true)]) :=
  sound _ (.leaf false (.grouped (255/128) (771/512) (1017/512))) (by decide +kernel)

theorem part1311 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, true), (1, true), (2, false), (6, true), (4, false), (2, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (255/128) (777/512) (513/256))) (by decide +kernel)

theorem part1312 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, true), (1, true), (2, false), (6, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (487/256))) (.leaf false (.secondMoment (241/128)))) (by decide +kernel)

theorem part1313 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, true), (1, true), (2, true), (0, false), (4, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (399/256))) (by decide +kernel)

theorem part1314 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, true), (1, true), (2, true), (0, false), (4, false), (4, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (1563/1024))) (by decide +kernel)

theorem part1315 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, true), (1, true), (2, true), (0, false), (4, false), (4, true), (3, false), (4, true)]) :=
  sound _ (.leaf false (.grouped (267/128) (691/512) (975/512))) (by decide +kernel)

theorem part1316 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, true), (1, true), (2, true), (0, false), (4, false), (4, true), (3, true), (1, false)]) :=
  sound _ (.leaf false (.secondMoment (435/256))) (by decide +kernel)

theorem part1317 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, true), (1, true), (2, true), (0, false), (4, false), (4, true), (3, true), (1, true), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (807/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1318 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, true), (1, true), (2, true), (0, false), (4, false), (4, true), (3, true), (1, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (973/512) (169/128) (507/256))) (.leaf false (.secondMoment (107/64)))) (by decide +kernel)

theorem part1319 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, true), (1, true), (2, true), (0, false), (4, true)]) :=
  sound _ (.leaf false (.grouped (543/256) (365/256) (993/512))) (by decide +kernel)

theorem part1320 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, false), (6, true), (1, true), (2, true), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (127/64) (723/512) (253/128)))) (by decide +kernel)

theorem part1321 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, false), (1, false)]) :=
  sound _ (.leaf false (.secondMoment (475/256))) (by decide +kernel)

theorem part1322 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, false), (1, true), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (477/256)))) (by decide +kernel)

theorem part1323 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, false), (1, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1735/1024))) (by decide +kernel)

theorem part1324 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, false), (2, false), (6, false)]) :=
  sound _ (.leaf false (.grouped (897/512) (793/512) (989/512))) (by decide +kernel)

theorem part1325 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, false), (2, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (113/64) (861/512) (469/256))) (.leaf false (.secondMoment (445/256)))) (by decide +kernel)

theorem part1326 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, false), (2, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (387/256))) (by decide +kernel)

theorem part1327 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, false), (2, true), (4, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (905/512) (379/256) (125/64))) (.leaf false (.firstMoment (787/512)))) (by decide +kernel)

theorem part1328 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, false), (2, true), (4, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (945/512) (791/512) (997/512))) (.leaf false (.secondMoment (113/64)))) (by decide +kernel)

theorem part1329 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, false), (3, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1330 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, false), (3, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.secondMoment (123/64))) (.leaf false (.firstMoment (1855/1024)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1331 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, true), (2, false)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.secondMoment (461/256))) (.leaf false (.grouped (113/64) (773/512) (1005/512)))) (.leaf false (.grouped (927/512) (819/512) (995/512)))) (by decide +kernel)

theorem part1332 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, true), (2, true), (5, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (441/256) (173/128) (971/512))) (by decide +kernel)

theorem part1333 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, true), (2, true), (5, false), (4, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.secondMoment (115/64))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1334 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, true), (2, true), (5, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (113/64) (745/512) (1017/512))) (by decide +kernel)

theorem part1335 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, true), (2, true), (5, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (927/512) (777/512) (253/128))) (by decide +kernel)

theorem part1336 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, false), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (1637/1024))) (.leaf false (.secondMoment (437/256)))) (by decide +kernel)

theorem part1337 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, false), (4, true), (3, false), (4, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (911/512) (719/512) (519/256))) (.leaf false (.firstMoment (411/256)))) (by decide +kernel)

theorem part1338 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, false), (4, true), (3, false), (4, true), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (1541/1024))) (by decide +kernel)

theorem part1339 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, false), (4, true), (3, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (947/512) (729/512) (503/256))) (by decide +kernel)

theorem part1340 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, false), (4, true), (3, true), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (113/64) (723/512) (1029/512)))) (by decide +kernel)

theorem part1341 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, false), (4, true), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (221/128) (729/512) (253/128)))) (by decide +kernel)

theorem part1342 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (101/64))) (by decide +kernel)

theorem part1343 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, true), (4, true), (3, false)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (435/256))) (.leaf false (.grouped (485/256) (723/512) (1019/512)))) (by decide +kernel)

theorem part1344 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, true), (4, true), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (457/256))) (.leaf false (.firstMoment (787/512)))) (by decide +kernel)

theorem part1345 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, false), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1346 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, true), (3, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1347 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, true), (3, false), (1, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.secondMoment (433/256))) (.leaf false (.firstMoment (805/512)))) (.leaf false (.firstMoment (395/256)))) (by decide +kernel)

theorem part1348 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, true), (3, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (853/512))) (by decide +kernel)

theorem part1349 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, true), (3, true), (4, false), (6, true), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (27/16)))) (by decide +kernel)

theorem part1350 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, true), (3, true), (4, false), (6, true), (1, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (55/32))) (.split 0 (.leaf false (.secondMoment (111/64))) (.leaf false (.firstMoment (1575/1024))))) (by decide +kernel)

theorem part1351 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, true), (3, true), (4, false), (6, true), (1, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (219/128))) (.leaf false (.firstMoment (1627/1024)))) (by decide +kernel)

theorem part1352 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, false), (0, true), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1353 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, true), (0, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (13/8))) (by decide +kernel)

theorem part1354 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, true), (0, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.secondMoment (427/256))) (by decide +kernel)

theorem part1355 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, true), (0, false), (6, true), (1, true), (3, false)]) :=
  sound _ (.leaf false (.secondMoment (215/128))) (by decide +kernel)

theorem part1356 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, true), (0, false), (6, true), (1, true), (3, true), (4, false), (2, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (1571/1024))) (by decide +kernel)

theorem part1357 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, true), (0, false), (6, true), (1, true), (3, true), (4, false), (2, false), (4, true)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (1593/1024))) (.split 3 (.leaf false (.firstMoment (791/512))) (.leaf false (.firstMoment (385/256))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
