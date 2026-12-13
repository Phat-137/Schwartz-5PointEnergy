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

theorem part3443 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false), (5, true), (1, true), (0, true)]) :=
  sound _ (.split 2 (.split 1 (.leaf false (.grouped (997/512) (173/128) (1065/512))) (.leaf false (.grouped (997/512) (655/512) (533/256)))) (.leaf false (.grouped (1029/512) (681/512) (533/256)))) (by decide +kernel)

theorem part3444 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (501/256) (21/16) (131/64))) (by decide +kernel)

theorem part3445 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, true), (3, false), (4, true), (5, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (1021/512) (347/256) (519/256))) (by decide +kernel)

theorem part3446 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, true), (3, false), (4, true), (5, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1037/512) (331/256) (1029/512))) (.leaf false (.grouped (541/256) (299/256) (15/8)))) (by decide +kernel)

theorem part3447 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, true), (3, false), (4, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (513/256) (169/128) (1037/512))) (.leaf false (.grouped (1071/512) (169/128) (129/64)))) (by decide +kernel)

theorem part3448 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, true), (3, true), (5, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (241/128) (331/256) (1075/512))) (by decide +kernel)

theorem part3449 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, true), (3, true), (5, false), (4, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (247/128) (331/256) (1061/512))) (.leaf false (.grouped (1017/512) (299/256) (245/128)))) (by decide +kernel)

theorem part3450 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, true), (3, true), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (495/256) (341/256) (531/256))) (.split 0 (.leaf false (.grouped (123/64) (669/512) (267/128))) (.leaf false (.grouped (249/128) (669/512) (1063/512))))) (by decide +kernel)

theorem part3451 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, false), (4, false), (1, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (469/256) (833/512) (525/256))) (by decide +kernel)

theorem part3452 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, false), (4, false), (1, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (249/128) (865/512) (1065/512))) (by decide +kernel)

theorem part3453 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, false), (4, false), (1, true), (0, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (953/512) (49/32) (1009/512))) (.leaf false (.grouped (491/256) (13/8) (1007/512)))) (by decide +kernel)

theorem part3454 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, false), (4, false), (1, true), (0, false), (3, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (453/256) (419/256) (1011/512))) (by decide +kernel)

theorem part3455 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, false), (4, false), (1, true), (0, false), (3, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (453/256) (201/128) (1045/512))) (by decide +kernel)

theorem part3456 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, false), (4, false), (1, true), (0, false), (3, true), (2, true), (1, true)]) :=
  sound _ (.split 5 (.leaf false (.grouped (461/256) (819/512) (1019/512))) (.leaf false (.grouped (453/256) (207/128) (493/256)))) (by decide +kernel)

theorem part3457 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, false), (4, false), (1, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (237/128) (25/16) (251/128))) (by decide +kernel)

theorem part3458 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, false), (4, true), (5, false), (3, false)]) :=
  sound _ (.split 1 (.split 0 (.split 0 (.leaf false (.grouped (975/512) (203/128) (1057/512))) (.leaf false (.grouped (1013/512) (207/128) (33/16)))) (.leaf false (.grouped (129/64) (207/128) (1051/512)))) (.split 4 (.split 0 (.split 0 (.leaf false (.grouped (243/128) (397/256) (971/512))) (.leaf false (.grouped (1033/512) (413/256) (501/256)))) (.leaf false (.grouped (1053/512) (413/256) (499/256)))) (.leaf false (.secondMoment (209/128))))) (by decide +kernel)

theorem part3459 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, false), (4, true), (5, false), (3, true)]) :=
  sound _ (.split 4 (.split 0 (.split 1 (.leaf false (.grouped (465/256) (207/128) (515/256))) (.split 0 (.leaf false (.grouped (923/512) (413/256) (61/32))) (.leaf false (.grouped (969/512) (413/256) (1007/512))))) (.leaf false (.grouped (235/128) (799/512) (961/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3460 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, false), (4, true), (5, true), (1, false), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1003/512) (883/512) (1059/512))) (.split 0 (.leaf false (.grouped (241/128) (857/512) (531/256))) (.leaf false (.grouped (489/256) (857/512) (1061/512))))) (by decide +kernel)

theorem part3461 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, false), (4, true), (5, true), (1, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (975/512) (837/512) (33/16))) (.leaf false (.grouped (251/128) (869/512) (1055/512)))) (by decide +kernel)

theorem part3462 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, false), (4, true), (5, true), (1, true), (0, false), (3, false)]) :=
  sound _ (.split 6 (.split 4 (.leaf false (.grouped (489/256) (193/128) (969/512))) (.leaf false (.grouped (1001/512) (193/128) (929/512)))) (.leaf false (.grouped (503/256) (109/64) (939/512)))) (by decide +kernel)

theorem part3463 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, false), (4, true), (5, true), (1, true), (0, false), (3, true)]) :=
  sound _ (.split 6 (.split 4 (.split 0 (.leaf false (.grouped (907/512) (201/128) (489/256))) (.leaf false (.grouped (937/512) (201/128) (63/32)))) (.leaf false (.grouped (935/512) (197/128) (919/512)))) (.leaf false (.grouped (115/64) (103/64) (487/256)))) (by decide +kernel)

theorem part3464 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, false), (4, true), (5, true), (1, true), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (127/64) (803/512) (481/256))) (.split 0 (.leaf false (.grouped (237/128) (803/512) (125/64))) (.leaf false (.grouped (977/512) (835/512) (999/512))))) (by decide +kernel)

theorem part3465 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, false), (0, false), (6, false)]) :=
  sound _ (.split 5 (.split 5 (.split 5 (.split 0 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3466 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, false), (0, false), (6, true), (5, false), (0, false), (1, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (123/64) (799/512) (123/64))) (.leaf false (.grouped (119/64) (399/256) (985/512)))) (by decide +kernel)

theorem part3467 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, false), (0, false), (6, true), (5, false), (0, false), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3468 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, false), (0, false), (6, true), (5, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (3/2))) (.leaf false (.secondMoment (389/256)))) (by decide +kernel)

theorem part3469 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, false), (0, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3470 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, false), (0, true), (6, false), (5, false)]) :=
  sound _ (.split 0 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3471 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, false), (0, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3472 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, false), (0, true), (6, true), (5, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (481/256) (793/512) (973/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3473 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, false), (0, true), (6, true), (5, false), (1, true)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.firstMoment (777/512))) (.leaf false (.grouped (477/256) (391/256) (933/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3474 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, false), (0, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3475 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, true), (0, false), (6, false), (1, false), (2, false)]) :=
  sound _ (.leaf false (.secondMoment (211/128))) (by decide +kernel)

theorem part3476 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, true), (0, false), (6, false), (1, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (479/256) (403/256) (491/256))) (by decide +kernel)

theorem part3477 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, true), (0, false), (6, false), (1, true), (5, false), (2, false)]) :=
  sound _ (.leaf false (.firstMoment (403/256))) (by decide +kernel)

theorem part3478 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, true), (0, false), (6, false), (1, true), (5, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (119/64) (201/128) (937/512))) (.leaf false (.grouped (965/512) (201/128) (933/512)))) (by decide +kernel)

theorem part3479 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, true), (0, false), (6, false), (1, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3480 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, true), (0, false), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (471/256) (811/512) (983/512))) (.leaf false (.grouped (467/256) (787/512) (913/512)))) (by decide +kernel)

theorem part3481 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, true), (0, true), (6, false), (5, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (969/512) (815/512) (1013/512))) (.leaf false (.grouped (961/512) (395/256) (939/512)))) (by decide +kernel)

theorem part3482 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, true), (0, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3483 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true), (6, true), (0, true), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3484 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, false), (1, false), (2, false), (3, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (107/64) (865/512) (1071/512))) (.leaf false (.grouped (869/512) (865/512) (503/256)))) (by decide +kernel)

theorem part3485 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, false), (1, false), (2, false), (3, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (889/512) (865/512) (1001/512))) (by decide +kernel)

theorem part3486 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, false), (1, false), (2, false), (3, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (53/32) (55/32) (249/128))) (.leaf false (.grouped (437/256) (59/32) (249/128)))) (by decide +kernel)

theorem part3487 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, false), (1, false), (2, false), (3, true), (1, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (905/512) (459/256) (1073/512))) (.leaf false (.grouped (855/512) (459/256) (63/32)))) (.leaf false (.grouped (437/256) (459/256) (251/128)))) (by decide +kernel)

theorem part3488 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, false), (1, false), (2, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (821/512) (821/512) (1067/512))) (.leaf false (.grouped (847/512) (821/512) (999/512)))) (by decide +kernel)

theorem part3489 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, false), (1, false), (2, true), (1, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (407/256) (813/512) (1087/512))) (.leaf false (.grouped (207/128) (781/512) (271/128)))) (.leaf false (.grouped (847/512) (781/512) (1077/512)))) (by decide +kernel)

theorem part3490 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, false), (1, true), (2, false), (3, false), (2, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (111/64) (435/256) (1015/512))) (.leaf false (.grouped (869/512) (435/256) (507/256)))) (.leaf false (.grouped (889/512) (467/256) (1011/512)))) (by decide +kernel)

theorem part3491 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, false), (1, true), (2, false), (3, false), (2, true), (1, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (115/64) (217/128) (543/256))) (.leaf false (.grouped (933/512) (217/128) (255/128)))) (.leaf false (.grouped (953/512) (217/128) (127/64)))) (by decide +kernel)

theorem part3492 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, false), (1, true), (2, false), (3, false), (2, true), (1, true)]) :=
  sound _ (.split 0 (.split 5 (.split 0 (.leaf false (.grouped (107/64) (851/512) (129/64))) (.leaf false (.grouped (933/512) (851/512) (1029/512)))) (.leaf false (.grouped (447/256) (215/128) (125/64)))) (.leaf false (.grouped (953/512) (857/512) (511/256)))) (by decide +kernel)

theorem part3493 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, false), (1, true), (2, false), (3, true), (0, false)]) :=
  sound _ (.split 1 (.split 2 (.leaf false (.grouped (51/32) (109/64) (253/128))) (.leaf false (.grouped (13/8) (217/128) (1055/512)))) (.split 3 (.leaf false (.grouped (225/128) (445/256) (257/128))) (.leaf false (.grouped (829/512) (445/256) (515/256))))) (by decide +kernel)

theorem part3494 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, false), (1, true), (2, false), (3, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (453/256) (7/4) (507/256))) (by decide +kernel)

theorem part3495 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, false), (1, true), (2, true), (3, false), (1, false), (2, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (107/64) (793/512) (1031/512))) (.leaf false (.grouped (869/512) (793/512) (257/128)))) (.leaf false (.grouped (953/512) (793/512) (511/256)))) (by decide +kernel)

theorem part3496 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, false), (1, true), (2, true), (3, false), (1, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (447/256) (779/512) (1099/512))) (.leaf false (.grouped (889/512) (715/512) (257/128)))) (by decide +kernel)

theorem part3497 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, false), (1, true), (2, true), (3, false), (1, true)]) :=
  sound _ (.split 2 (.split 0 (.split 6 (.split 5 (.split 0 (.leaf false (.grouped (113/64) (201/128) (1045/512))) (.leaf false (.grouped (933/512) (185/128) (1041/512)))) (.leaf false (.grouped (447/256) (799/512) (1013/512)))) (.leaf false (.grouped (431/256) (817/512) (1035/512)))) (.leaf false (.grouped (889/512) (779/512) (515/256)))) (.split 0 (.split 1 (.leaf false (.grouped (447/256) (199/128) (1077/512))) (.split 0 (.leaf false (.grouped (113/64) (807/512) (1053/512))) (.leaf false (.grouped (869/512) (759/512) (1049/512))))) (.leaf false (.grouped (889/512) (381/256) (519/256))))) (by decide +kernel)

theorem part3498 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, false), (1, true), (2, true), (3, true), (1, false)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (53/32) (857/512) (267/128))) (.leaf false (.grouped (55/32) (811/512) (1113/512)))) (.leaf false (.grouped (405/256) (51/32) (517/256)))) (by decide +kernel)

theorem part3499 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, false), (1, true), (2, true), (3, true), (1, true)]) :=
  sound _ (.split 0 (.split 2 (.split 0 (.leaf false (.grouped (849/512) (851/512) (259/128))) (.leaf false (.grouped (855/512) (779/512) (1049/512)))) (.split 0 (.leaf false (.grouped (921/512) (405/256) (1069/512))) (.leaf false (.grouped (919/512) (381/256) (1065/512))))) (.leaf false (.grouped (421/256) (417/256) (131/64)))) (by decide +kernel)

theorem part3500 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, false), (4, false), (6, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3501 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, false), (4, false), (6, false), (5, true), (2, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3502 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, false), (4, false), (6, false), (5, true), (2, true), (1, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.grouped (861/512) (761/512) (67/32))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3503 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, false), (4, false), (6, false), (5, true), (2, true), (1, true)]) :=
  sound _ (.split 3 (.split 0 (.split 0 (.leaf false (.grouped (419/256) (773/512) (933/512))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3504 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, false), (4, false), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 3 (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3505 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3506 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, false), (6, false), (4, false), (2, false)]) :=
  sound _ (.split 0 (.split 3 (.split 0 (.leaf false (.grouped (423/256) (203/128) (909/512))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (833/512) (205/128) (881/512)))) (by decide +kernel)

theorem part3507 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, false), (6, false), (4, false), (2, true), (1, false)]) :=
  sound _ (.split 1 (.split 0 (.leaf false (.grouped (855/512) (789/512) (63/32))) (.leaf false (.grouped (945/512) (789/512) (251/128)))) (.split 3 (.split 0 (.leaf false (.grouped (893/512) (749/512) (255/128))) (.leaf false (.grouped (983/512) (749/512) (507/256)))) (.leaf false (.grouped (417/256) (813/512) (255/128))))) (by decide +kernel)

theorem part3508 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, false), (6, false), (4, false), (2, true), (1, true), (1, false)]) :=
  sound _ (.split 2 (.split 3 (.split 0 (.leaf false (.grouped (893/512) (95/64) (257/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (449/256) (95/64) (1035/512)))) (.split 3 (.split 0 (.leaf false (.grouped (893/512) (341/256) (259/128))) (.leaf false (.secondMoment (13/8)))) (.leaf false (.grouped (449/256) (341/256) (1047/512))))) (by decide +kernel)

theorem part3509 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, false), (6, false), (4, false), (2, true), (1, true), (1, true)]) :=
  sound _ (.split 3 (.split 0 (.split 2 (.leaf false (.grouped (893/512) (747/512) (973/512))) (.leaf false (.grouped (917/512) (381/256) (1015/512)))) (.leaf false (.grouped (919/512) (769/512) (967/512)))) (.leaf false (.grouped (433/256) (801/512) (951/512)))) (by decide +kernel)

theorem part3510 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, false), (6, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3511 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, false), (6, true), (4, false), (2, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3512 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, false), (6, true), (4, false), (2, true)]) :=
  sound _ (.split 3 (.split 0 (.split 1 (.leaf false (.grouped (957/512) (209/128) (63/32))) (.leaf false (.grouped (861/512) (49/32) (961/512)))) (.leaf false (.firstMoment (3/2)))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3513 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, false), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3514 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, true), (6, false), (0, false), (4, false), (1, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (53/32) (841/512) (251/128))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.grouped (51/32) (775/512) (127/64))) (.leaf false (.grouped (431/256) (775/512) (1013/512))))) (by decide +kernel)

theorem part3515 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, true), (6, false), (0, false), (4, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (823/512) (101/64) (957/512))) (by decide +kernel)

theorem part3516 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, true), (6, false), (0, false), (4, false), (1, true), (2, true)]) :=
  sound _ (.split 3 (.split 2 (.leaf false (.grouped (861/512) (191/128) (241/128))) (.split 0 (.leaf false (.grouped (443/256) (375/256) (977/512))) (.leaf false (.grouped (225/128) (375/256) (1037/512))))) (.leaf false (.grouped (829/512) (795/512) (925/512)))) (by decide +kernel)

theorem part3517 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, true), (6, false), (0, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3518 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, true), (6, false), (0, true), (4, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (849/512) (207/128) (225/128))) (by decide +kernel)

theorem part3519 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, true), (6, false), (0, true), (4, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (881/512) (775/512) (503/256))) (.split 0 (.leaf false (.grouped (843/512) (755/512) (967/512))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3520 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, true), (6, false), (0, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3521 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, true), (6, true), (4, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (823/512) (27/16) (449/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3522 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, true), (6, true), (4, false), (2, true)]) :=
  sound _ (.split 0 (.split 1 (.split 0 (.leaf false (.grouped (53/32) (843/512) (1009/512))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (799/512) (767/512) (919/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3523 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (6, true), (4, true), (5, true), (5, true), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3524 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, false), (6, false), (0, false), (5, false), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (203/128))) (.leaf false (.grouped (815/512) (187/128) (911/512)))) (by decide +kernel)

theorem part3525 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, false), (6, false), (0, false), (5, false), (2, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (905/512) (663/512) (505/256))))) (by decide +kernel)

theorem part3526 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, false), (6, false), (0, false), (5, false), (2, true), (4, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3527 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, false), (6, false), (0, false), (5, false), (2, true), (4, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3528 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, false), (6, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3529 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, false), (6, false), (0, true), (5, false)]) :=
  sound _ (.split 5 (.split 6 (.leaf false (.secondMoment (385/256))) (.split 4 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3530 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, false), (6, false), (0, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3531 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, false), (6, true), (5, false), (0, false), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.secondMoment (101/64))) (.leaf false (.grouped (847/512) (377/256) (975/512)))) (by decide +kernel)

theorem part3532 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, false), (6, true), (5, false), (0, false), (1, true), (6, false)]) :=
  sound _ (.split 6 (.leaf false (.grouped (815/512) (95/64) (927/512))) (.leaf false (.grouped (815/512) (381/256) (927/512)))) (by decide +kernel)

theorem part3533 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, false), (6, true), (5, false), (0, false), (1, true), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (815/512) (761/512) (927/512))) (.leaf false (.grouped (815/512) (375/256) (933/512)))) (by decide +kernel)

theorem part3534 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, false), (6, true), (5, false), (0, true), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (215/128) (361/256) (1003/512)))) (by decide +kernel)

theorem part3535 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, false), (6, true), (5, false), (0, true), (1, true)]) :=
  sound _ (.split 6 (.split 1 (.leaf false (.grouped (207/128) (379/256) (461/256))) (.leaf false (.grouped (203/128) (747/512) (927/512)))) (.leaf false (.grouped (203/128) (189/128) (461/256)))) (by decide +kernel)

theorem part3536 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3537 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, true), (6, false), (5, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (3/2))) (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (3/2))))) (by decide +kernel)

theorem part3538 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, true), (6, false), (5, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3539 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3540 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, true), (6, true), (5, false), (0, false), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (873/512) (361/256) (125/64)))) (by decide +kernel)

theorem part3541 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, true), (6, true), (5, false), (0, false), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.grouped (825/512) (47/32) (917/512))) (.leaf false (.secondMoment (97/64)))) (by decide +kernel)

theorem part3542 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, true), (6, true), (5, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3543 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, false), (0, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3544 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, true), (6, false), (0, false), (5, false), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (853/512) (429/256) (31/16))) (.split 0 (.leaf false (.grouped (847/512) (99/64) (1007/512))) (.leaf false (.grouped (215/128) (99/64) (251/128))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
