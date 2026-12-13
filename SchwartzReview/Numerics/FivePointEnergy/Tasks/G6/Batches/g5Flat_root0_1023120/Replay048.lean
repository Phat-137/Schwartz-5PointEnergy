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

theorem part3135 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, true), (6, false), (5, false), (1, false), (2, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (481/256) (103/64) (497/256))) (.split 1 (.leaf false (.grouped (889/512) (407/256) (253/128))) (.leaf false (.grouped (841/512) (387/256) (991/512))))) (by decide +kernel)

theorem part3136 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, true), (6, false), (5, false), (1, true), (3, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (481/256) (103/64) (117/64))) (by decide +kernel)

theorem part3137 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, true), (6, false), (5, false), (1, true), (3, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (923/512) (201/128) (945/512))) (.leaf false (.grouped (469/256) (201/128) (941/512)))) (by decide +kernel)

theorem part3138 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, true), (6, false), (5, false), (1, true), (3, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (441/256) (111/64) (955/512))) (.leaf false (.grouped (865/512) (111/64) (953/512)))) (by decide +kernel)

theorem part3139 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, true), (6, false), (5, false), (1, true), (3, true), (2, true)]) :=
  sound _ (.split 5 (.split 6 (.split 0 (.leaf false (.grouped (425/256) (749/512) (119/64))) (.leaf false (.grouped (865/512) (717/512) (245/128)))) (.split 0 (.leaf false (.grouped (425/256) (751/512) (491/256))) (.leaf false (.grouped (833/512) (751/512) (489/256))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3140 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3141 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, true), (6, true), (5, false), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (53/32) (445/256) (955/512))) (by decide +kernel)

theorem part3142 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, true), (6, true), (5, false), (1, false), (2, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (481/256) (107/64) (499/256))) (.split 0 (.leaf false (.grouped (409/256) (99/64) (1007/512))) (.leaf false (.grouped (833/512) (107/64) (1005/512))))) (by decide +kernel)

theorem part3143 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, true), (6, true), (5, false), (1, true), (2, false), (3, false)]) :=
  sound _ (.leaf false (.secondMoment (425/256))) (by decide +kernel)

theorem part3144 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, true), (6, true), (5, false), (1, true), (2, false), (3, true)]) :=
  sound _ (.leaf false (.grouped (857/512) (905/512) (965/512))) (by decide +kernel)

theorem part3145 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, true), (6, true), (5, false), (1, true), (2, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (457/256) (201/128) (945/512))) (by decide +kernel)

theorem part3146 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, true), (6, true), (5, false), (1, true), (2, true), (3, true)]) :=
  sound _ (.split 1 (.split 0 (.leaf false (.grouped (409/256) (745/512) (971/512))) (.leaf false (.grouped (833/512) (809/512) (129/64)))) (.leaf false (.grouped (817/512) (763/512) (957/512)))) (by decide +kernel)

theorem part3147 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3148 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, false), (2, false), (6, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (491/256) (411/256) (131/64))) (by decide +kernel)

theorem part3149 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, false), (2, false), (6, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (971/512) (411/256) (257/128))) (.leaf false (.grouped (1029/512) (379/256) (1023/512)))) (by decide +kernel)

theorem part3150 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, false), (2, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (495/256) (799/512) (1041/512))) (.leaf false (.grouped (1017/512) (799/512) (259/128)))) (by decide +kernel)

theorem part3151 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, false), (2, true), (0, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (485/256) (45/32) (993/512))) (by decide +kernel)

theorem part3152 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, false), (2, true), (0, false), (4, true), (6, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (991/512) (763/512) (65/32))) (by decide +kernel)

theorem part3153 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, false), (2, true), (0, false), (4, true), (6, false), (4, true)]) :=
  sound _ (.leaf false (.grouped (993/512) (795/512) (1037/512))) (by decide +kernel)

theorem part3154 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, false), (2, true), (0, false), (4, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (1003/512) (201/128) (1035/512))) (by decide +kernel)

theorem part3155 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, false), (2, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (985/512) (49/32) (2/1))) (by decide +kernel)

theorem part3156 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, false), (4, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (255/128) (799/512) (261/128))) (by decide +kernel)

theorem part3157 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, false), (4, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (469/256) (735/512) (251/128))) (.leaf false (.grouped (257/128) (735/512) (997/512)))) (by decide +kernel)

theorem part3158 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, false), (4, true), (3, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (999/512) (767/512) (515/256))) (.leaf false (.grouped (1045/512) (735/512) (513/256)))) (.leaf false (.grouped (133/64) (735/512) (1019/512)))) (by decide +kernel)

theorem part3159 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, false), (4, true), (3, true)]) :=
  sound _ (.split 0 (.split 4 (.leaf false (.grouped (481/256) (783/512) (517/256))) (.leaf false (.grouped (943/512) (783/512) (125/64)))) (.leaf false (.grouped (971/512) (799/512) (1029/512)))) (by decide +kernel)

theorem part3160 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, true), (0, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (963/512) (367/256) (1063/512))) (.leaf false (.grouped (977/512) (367/256) (1059/512)))) (by decide +kernel)

theorem part3161 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, true), (0, false), (4, true), (4, false), (3, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (255/128) (367/256) (1039/512))) (by decide +kernel)

theorem part3162 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, true), (0, false), (4, true), (4, false), (3, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (1033/512) (367/256) (1035/512))) (by decide +kernel)

theorem part3163 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, true), (0, false), (4, true), (4, false), (3, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (949/512) (367/256) (531/256))) (.leaf false (.grouped (963/512) (335/256) (497/256)))) (by decide +kernel)

theorem part3164 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, true), (0, false), (4, true), (4, false), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (481/256) (367/256) (1053/512))) (.leaf false (.grouped (975/512) (367/256) (985/512)))) (by decide +kernel)

theorem part3165 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, true), (0, false), (4, true), (4, true), (3, false), (3, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (129/64) (45/32) (127/64))) (.split 0 (.leaf false (.grouped (529/256) (719/512) (1019/512))) (.leaf false (.grouped (1071/512) (655/512) (475/256))))) (by decide +kernel)

theorem part3166 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, true), (0, false), (4, true), (4, true), (3, false), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (441/256))) (.split 0 (.leaf false (.grouped (515/256) (23/16) (1029/512))) (.leaf false (.grouped (1043/512) (23/16) (961/512))))) (by decide +kernel)

theorem part3167 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, true), (0, false), (4, true), (4, true), (3, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (977/512) (383/256) (505/256))) (.leaf false (.grouped (495/256) (367/256) (487/256)))) (.leaf false (.grouped (121/64) (383/256) (481/256)))) (by decide +kernel)

theorem part3168 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, true), (0, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (249/128) (367/256) (525/256))) (by decide +kernel)

theorem part3169 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, true), (0, true), (4, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (1053/512) (367/256) (513/256))) (by decide +kernel)

theorem part3170 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, true), (0, true), (4, true), (3, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1069/512) (367/256) (1013/512))) (.leaf false (.grouped (541/256) (367/256) (945/512)))) (by decide +kernel)

theorem part3171 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, true), (0, true), (4, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (247/128) (367/256) (521/256))) (by decide +kernel)

theorem part3172 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, false), (2, true), (0, true), (4, true), (3, true), (4, true)]) :=
  sound _ (.leaf false (.grouped (985/512) (383/256) (1021/512))) (by decide +kernel)

theorem part3173 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, true), (2, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (483/256) (105/64) (1055/512))) (by decide +kernel)

theorem part3174 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, true), (2, false), (4, true)]) :=
  sound _ (.split 0 (.split 0 (.split 0 (.leaf false (.grouped (961/512) (101/64) (261/128))) (.leaf false (.grouped (121/64) (97/64) (1043/512)))) (.leaf false (.grouped (489/256) (101/64) (1039/512)))) (.leaf false (.grouped (981/512) (101/64) (133/64)))) (by decide +kernel)

theorem part3175 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, true), (2, true), (0, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (485/256) (775/512) (531/256))) (by decide +kernel)

theorem part3176 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, true), (2, true), (0, false), (4, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (513/256) (775/512) (521/256))) (by decide +kernel)

theorem part3177 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, true), (2, true), (0, false), (4, true), (3, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1011/512) (775/512) (1031/512))) (.leaf false (.grouped (33/16) (775/512) (257/128)))) (by decide +kernel)

theorem part3178 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, true), (2, true), (0, false), (4, true), (3, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (955/512) (775/512) (997/512))) (.leaf false (.grouped (969/512) (711/512) (993/512)))) (by decide +kernel)

theorem part3179 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, true), (2, true), (0, false), (4, true), (3, true), (4, true)]) :=
  sound _ (.leaf false (.grouped (975/512) (791/512) (503/256))) (by decide +kernel)

theorem part3180 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, true), (2, true), (0, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (249/128) (775/512) (991/512))) (by decide +kernel)

theorem part3181 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, true), (2, true), (0, true), (4, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (129/64) (775/512) (1023/512))) (by decide +kernel)

theorem part3182 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, false), (1, true), (6, true), (2, true), (0, true), (4, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (249/128) (775/512) (65/32))) (.leaf false (.grouped (1009/512) (775/512) (1037/512)))) (by decide +kernel)

theorem part3183 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, false), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (495/256) (105/64) (1039/512))) (by decide +kernel)

theorem part3184 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, false), (1, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (495/256) (391/256) (259/128))) (by decide +kernel)

theorem part3185 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, false), (1, true), (5, false), (2, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (485/256) (745/512) (125/64))) (by decide +kernel)

theorem part3186 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, false), (1, true), (5, false), (2, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (241/128) (809/512) (1041/512))) (.leaf false (.grouped (505/256) (809/512) (1037/512)))) (by decide +kernel)

theorem part3187 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, false), (1, true), (5, false), (2, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (485/256) (745/512) (1063/512))) (by decide +kernel)

theorem part3188 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, false), (1, true), (5, false), (2, true), (4, true), (0, false), (6, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (1031/512) (735/512) (1031/512))) (by decide +kernel)

theorem part3189 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, false), (1, true), (5, false), (2, true), (4, true), (0, false), (6, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (483/256) (735/512) (1049/512))) (.leaf false (.grouped (973/512) (735/512) (1047/512)))) (by decide +kernel)

theorem part3190 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, false), (1, true), (5, false), (2, true), (4, true), (0, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (993/512) (755/512) (261/128))) (.leaf false (.grouped (125/64) (755/512) (521/256)))) (by decide +kernel)

theorem part3191 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, false), (1, true), (5, false), (2, true), (4, true), (0, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (1045/512) (745/512) (1027/512))) (by decide +kernel)

theorem part3192 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, false), (1, true), (5, false), (2, true), (4, true), (0, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (245/128) (745/512) (1045/512))) (.leaf false (.grouped (987/512) (745/512) (1043/512)))) (by decide +kernel)

theorem part3193 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, false), (1, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (119/64) (197/128) (245/128))) (.leaf false (.grouped (965/512) (197/128) (61/32)))) (by decide +kernel)

theorem part3194 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (495/256) (815/512) (983/512))) (by decide +kernel)

theorem part3195 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (495/256) (821/512) (1045/512))) (by decide +kernel)

theorem part3196 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, true), (1, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (963/512) (821/512) (1005/512))) (.leaf false (.grouped (977/512) (821/512) (1001/512)))) (by decide +kernel)

theorem part3197 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, true), (1, true), (4, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (241/128) (99/64) (1047/512))) (.leaf false (.grouped (489/256) (99/64) (1045/512)))) (by decide +kernel)

theorem part3198 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, true), (1, true), (4, true), (2, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (985/512) (99/64) (33/16))) (.leaf false (.grouped (499/256) (99/64) (247/128)))) (by decide +kernel)

theorem part3199 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, true), (1, true), (4, true), (2, true), (4, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (1017/512) (91/64) (129/64))) (by decide +kernel)

theorem part3200 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, false), (6, true), (1, true), (4, true), (2, true), (4, true), (3, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (959/512) (777/512) (523/256))) (.split 0 (.leaf false (.grouped (123/64) (97/64) (525/256))) (.leaf false (.grouped (499/256) (89/64) (491/256))))) (by decide +kernel)

theorem part3201 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, true), (6, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (985/512) (101/64) (1029/512))) (by decide +kernel)

theorem part3202 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, true), (6, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (969/512) (817/512) (1033/512))) (by decide +kernel)

theorem part3203 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, true), (6, false), (1, true), (2, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (249/128) (47/32) (989/512))) (by decide +kernel)

theorem part3204 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, true), (6, false), (1, true), (2, true), (4, true), (5, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (991/512) (745/512) (515/256))) (by decide +kernel)

theorem part3205 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, true), (6, false), (1, true), (2, true), (4, true), (5, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (251/128) (745/512) (513/256))) (by decide +kernel)

theorem part3206 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, true), (6, false), (1, true), (2, true), (4, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (997/512) (759/512) (1029/512))) (by decide +kernel)

theorem part3207 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, true), (6, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (985/512) (783/512) (519/256))) (by decide +kernel)

theorem part3208 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, true), (6, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (985/512) (99/64) (521/256))) (by decide +kernel)

theorem part3209 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, false), (1, false), (5, true), (0, true), (6, true), (1, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (985/512) (101/64) (519/256))) (by decide +kernel)

theorem part3210 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, false), (5, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (491/256) (721/512) (1045/512))) (by decide +kernel)

theorem part3211 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, false), (5, false), (4, true), (6, false), (0, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (519/256) (701/512) (1019/512))) (by decide +kernel)

theorem part3212 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, false), (5, false), (4, true), (6, false), (0, false), (3, true)]) :=
  sound _ (.leaf false (.grouped (61/32) (701/512) (1035/512))) (by decide +kernel)

theorem part3213 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, false), (5, false), (4, true), (6, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (997/512) (701/512) (127/64))) (by decide +kernel)

theorem part3214 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, false), (5, false), (4, true), (6, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (1003/512) (371/256) (517/256))) (by decide +kernel)

theorem part3215 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, false), (5, false), (4, true), (6, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (1029/512) (371/256) (1027/512))) (by decide +kernel)

theorem part3216 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, false), (5, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (479/256) (353/256) (259/128))) (by decide +kernel)

theorem part3217 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, false), (5, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (1017/512) (369/256) (1029/512))) (by decide +kernel)

theorem part3218 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, false), (0, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (485/256) (171/128) (1059/512))) (by decide +kernel)

theorem part3219 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, false), (0, false), (4, true), (1, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (519/256) (691/512) (511/256))) (by decide +kernel)

theorem part3220 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, false), (0, false), (4, true), (1, false), (3, true)]) :=
  sound _ (.leaf false (.grouped (61/32) (691/512) (1039/512))) (by decide +kernel)

theorem part3221 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, false), (0, false), (4, true), (1, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (513/256) (169/128) (1035/512))) (by decide +kernel)

theorem part3222 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, false), (0, false), (4, true), (1, true), (3, false), (4, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (129/64) (177/128) (1013/512))) (by decide +kernel)

theorem part3223 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, false), (0, false), (4, true), (1, true), (3, false), (4, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (251/128) (181/128) (511/256))) (by decide +kernel)

theorem part3224 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, false), (0, false), (4, true), (1, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (481/256) (169/128) (1055/512))) (by decide +kernel)

theorem part3225 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, false), (0, false), (4, true), (1, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (123/64) (169/128) (65/32))) (.leaf false (.grouped (499/256) (169/128) (971/512)))) (by decide +kernel)

theorem part3226 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, false), (0, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (249/128) (171/128) (525/256))) (by decide +kernel)

theorem part3227 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, false), (0, true), (4, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (1029/512) (691/512) (255/128))) (by decide +kernel)

theorem part3228 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, false), (0, true), (4, true), (1, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (129/64) (169/128) (253/128))) (by decide +kernel)

theorem part3229 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, false), (0, true), (4, true), (1, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (971/512) (169/128) (1031/512))) (by decide +kernel)

theorem part3230 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, true), (0, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (485/256) (81/64) (265/128))) (by decide +kernel)

theorem part3231 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, true), (0, false), (4, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (1003/512) (689/512) (515/256))) (by decide +kernel)

theorem part3232 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, true), (0, false), (4, true), (1, true), (6, false), (2, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (503/256) (639/512) (511/256))) (by decide +kernel)

theorem part3233 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, true), (0, false), (4, true), (1, true), (6, false), (2, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (485/256) (639/512) (1049/512))) (.leaf false (.grouped (983/512) (639/512) (1043/512)))) (by decide +kernel)

theorem part3234 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, true), (0, false), (4, true), (1, true), (6, false), (2, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (503/256) (621/512) (511/256))) (by decide +kernel)

theorem part3235 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, true), (0, false), (4, true), (1, true), (6, false), (2, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (127/64) (653/512) (261/128))) (by decide +kernel)

theorem part3236 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, true), (0, false), (4, true), (1, true), (6, true), (2, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (991/512) (659/512) (1049/512))) (by decide +kernel)

theorem part3237 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, true), (0, false), (4, true), (1, true), (6, true), (2, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1011/512) (659/512) (259/128))) (.leaf false (.grouped (2/1) (659/512) (515/256)))) (by decide +kernel)

theorem part3238 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, true), (0, false), (4, true), (1, true), (6, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (1003/512) (641/512) (1037/512))) (by decide +kernel)

theorem part3239 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, true), (0, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (1017/512) (657/512) (513/256))) (by decide +kernel)

theorem part3240 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, false), (2, true), (0, true), (1, true)]) :=
  sound _ (.leaf false (.grouped (985/512) (5/4) (513/256))) (by decide +kernel)

theorem part3241 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, true), (2, false), (0, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (485/256) (725/512) (1063/512))) (by decide +kernel)

theorem part3242 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, true), (2, false), (0, false), (4, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (991/512) (725/512) (131/64))) (by decide +kernel)

theorem part3243 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, true), (2, false), (0, false), (4, true), (4, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (1017/512) (725/512) (1025/512))) (by decide +kernel)

theorem part3244 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, true), (2, false), (0, false), (4, true), (4, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (991/512) (725/512) (65/32))) (by decide +kernel)

theorem part3245 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, true), (2, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (985/512) (725/512) (129/64))) (by decide +kernel)

theorem part3246 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, true), (2, true), (0, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (485/256) (689/512) (1001/512))) (by decide +kernel)

theorem part3247 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, true), (2, true), (0, false), (4, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (513/256) (689/512) (1041/512))) (by decide +kernel)

theorem part3248 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, true), (2, true), (0, false), (4, true), (3, false), (4, true)]) :=
  sound _ (.leaf false (.grouped (1017/512) (689/512) (2/1))) (by decide +kernel)

theorem part3249 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, true), (2, true), (0, false), (4, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (485/256) (689/512) (1053/512))) (.leaf false (.grouped (983/512) (689/512) (131/64)))) (by decide +kernel)

theorem part3250 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, false), (6, true), (2, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (985/512) (689/512) (129/64))) (by decide +kernel)

theorem part3251 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, true), (0, false), (6, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (485/256) (683/512) (531/256))) (by decide +kernel)

theorem part3252 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, true), (0, false), (6, false), (4, true), (2, false), (5, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (1003/512) (351/256) (519/256))) (by decide +kernel)

theorem part3253 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, true), (0, false), (6, false), (4, true), (2, false), (5, false), (1, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (249/128) (687/512) (1043/512))) (by decide +kernel)

theorem part3254 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, true), (0, false), (6, false), (4, true), (2, false), (5, false), (1, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (505/256) (687/512) (519/256))) (by decide +kernel)

theorem part3255 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, true), (0, false), (6, false), (4, true), (2, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (1003/512) (177/128) (1039/512))) (by decide +kernel)

theorem part3256 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, true), (0, false), (6, false), (4, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (1003/512) (675/512) (519/256))) (by decide +kernel)

theorem part3257 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, true), (0, false), (6, false), (4, true), (2, true), (1, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (519/256) (329/256) (257/128))) (by decide +kernel)

theorem part3258 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, true), (0, false), (6, false), (4, true), (2, true), (1, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (61/32) (329/256) (1049/512))) (by decide +kernel)

theorem part3259 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, true), (0, false), (6, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (1007/512) (329/256) (31/16))) (by decide +kernel)

theorem part3260 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, true), (0, false), (6, true), (3, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1031/512) (361/256) (1037/512))) (.leaf false (.grouped (1045/512) (361/256) (129/64)))) (by decide +kernel)

theorem part3261 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, true), (0, false), (6, true), (3, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (957/512) (345/256) (529/256))) (by decide +kernel)

theorem part3262 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, true), (0, false), (6, true), (3, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (971/512) (361/256) (527/256))) (by decide +kernel)

theorem part3263 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, true), (0, true), (6, false), (2, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (249/128) (319/256) (495/256))) (by decide +kernel)

theorem part3264 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, true), (0, true), (6, false), (2, false), (4, true)]) :=
  sound _ (.leaf false (.grouped (981/512) (359/256) (2/1))) (by decide +kernel)

theorem part3265 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, true), (0, true), (6, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (985/512) (333/256) (515/256))) (by decide +kernel)

theorem part3266 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, false), (1, true), (5, true), (0, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (985/512) (361/256) (259/128))) (by decide +kernel)

theorem part3267 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, false), (0, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (123/64) (335/256) (519/256))) (by decide +kernel)

theorem part3268 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, false), (0, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (997/512) (335/256) (1033/512))) (by decide +kernel)

theorem part3269 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (985/512) (335/256) (1021/512))) (by decide +kernel)

theorem part3270 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, false), (0, false), (5, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (123/64) (39/32) (261/128))) (by decide +kernel)

theorem part3271 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, false), (0, false), (5, false), (1, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (125/64) (577/512) (1045/512))) (by decide +kernel)

theorem part3272 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, false), (0, false), (5, false), (1, true), (1, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (963/512) (67/64) (503/256))) (by decide +kernel)

theorem part3273 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, false), (0, false), (5, false), (1, true), (1, true), (4, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (1007/512) (79/64) (1045/512))) (by decide +kernel)

theorem part3274 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, false), (0, false), (5, false), (1, true), (1, true), (4, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (499/256) (79/64) (17/8))) (.leaf false (.grouped (973/512) (75/64) (1053/512)))) (by decide +kernel)

theorem part3275 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, false), (0, false), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (123/64) (641/512) (1049/512))) (.leaf false (.grouped (31/16) (589/512) (1049/512)))) (by decide +kernel)

theorem part3276 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, false), (0, true), (5, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (997/512) (39/32) (519/256))) (by decide +kernel)

theorem part3277 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, false), (0, true), (5, false), (1, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (977/512) (135/128) (125/64))) (by decide +kernel)

theorem part3278 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, false), (0, true), (5, false), (1, true), (4, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (1013/512) (159/128) (1053/512))) (by decide +kernel)

theorem part3279 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, false), (0, true), (5, false), (1, true), (4, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (999/512) (159/128) (1077/512))) (by decide +kernel)

theorem part3280 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, false), (0, true), (5, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (997/512) (641/512) (1043/512))) (by decide +kernel)

theorem part3281 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, false), (0, true), (5, true), (1, true)]) :=
  sound _ (.leaf false (.grouped (997/512) (621/512) (1043/512))) (by decide +kernel)

theorem part3282 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, true), (5, false), (6, false), (2, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (1017/512) (311/256) (257/128))) (by decide +kernel)

theorem part3283 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, true), (5, false), (6, false), (2, false), (1, true)]) :=
  sound _ (.leaf false (.grouped (1017/512) (603/512) (257/128))) (by decide +kernel)

theorem part3284 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, true), (5, false), (6, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (1017/512) (577/512) (1027/512))) (by decide +kernel)

theorem part3285 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, true), (5, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (985/512) (603/512) (129/64))) (by decide +kernel)

theorem part3286 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, true), (5, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (489/256) (631/512) (1035/512))) (by decide +kernel)

theorem part3287 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, false), (2, true), (1, true), (0, true), (5, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (1023/512) (631/512) (1029/512))) (by decide +kernel)

theorem part3288 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (509/256) (145/128) (1035/512))) (by decide +kernel)

theorem part3289 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, false), (1, true), (0, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1045/512) (567/512) (265/128))) (.leaf false (.grouped (251/128) (535/512) (1057/512)))) (by decide +kernel)

theorem part3290 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, false), (1, true), (0, false), (3, true)]) :=
  sound _ (.leaf false (.grouped (1027/512) (535/512) (273/128))) (by decide +kernel)

theorem part3291 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, false), (1, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1005/512) (567/512) (1039/512))) (.leaf false (.grouped (245/128) (471/512) (1003/512)))) (by decide +kernel)

theorem part3292 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1033/512) (149/128) (1041/512))) (.leaf false (.grouped (499/256) (137/128) (525/256)))) (by decide +kernel)

theorem part3293 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, false), (4, true), (3, false), (2, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1043/512) (137/128) (2/1))) (.leaf false (.grouped (33/16) (137/128) (509/256)))) (by decide +kernel)

theorem part3294 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, false), (4, true), (3, false), (2, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (1017/512) (71/64) (2/1))) (by decide +kernel)

theorem part3295 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, false), (4, true), (3, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1043/512) (539/512) (1027/512))) (.leaf false (.grouped (33/16) (539/512) (255/128)))) (by decide +kernel)

theorem part3296 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, false), (4, true), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (983/512) (137/128) (987/512))) (.leaf false (.grouped (125/64) (121/128) (61/32)))) (by decide +kernel)

theorem part3297 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, false), (2, false), (6, false), (4, false), (5, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (131/64) (531/512) (523/256))) (.leaf false (.grouped (1023/512) (531/512) (1043/512)))) (.leaf false (.grouped (1033/512) (531/512) (259/128)))) (by decide +kernel)

theorem part3298 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, false), (2, false), (6, false), (4, false), (5, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (513/256) (539/512) (1041/512))) (by decide +kernel)

theorem part3299 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, false), (2, false), (6, false), (4, false), (5, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (263/128) (533/512) (523/256))) (.leaf false (.grouped (1033/512) (533/512) (1039/512)))) (by decide +kernel)

theorem part3300 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, false), (2, false), (6, false), (4, true), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (1027/512) (563/512) (497/256))) (.leaf false (.secondMoment (117/64)))) (by decide +kernel)

theorem part3301 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, false), (2, false), (6, false), (4, true), (5, true), (4, false)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.grouped (1037/512) (539/512) (1035/512))) (.leaf false (.grouped (1045/512) (533/512) (259/128)))) (.leaf false (.grouped (525/256) (67/64) (1027/512)))) (by decide +kernel)

theorem part3302 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, false), (2, false), (6, false), (4, true), (5, true), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (2/1) (539/512) (1021/512))) (.split 0 (.leaf false (.grouped (525/256) (533/512) (1027/512))) (.leaf false (.secondMoment (257/128))))) (by decide +kernel)

theorem part3303 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, false), (2, false), (6, true), (4, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (255/128) (69/64) (1047/512))) (.leaf false (.grouped (1033/512) (61/64) (977/512)))) (by decide +kernel)

theorem part3304 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, false), (2, false), (6, true), (4, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (255/128) (139/128) (1049/512))) (.leaf false (.grouped (1033/512) (139/128) (1043/512)))) (by decide +kernel)

theorem part3305 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, false), (2, false), (6, true), (4, true), (5, false)]) :=
  sound _ (.leaf false (.grouped (1017/512) (73/64) (497/256))) (by decide +kernel)

theorem part3306 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, false), (2, false), (6, true), (4, true), (5, true)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.grouped (1043/512) (559/512) (1035/512))) (.leaf false (.grouped (1043/512) (553/512) (259/128)))) (.leaf false (.grouped (33/16) (139/128) (1027/512)))) (by decide +kernel)

theorem part3307 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, false), (2, true), (4, false), (5, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (131/64) (521/512) (131/64))) (.leaf false (.grouped (1023/512) (521/512) (261/128)))) (.leaf false (.grouped (1033/512) (521/512) (519/256)))) (by decide +kernel)

theorem part3308 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, false), (2, true), (4, false), (5, true), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (131/64) (263/256) (525/256))) (.leaf false (.grouped (1023/512) (263/256) (523/256)))) (by decide +kernel)

theorem part3309 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, false), (2, true), (4, false), (5, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (1033/512) (263/256) (65/32))) (by decide +kernel)

theorem part3310 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (6, false), (2, true), (1, true), (2, true), (5, false), (2, true), (1, false), (6, false), (0, false), (4, true), (1, true), (3, false), (2, true), (4, true), (6, false), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (483/256))) (.split 0 (.split 0 (.leaf false (.grouped (1049/512) (129/128) (519/256))) (.leaf false (.grouped (65/32) (129/128) (517/256)))) (.leaf false (.grouped (525/256) (129/128) (257/128))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
