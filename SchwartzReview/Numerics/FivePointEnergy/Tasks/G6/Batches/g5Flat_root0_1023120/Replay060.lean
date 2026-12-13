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

theorem part4372 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, true), (4, true), (6, false), (5, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4373 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, true), (4, true), (6, true), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4374 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, true), (4, true), (6, true), (5, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4375 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4376 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, true), (5, true), (6, false)]) :=
  sound _ (.split 4 (.split 0 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4377 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, true), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4378 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, false), (3, false), (2, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4379 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, false), (3, false), (2, false), (4, true), (3, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (1089/512) (177/128) (1003/512))) (by decide +kernel)

theorem part4380 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, false), (3, false), (2, false), (4, true), (3, false), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4381 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, false), (3, false), (2, false), (4, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (995/512) (177/128) (1049/512))) (.leaf false (.secondMoment (105/64)))) (by decide +kernel)

theorem part4382 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, false), (3, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1615/1024))) (by decide +kernel)

theorem part4383 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, false), (3, true), (2, false), (0, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (449/256) (687/512) (1047/512))) (.leaf false (.grouped (455/256) (687/512) (261/128)))) (by decide +kernel)

theorem part4384 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, false), (3, true), (2, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (113/64) (727/512) (1051/512))) (by decide +kernel)

theorem part4385 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, false), (3, true), (2, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (903/512) (171/128) (33/16))) (by decide +kernel)

theorem part4386 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, false), (3, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (789/512))) (by decide +kernel)

theorem part4387 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, true), (3, false), (2, false), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (203/128))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4388 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, true), (3, false), (2, false), (4, true), (0, false), (5, false), (6, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1013/512) (149/128) (1051/512))) (.leaf false (.grouped (1019/512) (149/128) (131/64)))) (by decide +kernel)

theorem part4389 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, true), (3, false), (2, false), (4, true), (0, false), (5, false), (6, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (1027/512) (149/128) (1043/512))) (by decide +kernel)

theorem part4390 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, true), (3, false), (2, false), (4, true), (0, false), (5, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (527/256) (713/512) (129/64))) (by decide +kernel)

theorem part4391 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, true), (3, false), (2, false), (4, true), (0, false), (5, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (511/256) (701/512) (511/256))) (.leaf false (.grouped (527/256) (5/4) (1031/512)))) (by decide +kernel)

theorem part4392 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, true), (3, false), (2, false), (4, true), (0, true), (6, false), (5, false)]) :=
  sound _ (.leaf false (.grouped (261/128) (149/128) (1031/512))) (by decide +kernel)

theorem part4393 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, true), (3, false), (2, false), (4, true), (0, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4394 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, true), (3, false), (2, false), (4, true), (0, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (269/128) (733/512) (1023/512))) (by decide +kernel)

theorem part4395 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, true), (3, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (7/4))) (.leaf false (.firstMoment (859/512)))) (by decide +kernel)

theorem part4396 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, true), (3, true), (2, false), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (779/512)))) (by decide +kernel)

theorem part4397 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, true), (3, true), (2, false), (4, true), (5, false), (4, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (905/512) (165/128) (1065/512))) (.leaf false (.grouped (29/16) (165/128) (497/256)))) (.leaf false (.grouped (237/128) (631/512) (1095/512)))) (by decide +kernel)

theorem part4398 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, true), (3, true), (2, false), (4, true), (5, false), (4, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 2 (.split 0 (.leaf false (.grouped (945/512) (599/512) (33/16))) (.leaf false (.grouped (121/64) (535/512) (983/512)))) (.leaf false (.grouped (239/128) (269/256) (1057/512))))) (by decide +kernel)

theorem part4399 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, true), (3, true), (2, false), (4, true), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (945/512) (713/512) (527/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4400 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, true), (3, true), (2, false), (4, true), (5, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.grouped (239/128) (83/64) (265/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (467/256) (373/256) (499/256)))) (by decide +kernel)

theorem part4401 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, false), (1, true), (3, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (413/256))) (.leaf false (.secondMoment (219/128)))) (by decide +kernel)

theorem part4402 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, true), (1, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (419/256))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (53/32))))) (by decide +kernel)

theorem part4403 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, true), (1, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (437/256))) (.leaf false (.firstMoment (1627/1024)))) (by decide +kernel)

theorem part4404 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, true), (1, true), (3, true), (2, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (901/512) (665/512) (1017/512))) (.leaf false (.secondMoment (435/256)))) (by decide +kernel)

theorem part4405 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, false), (0, true), (1, true), (3, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1633/1024))) (by decide +kernel)

theorem part4406 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, false), (6, false), (4, false), (1, false)]) :=
  sound _ (.split 3 (.split 2 (.leaf false (.grouped (247/128) (277/256) (541/256))) (.leaf false (.firstMoment (823/512)))) (.leaf false (.grouped (1029/512) (289/256) (1089/512)))) (by decide +kernel)

theorem part4407 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, false), (6, false), (4, false), (1, true)]) :=
  sound _ (.split 2 (.split 3 (.split 6 (.split 2 (.leaf false (.grouped (255/128) (129/128) (515/256))) (.leaf false (.grouped (255/128) (477/512) (517/256)))) (.leaf false (.grouped (247/128) (575/512) (515/256)))) (.leaf false (.grouped (1005/512) (267/256) (1065/512)))) (.split 3 (.split 6 (.split 0 (.leaf false (.secondMoment (477/256))) (.leaf false (.firstMoment (57/32)))) (.leaf false (.exclude 5))) (.leaf false (.grouped (973/512) (463/512) (269/128))))) (by decide +kernel)

theorem part4408 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, false), (6, false), (4, true), (6, false), (5, false)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.secondMoment (211/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4409 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, false), (6, false), (4, true), (6, false), (5, true), (5, false), (4, false), (3, false)]) :=
  sound _ (.split 0 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4410 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, false), (6, false), (4, true), (6, false), (5, true), (5, false), (4, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4411 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, false), (6, false), (4, true), (6, false), (5, true), (5, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4412 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, false), (6, false), (4, true), (6, false), (5, true), (5, true), (0, false), (4, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4413 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, false), (6, false), (4, true), (6, false), (5, true), (5, true), (0, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4414 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, false), (6, false), (4, true), (6, false), (5, true), (5, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4415 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, false), (6, false), (4, true), (6, true), (5, false)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4416 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, false), (6, false), (4, true), (6, true), (5, true), (1, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (239/128) (79/64) (1087/512))) (.leaf false (.grouped (505/256) (67/64) (1013/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part4417 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, false), (6, false), (4, true), (6, true), (5, true), (1, true)]) :=
  sound _ (.split 2 (.split 2 (.split 4 (.leaf false (.grouped (245/128) (599/512) (261/128))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part4418 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, false), (6, true), (4, false)]) :=
  sound _ (.split 1 (.split 0 (.leaf false (.grouped (871/512) (671/512) (547/256))) (.leaf false (.grouped (479/256) (607/512) (1023/512)))) (.split 2 (.leaf false (.grouped (473/256) (715/512) (1037/512))) (.split 0 (.leaf false (.grouped (967/512) (643/512) (525/256))) (.leaf false (.secondMoment (447/256)))))) (by decide +kernel)

theorem part4419 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, false), (6, true), (4, true), (1, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (239/128) (703/512) (537/256))) (.leaf false (.grouped (473/256) (639/512) (1003/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part4420 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, false), (6, true), (4, true), (1, true)]) :=
  sound _ (.split 2 (.split 5 (.leaf false (.grouped (467/256) (661/512) (2/1))) (.split 0 (.leaf false (.grouped (231/128) (343/256) (65/32))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part4421 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, true), (6, false), (0, false)]) :=
  sound _ (.split 0 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (393/256)))) (by decide +kernel)

theorem part4422 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, true), (6, false), (0, true)]) :=
  sound _ (.leaf false (.secondMoment (393/256))) (by decide +kernel)

theorem part4423 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, false), (5, true), (6, true)]) :=
  sound _ (.split 0 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4424 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, true), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (409/256))) (.split 3 (.leaf false (.secondMoment (109/64))) (.leaf false (.firstMoment (1699/1024))))) (by decide +kernel)

theorem part4425 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, false), (3, true), (2, true), (4, true)]) :=
  sound _ (.split 5 (.split 5 (.split 5 (.leaf false (.firstMoment (797/512))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part4426 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, true), (3, false), (2, false), (5, false)]) :=
  sound _ (.split 0 (.split 4 (.leaf false (.secondMoment (423/256))) (.split 6 (.split 1 (.leaf false (.secondMoment (55/32))) (.split 0 (.leaf false (.secondMoment (215/128))) (.leaf false (.firstMoment (1611/1024))))) (.leaf false (.grouped (1057/512) (87/64) (259/128))))) (.leaf false (.firstMoment (1569/1024)))) (by decide +kernel)

theorem part4427 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, true), (3, false), (2, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4428 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, true), (3, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (417/256))) (by decide +kernel)

theorem part4429 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, true), (3, true), (2, false), (5, false), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (773/512))) (.leaf false (.secondMoment (429/256)))) (by decide +kernel)

theorem part4430 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, true), (3, true), (2, false), (5, false), (4, true), (6, false)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.secondMoment (417/256))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (403/256)))) (by decide +kernel)

theorem part4431 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, true), (3, true), (2, false), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4432 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, true), (3, true), (2, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4433 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, false), (1, true), (0, true), (3, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (431/256))) (by decide +kernel)

theorem part4434 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, false), (1, false), (0, false), (4, false), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (1573/1024))) (.leaf false (.firstMoment (1631/1024)))) (by decide +kernel)

theorem part4435 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, false), (1, false), (0, false), (4, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4436 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, false), (1, false), (0, false), (4, true), (5, false), (4, false)]) :=
  sound _ (.split 2 (.split 3 (.leaf false (.grouped (869/512) (743/512) (551/256))) (.split 1 (.leaf false (.secondMoment (57/32))) (.leaf false (.secondMoment (459/256))))) (.leaf false (.firstMoment (49/32)))) (by decide +kernel)

theorem part4437 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, false), (1, false), (0, false), (4, true), (5, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4438 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, false), (1, false), (0, false), (4, true), (5, true)]) :=
  sound _ (.split 2 (.split 6 (.split 0 (.leaf false (.grouped (27/16) (673/512) (267/128))) (.leaf false (.grouped (443/256) (609/512) (249/128)))) (.leaf false (.grouped (811/512) (369/256) (123/64)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4439 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, false), (1, false), (0, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (779/512))) (by decide +kernel)

theorem part4440 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, false), (1, false), (0, true), (4, true)]) :=
  sound _ (.split 2 (.split 2 (.split 0 (.leaf false (.grouped (843/512) (367/256) (1005/512))) (.leaf false (.firstMoment (1605/1024)))) (.leaf false (.secondMoment (227/128)))) (.leaf false (.firstMoment (1673/1024)))) (by decide +kernel)

theorem part4441 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, false), (1, true), (3, false), (0, false), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (1609/1024))) (.split 2 (.split 6 (.split 4 (.split 0 (.leaf false (.secondMoment (467/256))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (7/4) (761/512) (531/256)))) (.leaf false (.firstMoment (1685/1024))))) (by decide +kernel)

theorem part4442 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, false), (1, true), (3, false), (0, false), (5, true)]) :=
  sound _ (.split 2 (.split 2 (.leaf false (.grouped (905/512) (757/512) (547/256))) (.leaf false (.grouped (881/512) (5/4) (1099/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4443 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, false), (1, true), (3, false), (0, true)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (225/128))) (.leaf false (.secondMoment (225/128)))) (by decide +kernel)

theorem part4444 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, false), (1, true), (3, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (445/256))) (.leaf false (.firstMoment (1643/1024)))) (by decide +kernel)

theorem part4445 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, false), (1, true), (3, true), (4, true), (4, false)]) :=
  sound _ (.split 2 (.split 0 (.split 2 (.split 5 (.split 0 (.leaf false (.grouped (901/512) (173/128) (17/8))) (.leaf false (.firstMoment (1545/1024)))) (.leaf false (.grouped (55/32) (701/512) (515/256)))) (.leaf false (.secondMoment (467/256)))) (.leaf false (.firstMoment (1687/1024)))) (.leaf false (.firstMoment (849/512)))) (by decide +kernel)

theorem part4446 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, false), (1, true), (3, true), (4, true), (4, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4447 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, false), (1, true), (3, true), (4, true), (4, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4448 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, true), (4, false), (1, false), (2, false), (0, false), (5, false), (6, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4449 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, true), (4, false), (1, false), (2, false), (0, false), (5, false), (6, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (453/256)))) (by decide +kernel)

theorem part4450 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, true), (4, false), (1, false), (2, false), (0, false), (5, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4451 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, true), (4, false), (1, false), (2, false), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (1629/1024))) (by decide +kernel)

theorem part4452 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, true), (4, false), (1, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1637/1024))) (by decide +kernel)

theorem part4453 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, true), (4, false), (1, true), (2, false), (3, false)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.secondMoment (223/128))) (.leaf false (.secondMoment (443/256)))) (.leaf false (.firstMoment (1651/1024)))) (by decide +kernel)

theorem part4454 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, true), (4, false), (1, true), (2, false), (3, true), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4455 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, true), (4, false), (1, true), (2, false), (3, true), (5, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4456 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, true), (4, false), (1, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (201/128))) (by decide +kernel)

theorem part4457 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, true), (4, true), (6, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4458 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, true), (4, true), (6, false), (5, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4459 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, false), (3, true), (4, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4460 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, false), (3, false), (0, false), (4, false)]) :=
  sound _ (.split 2 (.split 4 (.leaf false (.firstMoment (1601/1024))) (.split 1 (.split 3 (.leaf false (.secondMoment (445/256))) (.leaf false (.secondMoment (223/128)))) (.split 2 (.split 5 (.leaf false (.grouped (479/256) (649/512) (1067/512))) (.leaf false (.grouped (451/256) (641/512) (1091/512)))) (.leaf false (.firstMoment (105/64)))))) (.leaf false (.firstMoment (1653/1024)))) (by decide +kernel)

theorem part4461 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, false), (3, false), (0, false), (4, true), (5, false), (6, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.secondMoment (109/64))) (.leaf false (.secondMoment (53/32)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4462 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, false), (3, false), (0, false), (4, true), (5, false), (6, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4463 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, false), (3, false), (0, false), (4, true), (5, true)]) :=
  sound _ (.split 6 (.split 5 (.split 0 (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4464 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, false), (3, false), (0, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (1633/1024))) (by decide +kernel)

theorem part4465 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, false), (3, false), (0, true), (4, true)]) :=
  sound _ (.split 2 (.split 4 (.leaf false (.secondMoment (219/128))) (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (857/512)))) (by decide +kernel)

theorem part4466 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, false), (3, true), (0, false), (5, false), (1, false)]) :=
  sound _ (.split 4 (.split 1 (.leaf false (.secondMoment (451/256))) (.leaf false (.secondMoment (7/4)))) (.split 4 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4467 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, false), (3, true), (0, false), (5, false), (1, true)]) :=
  sound _ (.split 4 (.split 2 (.split 1 (.leaf false (.grouped (221/128) (625/512) (557/256))) (.leaf false (.grouped (219/128) (149/128) (551/256)))) (.leaf false (.firstMoment (1645/1024)))) (.split 4 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4468 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, false), (3, true), (0, false), (5, true)]) :=
  sound _ (.split 6 (.split 4 (.leaf false (.firstMoment (3/2))) (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (.split 4 (.leaf false (.firstMoment (3/2))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
