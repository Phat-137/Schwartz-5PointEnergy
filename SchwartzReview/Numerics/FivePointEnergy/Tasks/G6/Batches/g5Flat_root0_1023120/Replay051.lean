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

theorem part3545 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, true), (6, false), (0, false), (5, false), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (853/512) (103/64) (475/256))) (.split 6 (.split 0 (.leaf false (.grouped (847/512) (181/128) (971/512))) (.leaf false (.grouped (215/128) (181/128) (121/64)))) (.leaf false (.grouped (821/512) (363/256) (967/512))))) (by decide +kernel)

theorem part3546 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, true), (6, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3547 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, true), (6, false), (0, true), (5, false), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (55/32) (99/64) (499/256)))) (by decide +kernel)

theorem part3548 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, true), (6, false), (0, true), (5, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (841/512) (403/256) (917/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3549 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, true), (6, false), (0, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3550 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, true), (6, true), (0, false), (5, false), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (853/512) (847/512) (939/512))) (.leaf false (.grouped (885/512) (855/512) (931/512)))) (by decide +kernel)

theorem part3551 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, true), (6, true), (0, false), (5, false), (4, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3552 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, true), (6, true), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3553 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true), (6, true), (6, true), (0, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (53/32) (827/512) (447/256))) (.leaf false (.grouped (53/32) (819/512) (935/512)))) (by decide +kernel)

theorem part3554 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, false), (0, false), (5, false), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3555 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, false), (0, false), (5, false), (6, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3556 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3557 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (3, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3558 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (3, false), (6, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3559 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (3, true)]) :=
  sound _ (.split 4 (.split 5 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3560 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3561 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (3, false), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3562 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (3, false), (6, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3563 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (3, true)]) :=
  sound _ (.split 4 (.split 5 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3564 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3565 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, false), (5, false)]) :=
  sound _ (.split 5 (.split 3 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3566 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3567 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, true), (3, false), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3568 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, true), (3, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3569 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, true), (3, true)]) :=
  sound _ (.split 5 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3570 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, true), (3, false), (5, false), (0, false), (6, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3571 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, true), (3, false), (5, false), (0, false), (6, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3572 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, true), (3, false), (5, false), (0, true)]) :=
  sound _ (.split 6 (.split 5 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3573 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, true), (3, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3574 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, true), (3, true), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3575 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, true), (3, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3576 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, true), (5, false)]) :=
  sound _ (.split 3 (.split 3 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3577 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, true), (5, true), (3, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part3578 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, true), (4, true), (5, true), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3579 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, false), (5, false), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3580 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, false), (5, false), (6, true)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3581 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, false), (5, true), (6, false), (5, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3582 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, false), (5, true), (6, false), (5, true), (4, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3583 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, false), (5, true), (6, false), (5, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3584 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, false), (5, true), (6, true), (5, false), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3585 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, false), (5, true), (6, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3586 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, false), (5, true), (6, true), (5, true), (4, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3587 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, false), (5, true), (6, true), (5, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3588 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, true), (5, false), (6, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3589 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, true), (5, false), (6, true)]) :=
  sound _ (.split 4 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3590 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, true), (5, true), (6, false), (4, false), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3591 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, true), (5, true), (6, false), (4, false), (5, true)]) :=
  sound _ (.split 4 (.split 0 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3592 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, true), (5, true), (6, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3593 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, true), (5, true), (6, true), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3594 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, true), (5, true), (6, true), (5, true), (4, false)]) :=
  sound _ (.split 4 (.split 0 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3595 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, false), (4, true), (6, true), (5, true), (6, true), (5, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3596 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, false), (0, false), (5, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3597 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, false), (0, false), (5, false), (4, false), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (769/512) (841/512) (983/512))) (.leaf false (.grouped (801/512) (849/512) (495/256)))) (by decide +kernel)

theorem part3598 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, false), (0, false), (5, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (3/2))) (by decide +kernel)

theorem part3599 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, false), (0, false), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3600 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3601 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (203/128))) (by decide +kernel)

theorem part3602 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (4, false), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (49/32) (841/512) (979/512))) (.leaf false (.grouped (51/32) (833/512) (493/256)))) (by decide +kernel)

theorem part3603 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (4, true), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3604 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3605 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3606 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (4, false), (6, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (105/64))) (.leaf false (.grouped (839/512) (389/256) (979/512)))) (by decide +kernel)

theorem part3607 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (4, false), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (799/512) (841/512) (61/32))) (.leaf false (.grouped (799/512) (833/512) (491/256)))) (by decide +kernel)

theorem part3608 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (4, true), (6, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3609 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3610 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3611 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, false), (5, false)]) :=
  sound _ (.split 5 (.split 4 (.split 1 (.leaf false (.secondMoment (213/128))) (.leaf false (.secondMoment (413/256)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3612 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3613 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, true), (5, false), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (375/256) (841/512) (973/512))) (.leaf false (.grouped (407/256) (833/512) (505/256)))) (by decide +kernel)

theorem part3614 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, true), (5, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3615 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3616 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, false), (2, false)]) :=
  sound _ (.split 5 (.split 1 (.leaf false (.grouped (761/512) (117/64) (999/512))) (.split 0 (.leaf false (.grouped (377/256) (455/256) (1017/512))) (.leaf false (.grouped (769/512) (455/256) (1015/512))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3617 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (793/512) (215/128) (253/128))) (.split 2 (.split 0 (.leaf false (.grouped (377/256) (413/256) (1031/512))) (.leaf false (.grouped (769/512) (413/256) (1029/512)))) (.leaf false (.grouped (857/512) (425/256) (263/128))))) (by decide +kernel)

theorem part3618 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, true), (2, false)]) :=
  sound _ (.split 5 (.split 4 (.leaf false (.secondMoment (443/256))) (.split 0 (.leaf false (.grouped (809/512) (107/64) (467/256))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3619 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, true), (2, true), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (825/512) (213/128) (497/256))) (.split 4 (.split 0 (.leaf false (.grouped (415/256) (213/128) (241/128))) (.leaf false (.grouped (415/256) (209/128) (61/32)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3620 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, true), (2, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3621 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, false), (6, true), (1, false), (2, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (409/256) (237/128) (61/32))) (.leaf false (.grouped (833/512) (237/128) (61/32)))) (by decide +kernel)

theorem part3622 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, false), (6, true), (1, false), (2, false), (1, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.grouped (409/256) (455/256) (939/512))) (.leaf false (.grouped (833/512) (487/256) (501/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3623 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.split 5 (.split 1 (.leaf false (.grouped (761/512) (439/256) (1005/512))) (.split 0 (.leaf false (.grouped (393/256) (419/256) (971/512))) (.leaf false (.grouped (769/512) (419/256) (129/64))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3624 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, false), (6, true), (1, true), (2, false)]) :=
  sound _ (.split 5 (.split 4 (.leaf false (.grouped (713/512) (953/512) (515/256))) (.split 4 (.leaf false (.grouped (427/256) (921/512) (479/256))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3625 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, false), (6, true), (1, true), (2, true)]) :=
  sound _ (.split 5 (.split 4 (.leaf false (.grouped (809/512) (217/128) (1007/512))) (.split 4 (.split 0 (.leaf false (.grouped (407/256) (215/128) (957/512))) (.leaf false (.grouped (415/256) (217/128) (993/512)))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3626 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, true), (6, false), (1, false), (2, false)]) :=
  sound _ (.split 5 (.split 1 (.leaf false (.grouped (791/512) (117/64) (997/512))) (.leaf false (.grouped (823/512) (439/256) (979/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3627 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, true), (6, false), (1, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (791/512) (207/128) (1007/512))) (.split 0 (.leaf false (.grouped (51/32) (213/128) (257/128))) (.leaf false (.grouped (799/512) (213/128) (1025/512))))) (by decide +kernel)

theorem part3628 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, true), (6, false), (1, true), (2, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.grouped (51/32) (107/64) (483/256))) (.leaf false (.grouped (799/512) (111/64) (241/128)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3629 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, true), (6, false), (1, true), (2, true)]) :=
  sound _ (.split 5 (.split 4 (.leaf false (.grouped (807/512) (201/128) (509/256))) (.split 4 (.leaf false (.grouped (207/128) (209/128) (953/512))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3630 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, true), (6, true), (4, false), (1, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (743/512) (945/512) (31/16))) (.leaf false (.grouped (743/512) (911/512) (1011/512)))) (by decide +kernel)

theorem part3631 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, true), (6, true), (4, false), (1, true)]) :=
  sound _ (.leaf false (.grouped (711/512) (851/512) (969/512))) (by decide +kernel)

theorem part3632 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, true), (6, true), (4, true), (5, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3633 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (5, true), (6, true), (0, true), (6, true), (4, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3634 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, false), (6, false), (5, false), (4, false), (2, false)]) :=
  sound _ (.split 0 (.split 1 (.split 0 (.leaf false (.grouped (423/256) (207/128) (65/32))) (.leaf false (.secondMoment (499/256)))) (.leaf false (.grouped (217/128) (409/256) (493/256)))) (.leaf false (.grouped (423/256) (831/512) (965/512)))) (by decide +kernel)

theorem part3635 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, false), (6, false), (5, false), (4, false), (2, true), (1, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (189/128) (73/64) (1077/512))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3636 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, false), (6, false), (5, false), (4, false), (2, true), (1, true)]) :=
  sound _ (.split 2 (.split 1 (.leaf false (.grouped (833/512) (595/512) (541/256))) (.leaf false (.grouped (833/512) (291/256) (69/32)))) (.split 0 (.leaf false (.grouped (213/128) (9/8) (1049/512))) (.leaf false (.secondMoment (59/32))))) (by decide +kernel)

theorem part3637 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, false), (6, false), (5, false), (4, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.secondMoment (407/256))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3638 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, false), (6, false), (5, true), (1, false), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (879/512) (859/512) (1085/512))) (.split 0 (.leaf false (.grouped (883/512) (849/512) (261/128))) (.leaf false (.grouped (797/512) (737/512) (519/256))))) (by decide +kernel)

theorem part3639 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, false), (6, false), (5, true), (1, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (847/512) (11/8) (1105/512))) (.split 0 (.leaf false (.grouped (835/512) (83/64) (71/32))) (.leaf false (.grouped (797/512) (75/64) (1063/512))))) (by decide +kernel)

theorem part3640 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, false), (6, false), (5, true), (1, true), (2, false)]) :=
  sound _ (.split 0 (.split 4 (.leaf false (.grouped (213/128) (811/512) (507/256))) (.split 4 (.leaf false (.grouped (107/64) (835/512) (243/128))) (.leaf false (.grouped (53/32) (811/512) (961/512))))) (.leaf false (.grouped (861/512) (827/512) (989/512)))) (by decide +kernel)

theorem part3641 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, false), (6, false), (5, true), (1, true), (2, true)]) :=
  sound _ (.split 1 (.split 2 (.split 0 (.leaf false (.grouped (771/512) (153/128) (17/8))) (.leaf false (.grouped (797/512) (153/128) (539/256)))) (.leaf false (.grouped (847/512) (267/256) (1101/512)))) (.split 2 (.split 0 (.leaf false (.grouped (867/512) (331/256) (277/128))) (.leaf false (.grouped (797/512) (299/256) (1097/512)))) (.leaf false (.grouped (847/512) (581/512) (563/256))))) (by decide +kernel)

theorem part3642 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, false), (6, true), (1, false), (2, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (771/512) (901/512) (533/256))) (.leaf false (.grouped (797/512) (837/512) (999/512)))) (by decide +kernel)

theorem part3643 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, false), (6, true), (1, false), (2, false), (1, true)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (835/512) (909/512) (539/256))) (.leaf false (.grouped (867/512) (877/512) (545/256)))) (.leaf false (.grouped (797/512) (437/256) (1013/512)))) (by decide +kernel)

theorem part3644 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.split 1 (.split 0 (.leaf false (.grouped (835/512) (389/256) (545/256))) (.leaf false (.grouped (797/512) (357/256) (255/128)))) (.split 2 (.split 0 (.leaf false (.grouped (835/512) (97/64) (1105/512))) (.leaf false (.grouped (797/512) (89/64) (1035/512)))) (.leaf false (.grouped (879/512) (11/8) (139/64))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
