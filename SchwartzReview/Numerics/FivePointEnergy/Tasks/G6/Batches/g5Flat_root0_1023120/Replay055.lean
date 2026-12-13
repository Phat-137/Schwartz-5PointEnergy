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

theorem part3881 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, true), (5, true), (5, false), (4, true)]) :=
  sound _ (.split 3 (.split 6 (.split 0 (.leaf false (.secondMoment (197/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3882 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, true), (5, true), (5, true), (6, false), (1, false)]) :=
  sound _ (.split 2 (.split 2 (.split 1 (.split 0 (.leaf false (.grouped (983/512) (371/256) (1071/512))) (.leaf false (.grouped (909/512) (311/256) (265/128)))) (.split 2 (.split 4 (.split 0 (.leaf false (.grouped (925/512) (625/512) (545/256))) (.leaf false (.grouped (891/512) (625/512) (539/256)))) (.leaf false (.grouped (963/512) (737/512) (519/256)))) (.leaf false (.exclude 5)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3883 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, true), (5, true), (5, true), (6, false), (1, true)]) :=
  sound _ (.split 2 (.split 2 (.split 2 (.split 2 (.split 4 (.split 0 (.leaf false (.grouped (957/512) (743/512) (509/256))) (.leaf false (.grouped (955/512) (687/512) (511/256)))) (.leaf false (.grouped (947/512) (735/512) (125/64)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3884 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, true), (5, true), (5, true), (6, true), (1, false)]) :=
  sound _ (.split 2 (.split 2 (.split 4 (.split 0 (.leaf false (.grouped (941/512) (795/512) (1071/512))) (.leaf false (.grouped (891/512) (683/512) (531/256)))) (.leaf false (.secondMoment (13/8)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3885 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, true), (5, true), (5, true), (6, true), (1, true)]) :=
  sound _ (.split 2 (.split 2 (.split 4 (.split 0 (.leaf false (.grouped (925/512) (387/256) (1011/512))) (.leaf false (.grouped (955/512) (379/256) (1049/512)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3886 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, false), (0, false), (5, false), (2, false), (3, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (1561/1024))) (.leaf false (.secondMoment (409/256)))) (by decide +kernel)

theorem part3887 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, false), (0, false), (5, false), (2, false), (3, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3888 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, false), (0, false), (5, false), (2, false), (3, true), (6, true)]) :=
  sound _ (.split 5 (.split 5 (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (407/256)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3889 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, false), (0, false), (5, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (797/512))) (by decide +kernel)

theorem part3890 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3891 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, false), (0, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3892 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, false), (0, true), (5, false), (6, true), (2, false), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (231/128) (313/256) (963/512))) (.leaf false (.secondMoment (205/128)))) (by decide +kernel)

theorem part3893 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, false), (0, true), (5, false), (6, true), (2, false), (3, true)]) :=
  sound _ (.split 5 (.split 5 (.split 4 (.split 0 (.leaf false (.secondMoment (405/256))) (.leaf false (.secondMoment (101/64)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (387/256))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3894 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, false), (0, true), (5, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (797/512))) (by decide +kernel)

theorem part3895 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, false), (0, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3896 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, true), (0, false), (5, false), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (773/512))) (.leaf false (.secondMoment (203/128)))) (by decide +kernel)

theorem part3897 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, true), (0, false), (5, false), (6, true), (2, false), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (955/512) (313/256) (1019/512))) (.leaf false (.secondMoment (51/32)))) (by decide +kernel)

theorem part3898 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, true), (0, false), (5, false), (6, true), (2, false), (3, true)]) :=
  sound _ (.split 5 (.split 5 (.split 4 (.split 0 (.leaf false (.secondMoment (201/128))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.secondMoment (193/128))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3899 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, true), (0, false), (5, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1587/1024))) (by decide +kernel)

theorem part3900 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, true), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3901 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, true), (0, true), (6, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (395/256)))) (by decide +kernel)

theorem part3902 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, true), (0, true), (6, true), (5, false), (3, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3903 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, true), (0, true), (6, true), (5, false), (3, true)]) :=
  sound _ (.split 2 (.split 5 (.split 5 (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (1587/1024)))) (by decide +kernel)

theorem part3904 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, false), (0, true), (0, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3905 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, true), (0, false), (6, false), (3, false)]) :=
  sound _ (.split 2 (.split 2 (.split 0 (.leaf false (.grouped (893/512) (23/16) (483/256))) (.leaf false (.grouped (227/128) (23/16) (15/8)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3906 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, true), (0, false), (6, false), (3, true)]) :=
  sound _ (.split 5 (.split 0 (.split 5 (.split 4 (.split 2 (.split 2 (.leaf false (.grouped (915/512) (715/512) (999/512))) (.leaf false (.grouped (939/512) (671/512) (987/512)))) (.leaf false (.firstMoment (1579/1024)))) (.split 4 (.split 2 (.split 2 (.leaf false (.grouped (917/512) (715/512) (31/16))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.split 5 (.split 4 (.split 2 (.split 2 (.leaf false (.grouped (931/512) (715/512) (1025/512))) (.leaf false (.grouped (939/512) (663/512) (247/128)))) (.leaf false (.firstMoment (785/512)))) (.split 4 (.split 2 (.split 2 (.leaf false (.grouped (933/512) (731/512) (501/256))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3907 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, true), (0, false), (6, true), (3, false)]) :=
  sound _ (.split 2 (.split 2 (.split 0 (.leaf false (.grouped (925/512) (765/512) (481/256))) (.leaf false (.grouped (235/128) (765/512) (957/512)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3908 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, true), (0, false), (6, true), (3, true)]) :=
  sound _ (.split 5 (.split 2 (.split 5 (.split 1 (.split 2 (.leaf false (.grouped (923/512) (787/512) (257/128))) (.leaf false (.grouped (931/512) (743/512) (251/128)))) (.split 4 (.leaf false (.grouped (907/512) (757/512) (1001/512))) (.split 0 (.leaf false (.grouped (919/512) (749/512) (1013/512))) (.leaf false (.grouped (919/512) (733/512) (1023/512)))))) (.leaf false (.grouped (875/512) (379/256) (971/512)))) (.split 4 (.leaf false (.secondMoment (409/256))) (.leaf false (.exclude 5)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3909 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, true), (0, true), (6, false), (3, false)]) :=
  sound _ (.split 5 (.split 2 (.split 2 (.split 0 (.leaf false (.grouped (923/512) (689/512) (955/512))) (.leaf false (.grouped (469/256) (689/512) (949/512)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3910 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, true), (0, true), (6, false), (3, true)]) :=
  sound _ (.split 5 (.split 4 (.split 2 (.split 1 (.leaf false (.grouped (929/512) (719/512) (129/64))) (.split 0 (.leaf false (.grouped (465/256) (349/256) (251/128))) (.leaf false (.grouped (29/16) (337/256) (499/256))))) (.leaf false (.firstMoment (97/64)))) (.split 2 (.split 2 (.split 1 (.leaf false (.grouped (941/512) (695/512) (1061/512))) (.split 0 (.leaf false (.grouped (467/256) (675/512) (127/64))) (.leaf false (.grouped (241/128) (707/512) (521/256))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3911 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, true), (0, true), (6, true), (2, false)]) :=
  sound _ (.split 5 (.split 5 (.split 3 (.split 0 (.leaf false (.grouped (907/512) (191/128) (951/512))) (.leaf false (.grouped (469/256) (187/128) (473/256)))) (.split 1 (.split 0 (.leaf false (.grouped (441/256) (723/512) (31/16))) (.leaf false (.grouped (897/512) (659/512) (1051/512)))) (.split 0 (.leaf false (.grouped (453/256) (749/512) (499/256))) (.leaf false (.grouped (937/512) (757/512) (129/64)))))) (.leaf false (.grouped (7/4) (371/256) (487/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3912 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, true), (6, true), (0, true), (6, true), (2, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.secondMoment (417/256))) (.leaf false (.firstMoment (1577/1024)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3913 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, false), (3, false), (0, false), (5, false), (2, false)]) :=
  sound _ (.split 6 (.split 2 (.leaf false (.grouped (487/256) (307/256) (533/256))) (.leaf false (.grouped (479/256) (297/256) (515/256)))) (.leaf false (.grouped (503/256) (769/512) (267/128)))) (by decide +kernel)

theorem part3914 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, false), (3, false), (0, false), (5, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1671/1024))) (by decide +kernel)

theorem part3915 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, false), (3, false), (0, false), (5, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (123/64) (727/512) (1047/512))) (.leaf false (.grouped (997/512) (727/512) (521/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3916 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, false), (3, false), (0, true), (5, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (497/256) (687/512) (133/64))) (.leaf false (.grouped (991/512) (687/512) (1029/512)))) (.leaf false (.firstMoment (1665/1024)))) (by decide +kernel)

theorem part3917 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, false), (3, false), (0, true), (5, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (985/512) (727/512) (1033/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3918 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, false), (3, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3919 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, false), (3, true), (4, true), (2, false), (5, false), (0, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (109/64) (719/512) (1095/512))) (.leaf false (.grouped (443/256) (719/512) (529/256)))) (by decide +kernel)

theorem part3920 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, false), (3, true), (4, true), (2, false), (5, false), (0, false), (3, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (869/512) (745/512) (69/32))) (.leaf false (.grouped (425/256) (713/512) (267/128)))) (.leaf false (.grouped (875/512) (173/128) (555/256)))) (by decide +kernel)

theorem part3921 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, false), (3, true), (4, true), (2, false), (5, false), (0, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (893/512) (713/512) (263/128))) (.leaf false (.grouped (453/256) (713/512) (1049/512)))) (.leaf false (.grouped (899/512) (165/128) (1055/512)))) (by decide +kernel)

theorem part3922 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, false), (3, true), (4, true), (2, false), (5, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (433/256) (727/512) (1097/512))) (.leaf false (.grouped (55/32) (727/512) (1061/512)))) (.leaf false (.grouped (867/512) (695/512) (1083/512)))) (by decide +kernel)

theorem part3923 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, false), (3, true), (4, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (445/256))) (.leaf false (.firstMoment (1665/1024)))) (by decide +kernel)

theorem part3924 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, false), (2, false), (5, false), (0, false), (2, false), (6, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (123/64) (303/256) (131/64))) (.leaf false (.grouped (997/512) (303/256) (521/256)))) (by decide +kernel)

theorem part3925 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, false), (2, false), (5, false), (0, false), (2, false), (6, false), (1, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (485/256) (291/256) (1067/512))) (.split 6 (.split 0 (.split 0 (.leaf false (.grouped (1025/512) (577/512) (1079/512))) (.leaf false (.grouped (125/64) (545/512) (261/128)))) (.leaf false (.grouped (505/256) (545/512) (1037/512)))) (.leaf false (.grouped (1003/512) (623/512) (523/256))))) (by decide +kernel)

theorem part3926 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, false), (2, false), (5, false), (0, false), (2, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (123/64) (371/256) (1051/512))) (.leaf false (.grouped (997/512) (371/256) (1047/512)))) (by decide +kernel)

theorem part3927 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, false), (2, false), (5, false), (0, false), (2, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (485/256) (599/512) (1063/512))) (by decide +kernel)

theorem part3928 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, false), (2, false), (5, false), (0, false), (2, true), (4, true)]) :=
  sound _ (.split 6 (.split 0 (.split 1 (.leaf false (.grouped (249/128) (273/256) (131/64))) (.leaf false (.grouped (257/128) (551/512) (541/256)))) (.leaf false (.grouped (513/256) (549/512) (1071/512)))) (.leaf false (.grouped (1003/512) (681/512) (527/256)))) (by decide +kernel)

theorem part3929 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, false), (2, false), (5, false), (0, true), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (1001/512) (673/512) (533/256))) (.leaf false (.grouped (985/512) (645/512) (257/128)))) (by decide +kernel)

theorem part3930 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, false), (2, false), (5, false), (0, true), (1, true), (6, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (249/128) (69/64) (527/256))) (.split 2 (.split 0 (.leaf false (.grouped (991/512) (291/256) (1033/512))) (.leaf false (.grouped (259/128) (291/256) (257/128)))) (.leaf false (.grouped (997/512) (519/512) (1029/512))))) (by decide +kernel)

theorem part3931 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, false), (2, false), (5, false), (0, true), (1, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (505/256) (701/512) (261/128))) (.leaf false (.grouped (1023/512) (701/512) (65/32)))) (by decide +kernel)

theorem part3932 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, false), (2, false), (5, true), (6, false)]) :=
  sound _ (.split 5 (.split 0 (.split 0 (.leaf false (.grouped (123/64) (299/256) (1055/512))) (.leaf false (.grouped (997/512) (299/256) (1049/512)))) (.leaf false (.grouped (985/512) (299/256) (519/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3933 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, false), (2, false), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (495/256) (373/256) (33/16))) (.leaf false (.grouped (1017/512) (373/256) (985/512)))) (by decide +kernel)

theorem part3934 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, false), (2, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (413/256))) (by decide +kernel)

theorem part3935 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, false), (2, true), (4, true)]) :=
  sound _ (.split 5 (.split 6 (.split 6 (.leaf false (.secondMoment (63/32))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3936 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, true), (2, false), (4, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.split 3 (.split 2 (.split 5 (.split 0 (.leaf false (.grouped (433/256) (165/128) (1099/512))) (.leaf false (.grouped (957/512) (149/128) (513/256)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (1555/1024)))) (.split 1 (.leaf false (.secondMoment (433/256))) (.split 3 (.split 0 (.leaf false (.secondMoment (109/64))) (.leaf false (.firstMoment (807/512)))) (.leaf false (.secondMoment (443/256))))))) (by decide +kernel)

theorem part3937 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, true), (2, false), (4, true), (5, false), (4, false), (0, false)]) :=
  sound _ (.split 2 (.split 6 (.split 1 (.leaf false (.grouped (967/512) (319/256) (561/256))) (.split 3 (.leaf false (.grouped (989/512) (291/256) (1091/512))) (.leaf false (.grouped (949/512) (291/256) (557/256))))) (.leaf false (.grouped (855/512) (371/256) (1087/512)))) (.split 3 (.leaf false (.grouped (941/512) (647/512) (563/256))) (.leaf false (.grouped (997/512) (647/512) (573/256))))) (by decide +kernel)

theorem part3938 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, true), (2, false), (4, true), (5, false), (4, false), (0, true)]) :=
  sound _ (.split 6 (.split 2 (.split 0 (.leaf false (.grouped (987/512) (321/256) (1117/512))) (.leaf false (.grouped (951/512) (297/256) (135/64)))) (.leaf false (.grouped (977/512) (533/512) (1091/512)))) (.leaf false (.grouped (881/512) (713/512) (1079/512)))) (by decide +kernel)

theorem part3939 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, true), (2, false), (4, true), (5, false), (4, true), (6, false), (6, false), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (449/256))) (.leaf false (.secondMoment (55/32)))) (by decide +kernel)

theorem part3940 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, true), (2, false), (4, true), (5, false), (4, true), (6, false), (6, false), (5, true), (0, false)]) :=
  sound _ (.split 2 (.split 3 (.split 0 (.leaf false (.grouped (493/256) (561/512) (1081/512))) (.leaf false (.grouped (117/64) (561/512) (537/256)))) (.leaf false (.grouped (993/512) (561/512) (1097/512)))) (.leaf false (.grouped (1071/512) (133/128) (1129/512)))) (by decide +kernel)

theorem part3941 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, true), (2, false), (4, true), (5, false), (4, true), (6, false), (6, false), (5, true), (0, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (979/512) (561/512) (1075/512))) (.leaf false (.grouped (29/16) (497/512) (1005/512)))) (.leaf false (.grouped (985/512) (125/128) (271/128)))) (by decide +kernel)

theorem part3942 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, true), (2, false), (4, true), (5, false), (4, true), (6, false), (6, true), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3943 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, true), (2, false), (4, true), (5, false), (4, true), (6, false), (6, true), (5, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (1007/512) (695/512) (543/256))) (.leaf false (.grouped (921/512) (575/512) (253/128)))) (.split 0 (.leaf false (.grouped (959/512) (257/256) (519/256))) (.leaf false (.secondMoment (111/64))))) (by decide +kernel)

theorem part3944 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, true), (2, false), (4, true), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.grouped (111/64) (179/128) (1087/512))) (.leaf false (.grouped (451/256) (179/128) (1019/512)))) (.leaf false (.grouped (921/512) (179/128) (1009/512))))) (by decide +kernel)

theorem part3945 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, true), (2, false), (4, true), (5, true), (6, false)]) :=
  sound _ (.split 5 (.split 0 (.split 2 (.leaf false (.grouped (961/512) (171/128) (1045/512))) (.leaf false (.grouped (937/512) (503/512) (1045/512)))) (.split 0 (.leaf false (.grouped (925/512) (315/256) (1021/512))) (.leaf false (.grouped (453/256) (267/256) (1015/512))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3946 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, true), (2, false), (4, true), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (873/512) (373/256) (1021/512))) (.leaf false (.grouped (899/512) (341/256) (1013/512)))) (by decide +kernel)

theorem part3947 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, true), (2, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (779/512))) (by decide +kernel)

theorem part3948 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, false), (1, true), (3, true), (2, true), (4, true)]) :=
  sound _ (.split 5 (.split 5 (.split 3 (.leaf false (.secondMoment (7/4))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3949 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, false), (0, false), (4, false)]) :=
  sound _ (.split 2 (.split 1 (.leaf false (.grouped (485/256) (711/512) (1071/512))) (.split 0 (.leaf false (.grouped (963/512) (695/512) (1079/512))) (.leaf false (.grouped (977/512) (695/512) (537/256))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3950 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, false), (0, false), (4, true), (1, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (249/128) (711/512) (1063/512))) (.leaf false (.grouped (505/256) (711/512) (1059/512)))) (.leaf false (.exclude 5))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
