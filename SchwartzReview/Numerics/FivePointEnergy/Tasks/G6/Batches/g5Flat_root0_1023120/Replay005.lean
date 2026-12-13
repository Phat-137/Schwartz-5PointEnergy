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

theorem part323 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part324 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, false), (2, true), (2, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part325 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, false), (2, true), (2, true), (1, true), (2, true), (3, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.secondMoment (247/128))) (.split 1 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.secondMoment (491/256))) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.split 5 (.leaf false (.secondMoment (245/128))) (.leaf false (.secondMoment (481/256)))) (.leaf false (.secondMoment (243/128)))))))))) (by decide +kernel)

theorem part326 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, false), (2, true), (2, true), (1, true), (2, true), (3, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.split 0 (.leaf false (.secondMoment (249/128))) (.leaf false (.secondMoment (31/16)))) (.leaf false (.secondMoment (247/128)))))) (by decide +kernel)

theorem part327 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part328 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part329 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part330 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part331 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (255/128) (589/512) (1067/512))) (.leaf false (.grouped (987/512) (557/512) (265/128)))) (by decide +kernel)

theorem part332 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, false), (2, false), (5, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1059/512) (551/512) (135/64))) (.leaf false (.grouped (501/256) (551/512) (253/128)))) (by decide +kernel)

theorem part333 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, false), (2, false), (5, false), (4, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1003/512) (553/512) (535/256))) (.leaf false (.grouped (489/256) (553/512) (533/256)))) (by decide +kernel)

theorem part334 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, false), (2, false), (5, false), (4, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part335 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, false), (2, false), (5, false), (4, true), (1, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.split 0 (.leaf false (.grouped (1017/512) (587/512) (1041/512))) (.leaf false (.grouped (1005/512) (587/512) (65/32)))) (.leaf false (.grouped (505/256) (587/512) (259/128))))) (by decide +kernel)

theorem part336 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, false), (2, false), (5, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1027/512) (123/128) (1017/512))) (.leaf false (.grouped (485/256) (123/128) (1013/512)))) (by decide +kernel)

theorem part337 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, false), (2, false), (5, true), (4, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (1007/512) (295/256) (1037/512))) (by decide +kernel)

theorem part338 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, false), (2, false), (5, true), (4, true), (1, true), (0, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (33/16) (601/512) (265/128))) (.split 5 (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (511/256) (147/128) (1039/512)))) (.leaf false (.grouped (503/256) (555/512) (503/256))))) (by decide +kernel)

theorem part339 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, false), (2, false), (5, true), (4, true), (1, true), (0, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (513/256) (295/256) (259/128))) (.leaf false (.grouped (513/256) (145/128) (259/128)))) (by decide +kernel)

theorem part340 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, false), (2, true), (5, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1059/512) (531/512) (1081/512))) (.leaf false (.grouped (517/256) (531/512) (1077/512)))) (by decide +kernel)

theorem part341 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, false), (2, true), (5, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part342 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, false), (2, true), (5, false), (4, true), (6, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (135/64) (71/64) (269/128))) (.leaf false (.grouped (1007/512) (67/64) (67/32)))) (by decide +kernel)

theorem part343 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, false), (2, true), (5, false), (4, true), (6, true), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (505/256) (269/256) (267/128))) (.split 3 (.split 0 (.leaf false (.grouped (1047/512) (581/512) (1047/512))) (.leaf false (.grouped (515/256) (533/512) (1059/512)))) (.leaf false (.grouped (525/256) (581/512) (1045/512))))) (by decide +kernel)

theorem part344 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, false), (2, true), (5, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1027/512) (59/64) (1017/512))) (.leaf false (.grouped (517/256) (59/64) (1013/512)))) (by decide +kernel)

theorem part345 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, false), (2, true), (5, true), (4, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (1007/512) (285/256) (519/256))) (by decide +kernel)

theorem part346 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, false), (2, true), (5, true), (4, true), (1, true)]) :=
  sound _ (.split 0 (.split 3 (.split 0 (.leaf false (.grouped (517/256) (565/512) (1033/512))) (.leaf false (.grouped (511/256) (565/512) (1031/512)))) (.leaf false (.grouped (263/128) (581/512) (1065/512)))) (.split 0 (.leaf false (.grouped (1033/512) (581/512) (519/256))) (.leaf false (.grouped (253/128) (565/512) (259/128))))) (by decide +kernel)

theorem part347 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, true), (5, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1009/512) (143/128) (63/32))) (.leaf false (.grouped (123/64) (119/128) (1005/512)))) (by decide +kernel)

theorem part348 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, true), (5, false), (4, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part349 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, true), (5, false), (4, true), (2, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (989/512) (279/256) (997/512))) (by decide +kernel)

theorem part350 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, true), (5, false), (4, true), (2, false), (6, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (509/256) (585/512) (133/64))) (.leaf false (.grouped (993/512) (553/512) (249/128)))) (by decide +kernel)

theorem part351 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, true), (5, false), (4, true), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (509/256) (71/64) (129/64))) (.leaf false (.grouped (1025/512) (67/64) (1061/512))))) (by decide +kernel)

theorem part352 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, true), (5, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (1029/512) (289/256) (519/256))) (by decide +kernel)

theorem part353 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, true), (5, true), (4, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (1021/512) (137/128) (1061/512))) (by decide +kernel)

theorem part354 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, true), (5, true), (4, true), (1, true), (0, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (125/64) (585/512) (1033/512))) (.leaf false (.grouped (987/512) (585/512) (1031/512)))) (by decide +kernel)

theorem part355 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, true), (5, true), (4, true), (1, true), (0, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (509/256) (565/512) (1033/512))) (by decide +kernel)

theorem part356 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, true), (5, true), (4, true), (1, true), (0, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (993/512) (585/512) (257/128))) (by decide +kernel)

theorem part357 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, false), (1, true), (0, true), (5, true), (4, true), (1, true), (0, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (1025/512) (533/512) (1061/512))) (by decide +kernel)

theorem part358 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, true), (0, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (1031/512) (557/512) (1099/512))) (by decide +kernel)

theorem part359 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, true), (0, false), (1, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (979/512) (15/16) (1039/512))) (by decide +kernel)

theorem part360 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, true), (0, false), (1, true), (3, false), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (989/512) (547/512) (1091/512))) (.split 3 (.split 2 (.split 0 (.leaf false (.grouped (497/256) (69/64) (1091/512))) (.leaf false (.grouped (501/256) (69/64) (1087/512)))) (.leaf false (.grouped (523/256) (563/512) (545/256)))) (.leaf false (.grouped (269/128) (541/512) (1097/512))))) (by decide +kernel)

theorem part361 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, true), (0, false), (1, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (1061/512) (9/8) (539/256))) (by decide +kernel)

theorem part362 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, true), (0, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (981/512) (493/512) (257/128))) (by decide +kernel)

theorem part363 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, true), (0, true), (1, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (993/512) (15/16) (129/64))) (by decide +kernel)

theorem part364 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, true), (0, true), (1, true), (3, false), (4, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (1059/512) (301/256) (267/128))) (.leaf false (.grouped (1035/512) (267/256) (1085/512)))) (by decide +kernel)

theorem part365 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (3, true), (0, true), (1, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (257/128) (17/16) (551/256))) (by decide +kernel)

theorem part366 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, true), (3, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part367 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, true), (3, false), (6, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (251/128) (259/256) (1069/512))) (.leaf false (.grouped (987/512) (259/256) (1061/512)))) (by decide +kernel)

theorem part368 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, true), (3, false), (6, true), (1, true), (0, false), (5, false), (4, false)]) :=
  sound _ (.split 3 (.split 2 (.leaf false (.grouped (129/64) (543/512) (1037/512))) (.leaf false (.grouped (135/64) (491/512) (1069/512)))) (.leaf false (.grouped (507/256) (533/512) (1055/512)))) (by decide +kernel)

theorem part369 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, true), (3, false), (6, true), (1, true), (0, false), (5, false), (4, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.grouped (1039/512) (259/256) (1071/512))) (.split 3 (.split 0 (.leaf false (.grouped (259/128) (561/512) (1049/512))) (.leaf false (.grouped (257/128) (513/512) (1061/512)))) (.leaf false (.grouped (1055/512) (561/512) (133/64)))))) (by decide +kernel)

theorem part370 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, true), (3, false), (6, true), (1, true), (0, false), (5, false), (4, true), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.grouped (1039/512) (499/512) (67/32))) (.split 0 (.leaf false (.grouped (1067/512) (525/512) (261/128))) (.leaf false (.grouped (521/256) (493/512) (1071/512)))))) (by decide +kernel)

theorem part371 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, true), (3, false), (6, true), (1, true), (0, false), (5, true), (4, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (523/256) (137/128) (1047/512))) (.leaf false (.grouped (515/256) (27/32) (127/64)))) (by decide +kernel)

theorem part372 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, true), (3, false), (6, true), (1, true), (0, false), (5, true), (4, true), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1039/512) (259/256) (1071/512))) (.split 5 (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (1067/512) (129/128) (1075/512))) (.leaf false (.grouped (505/256) (129/128) (1007/512))))) (.leaf false (.grouped (1031/512) (281/256) (2/1))))) (by decide +kernel)

theorem part373 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, true), (3, false), (6, true), (1, true), (0, false), (5, true), (4, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1039/512) (499/512) (67/32))) (.split 0 (.split 0 (.leaf false (.grouped (1049/512) (525/512) (1045/512))) (.leaf false (.grouped (1069/512) (525/512) (1043/512)))) (.leaf false (.grouped (545/256) (525/512) (1071/512))))) (by decide +kernel)

theorem part374 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, true), (3, false), (6, true), (1, true), (0, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 4 (.leaf false (.grouped (1013/512) (253/256) (1007/512))) (.split 0 (.split 2 (.leaf false (.grouped (509/256) (137/128) (1033/512))) (.leaf false (.grouped (509/256) (31/32) (1067/512)))) (.leaf false (.grouped (1049/512) (281/256) (1037/512)))))) (by decide +kernel)

theorem part375 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, true), (3, false), (6, true), (1, true), (0, true), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1019/512) (127/128) (133/64))) (.split 4 (.leaf false (.grouped (1013/512) (503/512) (1007/512))) (.split 1 (.leaf false (.grouped (1045/512) (69/64) (1047/512))) (.split 2 (.leaf false (.grouped (1045/512) (559/512) (129/64))) (.leaf false (.grouped (1037/512) (523/512) (1033/512))))))) (by decide +kernel)

theorem part376 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, true), (3, true), (0, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (1031/512) (127/128) (551/256))) (by decide +kernel)

theorem part377 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, true), (3, true), (0, false), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 3 (.split 2 (.leaf false (.grouped (549/256) (273/256) (1097/512))) (.leaf false (.grouped (525/256) (247/256) (1099/512)))) (.leaf false (.grouped (1013/512) (63/64) (279/128))))) (by decide +kernel)

theorem part378 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, true), (3, true), (0, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (981/512) (127/128) (547/256))) (by decide +kernel)

theorem part379 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, true), (3, true), (0, true), (1, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (487/256) (215/256) (1043/512))) (by decide +kernel)

theorem part380 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, false), (6, true), (2, true), (3, true), (0, true), (1, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.grouped (137/64) (273/256) (137/64))) (.leaf false (.grouped (131/64) (247/256) (1099/512))))) (by decide +kernel)

theorem part381 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, true), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part382 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, true), (6, true), (2, true), (1, true), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part383 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part384 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part385 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part386 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part387 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part388 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part389 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, true), (1, true), (2, true), (3, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part390 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, true), (1, true), (2, true), (3, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part391 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, true), (1, true), (2, true), (3, false), (2, true), (1, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (501/256))) (by decide +kernel)

theorem part392 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, true), (1, true), (2, true), (3, false), (2, true), (1, true), (5, false), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 4 (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.secondMoment (507/256))) (.split 4 (.split 0 (.leaf false (.secondMoment (63/32))) (.leaf false (.secondMoment (499/256)))) (.leaf false (.secondMoment (505/256))))))) (.leaf false (.secondMoment (255/128))))) (by decide +kernel)

theorem part393 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, true), (1, true), (2, true), (3, false), (2, true), (1, true), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (245/128))) (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 4 (.split 1 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.secondMoment (31/16))) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (61/32))) (.split 0 (.leaf false (.secondMoment (243/128))) (.leaf false (.secondMoment (487/256)))))))) (.leaf false (.secondMoment (2/1))))))) (by decide +kernel)

theorem part394 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, true), (1, true), (2, true), (3, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part395 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, true), (1, true), (2, true), (3, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.secondMoment (507/256))) (.split 2 (.leaf false (.exclude 5)) (.split 4 (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 4 (.split 3 (.split 0 (.leaf false (.secondMoment (515/256))) (.leaf false (.secondMoment (2/1)))) (.leaf false (.secondMoment (2/1)))) (.split 3 (.split 0 (.leaf false (.secondMoment (129/64))) (.leaf false (.secondMoment (513/256)))) (.leaf false (.secondMoment (2/1)))))))) (.leaf false (.secondMoment (499/256))))))) (by decide +kernel)

theorem part396 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, false), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part397 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, true), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part398 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, true), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part399 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, true), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part400 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, true), (6, false), (2, true), (2, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part401 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, true), (6, false), (2, true), (2, true), (1, true), (2, true), (3, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part402 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, true), (6, false), (2, true), (2, true), (1, true), (2, true), (3, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part403 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, true), (6, false), (2, true), (2, true), (1, true), (2, true), (3, false), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (123/64))) (by decide +kernel)

theorem part404 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, true), (6, false), (2, true), (2, true), (1, true), (2, true), (3, false), (2, true), (1, true), (6, true), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 4 (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.secondMoment (125/64))) (.split 1 (.leaf false (.exclude 5)) (.split 4 (.split 0 (.leaf false (.secondMoment (499/256))) (.leaf false (.secondMoment (497/256)))) (.leaf false (.secondMoment (503/256)))))))) (.leaf false (.secondMoment (515/256))))) (by decide +kernel)

theorem part405 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, true), (6, false), (2, true), (2, true), (1, true), (2, true), (3, false), (2, true), (1, true), (6, true), (0, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 4 (.split 1 (.leaf false (.exclude 5)) (.split 4 (.leaf false (.secondMoment (247/128))) (.leaf false (.secondMoment (499/256))))) (.leaf false (.secondMoment (513/256)))))) (by decide +kernel)

theorem part406 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, true), (6, false), (2, true), (2, true), (1, true), (2, true), (3, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part407 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, true), (6, false), (2, true), (2, true), (1, true), (2, true), (3, true), (2, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (249/128))) (by decide +kernel)

theorem part408 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, true), (6, false), (2, true), (2, true), (1, true), (2, true), (3, true), (2, true), (6, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part409 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, true), (1, true), (2, true), (0, true), (6, false), (2, true), (2, true), (1, true), (2, true), (3, true), (2, true), (6, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 4 (.split 1 (.leaf false (.exclude 5)) (.split 5 (.leaf false (.secondMoment (475/256))) (.split 1 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.secondMoment (241/128))) (.split 1 (.leaf false (.exclude 5)) (.split 4 (.split 0 (.leaf false (.secondMoment (237/128))) (.leaf false (.secondMoment (473/256)))) (.split 0 (.leaf false (.secondMoment (479/256))) (.leaf false (.secondMoment (119/64)))))))))) (.leaf false (.secondMoment (481/256))))) (by decide +kernel)

theorem part410 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, true), (3, false), (3, false), (3, false), (5, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part411 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, true), (3, false), (3, false), (3, false), (5, true)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.secondMoment (3/2)))) (by decide +kernel)

theorem part412 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, true), (3, false), (3, false), (3, true), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part413 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, true), (3, false), (3, false), (3, true), (5, true)]) :=
  sound _ (.split 0 (.split 3 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part414 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, true), (3, false), (3, true), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part415 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, true), (3, false), (3, true), (5, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part416 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, true), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part417 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, false), (5, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1615/1024))) (by decide +kernel)

theorem part418 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, false), (5, true), (6, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (213/128))) (.split 1 (.leaf false (.secondMoment (447/256))) (.leaf false (.secondMoment (435/256))))) (by decide +kernel)

theorem part419 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, false), (5, true), (6, true), (2, true), (1, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part420 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, false), (5, true), (6, true), (2, true), (1, false), (4, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (435/256))) (.leaf false (.grouped (909/512) (175/128) (487/256)))) (by decide +kernel)

theorem part421 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, false), (5, true), (6, true), (2, true), (1, false), (4, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (461/256))) (.leaf false (.grouped (969/512) (281/256) (989/512)))) (by decide +kernel)

theorem part422 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, false), (5, true), (6, true), (2, true), (1, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (199/128))) (.leaf false (.secondMoment (415/256)))) (by decide +kernel)

theorem part423 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, false), (5, true), (6, true), (2, true), (1, true), (4, true), (0, false)]) :=
  sound _ (.split 5 (.split 2 (.split 1 (.leaf false (.secondMoment (427/256))) (.leaf false (.secondMoment (427/256)))) (.leaf false (.secondMoment (107/64)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part424 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, false), (5, true), (6, true), (2, true), (1, true), (4, true), (0, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (1587/1024))) (.leaf false (.grouped (885/512) (677/512) (913/512)))) (by decide +kernel)

theorem part425 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, false), (5, true), (6, true), (2, true), (1, true), (4, true), (0, true), (2, true)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (427/256))) (.leaf false (.firstMoment (1591/1024)))) (by decide +kernel)

theorem part426 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part427 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, false), (6, true), (2, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (229/128) (699/512) (1005/512))) (.leaf false (.grouped (923/512) (763/512) (1003/512)))) (by decide +kernel)

theorem part428 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, false), (6, true), (2, false), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (927/512) (23/16) (505/256)))) (by decide +kernel)

theorem part429 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, false), (3, false), (4, false), (0, true), (4, false), (5, false), (1, false), (6, true), (2, true), (2, false), (3, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (965/512) (703/512) (515/256))) (.leaf false (.grouped (965/512) (677/512) (127/64)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
