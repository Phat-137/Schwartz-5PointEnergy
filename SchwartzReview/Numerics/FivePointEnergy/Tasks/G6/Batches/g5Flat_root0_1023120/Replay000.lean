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

theorem part0 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, false), (3, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, false), (3, true), (3, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, false), (3, true), (3, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.secondMoment (499/256))) (.leaf false (.secondMoment (247/128)))) (.leaf true (.secondMoment (487/256)))) (by decide +kernel)

theorem part3 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, false), (3, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part4 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, false), (3, true), (3, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part5 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, false), (3, true), (3, true), (1, false)]) :=
  sound _ (.leaf false (.secondMoment (531/256))) (by decide +kernel)

theorem part6 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, false), (3, true), (3, true), (1, true), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.secondMoment (259/128))) (.leaf true (.secondMoment (131/64))))) (by decide +kernel)

theorem part7 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, false), (3, true), (3, true), (1, true), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 5)) (.leaf true (.secondMoment (257/128)))) (by decide +kernel)

theorem part8 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, true), (5, false), (4, false), (3, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (233/128) (783/512) (965/512))) (by decide +kernel)

theorem part9 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, true), (5, false), (4, false), (3, false), (1, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (59/32) (97/64) (1059/512))) (by decide +kernel)

theorem part10 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, true), (5, false), (4, false), (3, false), (1, true), (4, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part11 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, true), (5, false), (4, false), (3, false), (1, true), (4, true), (6, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (945/512) (51/32) (517/256))) (by decide +kernel)

theorem part12 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, true), (5, false), (4, false), (3, false), (1, true), (4, true), (6, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (969/512) (813/512) (519/256))) (.leaf false (.grouped (961/512) (781/512) (525/256)))) (by decide +kernel)

theorem part13 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, true), (5, false), (4, false), (3, true), (6, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf true (.grouped (883/512) (23/16) (1089/512))) (.leaf true (.grouped (899/512) (747/512) (135/64)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part14 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, true), (5, false), (4, false), (3, true), (6, true), (4, false)]) :=
  sound _ (.leaf true (.grouped (923/512) (409/256) (1077/512))) (by decide +kernel)

theorem part15 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, true), (5, false), (4, false), (3, true), (6, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 4 (.split 0 (.leaf true (.secondMoment (515/256))) (.leaf true (.grouped (869/512) (199/128) (995/512)))) (.leaf true (.secondMoment (485/256))))) (by decide +kernel)

theorem part16 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, true), (5, false), (4, true)]) :=
  sound _ (.split 3 (.leaf true (.secondMoment (251/128))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part17 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, true), (5, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (425/256) (803/512) (481/256))) (by decide +kernel)

theorem part18 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, true), (5, true), (1, true), (4, false), (1, false)]) :=
  sound _ (.leaf true (.grouped (441/256) (365/256) (973/512))) (by decide +kernel)

theorem part19 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, true), (5, true), (1, true), (4, false), (1, true), (6, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (463/256) (191/128) (521/256))) (by decide +kernel)

theorem part20 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, true), (5, true), (1, true), (4, false), (1, true), (6, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (445/256) (203/128) (1019/512))) (.leaf true (.grouped (445/256) (753/512) (1065/512)))) (by decide +kernel)

theorem part21 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, true), (5, true), (1, true), (4, false), (1, true), (6, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (233/128) (801/512) (521/256))) (by decide +kernel)

theorem part22 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, true), (5, true), (1, true), (4, false), (1, true), (6, true), (3, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (213/128) (783/512) (251/128))) (.leaf true (.grouped (867/512) (395/256) (1061/512)))) (by decide +kernel)

theorem part23 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, false), (6, true), (5, true), (1, true), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.secondMoment (121/64))) (.leaf true (.grouped (473/256) (825/512) (129/64)))) (by decide +kernel)

theorem part24 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, false), (3, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (237/128) (775/512) (521/256))) (by decide +kernel)

theorem part25 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, false), (3, false), (1, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (1685/1024))) (by decide +kernel)

theorem part26 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, false), (3, false), (1, true), (4, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part27 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, false), (3, false), (1, true), (4, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part28 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, false), (3, false), (1, true), (4, true), (6, true), (6, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (937/512) (725/512) (521/256))) (.leaf false (.grouped (953/512) (725/512) (259/128)))) (by decide +kernel)

theorem part29 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, false), (3, false), (1, true), (4, true), (6, true), (6, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (945/512) (337/256) (1039/512))) (by decide +kernel)

theorem part30 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, false), (3, true), (3, false), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.grouped (231/128) (191/128) (1133/512)))) (by decide +kernel)

theorem part31 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, false), (3, true), (3, false), (4, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part32 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, false), (3, true), (3, false), (4, true), (4, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part33 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, false), (3, true), (3, false), (4, true), (4, false), (6, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (939/512) (181/128) (561/256))) (.leaf false (.grouped (477/256) (181/128) (275/128)))) (by decide +kernel)

theorem part34 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, false), (3, true), (3, false), (4, true), (4, true), (4, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part35 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, false), (3, true), (3, false), (4, true), (4, true), (4, false), (1, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (427/256) (353/256) (1055/512))) (.leaf false (.grouped (869/512) (353/256) (1049/512)))) (.leaf false (.secondMoment (209/128)))) (by decide +kernel)

theorem part36 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, false), (3, true), (3, false), (4, true), (4, true), (4, true)]) :=
  sound _ (.leaf false (.secondMoment (435/256))) (by decide +kernel)

theorem part37 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, false), (3, true), (3, true), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (255/128))) (.split 6 (.split 0 (.leaf false (.secondMoment (485/256))) (.leaf false (.secondMoment (121/64)))) (.leaf false (.grouped (443/256) (177/128) (1133/512))))) (by decide +kernel)

theorem part38 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, false), (3, true), (3, true), (4, true), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 4 (.leaf false (.secondMoment (449/256))) (.leaf false (.firstMoment (783/512))))) (by decide +kernel)

theorem part39 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, false), (3, true), (3, true), (4, true), (4, true)]) :=
  sound _ (.leaf false (.secondMoment (429/256))) (by decide +kernel)

theorem part40 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, false), (4, true)]) :=
  sound _ (.split 3 (.leaf true (.grouped (981/512) (779/512) (257/128))) (.leaf false (.firstMoment (195/128)))) (by decide +kernel)

theorem part41 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, true), (4, false), (0, false), (1, false)]) :=
  sound _ (.leaf true (.grouped (875/512) (93/64) (1023/512))) (by decide +kernel)

theorem part42 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, true), (4, false), (0, false), (1, true), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (431/256))) (.leaf false (.grouped (455/256) (737/512) (1037/512)))) (by decide +kernel)

theorem part43 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, true), (4, false), (0, false), (1, true), (4, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part44 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, true), (4, false), (0, false), (1, true), (4, true), (6, true), (2, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (937/512) (363/256) (973/512))) (by decide +kernel)

theorem part45 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, true), (4, false), (0, false), (1, true), (4, true), (6, true), (2, false), (3, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (919/512) (789/512) (1055/512))) (.leaf false (.grouped (903/512) (747/512) (265/128)))) (by decide +kernel)

theorem part46 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, true), (4, false), (0, false), (1, true), (4, true), (6, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (463/256) (641/512) (247/128))) (.leaf false (.grouped (479/256) (341/256) (1053/512)))) (by decide +kernel)

theorem part47 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, true), (4, false), (0, true), (3, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part48 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, true), (4, false), (0, true), (3, false), (6, true)]) :=
  sound _ (.split 2 (.leaf true (.grouped (235/128) (745/512) (517/256))) (.leaf false (.grouped (235/128) (181/128) (65/32)))) (by decide +kernel)

theorem part49 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, true), (4, false), (0, true), (3, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (835/512) (797/512) (1029/512))) (by decide +kernel)

theorem part50 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, true), (4, false), (0, true), (3, true), (1, true), (4, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (947/512) (371/256) (279/128))) (.leaf false (.firstMoment (1541/1024)))) (by decide +kernel)

theorem part51 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, true), (4, false), (0, true), (3, true), (1, true), (4, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part52 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, true), (4, false), (0, true), (3, true), (1, true), (4, true), (6, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (909/512) (177/128) (531/256))) (.leaf false (.grouped (941/512) (657/512) (1011/512)))) (by decide +kernel)

theorem part53 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, true), (4, false), (0, true), (3, true), (1, true), (4, true), (6, true), (6, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (887/512) (745/512) (1059/512))) (.leaf false (.grouped (887/512) (347/256) (1007/512)))) (by decide +kernel)

theorem part54 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, false), (6, true), (2, true), (5, true), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (977/512) (97/64) (129/64))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (425/256))))) (by decide +kernel)

theorem part55 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, false), (3, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part56 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, false), (3, true), (3, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part57 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, false), (3, true), (3, true), (1, false)]) :=
  sound _ (.leaf false (.secondMoment (257/128))) (by decide +kernel)

theorem part58 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, false), (3, true), (3, true), (1, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (127/64))) (.leaf false (.secondMoment (505/256))))) (by decide +kernel)

theorem part59 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, false), (3, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part60 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, false), (3, true), (3, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part61 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, false), (3, true), (3, true), (1, false)]) :=
  sound _ (.leaf false (.secondMoment (263/128))) (by decide +kernel)

theorem part62 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, false), (3, true), (3, true), (1, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (133/64))) (.split 0 (.leaf false (.secondMoment (133/64))) (.leaf false (.secondMoment (33/16))))) (by decide +kernel)

theorem part63 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, false), (3, true), (3, true), (1, true), (2, true), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (33/16)))) (by decide +kernel)

theorem part64 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, false), (3, true), (3, true), (1, true), (2, true), (6, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.secondMoment (529/256))) (.leaf false (.secondMoment (525/256)))) (.leaf false (.secondMoment (517/256)))) (by decide +kernel)

theorem part65 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, false), (1, false)]) :=
  sound _ (.leaf true (.grouped (55/32) (741/512) (239/128))) (by decide +kernel)

theorem part66 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, false), (1, true), (2, false), (3, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (955/512) (805/512) (511/256))) (.leaf false (.grouped (485/256) (805/512) (1019/512)))) (by decide +kernel)

theorem part67 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, false), (1, true), (2, false), (3, false), (4, true)]) :=
  sound _ (.leaf false (.secondMoment (255/128))) (by decide +kernel)

theorem part68 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, false), (1, true), (2, false), (3, true), (4, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (857/512) (805/512) (531/256))) (.split 3 (.split 0 (.leaf false (.grouped (227/128) (781/512) (527/256))) (.leaf false (.grouped (461/256) (805/512) (1027/512)))) (.leaf true (.secondMoment (247/128))))) (by decide +kernel)

theorem part69 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, false), (1, true), (2, false), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part70 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, false), (1, true), (2, true), (4, false), (3, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part71 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, false), (1, true), (2, true), (4, false), (3, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (485/256) (791/512) (521/256))) (by decide +kernel)

theorem part72 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, false), (1, true), (2, true), (4, false), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (889/512) (197/128) (1099/512))) (by decide +kernel)

theorem part73 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, false), (1, true), (2, true), (4, false), (3, true), (4, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part74 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, false), (1, true), (2, true), (4, false), (3, true), (4, true), (6, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.grouped (219/128) (775/512) (1043/512))) (.leaf false (.grouped (445/256) (775/512) (61/32)))) (.leaf false (.secondMoment (123/64)))) (by decide +kernel)

theorem part75 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, false), (1, true), (2, true), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (503/256))) (.leaf false (.firstMoment (1587/1024)))) (by decide +kernel)

theorem part76 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (55/32) (835/512) (239/128))) (by decide +kernel)

theorem part77 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, true), (1, true), (2, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (481/256) (825/512) (2/1))) (by decide +kernel)

theorem part78 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, true), (1, true), (2, false), (3, true), (4, false)]) :=
  sound _ (.split 6 (.leaf true (.grouped (55/32) (401/256) (131/64))) (.leaf true (.grouped (873/512) (775/512) (1013/512)))) (by decide +kernel)

theorem part79 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, true), (1, true), (2, false), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part80 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, true), (1, true), (2, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (955/512) (777/512) (1029/512))) (.leaf false (.grouped (485/256) (777/512) (1025/512)))) (by decide +kernel)

theorem part81 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, true), (1, true), (2, true), (3, true), (4, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (215/128) (777/512) (523/256))) (.leaf false (.grouped (437/256) (777/512) (521/256)))) (by decide +kernel)

theorem part82 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, true), (1, true), (2, true), (3, true), (4, false), (3, true)]) :=
  sound _ (.split 6 (.leaf false (.grouped (7/4) (395/256) (265/128))) (.split 0 (.leaf false (.grouped (853/512) (795/512) (997/512))) (.leaf false (.grouped (867/512) (795/512) (993/512))))) (by decide +kernel)

theorem part83 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, false), (6, true), (5, true), (1, true), (2, true), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (99/64))) (by decide +kernel)

theorem part84 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (955/512) (379/256) (1007/512))) (.leaf false (.grouped (485/256) (379/256) (1003/512)))) (by decide +kernel)

theorem part85 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, false), (3, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (7/4) (377/256) (1039/512))) (.leaf false (.grouped (815/512) (361/256) (517/256)))) (by decide +kernel)

theorem part86 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, false), (3, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (425/256) (759/512) (1065/512))) (.leaf false (.grouped (865/512) (759/512) (1029/512)))) (by decide +kernel)

theorem part87 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, false), (4, false), (3, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (1677/1024))) (by decide +kernel)

theorem part88 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, false), (4, false), (3, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part89 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, false), (4, false), (3, false), (4, true), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part90 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, false), (4, false), (3, false), (4, true), (6, true), (2, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (967/512) (677/512) (1055/512))) (by decide +kernel)

theorem part91 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, false), (4, false), (3, false), (4, true), (6, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (117/64) (655/512) (513/256))) (.leaf false (.grouped (475/256) (655/512) (1021/512)))) (by decide +kernel)

theorem part92 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, false), (4, false), (3, true), (4, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (923/512) (675/512) (555/256))) (.leaf false (.grouped (469/256) (643/512) (1073/512)))) (by decide +kernel)

theorem part93 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, false), (4, false), (3, true), (4, false), (3, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (119/64))) (.leaf false (.grouped (229/128) (177/128) (545/256)))) (by decide +kernel)

theorem part94 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, false), (4, false), (3, true), (4, true), (4, false), (3, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part95 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, false), (4, false), (3, true), (4, true), (4, false), (3, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (889/512) (177/128) (547/256))) (.leaf false (.grouped (113/64) (177/128) (1057/512)))) (by decide +kernel)

theorem part96 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, false), (4, false), (3, true), (4, true), (4, false), (3, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (439/256))) (.leaf false (.firstMoment (1549/1024))))) (by decide +kernel)

theorem part97 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, false), (4, false), (3, true), (4, true), (4, true), (3, false)]) :=
  sound _ (.split 4 (.split 2 (.leaf false (.grouped (923/512) (369/256) (259/128))) (.leaf false (.firstMoment (1537/1024)))) (.leaf false (.firstMoment (1547/1024)))) (by decide +kernel)

theorem part98 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, false), (4, false), (3, true), (4, true), (4, true), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part99 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, false), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (975/512) (187/128) (1017/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part100 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, true), (3, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part101 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, true), (3, false), (6, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (949/512) (679/512) (1039/512))) (.leaf false (.grouped (241/128) (679/512) (517/256)))) (by decide +kernel)

theorem part102 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, true), (3, false), (6, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (955/512) (715/512) (1039/512))) (.leaf false (.grouped (485/256) (715/512) (517/256)))) (by decide +kernel)

theorem part103 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, true), (3, true), (4, false), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (209/128))) (.split 0 (.leaf false (.grouped (227/128) (697/512) (1095/512))) (.leaf false (.grouped (923/512) (665/512) (545/256))))) (by decide +kernel)

theorem part104 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, true), (3, true), (4, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part105 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, true), (3, true), (4, false), (4, true), (6, true), (2, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (231/128) (177/128) (1057/512))) (.leaf false (.grouped (907/512) (177/128) (263/128)))) (by decide +kernel)

theorem part106 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, true), (3, true), (4, false), (4, true), (6, true), (2, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (435/256) (745/512) (527/256))) (.leaf false (.grouped (213/128) (745/512) (525/256)))) (by decide +kernel)

theorem part107 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, true), (3, true), (4, false), (4, true), (6, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (475/256) (181/128) (1087/512))) (.leaf false (.grouped (225/128) (181/128) (541/256)))) (by decide +kernel)

theorem part108 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, false), (0, true), (6, true), (2, true), (1, true), (5, true), (3, true), (4, true)]) :=
  sound _ (.leaf false (.secondMoment (109/64))) (by decide +kernel)

theorem part109 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (237/128))) (by decide +kernel)

theorem part110 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, true), (6, true), (2, false), (3, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (1647/1024))) (by decide +kernel)

theorem part111 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, true), (6, true), (2, false), (3, false), (1, true), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (809/512))) (.split 0 (.split 0 (.leaf false (.secondMoment (233/128))) (.leaf false (.secondMoment (465/256)))) (.leaf false (.secondMoment (231/128))))) (by decide +kernel)

theorem part112 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, true), (6, true), (2, false), (3, false), (1, true), (3, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part113 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, true), (6, true), (2, false), (3, false), (1, true), (3, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (477/256) (81/64) (271/128))) (.leaf false (.grouped (121/64) (75/64) (1039/512)))) (by decide +kernel)

theorem part114 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, true), (6, true), (2, false), (3, true), (4, false), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (1749/1024))) (.split 0 (.leaf false (.grouped (891/512) (365/256) (1047/512))) (.leaf false (.grouped (825/512) (365/256) (519/256))))) (by decide +kernel)

theorem part115 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, true), (6, true), (2, false), (3, true), (4, false), (1, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (799/512))) (by decide +kernel)

theorem part116 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, true), (6, true), (2, false), (3, true), (4, false), (1, true), (4, true), (4, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (111/64))) (.leaf false (.firstMoment (1655/1024)))) (by decide +kernel)

theorem part117 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, true), (6, true), (2, false), (3, true), (4, false), (1, true), (4, true), (4, false), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (1613/1024))) (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part118 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, true), (6, true), (2, false), (3, true), (4, false), (1, true), (4, true), (4, true), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (447/256))) (.split 5 (.leaf false (.secondMoment (429/256))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part119 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, true), (6, true), (2, false), (3, true), (4, false), (1, true), (4, true), (4, true), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (983/512) (655/512) (1127/512))) (.leaf false (.grouped (949/512) (655/512) (557/256))))) (by decide +kernel)

theorem part120 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, true), (6, true), (2, false), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part121 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, false), (2, true), (6, true), (2, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (1619/1024))) (.split 0 (.leaf false (.secondMoment (219/128))) (.leaf false (.firstMoment (813/512))))) (by decide +kernel)

theorem part122 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part123 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, false), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part124 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, false), (2, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (971/512) (829/512) (1033/512))) (by decide +kernel)

theorem part125 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, false), (2, true), (4, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part126 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, false), (2, true), (4, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (971/512) (379/256) (987/512))) (.leaf false (.secondMoment (27/16)))) (by decide +kernel)

theorem part127 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, false), (2, true), (4, true)]) :=
  sound _ (.leaf false (.secondMoment (481/256))) (by decide +kernel)

theorem part128 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part129 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, false), (6, true), (5, false), (4, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (479/256) (805/512) (1009/512))) (.leaf false (.grouped (1017/512) (805/512) (251/128)))) (by decide +kernel)

theorem part130 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, false), (6, true), (5, false), (4, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (971/512) (777/512) (501/256))) (by decide +kernel)

theorem part131 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, false), (6, true), (5, false), (4, false), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part132 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, false), (6, true), (5, false), (4, false), (2, true), (1, true), (6, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (223/128))) (by decide +kernel)

theorem part133 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, false), (6, true), (5, false), (4, false), (2, true), (1, true), (6, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1003/512) (379/256) (509/256))) (.leaf false (.grouped (1029/512) (379/256) (1011/512)))) (by decide +kernel)

theorem part134 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, false), (6, true), (5, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (489/256))) (.leaf false (.secondMoment (481/256)))) (by decide +kernel)

theorem part135 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, false), (6, true), (5, true), (0, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (495/256) (825/512) (1017/512))) (by decide +kernel)

theorem part136 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, false), (6, true), (5, true), (0, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (479/256) (777/512) (1015/512))) (by decide +kernel)

theorem part137 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, false), (6, true), (5, true), (0, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (1017/512) (761/512) (253/128))) (by decide +kernel)

theorem part138 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, false), (6, true), (5, true), (0, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (985/512) (777/512) (1009/512))) (by decide +kernel)

theorem part139 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, false), (5, false), (4, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (1667/1024))) (by decide +kernel)

theorem part140 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, false), (5, false), (4, false), (4, true), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (971/512) (729/512) (1017/512))) (.leaf false (.secondMoment (225/128)))) (by decide +kernel)

theorem part141 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, false), (5, false), (4, false), (4, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part142 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, false), (5, false), (4, false), (4, true), (1, true), (6, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (987/512) (179/128) (519/256))) (by decide +kernel)

theorem part143 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, false), (5, false), (4, false), (4, true), (1, true), (6, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (971/512) (315/256) (505/256))) (by decide +kernel)

theorem part144 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, false), (5, false), (4, true)]) :=
  sound _ (.leaf false (.grouped (259/128) (179/128) (63/32))) (by decide +kernel)

theorem part145 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, false), (5, true), (4, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part146 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, false), (5, true), (4, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part147 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, false), (5, true), (4, false), (4, true), (6, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (971/512) (379/256) (253/128))) (by decide +kernel)

theorem part148 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, false), (5, true), (4, false), (4, true), (6, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (1003/512) (169/128) (127/64))) (by decide +kernel)

theorem part149 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, false), (5, true), (4, true)]) :=
  sound _ (.leaf false (.grouped (259/128) (735/512) (1017/512))) (by decide +kernel)

theorem part150 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, true), (4, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (101/64))) (by decide +kernel)

theorem part151 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, true), (4, false), (4, true), (5, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (991/512) (705/512) (1013/512))) (.leaf false (.secondMoment (223/128)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
