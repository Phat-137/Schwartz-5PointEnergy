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

theorem part2548 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, false), (4, true), (6, false), (1, true), (4, true), (3, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (1021/512) (831/512) (247/128))) (.leaf false (.grouped (989/512) (767/512) (1047/512)))) (by decide +kernel)

theorem part2549 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, false), (4, true), (6, false), (1, true), (4, true), (3, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.grouped (239/128) (395/256) (467/256))) (.leaf false (.secondMoment (107/64)))) (.leaf false (.grouped (963/512) (801/512) (997/512)))) (by decide +kernel)

theorem part2550 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, false), (4, true), (6, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (29/16) (841/512) (1059/512))) (.leaf false (.grouped (475/256) (817/512) (1057/512)))) (by decide +kernel)

theorem part2551 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, false), (4, true), (6, true), (2, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (239/128) (205/128) (1067/512))) (.leaf false (.grouped (971/512) (205/128) (125/64)))) (by decide +kernel)

theorem part2552 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, false), (4, true), (6, true), (2, true), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (989/512) (417/256) (31/16))) (.split 0 (.leaf false (.grouped (491/256) (805/512) (265/128))) (.leaf false (.grouped (997/512) (805/512) (1057/512))))) (by decide +kernel)

theorem part2553 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, true), (1, false), (2, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (867/512) (809/512) (1065/512))) (by decide +kernel)

theorem part2554 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, true), (1, false), (2, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (853/512) (873/512) (1069/512))) (.leaf false (.grouped (867/512) (873/512) (251/128)))) (by decide +kernel)

theorem part2555 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, true), (1, false), (2, true)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.grouped (441/256) (823/512) (505/256))) (.leaf false (.grouped (409/256) (743/512) (1077/512)))) (.leaf false (.grouped (833/512) (375/256) (267/128)))) (by decide +kernel)

theorem part2556 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, true), (1, true), (1, false), (2, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (859/512) (783/512) (1071/512))) (by decide +kernel)

theorem part2557 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, true), (1, true), (1, false), (2, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (837/512) (823/512) (1063/512))) (.leaf false (.grouped (867/512) (855/512) (269/128)))) (by decide +kernel)

theorem part2558 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, true), (1, true), (1, false), (2, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (857/512) (99/64) (1033/512))) (.split 5 (.split 3 (.leaf false (.grouped (883/512) (393/256) (1075/512))) (.leaf false (.grouped (863/512) (409/256) (1019/512)))) (.leaf false (.grouped (845/512) (733/512) (127/64))))) (by decide +kernel)

theorem part2559 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, true), (1, true), (1, true), (2, false), (6, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (857/512) (413/256) (1033/512))) (.split 5 (.split 3 (.leaf false (.grouped (883/512) (205/128) (253/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (845/512) (831/512) (509/256))))) (by decide +kernel)

theorem part2560 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, true), (1, true), (1, true), (2, false), (6, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (857/512) (865/512) (1029/512))) (.split 4 (.split 0 (.leaf false (.grouped (205/128) (865/512) (511/256))) (.leaf false (.grouped (449/256) (865/512) (255/128)))) (.leaf false (.grouped (867/512) (865/512) (59/32))))) (by decide +kernel)

theorem part2561 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, true), (1, true), (1, true), (2, true), (3, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (449/256) (779/512) (1035/512))) (.split 4 (.leaf false (.grouped (897/512) (795/512) (1077/512))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2562 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, true), (1, true), (1, true), (2, true), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (205/128) (779/512) (1047/512))) (.split 4 (.split 0 (.leaf false (.grouped (425/256) (779/512) (1035/512))) (.leaf false (.grouped (27/16) (779/512) (129/64)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2563 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, false), (3, false), (0, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (957/512) (195/128) (1095/512))) (by decide +kernel)

theorem part2564 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, false), (3, false), (0, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (243/128) (203/128) (1059/512))) (by decide +kernel)

theorem part2565 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, false), (3, false), (0, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (955/512) (203/128) (1055/512))) (by decide +kernel)

theorem part2566 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, false), (3, false), (0, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (485/256) (203/128) (263/128))) (by decide +kernel)

theorem part2567 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, false), (3, true), (0, false), (0, false), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (829/512) (759/512) (135/64))) (.leaf false (.grouped (893/512) (401/256) (1083/512)))) (by decide +kernel)

theorem part2568 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, false), (3, true), (0, false), (0, false), (3, true), (5, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (443/256) (813/512) (1085/512))) (.leaf false (.grouped (467/256) (841/512) (563/256)))) (by decide +kernel)

theorem part2569 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, false), (3, true), (0, false), (0, false), (3, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (443/256) (51/32) (137/64))) (by decide +kernel)

theorem part2570 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, false), (3, true), (0, false), (0, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (877/512) (195/128) (553/256))) (by decide +kernel)

theorem part2571 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, false), (3, true), (0, false), (0, true), (3, true)]) :=
  sound _ (.split 5 (.split 1 (.leaf false (.grouped (419/256) (813/512) (1081/512))) (.leaf false (.grouped (451/256) (793/512) (545/256)))) (.leaf false (.grouped (419/256) (51/32) (257/128)))) (by decide +kernel)

theorem part2572 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, false), (3, true), (0, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (215/128) (187/128) (535/256))) (.leaf false (.grouped (437/256) (187/128) (1067/512)))) (by decide +kernel)

theorem part2573 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, false), (3, true), (0, true), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (223/128) (791/512) (551/256))) (.split 0 (.leaf false (.grouped (885/512) (417/256) (1113/512))) (.leaf false (.grouped (867/512) (401/256) (539/256))))) (by decide +kernel)

theorem part2574 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (0, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (471/256) (383/256) (541/256))) (by decide +kernel)

theorem part2575 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (0, false), (4, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (993/512) (383/256) (535/256))) (.split 0 (.leaf true (.grouped (1001/512) (383/256) (531/256))) (.leaf true (.grouped (253/128) (383/256) (1059/512))))) (by decide +kernel)

theorem part2576 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (0, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (957/512) (383/256) (1077/512))) (by decide +kernel)

theorem part2577 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (0, true), (4, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (251/128) (753/512) (17/8))) (.leaf false (.grouped (247/128) (359/256) (529/256)))) (by decide +kernel)

theorem part2578 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, false), (0, false), (3, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (109/64) (383/256) (1099/512))) (.leaf false (.grouped (111/64) (383/256) (1095/512)))) (by decide +kernel)

theorem part2579 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, false), (0, false), (3, true), (4, true), (4, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (231/128) (383/256) (17/8))) (.leaf false (.grouped (225/128) (383/256) (543/256)))) (.leaf false (.grouped (59/32) (375/256) (1081/512)))) (by decide +kernel)

theorem part2580 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, false), (0, false), (3, true), (4, true), (4, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (459/256) (383/256) (1011/512))) (.leaf false (.grouped (933/512) (351/256) (503/256)))) (.leaf false (.grouped (471/256) (351/256) (249/128)))) (by decide +kernel)

theorem part2581 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, false), (0, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (979/512) (383/256) (1067/512))) (by decide +kernel)

theorem part2582 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, false), (0, true), (3, false), (4, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (507/256) (367/256) (1087/512))) (by decide +kernel)

theorem part2583 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, false), (0, true), (3, false), (4, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (507/256) (375/256) (1047/512))) (.leaf false (.grouped (1029/512) (383/256) (521/256)))) (by decide +kernel)

theorem part2584 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, false), (0, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (455/256) (383/256) (271/128))) (by decide +kernel)

theorem part2585 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, false), (0, true), (3, true), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (249/128) (775/512) (1093/512))) (.split 4 (.leaf false (.grouped (483/256) (727/512) (553/256))) (.leaf false (.grouped (931/512) (759/512) (497/256))))) (by decide +kernel)

theorem part2586 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, true), (4, false), (0, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.grouped (925/512) (383/256) (1115/512))) (.leaf false (.grouped (219/128) (383/256) (555/256)))) (.split 0 (.leaf false (.grouped (423/256) (383/256) (1127/512))) (.leaf false (.grouped (861/512) (383/256) (561/256))))) (by decide +kernel)

theorem part2587 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, true), (4, false), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (449/256) (383/256) (275/128))) (.leaf false (.grouped (221/128) (383/256) (139/64)))) (by decide +kernel)

theorem part2588 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, true), (4, true), (4, false), (3, false)]) :=
  sound _ (.split 0 (.split 4 (.split 0 (.leaf false (.grouped (915/512) (383/256) (1105/512))) (.leaf false (.grouped (899/512) (351/256) (259/128)))) (.leaf false (.grouped (907/512) (383/256) (513/256)))) (.split 0 (.leaf false (.grouped (857/512) (383/256) (1025/512))) (.leaf false (.grouped (117/64) (351/256) (1021/512))))) (by decide +kernel)

theorem part2589 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, true), (4, true), (4, false), (3, true)]) :=
  sound _ (.split 6 (.leaf false (.grouped (461/256) (779/512) (1029/512))) (.leaf false (.grouped (453/256) (787/512) (1027/512)))) (by decide +kernel)

theorem part2590 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, false), (3, true), (4, true), (4, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.grouped (871/512) (351/256) (1009/512))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2591 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, true), (3, false), (0, false), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (949/512) (195/128) (507/256))) (by decide +kernel)

theorem part2592 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, true), (3, false), (0, false), (3, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (249/128) (195/128) (531/256))) (.leaf false (.grouped (255/128) (195/128) (529/256)))) (by decide +kernel)

theorem part2593 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, true), (3, false), (0, false), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (453/256) (181/128) (539/256))) (.split 0 (.split 1 (.leaf false (.grouped (449/256) (89/64) (511/256))) (.leaf false (.grouped (457/256) (737/512) (1055/512)))) (.leaf false (.grouped (465/256) (185/128) (131/64))))) (by decide +kernel)

theorem part2594 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, true), (3, false), (0, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (979/512) (179/128) (1005/512))) (by decide +kernel)

theorem part2595 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, true), (3, false), (0, true), (3, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1003/512) (195/128) (527/256))) (.leaf false (.grouped (1017/512) (195/128) (525/256)))) (by decide +kernel)

theorem part2596 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, true), (3, false), (0, true), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (117/64) (197/128) (535/256))) (.split 0 (.leaf false (.grouped (945/512) (193/128) (1043/512))) (.leaf false (.grouped (943/512) (193/128) (1071/512))))) (by decide +kernel)

theorem part2597 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, true), (3, true), (0, false), (1, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (891/512) (197/128) (263/128))) (.split 5 (.split 4 (.split 0 (.leaf false (.grouped (853/512) (719/512) (1045/512))) (.leaf false (.grouped (869/512) (719/512) (65/32)))) (.leaf false (.grouped (901/512) (783/512) (1023/512)))) (.leaf false (.grouped (879/512) (793/512) (1033/512))))) (by decide +kernel)

theorem part2598 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, true), (3, true), (0, false), (1, true), (3, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (233/128) (177/128) (1053/512))) (.split 5 (.split 4 (.split 0 (.leaf false (.grouped (891/512) (703/512) (523/256))) (.leaf false (.grouped (453/256) (703/512) (1041/512)))) (.leaf false (.grouped (871/512) (767/512) (1025/512)))) (.leaf false (.grouped (917/512) (777/512) (1033/512))))) (by decide +kernel)

theorem part2599 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, true), (3, true), (0, false), (1, true), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (395/256) (177/128) (535/256))) (.split 4 (.split 0 (.leaf false (.grouped (883/512) (193/128) (561/256))) (.leaf false (.grouped (899/512) (177/128) (1053/512)))) (.split 0 (.leaf false (.grouped (27/16) (193/128) (519/256))) (.leaf false (.grouped (879/512) (177/128) (517/256)))))) (by decide +kernel)

theorem part2600 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, true), (3, true), (0, true), (1, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (867/512) (181/128) (1083/512))) (.split 0 (.leaf false (.grouped (853/512) (197/128) (275/128))) (.leaf false (.grouped (867/512) (181/128) (129/64))))) (by decide +kernel)

theorem part2601 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (5, true), (3, true), (0, true), (1, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (921/512) (193/128) (557/256))) (.split 3 (.split 0 (.split 0 (.leaf false (.grouped (109/64) (193/128) (1089/512))) (.leaf false (.grouped (879/512) (193/128) (511/256)))) (.leaf false (.grouped (445/256) (193/128) (541/256)))) (.split 4 (.leaf false (.grouped (921/512) (193/128) (261/128))) (.leaf false (.grouped (901/512) (193/128) (1025/512)))))) (by decide +kernel)

theorem part2602 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, false), (3, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (957/512) (187/128) (1065/512))) (.leaf false (.grouped (235/128) (187/128) (265/128)))) (by decide +kernel)

theorem part2603 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, false), (3, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (481/256) (179/128) (135/64))) (by decide +kernel)

theorem part2604 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, false), (3, true), (0, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (925/512) (187/128) (1085/512))) (.leaf false (.grouped (909/512) (187/128) (1081/512)))) (by decide +kernel)

theorem part2605 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, false), (3, true), (0, false), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (395/256) (171/128) (525/256))) (by decide +kernel)

theorem part2606 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, false), (3, true), (0, false), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.grouped (961/512) (771/512) (543/256))) (.leaf false (.grouped (913/512) (753/512) (549/256)))) (by decide +kernel)

theorem part2607 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, false), (3, true), (0, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (915/512) (187/128) (1101/512))) (by decide +kernel)

theorem part2608 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, false), (3, true), (0, true), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (215/128) (761/512) (537/256))) (.split 0 (.leaf false (.grouped (917/512) (737/512) (1091/512))) (.leaf false (.grouped (867/512) (737/512) (543/256))))) (by decide +kernel)

theorem part2609 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, true), (0, false), (3, false), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (973/512) (341/256) (1073/512))) (.split 4 (.leaf false (.grouped (121/64) (695/512) (1097/512))) (.split 5 (.split 2 (.split 0 (.leaf false (.grouped (965/512) (21/16) (1079/512))) (.leaf false (.grouped (973/512) (11/8) (269/128)))) (.leaf false (.grouped (985/512) (667/512) (539/256)))) (.leaf false (.grouped (953/512) (699/512) (1049/512)))))) (by decide +kernel)

theorem part2610 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, true), (0, false), (3, false), (0, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (243/128) (357/256) (1067/512))) (.split 4 (.leaf false (.grouped (919/512) (695/512) (1091/512))) (.split 5 (.split 2 (.leaf false (.grouped (985/512) (11/8) (535/256))) (.leaf false (.grouped (985/512) (667/512) (67/32)))) (.leaf false (.grouped (985/512) (699/512) (1075/512)))))) (by decide +kernel)

theorem part2611 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, true), (0, false), (3, true), (3, false), (0, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (925/512) (11/8) (563/256))) (.split 5 (.split 4 (.leaf false (.grouped (987/512) (727/512) (139/64))) (.leaf false (.grouped (927/512) (631/512) (1027/512)))) (.split 1 (.leaf false (.grouped (909/512) (655/512) (1041/512))) (.leaf false (.grouped (965/512) (755/512) (1095/512)))))) (by decide +kernel)

theorem part2612 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, true), (0, false), (3, true), (3, false), (0, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (941/512) (373/256) (1125/512))) (.split 4 (.leaf false (.grouped (219/128) (631/512) (1061/512))) (.split 5 (.split 2 (.leaf false (.grouped (957/512) (11/8) (1097/512))) (.leaf false (.grouped (925/512) (667/512) (1103/512)))) (.leaf false (.grouped (925/512) (699/512) (1105/512)))))) (by decide +kernel)

theorem part2613 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, true), (0, false), (3, true), (3, true), (0, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (423/256) (11/8) (571/256))) (.split 5 (.split 4 (.leaf false (.grouped (819/512) (631/512) (531/256))) (.leaf false (.firstMoment (3/2)))) (.split 4 (.leaf false (.grouped (883/512) (177/128) (1069/512))) (.leaf false (.grouped (57/32) (185/128) (127/64)))))) (by decide +kernel)

theorem part2614 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, true), (0, false), (3, true), (3, true), (0, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (861/512) (5/4) (67/32))) (.split 5 (.split 1 (.leaf false (.grouped (857/512) (641/512) (1041/512))) (.leaf false (.grouped (961/512) (733/512) (1065/512)))) (.split 1 (.leaf false (.grouped (857/512) (655/512) (1051/512))) (.leaf false (.grouped (953/512) (699/512) (1123/512)))))) (by decide +kernel)

theorem part2615 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, true), (0, true), (3, false), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (955/512) (357/256) (531/256))) (.split 2 (.leaf false (.grouped (987/512) (681/512) (1067/512))) (.leaf false (.grouped (987/512) (677/512) (533/256))))) (by decide +kernel)

theorem part2616 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, true), (0, true), (3, false), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1023/512) (11/8) (1081/512))) (.split 1 (.leaf false (.grouped (943/512) (357/256) (1067/512))) (.leaf false (.grouped (943/512) (695/512) (1071/512))))) (by decide +kernel)

theorem part2617 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, true), (0, true), (3, true), (3, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (231/128) (357/256) (17/8))) (.leaf false (.grouped (437/256) (357/256) (1083/512)))) (by decide +kernel)

theorem part2618 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, true), (0, true), (3, true), (3, false), (1, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (449/256) (631/512) (1049/512))) (.split 5 (.split 4 (.leaf false (.grouped (929/512) (621/512) (1035/512))) (.leaf false (.secondMoment (111/64)))) (.leaf false (.grouped (979/512) (731/512) (547/256))))) (by decide +kernel)

theorem part2619 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, true), (0, true), (3, true), (3, true), (1, false)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.grouped (917/512) (45/32) (275/128))) (.leaf false (.grouped (917/512) (709/512) (1105/512)))) (.leaf false (.grouped (931/512) (357/256) (137/64)))) (by decide +kernel)

theorem part2620 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (1, true), (0, true), (3, true), (3, true), (1, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (205/128) (631/512) (267/128))) (.split 4 (.leaf false (.grouped (969/512) (727/512) (139/64))) (.split 4 (.leaf false (.grouped (493/256) (727/512) (137/64))) (.leaf false (.grouped (457/256) (631/512) (255/128)))))) (by decide +kernel)

theorem part2621 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, true), (2, false), (3, false), (5, false), (4, false), (0, false), (3, false), (1, false), (2, false)]) :=
  sound _ (.split 0 (.split 4 (.leaf false (.grouped (119/64) (205/128) (527/256))) (.split 6 (.split 1 (.leaf false (.grouped (59/32) (803/512) (127/64))) (.split 0 (.leaf false (.grouped (243/128) (829/512) (541/256))) (.leaf false (.grouped (237/128) (797/512) (135/64))))) (.leaf false (.grouped (119/64) (103/64) (1065/512))))) (.split 6 (.split 0 (.leaf false (.grouped (953/512) (25/16) (539/256))) (.leaf false (.grouped (961/512) (25/16) (1013/512)))) (.leaf false (.grouped (957/512) (105/64) (1079/512))))) (by decide +kernel)

theorem part2622 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, true), (2, false), (3, false), (5, false), (4, false), (0, false), (3, false), (1, false), (2, true), (0, false), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (471/256) (773/512) (1081/512))) (.split 6 (.split 4 (.leaf false (.grouped (117/64) (389/256) (33/16))) (.split 6 (.split 0 (.leaf false (.grouped (239/128) (25/16) (263/128))) (.leaf false (.grouped (237/128) (25/16) (1049/512)))) (.leaf false (.grouped (121/64) (205/128) (1059/512))))) (.split 0 (.leaf false (.grouped (469/256) (393/256) (543/256))) (.leaf false (.grouped (473/256) (393/256) (271/128)))))) (by decide +kernel)

theorem part2623 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, true), (2, false), (3, false), (5, false), (4, false), (0, false), (3, false), (1, false), (2, true), (0, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (487/256) (401/256) (541/256))) (by decide +kernel)

theorem part2624 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, true), (2, false), (3, false), (5, false), (4, false), (0, false), (3, false), (1, false), (2, true), (0, false), (2, true), (1, true), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (991/512) (763/512) (1079/512))) (.split 6 (.split 4 (.leaf false (.grouped (985/512) (771/512) (1085/512))) (.split 5 (.split 0 (.leaf false (.grouped (989/512) (769/512) (1081/512))) (.leaf false (.grouped (997/512) (769/512) (1079/512)))) (.leaf false (.grouped (977/512) (193/128) (131/64))))) (.leaf false (.grouped (959/512) (187/128) (541/256))))) (by decide +kernel)

theorem part2625 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, true), (2, false), (3, false), (5, false), (4, false), (0, false), (3, false), (1, false), (2, true), (0, false), (2, true), (1, true), (3, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (237/128) (793/512) (137/64))) (.leaf false (.grouped (231/128) (793/512) (547/256)))) (by decide +kernel)

theorem part2626 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, true), (2, false), (3, false), (5, false), (4, false), (0, false), (3, false), (1, false), (2, true), (0, false), (2, true), (1, true), (3, true), (4, true)]) :=
  sound _ (.split 6 (.split 1 (.leaf false (.grouped (961/512) (775/512) (17/8))) (.split 0 (.split 2 (.leaf false (.grouped (957/512) (781/512) (529/256))) (.leaf false (.grouped (965/512) (385/256) (1067/512)))) (.split 0 (.leaf false (.grouped (963/512) (771/512) (1089/512))) (.leaf false (.grouped (967/512) (771/512) (17/8)))))) (.split 0 (.leaf false (.grouped (957/512) (749/512) (1091/512))) (.leaf false (.grouped (933/512) (749/512) (1089/512))))) (by decide +kernel)

theorem part2627 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, true), (2, false), (3, false), (5, false), (4, false), (0, false), (3, false), (1, false), (2, true), (0, true), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (957/512) (773/512) (539/256))) (.split 6 (.split 0 (.leaf false (.grouped (969/512) (405/256) (131/64))) (.leaf false (.grouped (993/512) (405/256) (539/256)))) (.leaf false (.grouped (957/512) (393/256) (135/64))))) (by decide +kernel)

theorem part2628 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, true), (2, false), (3, false), (5, false), (4, false), (0, false), (3, false), (1, false), (2, true), (0, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (957/512) (401/256) (539/256))) (by decide +kernel)

theorem part2629 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, true), (2, false), (3, false), (5, false), (4, false), (0, false), (3, false), (1, false), (2, true), (0, true), (2, true), (1, true)]) :=
  sound _ (.split 6 (.split 4 (.leaf false (.grouped (983/512) (773/512) (1085/512))) (.split 0 (.split 0 (.leaf false (.grouped (485/256) (725/512) (1081/512))) (.leaf false (.grouped (495/256) (773/512) (135/64)))) (.leaf false (.grouped (249/128) (773/512) (539/256))))) (.leaf false (.grouped (973/512) (781/512) (1081/512)))) (by decide +kernel)

theorem part2630 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, true), (2, false), (3, false), (5, false), (4, false), (0, false), (3, false), (1, true), (2, false), (6, false)]) :=
  sound _ (.split 0 (.split 4 (.split 2 (.leaf false (.grouped (117/64) (809/512) (1023/512))) (.split 5 (.split 6 (.leaf false (.grouped (117/64) (827/512) (1025/512))) (.leaf false (.grouped (117/64) (847/512) (1025/512)))) (.leaf false (.grouped (29/16) (809/512) (1009/512))))) (.split 1 (.split 2 (.leaf false (.grouped (59/32) (405/256) (1017/512))) (.split 5 (.split 6 (.split 0 (.leaf false (.grouped (237/128) (811/512) (259/128))) (.leaf false (.grouped (237/128) (827/512) (509/256)))) (.split 0 (.leaf false (.grouped (235/128) (51/32) (1053/512))) (.leaf false (.grouped (237/128) (49/32) (1019/512))))) (.split 0 (.leaf false (.grouped (231/128) (793/512) (255/128))) (.leaf false (.grouped (237/128) (777/512) (1019/512)))))) (.split 2 (.leaf false (.grouped (59/32) (101/64) (509/256))) (.split 4 (.split 2 (.leaf false (.grouped (941/512) (815/512) (527/256))) (.split 6 (.split 0 (.leaf false (.grouped (937/512) (819/512) (2/1))) (.leaf false (.grouped (945/512) (755/512) (511/256)))) (.split 0 (.leaf false (.grouped (937/512) (101/64) (2/1))) (.leaf false (.grouped (945/512) (97/64) (511/256)))))) (.split 0 (.leaf false (.grouped (975/512) (387/256) (1083/512))) (.leaf false (.grouped (951/512) (387/256) (1081/512)))))))) (.split 2 (.leaf false (.grouped (957/512) (809/512) (507/256))) (.split 4 (.split 0 (.leaf false (.grouped (237/128) (97/64) (511/256))) (.leaf false (.grouped (955/512) (97/64) (255/128)))) (.split 1 (.split 6 (.split 0 (.leaf false (.grouped (231/128) (399/256) (1015/512))) (.leaf false (.grouped (241/128) (383/256) (507/256)))) (.leaf false (.grouped (59/32) (787/512) (1047/512)))) (.split 4 (.split 0 (.leaf false (.grouped (921/512) (387/256) (1019/512))) (.leaf false (.grouped (15/8) (387/256) (1017/512)))) (.leaf false (.grouped (963/512) (387/256) (539/256)))))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
