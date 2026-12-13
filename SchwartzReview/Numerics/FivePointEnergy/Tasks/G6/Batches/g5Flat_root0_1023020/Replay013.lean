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

theorem part509 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, true), (2, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part510 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, false), (0, false), (1, false)]) :=
  sound _ (.split 4 (.split 2 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part511 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, false), (0, false), (1, true), (4, false), (5, false)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part512 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, false), (0, false), (1, true), (4, false), (5, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part513 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, false), (0, false), (1, true), (4, false), (5, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part514 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, false), (0, false), (1, true), (4, false), (5, true), (2, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part515 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, false), (0, false), (1, true), (4, false), (5, true), (2, true)]) :=
  sound _ (.split 1 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part516 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, false), (0, false), (1, true), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part517 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, false), (0, true), (1, false), (4, false), (2, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part518 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, false), (0, true), (1, false), (4, false), (2, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part519 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, false), (0, true), (1, false), (4, false), (2, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 5 (.leaf true (.firstMoment (3/2))) (.split 1 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part520 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, false), (0, true), (1, false), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part521 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, false), (0, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part522 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, false), (0, true), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part523 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, false), (0, true), (1, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part524 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, true), (0, false), (2, false), (5, false)]) :=
  sound _ (.split 4 (.split 1 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part525 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, true), (0, false), (2, false), (5, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part526 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, true), (0, false), (2, true)]) :=
  sound _ (.split 4 (.split 5 (.leaf true (.firstMoment (1561/1024))) (.leaf true (.secondMoment (101/64)))) (.leaf true (.firstMoment (777/512)))) (by decide +kernel)

theorem part527 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part528 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, true), (0, true), (6, true), (6, false)]) :=
  sound _ (.leaf true (.firstMoment (1609/1024))) (by decide +kernel)

theorem part529 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, true), (0, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (1617/1024))) (.leaf true (.firstMoment (1615/1024))))) (by decide +kernel)

theorem part530 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, true), (1, true), (0, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part531 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, true)]) :=
  sound _ (.split 4 (.split 2 (.split 2 (.leaf true (.firstMoment (3/2))) (.split 1 (.split 1 (.leaf true (.firstMoment (3/2))) (.leaf true (.secondMoment (3/2)))) (.leaf true (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part532 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part533 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part534 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, false), (1, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part535 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part536 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, false), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part537 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, false), (1, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part538 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, true), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part539 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part540 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, true), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part541 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, true), (1, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part542 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part543 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part544 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part545 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, false), (1, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part546 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part547 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, false), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part548 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, false), (1, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part549 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, true), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part550 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part551 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, true), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part552 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, true), (1, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part553 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part554 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part555 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part556 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part557 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, false), (0, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part558 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, false), (2, false), (1, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part559 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, false), (2, false), (1, false), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part560 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, false), (2, false), (1, false), (4, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part561 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, false), (2, false), (1, false), (4, true)]) :=
  sound _ (.split 1 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part562 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, false), (2, false), (1, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part563 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, false), (2, true), (1, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part564 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, false), (2, true), (1, false), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part565 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, false), (2, true), (1, false), (4, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part566 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, false), (2, true), (1, false), (4, true)]) :=
  sound _ (.split 2 (.split 1 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part567 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, false), (2, true), (1, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part568 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, true), (2, false), (1, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part569 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, true), (2, false), (1, false), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part570 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, true), (2, false), (1, false), (4, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part571 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, true), (2, false), (1, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part572 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, true), (2, false), (1, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part573 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, true), (2, true), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part574 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, true), (2, true), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part575 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, true), (2, true), (1, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part576 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, false), (5, true), (2, true), (1, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part577 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part578 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part579 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part580 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, false), (1, true), (0, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part581 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, false), (1, false), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part582 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, false), (1, false), (4, true)]) :=
  sound _ (.split 1 (.leaf true (.firstMoment (3/2))) (.leaf true (.secondMoment (3/2)))) (by decide +kernel)

theorem part583 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, false), (1, true), (5, false), (4, false), (2, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part584 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, false), (1, true), (5, false), (4, false), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part585 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, false), (1, true), (5, false), (4, false), (2, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part586 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, false), (1, true), (5, false), (4, false), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part587 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, false), (1, true), (5, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part588 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, false), (1, true), (5, true), (4, false), (2, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part589 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, false), (1, true), (5, true), (4, false), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part590 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, false), (1, true), (5, true), (4, false), (2, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part591 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, false), (1, true), (5, true), (4, false), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part592 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, false), (1, true), (5, true), (4, true)]) :=
  sound _ (.split 1 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part593 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, true), (1, false), (4, false), (2, false), (5, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part594 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, true), (1, false), (4, false), (2, false), (5, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part595 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, true), (1, false), (4, false), (2, false), (5, false), (0, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part596 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, true), (1, false), (4, false), (2, false), (5, false), (0, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part597 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, true), (1, false), (4, false), (2, false), (5, true), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part598 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, true), (1, false), (4, false), (2, false), (5, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part599 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, true), (1, false), (4, false), (2, false), (5, true), (0, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part600 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, true), (1, false), (4, false), (2, false), (5, true), (0, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part601 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, true), (1, false), (4, false), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part602 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, true), (1, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part603 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part604 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, true), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part605 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, false), (0, true), (1, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part606 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, true), (0, false), (5, false), (2, false), (1, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part607 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, true), (0, false), (5, false), (2, false), (1, false), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part608 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, true), (0, false), (5, false), (2, false), (1, false), (4, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part609 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, true), (0, false), (5, false), (2, false), (1, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part610 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, true), (0, false), (5, false), (2, false), (1, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part611 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, true), (0, false), (5, false), (2, true)]) :=
  sound _ (.split 4 (.split 4 (.leaf true (.secondMoment (403/256))) (.leaf true (.firstMoment (1553/1024)))) (.leaf true (.firstMoment (1543/1024)))) (by decide +kernel)

theorem part612 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, true), (0, false), (5, true), (2, false), (1, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part613 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, true), (0, false), (5, true), (2, false), (1, false), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part614 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, true), (0, false), (5, true), (2, false), (1, false), (4, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part615 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, true), (0, false), (5, true), (2, false), (1, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part616 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, true), (0, false), (5, true), (2, false), (1, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part617 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, true), (0, false), (5, true), (2, true)]) :=
  sound _ (.split 4 (.split 1 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (1537/1024)))))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (771/512)))) (by decide +kernel)

theorem part618 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, true), (4, false), (2, true), (1, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
