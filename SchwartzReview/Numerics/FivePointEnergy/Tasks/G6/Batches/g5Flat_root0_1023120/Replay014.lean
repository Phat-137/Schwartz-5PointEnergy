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

theorem part1358 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, true), (0, false), (6, true), (1, true), (3, true), (4, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (393/256))) (by decide +kernel)

theorem part1359 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, true), (0, false), (6, true), (1, true), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1360 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, false), (2, true), (0, true)]) :=
  sound _ (.leaf false (.secondMoment (427/256))) (by decide +kernel)

theorem part1361 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, false), (3, false), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1362 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, false), (3, false), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1363 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, false), (3, false), (6, false), (2, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (461/256))) (.leaf false (.firstMoment (1781/1024))))) (by decide +kernel)

theorem part1364 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, false), (3, false), (6, true), (4, true), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1365 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, false), (3, false), (6, true), (4, true), (5, true), (3, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1366 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, false), (3, false), (6, true), (4, true), (5, true), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1367 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, false), (3, true), (4, false), (6, false), (3, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1368 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, false), (3, true), (4, false), (6, false), (3, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1369 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, false), (3, true), (4, false), (6, false), (3, false), (2, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (237/128)))) (by decide +kernel)

theorem part1370 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, false), (3, true), (4, false), (6, false), (3, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1811/1024))) (by decide +kernel)

theorem part1371 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, false), (3, true), (4, false), (6, false), (3, true), (6, true), (1, false), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (231/128)))) (by decide +kernel)

theorem part1372 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, false), (3, true), (4, false), (6, false), (3, true), (6, true), (1, false), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (477/256))) (by decide +kernel)

theorem part1373 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, false), (3, true), (4, false), (6, false), (3, true), (6, true), (1, true), (2, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (1701/1024))) (by decide +kernel)

theorem part1374 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, false), (3, true), (4, false), (6, false), (3, true), (6, true), (1, true), (2, false), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (113/64)))) (by decide +kernel)

theorem part1375 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, false), (3, true), (4, false), (6, false), (3, true), (6, true), (1, true), (2, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (235/128))) (.leaf false (.secondMoment (59/32)))) (by decide +kernel)

theorem part1376 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, false), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1377 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, true), (3, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1679/1024))) (by decide +kernel)

theorem part1378 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (4, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (423/256))) (.leaf false (.firstMoment (401/256)))) (by decide +kernel)

theorem part1379 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (4, false), (4, true), (1, false), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.secondMoment (437/256))) (.leaf false (.secondMoment (219/128))))) (by decide +kernel)

theorem part1380 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (4, false), (4, true), (1, false), (2, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.secondMoment (27/16))) (.leaf false (.firstMoment (1615/1024)))) (.leaf false (.firstMoment (1595/1024)))) (by decide +kernel)

theorem part1381 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (4, false), (4, true), (1, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (217/128))) (.leaf false (.firstMoment (101/64))))) (by decide +kernel)

theorem part1382 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (4, false), (4, true), (1, true), (2, true), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (207/128))) (.split 2 (.split 5 (.leaf false (.secondMoment (431/256))) (.split 0 (.leaf false (.secondMoment (13/8))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.secondMoment (435/256))))) (by decide +kernel)

theorem part1383 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (4, false), (4, true), (1, true), (2, true), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (1569/1024))) (by decide +kernel)

theorem part1384 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (199/128))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1385 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (839/512))) (by decide +kernel)

theorem part1386 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (427/256))) (.leaf false (.secondMoment (437/256)))) (by decide +kernel)

theorem part1387 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (4, true), (4, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.secondMoment (211/128))) (.leaf false (.firstMoment (99/64)))) (.leaf false (.secondMoment (421/256)))) (by decide +kernel)

theorem part1388 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (4, true), (4, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.secondMoment (51/32))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1389 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, false), (0, true), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1390 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1775/1024))) (by decide +kernel)

theorem part1391 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, false)]) :=
  sound _ (.split 2 (.split 0 (.split 0 (.leaf false (.secondMoment (59/32))) (.leaf false (.secondMoment (469/256)))) (.leaf false (.firstMoment (1747/1024)))) (.leaf false (.firstMoment (443/256)))) (by decide +kernel)

theorem part1392 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (4, false), (2, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (1641/1024))) (.split 0 (.split 4 (.leaf false (.secondMoment (469/256))) (.split 3 (.leaf false (.secondMoment (465/256))) (.leaf false (.secondMoment (475/256))))) (.leaf false (.secondMoment (469/256))))) (by decide +kernel)

theorem part1393 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (4, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1735/1024))) (by decide +kernel)

theorem part1394 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (801/512))) (by decide +kernel)

theorem part1395 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (3, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (927/512))) (by decide +kernel)

theorem part1396 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (3, false), (6, true), (2, false)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.secondMoment (481/256))) (.leaf false (.secondMoment (15/8)))) (.leaf false (.secondMoment (471/256)))) (by decide +kernel)

theorem part1397 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (3, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1871/1024))) (by decide +kernel)

theorem part1398 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (3, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (473/256))) (by decide +kernel)

theorem part1399 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (3, true), (6, true), (4, false), (3, false), (2, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (1725/1024))) (by decide +kernel)

theorem part1400 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (3, true), (6, true), (4, false), (3, false), (2, false), (4, true)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.secondMoment (243/128))) (.leaf false (.secondMoment (485/256)))) (.leaf false (.secondMoment (237/128)))) (by decide +kernel)

theorem part1401 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (3, true), (6, true), (4, false), (3, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1813/1024))) (by decide +kernel)

theorem part1402 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (3, true), (6, true), (4, false), (3, true), (2, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (895/512))) (by decide +kernel)

theorem part1403 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (3, true), (6, true), (4, false), (3, true), (2, false), (4, true)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (31/16))) (.split 0 (.leaf false (.secondMoment (477/256))) (.leaf false (.firstMoment (1721/1024))))) (by decide +kernel)

theorem part1404 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (3, true), (6, true), (4, false), (3, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1843/1024))) (by decide +kernel)

theorem part1405 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (3, true), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (1669/1024))) (by decide +kernel)

theorem part1406 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (225/128))) (.leaf false (.firstMoment (821/512)))) (by decide +kernel)

theorem part1407 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1837/1024))) (by decide +kernel)

theorem part1408 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, false), (6, true), (2, false), (1, false), (4, false), (0, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (475/256))) (.leaf false (.secondMoment (473/256)))) (by decide +kernel)

theorem part1409 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, false), (6, true), (2, false), (1, false), (4, false), (0, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (15/8))) (.split 2 (.split 1 (.split 0 (.leaf false (.secondMoment (479/256))) (.leaf false (.secondMoment (477/256)))) (.split 0 (.split 5 (.leaf false (.secondMoment (239/128))) (.split 0 (.leaf false (.secondMoment (463/256))) (.leaf false (.secondMoment (463/256))))) (.leaf false (.secondMoment (59/32))))) (.leaf false (.secondMoment (241/128))))) (by decide +kernel)

theorem part1410 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, false), (6, true), (2, false), (1, false), (4, false), (0, true)]) :=
  sound _ (.leaf false (.secondMoment (233/128))) (by decide +kernel)

theorem part1411 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, false), (6, true), (2, false), (1, false), (4, true)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.secondMoment (465/256))) (.leaf false (.secondMoment (233/128)))) (.leaf false (.secondMoment (235/128)))) (by decide +kernel)

theorem part1412 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, false), (6, true), (2, false), (1, true), (4, false), (4, false)]) :=
  sound _ (.split 0 (.split 5 (.leaf false (.secondMoment (465/256))) (.split 6 (.leaf false (.firstMoment (1801/1024))) (.split 0 (.leaf false (.secondMoment (7/4))) (.leaf false (.firstMoment (433/256)))))) (.leaf false (.firstMoment (885/512)))) (by decide +kernel)

theorem part1413 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, false), (6, true), (2, false), (1, true), (4, false), (4, true), (0, false), (3, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (457/256))) (by decide +kernel)

theorem part1414 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, false), (6, true), (2, false), (1, true), (4, false), (4, true), (0, false), (3, false), (6, true), (5, false)]) :=
  sound _ (.split 2 (.split 0 (.split 4 (.leaf false (.secondMoment (465/256))) (.split 3 (.leaf false (.secondMoment (441/256))) (.leaf false (.secondMoment (221/128))))) (.leaf false (.secondMoment (461/256)))) (.leaf false (.firstMoment (931/512)))) (by decide +kernel)

theorem part1415 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, false), (6, true), (2, false), (1, true), (4, false), (4, true), (0, false), (3, false), (6, true), (5, true)]) :=
  sound _ (.split 0 (.split 4 (.leaf false (.secondMoment (443/256))) (.split 0 (.leaf false (.secondMoment (217/128))) (.leaf false (.secondMoment (433/256))))) (.leaf false (.secondMoment (55/32)))) (by decide +kernel)

theorem part1416 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, false), (6, true), (2, false), (1, true), (4, false), (4, true), (0, false), (3, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (469/256))) (by decide +kernel)

theorem part1417 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, false), (6, true), (2, false), (1, true), (4, false), (4, true), (0, false), (3, true), (6, true), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (113/64))) (.leaf false (.secondMoment (443/256)))) (by decide +kernel)

theorem part1418 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, false), (6, true), (2, false), (1, true), (4, false), (4, true), (0, false), (3, true), (6, true), (5, true)]) :=
  sound _ (.split 5 (.split 0 (.split 4 (.leaf false (.secondMoment (447/256))) (.leaf false (.secondMoment (437/256)))) (.leaf false (.secondMoment (7/4)))) (.leaf false (.secondMoment (109/64)))) (by decide +kernel)

theorem part1419 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, false), (6, true), (2, false), (1, true), (4, false), (4, true), (0, true)]) :=
  sound _ (.leaf false (.secondMoment (455/256))) (by decide +kernel)

theorem part1420 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, false), (6, true), (2, false), (1, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (409/256))) (.split 3 (.leaf false (.secondMoment (209/128))) (.leaf false (.secondMoment (211/128))))) (by decide +kernel)

theorem part1421 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (473/256))) (by decide +kernel)

theorem part1422 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (497/256))) (by decide +kernel)

theorem part1423 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (4, false), (2, false), (1, false), (3, false), (4, false)]) :=
  sound _ (.leaf false (.secondMoment (479/256))) (by decide +kernel)

theorem part1424 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (4, false), (2, false), (1, false), (3, false), (4, true), (0, false)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.firstMoment (955/512))) (.split 5 (.leaf false (.secondMoment (455/256))) (.split 0 (.split 5 (.split 0 (.leaf false (.secondMoment (451/256))) (.leaf false (.secondMoment (451/256)))) (.leaf false (.secondMoment (223/128)))) (.leaf false (.secondMoment (115/64)))))) (.leaf false (.secondMoment (243/128)))) (by decide +kernel)

theorem part1425 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (4, false), (2, false), (1, false), (3, false), (4, true), (0, true)]) :=
  sound _ (.leaf false (.secondMoment (117/64))) (by decide +kernel)

theorem part1426 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (4, false), (2, false), (1, false), (3, true), (4, false)]) :=
  sound _ (.leaf false (.secondMoment (245/128))) (by decide +kernel)

theorem part1427 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (4, false), (2, false), (1, false), (3, true), (4, true)]) :=
  sound _ (.split 0 (.split 4 (.leaf false (.secondMoment (31/16))) (.split 0 (.leaf false (.secondMoment (233/128))) (.leaf false (.secondMoment (463/256))))) (.leaf false (.secondMoment (479/256)))) (by decide +kernel)

theorem part1428 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (4, false), (2, false), (1, true), (3, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (239/128))) (.leaf false (.firstMoment (913/512)))) (by decide +kernel)

theorem part1429 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (4, false), (2, false), (1, true), (3, false), (4, true), (0, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (479/256))) (by decide +kernel)

theorem part1430 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (4, false), (2, false), (1, true), (3, false), (4, true), (0, false), (6, true), (5, false)]) :=
  sound _ (.leaf false (.secondMoment (441/256))) (by decide +kernel)

theorem part1431 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (4, false), (2, false), (1, true), (3, false), (4, true), (0, false), (6, true), (5, true)]) :=
  sound _ (.split 2 (.split 5 (.split 4 (.leaf false (.secondMoment (437/256))) (.leaf false (.firstMoment (401/256)))) (.split 0 (.leaf false (.firstMoment (1625/1024))) (.leaf false (.firstMoment (1621/1024))))) (.leaf false (.secondMoment (463/256)))) (by decide +kernel)

theorem part1432 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (4, false), (2, false), (1, true), (3, false), (4, true), (0, true)]) :=
  sound _ (.leaf false (.secondMoment (455/256))) (by decide +kernel)

theorem part1433 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (4, false), (2, false), (1, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.secondMoment (489/256))) (by decide +kernel)

theorem part1434 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (4, false), (2, false), (1, true), (3, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (489/256))) (.split 5 (.leaf false (.firstMoment (201/128))) (.split 0 (.split 4 (.leaf false (.secondMoment (7/4))) (.leaf false (.secondMoment (105/64)))) (.leaf false (.secondMoment (109/64)))))) (by decide +kernel)

theorem part1435 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (4, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (245/128))) (.leaf false (.secondMoment (473/256)))) (by decide +kernel)

theorem part1436 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (1579/1024))) (by decide +kernel)

theorem part1437 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, false), (1, true), (2, true), (1, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (55/32))) (.leaf false (.firstMoment (405/256)))) (by decide +kernel)

theorem part1438 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, true), (0, false), (0, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1439 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, true), (0, false), (0, false), (6, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (197/128))) (by decide +kernel)

theorem part1440 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, true), (0, false), (0, false), (6, true), (5, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1441 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, true), (0, false), (0, false), (6, true), (5, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1442 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, true), (0, false), (0, false), (6, true), (5, false), (6, true), (1, true), (2, false)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1443 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, true), (0, false), (0, false), (6, true), (5, false), (6, true), (1, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1444 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, true), (0, false), (0, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1445 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, true), (0, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1446 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, true), (0, false), (0, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1447 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1448 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, true), (5, true), (0, true), (6, true)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1449 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (113/64))) (.split 5 (.leaf false (.secondMoment (463/256))) (.leaf false (.secondMoment (461/256))))) (by decide +kernel)

theorem part1450 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, true), (2, false), (6, false), (4, false), (5, false)]) :=
  sound _ (.leaf true (.secondMoment (31/16))) (by decide +kernel)

theorem part1451 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, true), (2, false), (6, false), (4, false), (5, true)]) :=
  sound _ (.split 0 (.leaf true (.secondMoment (521/256))) (.leaf true (.secondMoment (517/256)))) (by decide +kernel)

theorem part1452 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, true), (2, false), (6, false), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 5)) (.leaf true (.secondMoment (483/256)))) (by decide +kernel)

theorem part1453 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, true), (2, false), (6, true), (4, false), (5, false)]) :=
  sound _ (.split 4 (.leaf true (.secondMoment (129/64))) (.leaf false (.secondMoment (487/256)))) (by decide +kernel)

theorem part1454 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, true), (2, false), (6, true), (4, false), (5, true)]) :=
  sound _ (.split 0 (.leaf true (.secondMoment (525/256))) (.leaf true (.grouped (863/512) (863/512) (1045/512)))) (by decide +kernel)

theorem part1455 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, true), (2, false), (6, true), (4, true), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf true (.secondMoment (493/256))) (.leaf true (.secondMoment (479/256))))) (by decide +kernel)

theorem part1456 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, true), (2, false), (6, true), (4, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1457 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, true), (2, true), (4, false), (0, false), (5, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.secondMoment (477/256))) (.leaf false (.secondMoment (477/256)))) (.leaf false (.secondMoment (473/256)))) (by decide +kernel)

theorem part1458 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, true), (2, true), (4, false), (0, false), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (523/256))) (.split 6 (.leaf false (.grouped (833/512) (685/512) (567/256))) (.leaf false (.grouped (809/512) (697/512) (557/256))))) (by decide +kernel)

theorem part1459 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, true), (2, true), (4, false), (0, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (839/512) (395/256) (271/128))) (by decide +kernel)

theorem part1460 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, true), (2, true), (4, false), (0, true), (1, true), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (1609/1024))) (.leaf false (.secondMoment (463/256)))) (by decide +kernel)

theorem part1461 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, true), (2, true), (4, false), (0, true), (1, true), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (807/512) (347/256) (257/128))) (.leaf false (.grouped (855/512) (173/128) (1139/512)))) (by decide +kernel)

theorem part1462 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, true), (2, true), (4, true), (4, false), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (117/64)))) (by decide +kernel)

theorem part1463 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, true), (2, true), (4, true), (4, false), (6, true), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (1547/1024))) (by decide +kernel)

theorem part1464 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, true), (2, true), (4, true), (4, false), (6, true), (5, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1465 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, false), (6, true), (2, true), (4, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1466 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (475/256))) (by decide +kernel)

theorem part1467 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, true), (4, false), (6, true), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (225/128))) (.leaf false (.firstMoment (1541/1024)))) (by decide +kernel)

theorem part1468 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, true), (4, false), (6, true), (5, true), (5, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (1573/1024))) (.leaf false (.firstMoment (1581/1024)))) (by decide +kernel)

theorem part1469 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, true), (4, false), (6, true), (5, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1470 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, true), (4, false), (6, true), (5, true), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.secondMoment (211/128))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1471 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, false), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1472 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, false), (4, false), (0, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (127/64))) (by decide +kernel)

theorem part1473 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, false), (4, false), (0, false), (1, false), (6, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (215/128) (805/512) (1077/512))) (.leaf true (.grouped (413/256) (413/256) (1071/512)))) (by decide +kernel)

theorem part1474 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, false), (4, false), (0, false), (1, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (495/256))) (.leaf false (.secondMoment (491/256)))) (by decide +kernel)

theorem part1475 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, false), (4, false), (0, false), (1, true), (6, true), (2, false)]) :=
  sound _ (.split 6 (.split 2 (.leaf false (.secondMoment (33/16))) (.leaf false (.secondMoment (65/32)))) (.split 0 (.leaf false (.grouped (219/128) (839/512) (1063/512))) (.leaf false (.secondMoment (259/128))))) (by decide +kernel)

theorem part1476 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, true), (1, false), (0, false), (5, false), (4, false), (3, false), (2, false), (0, true), (3, false), (4, false), (0, false), (1, true), (6, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (867/512) (719/512) (1095/512))) (.split 2 (.leaf false (.grouped (891/512) (357/256) (1107/512))) (.leaf false (.secondMoment (243/128))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
