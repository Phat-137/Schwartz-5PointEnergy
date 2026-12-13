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

theorem part2907 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, false), (4, true), (5, true), (0, false), (3, false), (6, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (243/128) (101/64) (59/32))) (.leaf false (.grouped (247/128) (101/64) (503/256)))) (by decide +kernel)

theorem part2908 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, false), (4, true), (5, true), (0, false), (3, false), (6, true)]) :=
  sound _ (.split 4 (.split 1 (.leaf false (.grouped (115/64) (207/128) (1029/512))) (.split 0 (.leaf false (.grouped (961/512) (867/512) (1019/512))) (.leaf false (.grouped (61/32) (867/512) (1017/512))))) (.leaf false (.grouped (959/512) (103/64) (911/512)))) (by decide +kernel)

theorem part2909 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, false), (4, true), (5, true), (0, false), (3, true), (5, false), (4, false), (6, false)]) :=
  sound _ (.split 5 (.split 0 (.split 0 (.leaf false (.grouped (221/128) (411/256) (951/512))) (.leaf false (.grouped (221/128) (415/256) (479/256)))) (.leaf false (.grouped (55/32) (407/256) (955/512)))) (.split 0 (.leaf false (.grouped (55/32) (817/512) (479/256))) (.leaf false (.grouped (55/32) (833/512) (239/128))))) (by decide +kernel)

theorem part2910 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, false), (4, true), (5, true), (0, false), (3, true), (5, false), (4, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (27/16) (837/512) (955/512))) (.leaf false (.grouped (57/32) (869/512) (477/256)))) (by decide +kernel)

theorem part2911 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, false), (4, true), (5, true), (0, false), (3, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.grouped (901/512) (25/16) (57/32))) (by decide +kernel)

theorem part2912 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, false), (4, true), (5, true), (0, false), (3, true), (5, true)]) :=
  sound _ (.split 6 (.split 4 (.split 0 (.leaf false (.grouped (7/4) (101/64) (957/512))) (.leaf false (.grouped (57/32) (101/64) (955/512)))) (.leaf false (.secondMoment (417/256)))) (.split 0 (.leaf false (.grouped (879/512) (219/128) (119/64))) (.leaf false (.grouped (463/256) (219/128) (475/256))))) (by decide +kernel)

theorem part2913 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, false), (4, true), (5, true), (0, true), (3, false)]) :=
  sound _ (.split 1 (.split 6 (.split 2 (.leaf false (.grouped (481/256) (199/128) (1003/512))) (.split 0 (.split 0 (.leaf false (.grouped (967/512) (775/512) (1003/512))) (.leaf false (.grouped (503/256) (775/512) (501/256)))) (.leaf false (.grouped (985/512) (775/512) (999/512))))) (.leaf false (.grouped (481/256) (207/128) (1007/512)))) (.split 4 (.split 6 (.split 0 (.leaf false (.grouped (959/512) (399/256) (979/512))) (.leaf false (.grouped (503/256) (399/256) (1009/512)))) (.leaf false (.grouped (499/256) (867/512) (507/256)))) (.leaf false (.grouped (989/512) (399/256) (1069/512))))) (by decide +kernel)

theorem part2914 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, false), (4, true), (5, true), (0, true), (3, true), (5, false), (4, false)]) :=
  sound _ (.split 6 (.split 5 (.split 0 (.leaf false (.grouped (895/512) (415/256) (953/512))) (.leaf false (.secondMoment (13/8)))) (.leaf false (.grouped (443/256) (801/512) (919/512)))) (.leaf false (.grouped (451/256) (869/512) (951/512)))) (by decide +kernel)

theorem part2915 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, false), (4, true), (5, true), (0, true), (3, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (783/512))) (by decide +kernel)

theorem part2916 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, false), (4, true), (5, true), (0, true), (3, true), (5, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.grouped (909/512) (101/64) (947/512))) (.leaf false (.grouped (239/128) (101/64) (945/512)))) (.leaf false (.grouped (229/128) (219/128) (237/128)))) (by decide +kernel)

theorem part2917 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, false), (1, false), (1, false), (5, false), (3, false), (6, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (861/512) (225/128) (1093/512))) (.leaf false (.grouped (219/128) (225/128) (1091/512)))) (.split 0 (.leaf false (.grouped (829/512) (27/16) (1103/512))) (.leaf false (.grouped (203/128) (13/8) (259/128))))) (by decide +kernel)

theorem part2918 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, false), (1, false), (1, false), (5, false), (3, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (829/512) (903/512) (1089/512))) (.leaf false (.grouped (211/128) (871/512) (1087/512)))) (by decide +kernel)

theorem part2919 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, false), (1, false), (1, false), (5, false), (3, true), (2, false)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (407/256) (951/512) (271/128))) (.leaf false (.grouped (407/256) (459/256) (1059/512)))) (.leaf false (.grouped (829/512) (467/256) (543/256)))) (by decide +kernel)

theorem part2920 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, false), (1, false), (1, false), (5, false), (3, true), (2, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (405/256) (453/256) (271/128))) (.split 0 (.leaf false (.grouped (763/512) (465/256) (1105/512))) (.leaf false (.grouped (389/256) (433/256) (1039/512))))) (by decide +kernel)

theorem part2921 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, false), (1, false), (1, false), (5, true)]) :=
  sound _ (.split 3 (.split 6 (.split 0 (.leaf false (.grouped (861/512) (875/512) (1035/512))) (.leaf false (.grouped (219/128) (875/512) (1033/512)))) (.leaf false (.grouped (209/128) (55/32) (2/1)))) (.split 5 (.split 0 (.leaf false (.grouped (387/256) (903/512) (263/128))) (.leaf false (.grouped (797/512) (903/512) (517/256)))) (.leaf false (.grouped (395/256) (911/512) (1035/512))))) (by decide +kernel)

theorem part2922 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, false), (1, false), (1, true), (5, false), (3, false), (6, false), (2, false)]) :=
  sound _ (.split 3 (.split 0 (.split 0 (.leaf false (.grouped (877/512) (447/256) (1097/512))) (.leaf false (.grouped (885/512) (447/256) (137/64)))) (.leaf false (.grouped (897/512) (447/256) (547/256)))) (.split 0 (.leaf false (.grouped (409/256) (439/256) (533/256))) (.leaf false (.grouped (429/256) (447/256) (129/64))))) (by decide +kernel)

theorem part2923 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, false), (1, false), (1, true), (5, false), (3, false), (6, false), (2, true)]) :=
  sound _ (.split 0 (.split 4 (.leaf false (.grouped (867/512) (109/64) (135/64))) (.split 3 (.split 0 (.leaf false (.grouped (865/512) (27/16) (537/256))) (.leaf false (.grouped (857/512) (107/64) (1105/512)))) (.split 0 (.leaf false (.grouped (437/256) (111/64) (1079/512))) (.leaf false (.grouped (425/256) (111/64) (555/256)))))) (.split 2 (.leaf false (.grouped (211/128) (843/512) (535/256))) (.leaf false (.grouped (227/128) (427/256) (273/128))))) (by decide +kernel)

theorem part2924 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, false), (1, false), (1, true), (5, false), (3, false), (6, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (829/512) (901/512) (1055/512))) (.leaf false (.grouped (203/128) (965/512) (1023/512)))) (.split 0 (.split 0 (.leaf false (.grouped (857/512) (895/512) (275/128))) (.leaf false (.grouped (865/512) (895/512) (1099/512)))) (.leaf false (.grouped (219/128) (895/512) (137/64))))) (by decide +kernel)

theorem part2925 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, false), (1, false), (1, true), (5, false), (3, true), (2, false)]) :=
  sound _ (.split 3 (.split 6 (.split 0 (.leaf false (.grouped (803/512) (447/256) (1069/512))) (.leaf false (.grouped (409/256) (447/256) (1035/512)))) (.leaf false (.grouped (397/256) (901/512) (527/256)))) (.split 6 (.split 0 (.leaf false (.grouped (811/512) (455/256) (1071/512))) (.leaf false (.grouped (389/256) (447/256) (1037/512)))) (.leaf false (.grouped (835/512) (965/512) (543/256))))) (by decide +kernel)

theorem part2926 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, false), (1, false), (1, true), (5, false), (3, true), (2, true)]) :=
  sound _ (.split 3 (.split 0 (.split 2 (.leaf false (.grouped (811/512) (225/128) (1073/512))) (.leaf false (.grouped (835/512) (117/64) (1113/512)))) (.leaf false (.grouped (393/256) (445/256) (537/256)))) (.split 6 (.split 4 (.leaf false (.grouped (411/256) (111/64) (529/256))) (.split 0 (.leaf false (.grouped (13/8) (111/64) (1055/512))) (.leaf false (.grouped (49/32) (103/64) (263/128))))) (.leaf false (.grouped (819/512) (911/512) (535/256))))) (by decide +kernel)

theorem part2927 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, false), (1, false), (1, true), (5, true)]) :=
  sound _ (.split 3 (.split 2 (.split 0 (.split 0 (.leaf false (.grouped (825/512) (109/64) (1029/512))) (.leaf false (.grouped (833/512) (109/64) (257/128)))) (.leaf false (.grouped (211/128) (109/64) (1027/512)))) (.split 5 (.split 6 (.split 0 (.leaf false (.grouped (861/512) (415/256) (1047/512))) (.leaf false (.grouped (219/128) (415/256) (261/128)))) (.leaf false (.grouped (217/128) (225/128) (259/128)))) (.leaf false (.grouped (217/128) (871/512) (1039/512))))) (.split 2 (.split 6 (.split 0 (.leaf false (.grouped (391/256) (113/64) (1041/512))) (.leaf false (.grouped (797/512) (113/64) (1039/512)))) (.leaf false (.grouped (427/256) (973/512) (513/256)))) (.split 6 (.split 0 (.leaf false (.grouped (423/256) (899/512) (33/16))) (.leaf false (.grouped (797/512) (835/512) (527/256)))) (.leaf false (.grouped (411/256) (113/64) (1041/512)))))) (by decide +kernel)

theorem part2928 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, true), (3, false), (2, false), (3, false)]) :=
  sound _ (.split 1 (.split 0 (.leaf false (.grouped (53/32) (109/64) (1083/512))) (.leaf false (.grouped (431/256) (109/64) (509/256)))) (.split 5 (.split 0 (.leaf false (.grouped (53/32) (429/256) (513/256))) (.leaf false (.grouped (431/256) (461/256) (1025/512)))) (.leaf false (.grouped (855/512) (867/512) (1025/512))))) (by decide +kernel)

theorem part2929 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, true), (3, false), (2, false), (3, true)]) :=
  sound _ (.split 1 (.split 0 (.leaf false (.grouped (825/512) (109/64) (1051/512))) (.leaf false (.grouped (887/512) (109/64) (509/256)))) (.split 5 (.split 0 (.leaf false (.grouped (841/512) (445/256) (1029/512))) (.leaf false (.grouped (887/512) (461/256) (1027/512)))) (.leaf false (.grouped (55/32) (867/512) (965/512))))) (by decide +kernel)

theorem part2930 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, true), (3, false), (2, true), (1, false), (6, false)]) :=
  sound _ (.split 0 (.split 5 (.split 0 (.leaf false (.grouped (823/512) (207/128) (1067/512))) (.leaf false (.grouped (831/512) (207/128) (517/256)))) (.leaf false (.grouped (891/512) (839/512) (259/128)))) (.leaf false (.grouped (425/256) (205/128) (269/128)))) (by decide +kernel)

theorem part2931 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, true), (3, false), (2, true), (1, false), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (823/512) (841/512) (1085/512))) (.leaf false (.grouped (55/32) (905/512) (1087/512)))) (by decide +kernel)

theorem part2932 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, true), (3, false), (2, true), (1, true), (6, false)]) :=
  sound _ (.split 5 (.split 3 (.split 0 (.split 1 (.leaf false (.grouped (107/64) (819/512) (527/256))) (.split 0 (.leaf false (.grouped (215/128) (13/8) (521/256))) (.leaf false (.grouped (851/512) (51/32) (65/32))))) (.leaf false (.grouped (431/256) (409/256) (1035/512)))) (.split 4 (.leaf false (.grouped (869/512) (409/256) (523/256))) (.split 4 (.split 0 (.leaf false (.grouped (871/512) (409/256) (523/256))) (.leaf false (.grouped (885/512) (409/256) (1043/512)))) (.leaf false (.grouped (825/512) (409/256) (61/32)))))) (.split 0 (.leaf false (.grouped (827/512) (203/128) (979/512))) (.leaf false (.grouped (421/256) (207/128) (65/32))))) (by decide +kernel)

theorem part2933 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, true), (3, false), (2, true), (1, true), (6, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.grouped (879/512) (857/512) (1031/512))) (.leaf false (.grouped (55/32) (889/512) (517/256)))) (.leaf false (.grouped (449/256) (897/512) (1035/512)))) (by decide +kernel)

theorem part2934 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, true), (3, true), (1, false), (1, false)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (211/128) (235/128) (1081/512))) (.leaf false (.grouped (187/128) (109/64) (515/256)))) (.leaf false (.grouped (795/512) (903/512) (1085/512)))) (by decide +kernel)

theorem part2935 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, true), (3, true), (1, false), (1, true)]) :=
  sound _ (.split 2 (.split 3 (.split 0 (.leaf false (.grouped (897/512) (933/512) (1087/512))) (.leaf false (.grouped (53/32) (933/512) (511/256)))) (.leaf false (.grouped (881/512) (933/512) (1045/512)))) (.split 3 (.split 0 (.leaf false (.grouped (769/512) (863/512) (259/128))) (.leaf false (.grouped (53/32) (863/512) (517/256)))) (.leaf false (.grouped (801/512) (895/512) (267/128))))) (by decide +kernel)

theorem part2936 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, false), (0, true), (3, true), (1, true)]) :=
  sound _ (.split 3 (.split 5 (.split 0 (.split 2 (.leaf false (.grouped (897/512) (461/256) (1031/512))) (.split 0 (.leaf false (.grouped (797/512) (883/512) (1045/512))) (.leaf false (.grouped (837/512) (851/512) (261/128))))) (.leaf false (.grouped (53/32) (885/512) (1035/512)))) (.split 0 (.leaf false (.grouped (833/512) (447/256) (1039/512))) (.leaf false (.grouped (53/32) (447/256) (1037/512))))) (.split 5 (.split 2 (.leaf false (.grouped (865/512) (461/256) (1031/512))) (.split 0 (.leaf false (.grouped (809/512) (883/512) (127/64))) (.leaf false (.grouped (101/64) (851/512) (523/256))))) (.leaf false (.grouped (737/512) (447/256) (521/256))))) (by decide +kernel)

theorem part2937 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, false), (3, false), (4, false), (6, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (789/512))) (by decide +kernel)

theorem part2938 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, false), (3, false), (4, false), (6, false), (5, true)]) :=
  sound _ (.split 0 (.split 5 (.leaf false (.firstMoment (789/512))) (.leaf false (.grouped (851/512) (827/512) (913/512)))) (.leaf false (.grouped (865/512) (413/256) (955/512)))) (by decide +kernel)

theorem part2939 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, false), (3, false), (4, false), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (1573/1024))) (.split 0 (.leaf false (.grouped (867/512) (865/512) (477/256))) (.leaf false (.firstMoment (789/512))))) (by decide +kernel)

theorem part2940 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, false), (3, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (781/512))) (by decide +kernel)

theorem part2941 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, false), (3, true), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (1569/1024))) (.split 6 (.leaf false (.secondMoment (413/256))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2942 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, false), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2943 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, true), (5, false), (3, false), (4, false), (6, false), (0, false)]) :=
  sound _ (.split 4 (.split 6 (.split 0 (.leaf false (.grouped (867/512) (423/256) (469/256))) (.leaf false (.grouped (835/512) (423/256) (121/64)))) (.leaf false (.grouped (851/512) (421/256) (233/128)))) (.leaf false (.secondMoment (409/256)))) (by decide +kernel)

theorem part2944 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, true), (5, false), (3, false), (4, false), (6, false), (0, true)]) :=
  sound _ (.split 5 (.leaf false (.grouped (865/512) (415/256) (479/256))) (.leaf false (.grouped (881/512) (833/512) (927/512)))) (by decide +kernel)

theorem part2945 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, true), (5, false), (3, false), (4, false), (6, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (851/512) (853/512) (475/256))) (.leaf false (.grouped (421/256) (869/512) (957/512)))) (.leaf false (.secondMoment (411/256)))) (by decide +kernel)

theorem part2946 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, true), (5, false), (3, false), (4, true)]) :=
  sound _ (.leaf false (.secondMoment (409/256))) (by decide +kernel)

theorem part2947 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, true), (5, false), (3, true), (4, false), (6, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (787/512) (831/512) (469/256))) (.leaf false (.secondMoment (205/128)))) (.leaf false (.secondMoment (51/32)))) (by decide +kernel)

theorem part2948 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, true), (5, false), (3, true), (4, false), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.grouped (421/256) (885/512) (925/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2949 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, true), (5, false), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2950 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, true), (5, true), (6, false), (4, false), (0, false)]) :=
  sound _ (.split 3 (.split 5 (.leaf false (.grouped (851/512) (829/512) (229/128))) (.leaf false (.grouped (867/512) (437/256) (965/512)))) (.split 0 (.leaf false (.grouped (787/512) (105/64) (243/128))) (.leaf false (.firstMoment (97/64))))) (by decide +kernel)

theorem part2951 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, true), (5, true), (6, false), (4, false), (0, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.grouped (889/512) (109/64) (15/8))) (.leaf false (.firstMoment (1577/1024)))) (.leaf false (.grouped (857/512) (109/64) (483/256)))) (by decide +kernel)

theorem part2952 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, true), (5, true), (6, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2953 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, true), (5, true), (6, true), (3, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (845/512) (211/128) (461/256))) (.leaf false (.grouped (861/512) (219/128) (953/512)))) (.leaf false (.grouped (851/512) (219/128) (475/256)))) (by decide +kernel)

theorem part2954 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, false), (3, true), (4, true), (5, true), (5, true), (6, true), (3, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (851/512) (221/128) (951/512))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2955 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, false), (3, false), (4, false), (0, false), (1, false), (3, false), (2, false), (6, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (949/512) (393/256) (1081/512))) (.split 5 (.split 0 (.leaf false (.grouped (487/256) (25/16) (17/8))) (.leaf false (.grouped (957/512) (3/2) (271/128)))) (.leaf false (.grouped (917/512) (779/512) (511/256))))) (by decide +kernel)

theorem part2956 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, false), (3, false), (4, false), (0, false), (1, false), (3, false), (2, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (471/256) (851/512) (1085/512))) (.leaf false (.grouped (957/512) (851/512) (509/256)))) (by decide +kernel)

theorem part2957 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, false), (3, false), (4, false), (0, false), (1, false), (3, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (949/512) (779/512) (1081/512))) (.split 0 (.split 5 (.split 0 (.leaf false (.grouped (485/256) (795/512) (545/256))) (.leaf false (.grouped (489/256) (795/512) (17/8)))) (.leaf false (.grouped (471/256) (193/128) (513/256)))) (.leaf false (.grouped (989/512) (25/16) (267/128))))) (by decide +kernel)

theorem part2958 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, false), (3, false), (4, false), (0, false), (1, false), (3, true), (5, false), (6, false)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.grouped (109/64) (759/512) (1101/512))) (.split 1 (.leaf false (.grouped (115/64) (799/512) (67/32))) (.split 2 (.leaf false (.grouped (115/64) (399/256) (67/32))) (.split 0 (.leaf false (.grouped (233/128) (791/512) (1109/512))) (.leaf false (.grouped (219/128) (791/512) (1043/512))))))) (.split 1 (.leaf false (.grouped (111/64) (759/512) (1033/512))) (.split 0 (.leaf false (.grouped (229/128) (195/128) (535/256))) (.leaf false (.grouped (923/512) (187/128) (275/128)))))) (by decide +kernel)

theorem part2959 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, false), (3, false), (4, false), (0, false), (1, false), (3, true), (5, false), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (55/32) (415/256) (1091/512))) (.split 0 (.leaf false (.grouped (7/4) (819/512) (541/256))) (.leaf false (.grouped (111/64) (819/512) (1031/512))))) (by decide +kernel)

theorem part2960 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, false), (3, false), (4, false), (0, false), (1, false), (3, true), (5, true)]) :=
  sound _ (.split 6 (.split 1 (.leaf false (.grouped (55/32) (769/512) (1035/512))) (.split 0 (.split 0 (.leaf false (.grouped (225/128) (791/512) (1043/512))) (.leaf false (.grouped (219/128) (759/512) (1041/512)))) (.leaf false (.grouped (111/64) (759/512) (1037/512))))) (.split 0 (.leaf false (.grouped (109/64) (833/512) (517/256))) (.leaf false (.grouped (119/64) (833/512) (1031/512))))) (by decide +kernel)

theorem part2961 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, false), (3, false), (4, false), (0, true), (1, false), (3, false)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (251/128) (813/512) (539/256))) (.leaf false (.grouped (243/128) (387/256) (1079/512)))) (.leaf false (.grouped (1019/512) (793/512) (537/256)))) (by decide +kernel)

theorem part2962 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, false), (3, false), (4, false), (0, true), (1, false), (3, true), (6, false), (5, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (899/512) (393/256) (137/64))) (.leaf false (.grouped (453/256) (377/256) (547/256)))) (.leaf false (.grouped (917/512) (377/256) (545/256)))) (by decide +kernel)

theorem part2963 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, false), (3, false), (4, false), (0, true), (1, false), (3, true), (6, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (903/512) (191/128) (1031/512))) (.leaf false (.grouped (917/512) (191/128) (1027/512)))) (by decide +kernel)

theorem part2964 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, false), (3, false), (4, false), (0, true), (1, false), (3, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (903/512) (831/512) (545/256))) (.leaf false (.grouped (917/512) (831/512) (1023/512)))) (by decide +kernel)

theorem part2965 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, false), (3, false), (4, false), (0, true), (1, true), (3, false), (6, false), (5, false), (3, false)]) :=
  sound _ (.split 0 (.split 2 (.split 4 (.leaf false (.grouped (119/64) (761/512) (127/64))) (.split 5 (.split 0 (.leaf false (.grouped (247/128) (759/512) (1015/512))) (.leaf false (.grouped (249/128) (759/512) (1013/512)))) (.leaf false (.grouped (15/8) (381/256) (507/256))))) (.split 1 (.leaf false (.grouped (487/256) (377/256) (261/128))) (.split 6 (.split 0 (.split 4 (.leaf false (.grouped (245/128) (191/128) (1017/512))) (.split 1 (.leaf false (.grouped (247/128) (191/128) (1015/512))) (.leaf false (.grouped (247/128) (763/512) (1047/512))))) (.leaf false (.grouped (961/512) (191/128) (253/128)))) (.leaf false (.grouped (495/256) (737/512) (507/256)))))) (.split 4 (.leaf false (.grouped (475/256) (185/128) (1011/512))) (.split 2 (.leaf false (.grouped (503/256) (761/512) (1009/512))) (.leaf false (.grouped (487/256) (753/512) (63/32)))))) (by decide +kernel)

theorem part2966 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, false), (3, false), (4, false), (0, true), (1, true), (3, false), (6, false), (5, false), (3, true)]) :=
  sound _ (.split 0 (.split 2 (.split 1 (.leaf false (.grouped (941/512) (381/256) (1053/512))) (.split 6 (.split 4 (.leaf false (.grouped (467/256) (193/128) (1025/512))) (.split 5 (.leaf false (.grouped (943/512) (385/256) (1023/512))) (.split 0 (.leaf false (.grouped (239/128) (805/512) (2/1))) (.leaf false (.grouped (963/512) (741/512) (511/256)))))) (.leaf false (.grouped (957/512) (389/256) (1023/512))))) (.split 1 (.split 0 (.leaf false (.grouped (953/512) (393/256) (33/16))) (.leaf false (.grouped (15/8) (393/256) (1021/512)))) (.split 6 (.split 4 (.split 0 (.leaf false (.grouped (473/256) (191/128) (257/128))) (.leaf false (.grouped (477/256) (175/128) (1025/512)))) (.split 5 (.split 0 (.leaf false (.grouped (237/128) (381/256) (1025/512))) (.leaf false (.grouped (963/512) (349/256) (1023/512)))) (.split 0 (.leaf false (.grouped (237/128) (765/512) (513/256))) (.leaf false (.grouped (963/512) (765/512) (1023/512)))))) (.leaf false (.grouped (957/512) (793/512) (1023/512)))))) (.split 2 (.leaf false (.grouped (939/512) (761/512) (509/256))) (.split 4 (.leaf false (.grouped (965/512) (785/512) (1021/512))) (.split 0 (.leaf false (.grouped (481/256) (777/512) (1019/512))) (.leaf false (.grouped (977/512) (785/512) (1017/512))))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
