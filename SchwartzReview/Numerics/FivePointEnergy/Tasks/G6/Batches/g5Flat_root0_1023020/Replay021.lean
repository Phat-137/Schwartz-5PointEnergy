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

theorem part1369 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, false), (4, true), (4, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1709/1024))) (by decide +kernel)

theorem part1370 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, false), (4, true), (4, true), (2, false)]) :=
  sound _ (.split 2 (.split 4 (.split 1 (.leaf true (.firstMoment (799/512))) (.leaf true (.grouped (1027/512) (275/256) (1023/512)))) (.leaf true (.grouped (1071/512) (551/512) (249/128)))) (.leaf true (.firstMoment (1755/1024)))) (by decide +kernel)

theorem part1371 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, false), (4, true), (4, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (253/128))) (by decide +kernel)

theorem part1372 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, false), (2, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (513/256))) (by decide +kernel)

theorem part1373 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, false), (2, false), (6, true), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1374 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, false), (2, false), (6, true), (3, true), (4, false), (5, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (229/128))) (.split 4 (.leaf false (.firstMoment (205/128))) (.split 1 (.leaf false (.firstMoment (431/256))) (.leaf false (.secondMoment (471/256)))))) (by decide +kernel)

theorem part1375 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, false), (2, false), (6, true), (3, true), (4, false), (5, false), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (1721/1024))) (.split 4 (.leaf false (.firstMoment (1675/1024))) (.split 0 (.leaf true (.secondMoment (59/32))) (.leaf false (.secondMoment (237/128)))))) (by decide +kernel)

theorem part1376 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, false), (2, false), (6, true), (3, true), (4, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1377 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, false), (2, false), (6, true), (3, true), (4, true), (5, false), (1, false)]) :=
  sound _ (.split 1 (.leaf true (.firstMoment (1789/1024))) (.leaf true (.secondMoment (483/256)))) (by decide +kernel)

theorem part1378 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, false), (2, false), (6, true), (3, true), (4, true), (5, false), (1, true), (6, false)]) :=
  sound _ (.leaf true (.secondMoment (127/64))) (by decide +kernel)

theorem part1379 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, false), (2, false), (6, true), (3, true), (4, true), (5, false), (1, true), (6, true), (2, false)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.exclude 5)) (.leaf true (.grouped (523/256) (489/512) (519/256)))) (.leaf true (.secondMoment (31/16)))) (by decide +kernel)

theorem part1380 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, false), (2, false), (6, true), (3, true), (4, true), (5, false), (1, true), (6, true), (2, true)]) :=
  sound _ (.leaf true (.firstMoment (979/512))) (by decide +kernel)

theorem part1381 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, false), (2, false), (6, true), (3, true), (4, true), (5, true)]) :=
  sound _ (.split 1 (.leaf true (.firstMoment (3/2))) (.leaf true (.secondMoment (27/16)))) (by decide +kernel)

theorem part1382 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, false), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (129/64))) (by decide +kernel)

theorem part1383 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (515/256))) (by decide +kernel)

theorem part1384 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, false), (3, false), (5, false)]) :=
  sound _ (.split 3 (.leaf true (.secondMoment (457/256))) (.split 1 (.leaf false (.firstMoment (847/512))) (.split 0 (.leaf false (.secondMoment (469/256))) (.leaf false (.firstMoment (443/256)))))) (by decide +kernel)

theorem part1385 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, false), (3, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1386 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, false), (3, true), (5, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (1733/1024))) (.split 2 (.split 3 (.leaf false (.secondMoment (467/256))) (.leaf false (.secondMoment (235/128)))) (.leaf false (.firstMoment (469/256))))) (by decide +kernel)

theorem part1387 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, false), (3, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1388 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, false), (1, false), (4, false)]) :=
  sound _ (.split 3 (.leaf true (.secondMoment (117/64))) (.split 2 (.split 6 (.leaf false (.secondMoment (247/128))) (.split 0 (.leaf false (.grouped (1053/512) (509/512) (261/128))) (.leaf false (.secondMoment (477/256))))) (.leaf false (.firstMoment (1865/1024))))) (by decide +kernel)

theorem part1389 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, false), (1, false), (4, true)]) :=
  sound _ (.split 4 (.split 2 (.split 0 (.leaf true (.secondMoment (121/64))) (.split 0 (.leaf true (.secondMoment (483/256))) (.leaf true (.secondMoment (481/256))))) (.leaf false (.secondMoment (505/256)))) (.leaf true (.secondMoment (487/256)))) (by decide +kernel)

theorem part1390 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, false), (1, true), (0, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (253/128))) (by decide +kernel)

theorem part1391 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, false), (1, true), (0, false), (6, true), (2, false), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (1741/1024))) (by decide +kernel)

theorem part1392 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, false), (1, true), (0, false), (6, true), (2, false), (3, true), (4, false)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (1037/512) (521/512) (527/256)))) (.leaf false (.secondMoment (497/256)))) (by decide +kernel)

theorem part1393 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, false), (1, true), (0, false), (6, true), (2, false), (3, true), (4, true)]) :=
  sound _ (.split 6 (.leaf true (.secondMoment (249/128))) (.split 0 (.leaf true (.secondMoment (15/8))) (.leaf true (.grouped (1049/512) (63/64) (523/256))))) (by decide +kernel)

theorem part1394 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, false), (1, true), (0, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (509/256))) (by decide +kernel)

theorem part1395 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, false), (1, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (501/256))) (by decide +kernel)

theorem part1396 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, false), (1, true), (0, true), (6, true), (2, false), (4, false), (4, false)]) :=
  sound _ (.split 6 (.leaf true (.secondMoment (245/128))) (.split 0 (.leaf true (.grouped (1047/512) (63/64) (131/64))) (.leaf true (.grouped (521/256) (63/64) (65/32))))) (by decide +kernel)

theorem part1397 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, false), (1, true), (0, true), (6, true), (2, false), (4, false), (4, true)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.exclude 5)) (.leaf true (.grouped (1027/512) (521/512) (1039/512)))) (.leaf true (.secondMoment (493/256)))) (by decide +kernel)

theorem part1398 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, false), (1, true), (0, true), (6, true), (2, false), (4, true)]) :=
  sound _ (.split 6 (.leaf true (.secondMoment (493/256))) (.split 2 (.leaf true (.grouped (531/256) (545/512) (263/128))) (.leaf true (.secondMoment (499/256))))) (by decide +kernel)

theorem part1399 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, false), (1, true), (0, true), (6, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (505/256))) (by decide +kernel)

theorem part1400 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, true), (0, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (463/256))) (by decide +kernel)

theorem part1401 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, true), (0, false), (6, true)]) :=
  sound _ (.split 5 (.split 4 (.split 4 (.leaf true (.firstMoment (769/512))) (.split 0 (.leaf false (.secondMoment (217/128))) (.leaf true (.firstMoment (1555/1024))))) (.leaf true (.secondMoment (439/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1402 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (469/256))) (by decide +kernel)

theorem part1403 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, true), (0, true), (6, true), (4, false), (2, false)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.secondMoment (111/64))) (.leaf false (.secondMoment (223/128)))) (.leaf true (.grouped (521/256) (67/64) (1041/512)))) (by decide +kernel)

theorem part1404 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, true), (0, true), (6, true), (4, false), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (29/16))) (by decide +kernel)

theorem part1405 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, false), (4, true), (5, true), (0, true), (6, true), (4, true)]) :=
  sound _ (.split 5 (.split 1 (.leaf true (.secondMoment (7/4))) (.split 0 (.leaf true (.secondMoment (227/128))) (.leaf true (.secondMoment (453/256))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1406 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, false), (3, true), (1, true), (0, true), (6, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (257/128))) (by decide +kernel)

theorem part1407 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, false)]) :=
  sound _ (.split 2 (.split 2 (.split 6 (.leaf false (.secondMoment (251/128))) (.split 3 (.leaf false (.secondMoment (241/128))) (.split 3 (.leaf true (.secondMoment (241/128))) (.split 5 (.leaf false (.secondMoment (499/256))) (.split 0 (.leaf false (.firstMoment (897/512))) (.leaf false (.secondMoment (235/128)))))))) (.leaf false (.secondMoment (2/1)))) (.leaf false (.firstMoment (471/256)))) (by decide +kernel)

theorem part1408 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, false), (0, false), (1, true), (6, false)]) :=
  sound _ (.split 2 (.split 2 (.split 6 (.leaf false (.secondMoment (249/128))) (.split 3 (.leaf false (.empty)) (.split 3 (.leaf true (.firstMoment (953/512))) (.split 0 (.split 5 (.split 0 (.leaf false (.secondMoment (493/256))) (.leaf false (.secondMoment (491/256)))) (.leaf false (.secondMoment (477/256)))) (.split 2 (.split 5 (.split 6 (.leaf false (.secondMoment (493/256))) (.split 3 (.split 0 (.leaf false (.secondMoment (243/128))) (.leaf false (.secondMoment (121/64)))) (.split 0 (.leaf false (.secondMoment (245/128))) (.leaf false (.secondMoment (489/256)))))) (.split 0 (.leaf false (.secondMoment (473/256))) (.leaf false (.secondMoment (59/32))))) (.leaf false (.secondMoment (123/64)))))))) (.leaf false (.secondMoment (125/64)))) (.leaf false (.firstMoment (1953/1024)))) (by decide +kernel)

theorem part1409 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, false), (0, false), (1, true), (6, true), (2, false), (4, false), (6, true), (2, false), (5, false), (1, true), (6, true), (2, false), (3, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1410 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, false), (0, false), (1, true), (6, true), (2, false), (4, true), (5, false), (0, false), (6, false), (4, false), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 1 (.split 0 (.split 2 (.split 6 (.leaf true (.secondMoment (249/128))) (.split 3 (.leaf false (.exclude 6)) (.split 1 (.split 6 (.leaf false (.secondMoment (513/256))) (.split 0 (.leaf false (.secondMoment (515/256))) (.leaf true (.secondMoment (515/256))))) (.split 2 (.split 6 (.leaf true (.secondMoment (511/256))) (.split 5 (.split 0 (.leaf false (.secondMoment (509/256))) (.leaf true (.secondMoment (127/64)))) (.leaf true (.secondMoment (251/128))))) (.leaf true (.secondMoment (507/256))))))) (.leaf false (.secondMoment (499/256)))) (.split 1 (.split 2 (.split 6 (.leaf false (.secondMoment (63/32))) (.split 6 (.split 0 (.leaf false (.secondMoment (511/256))) (.leaf false (.secondMoment (255/128)))) (.split 2 (.split 0 (.leaf false (.secondMoment (129/64))) (.leaf true (.secondMoment (515/256)))) (.leaf false (.secondMoment (515/256)))))) (.leaf false (.secondMoment (63/32)))) (.split 2 (.split 6 (.split 0 (.leaf false (.secondMoment (249/128))) (.leaf false (.secondMoment (497/256)))) (.split 3 (.split 2 (.split 6 (.leaf true (.secondMoment (253/128))) (.split 5 (.split 0 (.leaf false (.secondMoment (505/256))) (.leaf true (.secondMoment (63/32)))) (.leaf true (.secondMoment (497/256))))) (.leaf true (.secondMoment (251/128)))) (.split 5 (.split 4 (.split 6 (.leaf false (.secondMoment (499/256))) (.split 2 (.split 0 (.leaf false (.secondMoment (507/256))) (.leaf false (.secondMoment (253/128)))) (.leaf false (.secondMoment (253/128))))) (.split 5 (.leaf false (.secondMoment (457/256))) (.split 0 (.leaf false (.secondMoment (457/256))) (.leaf false (.secondMoment (457/256)))))) (.split 2 (.split 6 (.leaf false (.secondMoment (125/64))) (.split 6 (.leaf false (.secondMoment (63/32))) (.split 0 (.leaf false (.secondMoment (63/32))) (.leaf false (.secondMoment (63/32)))))) (.leaf false (.secondMoment (495/256))))))) (.leaf true (.secondMoment (499/256)))))) (.split 5 (.split 3 (.split 4 (.split 6 (.leaf false (.secondMoment (483/256))) (.split 5 (.leaf true (.secondMoment (467/256))) (.split 3 (.leaf true (.firstMoment (1849/1024))) (.leaf true (.secondMoment (467/256)))))) (.leaf true (.secondMoment (467/256)))) (.split 6 (.leaf true (.secondMoment (483/256))) (.split 2 (.split 0 (.split 4 (.split 5 (.leaf true (.secondMoment (469/256))) (.split 0 (.leaf false (.secondMoment (469/256))) (.leaf true (.secondMoment (469/256))))) (.leaf true (.firstMoment (1861/1024)))) (.split 4 (.split 6 (.leaf false (.secondMoment (479/256))) (.split 2 (.split 5 (.leaf false (.secondMoment (239/128))) (.split 0 (.leaf false (.secondMoment (239/128))) (.leaf false (.secondMoment (477/256))))) (.leaf false (.secondMoment (485/256))))) (.split 5 (.leaf false (.secondMoment (29/16))) (.split 0 (.leaf false (.secondMoment (29/16))) (.leaf false (.secondMoment (463/256))))))) (.leaf false (.secondMoment (483/256)))))) (.split 0 (.split 4 (.split 5 (.split 0 (.leaf false (.secondMoment (471/256))) (.leaf true (.secondMoment (235/128)))) (.leaf true (.secondMoment (471/256)))) (.leaf true (.secondMoment (469/256)))) (.split 6 (.leaf false (.secondMoment (481/256))) (.split 2 (.split 3 (.split 5 (.split 4 (.split 0 (.leaf false (.secondMoment (467/256))) (.leaf false (.secondMoment (233/128)))) (.leaf true (.firstMoment (1831/1024)))) (.leaf true (.secondMoment (233/128)))) (.split 4 (.split 6 (.leaf false (.secondMoment (239/128))) (.split 2 (.split 5 (.split 0 (.leaf false (.secondMoment (239/128))) (.leaf false (.secondMoment (477/256)))) (.leaf false (.secondMoment (239/128)))) (.leaf false (.secondMoment (121/64))))) (.split 6 (.leaf false (.secondMoment (59/32))) (.split 5 (.split 0 (.leaf false (.secondMoment (29/16))) (.leaf false (.secondMoment (463/256)))) (.leaf false (.secondMoment (465/256))))))) (.leaf false (.secondMoment (481/256))))))))))) (by decide +kernel)

theorem part1411 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, false), (0, false), (1, true), (6, true), (2, false), (4, true), (5, false), (0, false), (6, false), (4, false), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (247/128))) (by decide +kernel)

theorem part1412 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, false), (0, false), (1, true), (6, true), (2, false), (4, true), (5, false), (0, false), (6, false), (4, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.exclude 6)) (.split 5 (.split 4 (.split 6 (.leaf false (.secondMoment (235/128))) (.split 5 (.leaf false (.secondMoment (457/256))) (.split 0 (.leaf false (.secondMoment (457/256))) (.leaf false (.secondMoment (57/32)))))) (.leaf true (.secondMoment (457/256)))) (.split 5 (.split 4 (.split 6 (.leaf false (.firstMoment (1839/1024))) (.split 3 (.leaf true (.secondMoment (455/256))) (.split 0 (.leaf false (.secondMoment (57/32))) (.leaf false (.secondMoment (455/256)))))) (.leaf true (.secondMoment (113/64)))) (.split 4 (.split 6 (.leaf false (.firstMoment (919/512))) (.split 0 (.leaf false (.secondMoment (57/32))) (.leaf false (.secondMoment (57/32))))) (.leaf true (.secondMoment (113/64))))))))))) (.leaf false (.secondMoment (491/256)))) (by decide +kernel)

theorem part1413 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, false), (0, false), (1, true), (6, true), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (125/64))) (.split 2 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf true (.firstMoment (953/512))) (.split 4 (.split 0 (.leaf false (.secondMoment (247/128))) (.split 3 (.leaf false (.secondMoment (487/256))) (.leaf false (.secondMoment (491/256))))) (.split 3 (.leaf true (.secondMoment (485/256))) (.split 6 (.leaf false (.secondMoment (497/256))) (.split 0 (.leaf true (.secondMoment (493/256))) (.split 0 (.leaf false (.secondMoment (245/128))) (.leaf false (.secondMoment (489/256)))))))))) (.leaf false (.secondMoment (499/256))))) (by decide +kernel)

theorem part1414 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, false), (0, true), (1, true), (2, false), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (1853/1024))) (.split 3 (.split 0 (.leaf false (.secondMoment (239/128))) (.leaf false (.secondMoment (473/256)))) (.split 2 (.split 6 (.leaf false (.secondMoment (245/128))) (.split 0 (.split 2 (.split 6 (.leaf false (.secondMoment (61/32))) (.split 3 (.split 0 (.leaf false (.secondMoment (241/128))) (.leaf false (.secondMoment (15/8)))) (.split 5 (.leaf false (.secondMoment (243/128))) (.leaf false (.secondMoment (473/256)))))) (.leaf false (.secondMoment (61/32)))) (.split 3 (.leaf false (.secondMoment (477/256))) (.split 0 (.leaf false (.secondMoment (241/128))) (.leaf false (.secondMoment (15/8))))))) (.leaf false (.secondMoment (123/64)))))) (by decide +kernel)

theorem part1415 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, false), (0, true), (1, true), (2, false), (6, true), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (879/512))) (by decide +kernel)

theorem part1416 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, true), (1, true), (6, true), (4, false), (2, false), (5, false), (0, true), (1, true), (2, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (1853/1024))) (.split 6 (.leaf false (.firstMoment (1875/1024))) (.split 3 (.split 0 (.leaf false (.secondMoment (239/128))) (.leaf false (.secondMoment (473/256)))) (.split 6 (.leaf false (.secondMoment (123/64))) (.split 2 (.split 4 (.split 0 (.split 0 (.leaf false (.secondMoment (487/256))) (.leaf false (.secondMoment (485/256)))) (.leaf false (.secondMoment (483/256)))) (.split 6 (.leaf false (.secondMoment (61/32))) (.split 2 (.split 0 (.split 3 (.leaf false (.secondMoment (483/256))) (.leaf false (.secondMoment (487/256)))) (.split 0 (.leaf false (.secondMoment (483/256))) (.leaf false (.secondMoment (241/128))))) (.leaf false (.secondMoment (245/128)))))) (.leaf false (.secondMoment (493/256)))))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
