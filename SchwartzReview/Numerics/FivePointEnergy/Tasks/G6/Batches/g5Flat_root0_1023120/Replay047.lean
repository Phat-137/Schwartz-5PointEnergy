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

theorem part3049 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, false), (3, false), (1, true), (0, true)]) :=
  sound _ (.split 1 (.split 0 (.split 2 (.leaf false (.grouped (907/512) (13/8) (1071/512))) (.split 0 (.leaf false (.grouped (935/512) (791/512) (547/256))) (.leaf false (.grouped (927/512) (775/512) (265/128))))) (.leaf false (.grouped (461/256) (205/128) (1069/512)))) (.split 2 (.split 3 (.split 0 (.split 0 (.leaf false (.grouped (227/128) (207/128) (33/16))) (.leaf false (.grouped (915/512) (203/128) (527/256)))) (.leaf false (.grouped (447/256) (203/128) (525/256)))) (.leaf false (.grouped (57/32) (209/128) (1047/512)))) (.split 6 (.split 3 (.split 5 (.split 0 (.leaf false (.grouped (61/32) (747/512) (1063/512))) (.leaf false (.grouped (495/256) (699/512) (529/256)))) (.leaf false (.grouped (967/512) (379/256) (1045/512)))) (.leaf false (.grouped (61/32) (739/512) (1073/512)))) (.leaf false (.grouped (465/256) (97/64) (1057/512)))))) (by decide +kernel)

theorem part3050 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, false), (3, true), (1, false)]) :=
  sound _ (.split 0 (.split 1 (.split 0 (.leaf false (.grouped (447/256) (833/512) (1101/512))) (.leaf false (.grouped (861/512) (785/512) (1129/512)))) (.split 2 (.split 0 (.leaf false (.grouped (451/256) (849/512) (1107/512))) (.leaf false (.grouped (893/512) (825/512) (535/256)))) (.split 0 (.leaf false (.grouped (447/256) (801/512) (1115/512))) (.leaf false (.grouped (861/512) (753/512) (571/256)))))) (.split 1 (.leaf false (.grouped (221/128) (785/512) (35/16))) (.leaf false (.grouped (233/128) (207/128) (1097/512))))) (by decide +kernel)

theorem part3051 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, false), (3, true), (1, true)]) :=
  sound _ (.split 2 (.split 1 (.split 0 (.split 6 (.split 3 (.split 0 (.leaf false (.grouped (899/512) (47/32) (543/256))) (.leaf false (.grouped (441/256) (43/32) (1081/512)))) (.leaf false (.grouped (867/512) (47/32) (1093/512)))) (.leaf false (.grouped (451/256) (435/256) (535/256)))) (.leaf false (.grouped (229/128) (13/8) (535/256)))) (.split 0 (.split 6 (.split 3 (.split 0 (.leaf false (.grouped (915/512) (199/128) (273/128))) (.leaf false (.grouped (441/256) (187/128) (1087/512)))) (.leaf false (.grouped (867/512) (195/128) (1101/512)))) (.leaf false (.grouped (451/256) (433/256) (1047/512)))) (.leaf false (.grouped (233/128) (209/128) (539/256))))) (.split 0 (.split 1 (.split 6 (.split 0 (.leaf false (.grouped (447/256) (95/64) (1099/512))) (.leaf false (.grouped (861/512) (89/64) (547/256)))) (.leaf false (.grouped (443/256) (813/512) (1079/512)))) (.split 6 (.split 3 (.leaf false (.grouped (465/256) (763/512) (1081/512))) (.leaf false (.grouped (835/512) (707/512) (1111/512)))) (.leaf false (.grouped (443/256) (101/64) (33/16))))) (.split 1 (.leaf false (.grouped (233/128) (791/512) (539/256))) (.leaf false (.grouped (235/128) (795/512) (535/256)))))) (by decide +kernel)

theorem part3052 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, false), (4, false), (3, false), (1, false), (0, false)]) :=
  sound _ (.split 1 (.split 0 (.leaf false (.grouped (891/512) (203/128) (1081/512))) (.leaf false (.grouped (453/256) (195/128) (261/128)))) (.split 6 (.split 2 (.split 0 (.leaf false (.grouped (955/512) (785/512) (1057/512))) (.leaf false (.grouped (453/256) (689/512) (263/128)))) (.leaf false (.grouped (963/512) (381/256) (265/128)))) (.leaf false (.grouped (899/512) (201/128) (131/64))))) (by decide +kernel)

theorem part3053 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, false), (4, false), (3, false), (1, false), (0, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.grouped (921/512) (199/128) (1027/512))) (.leaf false (.grouped (117/64) (169/128) (519/256)))) (.leaf false (.grouped (865/512) (747/512) (517/256)))) (by decide +kernel)

theorem part3054 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, false), (4, false), (3, false), (1, true), (0, false)]) :=
  sound _ (.split 5 (.leaf false (.grouped (867/512) (787/512) (961/512))) (.split 6 (.split 4 (.split 0 (.leaf false (.grouped (899/512) (195/128) (61/32))) (.leaf false (.grouped (915/512) (189/128) (501/256)))) (.leaf false (.firstMoment (1577/1024)))) (.leaf false (.grouped (899/512) (795/512) (497/256))))) (by decide +kernel)

theorem part3055 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, false), (4, false), (3, false), (1, true), (0, true)]) :=
  sound _ (.split 6 (.split 2 (.leaf false (.grouped (897/512) (97/64) (985/512))) (.leaf false (.grouped (913/512) (751/512) (975/512)))) (.leaf false (.grouped (865/512) (397/256) (491/256)))) (by decide +kernel)

theorem part3056 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, false), (4, false), (3, true)]) :=
  sound _ (.split 6 (.split 4 (.split 6 (.leaf false (.grouped (57/32) (749/512) (997/512))) (.leaf false (.secondMoment (7/4)))) (.leaf false (.firstMoment (3/2)))) (.split 6 (.split 0 (.leaf false (.secondMoment (7/4))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (437/256) (103/64) (59/32))))) (by decide +kernel)

theorem part3057 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (103/64))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3058 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, true), (1, false), (1, false), (0, false)]) :=
  sound _ (.split 3 (.split 4 (.split 0 (.leaf false (.grouped (891/512) (789/512) (279/128))) (.leaf false (.grouped (421/256) (789/512) (131/64)))) (.split 5 (.leaf false (.secondMoment (107/64))) (.leaf false (.grouped (871/512) (793/512) (65/32))))) (.split 4 (.split 0 (.leaf false (.grouped (915/512) (821/512) (1131/512))) (.leaf false (.grouped (899/512) (789/512) (1063/512)))) (.split 0 (.leaf false (.grouped (27/16) (789/512) (989/512))) (.leaf false (.grouped (879/512) (789/512) (131/64)))))) (by decide +kernel)

theorem part3059 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, true), (1, false), (1, false), (0, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.grouped (227/128) (789/512) (1099/512))) (.leaf false (.grouped (445/256) (789/512) (1031/512)))) (.split 0 (.leaf false (.grouped (115/64) (821/512) (1113/512))) (.leaf false (.grouped (887/512) (789/512) (1045/512))))) (by decide +kernel)

theorem part3060 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, true), (1, false), (1, true), (0, false)]) :=
  sound _ (.split 3 (.split 4 (.split 6 (.split 2 (.split 0 (.leaf false (.grouped (923/512) (199/128) (1061/512))) (.leaf false (.grouped (453/256) (191/128) (33/16)))) (.leaf false (.grouped (979/512) (193/128) (1097/512)))) (.leaf false (.grouped (907/512) (821/512) (1069/512)))) (.split 5 (.leaf false (.secondMoment (419/256))) (.split 0 (.leaf false (.grouped (863/512) (195/128) (493/256))) (.leaf false (.secondMoment (417/256)))))) (.split 4 (.split 2 (.split 0 (.leaf false (.grouped (915/512) (211/128) (1073/512))) (.leaf false (.grouped (899/512) (199/128) (1069/512)))) (.leaf false (.grouped (939/512) (201/128) (139/64)))) (.split 0 (.leaf false (.grouped (53/32) (101/64) (475/256))) (.leaf false (.grouped (847/512) (101/64) (993/512)))))) (by decide +kernel)

theorem part3061 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, true), (1, false), (1, true), (0, true)]) :=
  sound _ (.split 3 (.split 4 (.split 0 (.leaf false (.grouped (889/512) (101/64) (1049/512))) (.leaf false (.grouped (109/64) (97/64) (1045/512)))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (901/512) (195/128) (519/256))))) (.split 4 (.leaf false (.grouped (945/512) (13/8) (1127/512))) (.leaf false (.grouped (901/512) (101/64) (1049/512))))) (by decide +kernel)

theorem part3062 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, true), (1, true), (3, false), (2, false)]) :=
  sound _ (.split 4 (.split 0 (.split 6 (.split 5 (.split 5 (.leaf false (.grouped (915/512) (805/512) (501/256))) (.leaf false (.grouped (915/512) (25/16) (1003/512)))) (.leaf false (.grouped (923/512) (403/256) (509/256)))) (.split 5 (.leaf false (.grouped (899/512) (205/128) (995/512))) (.leaf false (.grouped (899/512) (413/256) (265/128))))) (.split 6 (.split 5 (.split 0 (.leaf false (.grouped (889/512) (375/256) (497/256))) (.leaf false (.grouped (117/64) (375/256) (495/256)))) (.leaf false (.grouped (929/512) (379/256) (993/512)))) (.leaf false (.grouped (865/512) (823/512) (985/512))))) (.split 5 (.leaf false (.grouped (885/512) (783/512) (949/512))) (.split 0 (.leaf false (.grouped (871/512) (395/256) (247/128))) (.leaf false (.secondMoment (419/256)))))) (by decide +kernel)

theorem part3063 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, true), (1, true), (3, false), (2, true)]) :=
  sound _ (.split 4 (.split 0 (.split 5 (.split 6 (.split 5 (.leaf false (.grouped (923/512) (189/128) (497/256))) (.leaf false (.grouped (931/512) (759/512) (1011/512)))) (.leaf false (.grouped (899/512) (779/512) (501/256)))) (.split 0 (.leaf false (.grouped (915/512) (797/512) (1025/512))) (.leaf false (.grouped (437/256) (781/512) (251/128))))) (.split 6 (.split 5 (.split 0 (.leaf false (.grouped (953/512) (757/512) (1033/512))) (.leaf false (.grouped (117/64) (709/512) (249/128)))) (.leaf false (.grouped (929/512) (717/512) (125/64)))) (.leaf false (.grouped (929/512) (391/256) (33/16))))) (.split 5 (.leaf false (.grouped (917/512) (387/256) (239/128))) (.split 0 (.leaf false (.grouped (903/512) (781/512) (249/128))) (.leaf false (.secondMoment (423/256)))))) (by decide +kernel)

theorem part3064 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, false), (6, true), (1, true), (2, true), (2, true), (3, true), (4, true), (5, true), (1, true), (3, true)]) :=
  sound _ (.split 4 (.split 5 (.split 6 (.split 6 (.leaf false (.grouped (461/256) (93/64) (497/256))) (.leaf false (.grouped (453/256) (195/128) (255/128)))) (.leaf false (.grouped (437/256) (831/512) (489/256)))) (.split 6 (.split 0 (.leaf false (.grouped (907/512) (385/256) (499/256))) (.leaf false (.grouped (921/512) (369/256) (1019/512)))) (.leaf false (.grouped (437/256) (419/256) (507/256))))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (431/256) (401/256) (237/128))))) (by decide +kernel)

theorem part3065 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, false), (5, false), (6, false)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.firstMoment (3/2))) (.split 4 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3066 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, false), (5, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (811/512) (197/128) (931/512))) (by decide +kernel)

theorem part3067 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, false), (5, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (907/512) (93/64) (253/128))) (.leaf false (.grouped (843/512) (11/8) (957/512)))) (by decide +kernel)

theorem part3068 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, false), (5, false), (6, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (811/512) (771/512) (229/128))) (by decide +kernel)

theorem part3069 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, false), (5, false), (6, true), (1, true), (2, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (893/512) (383/256) (233/128))) (by decide +kernel)

theorem part3070 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, false), (5, false), (6, true), (1, true), (2, true), (3, true), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (225/128) (195/128) (509/256))) (.leaf false (.grouped (221/128) (391/256) (487/256)))) (by decide +kernel)

theorem part3071 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, false), (5, false), (6, true), (1, true), (2, true), (3, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (229/128) (351/256) (503/256))) (.leaf false (.grouped (225/128) (717/512) (491/256)))) (by decide +kernel)

theorem part3072 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3073 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (6, false), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3074 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (6, false), (3, true), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3075 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (6, false), (3, true), (2, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3076 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (6, false), (3, true), (2, true), (4, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3077 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (429/256) (213/128) (57/32))) (by decide +kernel)

theorem part3078 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (461/256) (93/64) (1007/512))) (.leaf false (.grouped (429/256) (23/16) (119/64)))) (by decide +kernel)

theorem part3079 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (6, true), (1, true), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (405/256) (379/256) (915/512))) (.leaf false (.grouped (413/256) (781/512) (457/256)))) (by decide +kernel)

theorem part3080 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (6, true), (1, true), (2, true), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (227/128) (739/512) (59/32))) (.leaf false (.grouped (223/128) (757/512) (943/512)))) (by decide +kernel)

theorem part3081 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (6, true), (1, true), (2, true), (3, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (851/512) (97/64) (235/128))) (by decide +kernel)

theorem part3082 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, false), (6, true), (1, true), (2, true), (3, true), (2, true)]) :=
  sound _ (.split 5 (.split 1 (.leaf false (.grouped (931/512) (347/256) (1005/512))) (.leaf false (.grouped (915/512) (355/256) (981/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3083 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, false), (0, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3084 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (6, false), (3, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3085 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (6, false), (3, true), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (409/256) (195/128) (459/256)))) (by decide +kernel)

theorem part3086 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (6, false), (3, true), (2, true), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3087 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (6, false), (3, true), (2, true), (4, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3088 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (6, false), (3, true), (2, true), (4, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3089 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (857/512) (211/128) (463/256))) (by decide +kernel)

theorem part3090 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (955/512) (361/256) (31/16))) (.split 1 (.leaf false (.grouped (441/256) (93/64) (1019/512))) (.leaf false (.grouped (441/256) (11/8) (1029/512))))) (by decide +kernel)

theorem part3091 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (6, true), (1, true), (6, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (923/512) (25/16) (931/512))) (by decide +kernel)

theorem part3092 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (6, true), (1, true), (6, false), (3, true), (2, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3093 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (6, true), (1, true), (6, false), (3, true), (2, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (441/256) (759/512) (979/512))) (.leaf false (.grouped (449/256) (89/64) (965/512)))) (by decide +kernel)

theorem part3094 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (6, true), (1, true), (6, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (923/512) (205/128) (937/512))) (by decide +kernel)

theorem part3095 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (6, true), (1, true), (6, true), (3, true), (2, false)]) :=
  sound _ (.leaf false (.firstMoment (193/128))) (by decide +kernel)

theorem part3096 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, false), (6, true), (1, true), (6, true), (3, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (441/256) (379/256) (491/256))) (.leaf false (.grouped (437/256) (95/64) (973/512)))) (by decide +kernel)

theorem part3097 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3098 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, false), (5, false), (3, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3099 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, false), (5, false), (3, true), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (51/32))) (.leaf false (.grouped (833/512) (195/128) (457/256)))) (by decide +kernel)

theorem part3100 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, false), (5, false), (3, true), (2, true), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3101 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, false), (5, false), (3, true), (2, true), (4, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 1 (.leaf false (.secondMoment (197/128))) (.leaf false (.grouped (217/128) (91/64) (231/128))))) (by decide +kernel)

theorem part3102 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, false), (5, false), (3, true), (2, true), (4, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3103 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3104 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, true), (5, false), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (109/64) (213/128) (231/128))) (by decide +kernel)

theorem part3105 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, true), (5, false), (1, false), (2, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (111/64) (97/64) (997/512))) (.leaf false (.grouped (111/64) (693/512) (1007/512)))) (by decide +kernel)

theorem part3106 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, true), (5, false), (1, true), (6, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (461/256) (49/32) (895/512))) (by decide +kernel)

theorem part3107 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, true), (5, false), (1, true), (6, false), (3, true), (2, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3108 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, true), (5, false), (1, true), (6, false), (3, true), (2, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (897/512) (759/512) (975/512))) (.leaf false (.grouped (913/512) (91/64) (975/512)))) (by decide +kernel)

theorem part3109 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, true), (5, false), (1, true), (6, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (469/256) (205/128) (933/512))) (by decide +kernel)

theorem part3110 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, true), (5, false), (1, true), (6, true), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (785/512) (761/512) (457/256))) (.leaf false (.grouped (801/512) (383/256) (921/512)))) (by decide +kernel)

theorem part3111 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, false), (0, true), (0, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3112 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, false), (5, false), (2, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (233/128) (461/256) (997/512))) (by decide +kernel)

theorem part3113 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, false), (5, false), (2, false), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (859/512) (117/64) (1001/512))) (.leaf false (.grouped (843/512) (431/256) (473/256)))) (by decide +kernel)

theorem part3114 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, false), (5, false), (2, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (225/128) (99/64) (1001/512))) (by decide +kernel)

theorem part3115 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, false), (5, false), (2, true), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (859/512) (407/256) (509/256))) (.split 0 (.leaf false (.grouped (213/128) (387/256) (517/256))) (.leaf false (.grouped (867/512) (387/256) (515/256))))) (by decide +kernel)

theorem part3116 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3117 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, true), (5, false), (0, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (843/512) (107/64) (115/64))) (by decide +kernel)

theorem part3118 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, true), (5, false), (0, false), (2, true), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (925/512) (809/512) (477/256))) (.leaf false (.grouped (893/512) (397/256) (955/512)))) (by decide +kernel)

theorem part3119 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, true), (5, false), (0, false), (2, true), (3, true)]) :=
  sound _ (.split 5 (.split 2 (.leaf false (.grouped (211/128) (791/512) (485/256))) (.split 1 (.leaf false (.grouped (229/128) (765/512) (267/128))) (.leaf false (.grouped (229/128) (187/128) (1017/512))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3120 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, true), (5, false), (0, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (413/256) (103/64) (459/256))) (by decide +kernel)

theorem part3121 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, true), (5, false), (0, true), (2, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (225/128) (201/128) (933/512))) (by decide +kernel)

theorem part3122 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, true), (5, false), (0, true), (2, true), (3, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (827/512) (781/512) (929/512))) (.split 1 (.leaf false (.grouped (931/512) (771/512) (1061/512))) (.leaf false (.grouped (899/512) (755/512) (63/32))))) (by decide +kernel)

theorem part3123 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, false), (1, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3124 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, true), (1, false), (5, false), (2, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (233/128) (461/256) (999/512))) (by decide +kernel)

theorem part3125 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, true), (1, false), (5, false), (2, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (213/128) (461/256) (993/512))) (.leaf false (.grouped (867/512) (461/256) (31/16)))) (by decide +kernel)

theorem part3126 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, true), (1, false), (5, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (425/256) (407/256) (997/512))) (.split 2 (.leaf false (.grouped (425/256) (203/128) (507/256))) (.leaf false (.grouped (425/256) (185/128) (1017/512))))) (by decide +kernel)

theorem part3127 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, true), (1, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3128 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, true), (1, true), (5, false), (2, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (233/128) (889/512) (59/32))) (by decide +kernel)

theorem part3129 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, true), (1, true), (5, false), (2, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (213/128) (889/512) (119/64))) (.leaf false (.grouped (867/512) (889/512) (951/512)))) (by decide +kernel)

theorem part3130 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, true), (1, true), (5, false), (2, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (893/512) (201/128) (477/256))) (.leaf false (.grouped (227/128) (201/128) (951/512)))) (by decide +kernel)

theorem part3131 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, true), (1, true), (5, false), (2, true), (3, true)]) :=
  sound _ (.split 5 (.split 5 (.split 6 (.split 0 (.leaf false (.grouped (205/128) (391/256) (955/512))) (.leaf false (.grouped (835/512) (391/256) (123/64)))) (.leaf false (.grouped (811/512) (781/512) (963/512)))) (.leaf false (.grouped (811/512) (385/256) (949/512)))) (.leaf false (.grouped (859/512) (809/512) (979/512)))) (by decide +kernel)

theorem part3132 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, false), (6, true), (1, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part3133 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, true), (6, false), (5, false), (1, false), (2, false), (3, false)]) :=
  sound _ (.leaf false (.secondMoment (429/256))) (by decide +kernel)

theorem part3134 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, false), (3, false), (4, false), (0, false), (5, true), (6, true), (0, true), (6, false), (5, false), (1, false), (2, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (441/256) (445/256) (965/512))) (.leaf false (.grouped (881/512) (453/256) (249/128)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
