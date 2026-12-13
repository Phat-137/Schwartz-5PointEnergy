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

theorem part4161 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, true), (0, false), (1, false), (4, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (837/512) (221/128) (247/128))) (.leaf false (.grouped (215/128) (221/128) (231/128)))) (by decide +kernel)

theorem part4162 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, true), (0, false), (1, true), (5, false), (4, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (721/512) (111/64) (1015/512))) (by decide +kernel)

theorem part4163 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, true), (0, false), (1, true), (5, false), (4, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (775/512) (101/64) (949/512))) (by decide +kernel)

theorem part4164 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, true), (0, false), (1, true), (5, false), (4, true)]) :=
  sound _ (.split 6 (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.secondMoment (423/256))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4165 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, true), (0, false), (1, true), (5, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (389/256) (809/512) (987/512))) (.leaf false (.grouped (833/512) (793/512) (119/64)))) (by decide +kernel)

theorem part4166 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, true), (0, false), (1, true), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (405/256) (923/512) (949/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4167 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, true), (0, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (427/256) (865/512) (957/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4168 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, true), (0, true), (1, true), (4, false)]) :=
  sound _ (.leaf false (.secondMoment (443/256))) (by decide +kernel)

theorem part4169 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, false), (3, true), (2, true), (0, true), (1, true), (4, true)]) :=
  sound _ (.split 6 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (413/256) (423/256) (241/128)))) (by decide +kernel)

theorem part4170 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (6, false), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part4171 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (6, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4172 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part4173 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part4174 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, true), (4, false), (5, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part4175 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, true), (4, true), (6, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4176 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, true), (4, true), (6, false), (5, true)]) :=
  sound _ (.split 4 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4177 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, false), (3, true), (4, true), (6, true)]) :=
  sound _ (.split 4 (.leaf false (.exclude 5)) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4178 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4179 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, true), (5, true), (6, false)]) :=
  sound _ (.split 4 (.split 0 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4180 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, false), (3, true), (4, true), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4181 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, false), (0, false), (1, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4182 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, false), (0, false), (1, true), (3, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4183 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, false), (0, false), (1, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4184 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, false), (0, false), (1, true), (3, true), (4, true), (5, false)]) :=
  sound _ (.split 2 (.split 1 (.leaf false (.grouped (467/256) (787/512) (1011/512))) (.split 0 (.leaf false (.grouped (231/128) (47/32) (1029/512))) (.leaf false (.grouped (473/256) (47/32) (2/1))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4185 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, false), (0, false), (1, true), (3, true), (4, true), (5, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (231/128) (411/256) (1035/512))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4186 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, false), (0, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4187 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, false), (0, true), (1, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4188 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, false), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (775/512))) (by decide +kernel)

theorem part4189 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, false), (3, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.secondMoment (7/4))) (.leaf false (.firstMoment (855/512)))) (.leaf false (.firstMoment (1669/1024)))) (by decide +kernel)

theorem part4190 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, true), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4191 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, true), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (425/256))) (.leaf false (.secondMoment (213/128)))) (by decide +kernel)

theorem part4192 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (1, false), (2, false), (5, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (209/128))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part4193 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (1, false), (2, false), (5, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part4194 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (1, false), (2, false), (5, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part4195 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (1, false), (2, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (1737/1024))) (.split 4 (.leaf false (.secondMoment (229/128))) (.leaf false (.secondMoment (231/128))))) (by decide +kernel)

theorem part4196 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (1, true), (2, false), (5, false), (6, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (53/32))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part4197 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (1, true), (2, false), (5, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part4198 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (1, true), (2, false), (5, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part4199 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (1, true), (2, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (1649/1024))) (.split 1 (.leaf false (.firstMoment (1723/1024))) (.leaf false (.firstMoment (855/512))))) (by decide +kernel)

theorem part4200 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, true)]) :=
  sound _ (.leaf false (.secondMoment (427/256))) (by decide +kernel)

theorem part4201 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, false), (6, false), (3, false)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.secondMoment (419/256))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4202 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, false), (6, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4203 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, false), (6, true)]) :=
  sound _ (.split 4 (.split 3 (.split 3 (.leaf false (.secondMoment (201/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4204 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4205 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, false), (6, false), (5, false)]) :=
  sound _ (.split 3 (.split 1 (.leaf false (.grouped (811/512) (401/256) (507/256))) (.split 0 (.leaf false (.grouped (107/64) (785/512) (537/256))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4206 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4207 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, false), (6, true)]) :=
  sound _ (.split 5 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4208 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4209 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, false), (4, false)]) :=
  sound _ (.split 0 (.split 2 (.split 0 (.leaf false (.grouped (1067/512) (709/512) (1033/512))) (.leaf false (.grouped (545/256) (709/512) (999/512)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4210 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, false), (4, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (3/2)))) (by decide +kernel)

theorem part4211 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, true)]) :=
  sound _ (.split 4 (.split 0 (.split 6 (.split 3 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4212 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, true), (5, false), (3, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4213 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, true), (5, false), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4214 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, true), (5, true), (0, false), (6, false), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (505/256) (201/128) (259/128))) (.split 2 (.split 6 (.split 0 (.leaf false (.grouped (1041/512) (737/512) (999/512))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (509/256) (805/512) (1035/512)))) (.leaf false (.grouped (509/256) (747/512) (1027/512))))) (by decide +kernel)

theorem part4215 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, true), (5, true), (0, false), (6, false), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4216 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, true), (5, true), (0, false), (6, true)]) :=
  sound _ (.split 3 (.split 5 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4217 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, false), (2, true), (4, true), (5, true), (0, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4218 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, false), (5, true), (6, false), (0, false)]) :=
  sound _ (.split 5 (.split 5 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4219 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, false), (5, true), (6, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4220 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, false), (5, true), (6, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4221 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, false), (5, true), (6, true), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4222 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, false), (3, false), (6, false), (1, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (913/512) (807/512) (1027/512))) (.leaf false (.grouped (125/64) (743/512) (991/512)))) (by decide +kernel)

theorem part4223 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, false), (3, false), (6, false), (1, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (945/512) (677/512) (1065/512))) (.leaf false (.grouped (117/64) (613/512) (497/256)))) (by decide +kernel)

theorem part4224 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, false), (3, false), (6, false), (1, true), (2, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (913/512) (381/256) (63/32))) (.leaf false (.secondMoment (229/128)))) (by decide +kernel)

theorem part4225 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, false), (3, false), (6, false), (1, true), (2, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (913/512) (779/512) (253/128))) (.leaf false (.secondMoment (441/256)))) (by decide +kernel)

theorem part4226 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, false), (3, false), (6, false), (1, true), (2, true), (1, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (913/512) (607/512) (253/128))) (.leaf false (.grouped (125/64) (607/512) (251/128)))) (.leaf false (.grouped (245/128) (641/512) (521/256)))) (by decide +kernel)

theorem part4227 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, false), (3, false), (6, false), (1, true), (2, true), (1, true)]) :=
  sound _ (.split 0 (.split 2 (.split 0 (.leaf false (.grouped (939/512) (657/512) (511/256))) (.leaf false (.grouped (983/512) (593/512) (509/256)))) (.split 1 (.leaf false (.grouped (977/512) (257/256) (1027/512))) (.leaf false (.grouped (993/512) (621/512) (1031/512))))) (.leaf false (.grouped (117/64) (69/64) (505/256)))) (by decide +kernel)

theorem part4228 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, false), (3, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (231/128) (411/256) (991/512))) (by decide +kernel)

theorem part4229 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, false), (3, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (231/128) (189/128) (529/256))) (by decide +kernel)

theorem part4230 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, false), (3, false), (6, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (223/128) (789/512) (1003/512))) (by decide +kernel)

theorem part4231 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, false), (3, false), (6, true), (1, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (231/128) (709/512) (1041/512))) (.split 0 (.leaf false (.grouped (913/512) (727/512) (1025/512))) (.leaf false (.grouped (125/64) (631/512) (1017/512))))) (by decide +kernel)

theorem part4232 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, false), (3, true), (2, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (401/256) (813/512) (1029/512))) (.leaf false (.grouped (921/512) (781/512) (993/512)))) (by decide +kernel)

theorem part4233 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, false), (3, true), (2, false), (1, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.grouped (417/256) (387/256) (1019/512))) (.leaf false (.secondMoment (29/16)))) (.leaf false (.grouped (845/512) (789/512) (253/128)))) (by decide +kernel)

theorem part4234 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, false), (3, true), (2, true), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (885/512) (99/64) (1045/512))) (.leaf false (.grouped (941/512) (685/512) (535/256)))) (by decide +kernel)

theorem part4235 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, false), (3, true), (2, true), (1, true)]) :=
  sound _ (.split 1 (.split 2 (.leaf false (.grouped (925/512) (185/128) (1053/512))) (.leaf false (.grouped (941/512) (315/256) (1033/512)))) (.split 6 (.split 2 (.leaf false (.grouped (973/512) (657/512) (1039/512))) (.leaf false (.grouped (973/512) (1/1) (263/128)))) (.leaf false (.grouped (941/512) (695/512) (1043/512))))) (by decide +kernel)

theorem part4236 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (871/512) (865/512) (991/512))) (.leaf false (.grouped (479/256) (929/512) (495/256)))) (by decide +kernel)

theorem part4237 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (871/512) (799/512) (1063/512))) (.leaf false (.grouped (479/256) (799/512) (249/128)))) (by decide +kernel)

theorem part4238 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (425/256) (13/8) (501/256))) (by decide +kernel)

theorem part4239 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, false), (6, true), (1, true), (2, true)]) :=
  sound _ (.split 3 (.split 1 (.leaf false (.grouped (231/128) (47/32) (505/256))) (.leaf false (.grouped (231/128) (401/256) (255/128)))) (.leaf false (.grouped (853/512) (803/512) (1021/512)))) (by decide +kernel)

theorem part4240 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, false), (4, false), (6, false), (3, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4241 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, false), (4, false), (6, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4242 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, false), (4, false), (6, true)]) :=
  sound _ (.split 3 (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4243 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, false), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4244 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, true), (5, false), (6, false), (4, false), (0, false), (6, false), (3, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4245 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, true), (5, false), (6, false), (4, false), (0, false), (6, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4246 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, true), (5, false), (6, false), (4, false), (0, false), (6, true)]) :=
  sound _ (.split 3 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4247 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, true), (5, false), (6, false), (4, false), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4248 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, true), (5, false), (6, false), (4, true)]) :=
  sound _ (.split 3 (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4249 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, true), (5, false), (6, true), (4, false), (0, false)]) :=
  sound _ (.split 3 (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4250 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, true), (5, false), (6, true), (4, false), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4251 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, true), (5, false), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4252 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, true), (5, true), (6, false), (0, false), (4, false), (6, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4253 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, true), (5, true), (6, false), (0, false), (4, false), (6, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4254 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, true), (5, true), (6, false), (0, false), (4, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4255 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, true), (5, true), (6, false), (0, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4256 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, true), (5, true), (6, true), (0, false), (4, false)]) :=
  sound _ (.split 3 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4257 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, true), (5, true), (6, true), (0, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4258 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, false), (5, true), (5, true), (6, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4259 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, true), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4260 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, true), (5, true), (5, false), (6, false)]) :=
  sound _ (.split 4 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4261 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, true), (5, true), (5, false), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4262 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, true), (5, true), (5, true), (6, false)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4263 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, false), (4, true), (6, true), (5, true), (5, true), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4264 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, true), (6, false), (0, false), (6, false), (5, false)]) :=
  sound _ (.split 0 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
