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

theorem part3762 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, true), (0, false), (6, false), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3763 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, true), (0, false), (6, false), (5, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3764 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, true), (0, false), (6, false), (5, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3765 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, true), (0, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3766 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, true), (0, false), (6, true), (1, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3767 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, true), (0, false), (6, true), (1, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (73/64) (595/512) (1193/512))) (.leaf false (.grouped (307/256) (595/512) (295/128)))))) (by decide +kernel)

theorem part3768 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, true), (0, true), (6, false), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3769 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, true), (0, true), (6, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3770 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, true), (0, true), (6, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3771 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (5, true), (0, true), (6, true), (1, true)]) :=
  sound _ (.split 4 (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.leaf false (.grouped (699/512) (699/512) (545/256))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3772 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3773 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3774 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, true), (1, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3775 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, true), (1, true), (2, true), (1, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3776 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, true), (1, true), (2, true), (1, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.split 3 (.leaf false (.grouped (703/512) (385/256) (1091/512))) (.leaf false (.grouped (675/512) (385/256) (565/256)))) (.leaf false (.grouped (655/512) (337/256) (71/32))))))) (by decide +kernel)

theorem part3777 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, true), (0, false), (6, false), (0, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3778 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, true), (0, false), (6, false), (0, false), (1, true)]) :=
  sound _ (.split 5 (.split 6 (.leaf false (.firstMoment (3/2))) (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3779 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, true), (0, false), (6, false), (0, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3780 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, true), (0, false), (6, false), (0, true), (1, true)]) :=
  sound _ (.split 5 (.split 5 (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3781 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, true), (0, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3782 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, true), (0, false), (6, true), (1, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3783 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, true), (0, false), (6, true), (1, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 6 (.split 0 (.leaf false (.grouped (81/64) (769/512) (1097/512))) (.leaf false (.grouped (339/256) (769/512) (9/4)))) (.leaf false (.grouped (695/512) (863/512) (267/128)))))) (by decide +kernel)

theorem part3784 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, true), (0, true), (6, false), (0, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3785 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, true), (0, true), (6, false), (0, false), (1, true)]) :=
  sound _ (.split 5 (.split 5 (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3786 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, true), (0, true), (6, false), (0, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3787 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, true), (0, true), (6, false), (0, true), (1, true)]) :=
  sound _ (.split 5 (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3788 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, true), (0, true), (6, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3789 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, true), (0, true), (6, true), (1, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (381/256) (891/512) (249/128))) (.leaf false (.grouped (733/512) (835/512) (1037/512)))))) (by decide +kernel)

theorem part3790 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, true), (5, false), (6, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3791 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, true), (5, false), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3792 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, true), (5, true), (6, false), (5, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3793 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, true), (5, true), (6, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3794 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, true), (5, true), (6, true), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3795 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, false), (3, true), (4, true), (5, true), (6, true), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3796 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, true), (5, false), (4, false), (6, false)]) :=
  sound _ (.split 6 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3797 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, true), (5, false), (4, false), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3798 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3799 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, true), (5, true), (6, false), (5, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3800 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, true), (5, true), (6, false), (5, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3801 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, true), (5, true), (6, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3802 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, true), (4, true), (5, true), (6, true)]) :=
  sound _ (.split 3 (.split 4 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3803 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, false), (3, false), (5, false), (2, false), (6, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (973/512) (339/256) (549/256))) (.leaf false (.grouped (243/128) (339/256) (1059/512)))) (by decide +kernel)

theorem part3804 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, false), (3, false), (5, false), (2, false), (6, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (973/512) (313/256) (1097/512))) (.leaf false (.grouped (243/128) (297/256) (529/256)))) (by decide +kernel)

theorem part3805 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, false), (3, false), (5, false), (2, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (981/512) (761/512) (1107/512))) (.leaf false (.grouped (247/128) (769/512) (1087/512)))) (by decide +kernel)

theorem part3806 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, false), (3, false), (5, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (419/256))) (.leaf false (.secondMoment (225/128)))) (by decide +kernel)

theorem part3807 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, false), (3, false), (5, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (925/512) (727/512) (533/256))) (.leaf false (.grouped (235/128) (727/512) (1061/512)))) (.leaf false (.firstMoment (1543/1024)))) (by decide +kernel)

theorem part3808 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, false), (3, true), (5, false), (0, false), (2, false), (3, false)]) :=
  sound _ (.split 6 (.split 2 (.split 1 (.leaf false (.grouped (893/512) (331/256) (1093/512))) (.leaf false (.grouped (957/512) (633/512) (1101/512)))) (.leaf false (.grouped (989/512) (313/256) (1131/512)))) (.leaf false (.grouped (885/512) (809/512) (283/128)))) (by decide +kernel)

theorem part3809 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, false), (3, true), (5, false), (0, false), (2, false), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (425/256))) (.split 6 (.split 2 (.split 1 (.leaf false (.grouped (453/256) (331/256) (1103/512))) (.leaf false (.grouped (469/256) (665/512) (143/64)))) (.leaf false (.grouped (453/256) (297/256) (35/16)))) (.leaf false (.grouped (449/256) (825/512) (285/128))))) (by decide +kernel)

theorem part3810 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, false), (3, true), (5, false), (0, false), (2, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (1623/1024))) (.leaf false (.secondMoment (219/128)))) (by decide +kernel)

theorem part3811 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, false), (3, true), (5, false), (0, true), (3, false)]) :=
  sound _ (.split 2 (.split 2 (.split 1 (.leaf false (.grouped (845/512) (91/64) (1079/512))) (.leaf false (.grouped (877/512) (731/512) (1119/512)))) (.leaf false (.grouped (901/512) (179/128) (285/128)))) (.leaf false (.firstMoment (813/512)))) (by decide +kernel)

theorem part3812 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, false), (3, true), (5, false), (0, true), (3, true)]) :=
  sound _ (.split 2 (.split 4 (.leaf false (.firstMoment (3/2))) (.split 2 (.split 6 (.split 0 (.leaf false (.grouped (949/512) (339/256) (1133/512))) (.leaf false (.grouped (957/512) (339/256) (565/256)))) (.leaf false (.grouped (857/512) (795/512) (1087/512)))) (.leaf false (.grouped (913/512) (179/128) (579/256))))) (.leaf false (.firstMoment (199/128)))) (by decide +kernel)

theorem part3813 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, false), (3, true), (5, true)]) :=
  sound _ (.split 2 (.split 6 (.split 0 (.leaf false (.grouped (213/128) (609/512) (1043/512))) (.leaf false (.grouped (867/512) (609/512) (259/128)))) (.leaf false (.grouped (843/512) (401/256) (1081/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3814 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, true), (3, false), (5, false), (2, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.split 6 (.split 2 (.split 0 (.leaf false (.grouped (121/64) (323/256) (1051/512))) (.leaf false (.grouped (491/256) (323/256) (1045/512)))) (.leaf false (.grouped (975/512) (297/256) (1047/512)))) (.leaf false (.grouped (991/512) (769/512) (1083/512))))) (by decide +kernel)

theorem part3815 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, true), (3, false), (5, false), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (221/128))) (by decide +kernel)

theorem part3816 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, true), (3, false), (5, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (955/512) (727/512) (33/16))) (.leaf false (.grouped (485/256) (727/512) (1051/512)))) (.leaf false (.firstMoment (1539/1024)))) (by decide +kernel)

theorem part3817 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, true), (3, true), (5, false), (3, false)]) :=
  sound _ (.split 2 (.split 4 (.leaf false (.firstMoment (3/2))) (.split 2 (.split 0 (.leaf false (.grouped (219/128) (745/512) (1105/512))) (.leaf false (.grouped (445/256) (713/512) (1069/512)))) (.leaf false (.grouped (915/512) (173/128) (1109/512))))) (.leaf false (.firstMoment (1615/1024)))) (by decide +kernel)

theorem part3818 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, true), (3, true), (5, false), (3, true), (2, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.split 2 (.split 6 (.split 0 (.leaf false (.grouped (123/64) (347/256) (1139/512))) (.leaf false (.grouped (919/512) (339/256) (1117/512)))) (.leaf false (.grouped (815/512) (795/512) (269/128)))) (.split 0 (.leaf false (.grouped (113/64) (173/128) (1129/512))) (.leaf false (.grouped (887/512) (165/128) (1091/512)))))) (by decide +kernel)

theorem part3819 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, true), (3, true), (5, false), (3, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1585/1024))) (by decide +kernel)

theorem part3820 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, false), (0, true), (3, true), (5, true)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.grouped (929/512) (721/512) (67/32))) (.leaf false (.grouped (825/512) (369/256) (505/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3821 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, true), (5, true), (6, false), (0, false), (3, false)]) :=
  sound _ (.split 5 (.split 2 (.split 0 (.leaf false (.grouped (925/512) (267/256) (509/256))) (.leaf false (.grouped (235/128) (267/256) (1011/512)))) (.leaf false (.exclude 5))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3822 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, true), (5, true), (6, false), (0, false), (3, true)]) :=
  sound _ (.split 5 (.split 2 (.split 4 (.leaf false (.firstMoment (3/2))) (.split 2 (.split 0 (.leaf false (.grouped (935/512) (157/128) (1059/512))) (.leaf false (.grouped (951/512) (157/128) (1053/512)))) (.leaf false (.grouped (991/512) (615/512) (1073/512))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3823 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, true), (5, true), (6, false), (0, true), (3, false)]) :=
  sound _ (.split 2 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (481/256) (327/256) (1005/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3824 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, true), (5, true), (6, false), (0, true), (3, true)]) :=
  sound _ (.split 2 (.split 5 (.split 1 (.leaf false (.grouped (969/512) (161/128) (1083/512))) (.split 2 (.leaf false (.grouped (985/512) (77/64) (1059/512))) (.leaf false (.grouped (953/512) (489/512) (1071/512))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3825 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, true), (5, true), (6, true), (3, false)]) :=
  sound _ (.split 2 (.split 5 (.split 0 (.split 0 (.leaf false (.grouped (925/512) (367/256) (127/64))) (.leaf false (.grouped (235/128) (367/256) (1011/512)))) (.leaf false (.grouped (493/256) (371/256) (1065/512)))) (.leaf false (.grouped (947/512) (697/512) (1007/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3826 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, false), (1, true), (5, true), (6, true), (3, true)]) :=
  sound _ (.split 2 (.split 5 (.split 0 (.split 4 (.leaf false (.grouped (891/512) (383/256) (1063/512))) (.split 0 (.leaf false (.grouped (903/512) (391/256) (1051/512))) (.leaf false (.grouped (887/512) (383/256) (1045/512))))) (.split 0 (.leaf false (.grouped (441/256) (383/256) (519/256))) (.leaf false (.grouped (897/512) (367/256) (1033/512))))) (.leaf false (.grouped (437/256) (697/512) (65/32)))) (.split 3 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (411/256))))) (by decide +kernel)

theorem part3827 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, false), (4, false), (5, false), (1, true), (3, false), (6, false), (2, false), (0, false), (6, false), (1, true), (2, true), (6, false), (4, false)]) :=
  sound _ (.split 6 (.split 5 (.split 6 (.split 5 (.split 5 (.split 5 (.split 0 (.split 2 (.split 4 (.split 3 (.split 2 (.split 0 (.leaf false (.secondMoment (507/256))) (.leaf false (.secondMoment (505/256)))) (.leaf false (.secondMoment (253/128)))) (.leaf false (.secondMoment (507/256)))) (.split 3 (.split 0 (.leaf false (.secondMoment (495/256))) (.leaf false (.secondMoment (493/256)))) (.leaf false (.secondMoment (247/128))))) (.leaf false (.secondMoment (501/256)))) (.split 2 (.split 4 (.split 3 (.split 2 (.split 0 (.leaf false (.secondMoment (503/256))) (.leaf false (.secondMoment (501/256)))) (.leaf false (.secondMoment (501/256)))) (.leaf false (.secondMoment (497/256)))) (.split 3 (.split 0 (.leaf false (.secondMoment (123/64))) (.leaf false (.secondMoment (245/128)))) (.leaf false (.secondMoment (489/256))))) (.leaf false (.secondMoment (497/256))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3828 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, false), (4, false), (5, false), (1, true), (3, false), (6, false), (2, false), (0, false), (6, false), (1, true), (2, true), (6, false), (4, true), (3, false)]) :=
  sound _ (.split 5 (.split 6 (.split 5 (.split 5 (.split 6 (.split 5 (.split 4 (.split 0 (.split 0 (.leaf false (.secondMoment (119/64))) (.leaf false (.secondMoment (237/128)))) (.leaf false (.secondMoment (59/32)))) (.leaf false (.secondMoment (467/256)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3829 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, false), (4, false), (5, false), (1, true), (3, false), (6, false), (2, false), (0, false), (6, false), (1, true), (2, true), (6, false), (4, true), (3, true)]) :=
  sound _ (.split 5 (.split 5 (.split 5 (.split 4 (.split 0 (.split 0 (.leaf false (.secondMoment (471/256))) (.leaf false (.secondMoment (469/256)))) (.leaf false (.secondMoment (117/64)))) (.leaf false (.secondMoment (465/256)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3830 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, false), (4, false), (5, false), (1, true), (3, false), (6, false), (2, false), (0, false), (6, false), (1, true), (2, true), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3831 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, false), (4, false), (5, false), (1, true), (3, false), (6, false), (2, false), (0, false), (6, true), (2, false), (1, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3832 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, false), (4, false), (5, false), (1, true), (3, false), (6, false), (2, false), (0, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3833 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, false), (4, false), (5, false), (1, true), (3, false), (6, false), (2, true), (6, false), (6, false)]) :=
  sound _ (.split 6 (.split 5 (.split 2 (.split 5 (.split 5 (.split 0 (.split 4 (.split 0 (.leaf false (.secondMoment (499/256))) (.leaf false (.secondMoment (31/16)))) (.leaf false (.secondMoment (61/32)))) (.split 4 (.leaf false (.secondMoment (491/256))) (.leaf false (.secondMoment (481/256))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.secondMoment (501/256)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3834 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, false), (4, false), (5, false), (1, true), (3, false), (6, false), (2, true), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3835 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, false), (4, false), (5, false), (1, true), (3, false), (6, false), (2, true), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3836 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, false), (4, false), (5, false), (1, true), (3, false), (6, true), (2, false), (2, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3837 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, false), (4, false), (5, false), (1, true), (3, false), (6, true), (2, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3838 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, false), (4, false), (5, false), (1, true), (3, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3839 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, false), (4, false), (1, false), (0, false), (3, false), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (59/32) (711/512) (511/256))) (.split 2 (.split 0 (.leaf false (.grouped (121/64) (373/256) (1093/512))) (.leaf false (.grouped (951/512) (357/256) (1087/512)))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part3840 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, false), (4, false), (1, false), (0, false), (3, false), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (125/64) (743/512) (271/128))) (.split 2 (.split 0 (.leaf false (.grouped (31/16) (373/256) (273/128))) (.leaf false (.grouped (15/8) (357/256) (1087/512)))) (.leaf false (.exclude 5)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
