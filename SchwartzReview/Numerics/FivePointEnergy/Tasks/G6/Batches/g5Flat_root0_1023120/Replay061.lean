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

theorem part4469 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, false), (3, true), (0, true)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (1625/1024))) (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.secondMoment (407/256))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part4470 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, true), (4, false), (2, false), (5, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4471 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, true), (4, false), (2, false), (5, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.secondMoment (391/256))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4472 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, true), (4, false), (2, false), (5, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4473 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, true), (4, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4474 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, true), (4, true), (6, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4475 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, true), (4, true), (6, false), (5, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4476 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, false), (3, true), (1, true), (3, true), (4, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4477 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, false), (4, false), (1, false), (0, false), (2, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (1083/512) (663/512) (255/128))) (by decide +kernel)

theorem part4478 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, false), (4, false), (1, false), (0, false), (2, false), (1, true), (6, false), (6, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (137/64) (147/128) (1001/512))) (.leaf false (.secondMoment (113/64)))) (.leaf false (.secondMoment (241/128)))) (by decide +kernel)

theorem part4479 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, false), (4, false), (1, false), (0, false), (2, false), (1, true), (6, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (137/64) (605/512) (493/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4480 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, false), (4, false), (1, false), (0, false), (2, false), (1, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (1139/512) (713/512) (935/512))) (by decide +kernel)

theorem part4481 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, false), (4, false), (1, false), (0, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (465/256))) (.leaf false (.firstMoment (51/32)))) (by decide +kernel)

theorem part4482 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, false), (4, false), (1, false), (0, true)]) :=
  sound _ (.leaf false (.secondMoment (397/256))) (by decide +kernel)

theorem part4483 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, false), (4, false), (1, true), (0, false), (2, false), (6, false), (5, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4484 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, false), (4, false), (1, true), (0, false), (2, false), (6, false), (5, true)]) :=
  sound _ (.split 2 (.split 5 (.split 0 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part4485 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, false), (4, false), (1, true), (0, false), (2, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4486 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, false), (4, false), (1, true), (0, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (467/256))) (.leaf false (.secondMoment (451/256)))) (by decide +kernel)

theorem part4487 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, false), (4, false), (1, true), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4488 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4489 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, true), (4, false), (1, false), (0, false), (2, false), (6, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (261/128) (163/128) (511/256))) (.leaf false (.grouped (1099/512) (155/128) (983/512)))) (by decide +kernel)

theorem part4490 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, true), (4, false), (1, false), (0, false), (2, false), (6, false), (1, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 2 (.split 0 (.leaf false (.grouped (261/128) (599/512) (251/128))) (.leaf false (.grouped (1099/512) (599/512) (995/512)))) (.leaf false (.grouped (1055/512) (285/256) (1033/512))))) (by decide +kernel)

theorem part4491 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, true), (4, false), (1, false), (0, false), (2, false), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4492 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, true), (4, false), (1, false), (0, false), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (231/128))) (by decide +kernel)

theorem part4493 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, true), (4, false), (1, false), (0, true)]) :=
  sound _ (.leaf false (.secondMoment (403/256))) (by decide +kernel)

theorem part4494 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, true), (4, false), (1, true), (2, false), (6, false), (0, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4495 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, true), (4, false), (1, true), (2, false), (6, false), (0, false), (5, true)]) :=
  sound _ (.split 2 (.split 5 (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part4496 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, true), (4, false), (1, true), (2, false), (6, false), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4497 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, true), (4, false), (1, true), (2, false), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4498 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, true), (4, false), (1, true), (2, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (1589/1024))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part4499 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, false), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4500 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, true), (4, false), (6, false), (1, false), (2, false)]) :=
  sound _ (.split 0 (.split 5 (.leaf false (.firstMoment (3/2))) (.split 5 (.leaf false (.firstMoment (3/2))) (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4501 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, true), (4, false), (6, false), (1, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (473/256))) (.leaf false (.firstMoment (795/512)))) (by decide +kernel)

theorem part4502 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, true), (4, false), (6, false), (1, true), (2, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4503 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, true), (4, false), (6, false), (1, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (451/256))) (.leaf false (.firstMoment (821/512)))) (by decide +kernel)

theorem part4504 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, true), (4, false), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4505 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, false), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4506 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, false), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4507 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, true), (6, false), (0, false), (3, false), (6, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4508 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, true), (6, false), (0, false), (3, false), (6, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4509 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, true), (6, false), (0, false), (3, true), (5, false), (4, false)]) :=
  sound _ (.split 4 (.split 0 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4510 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, true), (6, false), (0, false), (3, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4511 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, true), (6, false), (0, false), (3, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4512 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, true), (6, false), (0, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4513 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, true), (6, true), (5, false)]) :=
  sound _ (.split 0 (.split 6 (.split 3 (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4514 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, false), (5, true), (6, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4515 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4516 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, true), (5, true), (6, false)]) :=
  sound _ (.split 0 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4517 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, true), (4, true), (3, true), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4518 : StrictOnBlock .g5Flat (boxAt [(5, true), (0, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4519 : StrictOnBlock .g5Flat (boxAt [(5, true), (0, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4520 : StrictOnBlock .g5Flat (boxAt [(5, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4521 : StrictOnBlock .g5Flat (boxAt [(5, true), (0, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
