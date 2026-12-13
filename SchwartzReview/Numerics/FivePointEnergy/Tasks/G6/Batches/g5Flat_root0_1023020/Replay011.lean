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

theorem part354 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, false), (6, true), (4, true), (0, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1041/512) (615/512) (1037/512))) (.leaf false (.grouped (1049/512) (615/512) (1033/512)))) (by decide +kernel)

theorem part355 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, false), (6, true), (4, true), (0, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (1027/512) (615/512) (1045/512))) (by decide +kernel)

theorem part356 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, false), (6, true), (4, true), (0, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1029/512) (647/512) (521/256))) (.leaf false (.grouped (259/128) (615/512) (1039/512)))) (by decide +kernel)

theorem part357 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, true), (0, false), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (2/1) (615/512) (1051/512))) (.leaf false (.grouped (65/32) (647/512) (529/256)))) (by decide +kernel)

theorem part358 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, true), (0, false), (4, true), (3, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (2/1) (647/512) (127/64))) (.leaf false (.grouped (1031/512) (615/512) (1045/512)))) (by decide +kernel)

theorem part359 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, true), (0, false), (4, true), (3, false), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1033/512) (617/512) (1041/512))) (.split 0 (.split 0 (.leaf false (.grouped (1027/512) (645/512) (253/128))) (.leaf false (.grouped (1031/512) (645/512) (521/256)))) (.leaf false (.grouped (259/128) (645/512) (63/32))))) (by decide +kernel)

theorem part360 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, true), (0, false), (4, true), (3, true), (4, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (1039/512) (647/512) (2/1))) (.leaf false (.grouped (1043/512) (615/512) (527/256)))) (.leaf false (.grouped (131/64) (647/512) (1051/512)))) (by decide +kernel)

theorem part361 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, true), (0, false), (4, true), (3, true), (4, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (509/256) (617/512) (1047/512))) (by decide +kernel)

theorem part362 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, true), (0, false), (4, true), (3, true), (4, true), (1, true)]) :=
  sound _ (.split 5 (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (523/256) (81/64) (1051/512))) (.leaf false (.grouped (511/256) (77/64) (131/64))))) (.leaf false (.grouped (509/256) (323/256) (1017/512)))) (by decide +kernel)

theorem part363 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, true), (0, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (515/256) (663/512) (523/256))) (by decide +kernel)

theorem part364 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, true), (0, true), (4, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1041/512) (647/512) (1037/512))) (.leaf false (.grouped (1049/512) (615/512) (517/256)))) (by decide +kernel)

theorem part365 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, true), (0, true), (4, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (1027/512) (647/512) (523/256))) (by decide +kernel)

theorem part366 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, false), (1, false), (1, true), (2, true), (5, true), (0, true), (4, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (1027/512) (647/512) (1043/512))) (.leaf false (.grouped (1031/512) (615/512) (521/256)))) (.leaf false (.grouped (259/128) (615/512) (1039/512)))) (by decide +kernel)

theorem part367 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, false), (6, true), (6, true), (2, true), (1, true), (2, true), (1, true), (4, false), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part368 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, false), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part369 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, false), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part370 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, false), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part371 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, false), (6, false), (2, true), (2, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part372 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, false), (6, false), (2, true), (2, true), (1, true), (2, true), (5, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.split 3 (.split 6 (.split 0 (.leaf false (.secondMoment (483/256))) (.leaf false (.secondMoment (481/256)))) (.split 0 (.split 3 (.split 6 (.leaf false (.secondMoment (243/128))) (.split 0 (.leaf false (.secondMoment (487/256))) (.leaf false (.secondMoment (243/128))))) (.split 6 (.leaf false (.secondMoment (61/32))) (.split 0 (.leaf false (.secondMoment (245/128))) (.leaf false (.secondMoment (61/32)))))) (.split 6 (.leaf false (.secondMoment (485/256))) (.split 3 (.leaf false (.secondMoment (121/64))) (.leaf false (.secondMoment (487/256))))))) (.split 6 (.split 0 (.leaf false (.secondMoment (61/32))) (.leaf false (.secondMoment (243/128)))) (.split 0 (.split 3 (.split 6 (.leaf false (.secondMoment (491/256))) (.split 0 (.split 3 (.leaf false (.secondMoment (491/256))) (.leaf false (.secondMoment (123/64)))) (.leaf false (.secondMoment (491/256))))) (.split 6 (.leaf false (.secondMoment (493/256))) (.split 0 (.split 3 (.leaf false (.secondMoment (247/128))) (.leaf false (.secondMoment (495/256)))) (.leaf false (.secondMoment (247/128)))))) (.split 3 (.split 6 (.leaf false (.secondMoment (61/32))) (.split 0 (.leaf false (.secondMoment (245/128))) (.leaf false (.secondMoment (489/256))))) (.split 6 (.leaf false (.secondMoment (491/256))) (.split 0 (.leaf false (.secondMoment (493/256))) (.leaf false (.secondMoment (123/64))))))))) (.split 3 (.split 6 (.leaf false (.secondMoment (239/128))) (.split 0 (.split 3 (.leaf false (.secondMoment (479/256))) (.leaf false (.secondMoment (481/256)))) (.leaf false (.secondMoment (239/128))))) (.split 6 (.leaf false (.secondMoment (241/128))) (.split 0 (.split 6 (.leaf false (.secondMoment (61/32))) (.split 3 (.leaf false (.secondMoment (487/256))) (.leaf false (.secondMoment (245/128))))) (.split 3 (.leaf false (.secondMoment (241/128))) (.leaf false (.secondMoment (485/256)))))))))))) (by decide +kernel)

theorem part373 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, false), (6, false), (2, true), (2, true), (1, true), (2, true), (5, true), (0, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 3 (.split 5 (.split 0 (.leaf false (.secondMoment (455/256))) (.leaf false (.secondMoment (57/32)))) (.leaf false (.firstMoment (1747/1024)))) (.split 5 (.split 6 (.leaf false (.secondMoment (471/256))) (.split 0 (.split 0 (.leaf false (.secondMoment (467/256))) (.leaf false (.secondMoment (467/256)))) (.split 0 (.leaf false (.secondMoment (467/256))) (.leaf false (.secondMoment (467/256)))))) (.leaf false (.secondMoment (227/128))))))))) (by decide +kernel)

theorem part374 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, false), (6, false), (2, true), (2, true), (1, true), (2, true), (5, true), (0, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 3 (.split 0 (.leaf false (.secondMoment (455/256))) (.leaf false (.secondMoment (455/256)))) (.split 5 (.split 0 (.split 0 (.leaf false (.secondMoment (461/256))) (.leaf false (.secondMoment (461/256)))) (.leaf false (.secondMoment (463/256)))) (.leaf false (.secondMoment (455/256))))))))) (by decide +kernel)

theorem part375 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, false), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part376 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, false), (6, true), (2, false), (6, true), (2, false), (1, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part377 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, true), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part378 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, true), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part379 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, true), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part380 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, true), (6, false), (2, true), (2, true), (1, true), (5, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part381 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, true), (6, false), (2, true), (2, true), (1, true), (5, false), (2, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 3 (.split 0 (.split 4 (.split 0 (.leaf false (.secondMoment (61/32))) (.leaf false (.secondMoment (485/256)))) (.leaf false (.secondMoment (123/64)))) (.split 0 (.leaf false (.secondMoment (15/8))) (.leaf false (.secondMoment (477/256))))) (.split 0 (.split 4 (.split 3 (.leaf false (.secondMoment (245/128))) (.split 0 (.leaf false (.secondMoment (247/128))) (.leaf false (.secondMoment (491/256))))) (.split 0 (.leaf false (.secondMoment (499/256))) (.leaf false (.secondMoment (31/16))))) (.split 4 (.split 0 (.leaf false (.secondMoment (243/128))) (.leaf false (.secondMoment (483/256)))) (.leaf false (.secondMoment (123/64)))))))))) (by decide +kernel)

theorem part382 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, true), (6, false), (2, true), (2, true), (1, true), (5, false), (2, true), (6, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part383 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, true), (6, false), (2, true), (2, true), (1, true), (5, false), (2, true), (6, true), (1, true), (4, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 3 (.split 0 (.split 3 (.split 0 (.leaf false (.secondMoment (123/64))) (.leaf false (.secondMoment (489/256)))) (.split 6 (.leaf false (.secondMoment (497/256))) (.split 0 (.leaf false (.secondMoment (501/256))) (.leaf false (.secondMoment (249/128)))))) (.split 3 (.leaf false (.secondMoment (485/256))) (.split 0 (.leaf false (.secondMoment (245/128))) (.leaf false (.secondMoment (487/256)))))) (.split 0 (.split 3 (.split 0 (.split 6 (.leaf false (.secondMoment (251/128))) (.leaf false (.secondMoment (503/256)))) (.split 0 (.leaf false (.secondMoment (31/16))) (.leaf false (.secondMoment (247/128))))) (.split 6 (.split 0 (.leaf false (.secondMoment (505/256))) (.leaf false (.secondMoment (251/128)))) (.split 0 (.split 0 (.leaf false (.secondMoment (507/256))) (.leaf false (.secondMoment (253/128)))) (.leaf false (.secondMoment (63/32)))))) (.split 3 (.split 0 (.leaf false (.secondMoment (123/64))) (.leaf false (.secondMoment (245/128)))) (.split 0 (.split 0 (.leaf false (.secondMoment (31/16))) (.leaf false (.secondMoment (495/256)))) (.leaf false (.secondMoment (493/256)))))))))))) (by decide +kernel)

theorem part384 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, true), (6, false), (2, true), (2, true), (1, true), (5, false), (2, true), (6, true), (1, true), (4, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 3 (.split 0 (.split 6 (.leaf false (.secondMoment (503/256))) (.split 0 (.leaf false (.secondMoment (507/256))) (.leaf false (.secondMoment (63/32))))) (.split 0 (.leaf false (.secondMoment (31/16))) (.leaf false (.secondMoment (493/256))))) (.split 0 (.split 6 (.split 0 (.leaf false (.secondMoment (511/256))) (.leaf false (.secondMoment (127/64)))) (.split 3 (.leaf false (.secondMoment (255/128))) (.leaf false (.secondMoment (513/256))))) (.split 6 (.leaf false (.secondMoment (63/32))) (.split 0 (.leaf false (.secondMoment (127/64))) (.leaf false (.secondMoment (505/256)))))))))))) (by decide +kernel)

theorem part385 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, true), (6, false), (2, true), (2, true), (1, true), (5, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part386 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, true), (6, false), (2, true), (2, true), (1, true), (5, true), (2, true), (0, false), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 5 (.split 3 (.leaf false (.secondMoment (29/16))) (.split 0 (.leaf false (.secondMoment (117/64))) (.leaf false (.secondMoment (467/256))))) (.leaf false (.secondMoment (459/256)))))) (by decide +kernel)

theorem part387 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, true), (6, false), (2, true), (2, true), (1, true), (5, true), (2, true), (0, false), (6, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 3 (.split 5 (.split 0 (.split 0 (.leaf false (.secondMoment (225/128))) (.leaf false (.secondMoment (225/128)))) (.split 0 (.leaf false (.secondMoment (225/128))) (.leaf false (.secondMoment (225/128))))) (.leaf false (.secondMoment (443/256)))) (.split 0 (.split 5 (.split 4 (.split 3 (.leaf false (.secondMoment (461/256))) (.split 0 (.leaf false (.secondMoment (29/16))) (.leaf false (.secondMoment (29/16))))) (.split 3 (.leaf false (.secondMoment (477/256))) (.leaf false (.secondMoment (483/256))))) (.leaf false (.firstMoment (1753/1024)))) (.split 5 (.split 5 (.split 6 (.leaf false (.secondMoment (467/256))) (.split 4 (.leaf false (.secondMoment (475/256))) (.leaf false (.secondMoment (483/256))))) (.leaf false (.secondMoment (455/256)))) (.leaf false (.firstMoment (1753/1024)))))))))) (by decide +kernel)

theorem part388 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, true), (6, false), (2, true), (2, true), (1, true), (5, true), (2, true), (0, true), (3, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 5 (.split 6 (.leaf false (.secondMoment (231/128))) (.split 0 (.split 0 (.leaf false (.secondMoment (229/128))) (.leaf false (.secondMoment (457/256)))) (.leaf false (.secondMoment (229/128))))) (.leaf false (.secondMoment (225/128))))) (by decide +kernel)

theorem part389 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, true), (6, false), (2, true), (2, true), (1, true), (5, true), (2, true), (0, true), (3, true), (0, false)]) :=
  sound _ (.split 5 (.split 2 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.secondMoment (465/256))) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.secondMoment (117/64))) (.split 4 (.leaf false (.secondMoment (471/256))) (.split 0 (.leaf false (.secondMoment (239/128))) (.leaf false (.secondMoment (239/128)))))))))) (.leaf false (.secondMoment (113/64)))) (by decide +kernel)

theorem part390 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, true), (6, false), (2, true), (2, true), (1, true), (5, true), (2, true), (0, true), (3, true), (0, true)]) :=
  sound _ (.split 5 (.split 2 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.secondMoment (29/16))) (.split 3 (.leaf false (.secondMoment (461/256))) (.split 0 (.leaf false (.secondMoment (29/16))) (.leaf false (.secondMoment (463/256))))))) (.leaf false (.secondMoment (451/256)))) (by decide +kernel)

theorem part391 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, true), (2, true), (3, true), (3, true), (6, true), (2, true), (1, true), (4, true), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part392 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, true), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part393 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, true), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part394 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, true), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part395 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, true), (6, false), (2, true), (2, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (113/64))) (.leaf false (.secondMoment (225/128))))) (by decide +kernel)

theorem part396 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, false)]) :=
  sound _ (.leaf false (.exclude 6)) (by decide +kernel)

theorem part397 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part398 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part399 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part400 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part401 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, false), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part402 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, false), (6, false), (2, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (15/8))) (.leaf false (.secondMoment (237/128)))))) (by decide +kernel)

theorem part403 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, false), (6, true), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part404 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, false), (6, true), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part405 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, false), (6, true), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part406 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, false), (6, true), (6, false), (2, true), (2, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part407 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, false), (6, true), (6, false), (2, true), (2, true), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part408 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, false), (6, true), (6, false), (2, true), (2, true), (1, true), (2, true), (2, true), (0, false), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 3 (.leaf false (.secondMoment (121/64))) (.split 3 (.leaf false (.secondMoment (487/256))) (.split 0 (.leaf false (.secondMoment (491/256))) (.leaf false (.secondMoment (489/256)))))))) (by decide +kernel)

theorem part409 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, false), (6, true), (6, false), (2, true), (2, true), (1, true), (2, true), (2, true), (0, false), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.secondMoment (493/256))) (.leaf true (.secondMoment (245/128)))))) (by decide +kernel)

theorem part410 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, false), (6, true), (6, false), (2, true), (2, true), (1, true), (2, true), (2, true), (0, true), (3, false)]) :=
  sound _ (.split 0 (.leaf true (.secondMoment (117/64))) (.leaf false (.secondMoment (29/16)))) (by decide +kernel)

theorem part411 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, false), (6, true), (6, false), (2, true), (2, true), (1, true), (2, true), (2, true), (0, true), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 3 (.leaf false (.secondMoment (481/256))) (.split 4 (.leaf false (.secondMoment (243/128))) (.leaf false (.secondMoment (489/256))))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
