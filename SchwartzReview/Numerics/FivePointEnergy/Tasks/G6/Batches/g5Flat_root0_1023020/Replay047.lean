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

theorem part2015 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, false), (4, true), (5, false), (1, false)]) :=
  sound _ (.split 2 (.split 4 (.split 4 (.split 0 (.leaf true (.grouped (991/512) (313/256) (1013/512))) (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.grouped (543/256) (265/256) (499/256))) (.split 6 (.split 5 (.leaf false (.grouped (493/256) (629/512) (983/512))) (.split 4 (.split 0 (.leaf true (.grouped (485/256) (311/256) (487/256))) (.split 0 (.leaf false (.grouped (497/256) (311/256) (485/256))) (.leaf false (.grouped (507/256) (287/256) (125/64))))) (.leaf true (.grouped (253/128) (287/256) (117/64))))) (.leaf false (.grouped (505/256) (323/256) (1003/512)))))))) (.leaf true (.grouped (541/256) (265/256) (999/512)))) (.leaf false (.exclude 6))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2016 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, false), (4, true), (5, false), (1, true)]) :=
  sound _ (.split 2 (.split 2 (.split 6 (.split 1 (.split 5 (.leaf true (.grouped (507/256) (303/256) (125/64))) (.split 1 (.split 1 (.leaf true (.grouped (523/256) (575/512) (1065/512))) (.leaf true (.grouped (523/256) (575/512) (533/256)))) (.leaf true (.grouped (515/256) (315/256) (521/256))))) (.leaf true (.grouped (515/256) (621/512) (1033/512)))) (.leaf true (.grouped (491/256) (323/256) (251/128)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2017 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, false), (4, true), (5, true), (1, false)]) :=
  sound _ (.split 2 (.split 4 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.grouped (495/256) (629/512) (999/512))) (.split 1 (.split 6 (.split 1 (.leaf true (.grouped (1045/512) (613/512) (133/64))) (.split 1 (.leaf true (.grouped (1045/512) (611/512) (1065/512))) (.leaf true (.grouped (1061/512) (313/256) (1081/512))))) (.leaf true (.grouped (1045/512) (155/128) (267/128)))) (.split 6 (.split 2 (.split 1 (.leaf true (.grouped (1069/512) (629/512) (1081/512))) (.leaf true (.grouped (1069/512) (159/128) (541/256)))) (.leaf false (.exclude 5))) (.leaf true (.grouped (1045/512) (21/16) (1069/512)))))))) (.leaf false (.exclude 6))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2018 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, false), (4, true), (5, true), (1, true)]) :=
  sound _ (.split 2 (.split 2 (.split 4 (.split 4 (.split 2 (.split 6 (.split 1 (.split 1 (.leaf true (.grouped (521/256) (613/512) (267/128))) (.leaf true (.grouped (521/256) (145/128) (1067/512)))) (.leaf true (.grouped (521/256) (611/512) (1067/512)))) (.leaf true (.grouped (517/256) (169/128) (1055/512)))) (.leaf false (.exclude 5))) (.leaf true (.grouped (541/256) (533/512) (501/256)))) (.leaf false (.exclude 6))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2019 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, true), (4, false), (5, false), (0, false)]) :=
  sound _ (.split 2 (.split 5 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.empty)) (.split 3 (.leaf true (.secondMoment (411/256))) (.split 6 (.split 0 (.leaf false (.grouped (1007/512) (307/256) (951/512))) (.split 1 (.leaf false (.grouped (1051/512) (519/512) (1009/512))) (.leaf false (.grouped (1019/512) (313/256) (61/32))))) (.split 0 (.leaf false (.grouped (1039/512) (621/512) (951/512))) (.leaf false (.grouped (987/512) (653/512) (945/512)))))))) (.leaf false (.grouped (983/512) (661/512) (961/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2020 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, true), (4, false), (5, false), (0, true), (6, false), (4, false)]) :=
  sound _ (.split 2 (.split 5 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (135/64) (259/256) (995/512))) (.split 3 (.split 0 (.leaf false (.grouped (1065/512) (259/256) (501/256))) (.leaf false (.grouped (253/128) (291/256) (931/512)))) (.split 0 (.leaf false (.grouped (941/512) (315/256) (959/512))) (.leaf false (.grouped (997/512) (315/256) (971/512))))))) (.leaf false (.grouped (1001/512) (293/256) (499/256)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2021 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, true), (4, false), (5, false), (0, true), (6, false), (4, true)]) :=
  sound _ (.split 2 (.split 5 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.grouped (123/64) (307/256) (233/128))) (.split 0 (.leaf false (.grouped (965/512) (307/256) (487/256))) (.leaf false (.grouped (243/128) (307/256) (485/256))))))) (.leaf false (.grouped (63/32) (293/256) (933/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2022 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, true), (4, false), (5, false), (0, true), (6, true)]) :=
  sound _ (.split 2 (.split 5 (.split 0 (.leaf false (.grouped (471/256) (677/512) (963/512))) (.split 1 (.leaf false (.grouped (537/256) (279/256) (999/512))) (.leaf false (.grouped (505/256) (665/512) (965/512))))) (.leaf false (.grouped (503/256) (625/512) (997/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2023 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, true), (4, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (983/512) (151/128) (59/32))) (.leaf false (.grouped (503/256) (151/128) (465/256)))) (by decide +kernel)

theorem part2024 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, true), (4, true)]) :=
  sound _ (.split 2 (.split 5 (.split 6 (.split 6 (.split 1 (.leaf true (.grouped (539/256) (1/1) (125/64))) (.leaf true (.grouped (507/256) (603/512) (967/512)))) (.leaf true (.grouped (483/256) (321/256) (969/512)))) (.leaf true (.grouped (491/256) (655/512) (243/128)))) (.leaf true (.grouped (539/256) (275/256) (999/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2025 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2026 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2027 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, true), (6, false), (4, false)]) :=
  sound _ (.split 6 (.split 5 (.split 1 (.leaf false (.secondMoment (129/64))) (.leaf false (.secondMoment (501/256)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2028 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, true), (6, false), (4, true)]) :=
  sound _ (.split 6 (.leaf true (.secondMoment (247/128))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2029 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, true), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2030 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, true), (2, false), (2, false), (1, false), (4, false), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (983/512) (711/512) (535/256))) (.split 2 (.split 6 (.split 0 (.leaf false (.grouped (1007/512) (357/256) (1077/512))) (.leaf false (.grouped (1019/512) (357/256) (1071/512)))) (.leaf false (.grouped (983/512) (687/512) (1009/512)))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part2031 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, true), (2, false), (2, false), (1, false), (4, false), (0, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (503/256) (711/512) (1059/512))) (by decide +kernel)

theorem part2032 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, true), (2, false), (2, false), (1, false), (4, false), (0, true), (1, true)]) :=
  sound _ (.split 2 (.split 4 (.split 0 (.leaf false (.grouped (993/512) (357/256) (1071/512))) (.leaf false (.grouped (251/128) (357/256) (1065/512)))) (.leaf false (.grouped (33/16) (373/256) (1065/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2033 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, true), (2, false), (2, false), (1, false), (4, true)]) :=
  sound _ (.split 1 (.leaf true (.grouped (507/256) (711/512) (133/64))) (.split 2 (.leaf true (.grouped (507/256) (357/256) (1067/512))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part2034 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, true), (2, false), (2, false), (1, true), (2, false), (4, false), (6, false), (5, false), (4, false), (0, false)]) :=
  sound _ (.split 2 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.empty)) (.split 3 (.leaf true (.grouped (15/8) (729/512) (1011/512))) (.split 1 (.split 1 (.leaf false (.grouped (509/256) (183/128) (1061/512))) (.split 2 (.split 0 (.leaf false (.grouped (497/256) (725/512) (1051/512))) (.leaf false (.grouped (507/256) (733/512) (1061/512)))) (.leaf false (.exclude 5)))) (.split 2 (.split 2 (.split 0 (.split 6 (.split 5 (.split 6 (.split 3 (.leaf true (.grouped (65/32) (583/512) (1017/512))) (.split 4 (.split 3 (.leaf true (.grouped (251/128) (679/512) (509/256))) (.split 1 (.leaf false (.grouped (499/256) (695/512) (1021/512))) (.split 0 (.leaf false (.grouped (249/128) (339/256) (511/256))) (.leaf false (.grouped (125/64) (339/256) (255/128)))))) (.split 0 (.leaf false (.grouped (515/256) (647/512) (1023/512))) (.leaf false (.grouped (251/128) (679/512) (255/128)))))) (.leaf false (.grouped (501/256) (349/256) (1019/512)))) (.leaf false (.grouped (501/256) (715/512) (1003/512)))) (.leaf false (.grouped (485/256) (87/64) (1019/512)))) (.split 6 (.split 5 (.split 4 (.split 6 (.split 3 (.split 0 (.leaf false (.grouped (261/128) (647/512) (1015/512))) (.leaf false (.grouped (493/256) (647/512) (253/128)))) (.split 1 (.leaf false (.grouped (63/32) (679/512) (131/64))) (.split 0 (.leaf false (.grouped (503/256) (347/256) (1017/512))) (.leaf false (.grouped (505/256) (339/256) (127/64)))))) (.leaf false (.grouped (245/128) (357/256) (507/256)))) (.split 3 (.leaf false (.grouped (493/256) (11/8) (507/256))) (.split 0 (.leaf false (.grouped (63/32) (11/8) (1019/512))) (.leaf false (.grouped (245/128) (43/32) (1017/512)))))) (.split 0 (.leaf false (.grouped (489/256) (691/512) (983/512))) (.leaf false (.grouped (121/64) (707/512) (981/512))))) (.leaf false (.grouped (491/256) (87/64) (507/256))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2035 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, true), (2, false), (2, false), (1, true), (2, false), (4, false), (6, false), (5, false), (4, false), (0, true), (1, false)]) :=
  sound _ (.split 2 (.split 1 (.leaf false (.grouped (1033/512) (181/128) (1067/512))) (.split 2 (.split 0 (.leaf false (.grouped (1009/512) (725/512) (65/32))) (.leaf false (.grouped (259/128) (725/512) (1067/512)))) (.leaf false (.exclude 5)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2036 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, true), (2, false), (2, false), (1, true), (2, false), (4, false), (6, false), (5, false), (4, false), (0, true), (1, true)]) :=
  sound _ (.split 2 (.split 2 (.split 2 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (127/64) (169/128) (125/64))) (.split 3 (.split 3 (.leaf true (.grouped (127/64) (169/128) (125/64))) (.split 5 (.split 0 (.leaf false (.grouped (969/512) (361/256) (503/256))) (.leaf false (.grouped (977/512) (353/256) (1003/512)))) (.leaf false (.grouped (973/512) (709/512) (251/128))))) (.split 6 (.split 5 (.split 4 (.split 0 (.split 3 (.leaf false (.grouped (61/32) (89/64) (505/256))) (.split 0 (.leaf false (.grouped (491/256) (89/64) (507/256))) (.leaf false (.grouped (493/256) (43/32) (253/128))))) (.split 3 (.leaf false (.grouped (125/64) (41/32) (1007/512))) (.leaf false (.grouped (31/16) (43/32) (505/256))))) (.split 0 (.split 3 (.leaf false (.grouped (497/256) (43/32) (1011/512))) (.leaf false (.grouped (493/256) (11/8) (1015/512)))) (.leaf false (.grouped (997/512) (11/8) (1025/512))))) (.split 0 (.split 0 (.leaf false (.grouped (987/512) (691/512) (979/512))) (.leaf false (.grouped (991/512) (691/512) (1009/512)))) (.leaf false (.grouped (997/512) (691/512) (1007/512))))) (.leaf false (.grouped (993/512) (87/64) (1009/512))))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2037 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, true), (2, false), (2, false), (1, true), (2, false), (4, false), (6, false), (5, false), (4, true)]) :=
  sound _ (.split 2 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 0 (.split 3 (.leaf false (.exclude 6)) (.split 1 (.split 4 (.split 0 (.leaf false (.grouped (499/256) (365/256) (1053/512))) (.leaf true (.grouped (1001/512) (361/256) (131/64)))) (.leaf true (.grouped (255/128) (353/256) (1081/512)))) (.split 6 (.split 2 (.split 4 (.split 3 (.leaf true (.grouped (989/512) (43/32) (1015/512))) (.split 5 (.split 0 (.leaf true (.grouped (503/256) (343/256) (511/256))) (.leaf false (.grouped (491/256) (351/256) (509/256)))) (.leaf true (.grouped (995/512) (705/512) (987/512))))) (.leaf true (.grouped (247/128) (43/32) (509/256)))) (.leaf false (.exclude 5))) (.leaf true (.grouped (977/512) (23/16) (1017/512)))))) (.split 1 (.split 3 (.leaf true (.grouped (125/64) (361/256) (517/256))) (.split 0 (.leaf false (.grouped (1021/512) (361/256) (529/256))) (.leaf false (.grouped (259/128) (353/256) (1071/512))))) (.split 2 (.split 6 (.split 2 (.split 3 (.split 0 (.leaf false (.grouped (61/32) (345/256) (1007/512))) (.leaf false (.grouped (1019/512) (345/256) (501/256)))) (.split 4 (.split 5 (.split 0 (.leaf false (.grouped (489/256) (11/8) (1013/512))) (.leaf false (.grouped (1001/512) (41/32) (505/256)))) (.leaf false (.grouped (981/512) (707/512) (1011/512)))) (.leaf false (.grouped (1003/512) (353/256) (1043/512))))) (.leaf false (.exclude 5))) (.leaf true (.grouped (975/512) (749/512) (63/32)))) (.leaf false (.exclude 5))))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2038 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, true), (2, false), (2, false), (1, true), (2, false), (4, false), (6, false), (5, true)]) :=
  sound _ (.split 2 (.split 5 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1013/512) (711/512) (935/512))) (.split 3 (.leaf true (.grouped (491/256) (711/512) (935/512))) (.split 0 (.split 0 (.leaf false (.grouped (975/512) (711/512) (119/64))) (.leaf false (.grouped (987/512) (711/512) (473/256)))) (.leaf false (.grouped (943/512) (735/512) (973/512))))))) (.leaf false (.grouped (499/256) (687/512) (935/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2039 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, true), (2, false), (2, false), (1, true), (2, false), (4, false), (6, true)]) :=
  sound _ (.split 2 (.split 5 (.split 0 (.leaf false (.grouped (983/512) (97/64) (253/128))) (.split 0 (.leaf false (.grouped (499/256) (93/64) (1007/512))) (.leaf false (.grouped (505/256) (93/64) (501/256))))) (.leaf false (.grouped (499/256) (47/32) (1003/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2040 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, true), (2, false), (2, false), (1, true), (2, false), (4, true)]) :=
  sound _ (.split 2 (.split 5 (.split 1 (.split 1 (.leaf true (.grouped (507/256) (709/512) (1071/512))) (.leaf true (.grouped (507/256) (705/512) (67/32)))) (.leaf true (.grouped (523/256) (367/256) (537/256)))) (.leaf true (.grouped (491/256) (747/512) (977/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2041 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, true), (2, false), (2, false), (1, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2042 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, true), (2, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2043 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2044 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, true), (6, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2045 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, true), (6, true)]) :=
  sound _ (.split 5 (.split 2 (.split 2 (.split 0 (.leaf false (.grouped (1003/512) (719/512) (937/512))) (.leaf false (.grouped (31/16) (751/512) (463/256)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2046 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, false), (5, false), (1, true), (2, false), (6, false), (2, false), (1, true), (5, false), (4, false), (3, false)]) :=
  sound _ (.leaf true (.secondMoment (439/256))) (by decide +kernel)

theorem part2047 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, false), (5, false), (1, true), (2, false), (6, true), (2, false), (2, false), (4, false), (0, false), (1, true), (5, false), (2, false), (3, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part2048 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, false), (5, false), (1, true), (2, false), (6, true), (2, false), (2, false), (4, false), (0, false), (1, true), (5, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2049 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, false), (5, false), (1, true), (2, false), (6, true), (2, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2050 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, false), (5, false), (1, true), (2, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2051 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, false), (5, false), (1, true), (2, true), (6, false), (6, false), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (467/256))) (.split 6 (.split 5 (.split 2 (.split 6 (.split 5 (.split 5 (.split 5 (.split 3 (.split 0 (.leaf false (.firstMoment (943/512))) (.leaf false (.secondMoment (119/64)))) (.split 0 (.leaf false (.secondMoment (487/256))) (.leaf false (.secondMoment (485/256))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.secondMoment (123/64)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part2052 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, false), (5, false), (1, true), (2, true), (6, false), (6, false), (4, true)]) :=
  sound _ (.split 5 (.split 6 (.split 2 (.split 6 (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.secondMoment (239/128))) (.split 0 (.split 0 (.leaf false (.secondMoment (487/256))) (.leaf false (.secondMoment (243/128)))) (.leaf false (.secondMoment (121/64)))))) (.leaf false (.exclude 5))) (.leaf false (.secondMoment (493/256)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2053 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, false), (5, false), (1, true), (2, true), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2054 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, false), (5, false), (1, true), (2, true), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2055 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, false), (0, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (127/64) (603/512) (263/128))) (.leaf false (.grouped (1027/512) (603/512) (1045/512)))) (by decide +kernel)

theorem part2056 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, false), (0, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1023/512) (635/512) (1081/512))) (.leaf true (.grouped (1025/512) (619/512) (1075/512)))) (by decide +kernel)

theorem part2057 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, false), (0, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1005/512) (635/512) (1039/512))) (.leaf false (.grouped (127/64) (635/512) (129/64)))) (by decide +kernel)

theorem part2058 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, true), (5, false), (4, false), (2, false), (6, false), (6, true), (2, false), (1, false), (1, false), (0, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (259/128) (619/512) (267/128))) (.leaf false (.grouped (1039/512) (619/512) (531/256)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
