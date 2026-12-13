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

theorem part4265 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, true), (6, false), (0, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4266 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, true), (6, false), (0, false), (6, true), (5, false)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4267 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, true), (6, false), (0, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4268 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, true), (6, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4269 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, true), (6, true), (6, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4270 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, false), (3, true), (5, true), (6, true), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4271 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (2, false), (6, false)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (217/128))) (.split 3 (.leaf false (.grouped (547/256) (715/512) (459/256))) (.split 0 (.leaf false (.grouped (1015/512) (747/512) (951/512))) (.leaf false (.firstMoment (1601/1024)))))) (by decide +kernel)

theorem part4272 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (2, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (429/256))) (.leaf false (.firstMoment (797/512)))) (by decide +kernel)

theorem part4273 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (2, true), (4, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (1041/512) (715/512) (507/256))) (by decide +kernel)

theorem part4274 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (2, true), (4, false), (1, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (63/32) (673/512) (1015/512))) (.leaf false (.firstMoment (779/512)))) (by decide +kernel)

theorem part4275 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (2, true), (4, false), (1, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (1041/512) (11/8) (2/1))) (by decide +kernel)

theorem part4276 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (2, true), (4, true), (5, false), (3, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4277 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (2, true), (4, true), (5, false), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4278 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (2, true), (4, true), (5, true), (6, false), (0, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (1065/512) (715/512) (511/256))) (by decide +kernel)

theorem part4279 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (2, true), (4, true), (5, true), (6, false), (0, false), (1, true)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.secondMoment (419/256))) (.split 0 (.leaf false (.secondMoment (13/8))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4280 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (2, true), (4, true), (5, true), (6, false), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4281 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, false), (2, true), (4, true), (5, true), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1075/512) (95/64) (1005/512))) (.split 0 (.leaf false (.grouped (1049/512) (181/128) (1013/512))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4282 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, false)]) :=
  sound _ (.leaf false (.firstMoment (811/512))) (by decide +kernel)

theorem part4283 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (531/256) (735/512) (1023/512))) (by decide +kernel)

theorem part4284 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, false), (6, true), (2, true), (1, true)]) :=
  sound _ (.leaf false (.grouped (523/256) (747/512) (513/256))) (by decide +kernel)

theorem part4285 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, false), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4286 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (4, false), (6, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (901/512) (25/16) (971/512))) (by decide +kernel)

theorem part4287 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (4, false), (6, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (925/512) (715/512) (519/256))) (by decide +kernel)

theorem part4288 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (4, false), (6, false), (2, true), (1, true)]) :=
  sound _ (.leaf false (.grouped (885/512) (703/512) (31/16))) (by decide +kernel)

theorem part4289 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (4, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (925/512) (827/512) (119/64))) (by decide +kernel)

theorem part4290 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (4, true), (6, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4291 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (4, true), (6, false), (5, true), (5, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4292 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (4, true), (6, false), (5, true), (5, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4293 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4294 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, false), (0, true), (3, true), (5, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4295 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, false), (3, false), (4, false), (5, false), (6, false)]) :=
  sound _ (.split 4 (.split 6 (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4296 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, false), (3, false), (4, false), (5, false), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4297 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, false), (3, false), (4, false), (5, true), (6, false), (5, false), (3, false)]) :=
  sound _ (.split 0 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4298 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, false), (3, false), (4, false), (5, true), (6, false), (5, false), (3, true)]) :=
  sound _ (.split 6 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4299 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, false), (3, false), (4, false), (5, true), (6, false), (5, true)]) :=
  sound _ (.split 0 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4300 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, false), (3, false), (4, false), (5, true), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4301 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, false), (3, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4302 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, false), (3, true), (4, false), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4303 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, false), (3, true), (4, false), (5, true), (6, false), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4304 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, false), (3, true), (4, false), (5, true), (6, false), (5, true), (0, false)]) :=
  sound _ (.split 6 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4305 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, false), (3, true), (4, false), (5, true), (6, false), (5, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4306 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, false), (3, true), (4, false), (5, true), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4307 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, false), (3, true), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4308 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, true), (4, false), (6, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4309 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, true), (4, false), (6, false), (5, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4310 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, true), (4, false), (6, false), (5, true), (5, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4311 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, true), (4, false), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4312 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, false), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4313 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, false), (6, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4314 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, false), (6, false), (3, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4315 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, false), (6, true)]) :=
  sound _ (.split 5 (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4316 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, false), (0, true)]) :=
  sound _ (.split 5 (.split 4 (.split 5 (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4317 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, true), (3, false)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4318 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, false), (5, true), (6, true), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4319 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, true), (5, false), (3, false), (3, false)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4320 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, true), (5, false), (3, false), (3, true)]) :=
  sound _ (.split 4 (.split 6 (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4321 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, true), (5, false), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4322 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, true), (5, true), (6, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4323 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, false), (0, true), (5, true), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4324 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, false), (4, true), (4, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4325 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, false), (5, false), (6, false), (1, false), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (25/16) (827/512) (985/512))) (.split 0 (.leaf false (.grouped (821/512) (833/512) (1007/512))) (.leaf false (.secondMoment (59/32))))) (by decide +kernel)

theorem part4326 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, false), (5, false), (6, false), (1, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (13/8) (737/512) (133/64))) (.split 0 (.leaf false (.grouped (885/512) (697/512) (1029/512))) (.leaf false (.grouped (211/128) (633/512) (511/256))))) (by decide +kernel)

theorem part4327 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, false), (5, false), (6, false), (1, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (821/512) (827/512) (495/256))) (.leaf false (.secondMoment (461/256)))) (.split 0 (.split 1 (.split 1 (.leaf false (.grouped (821/512) (305/256) (131/64))) (.leaf false (.grouped (885/512) (331/256) (529/256)))) (.split 1 (.leaf false (.grouped (917/512) (687/512) (1069/512))) (.leaf false (.grouped (917/512) (683/512) (1047/512))))) (.leaf false (.grouped (225/128) (719/512) (63/32))))) (by decide +kernel)

theorem part4328 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, false), (5, false), (6, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (885/512) (885/512) (245/128))) (.leaf false (.secondMoment (229/128)))) (by decide +kernel)

theorem part4329 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, false), (5, false), (6, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (25/16) (831/512) (1053/512))) (.leaf false (.grouped (13/8) (843/512) (257/128)))) (by decide +kernel)

theorem part4330 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, false), (5, true), (6, false), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (13/8) (833/512) (999/512))) (.leaf false (.grouped (13/8) (799/512) (127/64)))) (by decide +kernel)

theorem part4331 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, false), (5, true), (6, false), (1, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (783/512) (407/256) (245/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4332 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, false), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (207/128))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4333 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, true), (5, false), (6, false), (4, false), (6, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4334 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, true), (5, false), (6, false), (4, false), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4335 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, true), (5, false), (6, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4336 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, true), (5, false), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4337 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, true), (5, true), (6, false), (5, false), (6, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4338 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, true), (5, true), (6, false), (5, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4339 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, true), (5, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4340 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, true), (5, true), (6, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4341 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, false), (4, true), (5, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4342 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (4, false), (6, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (785/512) (399/256) (239/128))) (.leaf false (.firstMoment (783/512)))) (by decide +kernel)

theorem part4343 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (4, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4344 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (4, false), (6, true)]) :=
  sound _ (.leaf false (.secondMoment (217/128))) (by decide +kernel)

theorem part4345 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (4, true), (5, false)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4346 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, false), (0, true), (4, true), (5, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4347 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (4, false), (5, false), (6, false), (4, false), (6, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4348 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (4, false), (5, false), (6, false), (4, false), (6, false), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.leaf false (.grouped (433/256) (753/512) (251/128)))) (by decide +kernel)

theorem part4349 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (4, false), (5, false), (6, false), (4, false), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.leaf false (.grouped (405/256) (765/512) (63/32))))) (by decide +kernel)

theorem part4350 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (4, false), (5, false), (6, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (203/128))) (by decide +kernel)

theorem part4351 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (4, false), (5, false), (6, false), (4, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part4352 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (4, false), (5, false), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (745/512) (431/256) (483/256))) (.leaf false (.secondMoment (453/256))))) (by decide +kernel)

theorem part4353 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (4, false), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 6 (.split 0 (.leaf false (.grouped (777/512) (419/256) (59/32))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (423/256))))) (by decide +kernel)

theorem part4354 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (4, true), (5, false), (6, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4355 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (4, true), (5, false), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4356 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (4, true), (5, true), (6, false), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4357 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (4, true), (5, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4358 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, false), (4, true), (5, true), (6, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4359 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (53/32))) (.leaf false (.secondMoment (53/32)))) (by decide +kernel)

theorem part4360 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (4, true), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4361 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, false), (3, true), (0, true), (4, true), (5, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4362 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (4, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4363 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (4, false), (6, true), (5, false), (0, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (25/16))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4364 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (4, false), (6, true), (5, false), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4365 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (4, false), (6, true), (5, true)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.leaf false (.grouped (187/128) (769/512) (523/256))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4366 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, false), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part4367 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part4368 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, false), (6, true), (1, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.leaf false (.grouped (205/128) (25/16) (505/256)))))) (by decide +kernel)

theorem part4369 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part4370 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, true), (4, false), (5, true), (1, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.leaf false (.grouped (209/128) (383/256) (271/128))))))) (by decide +kernel)

theorem part4371 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, true), (1, true), (2, false), (3, true), (4, false), (3, true), (4, true), (6, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
