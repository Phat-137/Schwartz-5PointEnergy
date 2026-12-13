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

theorem part2345 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, false), (0, false), (4, false), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 2 (.split 0 (.leaf false (.grouped (505/256) (383/256) (1073/512))) (.leaf false (.grouped (65/32) (383/256) (259/128)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2346 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, false), (0, false), (4, true)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (3/2))) (.split 2 (.split 0 (.leaf true (.grouped (1003/512) (377/256) (1031/512))) (.leaf false (.grouped (65/32) (377/256) (1051/512)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2347 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, false), (0, true), (4, false), (3, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1061/512) (709/512) (1043/512))) (.leaf false (.grouped (67/32) (709/512) (63/32)))) (by decide +kernel)

theorem part2348 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, false), (0, true), (4, false), (3, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2349 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, false), (0, true), (4, false), (3, true)]) :=
  sound _ (.split 2 (.split 1 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.grouped (1051/512) (375/256) (1023/512))) (.leaf false (.grouped (1033/512) (359/256) (255/128)))) (.leaf false (.grouped (255/128) (359/256) (1009/512))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2350 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, false), (0, true), (4, true)]) :=
  sound _ (.split 2 (.split 0 (.split 0 (.leaf false (.grouped (1045/512) (359/256) (261/128))) (.leaf false (.grouped (1059/512) (359/256) (521/256)))) (.leaf false (.grouped (531/256) (351/256) (1049/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2351 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, true), (4, false), (0, false), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2352 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, true), (4, false), (0, false), (5, true), (6, false)]) :=
  sound _ (.split 2 (.split 1 (.leaf false (.grouped (907/512) (393/256) (1081/512))) (.split 0 (.split 2 (.split 0 (.leaf false (.grouped (219/128) (371/256) (263/128))) (.leaf false (.grouped (223/128) (371/256) (1047/512)))) (.leaf false (.grouped (221/128) (351/256) (1059/512)))) (.split 3 (.leaf false (.grouped (911/512) (45/32) (535/256))) (.leaf false (.grouped (889/512) (47/32) (1041/512)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2353 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, true), (4, false), (0, false), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2354 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, true), (4, false), (0, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 6 (.split 2 (.split 1 (.leaf false (.grouped (923/512) (393/256) (127/64))) (.split 1 (.leaf false (.grouped (939/512) (363/256) (1047/512))) (.split 0 (.leaf false (.grouped (455/256) (345/256) (515/256))) (.leaf false (.grouped (121/64) (345/256) (1021/512)))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2355 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2356 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, false), (4, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.secondMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2357 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, true)]) :=
  sound _ (.split 4 (.split 6 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2358 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, true), (0, false), (6, false), (3, false), (0, false)]) :=
  sound _ (.split 5 (.split 4 (.split 3 (.leaf false (.grouped (1021/512) (49/32) (1017/512))) (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2359 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, true), (0, false), (6, false), (3, false), (0, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (61/32) (205/128) (63/32))) (.split 2 (.split 6 (.leaf false (.grouped (481/256) (737/512) (1021/512))) (.leaf false (.grouped (61/32) (805/512) (1015/512)))) (.leaf false (.grouped (61/32) (715/512) (515/256))))) (by decide +kernel)

theorem part2360 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, true), (0, false), (6, false), (3, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2361 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, true), (0, false), (6, true), (3, false), (3, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (249/128) (201/128) (129/64))) (.leaf true (.grouped (503/256) (195/128) (1049/512)))) (by decide +kernel)

theorem part2362 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, true), (0, false), (6, true), (3, false), (3, true)]) :=
  sound _ (.split 5 (.split 4 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2363 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, true), (0, false), (6, true), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2364 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, true), (0, true), (6, false), (3, false), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (251/128) (205/128) (251/128))) (.split 2 (.split 6 (.leaf false (.grouped (495/256) (737/512) (1013/512))) (.leaf false (.grouped (243/128) (805/512) (63/32)))) (.leaf false (.grouped (251/128) (715/512) (1021/512))))) (by decide +kernel)

theorem part2365 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, true), (0, true), (6, false), (3, false), (0, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1031/512) (205/128) (1001/512))) (.split 2 (.split 0 (.leaf false (.grouped (31/16) (799/512) (995/512))) (.leaf false (.grouped (1005/512) (799/512) (31/16)))) (.leaf false (.grouped (1031/512) (715/512) (507/256))))) (by decide +kernel)

theorem part2366 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, true), (0, true), (6, false), (3, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2367 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, true), (0, true), (6, true), (3, false), (3, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (261/128) (99/64) (517/256))) (.leaf false (.grouped (1071/512) (99/64) (1033/512)))) (.leaf false (.grouped (1073/512) (47/32) (1045/512)))) (by decide +kernel)

theorem part2368 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, true), (0, true), (6, true), (3, false), (3, true)]) :=
  sound _ (.split 5 (.split 4 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2369 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, true), (0, true), (6, true), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2370 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, false), (4, false), (0, false), (1, true), (2, false), (3, false), (4, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (59/32) (99/64) (509/256))) (.split 0 (.split 6 (.split 5 (.split 0 (.leaf false (.grouped (241/128) (93/64) (1025/512))) (.leaf false (.grouped (235/128) (85/64) (511/256)))) (.leaf false (.grouped (117/64) (749/512) (1023/512)))) (.split 5 (.leaf false (.grouped (119/64) (781/512) (2/1))) (.leaf false (.grouped (117/64) (769/512) (2/1))))) (.split 6 (.leaf false (.grouped (951/512) (191/128) (509/256))) (.leaf false (.grouped (951/512) (3/2) (1019/512)))))) (by decide +kernel)

theorem part2371 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, false), (4, false), (0, false), (1, true), (2, false), (3, false), (4, true), (6, false), (3, false)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (961/512) (717/512) (63/32))) (.split 5 (.split 4 (.split 0 (.leaf false (.grouped (485/256) (99/64) (1015/512))) (.leaf false (.grouped (481/256) (93/64) (253/128)))) (.split 1 (.split 0 (.leaf false (.grouped (121/64) (777/512) (1025/512))) (.leaf false (.grouped (121/64) (777/512) (503/256)))) (.leaf false (.grouped (241/128) (387/256) (63/32))))) (.split 0 (.leaf false (.grouped (957/512) (781/512) (1011/512))) (.leaf false (.grouped (965/512) (749/512) (63/32)))))) (.split 2 (.leaf false (.grouped (1041/512) (717/512) (1003/512))) (.split 5 (.split 0 (.split 4 (.leaf false (.grouped (485/256) (93/64) (1009/512))) (.leaf false (.grouped (59/32) (95/64) (247/128)))) (.leaf false (.grouped (965/512) (97/64) (501/256)))) (.split 0 (.leaf false (.grouped (973/512) (749/512) (1005/512))) (.leaf false (.grouped (981/512) (685/512) (1003/512))))))) (by decide +kernel)

theorem part2372 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, false), (4, false), (0, false), (1, true), (2, false), (3, false), (4, true), (6, false), (3, true), (5, false)]) :=
  sound _ (.split 4 (.split 0 (.split 5 (.leaf false (.grouped (925/512) (791/512) (495/256))) (.split 0 (.leaf false (.grouped (905/512) (793/512) (977/512))) (.leaf false (.grouped (929/512) (793/512) (495/256))))) (.leaf false (.grouped (237/128) (99/64) (1001/512)))) (.split 0 (.split 4 (.leaf false (.grouped (469/256) (25/16) (987/512))) (.leaf false (.grouped (467/256) (99/64) (127/64)))) (.leaf false (.grouped (947/512) (99/64) (979/512))))) (by decide +kernel)

theorem part2373 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, false), (4, false), (0, false), (1, true), (2, false), (3, false), (4, true), (6, false), (3, true), (5, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (29/16) (783/512) (499/256))) (.split 0 (.split 5 (.split 0 (.leaf false (.grouped (917/512) (787/512) (973/512))) (.leaf false (.grouped (933/512) (779/512) (493/256)))) (.leaf false (.grouped (929/512) (751/512) (1019/512)))) (.split 0 (.leaf false (.grouped (233/128) (781/512) (983/512))) (.leaf false (.grouped (237/128) (781/512) (1013/512)))))) (by decide +kernel)

theorem part2374 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, false), (4, false), (0, false), (1, true), (2, false), (3, false), (4, true), (6, true), (3, false)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (961/512) (369/256) (1009/512))) (.split 1 (.split 5 (.split 4 (.leaf false (.grouped (479/256) (765/512) (507/256))) (.split 0 (.leaf false (.grouped (15/8) (765/512) (1011/512))) (.leaf false (.grouped (121/64) (765/512) (63/32))))) (.leaf false (.grouped (961/512) (385/256) (1011/512)))) (.split 4 (.split 0 (.leaf false (.grouped (485/256) (399/256) (127/64))) (.leaf false (.grouped (481/256) (383/256) (507/256)))) (.leaf false (.grouped (249/128) (383/256) (537/256)))))) (.split 5 (.split 1 (.leaf false (.grouped (977/512) (391/256) (1037/512))) (.leaf false (.grouped (977/512) (779/512) (519/256)))) (.leaf false (.grouped (961/512) (393/256) (495/256))))) (by decide +kernel)

theorem part2375 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, false), (4, false), (0, false), (1, true), (2, false), (3, false), (4, true), (6, true), (3, true)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (929/512) (401/256) (509/256))) (.split 5 (.split 4 (.split 1 (.leaf false (.grouped (957/512) (797/512) (2/1))) (.leaf false (.grouped (957/512) (795/512) (1025/512)))) (.split 0 (.leaf false (.grouped (29/16) (765/512) (247/128))) (.leaf false (.grouped (117/64) (765/512) (509/256))))) (.split 0 (.split 0 (.leaf false (.grouped (923/512) (769/512) (495/256))) (.leaf false (.grouped (927/512) (769/512) (989/512)))) (.leaf false (.grouped (925/512) (785/512) (987/512)))))) (.split 2 (.leaf false (.grouped (59/32) (369/256) (1013/512))) (.split 5 (.split 4 (.leaf false (.grouped (235/128) (765/512) (1019/512))) (.leaf false (.grouped (947/512) (765/512) (1013/512)))) (.split 0 (.leaf false (.grouped (235/128) (769/512) (985/512))) (.leaf false (.grouped (237/128) (769/512) (1015/512))))))) (by decide +kernel)

theorem part2376 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, false), (4, false), (0, false), (1, true), (2, false), (3, true), (4, false)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (929/512) (99/64) (65/32))) (.split 6 (.split 3 (.split 0 (.leaf false (.grouped (119/64) (199/128) (1041/512))) (.leaf false (.grouped (119/64) (195/128) (519/256)))) (.leaf false (.grouped (959/512) (195/128) (525/256)))) (.split 3 (.split 0 (.leaf false (.grouped (59/32) (25/16) (65/32))) (.leaf false (.grouped (119/64) (3/2) (519/256)))) (.leaf false (.grouped (943/512) (25/16) (1049/512)))))) (.split 3 (.split 6 (.leaf false (.grouped (233/128) (199/128) (1033/512))) (.leaf false (.grouped (233/128) (49/32) (1033/512)))) (.leaf false (.grouped (463/256) (411/256) (1043/512))))) (by decide +kernel)

theorem part2377 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, false), (4, false), (0, false), (1, true), (2, false), (3, true), (4, true), (5, false), (4, false)]) :=
  sound _ (.split 3 (.split 2 (.leaf false (.grouped (449/256) (197/128) (995/512))) (.split 5 (.leaf false (.grouped (457/256) (393/256) (981/512))) (.split 0 (.split 0 (.leaf false (.grouped (459/256) (803/512) (987/512))) (.leaf false (.grouped (447/256) (755/512) (969/512)))) (.leaf false (.grouped (453/256) (787/512) (965/512)))))) (.split 0 (.leaf false (.grouped (885/512) (803/512) (489/256))) (.leaf false (.grouped (933/512) (771/512) (1037/512))))) (by decide +kernel)

theorem part2378 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, false), (4, false), (0, false), (1, true), (2, false), (3, true), (4, true), (5, false), (4, true)]) :=
  sound _ (.split 3 (.split 6 (.split 0 (.leaf false (.secondMoment (467/256))) (.leaf false (.secondMoment (465/256)))) (.leaf false (.grouped (905/512) (813/512) (959/512)))) (.leaf false (.secondMoment (465/256)))) (by decide +kernel)

theorem part2379 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, false), (4, false), (0, false), (1, true), (2, false), (3, true), (4, true), (5, true), (6, false)]) :=
  sound _ (.split 0 (.split 5 (.split 4 (.split 0 (.leaf false (.grouped (899/512) (763/512) (61/32))) (.leaf false (.grouped (923/512) (795/512) (503/256)))) (.leaf false (.grouped (895/512) (795/512) (121/64)))) (.leaf false (.grouped (915/512) (807/512) (985/512)))) (.split 5 (.split 4 (.leaf false (.grouped (887/512) (795/512) (485/256))) (.leaf false (.grouped (895/512) (763/512) (963/512)))) (.leaf false (.grouped (907/512) (807/512) (241/128))))) (by decide +kernel)

theorem part2380 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, false), (4, false), (0, false), (1, true), (2, false), (3, true), (4, true), (5, true), (6, true)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (907/512) (803/512) (125/64))) (.split 5 (.split 4 (.split 0 (.leaf false (.grouped (899/512) (767/512) (489/256))) (.leaf false (.grouped (939/512) (799/512) (1007/512)))) (.leaf false (.grouped (911/512) (767/512) (485/256)))) (.leaf false (.grouped (923/512) (803/512) (1003/512))))) (.split 5 (.split 4 (.leaf false (.grouped (887/512) (49/32) (485/256))) (.leaf false (.grouped (895/512) (49/32) (241/128)))) (.leaf false (.grouped (891/512) (787/512) (965/512))))) (by decide +kernel)

theorem part2381 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, true), (4, false), (0, false), (1, false), (2, false), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (989/512) (413/256) (537/256))) (.split 2 (.leaf false (.grouped (949/512) (805/512) (1043/512))) (.split 0 (.split 0 (.leaf false (.grouped (477/256) (197/128) (1049/512))) (.leaf false (.grouped (481/256) (201/128) (1047/512)))) (.leaf false (.grouped (973/512) (201/128) (1043/512)))))) (by decide +kernel)

theorem part2382 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, true), (4, false), (0, false), (1, false), (2, false), (3, true), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (113/64) (397/256) (273/128))) (.split 4 (.leaf false (.grouped (897/512) (205/128) (1071/512))) (.split 2 (.leaf false (.grouped (907/512) (805/512) (257/128))) (.split 1 (.leaf false (.grouped (931/512) (789/512) (1063/512))) (.split 3 (.split 0 (.leaf false (.grouped (461/256) (803/512) (1061/512))) (.leaf false (.grouped (465/256) (803/512) (1091/512)))) (.split 0 (.leaf false (.grouped (475/256) (835/512) (551/256))) (.leaf false (.grouped (463/256) (803/512) (275/128))))))))) (by decide +kernel)

theorem part2383 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, true), (4, false), (0, false), (1, false), (2, false), (3, true), (0, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (111/64) (381/256) (17/8))) (.split 2 (.leaf false (.grouped (111/64) (773/512) (1025/512))) (.split 3 (.leaf false (.grouped (939/512) (197/128) (1055/512))) (.leaf false (.grouped (459/256) (201/128) (133/64)))))) (by decide +kernel)

theorem part2384 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, true), (4, false), (0, false), (1, false), (2, true), (3, false), (0, false), (2, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (487/256) (777/512) (1079/512))) (by decide +kernel)

theorem part2385 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, true), (4, false), (0, false), (1, false), (2, true), (3, false), (0, false), (2, false), (1, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (15/8) (753/512) (33/16))) (by decide +kernel)

theorem part2386 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, true), (4, false), (0, false), (1, false), (2, true), (3, false), (0, false), (2, false), (1, true), (4, true), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (993/512) (771/512) (1075/512))) (.split 5 (.split 0 (.leaf false (.grouped (989/512) (191/128) (531/256))) (.leaf false (.grouped (997/512) (191/128) (1075/512)))) (.leaf false (.grouped (977/512) (785/512) (1037/512))))) (by decide +kernel)

theorem part2387 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, true), (4, false), (0, false), (1, false), (2, true), (3, false), (0, false), (2, false), (1, true), (4, true), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (977/512) (771/512) (271/128))) (.split 5 (.split 6 (.split 0 (.leaf false (.grouped (957/512) (393/256) (33/16))) (.leaf false (.grouped (933/512) (377/256) (1053/512)))) (.leaf false (.grouped (953/512) (775/512) (1055/512)))) (.split 0 (.leaf false (.grouped (941/512) (785/512) (65/32))) (.leaf false (.grouped (933/512) (769/512) (1021/512)))))) (by decide +kernel)

theorem part2388 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, true), (4, false), (0, false), (1, false), (2, true), (3, false), (0, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (487/256) (741/512) (135/64))) (by decide +kernel)

theorem part2389 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, true), (4, false), (0, false), (1, false), (2, true), (3, false), (0, false), (2, true), (1, true), (3, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (981/512) (733/512) (543/256))) (.leaf false (.grouped (989/512) (733/512) (1083/512)))) (by decide +kernel)

theorem part2390 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, true), (4, false), (0, false), (1, false), (2, true), (3, false), (0, false), (2, true), (1, true), (3, false), (4, true), (5, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (993/512) (731/512) (269/128))) (.split 6 (.split 0 (.split 0 (.leaf false (.grouped (987/512) (749/512) (131/64))) (.leaf false (.grouped (991/512) (749/512) (539/256)))) (.leaf false (.grouped (997/512) (749/512) (261/128)))) (.split 0 (.leaf false (.grouped (989/512) (369/256) (135/64))) (.leaf false (.grouped (997/512) (369/256) (1077/512)))))) (by decide +kernel)

theorem part2391 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, true), (4, false), (0, false), (1, false), (2, true), (3, false), (0, false), (2, true), (1, true), (3, false), (4, true), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (993/512) (735/512) (1077/512))) (.split 6 (.split 0 (.leaf false (.grouped (957/512) (377/256) (1015/512))) (.leaf false (.grouped (965/512) (377/256) (1013/512)))) (.leaf false (.grouped (969/512) (387/256) (1031/512))))) (by decide +kernel)

theorem part2392 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, true), (4, false), (0, false), (1, false), (2, true), (3, false), (0, false), (2, true), (1, true), (3, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (237/128) (765/512) (1065/512))) (.leaf false (.grouped (239/128) (733/512) (547/256)))) (by decide +kernel)

theorem part2393 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, true), (4, false), (0, false), (1, false), (2, true), (3, false), (0, false), (2, true), (1, true), (3, true), (4, true), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.split 0 (.leaf false (.grouped (1017/512) (751/512) (1093/512))) (.leaf false (.grouped (961/512) (719/512) (545/256)))) (.leaf false (.grouped (973/512) (193/128) (1059/512)))) (.split 5 (.leaf false (.grouped (241/128) (761/512) (1021/512))) (.split 6 (.split 0 (.leaf false (.grouped (15/8) (751/512) (2/1))) (.leaf false (.grouped (117/64) (719/512) (511/256)))) (.leaf false (.grouped (241/128) (193/128) (1023/512)))))) (by decide +kernel)

theorem part2394 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, true), (4, false), (0, false), (1, false), (2, true), (3, false), (0, false), (2, true), (1, true), (3, true), (4, true), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (961/512) (767/512) (33/16))) (.split 5 (.split 6 (.split 0 (.leaf false (.grouped (957/512) (45/32) (1027/512))) (.leaf false (.grouped (965/512) (45/32) (2/1)))) (.leaf false (.grouped (961/512) (193/128) (529/256)))) (.leaf false (.grouped (961/512) (765/512) (1025/512))))) (by decide +kernel)

theorem part2395 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, true), (4, false), (0, false), (1, false), (2, true), (3, false), (0, true), (2, false), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (975/512) (777/512) (503/256))) (.split 0 (.leaf false (.grouped (995/512) (769/512) (1057/512))) (.leaf false (.grouped (505/256) (769/512) (535/256))))) (by decide +kernel)

theorem part2396 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, false), (1, true), (5, false), (6, true), (4, false), (0, false), (1, false), (2, true), (3, false), (0, true), (2, false), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (471/256) (777/512) (1015/512))) (.split 4 (.leaf false (.grouped (935/512) (769/512) (2/1))) (.split 6 (.split 0 (.leaf false (.grouped (243/128) (759/512) (1081/512))) (.leaf false (.grouped (237/128) (759/512) (1079/512)))) (.leaf false (.grouped (15/8) (195/128) (1049/512)))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
