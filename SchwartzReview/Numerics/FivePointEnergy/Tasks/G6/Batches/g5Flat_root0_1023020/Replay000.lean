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

theorem part0 : StrictOnBlock .g5Flat (boxAt [(3, false)]) :=
  sound _ (.leaf false (.exclude 7)) (by decide +kernel)

theorem part1 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, false)]) :=
  sound _ (.split 4 (.split 3 (.leaf true (.firstMoment (3/2))) (.split 5 (.split 4 (.split 3 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, false), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part3 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, false), (3, true), (2, false), (4, false), (2, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part4 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, false), (3, true), (2, false), (4, false), (2, false), (1, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (553/256) (361/256) (235/128))))) (by decide +kernel)

theorem part5 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, false), (3, true), (2, false), (4, false), (2, false), (1, true), (2, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part6 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, false), (3, true), (2, false), (4, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part7 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, false), (3, true), (2, false), (4, true), (1, false)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part8 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, false), (3, true), (2, false), (4, true), (1, true), (4, false), (2, false), (2, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (539/256) (347/256) (951/512))) (.split 0 (.leaf false (.grouped (1043/512) (361/256) (995/512))) (.leaf false (.grouped (133/64) (361/256) (493/256))))) (by decide +kernel)

theorem part9 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, false), (3, true), (2, false), (4, true), (1, true), (4, false), (2, false), (2, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1009/512) (369/256) (945/512))) (.leaf true (.grouped (1047/512) (369/256) (31/16)))) (by decide +kernel)

theorem part10 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, false), (3, true), (2, false), (4, true), (1, true), (4, false), (2, false), (2, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (509/256) (753/512) (1007/512))) (.leaf true (.grouped (255/128) (721/512) (497/256)))) (by decide +kernel)

theorem part11 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, false), (3, true), (2, false), (4, true), (1, true), (4, false), (2, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part12 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, false), (3, true), (2, false), (4, true), (1, true), (4, false), (2, true), (4, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (509/256) (351/256) (1005/512))) (.leaf true (.grouped (263/128) (351/256) (495/256)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part13 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, false), (3, true), (2, false), (4, true), (1, true), (4, true), (2, false)]) :=
  sound _ (.split 2 (.leaf true (.grouped (133/64) (751/512) (233/128))) (.leaf true (.grouped (129/64) (707/512) (511/256)))) (by decide +kernel)

theorem part14 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, false), (3, true), (2, false), (4, true), (1, true), (4, true), (2, true), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1059/512) (745/512) (973/512))) (.leaf true (.grouped (133/64) (699/512) (987/512)))) (by decide +kernel)

theorem part15 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, false), (3, true), (2, false), (4, true), (1, true), (4, true), (2, true), (2, true)]) :=
  sound _ (.leaf true (.grouped (133/64) (335/256) (985/512))) (by decide +kernel)

theorem part16 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, false), (3, true), (2, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part17 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, false), (3, true), (2, true), (4, true)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (207/128))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part18 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part19 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part20 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part21 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, false), (2, true), (2, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (249/128))) (.leaf false (.secondMoment (491/256)))))) (by decide +kernel)

theorem part22 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part23 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part24 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part25 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, false), (6, true), (4, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (983/512) (385/256) (527/256))) (.leaf false (.grouped (503/256) (377/256) (261/128)))) (by decide +kernel)

theorem part26 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, false), (6, true), (4, false), (2, true), (0, false), (1, false)]) :=
  sound _ (.leaf false (.secondMoment (479/256))) (by decide +kernel)

theorem part27 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, false), (6, true), (4, false), (2, true), (0, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (975/512) (347/256) (1061/512))) (.leaf false (.grouped (987/512) (347/256) (1055/512)))) (by decide +kernel)

theorem part28 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, false), (6, true), (4, false), (2, true), (0, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (535/256) (659/512) (979/512))) (by decide +kernel)

theorem part29 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, false), (6, true), (4, false), (2, true), (0, true), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (511/256) (47/32) (1045/512)))) (by decide +kernel)

theorem part30 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, false), (6, true), (4, true), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (31/16) (375/256) (1017/512))) (.leaf true (.grouped (507/256) (379/256) (1037/512)))) (by decide +kernel)

theorem part31 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, false), (6, true), (4, true), (2, true), (1, false)]) :=
  sound _ (.leaf true (.grouped (507/256) (723/512) (971/512))) (by decide +kernel)

theorem part32 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, false), (6, true), (4, true), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part33 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, false), (6, true), (4, true), (2, true), (1, true), (6, true), (2, false)]) :=
  sound _ (.leaf true (.grouped (507/256) (361/256) (519/256))) (by decide +kernel)

theorem part34 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, false), (6, true), (4, true), (2, true), (1, true), (6, true), (2, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (1055/512) (39/32) (249/128))) (.leaf true (.grouped (495/256) (11/8) (1037/512)))) (by decide +kernel)

theorem part35 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part36 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (983/512) (19/16) (1047/512))) (.leaf false (.grouped (495/256) (5/4) (133/64)))) (by decide +kernel)

theorem part37 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, false), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part38 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, false), (1, true), (2, false), (6, true), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1007/512) (657/512) (1093/512))) (.leaf false (.grouped (1035/512) (673/512) (543/256)))) (by decide +kernel)

theorem part39 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, false), (1, true), (2, false), (6, true), (0, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (499/256) (161/128) (1049/512))) (.leaf false (.grouped (505/256) (169/128) (521/256)))) (by decide +kernel)

theorem part40 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, false), (1, true), (2, false), (6, true), (0, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (499/256) (19/16) (131/64))) (.leaf false (.grouped (505/256) (5/4) (1041/512)))) (by decide +kernel)

theorem part41 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, false), (1, true), (2, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part42 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, false), (1, true), (2, true), (6, true), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (535/256) (499/512) (977/512))) (.leaf true (.grouped (523/256) (9/8) (1073/512)))) (by decide +kernel)

theorem part43 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, false), (1, true), (2, true), (6, true), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1055/512) (499/512) (123/64))) (.split 2 (.split 0 (.leaf false (.grouped (983/512) (281/256) (529/256))) (.leaf false (.grouped (999/512) (281/256) (525/256)))) (.leaf false (.grouped (1039/512) (279/256) (1051/512))))) (by decide +kernel)

theorem part44 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part45 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, false), (6, true), (2, false), (1, false)]) :=
  sound _ (.leaf true (.grouped (507/256) (657/512) (969/512))) (by decide +kernel)

theorem part46 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, false), (6, true), (2, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part47 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, false), (6, true), (2, false), (1, true), (6, true), (2, false)]) :=
  sound _ (.leaf true (.grouped (515/256) (341/256) (1069/512))) (by decide +kernel)

theorem part48 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, false), (6, true), (2, false), (1, true), (6, true), (2, true)]) :=
  sound _ (.leaf true (.grouped (515/256) (323/256) (267/128))) (by decide +kernel)

theorem part49 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, false), (6, true), (2, true), (1, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part50 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, false), (6, true), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part51 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, false), (6, true), (2, true), (1, true), (6, true), (2, false)]) :=
  sound _ (.leaf true (.grouped (523/256) (305/256) (1069/512))) (by decide +kernel)

theorem part52 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, false), (6, true), (2, true), (1, true), (6, true), (2, true)]) :=
  sound _ (.leaf true (.grouped (523/256) (287/256) (519/256))) (by decide +kernel)

theorem part53 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part54 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, true), (6, true), (2, false), (1, false)]) :=
  sound _ (.leaf true (.grouped (539/256) (299/256) (243/128))) (by decide +kernel)

theorem part55 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, true), (6, true), (2, false), (1, true), (2, false)]) :=
  sound _ (.split 1 (.leaf true (.grouped (539/256) (147/128) (487/256))) (.leaf true (.grouped (507/256) (669/512) (519/256)))) (by decide +kernel)

theorem part56 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, true), (6, true), (2, false), (1, true), (2, true), (1, false)]) :=
  sound _ (.leaf true (.grouped (539/256) (277/256) (487/256))) (by decide +kernel)

theorem part57 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, true), (6, true), (2, false), (1, true), (2, true), (1, true)]) :=
  sound _ (.leaf true (.grouped (507/256) (633/512) (519/256))) (by decide +kernel)

theorem part58 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, true), (6, true), (2, true), (1, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part59 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, true), (6, true), (2, true), (1, true), (1, false)]) :=
  sound _ (.leaf true (.grouped (507/256) (565/512) (1037/512))) (by decide +kernel)

theorem part60 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, false), (6, true), (2, true), (3, true), (4, true), (5, true), (6, true), (2, true), (1, true), (1, true)]) :=
  sound _ (.split 2 (.leaf true (.grouped (507/256) (141/128) (519/256))) (.leaf true (.grouped (507/256) (527/512) (1039/512)))) (by decide +kernel)

theorem part61 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part62 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part63 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part64 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1013/512) (47/32) (509/256))) (.split 0 (.split 4 (.leaf false (.grouped (489/256) (47/32) (503/256))) (.split 4 (.leaf false (.grouped (499/256) (3/2) (129/64))) (.leaf true (.grouped (247/128) (47/32) (257/128))))) (.split 4 (.leaf false (.grouped (1033/512) (47/32) (265/128))) (.split 1 (.leaf false (.grouped (63/32) (755/512) (525/256))) (.split 0 (.leaf false (.grouped (129/64) (749/512) (1023/512))) (.leaf true (.grouped (987/512) (741/512) (255/128)))))))) (by decide +kernel)

theorem part65 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, false), (4, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (505/256) (687/512) (1069/512))) (by decide +kernel)

theorem part66 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, false), (4, false), (1, true)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf true (.firstMoment (421/256))) (.split 2 (.split 0 (.leaf false (.grouped (485/256) (349/256) (1075/512))) (.leaf false (.grouped (507/256) (349/256) (535/256)))) (.split 1 (.leaf false (.grouped (513/256) (695/512) (535/256))) (.split 3 (.leaf true (.grouped (517/256) (707/512) (1069/512))) (.split 5 (.split 0 (.leaf false (.grouped (501/256) (11/8) (1043/512))) (.leaf false (.grouped (505/256) (43/32) (67/32)))) (.leaf false (.grouped (487/256) (709/512) (505/256))))))))) (by decide +kernel)

theorem part67 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, false), (4, true), (4, false), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (491/256) (353/256) (133/64))) (.split 5 (.split 0 (.leaf false (.grouped (503/256) (363/256) (535/256))) (.leaf false (.grouped (501/256) (371/256) (129/64)))) (.leaf false (.grouped (475/256) (731/512) (1003/512))))) (by decide +kernel)

theorem part68 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, false), (4, true), (4, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (507/256) (335/256) (1063/512))) (by decide +kernel)

theorem part69 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, false), (4, true), (4, false), (2, true), (1, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.grouped (503/256) (711/512) (1039/512))) (.split 0 (.leaf false (.grouped (511/256) (719/512) (1051/512))) (.leaf true (.grouped (1011/512) (719/512) (1049/512)))))) (by decide +kernel)

theorem part70 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, false), (4, true), (4, false), (2, true), (1, true), (5, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (487/256) (695/512) (1007/512))) (.split 0 (.leaf false (.grouped (499/256) (695/512) (1035/512))) (.leaf false (.grouped (247/128) (719/512) (1033/512))))) (by decide +kernel)

theorem part71 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, false), (4, true), (4, true), (2, false)]) :=
  sound _ (.split 5 (.split 1 (.leaf false (.grouped (987/512) (351/256) (529/256))) (.split 1 (.leaf false (.grouped (1019/512) (47/32) (1059/512))) (.leaf true (.grouped (255/128) (187/128) (1045/512))))) (.leaf true (.grouped (247/128) (735/512) (997/512)))) (by decide +kernel)

theorem part72 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, false), (4, true), (4, true), (2, true), (1, false)]) :=
  sound _ (.leaf true (.grouped (247/128) (335/256) (265/128))) (by decide +kernel)

theorem part73 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, false), (4, true), (4, true), (2, true), (1, true), (5, false), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 2 (.leaf true (.grouped (509/256) (21/16) (133/64))) (.split 1 (.leaf false (.grouped (509/256) (655/512) (1063/512))) (.leaf true (.grouped (517/256) (683/512) (133/64)))))) (by decide +kernel)

theorem part74 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, false), (4, true), (4, true), (2, true), (1, true), (5, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 1 (.leaf true (.grouped (1053/512) (75/64) (499/256))) (.leaf true (.grouped (1021/512) (693/512) (531/256))))) (by decide +kernel)

theorem part75 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, false), (4, true), (4, true), (2, true), (1, true), (5, true)]) :=
  sound _ (.split 2 (.leaf true (.grouped (247/128) (11/8) (515/256))) (.split 4 (.leaf true (.grouped (501/256) (701/512) (129/64))) (.leaf true (.grouped (989/512) (653/512) (997/512))))) (by decide +kernel)

theorem part76 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, true), (4, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (1017/512) (735/512) (521/256))) (by decide +kernel)

theorem part77 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, true), (4, false), (1, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1025/512) (349/256) (133/64))) (.leaf false (.grouped (251/128) (357/256) (1043/512)))) (by decide +kernel)

theorem part78 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, true), (4, false), (1, true), (2, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (127/64) (661/512) (33/16))) (.split 3 (.split 0 (.leaf false (.grouped (1033/512) (693/512) (531/256))) (.leaf false (.grouped (253/128) (693/512) (1041/512)))) (.split 4 (.leaf false (.grouped (31/16) (693/512) (259/128))) (.split 1 (.leaf false (.grouped (497/256) (663/512) (1063/512))) (.split 0 (.split 0 (.leaf false (.grouped (255/128) (707/512) (1067/512))) (.leaf false (.grouped (2/1) (691/512) (533/256)))) (.leaf false (.grouped (1029/512) (707/512) (1063/512)))))))) (by decide +kernel)

theorem part79 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, true), (4, true), (1, false), (2, false)]) :=
  sound _ (.leaf true (.grouped (1007/512) (369/256) (1049/512))) (by decide +kernel)

theorem part80 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, true), (4, true), (1, false), (2, true), (4, false)]) :=
  sound _ (.leaf true (.grouped (255/128) (363/256) (1053/512))) (by decide +kernel)

theorem part81 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, true), (4, true), (1, false), (2, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1003/512) (351/256) (1051/512))) (.leaf true (.grouped (505/256) (335/256) (131/64)))) (by decide +kernel)

theorem part82 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, true), (4, true), (1, true), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 5 (.split 6 (.leaf false (.exclude 5)) (.split 3 (.leaf true (.grouped (127/64) (731/512) (525/256))) (.split 0 (.split 0 (.leaf false (.grouped (1027/512) (731/512) (1059/512))) (.leaf false (.grouped (999/512) (699/512) (1057/512)))) (.leaf false (.grouped (251/128) (731/512) (1055/512)))))) (.split 3 (.leaf false (.grouped (983/512) (731/512) (987/512))) (.split 0 (.leaf false (.grouped (965/512) (731/512) (497/256))) (.leaf false (.grouped (243/128) (731/512) (991/512))))))) (by decide +kernel)

theorem part83 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, true), (4, true), (1, true), (2, true), (4, false), (5, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.grouped (1029/512) (45/32) (265/128))) (.split 0 (.leaf false (.grouped (513/256) (701/512) (531/256))) (.leaf false (.grouped (1023/512) (709/512) (1043/512)))))) (by decide +kernel)

theorem part84 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, true), (4, true), (1, true), (2, true), (4, false), (5, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 2 (.leaf true (.grouped (2/1) (45/32) (1055/512))) (.split 0 (.leaf true (.grouped (255/128) (701/512) (1057/512))) (.leaf true (.grouped (509/256) (709/512) (523/256)))))) (by decide +kernel)

theorem part85 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, true), (4, true), (1, true), (2, true), (4, false), (5, true)]) :=
  sound _ (.split 5 (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (965/512) (713/512) (1013/512))) (.leaf false (.grouped (993/512) (721/512) (2/1))))) (.leaf true (.grouped (239/128) (45/32) (497/256)))) (by decide +kernel)

theorem part86 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, true), (4, true), (1, true), (2, true), (4, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part87 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, true), (4, true), (1, true), (2, true), (4, true), (5, false), (6, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.split 1 (.leaf true (.grouped (1015/512) (723/512) (259/128))) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.grouped (541/256) (599/512) (987/512))) (.split 3 (.leaf false (.grouped (991/512) (711/512) (511/256))) (.leaf false (.grouped (975/512) (711/512) (1009/512))))))))) (by decide +kernel)

theorem part88 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, true), (4, true), (1, true), (2, true), (4, true), (5, false), (6, true), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 1 (.leaf true (.grouped (1039/512) (699/512) (1053/512))) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.grouped (509/256) (663/512) (987/512))) (.split 0 (.split 0 (.leaf false (.grouped (1005/512) (719/512) (1043/512))) (.leaf false (.grouped (1017/512) (711/512) (1057/512)))) (.leaf false (.grouped (1039/512) (711/512) (1039/512)))))))) (by decide +kernel)

theorem part89 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, false), (2, true), (0, true), (4, true), (1, true), (2, true), (4, true), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.grouped (509/256) (695/512) (985/512))) (.split 5 (.split 6 (.leaf false (.exclude 5)) (.split 0 (.split 0 (.leaf false (.grouped (965/512) (713/512) (497/256))) (.leaf false (.grouped (969/512) (697/512) (993/512)))) (.leaf false (.grouped (1007/512) (713/512) (511/256))))) (.leaf false (.grouped (955/512) (89/64) (991/512)))))) (by decide +kernel)

theorem part90 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (1, true), (2, false)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (467/256))) (.split 0 (.split 2 (.leaf false (.grouped (983/512) (761/512) (499/256))) (.split 3 (.leaf true (.firstMoment (471/256))) (.split 3 (.leaf true (.grouped (247/128) (727/512) (501/256))) (.split 4 (.split 0 (.leaf false (.grouped (485/256) (727/512) (1011/512))) (.leaf false (.grouped (489/256) (663/512) (1009/512)))) (.split 5 (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.grouped (519/256) (665/512) (63/32))) (.leaf false (.grouped (953/512) (761/512) (125/64))))) (.leaf false (.grouped (949/512) (761/512) (121/64)))))))) (.split 2 (.leaf false (.grouped (503/256) (761/512) (495/256))) (.split 4 (.split 0 (.leaf false (.grouped (961/512) (759/512) (1001/512))) (.leaf false (.grouped (251/128) (751/512) (1005/512)))) (.split 3 (.split 0 (.leaf false (.grouped (63/32) (727/512) (991/512))) (.leaf false (.grouped (1019/512) (727/512) (493/256)))) (.split 5 (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (965/512) (761/512) (995/512))) (.leaf false (.grouped (251/128) (729/512) (31/16))))) (.split 0 (.leaf false (.grouped (997/512) (729/512) (497/256))) (.leaf false (.grouped (251/128) (665/512) (31/16)))))))))) (by decide +kernel)

theorem part91 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part92 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part93 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part94 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, false), (2, true), (2, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part95 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, false), (2, true), (2, true), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part96 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, false), (2, true), (2, true), (1, true), (2, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 3 (.leaf true (.firstMoment (1907/1024))) (.split 6 (.leaf false (.secondMoment (497/256))) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.split 5 (.split 4 (.leaf false (.secondMoment (495/256))) (.split 0 (.leaf false (.secondMoment (497/256))) (.leaf false (.secondMoment (495/256))))) (.leaf false (.secondMoment (59/32)))) (.split 5 (.split 6 (.leaf false (.secondMoment (123/64))) (.split 3 (.split 0 (.leaf false (.secondMoment (485/256))) (.leaf false (.secondMoment (483/256)))) (.split 4 (.leaf false (.secondMoment (123/64))) (.split 0 (.leaf false (.secondMoment (493/256))) (.leaf false (.secondMoment (491/256))))))) (.split 0 (.leaf false (.secondMoment (117/64))) (.leaf false (.secondMoment (117/64))))))))))) (by decide +kernel)

theorem part97 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part98 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part99 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, false), (6, true), (6, true), (2, false), (1, true), (2, false), (4, false), (0, false), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
