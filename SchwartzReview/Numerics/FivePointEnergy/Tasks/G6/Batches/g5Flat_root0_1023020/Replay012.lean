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

theorem part412 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, false), (6, true), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part413 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, false), (1, false), (0, false)]) :=
  sound _ (.split 4 (.split 5 (.leaf true (.firstMoment (3/2))) (.split 4 (.leaf true (.secondMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part414 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, false), (1, false), (0, true), (4, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part415 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, false), (1, false), (0, true), (4, false), (0, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part416 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, false), (1, false), (0, true), (4, false), (0, true), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part417 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, false), (1, false), (0, true), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part418 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, false), (1, true), (0, false)]) :=
  sound _ (.split 4 (.split 1 (.split 5 (.leaf true (.firstMoment (3/2))) (.split 2 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part419 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, false), (1, true), (0, true), (2, false), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part420 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, false), (1, true), (0, true), (2, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part421 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, false), (1, true), (0, true), (2, true), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part422 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, false), (1, true), (0, true), (2, true), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part423 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, false), (0, false), (4, false), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part424 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, false), (0, false), (4, false), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part425 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, false), (0, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part426 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part427 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, false), (0, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part428 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, false), (0, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part429 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, true), (0, false), (4, false), (2, false), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part430 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, true), (0, false), (4, false), (2, false), (1, true)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part431 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, true), (0, false), (4, false), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part432 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, true), (0, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part433 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, true), (0, true), (2, false), (0, false), (1, false), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part434 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, true), (0, true), (2, false), (0, false), (1, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part435 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, true), (0, true), (2, false), (0, false), (1, true)]) :=
  sound _ (.split 4 (.split 5 (.leaf true (.firstMoment (3/2))) (.split 2 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part436 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, true), (0, true), (2, false), (0, true), (4, false), (1, false), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part437 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, true), (0, true), (2, false), (0, true), (4, false), (1, false), (5, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part438 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, true), (0, true), (2, false), (0, true), (4, false), (1, false), (5, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part439 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, true), (0, true), (2, false), (0, true), (4, false), (1, false), (5, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part440 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, true), (0, true), (2, false), (0, true), (4, false), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part441 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, true), (0, true), (2, false), (0, true), (4, true)]) :=
  sound _ (.split 2 (.leaf true (.firstMoment (3/2))) (.leaf true (.secondMoment (3/2)))) (by decide +kernel)

theorem part442 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, true), (0, true), (2, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part443 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, true), (0, true), (2, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part444 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, false), (5, true), (1, true), (0, true), (2, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part445 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, false), (0, false), (5, false)]) :=
  sound _ (.split 4 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part446 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, false), (0, false), (5, true), (1, false)]) :=
  sound _ (.split 4 (.split 4 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part447 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, false), (0, false), (5, true), (1, true)]) :=
  sound _ (.split 4 (.split 2 (.split 5 (.leaf true (.firstMoment (3/2))) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2))))))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part448 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, false), (0, true), (5, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf true (.secondMoment (3/2))) (.split 1 (.leaf true (.firstMoment (3/2))) (.split 2 (.split 5 (.leaf true (.firstMoment (3/2))) (.split 1 (.leaf true (.firstMoment (3/2))) (.leaf true (.secondMoment (97/64))))) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part449 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, false), (0, true), (5, true), (1, false), (4, false), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part450 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, false), (0, true), (5, true), (1, false), (4, false), (2, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part451 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, false), (0, true), (5, true), (1, false), (4, true)]) :=
  sound _ (.leaf true (.secondMoment (3/2))) (by decide +kernel)

theorem part452 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, false), (0, true), (5, true), (1, true), (2, false), (4, false), (0, false)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (3/2))) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2))))))) (by decide +kernel)

theorem part453 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, false), (0, true), (5, true), (1, true), (2, false), (4, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part454 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, false), (0, true), (5, true), (1, true), (2, false), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part455 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, false), (0, true), (5, true), (1, true), (2, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf true (.firstMoment (3/2))) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part456 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, true), (0, false)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (3/2))) (.split 4 (.split 2 (.split 5 (.leaf true (.firstMoment (3/2))) (.split 1 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2))))) (.leaf true (.firstMoment (1569/1024)))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part457 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, true), (0, true), (5, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf true (.firstMoment (3/2))) (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part458 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, true), (0, true), (5, true), (2, false), (0, false)]) :=
  sound _ (.split 4 (.split 5 (.leaf true (.firstMoment (3/2))) (.split 1 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part459 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, true), (0, true), (5, true), (2, false), (0, true), (4, false), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part460 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, true), (0, true), (5, true), (2, false), (0, true), (4, false), (1, true)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (3/2))) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2))))))) (by decide +kernel)

theorem part461 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, true), (0, true), (5, true), (2, false), (0, true), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part462 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, false), (2, true), (1, true), (0, true), (5, true), (2, true)]) :=
  sound _ (.split 0 (.leaf true (.secondMoment (407/256))) (.split 4 (.split 4 (.leaf true (.secondMoment (407/256))) (.leaf true (.firstMoment (779/512)))) (.leaf true (.firstMoment (775/512))))) (by decide +kernel)

theorem part463 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, false), (4, true)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part464 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, false), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part465 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part466 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, false), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part467 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, false), (1, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part468 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, true), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part469 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part470 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, true), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part471 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (2, true), (1, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part472 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, false), (4, true)]) :=
  sound _ (.leaf true (.secondMoment (3/2))) (by decide +kernel)

theorem part473 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, false), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part474 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part475 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, false), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part476 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, false), (1, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part477 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, true), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part478 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part479 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, true), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part480 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, true), (4, false), (2, true), (1, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part481 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, false), (5, true), (4, true)]) :=
  sound _ (.split 2 (.leaf true (.firstMoment (3/2))) (.split 1 (.leaf true (.firstMoment (3/2))) (.split 2 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part482 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part483 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part484 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, false), (0, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part485 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, false), (4, false), (2, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part486 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, false), (4, false), (2, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part487 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, false), (4, false), (2, false), (1, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part488 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, false), (4, false), (2, false), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part489 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, false), (4, false), (2, true), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part490 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, false), (4, false), (2, true), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part491 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, false), (4, false), (2, true), (1, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part492 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, false), (4, false), (2, true), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part493 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part494 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, false), (1, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part495 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, false), (1, false), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part496 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, false), (1, false), (4, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part497 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, false), (1, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part498 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, false), (1, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part499 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, true), (4, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part500 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, true), (4, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part501 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, true), (4, false), (1, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part502 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, true), (4, false), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part503 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, true), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part504 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part505 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part506 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, true), (2, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part507 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, true), (2, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part508 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, false), (5, true), (5, false), (4, false), (2, false), (1, true), (0, true), (2, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
