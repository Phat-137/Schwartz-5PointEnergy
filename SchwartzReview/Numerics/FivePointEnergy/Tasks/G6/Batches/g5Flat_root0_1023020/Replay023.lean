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

theorem part1489 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, false), (2, false), (2, false), (1, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (505/256) (861/512) (259/128)))) (by decide +kernel)

theorem part1490 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, false), (2, false), (2, false), (1, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (521/256) (211/128) (967/512)))) (by decide +kernel)

theorem part1491 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, false), (2, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1492 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1493 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, false), (2, false), (4, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1494 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, false), (2, false), (4, false), (1, true), (2, false), (5, false)]) :=
  sound _ (.leaf true (.grouped (497/256) (205/128) (531/256))) (by decide +kernel)

theorem part1495 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, false), (2, false), (4, false), (1, true), (2, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1496 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, false), (2, false), (4, false), (1, true), (2, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (507/256) (395/256) (257/128))) (.leaf false (.grouped (63/32) (371/256) (1045/512)))) (by decide +kernel)

theorem part1497 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, false), (2, false), (4, false), (1, true), (2, true), (6, true)]) :=
  sound _ (.leaf true (.grouped (521/256) (463/256) (519/256))) (by decide +kernel)

theorem part1498 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, false), (2, false), (4, true), (1, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1499 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, false), (2, false), (4, true), (1, true), (5, false), (6, false)]) :=
  sound _ (.leaf true (.grouped (127/64) (729/512) (1049/512))) (by decide +kernel)

theorem part1500 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, false), (2, false), (4, true), (1, true), (5, false), (6, true)]) :=
  sound _ (.leaf true (.grouped (133/64) (463/256) (985/512))) (by decide +kernel)

theorem part1501 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, false), (2, false), (4, true), (1, true), (5, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1502 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, false), (2, true), (4, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1503 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, false), (2, true), (4, false), (1, true), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1504 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, false), (2, true), (4, false), (1, true), (3, true), (5, false)]) :=
  sound _ (.leaf true (.grouped (1035/512) (93/64) (1021/512))) (by decide +kernel)

theorem part1505 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, false), (2, true), (4, false), (1, true), (3, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1506 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, false), (2, true), (4, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1507 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, false), (2, true), (4, true), (1, true), (5, false)]) :=
  sound _ (.leaf true (.grouped (129/64) (89/64) (523/256))) (by decide +kernel)

theorem part1508 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, false), (2, true), (4, true), (1, true), (5, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1509 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, false), (3, true), (4, true), (2, true)]) :=
  sound _ (.split 4 (.leaf true (.firstMoment (3/2))) (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf true (.grouped (135/64) (703/512) (1037/512))))) (by decide +kernel)

theorem part1510 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1511 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, false), (4, false), (2, false), (6, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (531/256) (395/256) (493/256))) (.split 0 (.leaf false (.grouped (983/512) (767/512) (265/128))) (.leaf false (.grouped (503/256) (735/512) (263/128))))) (by decide +kernel)

theorem part1512 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, false), (4, false), (2, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (983/512) (793/512) (533/256))) (.leaf false (.grouped (503/256) (793/512) (1059/512)))) (by decide +kernel)

theorem part1513 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, false), (4, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (499/256) (769/512) (123/64))) (by decide +kernel)

theorem part1514 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, false), (4, false), (2, true), (1, true), (6, false), (0, false)]) :=
  sound _ (.split 5 (.leaf false (.grouped (1023/512) (755/512) (269/128))) (.leaf false (.grouped (1047/512) (707/512) (999/512)))) (by decide +kernel)

theorem part1515 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, false), (4, false), (2, true), (1, true), (6, false), (0, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (499/256) (755/512) (1055/512))) (.leaf false (.grouped (521/256) (755/512) (525/256)))) (by decide +kernel)

theorem part1516 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, false), (4, false), (2, true), (1, true), (6, false), (0, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (535/256) (707/512) (495/256))) (by decide +kernel)

theorem part1517 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, false), (4, false), (2, true), (1, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (983/512) (781/512) (533/256))) (.leaf false (.grouped (503/256) (781/512) (529/256)))) (by decide +kernel)

theorem part1518 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, false), (4, true), (2, false), (6, false)]) :=
  sound _ (.split 1 (.leaf true (.grouped (539/256) (789/512) (981/512))) (.split 1 (.leaf true (.grouped (507/256) (193/128) (491/256))) (.leaf true (.grouped (507/256) (365/256) (523/256))))) (by decide +kernel)

theorem part1519 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, false), (4, true), (2, false), (6, true)]) :=
  sound _ (.leaf true (.grouped (507/256) (793/512) (527/256))) (by decide +kernel)

theorem part1520 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, false), (4, true), (2, true), (1, false)]) :=
  sound _ (.leaf true (.grouped (507/256) (769/512) (261/128))) (by decide +kernel)

theorem part1521 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, false), (4, true), (2, true), (1, true), (6, false), (5, false), (2, false)]) :=
  sound _ (.leaf true (.grouped (483/256) (709/512) (263/128))) (by decide +kernel)

theorem part1522 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, false), (4, true), (2, true), (1, true), (6, false), (5, false), (2, true)]) :=
  sound _ (.split 1 (.leaf true (.grouped (507/256) (373/256) (245/128))) (.leaf true (.grouped (507/256) (183/128) (261/128)))) (by decide +kernel)

theorem part1523 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, false), (4, true), (2, true), (1, true), (6, false), (5, true)]) :=
  sound _ (.leaf true (.grouped (539/256) (707/512) (491/256))) (by decide +kernel)

theorem part1524 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, false), (4, true), (2, true), (1, true), (6, true)]) :=
  sound _ (.leaf true (.grouped (507/256) (717/512) (1053/512))) (by decide +kernel)

theorem part1525 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, true), (4, false), (6, false), (5, false), (2, false), (6, false), (1, false)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (1723/1024))) (.split 0 (.split 4 (.leaf false (.grouped (489/256) (391/256) (1039/512))) (.split 4 (.split 0 (.leaf false (.grouped (487/256) (391/256) (1007/512))) (.leaf false (.grouped (509/256) (375/256) (533/256)))) (.leaf true (.grouped (247/128) (375/256) (1031/512))))) (.split 4 (.leaf false (.grouped (1009/512) (375/256) (1039/512))) (.split 1 (.leaf false (.grouped (63/32) (785/512) (527/256))) (.split 3 (.leaf false (.grouped (1015/512) (715/512) (527/256))) (.split 0 (.leaf false (.grouped (1029/512) (747/512) (265/128))) (.leaf false (.grouped (251/128) (747/512) (529/256))))))))) (by decide +kernel)

theorem part1526 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, true), (4, false), (6, false), (5, false), (2, false), (6, false), (1, true)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (921/512))) (.split 0 (.split 2 (.leaf false (.grouped (983/512) (95/64) (1001/512))) (.split 3 (.leaf true (.grouped (33/16) (347/256) (507/256))) (.split 4 (.split 5 (.split 0 (.leaf false (.grouped (485/256) (377/256) (1013/512))) (.leaf false (.grouped (491/256) (377/256) (1009/512)))) (.leaf false (.grouped (489/256) (759/512) (1009/512)))) (.split 3 (.leaf true (.grouped (1053/512) (347/256) (251/128))) (.split 4 (.split 5 (.split 0 (.leaf true (.grouped (487/256) (377/256) (1009/512))) (.leaf false (.grouped (491/256) (377/256) (503/256)))) (.leaf false (.grouped (489/256) (759/512) (503/256)))) (.split 5 (.split 1 (.leaf true (.grouped (247/128) (755/512) (1001/512))) (.leaf false (.grouped (123/64) (753/512) (501/256)))) (.leaf true (.grouped (263/128) (695/512) (1001/512))))))))) (.split 2 (.leaf false (.grouped (475/256) (47/32) (1001/512))) (.split 4 (.split 3 (.leaf false (.grouped (1073/512) (347/256) (999/512))) (.split 0 (.leaf false (.grouped (989/512) (379/256) (503/256))) (.leaf false (.grouped (1061/512) (347/256) (1003/512))))) (.split 3 (.split 0 (.leaf false (.grouped (15/8) (371/256) (497/256))) (.leaf false (.grouped (1019/512) (363/256) (495/256)))) (.split 5 (.split 2 (.leaf false (.grouped (953/512) (747/512) (249/128))) (.split 6 (.split 4 (.leaf false (.grouped (997/512) (23/16) (999/512))) (.split 0 (.leaf false (.grouped (999/512) (23/16) (249/128))) (.leaf false (.grouped (1071/512) (21/16) (993/512))))) (.split 0 (.leaf false (.grouped (997/512) (189/128) (999/512))) (.leaf false (.grouped (267/128) (173/128) (997/512)))))) (.split 0 (.leaf false (.grouped (965/512) (759/512) (965/512))) (.leaf false (.grouped (251/128) (759/512) (995/512)))))))))) (by decide +kernel)

theorem part1527 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, true), (4, false), (6, false), (5, false), (2, false), (6, true)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (1833/1024))) (.split 1 (.split 3 (.leaf true (.grouped (507/256) (759/512) (995/512))) (.split 1 (.leaf false (.grouped (991/512) (381/256) (1063/512))) (.split 0 (.split 0 (.leaf false (.grouped (1039/512) (189/128) (63/32))) (.leaf false (.grouped (987/512) (189/128) (251/128)))) (.leaf false (.grouped (999/512) (189/128) (133/64)))))) (.split 0 (.split 2 (.leaf false (.grouped (1047/512) (3/2) (503/256))) (.split 3 (.leaf true (.grouped (33/16) (735/512) (1015/512))) (.split 3 (.leaf true (.grouped (263/128) (735/512) (63/32))) (.split 4 (.split 0 (.leaf false (.grouped (517/256) (735/512) (1015/512))) (.leaf false (.grouped (521/256) (735/512) (1013/512)))) (.split 5 (.split 4 (.leaf true (.grouped (947/512) (191/128) (505/256))) (.leaf true (.grouped (263/128) (183/128) (1005/512)))) (.leaf false (.grouped (949/512) (3/2) (975/512)))))))) (.split 2 (.leaf false (.grouped (535/256) (3/2) (499/256))) (.split 4 (.split 0 (.leaf false (.grouped (993/512) (735/512) (1007/512))) (.leaf false (.grouped (251/128) (735/512) (1003/512)))) (.split 3 (.leaf false (.grouped (1015/512) (735/512) (249/128))) (.split 5 (.split 1 (.leaf false (.grouped (969/512) (187/128) (129/64))) (.leaf false (.grouped (953/512) (373/256) (509/256)))) (.leaf false (.grouped (1001/512) (23/16) (125/64)))))))))) (by decide +kernel)

theorem part1528 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, true), (4, false), (6, false), (5, true), (5, false), (6, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (975/512) (753/512) (939/512))) (.leaf false (.grouped (987/512) (753/512) (467/256)))) (by decide +kernel)

theorem part1529 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, true), (4, false), (6, false), (5, true), (5, false), (6, false), (0, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (503/256) (363/256) (495/256))) (by decide +kernel)

theorem part1530 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, true), (4, false), (6, false), (5, true), (5, false), (6, false), (0, true), (2, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (993/512) (721/512) (937/512))) (.leaf false (.grouped (251/128) (753/512) (931/512)))) (by decide +kernel)

theorem part1531 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, true), (4, false), (6, false), (5, true), (5, false), (6, false), (0, true), (2, true), (4, true), (1, false)]) :=
  sound _ (.leaf true (.grouped (975/512) (189/128) (959/512))) (by decide +kernel)

theorem part1532 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, true), (4, false), (6, false), (5, true), (5, false), (6, false), (0, true), (2, true), (4, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (121/64) (373/256) (29/16))) (.leaf false (.grouped (239/128) (377/256) (931/512)))) (by decide +kernel)

theorem part1533 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, true), (4, false), (6, false), (5, true), (5, false), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1013/512) (761/512) (931/512))) (.split 3 (.leaf true (.grouped (491/256) (761/512) (465/256))) (.split 2 (.leaf false (.grouped (991/512) (383/256) (935/512))) (.split 5 (.split 0 (.leaf false (.grouped (983/512) (383/256) (955/512))) (.split 0 (.leaf false (.grouped (995/512) (379/256) (1001/512))) (.leaf false (.grouped (501/256) (379/256) (499/256))))) (.leaf false (.grouped (991/512) (763/512) (467/256))))))) (by decide +kernel)

theorem part1534 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, true), (4, false), (6, false), (5, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (199/128))) (.leaf false (.grouped (503/256) (785/512) (987/512)))) (by decide +kernel)

theorem part1535 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, true), (4, false), (6, true), (2, false)]) :=
  sound _ (.split 3 (.leaf true (.grouped (543/256) (827/512) (253/128))) (.split 0 (.split 5 (.split 3 (.leaf true (.grouped (33/16) (817/512) (509/256))) (.split 3 (.leaf true (.grouped (247/128) (753/512) (505/256))) (.split 1 (.leaf false (.grouped (979/512) (189/128) (65/32))) (.split 4 (.leaf false (.grouped (487/256) (763/512) (127/64))) (.split 4 (.split 0 (.leaf false (.grouped (463/256) (763/512) (507/256))) (.leaf false (.grouped (491/256) (747/512) (253/128)))) (.leaf true (.grouped (247/128) (747/512) (1009/512)))))))) (.leaf false (.grouped (983/512) (767/512) (503/256)))) (.split 5 (.split 2 (.leaf false (.grouped (479/256) (755/512) (1001/512))) (.split 1 (.split 0 (.leaf false (.grouped (499/256) (185/128) (1003/512))) (.leaf false (.grouped (505/256) (185/128) (125/64)))) (.split 3 (.leaf false (.grouped (507/256) (731/512) (501/256))) (.split 4 (.leaf false (.grouped (993/512) (731/512) (505/256))) (.split 0 (.leaf false (.grouped (949/512) (747/512) (503/256))) (.leaf false (.grouped (251/128) (731/512) (1005/512)))))))) (.leaf false (.grouped (503/256) (767/512) (467/256)))))) (by decide +kernel)

theorem part1536 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, true), (4, false), (6, true), (2, true), (0, true), (5, false), (1, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (503/256) (755/512) (531/256))) (.split 3 (.leaf false (.grouped (1085/512) (747/512) (499/256))) (.split 4 (.split 3 (.leaf false (.grouped (1009/512) (747/512) (267/128))) (.split 0 (.leaf false (.grouped (989/512) (747/512) (537/256))) (.leaf false (.grouped (997/512) (747/512) (63/32))))) (.split 0 (.split 2 (.leaf false (.grouped (125/64) (367/256) (1067/512))) (.split 4 (.leaf false (.grouped (989/512) (737/512) (1053/512))) (.leaf true (.grouped (999/512) (729/512) (1051/512))))) (.split 2 (.leaf false (.grouped (253/128) (367/256) (1063/512))) (.split 0 (.leaf false (.grouped (125/64) (737/512) (33/16))) (.leaf true (.grouped (1013/512) (729/512) (531/256))))))))) (by decide +kernel)

theorem part1537 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, true), (4, false), (6, true), (2, true), (0, true), (5, false), (1, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (135/64) (185/128) (251/128))) (.split 3 (.split 3 (.leaf true (.grouped (135/64) (185/128) (251/128))) (.split 6 (.split 2 (.leaf false (.grouped (1069/512) (185/128) (503/256))) (.split 5 (.split 1 (.leaf false (.grouped (973/512) (733/512) (1037/512))) (.split 0 (.leaf false (.grouped (961/512) (369/256) (63/32))) (.leaf false (.grouped (1073/512) (349/256) (1005/512))))) (.leaf false (.grouped (949/512) (93/64) (989/512))))) (.leaf false (.grouped (957/512) (745/512) (63/32))))) (.split 6 (.split 5 (.split 1 (.split 2 (.leaf false (.grouped (961/512) (369/256) (1041/512))) (.split 1 (.leaf false (.grouped (1009/512) (375/256) (65/32))) (.split 0 (.split 3 (.leaf false (.grouped (961/512) (731/512) (521/256))) (.leaf false (.grouped (1001/512) (747/512) (261/128)))) (.leaf false (.grouped (997/512) (731/512) (65/32)))))) (.split 6 (.split 2 (.leaf false (.grouped (961/512) (757/512) (505/256))) (.split 0 (.split 4 (.split 3 (.leaf false (.grouped (31/16) (47/32) (253/128))) (.leaf false (.grouped (123/64) (47/32) (507/256)))) (.split 3 (.leaf false (.grouped (497/256) (47/32) (505/256))) (.split 6 (.split 0 (.leaf false (.grouped (123/64) (373/256) (1013/512))) (.leaf false (.grouped (247/128) (373/256) (1011/512)))) (.leaf false (.grouped (493/256) (757/512) (1013/512)))))) (.split 3 (.leaf false (.grouped (1001/512) (43/32) (1007/512))) (.leaf false (.grouped (993/512) (47/32) (505/256)))))) (.split 2 (.leaf false (.grouped (1057/512) (373/256) (1011/512))) (.split 0 (.split 3 (.leaf false (.grouped (1057/512) (177/128) (1011/512))) (.split 0 (.leaf false (.grouped (123/64) (193/128) (507/256))) (.leaf false (.grouped (1051/512) (177/128) (1013/512))))) (.leaf false (.grouped (997/512) (185/128) (505/256))))))) (.split 5 (.split 2 (.leaf false (.grouped (945/512) (755/512) (489/256))) (.split 0 (.split 6 (.leaf false (.grouped (989/512) (189/128) (489/256))) (.leaf false (.grouped (989/512) (97/64) (1011/512)))) (.split 0 (.leaf false (.grouped (995/512) (367/256) (977/512))) (.leaf false (.grouped (999/512) (383/256) (63/32)))))) (.leaf false (.grouped (961/512) (755/512) (61/32))))) (.split 2 (.leaf false (.grouped (961/512) (187/128) (1011/512))) (.split 5 (.split 0 (.split 3 (.leaf false (.grouped (1057/512) (185/128) (253/128))) (.leaf false (.grouped (945/512) (189/128) (507/256)))) (.leaf false (.grouped (997/512) (185/128) (505/256)))) (.split 0 (.leaf false (.grouped (1053/512) (93/64) (253/128))) (.leaf false (.grouped (1061/512) (93/64) (505/256))))))))) (by decide +kernel)

theorem part1538 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, false), (2, false), (1, true), (4, false), (6, true), (2, true), (0, true), (5, false), (1, true), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 4 (.split 3 (.split 3 (.leaf true (.grouped (271/128) (185/128) (1001/512))) (.split 6 (.split 5 (.split 2 (.leaf false (.grouped (1073/512) (737/512) (251/128))) (.split 1 (.leaf true (.grouped (493/256) (733/512) (513/256))) (.split 0 (.leaf true (.grouped (973/512) (365/256) (1005/512))) (.leaf false (.grouped (1077/512) (349/256) (501/256)))))) (.leaf true (.grouped (481/256) (369/256) (987/512)))) (.leaf true (.grouped (489/256) (729/512) (503/256))))) (.split 6 (.split 5 (.split 1 (.split 2 (.split 0 (.leaf false (.grouped (481/256) (369/256) (65/32))) (.leaf false (.grouped (1065/512) (369/256) (503/256)))) (.split 6 (.split 1 (.leaf false (.grouped (1005/512) (187/128) (1037/512))) (.split 0 (.split 3 (.leaf false (.grouped (499/256) (753/512) (1007/512))) (.leaf false (.grouped (483/256) (745/512) (1025/512)))) (.leaf false (.grouped (985/512) (753/512) (1037/512))))) (.split 0 (.split 0 (.leaf false (.grouped (15/8) (743/512) (1041/512))) (.leaf false (.grouped (241/128) (743/512) (63/32)))) (.leaf false (.grouped (969/512) (743/512) (503/256)))))) (.split 2 (.split 3 (.leaf false (.grouped (1065/512) (735/512) (1007/512))) (.leaf false (.grouped (477/256) (743/512) (1025/512)))) (.split 6 (.split 3 (.split 1 (.split 0 (.leaf false (.grouped (491/256) (47/32) (1039/512))) (.leaf false (.grouped (1005/512) (47/32) (251/128)))) (.leaf false (.grouped (969/512) (751/512) (519/256)))) (.split 0 (.split 5 (.leaf false (.grouped (495/256) (751/512) (1009/512))) (.split 0 (.leaf false (.grouped (247/128) (47/32) (979/512))) (.leaf false (.grouped (31/16) (47/32) (1009/512))))) (.split 0 (.leaf false (.grouped (249/128) (47/32) (63/32))) (.leaf false (.grouped (999/512) (47/32) (503/256)))))) (.split 1 (.split 3 (.leaf false (.grouped (969/512) (185/128) (1039/512))) (.split 0 (.leaf false (.grouped (479/256) (185/128) (1011/512))) (.leaf false (.grouped (1061/512) (177/128) (1009/512))))) (.split 0 (.leaf false (.grouped (481/256) (739/512) (521/256))) (.leaf false (.grouped (1065/512) (707/512) (1007/512)))))))) (.split 0 (.split 2 (.leaf false (.grouped (529/256) (741/512) (63/32))) (.split 6 (.split 3 (.leaf false (.grouped (499/256) (379/256) (1007/512))) (.leaf false (.grouped (467/256) (375/256) (977/512)))) (.leaf false (.grouped (469/256) (377/256) (985/512))))) (.split 6 (.split 0 (.leaf false (.grouped (967/512) (93/64) (487/256))) (.leaf false (.grouped (971/512) (93/64) (1005/512)))) (.leaf false (.grouped (969/512) (191/128) (975/512)))))) (.split 1 (.split 2 (.leaf false (.grouped (997/512) (781/512) (1009/512))) (.split 0 (.leaf false (.grouped (481/256) (93/64) (521/256))) (.leaf false (.grouped (1065/512) (93/64) (63/32))))) (.split 2 (.leaf false (.grouped (965/512) (373/256) (505/256))) (.split 3 (.leaf false (.grouped (969/512) (741/512) (2/1))) (.split 0 (.leaf false (.grouped (479/256) (741/512) (257/128))) (.leaf false (.grouped (1061/512) (741/512) (505/256))))))))) (.split 5 (.split 0 (.split 6 (.split 5 (.leaf true (.grouped (967/512) (749/512) (939/512))) (.split 6 (.split 0 (.leaf true (.grouped (995/512) (193/128) (941/512))) (.leaf true (.grouped (953/512) (189/128) (939/512)))) (.leaf true (.grouped (967/512) (95/64) (471/256))))) (.leaf true (.grouped (967/512) (379/256) (975/512)))) (.split 6 (.split 3 (.leaf true (.grouped (509/256) (367/256) (967/512))) (.split 5 (.leaf false (.grouped (1007/512) (717/512) (937/512))) (.split 3 (.leaf false (.grouped (1011/512) (359/256) (937/512))) (.leaf false (.grouped (1003/512) (375/256) (939/512)))))) (.split 0 (.leaf true (.grouped (1071/512) (379/256) (1005/512))) (.leaf true (.grouped (253/128) (379/256) (1003/512)))))) (.split 3 (.leaf true (.grouped (509/256) (741/512) (969/512))) (.split 6 (.split 1 (.split 2 (.leaf false (.grouped (1003/512) (371/256) (251/128))) (.split 5 (.split 1 (.leaf false (.grouped (971/512) (23/16) (259/128))) (.split 0 (.leaf false (.grouped (967/512) (367/256) (503/256))) (.leaf false (.grouped (1071/512) (351/256) (1003/512))))) (.leaf false (.grouped (1003/512) (353/256) (251/128))))) (.split 2 (.leaf false (.grouped (1067/512) (739/512) (251/128))) (.split 1 (.split 0 (.leaf false (.grouped (967/512) (367/256) (1037/512))) (.leaf false (.grouped (1007/512) (367/256) (1067/512)))) (.leaf false (.grouped (1035/512) (733/512) (1067/512)))))) (.split 0 (.leaf false (.grouped (967/512) (381/256) (61/32))) (.leaf false (.grouped (1071/512) (381/256) (503/256))))))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
