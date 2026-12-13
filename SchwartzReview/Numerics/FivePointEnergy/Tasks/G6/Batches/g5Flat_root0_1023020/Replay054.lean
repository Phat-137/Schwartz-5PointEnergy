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

theorem part2583 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, true), (1, false), (3, false), (2, false), (0, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1079/512) (335/256) (2/1))) (.leaf false (.grouped (273/128) (335/256) (255/128)))) (by decide +kernel)

theorem part2584 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, true), (1, false), (3, false), (2, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (1079/512) (43/32) (505/256))) (by decide +kernel)

theorem part2585 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, true), (1, false), (3, false), (2, true), (0, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2586 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, true), (1, false), (3, false), (2, true), (0, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1079/512) (663/512) (509/256))) (.leaf false (.grouped (273/128) (663/512) (1013/512)))) (by decide +kernel)

theorem part2587 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, true), (1, false), (3, false), (2, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (1079/512) (653/512) (1001/512))) (by decide +kernel)

theorem part2588 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, true), (1, false), (3, true), (2, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (1133/512) (353/256) (953/512))) (by decide +kernel)

theorem part2589 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, true), (1, false), (3, true), (2, false), (1, true), (0, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (2/1) (705/512) (523/256))) (by decide +kernel)

theorem part2590 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, true), (1, false), (3, true), (2, false), (1, true), (0, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (2/1) (355/256) (257/128))) (by decide +kernel)

theorem part2591 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, true), (1, false), (3, true), (2, false), (1, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (525/256) (367/256) (255/128))) (by decide +kernel)

theorem part2592 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, true), (1, false), (3, true), (2, true), (0, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2593 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, true), (1, false), (3, true), (2, true), (0, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1017/512) (663/512) (531/256))) (.leaf false (.grouped (1063/512) (663/512) (1025/512)))) (by decide +kernel)

theorem part2594 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, false), (2, true), (1, false), (3, true), (2, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (269/128) (685/512) (1019/512))) (.leaf false (.grouped (1089/512) (685/512) (951/512)))) (by decide +kernel)

theorem part2595 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.grouped (535/256) (55/32) (247/128))) (.leaf false (.grouped (519/256) (411/256) (263/128)))) (.leaf false (.grouped (133/64) (833/512) (1047/512)))) (by decide +kernel)

theorem part2596 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, true), (1, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (541/256) (757/512) (511/256))) (by decide +kernel)

theorem part2597 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, true), (1, false), (2, true), (1, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (535/256) (755/512) (521/256))) (.leaf false (.grouped (137/64) (819/512) (487/256)))) (by decide +kernel)

theorem part2598 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, true), (1, false), (2, true), (1, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (535/256) (187/128) (129/64))) (.leaf false (.grouped (137/64) (187/128) (963/512)))) (by decide +kernel)

theorem part2599 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, true), (1, true), (2, false)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.grouped (1085/512) (25/16) (993/512))) (.split 3 (.leaf false (.grouped (129/64) (25/16) (499/256))) (.leaf false (.grouped (1017/512) (97/64) (125/64))))) (.leaf false (.grouped (133/64) (25/16) (987/512)))) (by decide +kernel)

theorem part2600 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, true), (1, true), (2, true), (2, false), (3, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (1079/512) (701/512) (985/512))) (.leaf false (.grouped (273/128) (725/512) (491/256)))) (.leaf false (.grouped (1111/512) (789/512) (61/32)))) (by decide +kernel)

theorem part2601 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, true), (1, true), (2, true), (2, false), (3, true), (6, false)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.grouped (2/1) (729/512) (525/256))) (.split 5 (.split 0 (.leaf false (.grouped (1017/512) (177/128) (497/256))) (.leaf false (.grouped (1063/512) (185/128) (495/256)))) (.leaf false (.grouped (2/1) (751/512) (477/256))))) (.leaf false (.grouped (541/256) (693/512) (979/512)))) (by decide +kernel)

theorem part2602 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, true), (1, true), (2, true), (2, false), (3, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (33/16) (763/512) (993/512))) (.leaf false (.grouped (573/256) (827/512) (989/512)))) (by decide +kernel)

theorem part2603 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1085/512) (683/512) (1037/512))) (.split 0 (.leaf false (.grouped (1049/512) (715/512) (1051/512))) (.leaf false (.grouped (1063/512) (715/512) (983/512))))) (by decide +kernel)

theorem part2604 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, true), (1, true), (2, true), (2, true), (1, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (133/64) (715/512) (515/256))) (by decide +kernel)

theorem part2605 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, true), (1, true), (2, true), (2, true), (1, true), (5, false), (3, false)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (1085/512) (713/512) (245/128))) (.split 0 (.leaf false (.grouped (1079/512) (11/8) (489/256))) (.leaf false (.grouped (289/128) (21/16) (973/512))))) (.leaf false (.grouped (1175/512) (693/512) (969/512)))) (by decide +kernel)

theorem part2606 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, true), (1, true), (2, true), (2, true), (1, true), (5, false), (3, true), (6, false)]) :=
  sound _ (.split 0 (.split 2 (.split 3 (.leaf false (.grouped (129/64) (89/64) (123/64))) (.split 0 (.leaf false (.grouped (521/256) (93/64) (993/512))) (.leaf false (.grouped (35/16) (85/64) (247/128))))) (.split 0 (.split 3 (.leaf false (.grouped (1057/512) (703/512) (983/512))) (.split 0 (.leaf false (.grouped (1007/512) (735/512) (991/512))) (.leaf false (.grouped (523/256) (703/512) (989/512))))) (.leaf false (.grouped (1031/512) (703/512) (245/128))))) (.leaf false (.grouped (525/256) (723/512) (487/256)))) (by decide +kernel)

theorem part2607 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, true), (1, true), (2, true), (2, true), (1, true), (5, false), (3, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (33/16) (365/256) (495/256))) (.leaf false (.grouped (573/256) (365/256) (983/512)))) (by decide +kernel)

theorem part2608 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, true), (1, true), (2, true), (2, true), (1, true), (5, true), (0, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1085/512) (355/256) (959/512))) (.split 6 (.split 0 (.leaf false (.grouped (1017/512) (367/256) (953/512))) (.leaf false (.grouped (1063/512) (335/256) (245/128)))) (.leaf false (.grouped (35/16) (739/512) (247/128))))) (by decide +kernel)

theorem part2609 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, false), (6, true), (1, true), (2, true), (2, true), (1, true), (5, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (529/256) (351/256) (485/256))) (.leaf false (.grouped (551/256) (351/256) (483/256)))) (by decide +kernel)

theorem part2610 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, true), (6, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2611 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, true), (6, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2612 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, true), (6, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (519/256) (373/256) (903/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2613 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, false), (5, true), (6, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (513/256) (783/512) (437/256))) (by decide +kernel)

theorem part2614 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, true), (5, true), (6, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2615 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, true), (5, true), (6, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2616 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, true), (5, true), (6, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (531/256) (373/256) (859/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2617 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, false), (3, true), (4, true), (5, true), (6, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2618 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, true), (1, true), (3, true), (4, false), (5, false), (2, true), (6, false), (6, false)]) :=
  sound _ (.split 6 (.split 5 (.split 1 (.leaf false (.secondMoment (505/256))) (.leaf false (.secondMoment (121/64)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2619 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, true), (1, true), (3, true), (4, false), (5, false), (2, true), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2620 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, true), (1, true), (3, true), (4, false), (5, false), (2, true), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2621 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, true), (1, true), (3, true), (4, false), (5, true), (6, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2622 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, true), (1, true), (3, true), (4, false), (5, true), (6, true), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2623 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, true), (1, true), (2, true), (1, true), (3, true), (4, false), (5, true), (6, true), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2624 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2625 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, false), (2, false), (2, false), (3, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2626 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, false), (2, false), (2, false), (3, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2627 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, false), (2, false), (2, false), (3, true), (4, true), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.split 2 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2628 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, false), (2, false), (2, false), (3, true), (4, true), (4, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2629 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, false), (2, false), (2, false), (3, true), (4, true), (4, true), (1, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (1153/512) (727/512) (15/8))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2630 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, false), (2, false), (2, true), (3, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2631 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, false), (2, false), (2, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2632 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, false), (2, false), (2, true), (3, true), (4, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2633 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, false), (2, false), (2, true), (3, true), (4, true), (1, true), (0, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 4 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2634 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, false), (2, false), (2, true), (3, true), (4, true), (1, true), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2635 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, false), (2, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2636 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, false), (0, false), (3, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (205/128))) (by decide +kernel)

theorem part2637 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, false), (0, false), (3, false), (4, false), (6, true), (5, false), (1, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 2 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2638 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, false), (0, false), (3, false), (4, false), (6, true), (5, false), (1, true), (0, false), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (1175/512) (619/512) (453/256)))) (by decide +kernel)

theorem part2639 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, false), (0, false), (3, false), (4, false), (6, true), (5, false), (1, true), (0, false), (2, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 6 (.leaf false (.firstMoment (1601/1024))) (.split 2 (.split 0 (.leaf false (.grouped (1125/512) (607/512) (225/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (211/128)))))) (by decide +kernel)

theorem part2640 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, false), (0, false), (3, false), (4, false), (6, true), (5, false), (1, true), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2641 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, false), (0, false), (3, false), (4, false), (6, true), (5, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2642 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, false), (0, false), (3, false), (4, true), (5, false)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.firstMoment (3/2))) (.split 4 (.split 0 (.leaf false (.secondMoment (101/64))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2643 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, false), (0, false), (3, false), (4, true), (5, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2644 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, false), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.secondMoment (401/256))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2645 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (3, false)]) :=
  sound _ (.leaf false (.secondMoment (215/128))) (by decide +kernel)

theorem part2646 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (3, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1671/1024))) (by decide +kernel)

theorem part2647 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (3, true), (6, true), (2, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (217/128))))) (by decide +kernel)

theorem part2648 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (3, true), (6, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1673/1024))) (by decide +kernel)

theorem part2649 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (447/256))) (.leaf false (.firstMoment (407/256)))) (by decide +kernel)

theorem part2650 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (3, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1777/1024))) (by decide +kernel)

theorem part2651 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (3, true), (6, true), (2, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (447/256))) (.leaf false (.firstMoment (1613/1024)))) (by decide +kernel)

theorem part2652 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (3, true), (6, true), (2, false), (4, true)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.secondMoment (467/256))) (.split 0 (.leaf false (.secondMoment (117/64))) (.leaf false (.secondMoment (29/16))))) (.leaf false (.secondMoment (227/128)))) (by decide +kernel)

theorem part2653 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (3, true), (6, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (903/512))) (by decide +kernel)

theorem part2654 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, false), (0, true)]) :=
  sound _ (.leaf false (.secondMoment (427/256))) (by decide +kernel)

theorem part2655 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, true), (0, false), (3, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (1693/1024))) (.split 2 (.split 0 (.split 1 (.leaf false (.secondMoment (55/32))) (.leaf false (.secondMoment (107/64)))) (.leaf false (.firstMoment (1557/1024)))) (.leaf false (.firstMoment (831/512))))) (by decide +kernel)

theorem part2656 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (117/64))) (by decide +kernel)

theorem part2657 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (2, false), (4, false), (1, false)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.secondMoment (227/128))) (.split 0 (.leaf false (.secondMoment (29/16))) (.leaf false (.firstMoment (867/512))))) (.leaf false (.secondMoment (455/256)))) (by decide +kernel)

theorem part2658 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (2, false), (4, false), (1, true), (0, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (55/32))) (.split 5 (.leaf false (.secondMoment (113/64))) (.split 0 (.leaf false (.secondMoment (217/128))) (.leaf false (.firstMoment (829/512)))))) (by decide +kernel)

theorem part2659 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (2, false), (4, false), (1, true), (0, true)]) :=
  sound _ (.leaf false (.secondMoment (55/32))) (by decide +kernel)

theorem part2660 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (2, false), (4, true), (1, false), (0, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (447/256))) (.split 1 (.leaf false (.secondMoment (465/256))) (.split 0 (.leaf false (.secondMoment (461/256))) (.leaf false (.secondMoment (229/128)))))) (by decide +kernel)

theorem part2661 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (2, false), (4, true), (1, false), (0, true)]) :=
  sound _ (.leaf false (.secondMoment (447/256))) (by decide +kernel)

theorem part2662 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (2, false), (4, true), (1, true), (0, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (217/128))) (.split 2 (.split 6 (.leaf false (.firstMoment (1749/1024))) (.split 0 (.split 5 (.leaf false (.secondMoment (223/128))) (.leaf false (.secondMoment (211/128)))) (.leaf false (.secondMoment (439/256))))) (.leaf false (.secondMoment (453/256))))) (by decide +kernel)

theorem part2663 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (2, false), (4, true), (1, true), (0, true)]) :=
  sound _ (.leaf false (.secondMoment (433/256))) (by decide +kernel)

theorem part2664 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, true), (0, false), (3, true), (6, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (465/256))) (by decide +kernel)

theorem part2665 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, false), (1, true), (2, true), (1, true), (0, true)]) :=
  sound _ (.leaf false (.secondMoment (209/128))) (by decide +kernel)

theorem part2666 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, true), (0, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2667 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, true), (0, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2668 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, false), (5, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2669 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, true), (1, false), (2, false), (2, false), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2670 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, true), (1, false), (2, false), (2, false), (4, true), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2671 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, true), (1, false), (2, false), (2, false), (4, true), (3, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2672 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, true), (1, false), (2, false), (2, false), (4, true), (3, true), (1, true)]) :=
  sound _ (.split 0 (.split 6 (.split 5 (.split 0 (.leaf false (.grouped (143/64) (777/512) (999/512))) (.leaf false (.grouped (1167/512) (777/512) (467/256)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (1123/512) (457/256) (257/128)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2673 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, true), (1, false), (2, false), (2, true), (3, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2674 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, true), (1, false), (2, false), (2, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2675 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, true), (1, false), (2, false), (2, true), (3, true), (4, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2676 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, true), (1, false), (2, false), (2, true), (3, true), (4, true), (1, true), (2, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (139/64) (397/256) (995/512))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2677 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, true), (1, false), (2, false), (2, true), (3, true), (4, true), (1, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1123/512) (711/512) (977/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2678 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, true), (1, false), (2, true), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2679 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, false), (6, true), (1, false), (2, true), (3, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2680 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2681 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, false), (2, false), (1, false)]) :=
  sound _ (.split 5 (.split 2 (.leaf true (.firstMoment (3/2))) (.leaf true (.grouped (1119/512) (217/128) (513/256)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2682 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, false), (2, false), (1, true), (5, false), (4, false), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2683 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, false), (2, false), (1, true), (5, false), (4, false), (3, true), (5, false)]) :=
  sound _ (.split 3 (.leaf true (.grouped (141/64) (403/256) (503/256))) (.split 1 (.leaf true (.grouped (547/256) (413/256) (63/32))) (.split 2 (.leaf true (.grouped (547/256) (205/128) (505/256))) (.leaf true (.grouped (547/256) (3/2) (125/64)))))) (by decide +kernel)

theorem part2684 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, false), (2, false), (1, true), (5, false), (4, false), (3, true), (5, true)]) :=
  sound _ (.split 1 (.leaf true (.grouped (69/32) (837/512) (1041/512))) (.split 2 (.leaf true (.grouped (69/32) (831/512) (253/128))) (.leaf true (.grouped (69/32) (779/512) (1001/512))))) (by decide +kernel)

theorem part2685 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, false), (2, false), (1, true), (5, false), (4, true)]) :=
  sound _ (.leaf true (.secondMoment (441/256))) (by decide +kernel)

theorem part2686 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, false), (2, false), (1, true), (5, true)]) :=
  sound _ (.split 4 (.split 5 (.split 2 (.leaf true (.firstMoment (3/2))) (.leaf true (.grouped (271/128) (199/128) (973/512)))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2687 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, false), (2, true), (4, false), (1, false)]) :=
  sound _ (.split 1 (.leaf true (.firstMoment (3/2))) (.leaf true (.grouped (273/128) (199/128) (1011/512)))) (by decide +kernel)

theorem part2688 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, false), (2, true), (4, false), (1, true), (2, false), (5, false), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2689 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, false), (2, true), (4, false), (1, true), (2, false), (5, false), (3, true), (5, false)]) :=
  sound _ (.split 1 (.leaf true (.grouped (71/32) (99/64) (991/512))) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.grouped (553/256) (349/256) (1015/512))))) (by decide +kernel)

theorem part2690 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, false), (2, true), (4, false), (1, true), (2, false), (5, false), (3, true), (5, true)]) :=
  sound _ (.split 1 (.leaf true (.grouped (71/32) (803/512) (937/512))) (.leaf true (.grouped (69/32) (725/512) (991/512)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
