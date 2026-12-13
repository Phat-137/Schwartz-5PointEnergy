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

theorem part541 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1615/1024))) (by decide +kernel)

theorem part542 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, true), (6, true), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.secondMoment (57/32))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part543 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, true), (6, true), (1, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (435/256))) (.leaf false (.grouped (27/16) (743/512) (947/512)))) (by decide +kernel)

theorem part544 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, true), (6, true), (1, true), (2, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (1593/1024))) (.leaf false (.secondMoment (421/256)))) (by decide +kernel)

theorem part545 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, true), (6, true), (1, true), (2, true), (6, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (235/128) (653/512) (485/256))) (.split 0 (.leaf false (.secondMoment (217/128))) (.leaf false (.secondMoment (217/128))))) (by decide +kernel)

theorem part546 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, true), (5, false), (4, false), (6, false), (5, false), (1, false)]) :=
  sound _ (.split 3 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (773/512)))) (by decide +kernel)

theorem part547 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, true), (5, false), (4, false), (6, false), (5, false), (1, true)]) :=
  sound _ (.split 3 (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (437/256)))) (.leaf false (.firstMoment (1641/1024)))) (by decide +kernel)

theorem part548 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, true), (5, false), (4, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.secondMoment (427/256))) (by decide +kernel)

theorem part549 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, true), (5, false), (4, false), (6, true), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (449/256) (97/64) (1069/512))) (.leaf false (.grouped (441/256) (315/256) (1159/512)))) (by decide +kernel)

theorem part550 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, true), (5, false), (4, false), (6, true), (1, true)]) :=
  sound _ (.split 2 (.split 6 (.split 0 (.leaf false (.grouped (447/256) (181/128) (1001/512))) (.leaf false (.grouped (451/256) (181/128) (499/256)))) (.leaf false (.grouped (453/256) (385/256) (505/256)))) (.split 2 (.split 1 (.leaf false (.grouped (393/256) (33/32) (1115/512))) (.leaf false (.grouped (425/256) (289/256) (1063/512)))) (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (393/256) (433/512) (287/128)))))) (by decide +kernel)

theorem part551 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, true), (5, false), (4, true), (6, false)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.secondMoment (13/8))) (.leaf false (.firstMoment (1569/1024)))) (.leaf false (.secondMoment (413/256)))) (by decide +kernel)

theorem part552 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, true), (5, false), (4, true), (6, true), (5, false), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (51/32))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part553 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, true), (5, false), (4, true), (6, true), (5, false), (6, true)]) :=
  sound _ (.split 4 (.split 3 (.split 3 (.leaf false (.secondMoment (203/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part554 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, true), (5, false), (4, true), (6, true), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (405/256))) (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part555 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, true), (5, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (429/256))) (by decide +kernel)

theorem part556 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, true), (5, true), (6, true), (4, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (433/256) (779/512) (61/32))) (.split 1 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.secondMoment (53/32))) (.leaf false (.grouped (443/256) (297/256) (513/256)))))) (by decide +kernel)

theorem part557 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, true), (5, true), (6, true), (4, true)]) :=
  sound _ (.split 5 (.split 4 (.leaf false (.secondMoment (407/256))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part558 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, false), (3, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part559 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, false), (3, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part560 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, false), (3, false), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part561 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, false), (3, false), (1, true), (2, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part562 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, false), (3, false), (1, true), (2, true), (2, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (471/256))))) (by decide +kernel)

theorem part563 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, false), (3, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part564 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part565 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part566 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, false), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part567 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, false), (1, true), (2, true), (2, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 4 (.split 0 (.leaf false (.firstMoment (1629/1024))) (.leaf false (.firstMoment (813/512)))) (.leaf false (.firstMoment (1601/1024))))) (by decide +kernel)

theorem part568 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, true), (4, false), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (867/512) (799/512) (479/256))) (.split 0 (.leaf false (.secondMoment (419/256))) (.leaf false (.secondMoment (209/128))))) (by decide +kernel)

theorem part569 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, true), (4, false), (2, true), (1, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (959/512) (683/512) (1039/512))) (.leaf false (.grouped (483/256) (683/512) (259/128)))) (.leaf false (.grouped (1011/512) (77/64) (135/64)))) (by decide +kernel)

theorem part570 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, true), (4, false), (2, true), (1, true), (5, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part571 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, true), (4, false), (2, true), (1, true), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part572 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part573 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, false), (3, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (387/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part574 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, true), (3, false), (6, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part575 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, true), (3, false), (6, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part576 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, true), (3, false), (6, false), (1, true), (2, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.firstMoment (807/512))) (.leaf false (.firstMoment (403/256)))))) (by decide +kernel)

theorem part577 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, true), (3, false), (6, true), (2, false)]) :=
  sound _ (.split 4 (.split 1 (.leaf false (.secondMoment (217/128))) (.leaf false (.secondMoment (419/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part578 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, true), (3, false), (6, true), (2, true), (1, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.split 2 (.leaf false (.grouped (485/256) (9/8) (259/128))) (.leaf false (.grouped (453/256) (63/64) (1049/512))))) (by decide +kernel)

theorem part579 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, true), (3, false), (6, true), (2, true), (1, true), (4, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (387/256)))) (by decide +kernel)

theorem part580 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, true), (3, false), (6, true), (2, true), (1, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part581 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, false), (5, true), (3, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part582 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, true), (6, false)]) :=
  sound _ (.split 3 (.split 5 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part583 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, true), (6, true), (5, false)]) :=
  sound _ (.split 3 (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part584 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, false), (6, true), (4, true), (6, true), (5, true)]) :=
  sound _ (.split 3 (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part585 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, true), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (103/64))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part586 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, true), (6, true), (3, false), (4, false), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part587 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, true), (6, true), (3, false), (4, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part588 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, true), (6, true), (3, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part589 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, true), (5, true), (6, true), (3, true)]) :=
  sound _ (.split 4 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part590 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part591 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part592 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part593 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, false), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part594 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, false), (1, true), (2, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part595 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part596 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (229/128))) (.leaf false (.secondMoment (457/256)))) (by decide +kernel)

theorem part597 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (231/128))) (by decide +kernel)

theorem part598 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, false), (4, true), (6, true), (3, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (459/256)))) (by decide +kernel)

theorem part599 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, false), (4, true), (6, true), (3, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (459/256))) (.leaf false (.secondMoment (459/256))))) (by decide +kernel)

theorem part600 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (27/16))) (by decide +kernel)

theorem part601 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (221/128)))) (by decide +kernel)

theorem part602 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, false), (6, true), (5, false), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.secondMoment (481/256))) (.leaf false (.grouped (955/512) (735/512) (1043/512)))) (by decide +kernel)

theorem part603 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, false), (6, true), (5, false), (1, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (931/512) (735/512) (63/32))) (.leaf false (.grouped (453/256) (735/512) (503/256)))) (by decide +kernel)

theorem part604 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, false), (6, true), (5, false), (1, true), (4, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.grouped (949/512) (761/512) (1011/512))) (.leaf false (.grouped (15/8) (197/128) (257/128)))) (by decide +kernel)

theorem part605 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, false), (6, true), (5, false), (1, true), (4, true), (2, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (463/256)))) (by decide +kernel)

theorem part606 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, false), (6, true), (5, false), (1, true), (4, true), (2, true), (6, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (241/128) (733/512) (1047/512))) (.leaf false (.grouped (971/512) (733/512) (261/128)))) (by decide +kernel)

theorem part607 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, false), (6, true), (5, false), (1, true), (4, true), (2, true), (6, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (249/128) (187/128) (1047/512))) (.leaf false (.grouped (971/512) (163/128) (257/128)))) (by decide +kernel)

theorem part608 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (907/512) (397/256) (471/256))) (by decide +kernel)

theorem part609 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.secondMoment (433/256))) (.leaf false (.secondMoment (431/256))))) (by decide +kernel)

theorem part610 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (463/256) (385/256) (31/16))) (by decide +kernel)

theorem part611 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, false), (2, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (915/512) (45/32) (245/128))) (.leaf false (.grouped (469/256) (45/32) (993/512)))) (by decide +kernel)

theorem part612 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (467/256) (21/16) (253/128))) (by decide +kernel)

theorem part613 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, false), (2, true), (2, true), (1, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (961/512) (663/512) (1025/512))) (by decide +kernel)

theorem part614 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, false), (2, true), (2, true), (1, true), (4, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (971/512) (663/512) (1001/512))) (.leaf false (.grouped (489/256) (663/512) (499/256)))) (by decide +kernel)

theorem part615 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, false), (2, true), (2, true), (1, true), (4, true), (3, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.grouped (483/256) (653/512) (257/128))) (.leaf false (.grouped (487/256) (589/512) (2/1)))) (.leaf false (.grouped (485/256) (673/512) (1027/512)))) (by decide +kernel)

theorem part616 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.leaf false (.grouped (443/256) (733/512) (945/512)))) (by decide +kernel)

theorem part617 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (459/256) (755/512) (489/256))) (by decide +kernel)

theorem part618 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (909/512) (179/128) (963/512))) (.leaf false (.grouped (225/128) (179/128) (15/8)))) (by decide +kernel)

theorem part619 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (4, true), (3, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (943/512) (735/512) (967/512))) (by decide +kernel)

theorem part620 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (4, true), (3, false), (2, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (247/128) (333/256) (233/128))) (.leaf false (.grouped (249/128) (333/256) (929/512)))) (by decide +kernel)

theorem part621 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (4, true), (3, false), (2, true), (3, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (231/128) (349/256) (945/512))) (by decide +kernel)

theorem part622 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (4, true), (3, false), (2, true), (3, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (931/512) (349/256) (471/256))) (by decide +kernel)

theorem part623 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (4, true), (3, true), (3, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (893/512) (735/512) (477/256))) (by decide +kernel)

theorem part624 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (4, true), (3, true), (3, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (921/512) (357/256) (959/512))) (.leaf false (.grouped (913/512) (357/256) (239/128)))) (by decide +kernel)

theorem part625 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (4, true), (3, true), (3, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (921/512) (735/512) (967/512))) (.split 0 (.leaf false (.grouped (933/512) (357/256) (973/512))) (.leaf false (.grouped (231/128) (357/256) (485/256))))) (by decide +kernel)

theorem part626 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, false), (5, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part627 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, false), (5, true), (1, false)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (221/128)))) (by decide +kernel)

theorem part628 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, false), (5, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.secondMoment (451/256))) (by decide +kernel)

theorem part629 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, false), (5, true), (1, true), (2, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (241/128) (175/128) (57/32))) (.leaf false (.grouped (955/512) (179/128) (909/512)))) (by decide +kernel)

theorem part630 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, false), (5, true), (1, true), (2, true), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (435/256)))) (by decide +kernel)

theorem part631 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, false)]) :=
  sound _ (.split 5 (.split 1 (.leaf false (.grouped (117/64) (795/512) (985/512))) (.split 4 (.leaf false (.grouped (231/128) (757/512) (499/256))) (.split 0 (.leaf false (.grouped (971/512) (773/512) (129/64))) (.leaf false (.grouped (493/256) (789/512) (1045/512)))))) (.leaf false (.secondMoment (451/256)))) (by decide +kernel)

theorem part632 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, false), (4, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (987/512) (357/256) (247/128))) (.leaf false (.grouped (995/512) (357/256) (985/512)))) (by decide +kernel)

theorem part633 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, false), (4, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (991/512) (617/512) (987/512))) (by decide +kernel)

theorem part634 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, false), (4, false), (2, true), (1, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (975/512) (729/512) (983/512))) (by decide +kernel)

theorem part635 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, false), (4, false), (2, true), (1, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (971/512) (705/512) (999/512))) (by decide +kernel)

theorem part636 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, false), (4, false), (2, true), (1, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (489/256) (673/512) (993/512))) (.leaf false (.grouped (493/256) (673/512) (495/256)))) (by decide +kernel)

theorem part637 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, false), (4, true), (5, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.grouped (513/256) (739/512) (903/512))) (.leaf false (.grouped (985/512) (739/512) (225/128)))) (.split 4 (.split 0 (.leaf false (.firstMoment (1595/1024))) (.leaf false (.firstMoment (199/128)))) (.leaf false (.firstMoment (773/512))))) (by decide +kernel)

theorem part638 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (483/256) (373/256) (939/512))) (by decide +kernel)

theorem part639 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, true), (4, false), (5, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (901/512) (739/512) (119/64))) (.leaf false (.grouped (223/128) (739/512) (949/512)))) (by decide +kernel)

theorem part640 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, true), (4, false), (5, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (215/128))) (.leaf false (.secondMoment (429/256)))) (by decide +kernel)

theorem part641 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, true), (4, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (895/512) (365/256) (59/32))) (by decide +kernel)

theorem part642 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, true), (4, true)]) :=
  sound _ (.split 5 (.split 4 (.split 0 (.leaf false (.firstMoment (809/512))) (.leaf false (.firstMoment (807/512)))) (.leaf false (.firstMoment (781/512)))) (.leaf false (.secondMoment (213/128)))) (by decide +kernel)

theorem part643 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (2, false)]) :=
  sound _ (.split 5 (.split 2 (.leaf false (.grouped (117/64) (801/512) (987/512))) (.split 4 (.split 0 (.leaf false (.grouped (119/64) (3/2) (999/512))) (.leaf false (.grouped (29/16) (23/16) (997/512)))) (.split 0 (.leaf false (.grouped (947/512) (23/16) (123/64))) (.leaf false (.grouped (485/256) (3/2) (1013/512)))))) (.leaf false (.secondMoment (451/256)))) (by decide +kernel)

theorem part644 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (2, true), (3, false), (4, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (939/512) (751/512) (957/512))) (.leaf false (.grouped (947/512) (751/512) (477/256)))) (by decide +kernel)

theorem part645 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (2, true), (3, false), (4, false), (2, true), (5, false), (0, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (469/256) (711/512) (959/512))) (.leaf false (.grouped (941/512) (711/512) (479/256)))) (by decide +kernel)

theorem part646 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (2, true), (3, false), (4, false), (2, true), (5, false), (0, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (477/256) (173/128) (991/512))) (.leaf false (.grouped (957/512) (173/128) (495/256)))) (by decide +kernel)

theorem part647 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (2, true), (3, false), (4, false), (2, true), (5, false), (0, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (963/512) (711/512) (949/512))) (by decide +kernel)

theorem part648 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (2, true), (3, false), (4, false), (2, true), (5, false), (0, true), (3, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (947/512) (695/512) (481/256))) (.leaf false (.grouped (475/256) (695/512) (929/512)))) (by decide +kernel)

theorem part649 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (2, true), (3, false), (4, false), (2, true), (5, false), (0, true), (3, true), (1, true)]) :=
  sound _ (.leaf false (.grouped (965/512) (177/128) (993/512))) (by decide +kernel)

theorem part650 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (2, true), (3, false), (4, false), (2, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (991/512) (669/512) (231/128))) (by decide +kernel)

theorem part651 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (2, true), (3, false), (4, true), (5, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (513/256) (713/512) (485/256))) (.leaf false (.grouped (1001/512) (713/512) (967/512)))) (by decide +kernel)

theorem part652 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (2, true), (3, false), (4, true), (5, false), (3, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.firstMoment (1541/1024))) (.leaf false (.firstMoment (385/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part653 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (2, true), (3, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (491/256) (719/512) (243/128))) (by decide +kernel)

theorem part654 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (2, true), (3, true), (4, false), (5, false), (4, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.grouped (901/512) (727/512) (955/512))) (.leaf false (.grouped (223/128) (711/512) (115/64)))) (.leaf false (.grouped (889/512) (365/256) (921/512)))) (by decide +kernel)

theorem part655 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (2, true), (3, true), (4, false), (5, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.grouped (877/512) (735/512) (57/32))) (.leaf false (.secondMoment (213/128)))) (by decide +kernel)

theorem part656 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (2, true), (3, true), (4, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (887/512) (743/512) (465/256))) (by decide +kernel)

theorem part657 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (2, true), (3, true), (4, true)]) :=
  sound _ (.split 5 (.split 4 (.split 0 (.leaf false (.secondMoment (53/32))) (.leaf false (.firstMoment (1575/1024)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (225/128) (743/512) (59/32)))) (by decide +kernel)

theorem part658 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, false), (1, true), (6, true), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (217/128))) (.leaf false (.grouped (899/512) (393/256) (115/64)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
