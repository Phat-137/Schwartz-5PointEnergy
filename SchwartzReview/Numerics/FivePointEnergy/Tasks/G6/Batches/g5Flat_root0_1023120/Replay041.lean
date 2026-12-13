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

theorem part2758 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, true), (1, true), (3, false), (0, true), (4, false), (5, false)]) :=
  sound _ (.split 6 (.split 5 (.split 2 (.split 0 (.leaf false (.grouped (953/512) (653/512) (1001/512))) (.leaf false (.grouped (121/64) (653/512) (497/256)))) (.leaf false (.grouped (945/512) (161/128) (973/512)))) (.split 2 (.split 0 (.leaf false (.grouped (953/512) (329/256) (1001/512))) (.leaf false (.grouped (121/64) (329/256) (497/256)))) (.leaf false (.grouped (945/512) (649/512) (487/256))))) (.split 4 (.split 2 (.leaf false (.grouped (937/512) (363/256) (999/512))) (.leaf false (.grouped (953/512) (327/256) (503/256)))) (.leaf false (.grouped (953/512) (353/256) (497/256))))) (by decide +kernel)

theorem part2759 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, true), (1, true), (3, false), (0, true), (4, false), (5, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.grouped (945/512) (351/256) (31/16))) (.split 0 (.leaf false (.grouped (241/128) (323/256) (995/512))) (.leaf false (.grouped (235/128) (323/256) (31/16))))) (.split 0 (.leaf false (.grouped (953/512) (171/128) (1001/512))) (.leaf false (.grouped (117/64) (171/128) (995/512))))) (by decide +kernel)

theorem part2760 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, true), (1, true), (3, false), (0, true), (4, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.grouped (451/256) (351/256) (475/256))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.grouped (451/256) (89/64) (475/256))) (.leaf false (.grouped (229/128) (89/64) (59/32))))) (by decide +kernel)

theorem part2761 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, true), (1, true), (3, true), (4, false)]) :=
  sound _ (.split 5 (.split 4 (.split 0 (.leaf false (.grouped (937/512) (355/256) (497/256))) (.leaf false (.grouped (943/512) (327/256) (1029/512)))) (.leaf false (.grouped (237/128) (343/256) (497/256)))) (.split 0 (.split 0 (.leaf false (.grouped (915/512) (87/64) (63/32))) (.leaf false (.grouped (931/512) (87/64) (501/256)))) (.split 0 (.leaf false (.grouped (473/256) (87/64) (249/128))) (.leaf false (.grouped (29/16) (83/64) (511/256)))))) (by decide +kernel)

theorem part2762 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, true), (1, true), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2763 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (57/32) (57/32) (63/32))) (by decide +kernel)

theorem part2764 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, false), (1, true)]) :=
  sound _ (.leaf false (.grouped (57/32) (889/512) (537/256))) (by decide +kernel)

theorem part2765 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (57/32) (917/512) (1009/512))) (by decide +kernel)

theorem part2766 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (1, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (949/512) (103/64) (1075/512))) (by decide +kernel)

theorem part2767 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, false), (0, false), (2, true), (1, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (117/64) (111/64) (1085/512))) (.leaf false (.grouped (111/64) (103/64) (1019/512)))) (by decide +kernel)

theorem part2768 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, false), (0, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (455/256) (225/128) (267/128))) (by decide +kernel)

theorem part2769 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, false), (0, true), (2, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (979/512) (839/512) (1069/512))) (by decide +kernel)

theorem part2770 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, false), (0, true), (2, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (455/256) (839/512) (67/32))) (by decide +kernel)

theorem part2771 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, true), (5, false), (3, false), (4, false), (0, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (117/64) (863/512) (1067/512))) (.leaf false (.grouped (61/32) (817/512) (549/256)))) (by decide +kernel)

theorem part2772 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, true), (5, false), (3, false), (4, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (959/512) (207/128) (267/128))) (.leaf false (.grouped (503/256) (215/128) (1067/512)))) (by decide +kernel)

theorem part2773 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, true), (5, false), (3, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.grouped (123/64) (215/128) (999/512))) (.leaf false (.secondMoment (53/32)))) (.leaf false (.secondMoment (105/64))))) (by decide +kernel)

theorem part2774 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, true), (5, false), (3, true), (4, false), (5, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (7/4) (429/256) (63/32))) (.leaf false (.grouped (57/32) (429/256) (503/256)))) (.leaf false (.grouped (467/256) (429/256) (125/64)))) (by decide +kernel)

theorem part2775 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, true), (5, false), (3, true), (4, false), (5, true), (0, false), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (113/64) (431/256) (1039/512))) (.split 0 (.leaf false (.grouped (29/16) (865/512) (1079/512))) (.leaf false (.grouped (57/32) (865/512) (253/128))))) (by decide +kernel)

theorem part2776 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, true), (5, false), (3, true), (4, false), (5, true), (0, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (109/64) (433/256) (503/256))) (by decide +kernel)

theorem part2777 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, true), (5, false), (3, true), (4, false), (5, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (895/512) (207/128) (1007/512))) (.leaf false (.grouped (941/512) (215/128) (535/256)))) (by decide +kernel)

theorem part2778 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, true), (5, false), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (431/256))) (.leaf false (.firstMoment (1563/1024)))) (by decide +kernel)

theorem part2779 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, true), (5, true), (0, false), (6, false), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (245/128) (851/512) (125/64))) (.split 0 (.leaf false (.grouped (243/128) (825/512) (267/128))) (.leaf false (.grouped (247/128) (825/512) (501/256))))) (by decide +kernel)

theorem part2780 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, true), (5, true), (0, false), (6, false), (3, true), (5, false), (4, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (113/64) (217/128) (1073/512))) (.split 0 (.leaf false (.grouped (7/4) (435/256) (127/64))) (.leaf false (.grouped (57/32) (435/256) (1013/512))))) (by decide +kernel)

theorem part2781 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, true), (5, true), (0, false), (6, false), (3, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.grouped (901/512) (833/512) (467/256))) (by decide +kernel)

theorem part2782 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, true), (5, true), (0, false), (6, false), (3, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (911/512) (841/512) (1005/512))) (.leaf false (.grouped (463/256) (841/512) (251/128)))) (by decide +kernel)

theorem part2783 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, true), (5, true), (0, false), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (945/512) (115/64) (133/64))) (.split 0 (.leaf false (.grouped (937/512) (447/256) (1071/512))) (.leaf false (.grouped (953/512) (447/256) (535/256))))) (by decide +kernel)

theorem part2784 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, true), (5, true), (0, true), (3, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (481/256) (107/64) (1061/512))) (.split 0 (.leaf false (.grouped (1003/512) (421/256) (1061/512))) (.leaf false (.grouped (1017/512) (421/256) (249/128))))) (by decide +kernel)

theorem part2785 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, false), (4, true), (5, true), (0, true), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (237/128) (883/512) (531/256))) (.split 2 (.leaf false (.grouped (229/128) (223/128) (533/256))) (.leaf false (.grouped (237/128) (211/128) (533/256))))) (by decide +kernel)

theorem part2786 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, false), (3, false), (0, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (209/128) (57/32) (1103/512))) (by decide +kernel)

theorem part2787 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, false), (3, false), (0, false), (1, true), (2, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (861/512) (921/512) (1083/512))) (.leaf false (.grouped (219/128) (921/512) (541/256)))) (by decide +kernel)

theorem part2788 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, false), (3, false), (0, false), (1, true), (2, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (201/128) (927/512) (67/32))) (by decide +kernel)

theorem part2789 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, false), (3, false), (0, false), (1, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (861/512) (111/64) (1087/512))) (.leaf false (.grouped (219/128) (111/64) (1085/512)))) (by decide +kernel)

theorem part2790 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, false), (3, false), (0, true), (2, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (417/256) (57/32) (251/128))) (by decide +kernel)

theorem part2791 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, false), (3, false), (0, true), (2, false), (1, true)]) :=
  sound _ (.leaf false (.grouped (417/256) (889/512) (1073/512))) (by decide +kernel)

theorem part2792 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, false), (3, false), (0, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (449/256) (917/512) (1009/512))) (.leaf false (.grouped (449/256) (111/64) (1079/512)))) (by decide +kernel)

theorem part2793 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, false), (3, true), (1, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (407/256) (59/32) (267/128))) (.leaf false (.grouped (861/512) (59/32) (1067/512)))) (by decide +kernel)

theorem part2794 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, false), (3, true), (1, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (217/128) (59/32) (1093/512))) (by decide +kernel)

theorem part2795 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, false), (3, true), (1, true), (0, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (395/256) (235/128) (547/256))) (.leaf false (.grouped (829/512) (231/128) (1077/512)))) (by decide +kernel)

theorem part2796 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, false), (3, true), (1, true), (0, false), (1, true), (5, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (423/256) (471/256) (541/256))) (.leaf false (.grouped (861/512) (471/256) (1081/512)))) (.leaf false (.grouped (395/256) (227/128) (273/128)))) (by decide +kernel)

theorem part2797 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, false), (3, true), (1, true), (0, false), (1, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (391/256) (229/128) (273/128))) (.leaf false (.grouped (797/512) (229/128) (513/256)))) (by decide +kernel)

theorem part2798 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, false), (3, true), (1, true), (0, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (219/128) (231/128) (269/128))) (.leaf false (.grouped (891/512) (231/128) (1011/512)))) (by decide +kernel)

theorem part2799 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, false), (3, true), (1, true), (0, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (209/128) (921/512) (1073/512))) (.leaf false (.grouped (859/512) (913/512) (135/64)))) (by decide +kernel)

theorem part2800 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, false), (3, false), (4, false), (6, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (1561/1024))) (.leaf false (.firstMoment (1547/1024)))) (by decide +kernel)

theorem part2801 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, false), (3, false), (4, false), (6, false), (5, true)]) :=
  sound _ (.split 4 (.split 0 (.split 1 (.leaf false (.grouped (891/512) (453/256) (1013/512))) (.leaf false (.grouped (891/512) (879/512) (255/128)))) (.leaf false (.grouped (889/512) (859/512) (1009/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2802 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, false), (3, false), (4, false), (6, true)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.grouped (835/512) (61/32) (999/512))) (.leaf false (.grouped (867/512) (443/256) (503/256)))) (.leaf false (.grouped (865/512) (897/512) (997/512)))) (by decide +kernel)

theorem part2803 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, false), (3, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2804 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, false), (3, true), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (13/8))) (.split 4 (.split 6 (.leaf false (.secondMoment (417/256))) (.leaf false (.secondMoment (421/256)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2805 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, false), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2806 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, true), (5, false), (3, false), (6, false), (4, false), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (899/512) (911/512) (253/128))) (.split 2 (.leaf false (.grouped (835/512) (107/64) (1017/512))) (.leaf false (.grouped (867/512) (107/64) (1023/512))))) (by decide +kernel)

theorem part2807 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, true), (5, false), (3, false), (6, false), (4, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (857/512) (833/512) (947/512))) (.leaf false (.grouped (109/64) (833/512) (1009/512)))) (by decide +kernel)

theorem part2808 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, true), (5, false), (3, false), (6, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2809 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, true), (5, false), (3, false), (6, true)]) :=
  sound _ (.split 4 (.split 0 (.split 0 (.leaf false (.grouped (859/512) (451/256) (63/32))) (.leaf false (.grouped (421/256) (451/256) (1007/512)))) (.leaf false (.grouped (865/512) (451/256) (1003/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2810 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, true), (5, false), (3, true), (6, false), (4, false)]) :=
  sound _ (.split 0 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (51/32)))) (.leaf false (.grouped (857/512) (857/512) (925/512)))) (by decide +kernel)

theorem part2811 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, true), (5, false), (3, true), (6, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2812 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, true), (5, false), (3, true), (6, true)]) :=
  sound _ (.split 4 (.split 1 (.leaf false (.grouped (421/256) (917/512) (991/512))) (.split 0 (.leaf false (.grouped (827/512) (891/512) (505/256))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2813 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, true), (5, true), (6, false), (3, false), (0, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (891/512) (873/512) (1015/512))) (.leaf false (.grouped (453/256) (905/512) (1013/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2814 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, true), (5, true), (6, false), (3, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (219/128) (841/512) (971/512))) (.leaf false (.grouped (445/256) (841/512) (501/256)))) (by decide +kernel)

theorem part2815 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, true), (5, true), (6, false), (3, true), (4, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (867/512) (889/512) (491/256))) (.leaf false (.secondMoment (103/64)))) (.leaf false (.grouped (857/512) (873/512) (943/512)))) (by decide +kernel)

theorem part2816 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, true), (5, true), (6, false), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2817 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, true), (5, true), (6, true), (3, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (877/512) (877/512) (501/256))) (.leaf false (.grouped (861/512) (909/512) (501/256)))) (.leaf false (.grouped (851/512) (877/512) (499/256)))) (by decide +kernel)

theorem part2818 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, false), (3, true), (4, true), (5, true), (5, true), (6, true), (3, true)]) :=
  sound _ (.split 4 (.split 0 (.split 0 (.leaf false (.grouped (819/512) (909/512) (1003/512))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2819 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, false), (3, false), (0, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (237/128) (839/512) (17/8))) (by decide +kernel)

theorem part2820 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, false), (3, false), (0, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (243/128) (101/64) (551/256))) (by decide +kernel)

theorem part2821 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, false), (3, false), (0, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (481/256) (855/512) (263/128))) (by decide +kernel)

theorem part2822 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, false), (3, false), (0, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (481/256) (99/64) (131/64))) (by decide +kernel)

theorem part2823 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, false), (3, true), (0, false), (2, false), (0, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (211/128) (425/256) (553/256))) (by decide +kernel)

theorem part2824 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, false), (3, true), (0, false), (2, false), (0, false), (1, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (829/512) (423/256) (1073/512))) (.split 1 (.leaf false (.grouped (411/256) (851/512) (535/256))) (.leaf false (.grouped (411/256) (841/512) (1107/512))))) (by decide +kernel)

theorem part2825 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, false), (3, true), (0, false), (2, false), (0, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (845/512) (855/512) (1065/512))) (by decide +kernel)

theorem part2826 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, false), (3, true), (0, false), (2, false), (0, true), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (419/256) (433/256) (265/128))) (.leaf false (.grouped (403/256) (423/256) (1101/512)))) (by decide +kernel)

theorem part2827 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, false), (3, true), (0, false), (2, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (859/512) (103/64) (1081/512))) (by decide +kernel)

theorem part2828 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, false), (3, true), (0, false), (2, true), (4, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (851/512) (101/64) (69/32))) (.leaf false (.grouped (843/512) (99/64) (1103/512)))) (.leaf false (.grouped (855/512) (99/64) (557/256)))) (by decide +kernel)

theorem part2829 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, false), (3, true), (0, true), (0, false), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (441/256) (433/256) (543/256))) (.leaf false (.grouped (409/256) (805/512) (1057/512)))) (by decide +kernel)

theorem part2830 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, false), (3, true), (0, true), (0, false), (1, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (393/256) (203/128) (1083/512))) (by decide +kernel)

theorem part2831 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, false), (3, true), (0, true), (0, false), (1, true), (4, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (435/256) (423/256) (547/256))) (.leaf false (.grouped (419/256) (195/128) (1069/512)))) (by decide +kernel)

theorem part2832 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, false), (3, true), (0, true), (0, true), (1, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (865/512) (841/512) (541/256))) (.leaf false (.grouped (881/512) (415/256) (551/256)))) (by decide +kernel)

theorem part2833 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, false), (3, true), (0, true), (0, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (833/512) (391/256) (1059/512))) (.leaf false (.grouped (833/512) (195/128) (1063/512)))) (by decide +kernel)

theorem part2834 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, false), (2, false), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (949/512) (819/512) (1077/512))) (by decide +kernel)

theorem part2835 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, false), (2, false), (3, false), (4, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (243/128) (813/512) (1067/512))) (.leaf false (.grouped (247/128) (813/512) (133/64)))) (by decide +kernel)

theorem part2836 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, false), (2, false), (3, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (245/128) (411/256) (533/256))) (by decide +kernel)

theorem part2837 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, false), (2, false), (3, true), (0, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (449/256) (827/512) (537/256))) (by decide +kernel)

theorem part2838 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, false), (2, false), (3, true), (0, false), (1, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (109/64) (811/512) (1031/512))) (by decide +kernel)

theorem part2839 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, false), (2, false), (3, true), (0, false), (1, true), (4, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (943/512) (415/256) (1109/512))) (.leaf false (.grouped (911/512) (397/256) (1079/512)))) (by decide +kernel)

theorem part2840 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, false), (2, false), (3, true), (0, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (457/256) (827/512) (67/32))) (by decide +kernel)

theorem part2841 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, false), (2, false), (3, true), (0, true), (1, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (111/64) (811/512) (257/128))) (by decide +kernel)

theorem part2842 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, false), (2, false), (3, true), (0, true), (1, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (923/512) (811/512) (269/128))) (.leaf false (.grouped (465/256) (811/512) (537/256)))) (by decide +kernel)

theorem part2843 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, false), (2, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (113/64) (187/128) (17/8))) (.leaf false (.grouped (919/512) (203/128) (271/128)))) (by decide +kernel)

theorem part2844 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, false), (2, true), (4, true), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (969/512) (411/256) (1071/512))) (.split 0 (.leaf true (.grouped (489/256) (385/256) (555/256))) (.leaf false (.grouped (989/512) (385/256) (1107/512))))) (by decide +kernel)

theorem part2845 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, false), (2, true), (4, true), (0, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (981/512) (415/256) (535/256))) (.leaf false (.grouped (989/512) (415/256) (267/128)))) (.leaf false (.grouped (985/512) (795/512) (1069/512)))) (by decide +kernel)

theorem part2846 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, true), (2, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (125/64) (803/512) (135/64))) (by decide +kernel)

theorem part2847 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, true), (2, false), (3, true), (0, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (967/512) (819/512) (511/256))) (by decide +kernel)

theorem part2848 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, true), (2, false), (3, true), (0, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (485/256) (819/512) (1101/512))) (.leaf false (.grouped (945/512) (819/512) (267/128)))) (by decide +kernel)

theorem part2849 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, true), (2, false), (3, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (959/512) (819/512) (1067/512))) (by decide +kernel)

theorem part2850 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, true), (2, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (487/256) (203/128) (537/256))) (by decide +kernel)

theorem part2851 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, true), (2, true), (4, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1003/512) (187/128) (529/256))) (.leaf false (.grouped (1017/512) (187/128) (1055/512)))) (by decide +kernel)

theorem part2852 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, false), (0, true), (2, true), (4, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (973/512) (195/128) (551/256))) (.leaf false (.grouped (247/128) (203/128) (533/256)))) (by decide +kernel)

theorem part2853 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, true), (0, false), (2, false), (1, false), (0, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (819/512) (827/512) (547/256))) (by decide +kernel)

theorem part2854 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, true), (0, false), (2, false), (1, false), (0, false), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (877/512) (827/512) (555/256))) (.split 4 (.leaf false (.grouped (819/512) (859/512) (545/256))) (.leaf false (.grouped (51/32) (843/512) (261/128))))) (by decide +kernel)

theorem part2855 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, true), (0, false), (2, false), (1, false), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (877/512) (827/512) (1077/512))) (.split 4 (.leaf false (.grouped (797/512) (827/512) (517/256))) (.split 0 (.leaf false (.grouped (821/512) (859/512) (1111/512))) (.leaf false (.grouped (829/512) (827/512) (1109/512)))))) (by decide +kernel)

theorem part2856 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, true), (0, false), (2, false), (1, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (209/128) (843/512) (1099/512))) (.leaf false (.grouped (411/256) (907/512) (69/32)))) (by decide +kernel)

theorem part2857 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, true), (0, false), (2, false), (1, true), (4, true), (5, false)]) :=
  sound _ (.split 4 (.split 3 (.split 0 (.leaf false (.grouped (827/512) (403/256) (1031/512))) (.leaf false (.grouped (453/256) (403/256) (257/128)))) (.leaf false (.grouped (859/512) (435/256) (133/64)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2858 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, true), (0, false), (2, false), (1, true), (4, true), (5, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.grouped (861/512) (815/512) (1091/512))) (.leaf false (.grouped (861/512) (815/512) (17/8)))) (.split 4 (.leaf false (.grouped (859/512) (879/512) (551/256))) (.leaf false (.grouped (807/512) (815/512) (961/512))))) (by decide +kernel)

theorem part2859 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, true), (0, false), (2, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (225/128) (211/128) (551/256))) (.split 0 (.leaf false (.grouped (439/256) (211/128) (279/128))) (.leaf false (.grouped (861/512) (203/128) (139/64))))) (by decide +kernel)

theorem part2860 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, true), (0, false), (2, true), (4, true), (5, false)]) :=
  sound _ (.split 4 (.split 1 (.leaf false (.grouped (893/512) (51/32) (1093/512))) (.split 3 (.leaf false (.grouped (899/512) (199/128) (551/256))) (.leaf false (.grouped (891/512) (199/128) (1047/512))))) (.leaf false (.secondMoment (427/256)))) (by decide +kernel)

theorem part2861 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, true), (0, false), (2, true), (4, true), (5, true)]) :=
  sound _ (.split 1 (.split 0 (.leaf false (.grouped (871/512) (825/512) (1095/512))) (.leaf false (.grouped (823/512) (761/512) (1091/512)))) (.split 3 (.split 0 (.leaf false (.grouped (845/512) (805/512) (1101/512))) (.leaf false (.grouped (861/512) (805/512) (1033/512)))) (.split 0 (.leaf false (.grouped (437/256) (837/512) (139/64))) (.leaf false (.grouped (857/512) (805/512) (277/128)))))) (by decide +kernel)

theorem part2862 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, true), (0, true), (2, false), (1, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (215/128) (827/512) (537/256))) (.leaf false (.grouped (437/256) (827/512) (67/32)))) (by decide +kernel)

theorem part2863 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, true), (0, true), (2, false), (1, false), (3, true)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.grouped (789/512) (13/8) (1075/512))) (.leaf false (.grouped (789/512) (823/512) (1079/512)))) (.leaf false (.grouped (803/512) (827/512) (1073/512)))) (by decide +kernel)

theorem part2864 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, true), (0, true), (2, false), (1, true), (3, false)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (223/128) (415/256) (135/64))) (.leaf false (.grouped (215/128) (397/256) (541/256)))) (.leaf false (.grouped (437/256) (779/512) (539/256)))) (by decide +kernel)

theorem part2865 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, true), (0, true), (2, false), (1, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (205/128) (875/512) (1035/512))) (by decide +kernel)

theorem part2866 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, true), (0, true), (2, false), (1, true), (3, true), (4, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.grouped (101/64) (403/256) (255/128))) (.leaf false (.grouped (887/512) (403/256) (1017/512)))) (.split 0 (.leaf false (.grouped (101/64) (815/512) (273/128))) (.leaf false (.grouped (823/512) (815/512) (1025/512))))) (by decide +kernel)

theorem part2867 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, true), (0, true), (2, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (441/256) (211/128) (549/256))) (.leaf false (.grouped (27/16) (203/128) (1095/512)))) (by decide +kernel)

theorem part2868 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, false), (2, true), (1, true), (3, true), (0, true), (2, true), (4, true), (5, false)]) :=
  sound _ (.split 4 (.split 1 (.leaf false (.grouped (827/512) (47/32) (1021/512))) (.leaf false (.grouped (883/512) (199/128) (1077/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
