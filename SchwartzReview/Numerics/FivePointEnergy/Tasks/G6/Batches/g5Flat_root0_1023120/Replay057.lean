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

theorem part4018 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, false), (1, true), (3, true), (4, false), (2, false), (4, true), (5, false), (6, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4019 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, false), (1, true), (3, true), (4, false), (2, false), (4, true), (5, true), (6, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4020 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, false), (1, true), (3, true), (4, false), (2, false), (4, true), (5, true), (6, true), (1, false)]) :=
  sound _ (.split 2 (.split 0 (.split 3 (.split 0 (.leaf false (.secondMoment (207/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (775/512) (3/2) (1101/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4021 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, false), (1, true), (3, true), (4, false), (2, false), (4, true), (5, true), (6, true), (1, true)]) :=
  sound _ (.split 0 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4022 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, false), (1, true), (3, true), (4, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (197/128))) (by decide +kernel)

theorem part4023 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, false), (1, true), (3, true), (4, true), (5, false)]) :=
  sound _ (.split 6 (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 6 (.leaf false (.firstMoment (3/2))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part4024 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, false), (1, true), (3, true), (4, true), (5, true), (6, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4025 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, false), (1, true), (3, true), (4, true), (5, true), (6, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4026 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, false), (1, true), (3, true), (4, true), (5, true), (6, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4027 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, false), (1, true), (3, true), (4, true), (5, true), (6, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4028 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, true), (5, false), (4, false), (6, false)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4029 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, true), (5, false), (4, false), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4030 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4031 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, true), (5, true), (6, false), (5, false)]) :=
  sound _ (.split 4 (.split 3 (.split 4 (.split 3 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4032 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, true), (5, true), (6, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4033 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, true), (4, true), (5, true), (6, true)]) :=
  sound _ (.split 3 (.split 4 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4034 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, false), (5, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (255/128) (883/512) (129/64))) (by decide +kernel)

theorem part4035 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, false), (5, false), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (441/256) (915/512) (1027/512))) (by decide +kernel)

theorem part4036 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, false), (5, false), (3, true), (4, true), (6, false)]) :=
  sound _ (.leaf false (.grouped (451/256) (53/32) (503/256))) (by decide +kernel)

theorem part4037 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, false), (5, false), (3, true), (4, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (451/256) (249/128) (1017/512))) (by decide +kernel)

theorem part4038 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (461/256) (899/512) (1037/512))) (by decide +kernel)

theorem part4039 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, false), (3, false), (6, false), (6, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (1031/512) (201/128) (259/128))) (by decide +kernel)

theorem part4040 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, false), (3, false), (6, false), (6, false), (4, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (511/256) (99/64) (1017/512))) (.leaf false (.grouped (269/128) (99/64) (1015/512)))) (by decide +kernel)

theorem part4041 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, false), (3, false), (6, false), (6, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (127/64) (777/512) (1047/512))) (by decide +kernel)

theorem part4042 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, false), (3, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (251/128) (393/256) (1059/512))) (by decide +kernel)

theorem part4043 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, false), (3, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (255/128) (447/256) (1073/512))) (by decide +kernel)

theorem part4044 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, false), (3, true), (6, false), (6, false), (2, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (441/256) (13/8) (975/512))) (by decide +kernel)

theorem part4045 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, false), (3, true), (6, false), (6, false), (2, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (231/128) (13/8) (507/256))) (.leaf false (.grouped (473/256) (13/8) (237/128)))) (by decide +kernel)

theorem part4046 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, false), (3, true), (6, false), (6, false), (2, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (441/256) (49/32) (61/32))) (by decide +kernel)

theorem part4047 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, false), (3, true), (6, false), (6, false), (2, true), (4, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (231/128) (209/128) (955/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4048 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, false), (3, true), (6, false), (6, false), (2, true), (4, true), (5, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (229/128) (853/512) (971/512))) (by decide +kernel)

theorem part4049 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, false), (3, true), (6, false), (6, false), (2, true), (4, true), (5, true), (4, true)]) :=
  sound _ (.leaf false (.grouped (231/128) (789/512) (127/64))) (by decide +kernel)

theorem part4050 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, false), (3, true), (6, false), (6, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (441/256) (441/256) (65/32))) (by decide +kernel)

theorem part4051 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, false), (3, true), (6, false), (6, true), (4, true), (5, false)]) :=
  sound _ (.leaf false (.grouped (443/256) (841/512) (493/256))) (by decide +kernel)

theorem part4052 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, false), (3, true), (6, false), (6, true), (4, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (231/128) (823/512) (519/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4053 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, false), (3, true), (6, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (441/256) (463/256) (517/256))) (by decide +kernel)

theorem part4054 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, false), (3, true), (6, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (223/128) (463/256) (1027/512))) (.leaf false (.grouped (473/256) (463/256) (1029/512)))) (by decide +kernel)

theorem part4055 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, true), (6, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.secondMoment (49/32))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4056 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true), (5, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (461/256) (927/512) (1061/512))) (by decide +kernel)

theorem part4057 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (255/128) (865/512) (509/256))) (by decide +kernel)

theorem part4058 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, false), (1, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4059 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, false), (1, true), (4, true), (6, false), (5, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (129/64) (385/256) (1037/512))) (by decide +kernel)

theorem part4060 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, false), (1, true), (4, true), (6, false), (5, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (129/64) (49/32) (1005/512))) (by decide +kernel)

theorem part4061 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, false), (1, true), (4, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (129/64) (793/512) (1009/512))) (by decide +kernel)

theorem part4062 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, false), (1, true), (4, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (129/64) (407/256) (2/1))) (by decide +kernel)

theorem part4063 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, true), (1, false), (2, false), (5, false)]) :=
  sound _ (.leaf false (.grouped (915/512) (27/16) (1005/512))) (by decide +kernel)

theorem part4064 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, true), (1, false), (2, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (915/512) (113/64) (479/256))) (by decide +kernel)

theorem part4065 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, true), (1, false), (2, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4066 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, true), (1, false), (2, true), (4, true)]) :=
  sound _ (.leaf false (.grouped (467/256) (425/256) (129/64))) (by decide +kernel)

theorem part4067 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, true), (1, true), (4, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (473/256) (429/256) (961/512))) (by decide +kernel)

theorem part4068 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, true), (1, true), (4, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (871/512) (807/512) (61/32))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4069 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, true), (1, true), (4, true), (5, false), (6, false), (5, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (905/512) (199/128) (517/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4070 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, true), (1, true), (4, true), (5, false), (6, false), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4071 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, true), (1, true), (4, true), (5, false), (6, false), (5, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (905/512) (405/256) (1041/512))) (.leaf false (.grouped (29/16) (373/256) (487/256)))) (by decide +kernel)

theorem part4072 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, true), (1, true), (4, true), (5, false), (6, false), (5, true), (4, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (945/512) (773/512) (511/256))) (.leaf false (.grouped (121/64) (773/512) (1017/512)))) (by decide +kernel)

theorem part4073 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, true), (1, true), (4, true), (5, false), (6, false), (5, true), (4, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (231/128) (787/512) (1023/512))) (by decide +kernel)

theorem part4074 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, true), (1, true), (4, true), (5, false), (6, true), (5, false)]) :=
  sound _ (.leaf false (.grouped (451/256) (205/128) (1015/512))) (by decide +kernel)

theorem part4075 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, true), (1, true), (4, true), (5, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (451/256) (829/512) (513/256))) (by decide +kernel)

theorem part4076 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, true), (1, true), (4, true), (5, true), (6, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (231/128) (793/512) (1021/512))) (by decide +kernel)

theorem part4077 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, true), (1, true), (4, true), (5, true), (6, false), (0, true)]) :=
  sound _ (.leaf false (.secondMoment (403/256))) (by decide +kernel)

theorem part4078 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (3, true), (1, true), (4, true), (5, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (467/256) (859/512) (483/256))) (by decide +kernel)

theorem part4079 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, true), (3, false), (2, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4080 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, true), (3, false), (2, false), (1, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4081 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, true), (3, false), (2, false), (1, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1049/512) (833/512) (523/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4082 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, true), (3, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4083 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, true), (3, false), (2, true), (1, true)]) :=
  sound _ (.leaf false (.grouped (523/256) (765/512) (1027/512))) (by decide +kernel)

theorem part4084 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, true), (3, true), (2, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4085 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, true), (3, true), (2, false), (1, true), (5, false), (6, false), (6, false)]) :=
  sound _ (.leaf false (.grouped (925/512) (201/128) (125/64))) (by decide +kernel)

theorem part4086 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, true), (3, true), (2, false), (1, true), (5, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (925/512) (409/256) (127/64))) (by decide +kernel)

theorem part4087 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, true), (3, true), (2, false), (1, true), (5, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (957/512) (463/256) (1021/512))) (by decide +kernel)

theorem part4088 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, true), (3, true), (2, false), (1, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4089 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, true), (3, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (957/512) (865/512) (997/512))) (by decide +kernel)

theorem part4090 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, true), (3, true), (2, true), (1, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4091 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, true), (3, true), (2, true), (1, true), (4, true), (5, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (959/512) (101/64) (253/128))) (by decide +kernel)

theorem part4092 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, true), (3, true), (2, true), (1, true), (4, true), (5, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (989/512) (101/64) (1001/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4093 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, false), (0, true), (3, true), (2, true), (1, true), (4, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (945/512) (49/32) (501/256))) (by decide +kernel)

theorem part4094 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, false), (3, false), (4, false), (2, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4095 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, false), (3, false), (4, false), (2, false), (1, true), (6, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (137/64) (777/512) (1001/512))) (.leaf false (.grouped (1151/512) (777/512) (935/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4096 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, false), (3, false), (4, false), (2, false), (1, true), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4097 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, false), (3, false), (4, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4098 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, false), (3, false), (4, false), (2, true), (1, true), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (141/64) (93/64) (499/256))) (.leaf false (.grouped (1151/512) (93/64) (233/128)))) (by decide +kernel)

theorem part4099 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, false), (3, false), (4, false), (2, true), (1, true), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4100 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, false), (3, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4101 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, false), (3, true), (4, false), (2, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1055/512) (883/512) (525/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4102 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, false), (3, true), (4, false), (2, false), (1, true), (6, false)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (1055/512) (387/256) (499/256))) (.split 0 (.leaf false (.grouped (269/128) (757/512) (1001/512))) (.leaf false (.grouped (1099/512) (757/512) (935/512))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4103 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, false), (3, true), (4, false), (2, false), (1, true), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4104 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, false), (3, true), (4, false), (2, true), (0, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4105 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, false), (3, true), (4, false), (2, true), (0, false), (5, true), (6, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (1039/512) (357/256) (519/256)))) (by decide +kernel)

theorem part4106 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, false), (3, true), (4, false), (2, true), (0, false), (5, true), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4107 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, false), (3, true), (4, false), (2, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4108 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, false), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4109 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, true), (0, false), (6, false), (6, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4110 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, true), (0, false), (6, false), (6, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4111 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, true), (0, false), (6, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4112 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, false), (5, true), (0, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4113 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, true), (5, false), (4, false), (6, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4114 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, true), (5, false), (4, false), (6, false), (5, true), (0, false)]) :=
  sound _ (.split 6 (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4115 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, true), (5, false), (4, false), (6, false), (5, true), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4116 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, true), (5, false), (4, false), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4117 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4118 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, true), (5, true), (6, false), (0, false), (5, false), (6, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4119 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, true), (5, true), (6, false), (0, false), (5, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4120 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, true), (5, true), (6, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4121 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, true), (5, true), (6, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4122 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, false), (3, true), (5, true), (6, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4123 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, false), (4, true), (4, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4124 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, false), (1, false), (5, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (13/8) (915/512) (1005/512))) (by decide +kernel)

theorem part4125 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, false), (1, false), (5, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (861/512) (883/512) (1025/512))) (.leaf false (.grouped (213/128) (915/512) (995/512)))) (by decide +kernel)

theorem part4126 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, false), (1, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (419/256) (955/512) (1001/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4127 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, false), (1, true), (5, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.grouped (49/32) (841/512) (1011/512))) (by decide +kernel)

theorem part4128 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, false), (1, true), (5, false), (4, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (13/8) (463/256) (949/512))) (by decide +kernel)

theorem part4129 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, false), (1, true), (5, false), (4, true), (6, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (401/256) (841/512) (509/256))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4130 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, false), (1, true), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (861/512) (463/256) (63/32))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4131 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, false), (1, true), (5, true), (6, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.secondMoment (203/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4132 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, false), (1, true), (5, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (817/512) (959/512) (475/256))) (by decide +kernel)

theorem part4133 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, true), (1, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (27/16) (865/512) (999/512))) (by decide +kernel)

theorem part4134 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, true), (1, false), (4, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (845/512) (211/128) (515/256))) (.leaf false (.grouped (213/128) (211/128) (935/512)))) (by decide +kernel)

theorem part4135 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, true), (1, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (109/64) (221/128) (1001/512))) (by decide +kernel)

theorem part4136 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, true), (1, true), (5, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (23/16) (105/64) (513/256))) (by decide +kernel)

theorem part4137 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, true), (1, true), (5, false), (4, true), (6, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (401/256) (805/512) (965/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4138 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, true), (1, true), (5, false), (4, true), (6, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4139 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, true), (1, true), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (893/512) (445/256) (253/128))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4140 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, true), (1, true), (5, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (403/256) (793/512) (965/512))) (.leaf false (.secondMoment (413/256)))) (by decide +kernel)

theorem part4141 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (2, true), (1, true), (5, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (881/512) (923/512) (479/256))) (by decide +kernel)

theorem part4142 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (2, false), (1, false)]) :=
  sound _ (.leaf false (.secondMoment (201/128))) (by decide +kernel)

theorem part4143 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (2, false), (1, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (425/256) (211/128) (931/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4144 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (2, false), (1, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4145 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (859/512) (865/512) (977/512))) (by decide +kernel)

theorem part4146 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (2, true), (1, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (1595/1024))) (by decide +kernel)

theorem part4147 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (2, true), (1, true), (4, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.grouped (873/512) (101/64) (467/256))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (441/256) (53/32) (997/512)))) (by decide +kernel)

theorem part4148 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, false), (1, false), (0, false), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (207/128) (915/512) (243/128))) (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4149 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, false), (1, false), (0, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (421/256) (923/512) (505/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4150 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, false), (1, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4151 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, false), (1, true), (0, false), (5, false), (4, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (769/512) (865/512) (985/512))) (.leaf false (.secondMoment (241/128)))) (by decide +kernel)

theorem part4152 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, false), (1, true), (0, false), (5, false), (4, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part4153 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, false), (1, true), (0, false), (5, false), (4, true)]) :=
  sound _ (.split 6 (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4154 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, false), (1, true), (0, false), (5, true), (6, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.grouped (389/256) (811/512) (223/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4155 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, false), (1, true), (0, false), (5, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (821/512) (927/512) (465/256))) (by decide +kernel)

theorem part4156 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, false), (1, true), (0, true), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (423/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4157 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, false), (1, true), (0, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (847/512) (213/128) (915/512))) (by decide +kernel)

theorem part4158 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, true), (0, false), (1, false), (4, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (207/128) (885/512) (121/64))) (by decide +kernel)

theorem part4159 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, true), (0, false), (1, false), (4, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (199/128) (441/256) (973/512))) (by decide +kernel)

theorem part4160 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, true), (0, false), (1, false), (4, true), (5, false)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
