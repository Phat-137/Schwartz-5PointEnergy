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

theorem part3645 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, false), (6, true), (1, true), (2, false), (1, false)]) :=
  sound _ (.split 0 (.split 5 (.split 1 (.leaf false (.grouped (835/512) (883/512) (1039/512))) (.leaf false (.grouped (867/512) (875/512) (131/64)))) (.leaf false (.grouped (835/512) (223/128) (525/256)))) (.leaf false (.grouped (797/512) (107/64) (1029/512)))) (by decide +kernel)

theorem part3646 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, false), (6, true), (1, true), (2, false), (1, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.grouped (859/512) (443/256) (1025/512))) (.leaf false (.grouped (797/512) (387/256) (1051/512)))) (.leaf false (.grouped (831/512) (851/512) (1017/512)))) (by decide +kernel)

theorem part3647 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, false), (6, true), (1, true), (2, true)]) :=
  sound _ (.split 2 (.split 1 (.split 0 (.split 1 (.leaf false (.grouped (771/512) (691/512) (1061/512))) (.leaf false (.grouped (835/512) (93/64) (1071/512)))) (.leaf false (.grouped (797/512) (343/256) (1053/512)))) (.split 5 (.split 0 (.leaf false (.grouped (883/512) (759/512) (527/256))) (.leaf false (.grouped (797/512) (663/512) (539/256)))) (.leaf false (.grouped (879/512) (185/128) (1093/512))))) (.split 1 (.split 0 (.leaf false (.grouped (835/512) (21/16) (541/256))) (.leaf false (.grouped (797/512) (19/16) (1073/512)))) (.split 0 (.leaf false (.grouped (867/512) (687/512) (553/256))) (.leaf false (.grouped (797/512) (591/512) (1095/512)))))) (by decide +kernel)

theorem part3648 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, true), (2, false), (1, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (803/512) (57/32) (1047/512))) (.leaf false (.grouped (797/512) (59/32) (491/256)))) (by decide +kernel)

theorem part3649 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, true), (2, false), (1, false), (1, true), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (199/128) (459/256) (1033/512))) (.leaf false (.grouped (389/256) (459/256) (125/64)))) (by decide +kernel)

theorem part3650 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, true), (2, false), (1, false), (1, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (797/512) (459/256) (249/128))) (by decide +kernel)

theorem part3651 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, true), (2, false), (1, true)]) :=
  sound _ (.split 0 (.split 1 (.split 3 (.leaf false (.grouped (395/256) (899/512) (509/256))) (.leaf false (.grouped (47/32) (899/512) (127/64)))) (.leaf false (.grouped (707/512) (445/256) (129/64)))) (.leaf false (.grouped (797/512) (7/4) (253/128)))) (by decide +kernel)

theorem part3652 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, true), (2, true), (1, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (771/512) (885/512) (533/256))) (.leaf false (.grouped (797/512) (821/512) (499/256)))) (by decide +kernel)

theorem part3653 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, true), (2, true), (1, false), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (839/512) (899/512) (269/128))) (.leaf false (.grouped (879/512) (211/128) (1087/512)))) (by decide +kernel)

theorem part3654 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, false), (6, true), (2, true), (1, true)]) :=
  sound _ (.split 1 (.split 0 (.split 2 (.leaf false (.grouped (835/512) (889/512) (1041/512))) (.leaf false (.grouped (867/512) (811/512) (1059/512)))) (.leaf false (.grouped (829/512) (53/32) (1041/512)))) (.split 0 (.split 2 (.leaf false (.grouped (867/512) (875/512) (1061/512))) (.leaf false (.grouped (867/512) (397/256) (1051/512)))) (.leaf false (.grouped (861/512) (417/256) (1063/512))))) (by decide +kernel)

theorem part3655 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, true), (6, false), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3656 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, true), (6, false), (5, true), (6, false), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3657 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, true), (6, false), (5, true), (6, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3658 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, true), (6, false), (5, true), (6, true), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3659 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, true), (6, false), (5, true), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3660 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, true), (6, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3661 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, true), (6, true), (5, true), (6, false), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3662 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, true), (6, true), (5, true), (6, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3663 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, false), (4, true), (6, true), (5, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3664 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, false), (0, false), (6, false), (0, false), (5, false)]) :=
  sound _ (.split 5 (.split 4 (.leaf false (.secondMoment (405/256))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3665 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, false), (0, false), (6, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3666 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, false), (0, false), (6, false), (0, true), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (201/128))) (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3667 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, false), (0, false), (6, false), (0, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3668 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, false), (0, false), (6, true), (4, false)]) :=
  sound _ (.split 1 (.split 0 (.leaf false (.grouped (191/128) (215/128) (1023/512))) (.leaf false (.grouped (357/256) (215/128) (1021/512)))) (.leaf false (.grouped (771/512) (851/512) (961/512)))) (by decide +kernel)

theorem part3669 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, false), (0, false), (6, true), (4, true), (5, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3670 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, false), (0, false), (6, true), (4, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3671 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, false), (0, true), (6, false), (5, false)]) :=
  sound _ (.split 5 (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3672 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, false), (0, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3673 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, false), (0, true), (6, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (25/16))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3674 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, false), (0, true), (6, true), (4, true)]) :=
  sound _ (.split 5 (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3675 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, true), (6, false), (0, false), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (707/512) (861/512) (503/256))) (.leaf false (.grouped (707/512) (885/512) (245/128)))) (by decide +kernel)

theorem part3676 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, true), (6, false), (0, false), (4, true)]) :=
  sound _ (.split 5 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3677 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, true), (6, false), (0, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (733/512) (421/256) (235/128))) (by decide +kernel)

theorem part3678 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, true), (6, false), (0, true), (4, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3679 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, true), (6, true), (4, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (847/512) (921/512) (981/512))) (.split 0 (.leaf false (.grouped (771/512) (53/32) (237/128))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3680 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (5, true), (6, true), (6, true), (4, true)]) :=
  sound _ (.split 5 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3681 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, false), (5, false), (4, false), (6, false), (5, false), (2, false)]) :=
  sound _ (.leaf false (.secondMoment (225/128))) (by decide +kernel)

theorem part3682 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, false), (5, false), (4, false), (6, false), (5, false), (2, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3683 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, false), (5, false), (4, false), (6, false), (5, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3684 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, false), (5, false), (4, false), (6, false), (5, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3685 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, false), (5, false), (4, false), (6, false), (5, true), (2, true), (1, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.leaf false (.grouped (737/512) (303/256) (139/64)))) (by decide +kernel)

theorem part3686 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, false), (5, false), (4, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3687 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, false), (5, false), (4, false), (6, true), (1, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3688 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, false), (5, false), (4, false), (6, true), (1, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.leaf false (.grouped (705/512) (323/256) (1091/512))))) (by decide +kernel)

theorem part3689 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, false), (5, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3690 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, false), (5, false), (4, true), (6, true), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3691 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, false), (5, false), (4, true), (6, true), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3692 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, false), (5, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3693 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, false), (5, true), (1, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3694 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, false), (5, true), (1, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.grouped (659/512) (517/512) (593/256))) (.leaf false (.grouped (755/512) (659/512) (551/256)))))) (by decide +kernel)

theorem part3695 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3696 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3697 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, true), (1, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3698 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, true), (1, true), (2, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3699 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, false), (6, true), (1, true), (2, true), (1, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (185/128) (771/512) (553/256))) (.leaf false (.grouped (337/256) (675/512) (141/64)))))) (by decide +kernel)

theorem part3700 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, true), (6, false), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3701 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, true), (6, false), (5, true), (6, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3702 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, true), (6, false), (5, true), (6, true)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3703 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, true), (6, true), (6, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3704 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, true), (6, true), (6, false), (5, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3705 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, true), (6, true), (6, true), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3706 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, false), (4, true), (6, true), (6, true), (5, true)]) :=
  sound _ (.split 4 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3707 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, false), (0, false), (4, false), (0, false), (5, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3708 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, false), (0, false), (4, false), (0, false), (5, false), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.leaf false (.grouped (189/128) (857/512) (981/512)))) (by decide +kernel)

theorem part3709 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, false), (0, false), (4, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3710 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, false), (0, false), (4, false), (0, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (395/256))) (by decide +kernel)

theorem part3711 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, false), (0, false), (4, false), (0, true), (5, false), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.leaf false (.grouped (191/128) (849/512) (123/64)))) (by decide +kernel)

theorem part3712 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, false), (0, false), (4, false), (0, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3713 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, false), (0, false), (4, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3714 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, false), (0, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3715 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, false), (0, true), (4, false), (6, false), (5, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3716 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, false), (0, true), (4, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3717 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, false), (0, true), (4, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3718 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, false), (0, true), (4, false), (6, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (787/512) (875/512) (121/64))) (.leaf false (.grouped (777/512) (867/512) (245/128)))) (by decide +kernel)

theorem part3719 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, false), (0, true), (4, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3720 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, false), (0, true), (4, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3721 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, true), (6, false), (4, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3722 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, true), (6, false), (4, false), (1, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (185/128) (911/512) (991/512))) (.leaf false (.grouped (369/256) (911/512) (1017/512))))) (by decide +kernel)

theorem part3723 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, true), (6, false), (4, true), (5, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3724 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, true), (6, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3725 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, true), (6, true), (4, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3726 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, true), (6, true), (4, false), (1, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (169/128) (909/512) (971/512))) (.leaf false (.grouped (337/256) (941/512) (999/512))))) (by decide +kernel)

theorem part3727 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, true), (6, true), (4, true), (5, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3728 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (5, true), (6, true), (6, true), (4, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3729 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, false), (4, false), (6, false), (5, false), (4, false), (6, false), (3, false)]) :=
  sound _ (.split 2 (.leaf false (.secondMoment (465/256))) (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (809/512) (323/256) (1009/512))))) (by decide +kernel)

theorem part3730 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, false), (4, false), (6, false), (5, false), (4, false), (6, false), (3, true)]) :=
  sound _ (.leaf false (.secondMoment (415/256))) (by decide +kernel)

theorem part3731 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, false), (4, false), (6, false), (5, false), (4, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3732 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, false), (4, false), (6, false), (5, false), (4, false), (6, true), (1, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.leaf false (.grouped (405/256) (717/512) (263/128))))) (by decide +kernel)

theorem part3733 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, false), (4, false), (6, false), (5, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3734 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, false), (4, false), (6, false), (5, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3735 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, false), (4, false), (6, false), (5, true), (1, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.leaf false (.grouped (811/512) (651/512) (139/64)))))) (by decide +kernel)

theorem part3736 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, false), (4, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3737 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, false), (4, false), (6, true), (1, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3738 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, false), (4, false), (6, true), (1, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (399/256) (397/256) (133/64))) (.leaf false (.grouped (91/64) (349/256) (17/8)))))) (by decide +kernel)

theorem part3739 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, false), (4, true), (6, false), (6, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3740 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, false), (4, true), (6, false), (6, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3741 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, false), (4, true), (6, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3742 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, false), (4, true), (6, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3743 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, true), (6, false), (0, false), (4, false), (6, false)]) :=
  sound _ (.split 5 (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (807/512) (389/256) (495/256))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3744 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, true), (6, false), (0, false), (4, false), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.leaf false (.grouped (391/256) (867/512) (479/256)))) (by decide +kernel)

theorem part3745 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, true), (6, false), (0, false), (4, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3746 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, true), (6, false), (0, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3747 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, true), (6, false), (0, true), (6, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3748 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, true), (6, false), (0, true), (6, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3749 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, true), (6, false), (0, true), (6, true), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.leaf false (.grouped (99/64) (819/512) (999/512)))) (by decide +kernel)

theorem part3750 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, true), (6, false), (0, true), (6, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3751 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, true), (6, true), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (351/256) (453/256) (1001/512))) (.leaf false (.grouped (83/64) (453/256) (265/128)))))) (by decide +kernel)

theorem part3752 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, true), (6, true), (4, true), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3753 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (5, true), (6, true), (4, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3754 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, false), (4, false), (6, false), (4, false)]) :=
  sound _ (.split 2 (.leaf false (.firstMoment (1607/1024))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3755 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, false), (4, false), (6, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3756 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, false), (4, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3757 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, false), (4, false), (6, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3758 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, false), (4, false), (6, true), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3759 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, false), (4, false), (6, true), (1, true), (2, true), (2, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3760 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3761 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, true), (0, false), (6, false), (5, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
