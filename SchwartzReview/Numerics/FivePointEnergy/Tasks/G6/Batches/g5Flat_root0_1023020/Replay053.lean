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

theorem part2474 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, true), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 5 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2475 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2476 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, true), (0, true), (6, true)]) :=
  sound _ (.split 5 (.split 6 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2477 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, false), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 1 (.leaf false (.firstMoment (3/2))) (.split 2 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (525/256) (203/128) (477/256)))))) (by decide +kernel)

theorem part2478 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, false), (4, true), (1, false)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.grouped (541/256) (879/512) (1025/512)))) (by decide +kernel)

theorem part2479 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, false), (4, true), (1, true), (3, false)]) :=
  sound _ (.split 2 (.leaf true (.grouped (555/256) (845/512) (489/256))) (.leaf true (.grouped (551/256) (197/128) (983/512)))) (by decide +kernel)

theorem part2480 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, false), (4, true), (1, true), (3, true), (5, false), (4, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1085/512) (109/64) (515/256))) (.leaf false (.grouped (1111/512) (109/64) (483/256)))) (by decide +kernel)

theorem part2481 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, false), (4, true), (1, true), (3, true), (5, false), (4, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1085/512) (103/64) (1023/512))) (.leaf false (.grouped (1111/512) (103/64) (957/512)))) (by decide +kernel)

theorem part2482 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, false), (4, true), (1, true), (3, true), (5, false), (4, true), (6, false), (6, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (137/64) (185/128) (1003/512))) (.leaf false (.grouped (555/256) (185/128) (1001/512)))) (.leaf false (.grouped (1129/512) (185/128) (993/512)))) (by decide +kernel)

theorem part2483 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, false), (4, true), (1, true), (3, true), (5, false), (4, true), (6, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1103/512) (409/256) (1019/512))) (.leaf false (.grouped (1129/512) (409/256) (477/256)))) (by decide +kernel)

theorem part2484 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, false), (4, true), (1, true), (3, true), (5, false), (4, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (1059/512) (435/256) (523/256))) (by decide +kernel)

theorem part2485 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, false), (4, true), (1, true), (3, true), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.grouped (525/256) (773/512) (965/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2486 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2487 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, true), (3, false), (4, true)]) :=
  sound _ (.split 4 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2488 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2489 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, true), (3, true), (4, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2490 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, true), (3, true), (4, true), (1, true), (2, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1085/512) (397/256) (1011/512))) (.leaf false (.grouped (1111/512) (397/256) (945/512)))) (by decide +kernel)

theorem part2491 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, true), (3, true), (4, true), (1, true), (2, false), (4, true), (5, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1103/512) (353/256) (995/512))) (.leaf false (.grouped (1129/512) (353/256) (927/512)))) (by decide +kernel)

theorem part2492 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, true), (3, true), (4, true), (1, true), (2, false), (4, true), (5, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (1115/512) (855/512) (1019/512))) (by decide +kernel)

theorem part2493 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, true), (3, true), (4, true), (1, true), (2, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (1083/512) (781/512) (503/256))) (by decide +kernel)

theorem part2494 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, true), (3, true), (4, true), (1, true), (2, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (1089/512) (711/512) (989/512))) (by decide +kernel)

theorem part2495 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, false), (2, true), (3, true), (4, true), (1, true), (2, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (541/256) (743/512) (943/512))) (.leaf false (.grouped (277/128) (743/512) (235/128)))) (by decide +kernel)

theorem part2496 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2497 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, true), (3, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2498 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, false), (2, true), (3, true), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2499 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1139/512) (717/512) (119/64))) (.leaf false (.grouped (1157/512) (717/512) (945/512)))) (by decide +kernel)

theorem part2500 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1139/512) (683/512) (951/512))) (.leaf false (.grouped (1157/512) (747/512) (943/512)))) (by decide +kernel)

theorem part2501 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (1103/512) (5/4) (989/512))) (by decide +kernel)

theorem part2502 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1139/512) (685/512) (495/256))) (.leaf false (.grouped (1157/512) (685/512) (229/128)))) (by decide +kernel)

theorem part2503 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (307/128) (5/4) (925/512))) (by decide +kernel)

theorem part2504 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, false), (3, true), (6, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1101/512) (687/512) (933/512))) (.leaf false (.grouped (1209/512) (591/512) (29/16)))) (by decide +kernel)

theorem part2505 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, false), (3, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (1139/512) (21/16) (929/512))) (by decide +kernel)

theorem part2506 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, false), (3, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (1203/512) (681/512) (237/128))) (by decide +kernel)

theorem part2507 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (3, false), (6, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (19/8) (1/1) (915/512))) (.leaf false (.grouped (1235/512) (1/1) (903/512)))) (by decide +kernel)

theorem part2508 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (3, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2509 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (3, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (307/128) (603/512) (925/512))) (by decide +kernel)

theorem part2510 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (3, true), (6, false), (5, false), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (1139/512) (301/256) (493/256))) (by decide +kernel)

theorem part2511 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (3, true), (6, false), (5, false), (1, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (1139/512) (281/256) (981/512))) (by decide +kernel)

theorem part2512 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (3, true), (6, false), (5, false), (1, true), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (605/256) (521/512) (461/256))) (.leaf false (.grouped (269/128) (617/512) (953/512)))) (by decide +kernel)

theorem part2513 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (3, true), (6, false), (5, false), (1, true), (2, true), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (605/256) (115/128) (913/512))) (.split 0 (.leaf false (.grouped (563/256) (115/128) (925/512))) (.leaf false (.secondMoment (111/64))))) (by decide +kernel)

theorem part2514 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (3, true), (6, false), (5, false), (1, true), (2, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (1139/512) (565/512) (463/256))) (by decide +kernel)

theorem part2515 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (3, true), (6, false), (5, true)]) :=
  sound _ (.split 0 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (1197/512) (549/512) (931/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2516 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, false), (2, true), (1, true), (2, true), (3, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1085/512) (683/512) (941/512))) (.leaf false (.grouped (1209/512) (603/512) (117/64)))) (by decide +kernel)

theorem part2517 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (1151/512) (853/512) (487/256))) (by decide +kernel)

theorem part2518 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, false), (6, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1151/512) (735/512) (951/512))) (.leaf false (.grouped (1151/512) (683/512) (953/512)))) (by decide +kernel)

theorem part2519 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, false), (1, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (9/4) (717/512) (935/512))) (.leaf false (.grouped (147/64) (717/512) (461/256)))) (by decide +kernel)

theorem part2520 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, false), (1, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (9/4) (683/512) (117/64))) (.leaf false (.grouped (147/64) (683/512) (925/512)))) (by decide +kernel)

theorem part2521 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, false), (2, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (585/256) (353/256) (455/256))) (by decide +kernel)

theorem part2522 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, false), (2, false), (1, true)]) :=
  sound _ (.leaf false (.grouped (557/256) (323/256) (969/512))) (by decide +kernel)

theorem part2523 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (585/256) (707/512) (225/128))) (by decide +kernel)

theorem part2524 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, false), (2, true), (1, true)]) :=
  sound _ (.leaf true (.grouped (559/256) (647/512) (489/256))) (by decide +kernel)

theorem part2525 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, true), (6, false), (5, false), (2, false), (4, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1151/512) (659/512) (459/256))) (.leaf false (.grouped (1169/512) (595/512) (227/128)))) (by decide +kernel)

theorem part2526 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, true), (6, false), (5, false), (2, false), (4, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1151/512) (323/256) (921/512))) (.leaf false (.grouped (1233/512) (291/256) (57/32)))) (by decide +kernel)

theorem part2527 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, true), (6, false), (5, false), (2, false), (4, true)]) :=
  sound _ (.leaf true (.grouped (35/16) (687/512) (917/512))) (by decide +kernel)

theorem part2528 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, true), (6, false), (5, false), (2, true), (6, false), (4, false), (2, false), (1, false)]) :=
  sound _ (.leaf true (.grouped (579/256) (581/512) (965/512))) (by decide +kernel)

theorem part2529 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, true), (6, false), (5, false), (2, true), (6, false), (4, false), (2, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1151/512) (565/512) (911/512))) (.leaf false (.grouped (1233/512) (501/512) (225/128)))) (by decide +kernel)

theorem part2530 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, true), (6, false), (5, false), (2, true), (6, false), (4, false), (2, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1151/512) (271/256) (967/512))) (.leaf false (.grouped (1169/512) (239/256) (891/512)))) (by decide +kernel)

theorem part2531 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, true), (6, false), (5, false), (2, true), (6, false), (4, false), (2, true), (1, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf true (.grouped (301/128) (115/128) (457/256))) (.leaf false (.grouped (577/256) (115/128) (905/512)))) (.leaf false (.grouped (1169/512) (115/128) (895/512)))) (by decide +kernel)

theorem part2532 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, true), (6, false), (5, false), (2, true), (6, false), (4, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2533 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, true), (6, false), (5, false), (2, true), (6, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (579/256) (301/256) (971/512))) (.leaf false (.grouped (147/64) (301/256) (961/512)))) (by decide +kernel)

theorem part2534 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, true), (6, false), (5, false), (2, true), (6, true), (1, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (1119/512) (617/512) (475/256))) (.leaf false (.grouped (1169/512) (521/512) (227/128)))) (.leaf true (.grouped (77/32) (521/512) (453/256)))) (by decide +kernel)

theorem part2535 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, true), (6, false), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 6 (.leaf true (.firstMoment (3/2))) (.leaf false (.grouped (1153/512) (651/512) (459/256)))) (.leaf false (.secondMoment (3/2))))) (by decide +kernel)

theorem part2536 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, true), (6, true), (2, false)]) :=
  sound _ (.leaf true (.grouped (583/256) (681/512) (463/256))) (by decide +kernel)

theorem part2537 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, false), (2, true), (1, true), (6, true), (2, true)]) :=
  sound _ (.split 1 (.leaf true (.grouped (567/256) (5/4) (245/128))) (.split 0 (.leaf false (.grouped (563/256) (687/512) (927/512))) (.leaf false (.grouped (147/64) (591/512) (459/256))))) (by decide +kernel)

theorem part2538 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 1 (.split 0 (.leaf true (.grouped (69/32) (371/256) (15/8))) (.leaf false (.grouped (141/64) (371/256) (237/128)))) (.leaf true (.grouped (555/256) (347/256) (115/64)))) (by decide +kernel)

theorem part2539 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, false), (0, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2540 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, false), (0, false), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1085/512) (357/256) (965/512))) (.leaf false (.grouped (2/1) (357/256) (1027/512)))) (by decide +kernel)

theorem part2541 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, false), (0, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (535/256) (731/512) (239/128))) (by decide +kernel)

theorem part2542 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, false), (0, false), (2, true), (1, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (1085/512) (351/256) (511/256))) (by decide +kernel)

theorem part2543 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, false), (0, false), (2, true), (1, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1049/512) (351/256) (259/128))) (.leaf false (.grouped (1063/512) (351/256) (129/64)))) (by decide +kernel)

theorem part2544 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, false), (0, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1105/512) (679/512) (479/256))) (.leaf false (.grouped (559/256) (743/512) (955/512)))) (by decide +kernel)

theorem part2545 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, false), (0, true), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (573/256) (379/256) (241/128))) (.leaf false (.grouped (513/256) (171/128) (513/256)))) (by decide +kernel)

theorem part2546 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, false), (0, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (1085/512) (11/8) (967/512))) (by decide +kernel)

theorem part2547 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, false), (0, false), (2, true), (1, false)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.grouped (1079/512) (337/256) (257/128))) (.split 3 (.leaf false (.grouped (575/256) (333/256) (241/128))) (.leaf false (.grouped (67/32) (349/256) (1001/512))))) (.leaf false (.grouped (265/128) (335/256) (991/512)))) (by decide +kernel)

theorem part2548 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, false), (0, false), (2, true), (1, true)]) :=
  sound _ (.split 4 (.split 6 (.split 0 (.split 0 (.leaf false (.grouped (1071/512) (703/512) (243/128))) (.leaf false (.grouped (1077/512) (639/512) (485/256)))) (.leaf false (.grouped (17/8) (639/512) (965/512)))) (.leaf false (.grouped (1081/512) (89/64) (973/512)))) (.split 6 (.split 0 (.split 3 (.leaf false (.grouped (9/4) (639/512) (961/512))) (.split 0 (.leaf false (.grouped (535/256) (703/512) (121/64))) (.leaf false (.grouped (1077/512) (639/512) (483/256))))) (.leaf false (.grouped (547/256) (703/512) (957/512)))) (.split 0 (.leaf false (.grouped (131/64) (89/64) (971/512))) (.leaf false (.grouped (579/256) (85/64) (483/256)))))) (by decide +kernel)

theorem part2549 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1105/512) (349/256) (479/256))) (.leaf false (.grouped (591/256) (349/256) (477/256)))) (by decide +kernel)

theorem part2550 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, false), (2, false)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.grouped (1017/512) (181/128) (977/512))) (.leaf false (.grouped (1127/512) (179/128) (973/512)))) (.leaf false (.grouped (2/1) (725/512) (245/128)))) (by decide +kernel)

theorem part2551 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, false), (2, true), (1, false), (6, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1049/512) (717/512) (259/128))) (.leaf false (.grouped (1063/512) (717/512) (967/512)))) (by decide +kernel)

theorem part2552 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, false), (2, true), (1, false), (6, false), (1, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1049/512) (91/64) (1039/512))) (.leaf false (.grouped (1063/512) (83/64) (485/256)))) (by decide +kernel)

theorem part2553 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, false), (2, true), (1, false), (6, false), (1, true), (2, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (261/128) (173/128) (261/128))) (.leaf false (.grouped (529/256) (157/128) (975/512)))) (by decide +kernel)

theorem part2554 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, false), (2, true), (1, false), (6, false), (1, true), (2, true), (4, true)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.grouped (1059/512) (173/128) (517/256))) (.leaf false (.grouped (261/128) (173/128) (65/32)))) (.leaf false (.grouped (1065/512) (173/128) (515/256)))) (by decide +kernel)

theorem part2555 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, false), (2, true), (1, false), (6, true)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.grouped (1057/512) (345/256) (521/256))) (.leaf false (.grouped (505/256) (361/256) (507/256)))) (.leaf false (.grouped (1031/512) (377/256) (519/256)))) (by decide +kernel)

theorem part2556 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, false), (2, true), (1, true), (6, false), (4, false)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (253/128) (361/256) (983/512))) (.split 3 (.split 0 (.leaf false (.grouped (1049/512) (685/512) (981/512))) (.leaf false (.grouped (33/16) (621/512) (489/256)))) (.split 6 (.split 0 (.leaf false (.grouped (1001/512) (707/512) (493/256))) (.leaf false (.grouped (65/32) (611/512) (983/512)))) (.leaf false (.grouped (1037/512) (695/512) (493/256)))))) (.split 0 (.leaf false (.grouped (511/256) (703/512) (489/256))) (.leaf false (.grouped (1061/512) (639/512) (975/512))))) (by decide +kernel)

theorem part2557 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, false), (2, true), (1, true), (6, false), (4, true), (2, false)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.grouped (1059/512) (329/256) (973/512))) (.split 0 (.leaf false (.grouped (1041/512) (361/256) (245/128))) (.leaf false (.grouped (131/64) (329/256) (489/256))))) (.leaf false (.grouped (1065/512) (361/256) (969/512)))) (by decide +kernel)

theorem part2558 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, false), (2, true), (1, true), (6, false), (4, true), (2, true), (3, false)]) :=
  sound _ (.split 0 (.split 0 (.split 4 (.leaf false (.grouped (1053/512) (709/512) (985/512))) (.split 1 (.leaf false (.grouped (529/256) (351/256) (247/128))) (.leaf false (.grouped (529/256) (715/512) (251/128))))) (.leaf false (.grouped (531/256) (701/512) (493/256)))) (.leaf false (.grouped (1073/512) (685/512) (965/512)))) (by decide +kernel)

theorem part2559 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, false), (2, true), (1, true), (6, false), (4, true), (2, true), (3, true), (4, false)]) :=
  sound _ (.split 0 (.split 0 (.split 6 (.split 0 (.leaf false (.grouped (247/128) (723/512) (983/512))) (.leaf false (.grouped (1039/512) (675/512) (981/512)))) (.leaf false (.grouped (519/256) (695/512) (123/64)))) (.leaf false (.grouped (253/128) (717/512) (979/512)))) (.leaf false (.grouped (527/256) (685/512) (975/512)))) (by decide +kernel)

theorem part2560 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, false), (2, true), (1, true), (6, false), (4, true), (2, true), (3, true), (4, true), (5, false)]) :=
  sound _ (.split 0 (.split 6 (.split 0 (.leaf false (.grouped (1011/512) (719/512) (61/32))) (.leaf false (.grouped (525/256) (607/512) (487/256)))) (.leaf false (.grouped (1047/512) (173/128) (489/256)))) (.leaf false (.grouped (265/128) (617/512) (485/256)))) (by decide +kernel)

theorem part2561 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, false), (2, true), (1, true), (6, false), (4, true), (2, true), (3, true), (4, true), (5, true)]) :=
  sound _ (.split 0 (.split 0 (.split 6 (.split 0 (.leaf false (.grouped (1041/512) (177/128) (489/256))) (.leaf false (.grouped (1045/512) (169/128) (977/512)))) (.leaf false (.grouped (1043/512) (87/64) (981/512)))) (.leaf false (.grouped (509/256) (359/256) (959/512)))) (.leaf false (.grouped (265/128) (343/256) (485/256)))) (by decide +kernel)

theorem part2562 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, false), (2, true), (1, true), (6, true)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.grouped (1027/512) (89/64) (491/256))) (.split 0 (.leaf false (.grouped (1037/512) (93/64) (495/256))) (.leaf false (.grouped (557/256) (85/64) (493/256))))) (.split 0 (.split 3 (.leaf false (.grouped (1059/512) (89/64) (979/512))) (.split 2 (.leaf false (.grouped (261/128) (699/512) (985/512))) (.split 4 (.leaf false (.grouped (985/512) (359/256) (497/256))) (.split 1 (.leaf false (.grouped (1015/512) (727/512) (507/256))) (.leaf false (.grouped (1047/512) (181/128) (491/256))))))) (.leaf false (.grouped (1009/512) (89/64) (983/512))))) (by decide +kernel)

theorem part2563 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (541/256) (23/16) (121/64))) (by decide +kernel)

theorem part2564 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, true), (2, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (261/128) (351/256) (249/128))) (.leaf false (.grouped (1089/512) (335/256) (15/8)))) (by decide +kernel)

theorem part2565 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, true), (2, true), (1, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (1021/512) (707/512) (977/512))) (by decide +kernel)

theorem part2566 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, false), (3, true), (0, true), (2, true), (1, true), (4, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.grouped (539/256) (703/512) (481/256))) (.leaf false (.grouped (1091/512) (639/512) (957/512)))) (.leaf false (.grouped (271/128) (85/64) (967/512)))) (by decide +kernel)

theorem part2567 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, true), (0, false), (6, false), (5, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1079/512) (689/512) (965/512))) (.leaf false (.grouped (289/128) (689/512) (961/512)))) (by decide +kernel)

theorem part2568 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, true), (0, false), (6, false), (5, false), (3, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (33/16) (363/256) (973/512))) (by decide +kernel)

theorem part2569 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, true), (0, false), (6, false), (5, false), (3, true), (2, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (507/256) (737/512) (471/256))) (.leaf false (.grouped (1021/512) (721/512) (907/512)))) (.leaf false (.grouped (1015/512) (737/512) (467/256)))) (by decide +kernel)

theorem part2570 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, true), (0, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (511/256) (375/256) (223/128))) (by decide +kernel)

theorem part2571 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, true), (0, false), (6, true), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1085/512) (729/512) (905/512))) (.split 0 (.leaf false (.grouped (1017/512) (745/512) (949/512))) (.leaf false (.grouped (1063/512) (729/512) (977/512))))) (by decide +kernel)

theorem part2572 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, true), (0, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (535/256) (741/512) (225/128))) (by decide +kernel)

theorem part2573 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, true), (0, true), (6, false), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1111/512) (689/512) (119/64))) (.split 0 (.leaf false (.grouped (269/128) (689/512) (241/128))) (.leaf false (.grouped (1089/512) (689/512) (15/8))))) (by decide +kernel)

theorem part2574 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, true), (0, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (137/64) (351/256) (883/512))) (by decide +kernel)

theorem part2575 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, false), (1, true), (5, true), (0, true), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1175/512) (735/512) (959/512))) (.leaf false (.grouped (525/256) (735/512) (467/256)))) (by decide +kernel)

theorem part2576 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, true), (1, false), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (535/256) (773/512) (1037/512))) (.split 2 (.leaf false (.grouped (535/256) (781/512) (1043/512))) (.leaf false (.grouped (519/256) (717/512) (1035/512))))) (by decide +kernel)

theorem part2577 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, true), (1, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (521/256) (363/256) (517/256))) (.leaf false (.grouped (551/256) (379/256) (129/64)))) (by decide +kernel)

theorem part2578 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, true), (1, true), (3, false)]) :=
  sound _ (.split 0 (.split 5 (.split 0 (.leaf false (.grouped (1079/512) (699/512) (981/512))) (.leaf false (.grouped (273/128) (779/512) (489/256)))) (.leaf false (.grouped (1085/512) (729/512) (977/512)))) (.leaf false (.grouped (1111/512) (789/512) (485/256)))) (by decide +kernel)

theorem part2579 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, true), (1, true), (3, true), (0, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1049/512) (763/512) (989/512))) (.leaf false (.grouped (1063/512) (827/512) (493/256)))) (by decide +kernel)

theorem part2580 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, true), (1, true), (3, true), (0, false), (2, true)]) :=
  sound _ (.split 5 (.split 0 (.split 1 (.leaf false (.grouped (1017/512) (719/512) (525/256))) (.split 3 (.leaf false (.grouped (1057/512) (185/128) (247/128))) (.leaf false (.grouped (505/256) (177/128) (31/16))))) (.leaf false (.grouped (1015/512) (179/128) (491/256)))) (.split 0 (.leaf false (.grouped (1017/512) (729/512) (119/64))) (.leaf false (.grouped (1063/512) (761/512) (245/128))))) (by decide +kernel)

theorem part2581 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, false), (6, true), (1, true), (3, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (269/128) (725/512) (979/512))) (.leaf false (.grouped (1089/512) (789/512) (61/32)))) (by decide +kernel)

theorem part2582 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, true), (1, false), (3, false), (2, false), (0, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (1149/512) (353/256) (957/512))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
