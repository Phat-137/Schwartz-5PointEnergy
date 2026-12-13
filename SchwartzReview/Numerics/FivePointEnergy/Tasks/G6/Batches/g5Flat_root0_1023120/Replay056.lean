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

theorem part3951 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, false), (0, false), (4, true), (1, true), (5, false)]) :=
  sound _ (.split 2 (.split 4 (.split 0 (.leaf false (.grouped (985/512) (689/512) (1077/512))) (.leaf false (.grouped (499/256) (689/512) (63/32)))) (.leaf false (.grouped (1017/512) (689/512) (531/256)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3952 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, false), (0, false), (4, true), (1, true), (5, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (249/128) (333/256) (1073/512))) (.leaf false (.grouped (505/256) (349/256) (267/128)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3953 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, false), (0, true), (4, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (249/128) (703/512) (531/256))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3954 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, false), (0, true), (4, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (991/512) (85/64) (1051/512))) (.leaf false (.grouped (259/128) (85/64) (1047/512)))) (by decide +kernel)

theorem part3955 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, false), (0, true), (4, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (997/512) (663/512) (1053/512))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3956 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, true), (4, false), (2, false), (0, false), (4, false)]) :=
  sound _ (.split 2 (.split 6 (.split 2 (.split 0 (.split 3 (.leaf false (.grouped (963/512) (91/64) (1007/512))) (.leaf false (.grouped (239/128) (89/64) (1035/512)))) (.leaf false (.grouped (971/512) (85/64) (127/64)))) (.leaf false (.exclude 5))) (.leaf false (.grouped (241/128) (739/512) (1017/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3957 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, true), (4, false), (2, false), (0, false), (4, true)]) :=
  sound _ (.split 2 (.split 6 (.split 2 (.split 1 (.leaf false (.grouped (957/512) (681/512) (127/64))) (.split 5 (.split 0 (.leaf false (.grouped (483/256) (669/512) (2/1))) (.leaf false (.grouped (245/128) (605/512) (509/256)))) (.leaf false (.grouped (973/512) (727/512) (509/256))))) (.leaf false (.exclude 5))) (.leaf false (.grouped (973/512) (739/512) (509/256)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3958 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, true), (4, false), (2, false), (0, true), (4, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.grouped (487/256) (699/512) (257/128))) (.leaf false (.grouped (517/256) (683/512) (1055/512)))) (.leaf false (.grouped (957/512) (715/512) (263/128)))) (by decide +kernel)

theorem part3959 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, true), (4, false), (2, false), (0, true), (4, true)]) :=
  sound _ (.split 6 (.split 2 (.leaf false (.grouped (983/512) (327/256) (519/256))) (.leaf false (.exclude 5))) (.leaf false (.grouped (999/512) (45/32) (1009/512)))) (by decide +kernel)

theorem part3960 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, true), (4, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3961 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, true), (4, true), (0, false), (1, false), (5, false)]) :=
  sound _ (.split 2 (.split 2 (.split 4 (.split 3 (.leaf false (.grouped (513/256) (697/512) (1065/512))) (.leaf false (.grouped (481/256) (697/512) (1025/512)))) (.leaf false (.grouped (1001/512) (697/512) (259/128)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3962 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, true), (4, true), (0, false), (1, false), (5, true)]) :=
  sound _ (.split 2 (.split 2 (.split 6 (.split 0 (.leaf false (.grouped (241/128) (675/512) (507/256))) (.leaf false (.grouped (505/256) (675/512) (63/32)))) (.leaf false (.grouped (1003/512) (679/512) (1015/512)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3963 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, true), (4, true), (0, false), (1, true), (5, false)]) :=
  sound _ (.split 2 (.split 2 (.split 4 (.split 3 (.split 0 (.leaf false (.grouped (251/128) (177/128) (65/32))) (.leaf false (.grouped (1033/512) (173/128) (501/256)))) (.leaf false (.grouped (465/256) (173/128) (1029/512)))) (.leaf false (.grouped (985/512) (173/128) (1009/512)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3964 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, true), (4, true), (0, false), (1, true), (5, true)]) :=
  sound _ (.split 2 (.split 2 (.split 6 (.split 0 (.split 3 (.leaf false (.grouped (999/512) (701/512) (501/256))) (.leaf false (.grouped (485/256) (693/512) (1029/512)))) (.leaf false (.grouped (489/256) (701/512) (505/256)))) (.leaf false (.grouped (1003/512) (337/256) (1017/512)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3965 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, true), (4, true), (0, true), (1, false), (5, false)]) :=
  sound _ (.split 2 (.split 2 (.leaf false (.grouped (997/512) (665/512) (265/128))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3966 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, true), (4, true), (0, true), (1, false), (5, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (1023/512) (687/512) (1067/512))) (.leaf false (.grouped (259/128) (687/512) (531/256)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3967 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, true), (4, true), (0, true), (1, true), (5, false)]) :=
  sound _ (.split 2 (.split 3 (.split 0 (.leaf false (.grouped (501/256) (697/512) (507/256))) (.leaf false (.grouped (1039/512) (673/512) (1049/512)))) (.leaf false (.grouped (971/512) (705/512) (1011/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3968 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, false), (6, true), (1, true), (4, true), (0, true), (1, true), (5, true)]) :=
  sound _ (.split 2 (.split 2 (.split 3 (.leaf false (.grouped (129/64) (701/512) (1053/512))) (.leaf false (.grouped (971/512) (701/512) (507/256)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3969 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, true), (4, false), (6, false), (6, false)]) :=
  sound _ (.split 6 (.split 1 (.leaf false (.secondMoment (495/256))) (.split 0 (.leaf false (.secondMoment (491/256))) (.leaf false (.firstMoment (957/512))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3970 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, true), (4, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3971 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, true), (4, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3972 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, true), (4, true), (6, false)]) :=
  sound _ (.split 6 (.split 6 (.split 1 (.leaf false (.secondMoment (505/256))) (.split 4 (.leaf false (.secondMoment (31/16))) (.leaf false (.secondMoment (249/128))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3973 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, false), (2, true), (4, true), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3974 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, true), (6, false), (0, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3975 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, true), (6, false), (0, false), (6, true), (5, false)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.secondMoment (405/256))) (.leaf false (.firstMoment (1537/1024)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3976 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, true), (6, false), (0, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3977 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, true), (6, false), (0, true)]) :=
  sound _ (.split 5 (.split 2 (.split 2 (.split 5 (.split 6 (.leaf false (.secondMoment (205/128))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3978 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, true), (6, true), (6, false)]) :=
  sound _ (.split 2 (.split 2 (.split 0 (.split 0 (.leaf false (.grouped (119/64) (23/16) (59/32))) (.leaf false (.secondMoment (103/64)))) (.leaf false (.grouped (969/512) (23/16) (15/8)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3979 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, false), (5, true), (6, true), (6, true)]) :=
  sound _ (.split 2 (.split 2 (.split 0 (.leaf false (.grouped (495/256) (765/512) (941/512))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3980 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, true), (5, true), (6, false), (0, false), (6, false), (5, false)]) :=
  sound _ (.split 2 (.split 5 (.split 0 (.split 1 (.leaf false (.secondMoment (103/64))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (405/256)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (1597/1024)))) (by decide +kernel)

theorem part3981 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, true), (5, true), (6, false), (0, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3982 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, true), (5, true), (6, false), (0, false), (6, true), (5, false), (4, false)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3983 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, true), (5, true), (6, false), (0, false), (6, true), (5, false), (4, true)]) :=
  sound _ (.split 2 (.split 5 (.split 4 (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3984 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, true), (5, true), (6, false), (0, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3985 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, true), (5, true), (6, false), (0, true), (6, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (25/16))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3986 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, true), (5, true), (6, false), (0, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3987 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, true), (5, true), (6, false), (0, true), (6, true), (5, false)]) :=
  sound _ (.split 0 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3988 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, true), (5, true), (6, false), (0, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3989 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, true), (5, true), (6, true), (6, false), (0, false)]) :=
  sound _ (.split 5 (.split 5 (.split 4 (.split 2 (.split 2 (.leaf false (.grouped (917/512) (683/512) (1005/512))) (.leaf false (.grouped (957/512) (671/512) (251/128)))) (.leaf false (.firstMoment (385/256)))) (.split 4 (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3990 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, true), (5, true), (6, true), (6, false), (0, true)]) :=
  sound _ (.split 5 (.split 0 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3991 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, true), (1, true), (3, true), (5, true), (6, true), (6, true)]) :=
  sound _ (.split 5 (.split 2 (.split 0 (.split 1 (.leaf false (.grouped (917/512) (83/64) (521/256))) (.leaf false (.grouped (885/512) (353/256) (997/512)))) (.leaf false (.grouped (55/32) (721/512) (485/256)))) (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.exclude 5)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3992 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, false), (4, false), (6, false), (5, false)]) :=
  sound _ (.split 6 (.split 4 (.split 3 (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3993 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, false), (4, false), (6, false), (5, true), (0, false), (5, false), (6, false)]) :=
  sound _ (.split 4 (.split 3 (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3994 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, false), (4, false), (6, false), (5, true), (0, false), (5, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3995 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, false), (4, false), (6, false), (5, true), (0, false), (5, true), (0, false)]) :=
  sound _ (.split 4 (.split 6 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3996 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, false), (4, false), (6, false), (5, true), (0, false), (5, true), (0, true)]) :=
  sound _ (.split 6 (.split 3 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3997 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, false), (4, false), (6, false), (5, true), (0, true), (5, false)]) :=
  sound _ (.split 6 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3998 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, false), (4, false), (6, false), (5, true), (0, true), (5, true), (6, false)]) :=
  sound _ (.split 3 (.split 4 (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3999 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, false), (4, false), (6, false), (5, true), (0, true), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4000 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, false), (4, false), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4001 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 4 (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4002 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, true), (0, false), (6, false), (0, false), (6, false)]) :=
  sound _ (.split 5 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4003 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, true), (0, false), (6, false), (0, false), (6, true)]) :=
  sound _ (.split 5 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4004 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, true), (0, false), (6, false), (0, true), (6, false)]) :=
  sound _ (.split 5 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4005 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, true), (0, false), (6, false), (0, true), (6, true)]) :=
  sound _ (.split 5 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4006 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, true), (0, false), (6, true)]) :=
  sound _ (.split 5 (.split 5 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.split 6 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4007 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, true), (0, true), (6, false), (6, false), (5, false)]) :=
  sound _ (.split 4 (.split 0 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4008 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, true), (0, true), (6, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4009 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, true), (0, true), (6, false), (6, true)]) :=
  sound _ (.split 5 (.split 0 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4010 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, false), (3, true), (5, true), (0, true), (6, true)]) :=
  sound _ (.split 5 (.split 6 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4011 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, true), (5, false)]) :=
  sound _ (.split 3 (.split 3 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4012 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, true), (4, true), (5, true)]) :=
  sound _ (.split 4 (.split 3 (.split 5 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part4013 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, false), (1, true), (3, true), (4, false), (2, false), (4, false), (2, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4014 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, false), (1, true), (3, true), (4, false), (2, false), (4, false), (2, false), (6, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.secondMoment (207/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4015 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, false), (1, true), (3, true), (4, false), (2, false), (4, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (769/512))) (by decide +kernel)

theorem part4016 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, false), (1, true), (3, true), (4, false), (2, false), (4, true), (5, false), (6, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4017 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, false), (1, true), (3, true), (4, false), (2, false), (4, true), (5, false), (6, true), (4, false)]) :=
  sound _ (.split 2 (.split 2 (.split 6 (.leaf false (.firstMoment (3/2))) (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
