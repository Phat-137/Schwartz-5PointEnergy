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

theorem part430 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, false), (6, true), (2, true), (2, false), (3, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (121/64) (703/512) (1059/512)))) (by decide +kernel)

theorem part431 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, false), (6, true), (2, true), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (245/128) (587/512) (1023/512))) (.leaf false (.grouped (1019/512) (587/512) (1083/512))))) (by decide +kernel)

theorem part432 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part433 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part434 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (919/512) (365/256) (1005/512))) (by decide +kernel)

theorem part435 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, false), (2, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (229/128) (23/16) (985/512))) (.leaf false (.grouped (955/512) (47/32) (507/256)))) (by decide +kernel)

theorem part436 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, false), (2, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (951/512) (21/16) (509/256))) (.split 6 (.split 0 (.leaf false (.grouped (245/128) (653/512) (511/256))) (.leaf false (.grouped (955/512) (685/512) (987/512)))) (.leaf false (.grouped (959/512) (721/512) (503/256))))) (by decide +kernel)

theorem part437 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.leaf false (.grouped (887/512) (733/512) (475/256)))) (by decide +kernel)

theorem part438 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (6, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (887/512) (755/512) (951/512))) (by decide +kernel)

theorem part439 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (6, true), (2, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (903/512) (183/128) (119/64))) (.split 0 (.leaf false (.grouped (227/128) (171/128) (983/512))) (.leaf false (.grouped (229/128) (171/128) (979/512))))) (by decide +kernel)

theorem part440 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (6, true), (2, true), (4, true), (3, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (29/16) (735/512) (941/512))) (by decide +kernel)

theorem part441 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (6, true), (2, true), (4, true), (3, false), (2, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (231/128) (349/256) (945/512))) (by decide +kernel)

theorem part442 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (6, true), (2, true), (4, true), (3, false), (2, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (233/128) (349/256) (487/256))) (by decide +kernel)

theorem part443 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (6, true), (2, true), (4, true), (3, true), (3, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (463/256) (751/512) (61/32))) (by decide +kernel)

theorem part444 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (6, true), (2, true), (4, true), (3, true), (3, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (461/256) (349/256) (965/512))) (.leaf false (.grouped (469/256) (361/256) (489/256)))) (by decide +kernel)

theorem part445 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (6, true), (2, true), (4, true), (3, true), (3, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (453/256) (735/512) (973/512))) (by decide +kernel)

theorem part446 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (6, true), (2, true), (4, true), (3, true), (3, true), (2, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (241/128) (349/256) (245/128))) (.leaf false (.grouped (117/64) (333/256) (489/256)))) (.leaf false (.grouped (463/256) (357/256) (61/32)))) (by decide +kernel)

theorem part447 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (813/512))) (by decide +kernel)

theorem part448 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, true), (6, true), (2, false), (1, false)]) :=
  sound _ (.leaf false (.secondMoment (437/256))) (by decide +kernel)

theorem part449 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, true), (6, true), (2, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (107/64))) (.leaf false (.secondMoment (107/64)))) (by decide +kernel)

theorem part450 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, true), (6, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part451 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, true), (6, true), (2, true), (1, true), (0, false), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (425/256))) (.leaf false (.grouped (231/128) (321/256) (953/512)))) (by decide +kernel)

theorem part452 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, true), (6, true), (2, true), (1, true), (0, false), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (107/64))) (by decide +kernel)

theorem part453 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, true), (6, true), (2, true), (1, true), (0, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (101/64))) (.leaf false (.secondMoment (429/256)))) (by decide +kernel)

theorem part454 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, true), (6, true), (2, true), (1, true), (0, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (427/256))) (by decide +kernel)

theorem part455 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, true), (5, false), (3, false)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part456 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, true), (5, false), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part457 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, true), (5, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part458 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part459 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, false), (6, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (921/512) (795/512) (1043/512))) (.leaf false (.grouped (913/512) (795/512) (65/32))))) (by decide +kernel)

theorem part460 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, false), (6, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (861/512) (139/128) (1057/512))) (.split 2 (.leaf false (.grouped (981/512) (333/256) (1093/512))) (.leaf false (.grouped (861/512) (241/256) (269/128))))) (by decide +kernel)

theorem part461 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part462 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part463 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (925/512) (393/256) (1049/512))) (.split 2 (.leaf false (.grouped (941/512) (95/64) (509/256))) (.split 0 (.leaf false (.grouped (953/512) (175/128) (517/256))) (.leaf false (.grouped (945/512) (179/128) (515/256)))))) (by decide +kernel)

theorem part464 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (911/512) (189/128) (1013/512))) (.leaf false (.grouped (919/512) (189/128) (505/256)))) (by decide +kernel)

theorem part465 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (4, true), (3, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (917/512) (745/512) (983/512))) (.split 5 (.split 4 (.leaf false (.grouped (943/512) (719/512) (501/256))) (.leaf false (.grouped (897/512) (727/512) (945/512)))) (.leaf false (.secondMoment (449/256))))) (by decide +kernel)

theorem part466 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (4, true), (3, true)]) :=
  sound _ (.split 2 (.leaf false (.secondMoment (471/256))) (.split 0 (.leaf false (.grouped (469/256) (361/256) (505/256))) (.leaf false (.grouped (473/256) (365/256) (503/256))))) (by decide +kernel)

theorem part467 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, true), (2, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (119/64))))) (by decide +kernel)

theorem part468 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part469 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, false), (6, true)]) :=
  sound _ (.split 2 (.split 3 (.split 2 (.leaf false (.grouped (993/512) (331/256) (129/64))) (.leaf false (.grouped (945/512) (37/32) (1071/512)))) (.leaf false (.grouped (477/256) (329/256) (541/256)))) (.split 2 (.leaf false (.grouped (973/512) (585/512) (1087/512))) (.leaf false (.grouped (861/512) (225/256) (137/64))))) (by decide +kernel)

theorem part470 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part471 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, true), (2, false), (6, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (123/64) (629/512) (511/256))) (by decide +kernel)

theorem part472 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, true), (2, false), (6, true), (3, false), (4, true), (2, false)]) :=
  sound _ (.split 5 (.split 4 (.leaf false (.grouped (943/512) (307/256) (253/128))) (.leaf false (.grouped (937/512) (323/256) (971/512)))) (.leaf false (.grouped (949/512) (155/128) (1003/512)))) (by decide +kernel)

theorem part473 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, true), (2, false), (6, true), (3, false), (4, true), (2, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.grouped (945/512) (71/64) (1015/512))) (.leaf false (.grouped (953/512) (71/64) (1011/512)))) (.leaf false (.grouped (997/512) (635/512) (1013/512)))) (by decide +kernel)

theorem part474 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, true), (2, false), (6, true), (3, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (481/256) (673/512) (503/256))) (.leaf false (.grouped (469/256) (609/512) (1031/512)))) (by decide +kernel)

theorem part475 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, true), (2, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (15/8))))) (by decide +kernel)

theorem part476 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, true), (2, true), (6, true)]) :=
  sound _ (.split 2 (.split 3 (.split 6 (.leaf false (.grouped (993/512) (559/512) (1023/512))) (.leaf false (.grouped (977/512) (273/256) (1023/512)))) (.leaf false (.grouped (453/256) (67/64) (521/256)))) (.split 6 (.split 0 (.leaf false (.grouped (921/512) (243/256) (523/256))) (.leaf false (.grouped (929/512) (243/256) (1041/512)))) (.leaf false (.grouped (973/512) (537/512) (253/128))))) (by decide +kernel)

theorem part477 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1615/1024))) (by decide +kernel)

theorem part478 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, true), (6, true), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.secondMoment (457/256))) (.leaf false (.secondMoment (405/256)))) (by decide +kernel)

theorem part479 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, true), (6, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (877/512) (759/512) (477/256))) (by decide +kernel)

theorem part480 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, true), (6, true), (1, true), (2, true), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (925/512) (607/512) (503/256))) (.leaf false (.secondMoment (423/256)))) (by decide +kernel)

theorem part481 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, false), (5, true), (6, true), (1, true), (2, true), (1, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.secondMoment (109/64))) (.leaf false (.grouped (961/512) (313/256) (63/32)))) (.leaf false (.secondMoment (221/128)))) (by decide +kernel)

theorem part482 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, true), (5, false), (4, false), (6, false)]) :=
  sound _ (.split 5 (.split 3 (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (427/256)))) (.leaf false (.firstMoment (1633/1024)))) (.leaf false (.firstMoment (1621/1024)))) (by decide +kernel)

theorem part483 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, true), (5, false), (4, false), (6, true), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (441/256) (97/64) (1075/512))) (.leaf false (.grouped (433/256) (315/256) (551/256)))) (by decide +kernel)

theorem part484 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, true), (5, false), (4, false), (6, true), (1, true)]) :=
  sound _ (.split 2 (.split 6 (.split 0 (.leaf false (.grouped (431/256) (177/128) (63/32))) (.leaf false (.grouped (443/256) (177/128) (251/128)))) (.leaf false (.grouped (445/256) (385/256) (125/64)))) (.split 2 (.split 1 (.leaf false (.grouped (385/256) (33/32) (561/256))) (.leaf false (.grouped (417/256) (289/256) (535/256)))) (.split 0 (.leaf false (.grouped (415/256) (509/512) (541/256))) (.leaf false (.grouped (443/256) (557/512) (539/256)))))) (by decide +kernel)

theorem part485 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, true), (5, false), (4, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (207/128))) (.leaf false (.firstMoment (1557/1024)))) (by decide +kernel)

theorem part486 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, true), (5, false), (4, true), (6, true), (5, false), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (193/128))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part487 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, true), (5, false), (4, true), (6, true), (5, false), (6, true)]) :=
  sound _ (.split 4 (.split 3 (.split 3 (.leaf false (.secondMoment (407/256))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part488 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, true), (5, false), (4, true), (6, true), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part489 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, true), (5, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1609/1024))) (by decide +kernel)

theorem part490 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, false), (3, true), (5, true), (6, true)]) :=
  sound _ (.split 5 (.split 6 (.leaf false (.firstMoment (391/256))) (.split 4 (.split 3 (.leaf false (.secondMoment (53/32))) (.leaf false (.firstMoment (1575/1024)))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (1541/1024)))) (by decide +kernel)

theorem part491 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, false), (3, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part492 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, false), (3, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part493 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, false), (3, false), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part494 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, false), (3, false), (1, true), (2, true), (2, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (463/256))) (.leaf false (.secondMoment (231/128)))))) (by decide +kernel)

theorem part495 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, false), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part496 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part497 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part498 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, false), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part499 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, false), (1, true), (2, true), (2, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.secondMoment (13/8))) (.leaf false (.secondMoment (415/256)))) (.leaf false (.secondMoment (205/128)))) (by decide +kernel)

theorem part500 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, true), (4, false), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (415/256)))) (by decide +kernel)

theorem part501 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, true), (4, false), (2, true), (1, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.secondMoment (201/128))) (.leaf false (.grouped (951/512) (683/512) (521/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part502 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, true), (4, false), (2, true), (1, true)]) :=
  sound _ (.split 3 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part503 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, false), (3, false), (6, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part504 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, false), (3, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part505 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, true), (3, false), (6, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part506 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, true), (3, false), (6, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part507 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, true), (3, false), (6, false), (1, true), (2, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.firstMoment (1573/1024))) (.leaf false (.firstMoment (785/512))))) (by decide +kernel)

theorem part508 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, true), (3, false), (6, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (207/128))) (.leaf false (.secondMoment (207/128)))) (by decide +kernel)

theorem part509 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, true), (3, false), (6, true), (2, true), (1, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.secondMoment (53/32))) (.leaf false (.grouped (959/512) (345/256) (1033/512)))) (.leaf false (.grouped (1003/512) (319/256) (1047/512)))) (by decide +kernel)

theorem part510 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, true), (3, false), (6, true), (2, true), (1, true), (4, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part511 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, true), (3, false), (6, true), (2, true), (1, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part512 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, false), (5, true), (3, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part513 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, true), (5, false), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part514 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, true), (5, false), (6, true)]) :=
  sound _ (.split 3 (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part515 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, false), (6, true), (4, true), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (3/2))) (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part516 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (409/256))) (by decide +kernel)

theorem part517 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, true), (6, true), (3, false), (4, false)]) :=
  sound _ (.split 5 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (49/32)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part518 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, true), (6, true), (3, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part519 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, false), (4, true), (5, true), (6, true), (3, true)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part520 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part521 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, false), (6, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (113/64) (795/512) (519/256))) (.leaf false (.grouped (57/32) (795/512) (1035/512))))) (by decide +kernel)

theorem part522 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, false), (6, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (219/128) (139/128) (525/256))) (.split 2 (.leaf false (.grouped (249/128) (333/256) (543/256))) (.leaf false (.grouped (219/128) (241/256) (267/128))))) (by decide +kernel)

theorem part523 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part524 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part525 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (235/128) (393/256) (261/128))) (.split 3 (.split 0 (.leaf false (.grouped (949/512) (741/512) (509/256))) (.leaf false (.grouped (239/128) (741/512) (1031/512)))) (.leaf false (.grouped (477/256) (733/512) (1029/512))))) (by decide +kernel)

theorem part526 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (223/128) (793/512) (121/64))) (by decide +kernel)

theorem part527 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (2, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (947/512) (365/256) (1011/512))) (by decide +kernel)

theorem part528 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (2, true), (4, true), (3, false)]) :=
  sound _ (.split 5 (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (29/16) (681/512) (991/512))) (.leaf false (.grouped (117/64) (681/512) (247/128))))) (.leaf false (.grouped (233/128) (677/512) (987/512)))) (by decide +kernel)

theorem part529 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, false), (6, true), (6, true), (1, true), (2, true), (4, true), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (115/64) (337/256) (505/256))) (.leaf false (.grouped (915/512) (361/256) (121/64)))) (by decide +kernel)

theorem part530 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, true), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part531 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, true), (6, false), (2, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (237/128))) (.leaf false (.secondMoment (473/256))))) (by decide +kernel)

theorem part532 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part533 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, false), (6, true)]) :=
  sound _ (.split 2 (.split 1 (.leaf false (.grouped (235/128) (551/512) (533/256))) (.split 2 (.leaf false (.grouped (247/128) (673/512) (267/128))) (.leaf false (.grouped (235/128) (293/256) (1075/512))))) (.split 2 (.leaf false (.grouped (247/128) (601/512) (1079/512))) (.leaf false (.grouped (219/128) (225/256) (1087/512))))) (by decide +kernel)

theorem part534 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part535 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, true), (2, false), (6, true), (3, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (947/512) (597/512) (1017/512))) (.leaf false (.grouped (955/512) (597/512) (1013/512)))) (by decide +kernel)

theorem part536 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, true), (2, false), (6, true), (3, false), (4, true), (2, false)]) :=
  sound _ (.split 5 (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (241/128) (41/32) (999/512)))) (.leaf false (.grouped (241/128) (155/128) (249/128)))) (by decide +kernel)

theorem part537 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, true), (2, false), (6, true), (3, false), (4, true), (2, true)]) :=
  sound _ (.split 5 (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (245/128) (79/64) (503/256)))) (.leaf false (.grouped (241/128) (145/128) (1003/512)))) (by decide +kernel)

theorem part538 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, true), (2, false), (6, true), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (911/512) (533/512) (549/256))) (.split 5 (.split 0 (.leaf false (.grouped (477/256) (625/512) (987/512))) (.leaf false (.grouped (473/256) (641/512) (123/64)))) (.leaf false (.grouped (463/256) (75/64) (127/64))))) (by decide +kernel)

theorem part539 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, true), (2, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (477/256))) (.leaf false (.secondMoment (119/64)))))) (by decide +kernel)

theorem part540 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, true), (4, false), (0, true), (4, false), (3, false), (5, false), (1, true), (2, true), (6, true), (1, true), (2, true), (6, true)]) :=
  sound _ (.split 2 (.split 3 (.split 4 (.leaf false (.grouped (887/512) (59/64) (545/256))) (.split 1 (.leaf false (.grouped (255/128) (293/256) (1059/512))) (.split 6 (.split 0 (.leaf false (.grouped (15/8) (131/128) (127/64))) (.leaf false (.grouped (121/64) (131/128) (253/128)))) (.leaf false (.grouped (249/128) (543/512) (507/256)))))) (.leaf false (.grouped (461/256) (67/64) (1033/512)))) (.split 3 (.split 6 (.split 0 (.leaf false (.grouped (957/512) (243/256) (1025/512))) (.leaf false (.grouped (241/128) (243/256) (1021/512)))) (.leaf false (.grouped (961/512) (505/512) (2/1)))) (.leaf false (.grouped (429/256) (431/512) (277/128))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
