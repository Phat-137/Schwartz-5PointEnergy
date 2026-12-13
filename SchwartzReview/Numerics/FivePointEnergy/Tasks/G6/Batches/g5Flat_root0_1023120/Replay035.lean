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

theorem part2480 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, false), (3, false), (2, true), (1, true), (2, true), (5, false), (6, true), (2, true), (1, true), (4, false), (3, false), (0, false), (1, true), (4, false), (3, false), (5, false), (0, true), (2, false)]) :=
  sound _ (.split 6 (.split 0 (.split 2 (.split 1 (.split 6 (.leaf false (.determinant (9846257037/8589934592) (7/1024))) (.leaf false (.determinant (39421661817/34359738368) (7/1024)))) (.leaf false (.shape (25/256) (1/256)))) (.split 4 (.split 1 (.split 6 (.split 1 (.split 5 (.leaf false (.determinant (81082758019/68719476736) (3/512))) (.split 2 (.leaf false (.determinant (81233836893/68719476736) (7/1024))) (.leaf false (.determinant (40521297915/34359738368) (7/1024))))) (.leaf false (.determinant (5036832467/4294967296) (5/1024)))) (.split 1 (.split 4 (.split 2 (.leaf false (.determinant (40428016403/34359738368) (7/1024))) (.leaf false (.determinant (80707289073/68719476736) (3/512)))) (.leaf false (.determinant (80664600569/68719476736) (5/1024)))) (.leaf false (.determinant (80755461651/68719476736) (5/1024))))) (.leaf false (.shape (55/512) (1/256)))) (.split 6 (.split 2 (.leaf false (.determinant (40527484789/34359738368) (5/1024))) (.leaf false (.determinant (80865110235/68719476736) (5/1024)))) (.split 2 (.leaf false (.determinant (40585169341/34359738368) (5/1024))) (.leaf false (.determinant (81011457681/68719476736) (5/1024))))))) (.split 4 (.split 1 (.split 2 (.split 0 (.leaf false (.shape (61/512) (7/1024))) (.leaf false (.shape (61/512) (7/1024)))) (.split 6 (.split 1 (.split 2 (.leaf false (.determinant (40059939705/34359738368) (7/1024))) (.split 6 (.leaf false (.determinant (40484871853/34359738368) (7/1024))) (.leaf false (.determinant (81088304241/68719476736) (7/1024))))) (.leaf false (.determinant (40140954923/34359738368) (5/1024)))) (.split 1 (.split 2 (.leaf false (.determinant (40135133017/34359738368) (7/1024))) (.split 5 (.leaf false (.determinant (81813309261/68719476736) (3/512))) (.leaf false (.determinant (80919624313/68719476736) (7/1024))))) (.leaf false (.determinant (80439720371/68719476736) (5/1024)))))) (.leaf false (.shape (55/512) (1/256)))) (.split 2 (.split 5 (.leaf false (.shape (25/256) (3/512))) (.leaf false (.determinant (79002445633/68719476736) (5/1024)))) (.split 6 (.split 1 (.split 1 (.split 2 (.leaf false (.determinant (10158196789/8589934592) (3/512))) (.leaf false (.determinant (81081425371/68719476736) (3/512)))) (.leaf false (.determinant (81238100197/68719476736) (5/1024)))) (.leaf false (.determinant (81980133651/68719476736) (1/256)))) (.split 1 (.split 1 (.split 2 (.leaf false (.determinant (40697729059/34359738368) (3/512))) (.leaf false (.determinant (81242424577/68719476736) (3/512)))) (.leaf false (.determinant (81378238003/68719476736) (1/256)))) (.leaf false (.determinant (82137779819/68719476736) (1/256)))))))) (.split 0 (.split 4 (.split 2 (.split 1 (.split 6 (.leaf false (.determinant (79351896603/68719476736) (7/1024))) (.split 2 (.leaf false (.determinant (40205618691/34359738368) (3/512))) (.leaf false (.determinant (5022913785/4294967296) (3/512))))) (.leaf false (.shape (57/512) (1/256)))) (.split 6 (.split 1 (.split 1 (.split 4 (.split 2 (.leaf false (.determinant (40455533237/34359738368) (3/512))) (.leaf false (.determinant (80791195955/68719476736) (3/512)))) (.leaf false (.determinant (40354506183/34359738368) (5/1024)))) (.leaf false (.determinant (80806112629/68719476736) (5/1024)))) (.leaf false (.determinant (81872598775/68719476736) (1/256)))) (.split 1 (.split 1 (.split 4 (.split 2 (.leaf false (.determinant (80854761561/68719476736) (3/512))) (.leaf false (.determinant (2523805367/2147483648) (3/512)))) (.leaf false (.determinant (40321250213/34359738368) (5/1024)))) (.leaf false (.determinant (80744910735/68719476736) (5/1024)))) (.leaf false (.determinant (81814122805/68719476736) (1/256)))))) (.split 2 (.split 1 (.split 6 (.leaf false (.determinant (80604718323/68719476736) (5/1024))) (.leaf false (.determinant (80451141079/68719476736) (5/1024)))) (.leaf false (.determinant (10073437967/8589934592) (3/1024)))) (.split 1 (.split 6 (.split 1 (.leaf false (.determinant (40354195369/34359738368) (5/1024))) (.leaf false (.determinant (81953837427/68719476736) (1/256)))) (.split 1 (.leaf false (.determinant (10075752843/8589934592) (5/1024))) (.leaf false (.determinant (81854070973/68719476736) (1/256))))) (.split 0 (.leaf false (.determinant (80759237787/68719476736) (3/1024))) (.leaf false (.determinant (10064125701/8589934592) (3/1024))))))) (.split 4 (.split 2 (.split 1 (.split 6 (.leaf false (.determinant (19752160995/17179869184) (7/1024))) (.split 1 (.split 0 (.leaf false (.grouped (1025/512) (319/256) (1035/512))) (.leaf false (.grouped (1005/512) (295/256) (1017/512)))) (.leaf false (.determinant (20138071063/17179869184) (5/1024))))) (.leaf false (.shape (57/512) (1/256)))) (.split 6 (.split 1 (.split 1 (.split 2 (.leaf false (.determinant (10038639339/8589934592) (7/1024))) (.split 1 (.leaf false (.grouped (1019/512) (567/512) (517/256))) (.leaf false (.determinant (40546715011/34359738368) (3/512))))) (.leaf false (.determinant (80483960861/68719476736) (5/1024)))) (.leaf false (.determinant (81565115041/68719476736) (1/256)))) (.split 1 (.split 1 (.split 0 (.split 0 (.leaf false (.grouped (127/64) (145/128) (259/128))) (.leaf false (.grouped (509/256) (145/128) (1051/512)))) (.leaf false (.grouped (1021/512) (145/128) (1049/512)))) (.leaf false (.determinant (40209161403/34359738368) (5/1024)))) (.leaf false (.determinant (81501794713/68719476736) (1/256)))))) (.split 2 (.split 1 (.split 1 (.split 6 (.leaf false (.determinant (80342791067/68719476736) (3/512))) (.split 0 (.leaf false (.determinant (40271199865/34359738368) (5/1024))) (.leaf false (.grouped (1023/512) (311/256) (1049/512))))) (.leaf false (.determinant (9922078833/8589934592) (1/256)))) (.leaf false (.determinant (40044027051/34359738368) (1/256)))) (.split 1 (.split 6 (.split 1 (.split 2 (.leaf false (.determinant (40704509691/34359738368) (3/512))) (.leaf false (.determinant (81285443613/68719476736) (3/512)))) (.leaf false (.determinant (10175107107/8589934592) (1/256)))) (.split 1 (.split 1 (.leaf false (.grouped (1029/512) (145/128) (521/256))) (.leaf false (.determinant (20216012495/17179869184) (5/1024)))) (.leaf false (.determinant (20327526445/17179869184) (1/256))))) (.split 1 (.leaf false (.determinant (80186545387/68719476736) (1/256))) (.leaf false (.determinant (80759736019/68719476736) (1/256))))))))) (by decide +kernel)

theorem part2481 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, false), (0, false), (2, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (57/32) (859/512) (1011/512))) (by decide +kernel)

theorem part2482 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, false), (0, false), (2, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (113/64) (209/128) (1081/512))) (.leaf false (.grouped (919/512) (209/128) (539/256)))) (by decide +kernel)

theorem part2483 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, false), (0, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (57/32) (801/512) (1013/512))) (by decide +kernel)

theorem part2484 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, false), (0, false), (2, true), (1, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (981/512) (201/128) (537/256))) (by decide +kernel)

theorem part2485 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, false), (0, false), (2, true), (1, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (109/64) (193/128) (273/128))) (.leaf false (.grouped (111/64) (193/128) (17/8)))) (by decide +kernel)

theorem part2486 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, false), (0, true), (2, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (979/512) (49/32) (533/256))) (by decide +kernel)

theorem part2487 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, false), (0, true), (2, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (903/512) (53/32) (539/256))) (.leaf false (.grouped (917/512) (53/32) (253/128)))) (by decide +kernel)

theorem part2488 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, false), (0, true), (2, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (979/512) (393/256) (1065/512))) (by decide +kernel)

theorem part2489 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, false), (0, true), (2, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (903/512) (393/256) (1081/512))) (.leaf false (.grouped (917/512) (393/256) (539/256)))) (by decide +kernel)

theorem part2490 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, true), (3, false), (0, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (209/128) (859/512) (1085/512))) (by decide +kernel)

theorem part2491 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, true), (3, false), (0, false), (1, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (829/512) (209/128) (547/256))) (.leaf false (.grouped (203/128) (209/128) (1091/512)))) (.split 0 (.leaf false (.grouped (861/512) (209/128) (1103/512))) (.leaf false (.grouped (219/128) (209/128) (1099/512))))) (by decide +kernel)

theorem part2492 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, true), (3, false), (0, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (417/256) (827/512) (135/64))) (by decide +kernel)

theorem part2493 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, true), (3, false), (0, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (417/256) (209/128) (271/128))) (.leaf false (.grouped (441/256) (209/128) (1091/512)))) (by decide +kernel)

theorem part2494 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, true), (3, true), (0, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (391/256) (891/512) (273/128))) (.leaf false (.grouped (797/512) (891/512) (1089/512)))) (by decide +kernel)

theorem part2495 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, true), (3, true), (0, false), (1, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (431/256) (233/128) (1097/512))) (.leaf false (.grouped (797/512) (225/128) (1095/512)))) (.split 3 (.leaf false (.grouped (453/256) (217/128) (1107/512))) (.leaf false (.grouped (883/512) (221/128) (555/256))))) (by decide +kernel)

theorem part2496 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, true), (3, true), (0, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (205/128) (859/512) (1081/512))) (by decide +kernel)

theorem part2497 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, false), (3, true), (3, true), (0, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (213/128) (217/128) (67/32))) (.leaf false (.grouped (229/128) (217/128) (549/256)))) (by decide +kernel)

theorem part2498 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, false), (6, false), (1, false), (0, false)]) :=
  sound _ (.leaf true (.grouped (249/128) (815/512) (1083/512))) (by decide +kernel)

theorem part2499 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, false), (6, false), (1, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (489/256) (97/64) (1077/512))) (by decide +kernel)

theorem part2500 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, false), (6, false), (1, true), (2, false)]) :=
  sound _ (.split 0 (.split 4 (.leaf false (.grouped (121/64) (817/512) (133/64))) (.split 0 (.leaf false (.grouped (123/64) (817/512) (1057/512))) (.leaf false (.grouped (999/512) (817/512) (495/256))))) (.split 0 (.leaf false (.grouped (1003/512) (753/512) (1053/512))) (.leaf false (.grouped (1017/512) (753/512) (525/256))))) (by decide +kernel)

theorem part2501 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, false), (6, false), (1, true), (2, true), (4, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (993/512) (51/32) (267/128))) (.leaf false (.grouped (61/32) (51/32) (133/64)))) (by decide +kernel)

theorem part2502 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, false), (6, false), (1, true), (2, true), (4, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (483/256) (47/32) (1055/512))) (by decide +kernel)

theorem part2503 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, false), (6, false), (1, true), (2, true), (4, true)]) :=
  sound _ (.split 0 (.split 4 (.split 0 (.leaf false (.grouped (505/256) (51/32) (265/128))) (.leaf false (.grouped (993/512) (47/32) (33/16)))) (.leaf true (.grouped (15/8) (49/32) (1017/512)))) (.split 0 (.leaf false (.grouped (507/256) (47/32) (1047/512))) (.leaf false (.grouped (1029/512) (47/32) (979/512))))) (by decide +kernel)

theorem part2504 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, false), (6, true), (4, false), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (121/64) (49/32) (1065/512))) (.split 0 (.leaf false (.grouped (977/512) (411/256) (535/256))) (.leaf false (.grouped (61/32) (411/256) (267/128))))) (by decide +kernel)

theorem part2505 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, false), (6, true), (4, false), (0, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (499/256) (201/128) (265/128))) (.split 0 (.leaf false (.grouped (991/512) (807/512) (1063/512))) (.leaf false (.grouped (503/256) (807/512) (265/128))))) (by decide +kernel)

theorem part2506 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, false), (6, true), (4, true)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.grouped (991/512) (49/32) (495/256))) (.split 2 (.leaf false (.grouped (991/512) (793/512) (993/512))) (.split 0 (.leaf false (.grouped (123/64) (99/64) (249/128))) (.leaf false (.grouped (999/512) (99/64) (993/512)))))) (.split 1 (.leaf false (.grouped (1021/512) (53/32) (985/512))) (.split 0 (.leaf false (.grouped (507/256) (379/256) (495/256))) (.leaf false (.grouped (1029/512) (411/256) (987/512)))))) (by decide +kernel)

theorem part2507 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, true), (4, false), (6, false), (5, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (121/64) (805/512) (503/256))) (.leaf false (.grouped (499/256) (805/512) (125/64)))) (by decide +kernel)

theorem part2508 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, true), (4, false), (6, false), (5, false), (1, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (29/16) (843/512) (507/256))) (.leaf false (.grouped (57/32) (779/512) (505/256)))) (.leaf false (.grouped (467/256) (843/512) (501/256)))) (by decide +kernel)

theorem part2509 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, true), (4, false), (6, false), (5, true), (0, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (113/64) (829/512) (1011/512))) (.leaf false (.grouped (57/32) (829/512) (63/32)))) (by decide +kernel)

theorem part2510 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, true), (4, false), (6, false), (5, true), (0, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (121/64) (391/256) (253/128))) (.split 0 (.leaf false (.grouped (29/16) (817/512) (1083/512))) (.leaf false (.grouped (57/32) (817/512) (1015/512))))) (by decide +kernel)

theorem part2511 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, true), (4, false), (6, false), (5, true), (0, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (927/512) (829/512) (503/256))) (.leaf false (.grouped (941/512) (829/512) (1003/512)))) (by decide +kernel)

theorem part2512 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, true), (4, false), (6, false), (5, true), (0, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (499/256) (391/256) (503/256))) (.leaf false (.grouped (475/256) (817/512) (1039/512)))) (by decide +kernel)

theorem part2513 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, true), (4, false), (6, true), (5, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (7/4) (831/512) (505/256))) (.leaf false (.grouped (57/32) (831/512) (63/32)))) (.leaf false (.grouped (467/256) (831/512) (125/64)))) (by decide +kernel)

theorem part2514 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, true), (4, false), (6, true), (5, true), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (121/64) (849/512) (505/256))) (.split 2 (.leaf false (.grouped (113/64) (429/256) (1013/512))) (.split 0 (.leaf false (.grouped (7/4) (793/512) (1021/512))) (.leaf false (.grouped (57/32) (793/512) (1017/512)))))) (by decide +kernel)

theorem part2515 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, true), (4, false), (6, true), (5, true), (0, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (451/256) (805/512) (251/128))) (.split 0 (.leaf false (.grouped (927/512) (101/64) (505/256))) (.leaf false (.grouped (941/512) (101/64) (1007/512))))) (by decide +kernel)

theorem part2516 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, true), (4, true), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2517 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, false), (3, true), (4, true), (5, true)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.grouped (933/512) (207/128) (497/256))) (.split 0 (.leaf false (.grouped (893/512) (401/256) (937/512))) (.leaf false (.grouped (941/512) (401/256) (467/256))))) (.split 0 (.leaf false (.grouped (227/128) (399/256) (957/512))) (.leaf false (.grouped (469/256) (407/256) (923/512))))) (by decide +kernel)

theorem part2518 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, true), (4, false), (3, false), (6, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (1565/1024))) (.leaf false (.firstMoment (1547/1024)))) (by decide +kernel)

theorem part2519 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, true), (4, false), (3, false), (6, false), (5, true), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (899/512) (809/512) (1015/512))) (.split 0 (.leaf false (.grouped (859/512) (815/512) (497/256))) (.leaf false (.grouped (437/256) (847/512) (479/256))))) (by decide +kernel)

theorem part2520 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, true), (4, false), (3, false), (6, false), (5, true), (0, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (825/512) (397/256) (949/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2521 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, true), (4, false), (3, false), (6, true), (5, false)]) :=
  sound _ (.leaf false (.secondMoment (415/256))) (by decide +kernel)

theorem part2522 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, true), (4, false), (3, false), (6, true), (5, true), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (899/512) (849/512) (507/256))) (.split 0 (.leaf false (.grouped (827/512) (823/512) (1025/512))) (.leaf false (.grouped (453/256) (823/512) (511/256))))) (by decide +kernel)

theorem part2523 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, true), (4, false), (3, false), (6, true), (5, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (857/512) (417/256) (253/128))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2524 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, true), (4, false), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2525 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, false), (4, true), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2526 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, false), (4, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (113/64) (861/512) (1015/512))) (.leaf false (.grouped (919/512) (861/512) (1013/512)))) (by decide +kernel)

theorem part2527 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, false), (4, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (61/32) (407/256) (1015/512))) (.split 0 (.leaf false (.grouped (113/64) (785/512) (511/256))) (.leaf false (.grouped (919/512) (785/512) (509/256))))) (by decide +kernel)

theorem part2528 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, false), (4, true), (4, false), (2, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (933/512) (873/512) (251/128))) (by decide +kernel)

theorem part2529 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, false), (4, true), (4, false), (2, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (463/256) (425/256) (63/32))) (.leaf false (.grouped (941/512) (425/256) (503/256)))) (by decide +kernel)

theorem part2530 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, false), (4, true), (4, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (933/512) (407/256) (1005/512))) (by decide +kernel)

theorem part2531 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, false), (4, true), (4, false), (2, true), (1, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (461/256) (785/512) (269/128))) (.leaf false (.grouped (465/256) (785/512) (537/256)))) (.leaf false (.grouped (941/512) (809/512) (1039/512)))) (by decide +kernel)

theorem part2532 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, false), (4, true), (4, true), (3, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (123/64) (797/512) (31/16))) (.leaf false (.grouped (999/512) (797/512) (495/256)))) (by decide +kernel)

theorem part2533 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, false), (4, true), (4, true), (3, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1055/512) (407/256) (991/512))) (.split 0 (.leaf false (.grouped (123/64) (785/512) (529/256))) (.leaf false (.grouped (999/512) (785/512) (1055/512))))) (by decide +kernel)

theorem part2534 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, false), (4, true), (4, true), (3, true), (5, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (933/512) (835/512) (997/512))) (.split 5 (.split 0 (.leaf false (.secondMoment (209/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (893/512) (803/512) (469/256))))) (by decide +kernel)

theorem part2535 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, false), (4, true), (4, true), (3, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (925/512) (831/512) (999/512))) (.leaf false (.grouped (925/512) (815/512) (249/128)))) (by decide +kernel)

theorem part2536 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, true), (1, false), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (837/512) (809/512) (1069/512))) (.split 0 (.leaf false (.grouped (411/256) (857/512) (537/256))) (.leaf false (.grouped (419/256) (841/512) (1071/512))))) (by decide +kernel)

theorem part2537 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, true), (1, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (859/512) (823/512) (1075/512))) (.split 0 (.leaf false (.grouped (221/128) (807/512) (1083/512))) (.leaf false (.grouped (867/512) (807/512) (135/64))))) (by decide +kernel)

theorem part2538 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, true), (1, true), (4, false)]) :=
  sound _ (.split 3 (.split 2 (.leaf false (.grouped (209/128) (425/256) (1093/512))) (.leaf false (.grouped (225/128) (849/512) (1101/512)))) (.split 0 (.leaf false (.grouped (419/256) (903/512) (1059/512))) (.leaf false (.grouped (797/512) (879/512) (65/32))))) (by decide +kernel)

theorem part2539 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, true), (1, true), (4, true), (4, false), (2, false), (3, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (823/512) (425/256) (511/256))) (.leaf false (.grouped (831/512) (425/256) (255/128)))) (.leaf false (.grouped (405/256) (409/256) (1049/512)))) (by decide +kernel)

theorem part2540 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, true), (1, true), (4, true), (4, false), (2, false), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.grouped (827/512) (211/128) (1025/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2541 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, true), (1, true), (4, true), (4, false), (2, true)]) :=
  sound _ (.split 3 (.split 1 (.leaf false (.grouped (835/512) (99/64) (1089/512))) (.split 0 (.leaf false (.grouped (875/512) (843/512) (137/64))) (.leaf false (.grouped (437/256) (779/512) (273/128))))) (.split 5 (.leaf false (.grouped (859/512) (211/128) (1003/512))) (.leaf false (.grouped (827/512) (427/256) (519/256))))) (by decide +kernel)

theorem part2542 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, false), (3, true), (1, true), (4, true), (4, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.secondMoment (101/64))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2543 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, false), (4, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (463/256) (829/512) (1055/512))) (by decide +kernel)

theorem part2544 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, false), (4, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (467/256) (25/16) (1075/512))) (.leaf false (.grouped (949/512) (25/16) (1009/512)))) (by decide +kernel)

theorem part2545 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, false), (4, true), (6, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (121/64) (411/256) (33/16))) (.leaf false (.grouped (491/256) (411/256) (527/256)))) (by decide +kernel)

theorem part2546 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, false), (4, true), (6, false), (1, true), (4, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (963/512) (831/512) (1065/512))) (by decide +kernel)

theorem part2547 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, false), (2, false), (5, true), (0, true), (3, false), (4, true), (6, false), (1, true), (4, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (239/128) (831/512) (251/128))) (.leaf false (.grouped (971/512) (767/512) (125/64)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
