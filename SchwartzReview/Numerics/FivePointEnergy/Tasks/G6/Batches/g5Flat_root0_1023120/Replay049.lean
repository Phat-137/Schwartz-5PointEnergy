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

theorem part3311 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, false), (2, true), (4, true), (6, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (235/128))) (.split 1 (.leaf false (.grouped (33/16) (519/512) (1023/512))) (.split 0 (.leaf false (.grouped (525/256) (513/512) (257/128))) (.leaf false (.secondMoment (511/256)))))) (by decide +kernel)

theorem part3312 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, false), (2, true), (4, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.grouped (1049/512) (133/128) (1027/512))) (.split 0 (.split 0 (.leaf false (.grouped (1039/512) (67/64) (519/256))) (.leaf false (.grouped (523/256) (67/64) (1035/512)))) (.leaf false (.grouped (33/16) (67/64) (1029/512))))) (by decide +kernel)

theorem part3313 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, true), (4, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.grouped (1019/512) (467/512) (1011/512))) (.leaf false (.secondMoment (469/256)))) (.split 4 (.split 0 (.split 0 (.leaf false (.grouped (505/256) (67/64) (1021/512))) (.leaf false (.grouped (1017/512) (59/64) (509/256)))) (.leaf false (.grouped (1027/512) (59/64) (253/128)))) (.split 0 (.split 2 (.leaf false (.grouped (481/256) (273/256) (505/256))) (.leaf false (.grouped (513/256) (231/256) (1013/512)))) (.leaf false (.grouped (975/512) (59/64) (1003/512)))))) (by decide +kernel)

theorem part3314 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (395/256))) (.split 5 (.leaf false (.grouped (991/512) (267/256) (989/512))) (.split 4 (.leaf false (.grouped (975/512) (293/256) (981/512))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part3315 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (495/256) (287/256) (1027/512))) (.leaf false (.grouped (501/256) (239/256) (989/512)))) (by decide +kernel)

theorem part3316 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, true), (4, true), (1, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (509/256) (137/128) (519/256))) (by decide +kernel)

theorem part3317 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, true), (4, true), (1, false), (4, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (261/128) (137/128) (1005/512))) (by decide +kernel)

theorem part3318 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, true), (4, true), (1, false), (4, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (1017/512) (137/128) (967/512))) (by decide +kernel)

theorem part3319 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, true), (4, true), (1, true), (3, false), (2, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (513/256) (535/512) (509/256))) (.leaf false (.grouped (1071/512) (535/512) (1011/512)))) (by decide +kernel)

theorem part3320 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, true), (4, true), (1, true), (3, false), (2, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (127/64) (587/512) (509/256))) (by decide +kernel)

theorem part3321 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, true), (4, true), (1, true), (3, false), (2, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (1053/512) (525/512) (1025/512))) (by decide +kernel)

theorem part3322 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, true), (4, true), (1, true), (3, false), (2, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1037/512) (525/512) (507/256))) (.leaf false (.grouped (541/256) (525/512) (1007/512)))) (by decide +kernel)

theorem part3323 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, true), (4, true), (1, true), (3, true)]) :=
  sound _ (.split 0 (.split 4 (.leaf false (.grouped (491/256) (471/512) (249/128))) (.leaf false (.grouped (1011/512) (567/512) (1007/512)))) (.leaf false (.grouped (1001/512) (583/512) (63/32)))) (by decide +kernel)

theorem part3324 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, true), (0, false), (1, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (129/64) (557/512) (529/256))) (by decide +kernel)

theorem part3325 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, true), (0, false), (1, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (997/512) (589/512) (1051/512))) (by decide +kernel)

theorem part3326 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, true), (0, false), (1, true), (0, false), (1, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (963/512) (257/256) (1015/512))) (by decide +kernel)

theorem part3327 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, true), (0, false), (1, true), (0, false), (1, false), (4, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (259/128) (143/128) (1057/512))) (.leaf false (.grouped (261/128) (569/512) (1057/512)))) (by decide +kernel)

theorem part3328 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, true), (0, false), (1, true), (0, false), (1, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (995/512) (605/512) (131/64))) (by decide +kernel)

theorem part3329 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, true), (0, false), (1, true), (0, false), (1, true), (4, true), (5, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (981/512) (253/256) (503/256))) (.leaf false (.grouped (247/128) (253/256) (501/256)))) (.leaf false (.grouped (979/512) (285/256) (987/512)))) (by decide +kernel)

theorem part3330 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, true), (0, false), (1, true), (0, false), (1, true), (4, true), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (261/128) (575/512) (531/256))) (.split 3 (.leaf false (.grouped (1031/512) (143/128) (1047/512))) (.split 2 (.leaf false (.grouped (501/256) (307/256) (1045/512))) (.leaf false (.grouped (501/256) (281/256) (507/256)))))) (by decide +kernel)

theorem part3331 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, true), (0, false), (1, true), (0, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (1029/512) (289/256) (1055/512))) (by decide +kernel)

theorem part3332 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, true), (0, false), (1, true), (0, true), (1, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (977/512) (509/512) (505/256))) (by decide +kernel)

theorem part3333 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, true), (0, false), (1, true), (0, true), (1, true), (4, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (515/256) (573/512) (265/128))) (by decide +kernel)

theorem part3334 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, true), (0, false), (1, true), (0, true), (1, true), (4, true), (4, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (2/1) (583/512) (1045/512))) (.leaf false (.grouped (2/1) (563/512) (1045/512)))) (by decide +kernel)

theorem part3335 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, true), (0, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (249/128) (583/512) (1059/512))) (by decide +kernel)

theorem part3336 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, true), (0, true), (4, true), (4, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (1021/512) (583/512) (1031/512))) (by decide +kernel)

theorem part3337 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, true), (0, true), (4, true), (4, false), (3, true)]) :=
  sound _ (.leaf false (.grouped (247/128) (583/512) (1059/512))) (by decide +kernel)

theorem part3338 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, true), (0, true), (4, true), (4, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1037/512) (583/512) (255/128))) (.leaf false (.grouped (541/256) (583/512) (507/256)))) (by decide +kernel)

theorem part3339 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, true), (0, true), (4, true), (4, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (1017/512) (519/512) (975/512))) (by decide +kernel)

theorem part3340 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, false), (0, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1001/512) (379/256) (1063/512))) (.leaf false (.grouped (507/256) (379/256) (1061/512)))) (by decide +kernel)

theorem part3341 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, false), (0, false), (3, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (453/256) (793/512) (1067/512))) (by decide +kernel)

theorem part3342 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, false), (0, false), (3, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (931/512) (199/128) (1073/512))) (.leaf false (.grouped (945/512) (199/128) (1007/512)))) (by decide +kernel)

theorem part3343 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, false), (0, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (517/256) (379/256) (1055/512))) (by decide +kernel)

theorem part3344 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, false), (0, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (243/128) (403/256) (527/256))) (by decide +kernel)

theorem part3345 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, true), (5, false), (3, false), (4, false), (0, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (513/256) (49/32) (263/128))) (.leaf false (.grouped (497/256) (377/256) (1047/512)))) (by decide +kernel)

theorem part3346 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, true), (5, false), (3, false), (4, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (1021/512) (749/512) (261/128))) (by decide +kernel)

theorem part3347 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, true), (5, false), (3, false), (4, true)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.grouped (1049/512) (763/512) (61/32))) (.split 0 (.leaf false (.grouped (1011/512) (737/512) (1043/512))) (.leaf false (.grouped (33/16) (737/512) (61/32))))) (.leaf false (.grouped (257/128) (733/512) (483/256)))) (by decide +kernel)

theorem part3348 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, true), (5, false), (3, true), (4, false), (6, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (481/256) (207/128) (1057/512))) (.leaf false (.secondMoment (461/256)))) (by decide +kernel)

theorem part3349 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, true), (5, false), (3, true), (4, false), (6, false), (2, true), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (955/512) (831/512) (531/256))) (.leaf false (.grouped (969/512) (767/512) (995/512)))) (by decide +kernel)

theorem part3350 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, true), (5, false), (3, true), (4, false), (6, false), (2, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (247/128) (767/512) (987/512))) (by decide +kernel)

theorem part3351 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, true), (5, false), (3, true), (4, false), (6, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (955/512) (801/512) (129/64))) (.leaf false (.grouped (969/512) (833/512) (499/256)))) (.leaf false (.grouped (247/128) (769/512) (991/512)))) (by decide +kernel)

theorem part3352 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, true), (5, false), (3, true), (4, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (119/64) (781/512) (245/128))) (.leaf false (.secondMoment (419/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3353 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, true), (5, true), (0, false), (6, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (237/128) (811/512) (525/256))) (.leaf false (.grouped (489/256) (779/512) (131/64)))) (by decide +kernel)

theorem part3354 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, true), (5, true), (0, false), (6, false), (2, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (985/512) (781/512) (1057/512))) (.leaf false (.grouped (499/256) (781/512) (1055/512)))) (by decide +kernel)

theorem part3355 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, true), (5, true), (0, false), (6, false), (2, true), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1017/512) (199/128) (981/512))) (.split 0 (.leaf false (.grouped (979/512) (767/512) (131/64))) (.leaf false (.grouped (2/1) (767/512) (1045/512))))) (by decide +kernel)

theorem part3356 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, true), (5, true), (0, false), (6, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (241/128) (817/512) (33/16))) (.leaf false (.grouped (505/256) (817/512) (527/256)))) (by decide +kernel)

theorem part3357 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, true), (5, true), (0, false), (6, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (241/128) (205/128) (1053/512))) (.leaf false (.grouped (489/256) (205/128) (525/256)))) (by decide +kernel)

theorem part3358 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, true), (5, true), (0, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (1029/512) (777/512) (261/128))) (by decide +kernel)

theorem part3359 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, true), (5, true), (0, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (997/512) (393/256) (131/64))) (by decide +kernel)

theorem part3360 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, false), (4, true), (5, true), (0, true), (1, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (997/512) (785/512) (1043/512))) (by decide +kernel)

theorem part3361 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (495/256) (203/128) (521/256))) (by decide +kernel)

theorem part3362 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (1017/512) (203/128) (1037/512))) (by decide +kernel)

theorem part3363 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (0, false), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (1007/512) (97/64) (529/256))) (by decide +kernel)

theorem part3364 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (0, false), (3, false), (4, true), (5, false)]) :=
  sound _ (.leaf false (.grouped (511/256) (367/256) (1069/512))) (by decide +kernel)

theorem part3365 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (0, false), (3, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (519/256) (179/128) (1041/512))) (by decide +kernel)

theorem part3366 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (0, false), (3, true), (5, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (469/256) (351/256) (1013/512))) (by decide +kernel)

theorem part3367 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (0, false), (3, true), (5, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (477/256) (359/256) (33/16))) (.leaf false (.grouped (983/512) (383/256) (263/128)))) (by decide +kernel)

theorem part3368 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (0, false), (3, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (957/512) (195/128) (133/64))) (.leaf false (.grouped (971/512) (195/128) (249/128)))) (by decide +kernel)

theorem part3369 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (0, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (511/256) (89/64) (515/256))) (by decide +kernel)

theorem part3370 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (0, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (241/128) (89/64) (251/128))) (by decide +kernel)

theorem part3371 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (0, true), (3, true), (4, true), (5, false)]) :=
  sound _ (.leaf false (.grouped (1003/512) (383/256) (1043/512))) (by decide +kernel)

theorem part3372 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, false), (1, true), (0, true), (3, true), (4, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (1003/512) (195/128) (131/64))) (by decide +kernel)

theorem part3373 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (0, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (495/256) (187/128) (65/32))) (by decide +kernel)

theorem part3374 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (0, false), (1, true), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (123/64) (357/256) (1053/512))) (.leaf false (.grouped (123/64) (695/512) (33/16)))) (by decide +kernel)

theorem part3375 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (0, false), (1, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (981/512) (11/8) (131/64))) (by decide +kernel)

theorem part3376 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (0, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (1017/512) (187/128) (1033/512))) (by decide +kernel)

theorem part3377 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, false), (2, true), (2, true), (0, true), (1, true)]) :=
  sound _ (.leaf false (.grouped (985/512) (11/8) (519/256))) (by decide +kernel)

theorem part3378 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, false), (3, false), (0, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (959/512) (769/512) (125/64))) (by decide +kernel)

theorem part3379 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, false), (3, false), (0, false), (2, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1001/512) (751/512) (533/256))) (.leaf false (.grouped (507/256) (751/512) (499/256)))) (by decide +kernel)

theorem part3380 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, false), (3, false), (0, false), (2, true), (1, true), (3, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (987/512) (185/128) (1001/512))) (.split 0 (.leaf false (.grouped (243/128) (185/128) (507/256))) (.leaf false (.grouped (517/256) (185/128) (995/512))))) (by decide +kernel)

theorem part3381 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, false), (3, false), (0, false), (2, true), (1, true), (3, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (947/512) (185/128) (507/256))) (.leaf false (.grouped (33/16) (185/128) (505/256)))) (by decide +kernel)

theorem part3382 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, false), (3, false), (0, false), (2, true), (1, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.split 6 (.split 0 (.leaf false (.grouped (119/64) (753/512) (63/32))) (.leaf false (.grouped (991/512) (785/512) (503/256)))) (.leaf false (.grouped (247/128) (761/512) (505/256)))) (.leaf false (.grouped (1001/512) (185/128) (1003/512)))) (by decide +kernel)

theorem part3383 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, false), (3, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (493/256) (747/512) (31/16))) (by decide +kernel)

theorem part3384 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, false), (3, true), (0, false), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (453/256) (197/128) (253/128))) (by decide +kernel)

theorem part3385 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, false), (3, true), (0, false), (1, false), (2, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (29/16) (783/512) (1051/512))) (.leaf false (.grouped (935/512) (783/512) (1017/512)))) (.leaf false (.grouped (945/512) (815/512) (1013/512)))) (by decide +kernel)

theorem part3386 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, false), (3, true), (0, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (445/256) (779/512) (1015/512))) (by decide +kernel)

theorem part3387 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, false), (3, true), (0, false), (1, true), (2, true), (3, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (959/512) (197/128) (1023/512))) (.leaf false (.grouped (1021/512) (185/128) (1019/512)))) (by decide +kernel)

theorem part3388 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, false), (3, true), (0, false), (1, true), (2, true), (3, false), (4, true)]) :=
  sound _ (.split 0 (.split 6 (.split 4 (.leaf false (.grouped (949/512) (785/512) (1019/512))) (.split 0 (.leaf false (.grouped (953/512) (785/512) (127/64))) (.leaf false (.grouped (15/8) (721/512) (507/256))))) (.leaf false (.grouped (921/512) (761/512) (509/256)))) (.leaf false (.grouped (935/512) (193/128) (253/128)))) (by decide +kernel)

theorem part3389 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, false), (3, true), (0, false), (1, true), (2, true), (3, true)]) :=
  sound _ (.split 0 (.split 4 (.leaf false (.grouped (453/256) (185/128) (129/64))) (.split 6 (.split 0 (.leaf false (.grouped (457/256) (785/512) (513/256))) (.leaf false (.grouped (921/512) (721/512) (2/1)))) (.leaf false (.grouped (917/512) (761/512) (513/256))))) (.leaf false (.grouped (29/16) (201/128) (1021/512)))) (by decide +kernel)

theorem part3390 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, false), (3, true), (0, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (951/512) (779/512) (1003/512))) (by decide +kernel)

theorem part3391 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, false), (3, true), (0, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (915/512) (779/512) (1009/512))) (by decide +kernel)

theorem part3392 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, true), (3, false), (4, false), (6, false), (3, false), (0, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (1043/512) (367/256) (987/512))) (by decide +kernel)

theorem part3393 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, true), (3, false), (4, false), (6, false), (3, false), (0, false), (2, true)]) :=
  sound _ (.split 5 (.leaf false (.grouped (1011/512) (757/512) (917/512))) (.split 4 (.split 0 (.leaf false (.grouped (983/512) (745/512) (959/512))) (.leaf false (.grouped (1045/512) (729/512) (987/512)))) (.leaf false (.grouped (1015/512) (729/512) (459/256))))) (by decide +kernel)

theorem part3394 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, true), (3, false), (4, false), (6, false), (3, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (1037/512) (95/64) (977/512))) (by decide +kernel)

theorem part3395 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, true), (3, false), (4, false), (6, false), (3, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (253/128) (757/512) (495/256))) (.leaf false (.firstMoment (807/512)))) (by decide +kernel)

theorem part3396 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, true), (3, false), (4, false), (6, false), (3, true), (5, true), (0, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (121/64) (761/512) (117/64))) (.leaf false (.grouped (1013/512) (761/512) (249/128)))) (.leaf false (.grouped (1017/512) (761/512) (927/512)))) (by decide +kernel)

theorem part3397 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, true), (3, false), (4, false), (6, false), (3, true), (5, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (519/256) (761/512) (461/256))) (by decide +kernel)

theorem part3398 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, true), (3, false), (4, false), (6, true)]) :=
  sound _ (.split 0 (.split 5 (.leaf false (.grouped (497/256) (399/256) (29/16))) (.split 3 (.leaf false (.grouped (995/512) (753/512) (29/16))) (.leaf false (.grouped (239/128) (761/512) (949/512))))) (.leaf false (.grouped (1021/512) (23/16) (987/512)))) (by decide +kernel)

theorem part3399 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, true), (3, false), (4, true)]) :=
  sound _ (.split 0 (.split 4 (.split 3 (.leaf false (.grouped (513/256) (747/512) (913/512))) (.leaf false (.grouped (515/256) (779/512) (919/512)))) (.leaf false (.grouped (2/1) (747/512) (909/512)))) (.leaf false (.grouped (261/128) (747/512) (937/512)))) (by decide +kernel)

theorem part3400 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, true), (3, true), (4, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (465/256) (777/512) (935/512))) (.leaf false (.firstMoment (793/512)))) (by decide +kernel)

theorem part3401 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, true), (3, true), (4, false), (5, true), (0, false), (6, false), (3, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (459/256) (777/512) (955/512))) (.leaf false (.firstMoment (1583/1024)))) (by decide +kernel)

theorem part3402 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, true), (3, true), (4, false), (5, true), (0, false), (6, false), (3, true)]) :=
  sound _ (.leaf false (.grouped (457/256) (793/512) (941/512))) (by decide +kernel)

theorem part3403 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, true), (3, true), (4, false), (5, true), (0, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (923/512) (801/512) (59/32))) (.leaf false (.secondMoment (105/64)))) (by decide +kernel)

theorem part3404 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, true), (3, true), (4, false), (5, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (235/128) (195/128) (241/128))) (by decide +kernel)

theorem part3405 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, false), (4, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (943/512) (779/512) (115/64))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3406 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, false), (4, false), (3, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (975/512) (767/512) (999/512))) (by decide +kernel)

theorem part3407 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, false), (4, false), (3, false), (2, true), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (965/512) (761/512) (971/512))) (.leaf false (.grouped (243/128) (761/512) (1001/512)))) (by decide +kernel)

theorem part3408 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, false), (4, false), (3, false), (2, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (491/256) (761/512) (997/512))) (by decide +kernel)

theorem part3409 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, false), (4, false), (3, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (931/512) (831/512) (127/64))) (.leaf false (.grouped (945/512) (831/512) (1013/512)))) (by decide +kernel)

theorem part3410 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, false), (4, false), (3, true), (2, true), (3, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (931/512) (793/512) (983/512))) (.leaf false (.grouped (461/256) (761/512) (1013/512)))) (.leaf false (.grouped (233/128) (761/512) (505/256)))) (by decide +kernel)

theorem part3411 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, false), (4, false), (3, true), (2, true), (3, true)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.grouped (457/256) (191/128) (511/256))) (.leaf false (.grouped (433/256) (377/256) (31/16)))) (.leaf false (.grouped (7/4) (761/512) (509/256)))) (by decide +kernel)

theorem part3412 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, false), (4, true), (6, false), (4, false), (5, false), (3, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (497/256) (371/256) (497/256))) (by decide +kernel)

theorem part3413 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, false), (4, true), (6, false), (4, false), (5, false), (3, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (489/256) (193/128) (511/256))) (.split 0 (.leaf false (.grouped (247/128) (761/512) (995/512))) (.leaf false (.grouped (1033/512) (729/512) (991/512))))) (by decide +kernel)

theorem part3414 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, false), (4, true), (6, false), (4, false), (5, false), (3, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (907/512) (399/256) (943/512))) (.leaf false (.grouped (937/512) (415/256) (235/128)))) (by decide +kernel)

theorem part3415 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, false), (4, true), (6, false), (4, false), (5, false), (3, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (923/512) (835/512) (59/32))) (.leaf false (.secondMoment (13/8)))) (by decide +kernel)

theorem part3416 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, false), (4, true), (6, false), (4, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (935/512) (795/512) (483/256))) (by decide +kernel)

theorem part3417 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, false), (4, true), (6, false), (4, true), (3, false)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.grouped (129/64) (23/16) (913/512))) (.leaf false (.grouped (247/128) (47/32) (903/512)))) (.leaf false (.grouped (1049/512) (779/512) (459/256)))) (by decide +kernel)

theorem part3418 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, false), (4, true), (6, false), (4, true), (3, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.secondMoment (205/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (959/512) (779/512) (465/256)))) (by decide +kernel)

theorem part3419 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, false), (4, true), (6, true), (3, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (495/256) (755/512) (15/8))) (.split 0 (.split 1 (.leaf false (.grouped (999/512) (49/32) (495/256))) (.leaf false (.grouped (975/512) (379/256) (481/256)))) (.leaf false (.grouped (989/512) (749/512) (485/256))))) (by decide +kernel)

theorem part3420 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, false), (4, true), (6, true), (3, true), (5, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (923/512) (101/64) (489/256))) (.leaf false (.grouped (937/512) (101/64) (943/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3421 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, false), (4, true), (6, true), (3, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (29/16) (785/512) (469/256))) (by decide +kernel)

theorem part3422 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, true), (4, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (493/256) (761/512) (959/512))) (by decide +kernel)

theorem part3423 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, true), (4, false), (3, true)]) :=
  sound _ (.leaf false (.grouped (229/128) (793/512) (487/256))) (by decide +kernel)

theorem part3424 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, true), (4, true), (3, false)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.grouped (501/256) (187/128) (245/128))) (.leaf false (.grouped (501/256) (747/512) (475/256)))) (.leaf false (.grouped (1023/512) (729/512) (61/32)))) (by decide +kernel)

theorem part3425 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, true), (4, true), (3, true), (5, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (475/256) (197/128) (121/64))) (.leaf false (.grouped (963/512) (197/128) (997/512)))) (by decide +kernel)

theorem part3426 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, true), (4, true), (3, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3427 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, false), (5, true), (0, true), (4, true), (3, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (947/512) (391/256) (959/512))) (by decide +kernel)

theorem part3428 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false), (5, false), (1, false), (0, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (963/512) (669/512) (1013/512))) (by decide +kernel)

theorem part3429 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false), (5, false), (1, false), (0, false), (4, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (985/512) (669/512) (1065/512))) (by decide +kernel)

theorem part3430 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false), (5, false), (1, false), (0, false), (4, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (991/512) (653/512) (263/128))) (.leaf false (.grouped (507/256) (669/512) (525/256)))) (by decide +kernel)

theorem part3431 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false), (5, false), (1, false), (0, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (977/512) (605/512) (63/32))) (by decide +kernel)

theorem part3432 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false), (5, false), (1, false), (0, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1007/512) (669/512) (1053/512))) (.leaf false (.grouped (1013/512) (669/512) (525/256)))) (by decide +kernel)

theorem part3433 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false), (5, false), (1, true), (0, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (63/32) (41/32) (541/256))) (.leaf false (.grouped (483/256) (41/32) (1079/512)))) (by decide +kernel)

theorem part3434 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false), (5, false), (1, true), (0, false), (4, true), (4, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (1005/512) (167/128) (535/256))) (.leaf false (.grouped (247/128) (169/128) (267/128)))) (.leaf false (.grouped (1017/512) (155/128) (1069/512)))) (by decide +kernel)

theorem part3435 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false), (5, false), (1, true), (0, false), (4, true), (4, true), (3, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (1011/512) (169/128) (261/128))) (.leaf false (.grouped (1011/512) (159/128) (261/128)))) (by decide +kernel)

theorem part3436 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false), (5, false), (1, true), (0, false), (4, true), (4, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (123/64) (41/32) (999/512))) (by decide +kernel)

theorem part3437 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false), (5, false), (1, true), (0, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (977/512) (41/32) (537/256))) (by decide +kernel)

theorem part3438 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false), (5, false), (1, true), (0, true), (4, true), (4, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (1033/512) (41/32) (525/256))) (by decide +kernel)

theorem part3439 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false), (5, false), (1, true), (0, true), (4, true), (4, false), (3, true)]) :=
  sound _ (.leaf false (.grouped (969/512) (41/32) (537/256))) (by decide +kernel)

theorem part3440 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false), (5, false), (1, true), (0, true), (4, true), (4, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.grouped (1021/512) (41/32) (1039/512))) (.leaf false (.grouped (265/128) (41/32) (259/128)))) (.leaf false (.grouped (499/256) (37/32) (497/256)))) (by decide +kernel)

theorem part3441 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false), (5, true), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (495/256) (335/256) (1063/512))) (.leaf false (.grouped (495/256) (663/512) (1063/512)))) (by decide +kernel)

theorem part3442 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false), (5, true), (1, true), (0, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (947/512) (669/512) (1017/512))) (.split 5 (.split 1 (.leaf false (.grouped (249/128) (619/512) (533/256))) (.split 2 (.leaf false (.grouped (253/128) (665/512) (267/128))) (.leaf false (.grouped (257/128) (641/512) (535/256))))) (.leaf false (.grouped (241/128) (337/256) (501/256))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
