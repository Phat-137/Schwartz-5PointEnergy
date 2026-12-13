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

theorem part237 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, false), (6, true), (3, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1021/512) (385/256) (1039/512))) (.leaf false (.grouped (1035/512) (385/256) (1035/512)))) (by decide +kernel)

theorem part238 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, false), (6, true), (3, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (273/128) (659/512) (967/512))) (by decide +kernel)

theorem part239 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, false), (6, true), (3, true), (2, true), (1, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1021/512) (89/64) (1039/512))) (.leaf false (.grouped (1035/512) (89/64) (485/256)))) (by decide +kernel)

theorem part240 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, false), (6, true), (3, true), (2, true), (1, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1021/512) (355/256) (1037/512))) (.leaf false (.grouped (1035/512) (339/256) (129/64)))) (by decide +kernel)

theorem part241 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, false), (4, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (519/256) (39/32) (517/256))) (.leaf false (.grouped (253/128) (21/16) (255/128)))) (by decide +kernel)

theorem part242 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, false), (4, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part243 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, false), (4, true), (4, false), (2, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part244 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, false), (4, true), (4, false), (2, false), (1, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (521/256) (39/32) (483/256))) (.leaf false (.grouped (133/64) (39/32) (1017/512)))) (by decide +kernel)

theorem part245 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, false), (4, true), (4, false), (2, false), (1, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (521/256) (589/512) (241/128))) (.leaf false (.grouped (133/64) (589/512) (507/256)))) (by decide +kernel)

theorem part246 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, false), (4, true), (4, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part247 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, false), (4, true), (4, false), (2, true), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (553/256) (489/512) (965/512))) (.leaf false (.grouped (133/64) (553/512) (507/256))))) (by decide +kernel)

theorem part248 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, false), (4, true), (4, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part249 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, false), (4, true), (4, true), (2, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part250 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, false), (4, true), (4, true), (2, false), (6, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1015/512) (657/512) (513/256))) (.leaf false (.grouped (259/128) (657/512) (1045/512)))) (by decide +kernel)

theorem part251 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, false), (4, true), (4, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part252 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, false), (4, true), (4, true), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part253 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, false), (4, true), (4, true), (2, true), (1, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1015/512) (585/512) (1055/512))) (.leaf true (.grouped (1033/512) (585/512) (253/128)))) (by decide +kernel)

theorem part254 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1021/512) (19/16) (513/256))) (.leaf false (.grouped (1035/512) (19/16) (1019/512)))) (by decide +kernel)

theorem part255 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, true), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part256 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, true), (1, true), (2, false), (6, true), (2, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (1037/512) (169/128) (267/128))) (by decide +kernel)

theorem part257 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, true), (1, true), (2, false), (6, true), (2, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (1035/512) (161/128) (515/256))) (by decide +kernel)

theorem part258 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, true), (1, true), (2, false), (6, true), (2, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1029/512) (19/16) (1035/512))) (.leaf false (.grouped (1043/512) (19/16) (257/128)))) (by decide +kernel)

theorem part259 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, true), (1, true), (2, false), (6, true), (2, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (507/256) (19/16) (1041/512))) (.leaf false (.grouped (257/128) (19/16) (1035/512)))) (by decide +kernel)

theorem part260 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, true), (1, true), (2, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part261 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, true), (1, true), (2, true), (6, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1045/512) (585/512) (133/64))) (.leaf false (.grouped (1043/512) (553/512) (1025/512)))) (by decide +kernel)

theorem part262 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, true), (3, true), (1, true), (2, true), (6, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (523/256) (585/512) (67/32))) (.leaf false (.grouped (257/128) (553/512) (1033/512)))) (by decide +kernel)

theorem part263 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part264 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part265 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part266 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, false), (6, true), (6, true), (6, true), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (855/512))) (by decide +kernel)

theorem part267 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, false), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part268 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, false), (2, false), (6, true), (1, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part269 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, false), (2, false), (6, true), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.grouped (143/64) (521/512) (965/512)))) (by decide +kernel)

theorem part270 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, false), (2, true), (1, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part271 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, false), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf true (.firstMoment (439/256))) (by decide +kernel)

theorem part272 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, false), (2, true), (1, true), (6, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.grouped (143/64) (557/512) (479/256)))) (by decide +kernel)

theorem part273 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, false), (2, true), (1, true), (6, true), (2, true), (1, false)]) :=
  sound _ (.leaf true (.firstMoment (1627/1024))) (by decide +kernel)

theorem part274 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, false), (2, true), (1, true), (6, true), (2, true), (1, true)]) :=
  sound _ (.split 5 (.leaf true (.secondMoment (435/256))) (.leaf true (.firstMoment (1599/1024)))) (by decide +kernel)

theorem part275 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part276 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part277 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part278 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, false), (2, true), (2, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part279 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, false), (2, true), (2, true), (1, true), (2, true)]) :=
  sound _ (.split 3 (.leaf true (.secondMoment (233/128))) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.split 0 (.leaf false (.secondMoment (119/64))) (.leaf false (.secondMoment (237/128)))) (.leaf false (.secondMoment (59/32)))))) (by decide +kernel)

theorem part280 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part281 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part282 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part283 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (1059/512) (589/512) (531/256))) (by decide +kernel)

theorem part284 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (529/256) (557/512) (1023/512))) (.leaf false (.grouped (267/128) (557/512) (127/64)))) (by decide +kernel)

theorem part285 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, false), (4, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1063/512) (293/256) (261/128))) (.split 0 (.leaf false (.grouped (1039/512) (277/256) (1041/512))) (.leaf false (.grouped (261/128) (277/256) (1037/512))))) (by decide +kernel)

theorem part286 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, false), (4, false), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1067/512) (277/256) (2/1))) (.split 0 (.leaf false (.grouped (1049/512) (277/256) (517/256))) (.leaf false (.grouped (1057/512) (245/256) (967/512))))) (by decide +kernel)

theorem part287 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, false), (4, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part288 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, false), (4, true), (5, false), (6, true), (0, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1035/512) (139/128) (1041/512))) (.leaf false (.grouped (523/256) (139/128) (1035/512)))) (by decide +kernel)

theorem part289 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, false), (4, true), (5, false), (6, true), (0, false), (4, true)]) :=
  sound _ (.leaf true (.grouped (1047/512) (139/128) (129/64))) (by decide +kernel)

theorem part290 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, false), (4, true), (5, false), (6, true), (0, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (533/256) (279/256) (1019/512))) (by decide +kernel)

theorem part291 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, false), (4, true), (5, false), (6, true), (0, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1059/512) (553/512) (1025/512))) (.leaf false (.grouped (535/256) (553/512) (1019/512)))) (by decide +kernel)

theorem part292 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, false), (4, true), (5, true), (0, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (1035/512) (139/128) (1041/512))) (.leaf false (.grouped (523/256) (139/128) (1035/512)))) (.leaf true (.grouped (1047/512) (139/128) (1033/512)))) (by decide +kernel)

theorem part293 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, false), (4, true), (5, true), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (537/256) (139/128) (509/256))) (.split 0 (.leaf false (.grouped (33/16) (147/128) (257/128))) (.leaf false (.grouped (1063/512) (139/128) (2/1))))) (by decide +kernel)

theorem part294 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, true), (4, false), (0, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.grouped (1063/512) (531/512) (261/128))) (.leaf false (.grouped (521/256) (531/512) (1037/512)))) (.leaf false (.grouped (543/256) (71/64) (1071/512)))) (by decide +kernel)

theorem part295 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, true), (4, false), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1067/512) (267/256) (511/256))) (.split 0 (.leaf false (.grouped (1049/512) (267/256) (1033/512))) (.leaf false (.grouped (1057/512) (267/256) (965/512))))) (by decide +kernel)

theorem part296 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, true), (4, true), (5, false), (0, false), (4, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (521/256) (533/512) (517/256))) (by decide +kernel)

theorem part297 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, true), (4, true), (5, false), (0, false), (4, false), (1, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (1035/512) (33/32) (65/32))) (.leaf true (.grouped (1045/512) (33/32) (517/256)))) (by decide +kernel)

theorem part298 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, true), (4, true), (5, false), (0, false), (4, true)]) :=
  sound _ (.split 2 (.leaf true (.grouped (1047/512) (67/64) (1031/512))) (.leaf true (.grouped (1047/512) (279/256) (1031/512)))) (by decide +kernel)

theorem part299 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, true), (4, true), (5, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part300 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, true), (4, true), (5, false), (0, true), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (537/256) (67/64) (127/64))) (.split 0 (.leaf false (.grouped (33/16) (67/64) (513/256))) (.leaf false (.grouped (1063/512) (67/64) (1023/512))))) (by decide +kernel)

theorem part301 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, true), (4, true), (5, true), (0, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (1035/512) (67/64) (1041/512))) (.leaf false (.grouped (523/256) (67/64) (517/256)))) (.leaf true (.grouped (1047/512) (67/64) (129/64)))) (by decide +kernel)

theorem part302 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, false), (6, true), (1, true), (2, true), (4, true), (5, true), (0, true)]) :=
  sound _ (.split 3 (.leaf true (.grouped (537/256) (67/64) (1017/512))) (.split 0 (.split 0 (.leaf false (.grouped (527/256) (67/64) (257/128))) (.leaf false (.grouped (529/256) (67/64) (513/256)))) (.leaf false (.grouped (1063/512) (67/64) (1023/512))))) (by decide +kernel)

theorem part303 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, false), (0, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (1051/512) (135/128) (1025/512))) (by decide +kernel)

theorem part304 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, false), (0, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (267/128) (135/128) (1065/512))) (.leaf false (.grouped (1063/512) (135/128) (529/256)))) (by decide +kernel)

theorem part305 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, false), (0, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (65/32) (135/128) (521/256))) (by decide +kernel)

theorem part306 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, false), (0, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (527/256) (127/128) (511/256))) (.leaf false (.grouped (1061/512) (127/128) (509/256)))) (by decide +kernel)

theorem part307 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part308 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, true), (6, true), (0, false), (4, false), (5, false)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (3/2))) (.split 6 (.leaf false (.exclude 5)) (.split 3 (.leaf true (.grouped (523/256) (253/256) (1035/512))) (.split 2 (.leaf false (.grouped (1067/512) (129/128) (1041/512))) (.split 0 (.leaf false (.grouped (1031/512) (31/32) (1043/512))) (.leaf false (.secondMoment (491/256)))))))) (by decide +kernel)

theorem part309 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, true), (6, true), (0, false), (4, false), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (781/512))) (.split 0 (.leaf false (.grouped (1071/512) (277/256) (1059/512))) (.split 0 (.leaf false (.grouped (1039/512) (253/256) (975/512))) (.leaf false (.grouped (261/128) (253/256) (259/128)))))) (by decide +kernel)

theorem part310 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, true), (6, true), (0, false), (4, true), (4, false), (5, false), (2, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (1067/512) (511/512) (65/32))) (.split 0 (.leaf false (.grouped (521/256) (511/512) (1035/512))) (.leaf false (.grouped (131/64) (511/512) (1031/512))))) (by decide +kernel)

theorem part311 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, true), (6, true), (0, false), (4, true), (4, false), (5, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (521/256) (247/256) (1033/512))) (.split 0 (.leaf true (.grouped (1035/512) (61/64) (1039/512))) (.split 0 (.leaf false (.grouped (521/256) (61/64) (1035/512))) (.leaf false (.grouped (131/64) (61/64) (1031/512)))))) (by decide +kernel)

theorem part312 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, true), (6, true), (0, false), (4, true), (4, false), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (521/256) (127/128) (517/256))) (.split 5 (.split 0 (.leaf true (.grouped (1067/512) (125/128) (65/32))) (.split 0 (.leaf false (.grouped (521/256) (125/128) (1035/512))) (.leaf false (.grouped (131/64) (125/128) (129/64))))) (.leaf true (.grouped (521/256) (63/64) (259/128))))) (by decide +kernel)

theorem part313 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, true), (6, true), (0, false), (4, true), (4, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 2 (.leaf true (.grouped (1047/512) (129/128) (1031/512))) (.leaf true (.grouped (1047/512) (31/32) (1031/512))))) (by decide +kernel)

theorem part314 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, true), (6, true), (0, false), (4, true), (4, true), (5, true)]) :=
  sound _ (.split 2 (.leaf true (.grouped (1047/512) (129/128) (1031/512))) (.leaf true (.grouped (1047/512) (31/32) (1031/512)))) (by decide +kernel)

theorem part315 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, true), (6, true), (0, true), (2, false), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (265/128) (517/512) (1023/512))) (.split 3 (.leaf false (.grouped (1067/512) (511/512) (1021/512))) (.split 0 (.leaf false (.grouped (1049/512) (511/512) (129/64))) (.leaf false (.grouped (1057/512) (447/512) (241/128)))))) (by decide +kernel)

theorem part316 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, true), (6, true), (0, true), (2, false), (4, true), (5, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1059/512) (513/512) (511/256))) (.leaf false (.grouped (535/256) (513/512) (1015/512)))) (by decide +kernel)

theorem part317 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, true), (6, true), (0, true), (2, false), (4, true), (5, false), (1, true)]) :=
  sound _ (.split 3 (.leaf true (.grouped (537/256) (127/128) (507/256))) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (33/16) (513/512) (513/256))) (.leaf false (.grouped (1063/512) (513/512) (511/256)))))) (by decide +kernel)

theorem part318 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, true), (6, true), (0, true), (2, false), (4, true), (5, true)]) :=
  sound _ (.split 3 (.leaf true (.grouped (537/256) (129/128) (127/64))) (.split 0 (.split 0 (.leaf false (.grouped (527/256) (129/128) (1027/512))) (.leaf false (.grouped (529/256) (129/128) (1025/512)))) (.leaf false (.grouped (1063/512) (129/128) (511/256))))) (by decide +kernel)

theorem part319 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, true), (6, true), (0, true), (2, true), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (265/128) (497/512) (511/256))) (.split 3 (.leaf false (.grouped (1067/512) (491/512) (255/128))) (.split 0 (.leaf false (.grouped (1049/512) (491/512) (1031/512))) (.leaf false (.grouped (1057/512) (427/512) (963/512)))))) (by decide +kernel)

theorem part320 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, true), (6, true), (0, true), (2, true), (4, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 3 (.leaf true (.grouped (537/256) (31/32) (507/256))) (.split 0 (.leaf false (.grouped (33/16) (31/32) (1025/512))) (.leaf false (.grouped (1063/512) (31/32) (1021/512)))))) (by decide +kernel)

theorem part321 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, false), (6, true), (2, true), (1, false), (6, true), (2, true), (1, true), (6, true), (0, true), (2, true), (4, true), (5, true)]) :=
  sound _ (.split 3 (.leaf true (.grouped (537/256) (31/32) (1015/512))) (.split 0 (.split 0 (.leaf false (.grouped (527/256) (31/32) (1027/512))) (.leaf false (.grouped (529/256) (31/32) (1025/512)))) (.leaf false (.grouped (1063/512) (31/32) (511/256))))) (by decide +kernel)

theorem part322 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part323 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part324 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part325 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, false), (2, true), (2, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part326 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, false), (2, true), (2, true), (1, true), (2, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.secondMoment (487/256))) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.split 3 (.split 5 (.leaf false (.secondMoment (241/128))) (.leaf false (.secondMoment (467/256)))) (.split 5 (.split 0 (.leaf false (.secondMoment (243/128))) (.leaf false (.secondMoment (121/64)))) (.leaf false (.secondMoment (473/256))))) (.split 3 (.leaf false (.secondMoment (477/256))) (.split 0 (.leaf false (.secondMoment (481/256))) (.leaf false (.secondMoment (479/256))))))))))) (by decide +kernel)

theorem part327 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part328 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part329 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, false), (0, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (127/64) (633/512) (525/256))) (by decide +kernel)

theorem part330 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, false), (0, false), (4, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (515/256) (665/512) (1039/512))) (by decide +kernel)

theorem part331 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, false), (0, false), (4, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (253/128) (633/512) (131/64))) (.leaf false (.grouped (1019/512) (633/512) (1045/512)))) (by decide +kernel)

theorem part332 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, false), (0, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (515/256) (569/512) (979/512))) (by decide +kernel)

theorem part333 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, false), (0, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (517/256) (633/512) (259/128))) (.leaf false (.grouped (1041/512) (633/512) (1033/512)))) (by decide +kernel)

theorem part334 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, false), (4, false), (3, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (255/128) (633/512) (263/128))) (.leaf false (.grouped (1027/512) (633/512) (1049/512)))) (.leaf false (.grouped (519/256) (633/512) (261/128)))) (by decide +kernel)

theorem part335 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, false), (4, false), (3, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (259/128) (665/512) (1059/512))) (.leaf false (.grouped (253/128) (633/512) (33/16)))) (.leaf false (.grouped (1023/512) (633/512) (525/256)))) (by decide +kernel)

theorem part336 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, false), (4, true), (0, false), (3, false), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part337 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, false), (4, true), (0, false), (3, false), (5, false), (6, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (1025/512) (341/256) (1029/512))) (.leaf false (.grouped (1029/512) (317/256) (1043/512)))) (.leaf false (.grouped (517/256) (333/256) (1041/512)))) (by decide +kernel)

theorem part338 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, false), (4, true), (0, false), (3, false), (5, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (1025/512) (341/256) (1013/512))) (.leaf false (.grouped (1029/512) (333/256) (253/128)))) (.leaf false (.grouped (517/256) (333/256) (1009/512)))) (by decide +kernel)

theorem part339 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, false), (4, true), (0, false), (3, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part340 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, false), (4, true), (0, false), (3, true), (5, false), (6, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1041/512) (317/256) (1055/512))) (.leaf false (.grouped (127/64) (317/256) (263/128)))) (by decide +kernel)

theorem part341 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, false), (4, true), (0, false), (3, true), (5, false), (6, true), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (509/256) (159/128) (1047/512))) (.split 0 (.split 0 (.leaf false (.grouped (257/128) (85/64) (1035/512))) (.leaf false (.grouped (127/64) (79/64) (1049/512)))) (.leaf false (.grouped (511/256) (79/64) (523/256))))) (by decide +kernel)

theorem part342 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, false), (4, true), (0, false), (3, true), (5, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1041/512) (333/256) (1023/512))) (.leaf false (.grouped (127/64) (317/256) (263/128)))) (by decide +kernel)

theorem part343 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, false), (4, true), (0, false), (3, true), (5, true), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (509/256) (159/128) (131/64))) (.split 0 (.split 3 (.leaf false (.grouped (509/256) (83/64) (1017/512))) (.leaf false (.grouped (1027/512) (43/32) (255/128)))) (.leaf false (.grouped (503/256) (43/32) (1031/512))))) (by decide +kernel)

theorem part344 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, false), (4, true), (0, true), (3, false)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.grouped (1045/512) (633/512) (1035/512))) (.leaf false (.grouped (503/256) (665/512) (519/256)))) (.leaf false (.grouped (1049/512) (633/512) (1033/512)))) (by decide +kernel)

theorem part345 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, false), (4, true), (0, true), (3, true), (5, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (1027/512) (661/512) (1045/512))) (by decide +kernel)

theorem part346 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, false), (4, true), (0, true), (3, true), (5, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (1029/512) (317/256) (1043/512))) (.leaf false (.grouped (259/128) (317/256) (61/32))))) (by decide +kernel)

theorem part347 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, false), (4, true), (0, true), (3, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1027/512) (341/256) (261/128))) (.leaf false (.grouped (517/256) (317/256) (1041/512)))) (by decide +kernel)

theorem part348 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part349 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, false), (6, true), (4, false)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.grouped (2/1) (615/512) (525/256))) (.leaf false (.grouped (65/32) (615/512) (1057/512)))) (.leaf false (.grouped (515/256) (647/512) (1045/512)))) (by decide +kernel)

theorem part350 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, false), (6, true), (4, true), (0, false), (3, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (2/1) (615/512) (131/64))) (.leaf false (.grouped (1031/512) (615/512) (261/128)))) (by decide +kernel)

theorem part351 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, false), (6, true), (4, true), (0, false), (3, false), (4, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf true (.grouped (1025/512) (663/512) (1045/512))) (.leaf false (.grouped (1031/512) (663/512) (521/256)))) (.leaf false (.grouped (253/128) (671/512) (1031/512)))) (by decide +kernel)

theorem part352 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, false), (6, true), (4, true), (0, false), (3, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1033/512) (663/512) (527/256))) (.leaf false (.grouped (127/64) (615/512) (1051/512)))) (by decide +kernel)

theorem part353 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, false), (6, true), (4, true), (0, false), (3, true), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (509/256) (617/512) (523/256))) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.split 0 (.leaf false (.grouped (261/128) (647/512) (1051/512))) (.leaf false (.grouped (131/64) (615/512) (1049/512)))) (.leaf false (.grouped (511/256) (615/512) (1047/512)))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
