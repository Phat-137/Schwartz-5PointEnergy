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

theorem part3841 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, false), (4, false), (1, false), (0, false), (3, true), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (117/64) (647/512) (261/128))) (.split 2 (.split 0 (.leaf false (.grouped (929/512) (373/256) (1053/512))) (.leaf false (.grouped (59/32) (357/256) (1047/512)))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part3842 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, false), (4, false), (1, false), (0, false), (3, true), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (979/512) (743/512) (1107/512))) (.split 2 (.split 0 (.leaf false (.grouped (971/512) (381/256) (1099/512))) (.leaf false (.grouped (923/512) (373/256) (555/256)))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part3843 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, false), (4, false), (1, false), (0, true)]) :=
  sound _ (.split 3 (.split 1 (.leaf false (.grouped (979/512) (711/512) (535/256))) (.split 2 (.split 0 (.leaf false (.grouped (243/128) (357/256) (539/256))) (.leaf false (.grouped (987/512) (357/256) (1073/512)))) (.leaf false (.exclude 5)))) (.split 1 (.leaf false (.grouped (455/256) (711/512) (273/128))) (.split 2 (.leaf false (.grouped (479/256) (381/256) (135/64))) (.leaf false (.exclude 5))))) (by decide +kernel)

theorem part3844 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, false), (4, true), (1, false), (0, false), (1, false)]) :=
  sound _ (.split 3 (.split 6 (.split 2 (.split 0 (.leaf false (.grouped (243/128) (697/512) (269/128))) (.leaf false (.grouped (247/128) (697/512) (535/256)))) (.leaf false (.grouped (257/128) (177/128) (67/32)))) (.leaf false (.grouped (245/128) (187/128) (67/32)))) (.split 6 (.split 5 (.split 0 (.leaf false (.grouped (1015/512) (727/512) (549/256))) (.leaf false (.grouped (479/256) (703/512) (273/128)))) (.leaf false (.grouped (499/256) (357/256) (549/256)))) (.leaf false (.grouped (475/256) (179/128) (1089/512))))) (by decide +kernel)

theorem part3845 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, false), (4, true), (1, false), (0, false), (1, true), (5, false)]) :=
  sound _ (.split 2 (.split 3 (.split 4 (.split 0 (.leaf false (.grouped (1001/512) (181/128) (1089/512))) (.leaf false (.grouped (61/32) (177/128) (1083/512)))) (.leaf false (.grouped (975/512) (189/128) (253/128)))) (.split 4 (.split 0 (.leaf false (.grouped (31/16) (189/128) (1111/512))) (.leaf false (.grouped (59/32) (177/128) (1041/512)))) (.leaf false (.secondMoment (453/256))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3846 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, false), (4, true), (1, false), (0, false), (1, true), (5, true)]) :=
  sound _ (.split 2 (.split 6 (.split 5 (.split 0 (.split 0 (.leaf false (.grouped (1029/512) (713/512) (275/128))) (.leaf false (.grouped (973/512) (681/512) (1033/512)))) (.leaf false (.grouped (969/512) (681/512) (257/128)))) (.leaf false (.grouped (945/512) (625/512) (129/64)))) (.leaf false (.grouped (945/512) (345/256) (257/128)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3847 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, false), (4, true), (1, false), (0, true), (1, false)]) :=
  sound _ (.split 6 (.split 2 (.split 0 (.leaf false (.grouped (121/64) (697/512) (537/256))) (.leaf false (.grouped (491/256) (697/512) (267/128)))) (.leaf false (.grouped (1007/512) (165/128) (535/256)))) (.leaf false (.grouped (975/512) (187/128) (535/256)))) (by decide +kernel)

theorem part3848 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, false), (4, true), (1, false), (0, true), (1, true)]) :=
  sound _ (.split 2 (.split 6 (.split 3 (.split 0 (.split 0 (.leaf false (.grouped (999/512) (325/256) (1069/512))) (.leaf false (.grouped (503/256) (341/256) (1067/512)))) (.leaf false (.grouped (1017/512) (341/256) (1061/512)))) (.split 5 (.split 0 (.leaf false (.grouped (973/512) (353/256) (1059/512))) (.leaf false (.grouped (239/128) (305/256) (511/256)))) (.leaf false (.grouped (241/128) (717/512) (257/128))))) (.leaf false (.grouped (1007/512) (751/512) (269/128)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3849 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, false), (4, true), (1, true), (5, false), (5, false), (4, false)]) :=
  sound _ (.split 2 (.split 6 (.split 2 (.split 3 (.split 0 (.split 0 (.leaf false (.grouped (937/512) (727/512) (245/128))) (.leaf false (.grouped (61/32) (703/512) (1021/512)))) (.leaf false (.grouped (483/256) (703/512) (1011/512)))) (.leaf false (.grouped (479/256) (719/512) (1007/512)))) (.leaf false (.exclude 5))) (.leaf false (.grouped (229/128) (183/128) (963/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3850 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, false), (4, true), (1, true), (5, false), (5, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (911/512) (723/512) (961/512))) (.leaf false (.secondMoment (213/128)))) (by decide +kernel)

theorem part3851 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, false), (4, true), (1, true), (5, false), (5, true), (6, false), (1, false)]) :=
  sound _ (.split 2 (.split 2 (.split 4 (.split 0 (.split 3 (.split 0 (.split 0 (.leaf false (.grouped (973/512) (723/512) (129/64))) (.leaf false (.grouped (965/512) (707/512) (257/128)))) (.leaf false (.grouped (61/32) (723/512) (1023/512)))) (.split 0 (.leaf false (.grouped (31/16) (731/512) (1055/512))) (.leaf false (.grouped (61/32) (675/512) (1049/512))))) (.split 3 (.split 0 (.leaf false (.grouped (991/512) (675/512) (1017/512))) (.leaf false (.grouped (503/256) (611/512) (1011/512)))) (.leaf false (.grouped (467/256) (675/512) (975/512))))) (.split 0 (.leaf false (.grouped (927/512) (731/512) (483/256))) (.leaf false (.grouped (989/512) (675/512) (509/256))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3852 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, false), (4, true), (1, true), (5, false), (5, true), (6, false), (1, true)]) :=
  sound _ (.split 2 (.split 2 (.split 2 (.split 4 (.split 0 (.split 3 (.split 5 (.leaf false (.grouped (117/64) (361/256) (981/512))) (.split 0 (.leaf false (.grouped (929/512) (169/128) (969/512))) (.leaf false (.grouped (61/32) (169/128) (1027/512))))) (.leaf false (.grouped (59/32) (723/512) (31/16)))) (.split 3 (.split 0 (.leaf false (.grouped (959/512) (707/512) (255/128))) (.leaf false (.grouped (503/256) (611/512) (507/256)))) (.leaf false (.grouped (483/256) (707/512) (261/128))))) (.split 0 (.leaf false (.grouped (959/512) (675/512) (243/128))) (.leaf false (.secondMoment (111/64))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3853 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, false), (4, true), (1, true), (5, false), (5, true), (6, true)]) :=
  sound _ (.split 2 (.split 4 (.split 3 (.split 0 (.leaf false (.grouped (121/64) (367/256) (1027/512))) (.leaf false (.secondMoment (57/32)))) (.leaf false (.grouped (459/256) (367/256) (489/256)))) (.leaf false (.secondMoment (225/128)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3854 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, false), (4, true), (1, true), (5, true)]) :=
  sound _ (.split 2 (.split 2 (.split 0 (.split 6 (.split 5 (.split 4 (.split 3 (.split 0 (.split 0 (.leaf false (.grouped (925/512) (727/512) (121/64))) (.leaf false (.grouped (965/512) (711/512) (1029/512)))) (.leaf false (.grouped (15/8) (727/512) (31/16)))) (.split 5 (.split 0 (.leaf false (.grouped (29/16) (677/512) (993/512))) (.leaf false (.grouped (59/32) (677/512) (987/512)))) (.leaf false (.grouped (117/64) (681/512) (991/512))))) (.split 0 (.leaf false (.grouped (57/32) (727/512) (957/512))) (.leaf false (.grouped (919/512) (711/512) (483/256))))) (.leaf false (.grouped (929/512) (743/512) (971/512)))) (.split 4 (.leaf false (.grouped (933/512) (45/32) (1007/512))) (.leaf false (.grouped (959/512) (47/32) (517/256))))) (.split 6 (.split 3 (.split 6 (.split 0 (.split 0 (.leaf false (.grouped (951/512) (349/256) (491/256))) (.leaf false (.grouped (487/256) (333/256) (1011/512)))) (.leaf false (.grouped (969/512) (349/256) (503/256)))) (.leaf false (.grouped (489/256) (367/256) (1011/512)))) (.split 5 (.split 4 (.split 0 (.leaf false (.grouped (959/512) (711/512) (1013/512))) (.leaf false (.grouped (941/512) (679/512) (975/512)))) (.leaf false (.firstMoment (1639/1024)))) (.leaf false (.grouped (229/128) (687/512) (243/128))))) (.leaf false (.grouped (975/512) (49/32) (2/1))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3855 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3856 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, true), (4, false), (6, false), (6, false)]) :=
  sound _ (.split 6 (.split 5 (.split 1 (.leaf false (.secondMoment (509/256))) (.leaf false (.secondMoment (501/256)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3857 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, true), (4, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3858 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, true), (4, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3859 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, true), (4, true), (6, false), (6, false)]) :=
  sound _ (.split 6 (.split 5 (.split 6 (.split 1 (.leaf false (.secondMoment (519/256))) (.leaf false (.secondMoment (503/256)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3860 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, true), (4, true), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3861 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, false), (2, true), (4, true), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3862 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, false), (2, true), (4, false), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (393/256))) (.split 3 (.split 6 (.leaf false (.secondMoment (125/64))) (.leaf false (.exclude 5))) (.leaf false (.firstMoment (1793/1024))))) (by decide +kernel)

theorem part3863 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, false), (2, true), (4, false), (4, true)]) :=
  sound _ (.split 6 (.split 6 (.split 0 (.leaf false (.secondMoment (521/256))) (.leaf false (.secondMoment (65/32)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3864 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, false), (2, true), (4, true), (6, false)]) :=
  sound _ (.split 5 (.split 5 (.split 0 (.leaf false (.secondMoment (233/128))) (.leaf false (.secondMoment (459/256)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3865 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, false), (2, true), (4, true), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part3866 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, false), (1, false), (0, false), (1, false)]) :=
  sound _ (.split 2 (.split 2 (.split 4 (.leaf false (.grouped (913/512) (743/512) (1071/512))) (.split 3 (.leaf false (.grouped (121/64) (743/512) (141/64))) (.leaf false (.grouped (891/512) (743/512) (1147/512))))) (.split 3 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (465/256))))) (.leaf false (.firstMoment (821/512)))) (by decide +kernel)

theorem part3867 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, false), (1, false), (0, false), (1, true)]) :=
  sound _ (.split 2 (.split 2 (.split 3 (.split 2 (.split 4 (.leaf false (.grouped (923/512) (357/256) (1071/512))) (.split 0 (.leaf false (.grouped (961/512) (373/256) (569/256))) (.leaf false (.grouped (59/32) (357/256) (1069/512))))) (.leaf false (.exclude 5))) (.split 6 (.split 0 (.leaf false (.grouped (423/256) (663/512) (583/256))) (.leaf false (.grouped (797/512) (599/512) (137/64)))) (.leaf false (.grouped (443/256) (765/512) (1113/512))))) (.split 3 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (439/256) (329/256) (555/256))) (.leaf false (.grouped (797/512) (281/256) (1103/512)))))) (.split 3 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (1673/1024))))) (by decide +kernel)

theorem part3868 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, false), (1, false), (0, true)]) :=
  sound _ (.split 2 (.split 3 (.split 2 (.split 1 (.leaf false (.grouped (449/256) (711/512) (1113/512))) (.split 0 (.leaf false (.grouped (1003/512) (743/512) (1125/512))) (.leaf false (.grouped (453/256) (695/512) (35/16))))) (.leaf false (.exclude 5))) (.split 4 (.leaf false (.grouped (115/64) (719/512) (517/256))) (.split 2 (.split 0 (.leaf false (.grouped (913/512) (735/512) (1111/512))) (.leaf false (.grouped (7/4) (703/512) (537/256)))) (.leaf false (.exclude 5))))) (.split 1 (.leaf false (.firstMoment (413/256))) (.leaf false (.secondMoment (451/256))))) (by decide +kernel)

theorem part3869 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, false), (1, true), (3, false), (0, false)]) :=
  sound _ (.split 2 (.split 2 (.split 2 (.split 2 (.split 6 (.split 1 (.split 4 (.leaf false (.grouped (971/512) (729/512) (1081/512))) (.split 0 (.leaf false (.grouped (985/512) (737/512) (1099/512))) (.leaf false (.grouped (61/32) (681/512) (1077/512))))) (.split 2 (.split 3 (.split 4 (.leaf false (.grouped (991/512) (713/512) (539/256))) (.split 0 (.leaf false (.grouped (997/512) (729/512) (1081/512))) (.leaf false (.grouped (249/128) (681/512) (1075/512))))) (.leaf false (.grouped (485/256) (729/512) (67/32)))) (.leaf false (.exclude 5)))) (.split 1 (.leaf false (.grouped (241/128) (783/512) (1065/512))) (.leaf false (.grouped (243/128) (401/256) (1071/512))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3870 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, false), (1, true), (3, false), (0, true)]) :=
  sound _ (.split 2 (.split 2 (.split 2 (.split 2 (.split 6 (.split 1 (.leaf false (.grouped (505/256) (729/512) (137/64))) (.split 4 (.leaf false (.grouped (985/512) (177/128) (537/256))) (.leaf false (.grouped (503/256) (183/128) (1073/512))))) (.leaf false (.grouped (481/256) (781/512) (1055/512)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3871 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, false), (1, true), (3, true), (2, false)]) :=
  sound _ (.split 2 (.split 6 (.split 0 (.split 1 (.split 2 (.split 0 (.leaf false (.grouped (423/256) (671/512) (277/128))) (.leaf false (.grouped (797/512) (607/512) (551/256)))) (.leaf false (.grouped (455/256) (681/512) (139/64)))) (.split 4 (.leaf false (.grouped (449/256) (703/512) (545/256))) (.split 2 (.leaf false (.grouped (907/512) (357/256) (271/128))) (.leaf false (.exclude 5))))) (.split 1 (.leaf false (.grouped (235/128) (177/128) (1111/512))) (.split 0 (.leaf false (.grouped (231/128) (695/512) (273/128))) (.leaf false (.grouped (891/512) (647/512) (551/256)))))) (.split 4 (.split 1 (.leaf false (.grouped (107/64) (361/256) (2/1))) (.leaf false (.grouped (113/64) (765/512) (1035/512)))) (.split 2 (.split 0 (.leaf false (.grouped (907/512) (771/512) (1061/512))) (.leaf false (.grouped (825/512) (675/512) (1083/512)))) (.leaf false (.exclude 5))))) (.split 4 (.split 3 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (1671/1024)))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part3872 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, false), (1, true), (3, true), (2, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (1751/1024)))) (by decide +kernel)

theorem part3873 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, true), (5, false), (4, false), (6, false), (5, false)]) :=
  sound _ (.split 3 (.split 4 (.split 0 (.split 1 (.leaf false (.secondMoment (193/128))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (403/256))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3874 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, true), (5, false), (4, false), (6, false), (5, true), (3, false)]) :=
  sound _ (.split 2 (.split 2 (.split 1 (.split 0 (.split 1 (.leaf false (.grouped (899/512) (19/16) (1067/512))) (.leaf false (.grouped (995/512) (11/8) (537/256)))) (.leaf false (.grouped (961/512) (697/512) (1055/512)))) (.split 2 (.split 6 (.split 0 (.leaf false (.grouped (963/512) (645/512) (509/256))) (.leaf false (.secondMoment (443/256)))) (.leaf false (.grouped (945/512) (683/512) (1007/512)))) (.leaf false (.exclude 5)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3875 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, true), (5, false), (4, false), (6, false), (5, true), (3, true)]) :=
  sound _ (.split 4 (.split 0 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (51/32)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part3876 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, true), (5, false), (4, false), (6, true), (3, false)]) :=
  sound _ (.split 2 (.split 2 (.split 5 (.leaf false (.secondMoment (437/256))) (.split 0 (.split 1 (.leaf false (.grouped (963/512) (23/16) (265/128))) (.leaf false (.grouped (931/512) (715/512) (505/256)))) (.leaf false (.grouped (897/512) (381/256) (493/256))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3877 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, true), (5, false), (4, false), (6, true), (3, true)]) :=
  sound _ (.split 2 (.split 2 (.split 2 (.leaf false (.secondMoment (471/256))) (.leaf false (.secondMoment (477/256)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3878 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, true), (5, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part3879 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, true), (5, true), (5, false), (4, false), (1, false)]) :=
  sound _ (.split 2 (.split 2 (.split 3 (.split 1 (.split 0 (.leaf false (.grouped (963/512) (355/256) (1129/512))) (.leaf false (.grouped (929/512) (323/256) (527/256)))) (.split 0 (.split 2 (.leaf false (.grouped (963/512) (745/512) (551/256))) (.leaf false (.exclude 5))) (.leaf false (.grouped (961/512) (727/512) (281/128))))) (.split 0 (.split 6 (.leaf false (.grouped (947/512) (359/256) (1045/512))) (.leaf false (.secondMoment (243/128)))) (.leaf false (.grouped (969/512) (751/512) (1107/512))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part3880 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, true), (2, true), (3, false), (4, false), (0, false), (1, true), (5, false), (3, true), (6, true), (4, true), (5, true), (5, false), (4, false), (1, true)]) :=
  sound _ (.split 2 (.split 2 (.split 2 (.split 2 (.split 6 (.split 3 (.split 0 (.split 0 (.leaf false (.grouped (955/512) (711/512) (1021/512))) (.leaf false (.grouped (469/256) (679/512) (1015/512)))) (.leaf false (.grouped (977/512) (711/512) (1037/512)))) (.leaf false (.grouped (469/256) (679/512) (1039/512)))) (.split 0 (.leaf false (.grouped (925/512) (749/512) (1021/512))) (.leaf false (.grouped (955/512) (749/512) (1075/512))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
