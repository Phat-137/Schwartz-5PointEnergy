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

theorem part1749 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, true), (2, true), (1, true), (2, false), (1, true), (5, true)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (1589/1024))) (.split 0 (.split 6 (.split 5 (.split 2 (.leaf true (.grouped (1047/512) (767/512) (1013/512))) (.leaf true (.grouped (983/512) (759/512) (475/256)))) (.leaf false (.grouped (1067/512) (755/512) (251/128)))) (.leaf false (.grouped (1003/512) (189/128) (947/512)))) (.split 6 (.split 4 (.split 5 (.split 0 (.leaf false (.grouped (499/256) (747/512) (1009/512))) (.leaf false (.grouped (505/256) (747/512) (1005/512)))) (.leaf false (.grouped (535/256) (755/512) (501/256)))) (.leaf true (.grouped (507/256) (751/512) (235/128)))) (.leaf false (.grouped (2/1) (189/128) (251/128)))))) (by decide +kernel)

theorem part1750 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, true), (2, true), (1, true), (2, true), (1, false), (0, false), (6, false)]) :=
  sound _ (.split 1 (.leaf true (.grouped (983/512) (377/256) (1071/512))) (.split 5 (.split 4 (.split 1 (.leaf false (.grouped (1015/512) (23/16) (1073/512))) (.split 2 (.leaf false (.grouped (1015/512) (751/512) (1075/512))) (.leaf false (.grouped (1015/512) (371/256) (537/256))))) (.leaf true (.grouped (1055/512) (669/512) (507/256)))) (.leaf true (.grouped (983/512) (93/64) (1013/512))))) (by decide +kernel)

theorem part1751 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, true), (2, true), (1, true), (2, true), (1, false), (0, false), (6, true)]) :=
  sound _ (.leaf true (.grouped (1015/512) (769/512) (1073/512))) (by decide +kernel)

theorem part1752 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, true), (2, true), (1, true), (2, true), (1, false), (0, true), (4, false), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (503/256) (741/512) (133/64))) (.split 0 (.leaf false (.grouped (515/256) (793/512) (1071/512))) (.leaf false (.grouped (505/256) (729/512) (1067/512))))) (by decide +kernel)

theorem part1753 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, true), (2, true), (1, true), (2, true), (1, false), (0, true), (4, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (503/256) (383/256) (531/256))) (.split 0 (.leaf false (.grouped (515/256) (753/512) (1069/512))) (.leaf false (.grouped (521/256) (753/512) (133/64))))) (by decide +kernel)

theorem part1754 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, true), (2, true), (1, true), (2, true), (1, false), (0, true), (4, true)]) :=
  sound _ (.split 1 (.leaf true (.grouped (507/256) (721/512) (1063/512))) (.split 2 (.leaf true (.grouped (507/256) (729/512) (533/256))) (.leaf true (.grouped (523/256) (753/512) (533/256))))) (by decide +kernel)

theorem part1755 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, false), (3, true), (6, true), (2, true), (1, true), (2, true), (1, true), (6, true)]) :=
  sound _ (.split 3 (.leaf true (.grouped (543/256) (23/16) (1007/512))) (.split 4 (.split 0 (.split 5 (.split 6 (.split 3 (.leaf true (.grouped (33/16) (357/256) (507/256))) (.split 3 (.leaf true (.grouped (247/128) (357/256) (1013/512))) (.split 2 (.leaf false (.grouped (979/512) (767/512) (1015/512))) (.split 0 (.leaf false (.grouped (975/512) (379/256) (127/64))) (.leaf false (.grouped (1047/512) (347/256) (1013/512))))))) (.leaf false (.grouped (1047/512) (187/128) (1013/512)))) (.leaf false (.grouped (1047/512) (739/512) (1013/512)))) (.split 5 (.split 6 (.split 2 (.split 0 (.leaf false (.grouped (531/256) (735/512) (1009/512))) (.leaf false (.grouped (537/256) (735/512) (1005/512)))) (.split 0 (.leaf false (.grouped (499/256) (379/256) (1007/512))) (.leaf false (.grouped (505/256) (379/256) (1003/512))))) (.leaf false (.grouped (535/256) (187/128) (503/256)))) (.leaf false (.grouped (503/256) (739/512) (1005/512))))) (.split 1 (.leaf true (.grouped (507/256) (737/512) (535/256))) (.leaf true (.grouped (539/256) (733/512) (1009/512)))))) (by decide +kernel)

theorem part1756 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1757 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, true), (6, true), (6, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1003/512) (763/512) (921/512))) (.leaf false (.grouped (2/1) (763/512) (915/512)))) (by decide +kernel)

theorem part1758 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, true), (6, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1759 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, false), (5, true), (6, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1003/512) (791/512) (445/256))) (.leaf false (.grouped (61/32) (791/512) (885/512)))) (by decide +kernel)

theorem part1760 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, false), (2, false), (6, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (71/32) (389/256) (487/256))) (by decide +kernel)

theorem part1761 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, false), (2, false), (6, false), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (521/256) (363/256) (485/256))) (.split 3 (.leaf false (.grouped (1057/512) (703/512) (1037/512))) (.split 0 (.leaf false (.grouped (1021/512) (767/512) (131/64))) (.leaf false (.grouped (1035/512) (703/512) (1045/512)))))) (by decide +kernel)

theorem part1762 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, false), (2, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (257/128) (793/512) (263/128))) (.leaf false (.grouped (1017/512) (761/512) (523/256)))) (by decide +kernel)

theorem part1763 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (505/256) (737/512) (515/256))) (by decide +kernel)

theorem part1764 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, false), (2, true), (1, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (71/32) (185/128) (243/128))) (by decide +kernel)

theorem part1765 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, false), (2, true), (1, true), (3, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1043/512) (177/128) (261/128))) (.leaf false (.grouped (129/64) (177/128) (1035/512)))) (by decide +kernel)

theorem part1766 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, false), (2, true), (1, true), (3, true), (3, true), (6, false), (5, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (1017/512) (755/512) (131/64))) (.leaf false (.grouped (2/1) (755/512) (1045/512)))) (.leaf false (.grouped (1035/512) (755/512) (1041/512)))) (by decide +kernel)

theorem part1767 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, false), (2, true), (1, true), (3, true), (3, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (257/128) (739/512) (1045/512))) (by decide +kernel)

theorem part1768 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, false), (2, true), (1, true), (3, true), (3, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (249/128) (749/512) (525/256))) (by decide +kernel)

theorem part1769 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, false), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (71/32) (179/128) (973/512))) (.split 3 (.split 0 (.leaf false (.grouped (1043/512) (179/128) (981/512))) (.leaf false (.grouped (141/64) (179/128) (243/128)))) (.split 1 (.split 0 (.split 1 (.leaf false (.grouped (1021/512) (721/512) (525/256))) (.split 0 (.leaf false (.grouped (1017/512) (747/512) (1021/512))) (.leaf false (.grouped (2/1) (715/512) (1051/512))))) (.leaf false (.grouped (979/512) (363/256) (1013/512)))) (.split 2 (.leaf false (.grouped (257/128) (91/64) (985/512))) (.split 4 (.split 3 (.leaf false (.grouped (1031/512) (347/256) (495/256))) (.split 0 (.leaf false (.grouped (63/32) (347/256) (999/512))) (.leaf false (.grouped (1087/512) (347/256) (497/256))))) (.split 0 (.split 3 (.leaf false (.grouped (515/256) (363/256) (493/256))) (.split 5 (.split 0 (.leaf false (.grouped (253/128) (377/256) (31/16))) (.leaf false (.grouped (1083/512) (345/256) (495/256)))) (.leaf false (.grouped (121/64) (743/512) (495/256))))) (.split 0 (.leaf false (.grouped (501/256) (363/256) (123/64))) (.leaf false (.grouped (1041/512) (347/256) (981/512)))))))))) (by decide +kernel)

theorem part1770 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, false), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (471/256))) (.split 3 (.split 0 (.leaf false (.grouped (1107/512) (757/512) (987/512))) (.leaf false (.grouped (141/64) (757/512) (245/128)))) (.split 1 (.split 0 (.split 0 (.leaf false (.grouped (1017/512) (727/512) (1057/512))) (.leaf false (.grouped (2/1) (759/512) (991/512)))) (.leaf false (.grouped (1035/512) (759/512) (247/128)))) (.split 0 (.split 3 (.leaf false (.grouped (1093/512) (751/512) (993/512))) (.leaf false (.grouped (507/256) (743/512) (997/512)))) (.leaf false (.grouped (1035/512) (751/512) (495/256))))))) (by decide +kernel)

theorem part1771 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, false), (6, false), (1, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1021/512) (23/16) (1047/512))) (.leaf false (.grouped (1031/512) (23/16) (1043/512)))) (by decide +kernel)

theorem part1772 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, false), (6, false), (1, false), (2, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (1023/512) (175/128) (1049/512))) (by decide +kernel)

theorem part1773 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, false), (6, false), (1, false), (2, true), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (511/256) (183/128) (1045/512))) (.split 0 (.leaf false (.grouped (515/256) (175/128) (521/256))) (.leaf false (.grouped (1035/512) (175/128) (65/32))))) (by decide +kernel)

theorem part1774 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, false), (6, false), (1, true), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1043/512) (91/64) (1043/512))) (.split 3 (.split 0 (.leaf false (.grouped (1025/512) (91/64) (509/256))) (.leaf false (.grouped (129/64) (91/64) (1047/512)))) (.split 4 (.leaf false (.grouped (63/32) (91/64) (997/512))) (.split 6 (.split 0 (.leaf false (.grouped (253/128) (359/256) (1053/512))) (.leaf false (.grouped (1019/512) (359/256) (1051/512)))) (.leaf false (.grouped (127/64) (369/256) (527/256)))))))) (by decide +kernel)

theorem part1775 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, false), (6, false), (1, true), (2, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (519/256) (173/128) (131/64))) (.split 3 (.leaf false (.grouped (127/64) (181/128) (519/256))) (.split 0 (.leaf false (.grouped (251/128) (177/128) (531/256))) (.leaf false (.grouped (253/128) (173/128) (1059/512))))))) (by decide +kernel)

theorem part1776 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, false), (6, false), (1, true), (2, true), (4, true), (4, false), (0, false), (5, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (255/128) (361/256) (1051/512))) (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1099/512) (311/256) (985/512))) (.split 3 (.leaf false (.grouped (2/1) (343/256) (263/128))) (.leaf false (.grouped (1001/512) (367/256) (513/256))))))) (by decide +kernel)

theorem part1777 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, false), (6, false), (1, true), (2, true), (4, true), (4, false), (0, false), (5, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.grouped (127/64) (715/512) (511/256))) (.leaf false (.grouped (511/256) (715/512) (255/128)))) (.leaf false (.grouped (255/128) (735/512) (1023/512)))) (by decide +kernel)

theorem part1778 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, false), (6, false), (1, true), (2, true), (4, true), (4, false), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (523/256) (173/128) (979/512))) (.split 3 (.leaf false (.grouped (1031/512) (173/128) (1049/512))) (.split 0 (.leaf false (.grouped (507/256) (181/128) (1055/512))) (.leaf false (.grouped (509/256) (173/128) (527/256))))))) (by decide +kernel)

theorem part1779 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, false), (6, false), (1, true), (2, true), (4, true), (4, true), (0, false), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.split 0 (.leaf true (.grouped (1025/512) (45/32) (1017/512))) (.leaf false (.grouped (1031/512) (11/8) (523/256)))) (.split 6 (.split 3 (.leaf false (.grouped (509/256) (355/256) (1051/512))) (.leaf false (.grouped (1011/512) (363/256) (511/256)))) (.leaf false (.grouped (507/256) (365/256) (527/256))))))) (by decide +kernel)

theorem part1780 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, false), (6, false), (1, true), (2, true), (4, true), (4, true), (0, false), (5, true)]) :=
  sound _ (.split 1 (.leaf true (.grouped (511/256) (695/512) (525/256))) (.split 6 (.split 0 (.leaf true (.grouped (509/256) (713/512) (255/128))) (.leaf true (.grouped (1023/512) (713/512) (1017/512)))) (.leaf true (.grouped (511/256) (733/512) (1021/512))))) (by decide +kernel)

theorem part1781 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, false), (6, false), (1, true), (2, true), (4, true), (4, true), (0, true), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1051/512) (43/32) (487/256))) (.split 3 (.leaf false (.grouped (255/128) (11/8) (257/128))) (.split 6 (.leaf false (.grouped (511/256) (363/256) (129/64))) (.leaf false (.grouped (511/256) (349/256) (1051/512))))))) (by decide +kernel)

theorem part1782 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, false), (6, false), (1, true), (2, true), (4, true), (4, true), (0, true), (5, true)]) :=
  sound _ (.split 1 (.leaf true (.grouped (129/64) (695/512) (1045/512))) (.split 6 (.split 0 (.leaf true (.grouped (1029/512) (713/512) (1015/512))) (.leaf true (.grouped (517/256) (713/512) (1013/512)))) (.leaf true (.grouped (129/64) (733/512) (127/64))))) (by decide +kernel)

theorem part1783 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, false), (6, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1021/512) (371/256) (263/128))) (.leaf false (.grouped (1031/512) (363/256) (1047/512)))) (by decide +kernel)

theorem part1784 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, false), (6, true), (1, true), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1107/512) (705/512) (985/512))) (.split 3 (.leaf false (.grouped (1029/512) (705/512) (1053/512))) (.leaf false (.grouped (507/256) (737/512) (529/256)))))) (by decide +kernel)

theorem part1785 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, false), (6, true), (1, true), (2, true), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1023/512) (367/256) (1055/512))) (.split 0 (.leaf false (.grouped (127/64) (731/512) (265/128))) (.leaf false (.grouped (1027/512) (731/512) (1055/512))))) (by decide +kernel)

theorem part1786 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, false), (6, true), (1, true), (2, true), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1045/512) (733/512) (523/256))) (.split 3 (.split 0 (.leaf false (.grouped (1027/512) (733/512) (1053/512))) (.leaf false (.grouped (517/256) (733/512) (525/256)))) (.split 5 (.split 0 (.leaf false (.grouped (253/128) (729/512) (529/256))) (.leaf false (.grouped (1019/512) (729/512) (33/16)))) (.leaf false (.grouped (127/64) (367/256) (513/256))))))) (by decide +kernel)

theorem part1787 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (1143/512) (335/256) (121/64))) (by decide +kernel)

theorem part1788 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, true), (3, true), (3, false), (6, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (133/64) (717/512) (1031/512))) (.split 4 (.leaf false (.grouped (251/128) (685/512) (2/1))) (.split 0 (.split 0 (.leaf false (.grouped (2/1) (677/512) (1037/512))) (.leaf false (.grouped (1029/512) (677/512) (1035/512)))) (.leaf true (.grouped (1013/512) (685/512) (1015/512)))))) (by decide +kernel)

theorem part1789 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, true), (3, true), (3, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (529/256) (345/256) (521/256))) (.leaf false (.grouped (267/128) (345/256) (1037/512)))) (by decide +kernel)

theorem part1790 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, true), (3, true), (3, true), (6, false), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1035/512) (23/16) (1043/512))) (.split 3 (.leaf false (.grouped (1043/512) (91/64) (521/256))) (.leaf false (.grouped (257/128) (91/64) (1015/512))))) (by decide +kernel)

theorem part1791 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, true), (3, true), (3, true), (6, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (1035/512) (175/128) (65/32))) (by decide +kernel)

theorem part1792 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, true), (3, true), (3, true), (6, false), (2, true), (1, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1027/512) (173/128) (263/128))) (.leaf false (.grouped (517/256) (173/128) (1049/512)))) (by decide +kernel)

theorem part1793 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, true), (3, true), (3, true), (6, false), (2, true), (1, true), (4, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.grouped (1017/512) (175/128) (513/256))) (.leaf false (.grouped (1049/512) (173/128) (1039/512)))) (.split 0 (.split 3 (.leaf false (.grouped (515/256) (173/128) (523/256))) (.leaf false (.grouped (1007/512) (181/128) (1033/512)))) (.leaf false (.grouped (517/256) (173/128) (261/128))))) (by decide +kernel)

theorem part1794 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, false), (2, true), (1, false), (0, true), (3, true), (3, true), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1035/512) (379/256) (1047/512))) (.split 3 (.leaf false (.grouped (1011/512) (359/256) (1015/512))) (.split 0 (.leaf false (.grouped (1025/512) (359/256) (527/256))) (.leaf false (.grouped (129/64) (375/256) (263/128)))))) (by decide +kernel)

theorem part1795 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, true), (6, false), (5, false), (0, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (257/128) (363/256) (917/512))) (by decide +kernel)

theorem part1796 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, true), (6, false), (5, false), (0, false), (2, true), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1023/512) (181/128) (495/256))) (.split 0 (.leaf false (.grouped (127/64) (373/256) (463/256))) (.leaf false (.grouped (979/512) (373/256) (937/512))))) (by decide +kernel)

theorem part1797 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, true), (6, false), (5, false), (0, false), (2, true), (4, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1045/512) (327/256) (489/256))) (.split 1 (.leaf false (.grouped (991/512) (753/512) (493/256))) (.split 0 (.leaf false (.grouped (987/512) (371/256) (921/512))) (.leaf false (.grouped (497/256) (371/256) (459/256))))))) (.leaf false (.grouped (515/256) (181/128) (913/512)))) (by decide +kernel)

theorem part1798 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, true), (6, false), (5, false), (0, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (1017/512) (379/256) (227/128))) (by decide +kernel)

theorem part1799 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, true), (6, false), (5, false), (0, true), (2, true), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (817/512))) (by decide +kernel)

theorem part1800 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, true), (6, false), (5, false), (0, true), (2, true), (3, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (133/64) (721/512) (903/512))) (by decide +kernel)

theorem part1801 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, true), (6, false), (5, false), (0, true), (2, true), (3, true), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (987/512) (185/128) (981/512))) (.split 0 (.split 1 (.leaf false (.grouped (125/64) (373/256) (229/128))) (.leaf false (.grouped (125/64) (93/64) (473/256)))) (.leaf false (.grouped (1007/512) (373/256) (57/32))))) (by decide +kernel)

theorem part1802 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, true), (6, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (791/512))) (.leaf false (.firstMoment (781/512)))) (by decide +kernel)

theorem part1803 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, true), (6, true), (5, false), (0, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (257/128) (383/256) (247/128))) (.split 5 (.split 1 (.leaf false (.grouped (257/128) (761/512) (989/512))) (.split 0 (.leaf false (.grouped (1021/512) (751/512) (925/512))) (.leaf false (.grouped (1031/512) (751/512) (115/64))))) (.leaf false (.grouped (257/128) (763/512) (115/64))))) (by decide +kernel)

theorem part1804 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, true), (6, true), (5, false), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (103/64))) (.split 3 (.leaf false (.grouped (141/64) (729/512) (489/256))) (.split 0 (.leaf false (.grouped (125/64) (761/512) (923/512))) (.leaf false (.grouped (1039/512) (729/512) (921/512)))))) (by decide +kernel)

theorem part1805 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, false), (5, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (505/256) (773/512) (909/512))) (by decide +kernel)

theorem part1806 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, true), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (71/32) (827/512) (247/128))) (.split 3 (.split 0 (.leaf false (.grouped (1043/512) (763/512) (497/256))) (.leaf false (.grouped (133/64) (763/512) (247/128)))) (.split 5 (.split 0 (.split 1 (.leaf false (.grouped (1021/512) (189/128) (1061/512))) (.split 0 (.leaf false (.grouped (1017/512) (747/512) (501/256))) (.leaf false (.grouped (2/1) (747/512) (125/64))))) (.leaf false (.grouped (1003/512) (721/512) (497/256)))) (.split 0 (.leaf false (.grouped (1021/512) (767/512) (995/512))) (.leaf false (.grouped (1035/512) (767/512) (993/512))))))) (by decide +kernel)

theorem part1807 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, true), (2, true), (0, false), (5, false), (1, false)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (1043/512) (719/512) (527/256))) (.split 1 (.leaf false (.grouped (1021/512) (755/512) (529/256))) (.split 3 (.leaf false (.grouped (1029/512) (715/512) (1059/512))) (.split 0 (.leaf false (.grouped (505/256) (731/512) (131/64))) (.leaf false (.grouped (1017/512) (747/512) (531/256)))))))) (by decide +kernel)

theorem part1808 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, false), (0, true), (5, false), (4, false), (6, false), (2, false), (1, true), (6, true), (2, true), (0, false), (5, false), (1, true)]) :=
  sound _ (.split 3 (.leaf false (.empty)) (.split 3 (.split 0 (.leaf false (.grouped (259/128) (177/128) (995/512))) (.leaf false (.grouped (1047/512) (185/128) (991/512)))) (.split 4 (.split 3 (.split 6 (.split 5 (.split 0 (.leaf false (.grouped (255/128) (359/256) (1001/512))) (.leaf false (.grouped (1091/512) (359/256) (999/512)))) (.leaf false (.grouped (2/1) (361/256) (999/512)))) (.leaf false (.grouped (17/8) (761/512) (1003/512)))) (.split 6 (.split 2 (.leaf false (.grouped (63/32) (185/128) (1005/512))) (.split 5 (.split 0 (.split 3 (.leaf false (.grouped (63/32) (175/128) (1005/512))) (.leaf false (.grouped (1001/512) (185/128) (1007/512)))) (.leaf false (.grouped (245/128) (183/128) (1003/512)))) (.split 0 (.leaf false (.grouped (251/128) (47/32) (989/512))) (.leaf false (.grouped (253/128) (11/8) (1003/512)))))) (.split 0 (.leaf false (.grouped (251/128) (761/512) (63/32))) (.leaf false (.grouped (269/128) (761/512) (503/256)))))) (.split 3 (.split 6 (.split 2 (.leaf false (.grouped (515/256) (185/128) (995/512))) (.split 1 (.split 4 (.leaf false (.grouped (257/128) (719/512) (257/128))) (.split 0 (.leaf false (.grouped (1029/512) (703/512) (513/256))) (.leaf false (.grouped (275/128) (703/512) (31/16))))) (.split 4 (.split 0 (.leaf false (.grouped (2/1) (181/128) (499/256))) (.leaf false (.grouped (1095/512) (175/128) (249/128)))) (.leaf false (.grouped (1033/512) (175/128) (529/256)))))) (.leaf false (.grouped (515/256) (729/512) (499/256)))) (.split 1 (.split 2 (.split 0 (.leaf false (.grouped (245/128) (91/64) (517/256))) (.leaf false (.grouped (1019/512) (95/64) (125/64)))) (.split 6 (.split 5 (.split 0 (.split 4 (.leaf false (.grouped (977/512) (733/512) (517/256))) (.leaf false (.grouped (507/256) (733/512) (999/512)))) (.leaf false (.grouped (987/512) (733/512) (1029/512)))) (.split 0 (.leaf false (.grouped (245/128) (23/16) (1001/512))) (.leaf false (.grouped (1019/512) (11/8) (999/512))))) (.leaf false (.grouped (123/64) (93/64) (517/256))))) (.split 4 (.split 6 (.split 2 (.leaf false (.grouped (253/128) (369/256) (501/256))) (.split 5 (.split 6 (.split 3 (.leaf false (.grouped (127/64) (43/32) (125/64))) (.leaf false (.grouped (961/512) (23/16) (1003/512)))) (.leaf false (.grouped (245/128) (185/128) (1003/512)))) (.split 0 (.leaf false (.grouped (953/512) (741/512) (987/512))) (.leaf false (.grouped (127/64) (701/512) (125/64)))))) (.leaf false (.grouped (239/128) (735/512) (1021/512)))) (.split 1 (.split 0 (.leaf false (.grouped (507/256) (723/512) (1065/512))) (.leaf false (.grouped (511/256) (739/512) (1063/512)))) (.leaf false (.grouped (509/256) (369/256) (1063/512)))))))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
