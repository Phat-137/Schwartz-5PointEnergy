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

theorem part2009 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, true), (5, false), (2, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (857/512) (787/512) (1067/512))) (.leaf false (.grouped (427/256) (787/512) (1033/512)))) (by decide +kernel)

theorem part2010 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, true), (5, true), (6, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (847/512) (793/512) (975/512))) (.leaf false (.grouped (215/128) (793/512) (243/128)))) (by decide +kernel)

theorem part2011 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, true), (5, true), (6, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (873/512) (793/512) (485/256))) (.leaf false (.grouped (443/256) (793/512) (121/64)))) (by decide +kernel)

theorem part2012 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, true), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (853/512) (859/512) (977/512))) (.leaf false (.grouped (55/32) (923/512) (61/32)))) (by decide +kernel)

theorem part2013 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, false), (5, false), (1, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1031/512) (51/32) (1037/512))) (.leaf false (.grouped (1057/512) (51/32) (251/128)))) (by decide +kernel)

theorem part2014 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, false), (5, false), (1, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (257/128) (237/128) (1061/512))) (by decide +kernel)

theorem part2015 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, false), (5, false), (1, true), (6, false), (6, false), (5, false)]) :=
  sound _ (.split 4 (.split 0 (.split 2 (.leaf false (.grouped (1049/512) (189/128) (63/32))) (.leaf false (.grouped (1001/512) (193/128) (1035/512)))) (.split 0 (.leaf false (.grouped (1037/512) (91/64) (1035/512))) (.leaf false (.grouped (525/256) (91/64) (1001/512))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2016 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, false), (5, false), (1, true), (6, false), (6, false), (5, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (505/256) (777/512) (131/64))) (.leaf false (.grouped (2/1) (745/512) (1013/512)))) (.leaf false (.grouped (1019/512) (729/512) (1055/512)))) (by decide +kernel)

theorem part2017 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, false), (5, false), (1, true), (6, false), (6, true)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (1007/512) (799/512) (1063/512))) (.split 0 (.leaf false (.grouped (1025/512) (383/256) (523/256))) (.leaf false (.grouped (519/256) (383/256) (1013/512))))) (.split 2 (.leaf false (.grouped (1057/512) (815/512) (507/256))) (.leaf false (.grouped (1041/512) (383/256) (519/256))))) (by decide +kernel)

theorem part2018 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, false), (5, false), (1, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (1007/512) (881/512) (535/256))) (.leaf false (.secondMoment (453/256))))) (by decide +kernel)

theorem part2019 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, false), (5, true), (6, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (261/128) (217/128) (253/128))) (.split 5 (.split 0 (.leaf false (.grouped (1031/512) (779/512) (975/512))) (.leaf false (.grouped (1057/512) (779/512) (973/512)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2020 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, false), (5, true), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (233/128))) (.split 0 (.leaf false (.secondMoment (463/256))) (.leaf false (.secondMoment (115/64))))) (by decide +kernel)

theorem part2021 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, true), (5, false), (3, false), (4, false), (5, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (1045/512) (353/256) (1039/512))) (.leaf false (.grouped (69/32) (369/256) (251/128))))) (by decide +kernel)

theorem part2022 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, true), (5, false), (3, false), (4, false), (5, true), (6, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2023 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, true), (5, false), (3, false), (4, false), (5, true), (6, false), (1, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (1045/512) (357/256) (503/256))) (by decide +kernel)

theorem part2024 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, true), (5, false), (3, false), (4, false), (5, true), (6, false), (1, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (69/32) (373/256) (1001/512))) (by decide +kernel)

theorem part2025 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, true), (5, false), (3, false), (4, false), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1077/512) (435/256) (489/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2026 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, true), (5, false), (3, false), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1121/512) (885/512) (953/512))) (.split 0 (.leaf false (.grouped (269/128) (753/512) (259/128))) (.leaf false (.grouped (1135/512) (785/512) (501/256))))) (by decide +kernel)

theorem part2027 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, true), (5, false), (3, true), (4, false), (5, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.grouped (1019/512) (369/256) (127/64))) (.leaf false (.grouped (1033/512) (369/256) (507/256)))) (.leaf false (.grouped (263/128) (369/256) (1005/512))))) (by decide +kernel)

theorem part2028 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, true), (5, false), (3, true), (4, false), (5, true), (6, false), (5, false), (4, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (1017/512) (741/512) (511/256))) (.leaf false (.grouped (1043/512) (741/512) (119/64))))) (by decide +kernel)

theorem part2029 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, true), (5, false), (3, true), (4, false), (5, true), (6, false), (5, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2030 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, true), (5, false), (3, true), (4, false), (5, true), (6, false), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (513/256) (47/32) (1017/512))) (.leaf false (.grouped (263/128) (47/32) (253/128))))) (by decide +kernel)

theorem part2031 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, true), (5, false), (3, true), (4, false), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2032 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, true), (5, false), (3, true), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (261/128) (885/512) (253/128))) (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (133/64) (789/512) (475/256))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2033 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, true), (5, true), (6, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1009/512) (385/256) (497/256))) (.leaf false (.grouped (511/256) (377/256) (31/16)))) (by decide +kernel)

theorem part2034 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, true), (5, true), (6, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1035/512) (369/256) (1023/512))) (.leaf false (.grouped (131/64) (369/256) (989/512)))) (by decide +kernel)

theorem part2035 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, false), (2, true), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1015/512) (217/128) (1057/512))) (.leaf false (.grouped (1057/512) (217/128) (513/256)))) (by decide +kernel)

theorem part2036 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, true), (5, false), (4, false), (5, false)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2037 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, true), (5, false), (4, false), (5, true), (6, false), (5, false)]) :=
  sound _ (.split 6 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2038 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, true), (5, false), (4, false), (5, true), (6, false), (5, true), (6, false)]) :=
  sound _ (.split 3 (.split 4 (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2039 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, true), (5, false), (4, false), (5, true), (6, false), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2040 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, true), (5, false), (4, false), (5, true), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2041 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, true), (5, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2042 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, true), (5, true), (6, false), (0, false), (6, false)]) :=
  sound _ (.split 5 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2043 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, true), (5, true), (6, false), (0, false), (6, true)]) :=
  sound _ (.split 5 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2044 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, true), (5, true), (6, false), (0, true), (6, false)]) :=
  sound _ (.split 5 (.split 5 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2045 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, true), (5, true), (6, false), (0, true), (6, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2046 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, false), (3, true), (5, true), (6, true)]) :=
  sound _ (.split 5 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2047 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, true), (4, true)]) :=
  sound _ (.split 5 (.split 3 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.split 5 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2048 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (3, false), (3, false)]) :=
  sound _ (.leaf true (.grouped (403/256) (873/512) (965/512))) (by decide +kernel)

theorem part2049 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (3, false), (3, true)]) :=
  sound _ (.leaf true (.grouped (705/512) (905/512) (1001/512))) (by decide +kernel)

theorem part2050 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (3, true), (6, false), (4, false)]) :=
  sound _ (.split 5 (.leaf true (.secondMoment (7/4))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2051 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (3, true), (6, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2052 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, false), (3, true), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2053 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, true), (6, false)]) :=
  sound _ (.split 3 (.split 3 (.leaf true (.grouped (407/256) (403/256) (1023/512))) (.leaf true (.grouped (821/512) (435/256) (1001/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2054 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, false), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 3 (.split 3 (.leaf true (.grouped (407/256) (955/512) (59/32))) (.leaf true (.secondMoment (445/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2055 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, false), (5, true)]) :=
  sound _ (.split 6 (.leaf true (.firstMoment (3/2))) (.split 3 (.leaf true (.grouped (757/512) (263/128) (465/256))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part2056 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, true), (5, false), (4, false), (3, false), (3, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (835/512) (915/512) (253/128))) (by decide +kernel)

theorem part2057 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, true), (5, false), (4, false), (3, false), (3, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (861/512) (915/512) (1013/512))) (by decide +kernel)

theorem part2058 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, true), (5, false), (4, false), (3, false), (3, true), (0, false)]) :=
  sound _ (.leaf true (.grouped (359/256) (7/4) (495/256))) (by decide +kernel)

theorem part2059 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, true), (5, false), (4, false), (3, false), (3, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (99/64) (915/512) (981/512))) (by decide +kernel)

theorem part2060 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, true), (5, false), (4, false), (3, true), (6, false)]) :=
  sound _ (.split 6 (.split 0 (.leaf true (.secondMoment (441/256))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2061 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, true), (5, false), (4, false), (3, true), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2062 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, true), (5, false), (4, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 3 (.split 3 (.split 0 (.leaf false (.grouped (843/512) (853/512) (959/512))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2063 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, true), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2064 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, true), (5, true), (6, false)]) :=
  sound _ (.split 5 (.split 2 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2065 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, false), (0, true), (5, true), (6, true)]) :=
  sound _ (.split 2 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2066 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (6, false), (4, false), (6, false), (0, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (769/512) (847/512) (1079/512))) (.leaf true (.grouped (51/32) (445/256) (535/256)))) (by decide +kernel)

theorem part2067 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (6, false), (4, false), (6, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (831/512) (229/128) (133/64))) (.leaf false (.grouped (407/256) (225/128) (1061/512)))) (by decide +kernel)

theorem part2068 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (6, false), (4, false), (6, true), (0, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (769/512) (463/256) (1065/512))) (.leaf false (.grouped (3/2) (469/256) (1069/512)))) (by decide +kernel)

theorem part2069 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (6, false), (4, false), (6, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (767/512) (457/256) (263/128))) (.leaf false (.grouped (375/256) (441/256) (525/256)))) (by decide +kernel)

theorem part2070 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (6, false), (4, true), (6, false), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.secondMoment (481/256))) (.leaf false (.secondMoment (475/256))))) (by decide +kernel)

theorem part2071 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (6, false), (4, true), (6, false), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.secondMoment (121/64))) (.leaf false (.secondMoment (471/256)))) (by decide +kernel)

theorem part2072 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (6, false), (4, true), (6, true), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (379/256) (887/512) (989/512))) (.leaf false (.secondMoment (451/256))))) (by decide +kernel)

theorem part2073 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (6, false), (4, true), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2074 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (6, true), (4, false), (0, false), (1, false)]) :=
  sound _ (.leaf true (.grouped (777/512) (923/512) (255/128))) (by decide +kernel)

theorem part2075 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (6, true), (4, false), (0, false), (1, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (737/512) (893/512) (521/256))) (.leaf false (.grouped (47/32) (943/512) (259/128)))) (by decide +kernel)

theorem part2076 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (6, true), (4, false), (0, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (807/512) (473/256) (1013/512))) (by decide +kernel)

theorem part2077 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (6, true), (4, false), (0, true), (1, true)]) :=
  sound _ (.leaf false (.grouped (759/512) (943/512) (531/256))) (by decide +kernel)

theorem part2078 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (6, true), (4, true), (4, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (427/256) (115/64) (493/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2079 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (6, true), (4, true), (4, false), (5, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf true (.grouped (407/256) (227/128) (489/256))) (.leaf false (.grouped (399/256) (929/512) (1033/512)))) (.split 0 (.leaf false (.grouped (845/512) (929/512) (1033/512))) (.leaf false (.grouped (859/512) (929/512) (969/512))))) (by decide +kernel)

theorem part2080 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, false), (6, true), (4, true), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.secondMoment (7/4))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2081 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, true), (4, false), (6, false), (6, false), (5, false)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (495/256))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2082 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, true), (4, false), (6, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2083 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, true), (4, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2084 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, true), (4, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2085 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, true), (4, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2086 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, true), (4, true), (6, true), (4, false)]) :=
  sound _ (.split 4 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (447/256)))) (by decide +kernel)

theorem part2087 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, false), (3, true), (4, true), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2088 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, true), (3, false), (6, false), (4, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (803/512) (225/128) (263/128))) (.leaf false (.grouped (797/512) (217/128) (985/512)))) (by decide +kernel)

theorem part2089 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, true), (3, false), (6, false), (4, false), (6, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (771/512) (449/256) (1043/512))) (by decide +kernel)

theorem part2090 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, true), (3, false), (6, false), (4, false), (6, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (797/512) (441/256) (489/256))) (by decide +kernel)

theorem part2091 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, true), (3, false), (6, false), (4, true), (6, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.secondMoment (487/256))) (.leaf false (.secondMoment (483/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2092 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, true), (3, false), (6, false), (4, true), (6, true)]) :=
  sound _ (.split 4 (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2093 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, true), (3, false), (6, true), (4, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (847/512) (473/256) (1037/512))) (by decide +kernel)

theorem part2094 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, true), (3, false), (6, true), (4, false), (1, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (835/512) (911/512) (515/256))) (by decide +kernel)

theorem part2095 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, true), (3, false), (6, true), (4, false), (1, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (797/512) (975/512) (967/512))) (by decide +kernel)

theorem part2096 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, true), (3, false), (6, true), (4, true), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (51/32) (929/512) (965/512))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2097 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, true), (3, false), (6, true), (4, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2098 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, true), (3, true), (4, false), (6, false), (6, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.secondMoment (249/128))) (.leaf false (.secondMoment (489/256)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2099 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, true), (3, true), (4, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2100 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, true), (3, true), (4, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2101 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, true), (3, true), (4, true), (6, false)]) :=
  sound _ (.split 4 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2102 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, false), (0, true), (3, true), (4, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2103 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, true), (4, false), (6, false), (6, false), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (197/128))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2104 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, true), (4, false), (6, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2105 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, true), (4, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2106 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, true), (4, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2107 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, false), (3, true), (4, true)]) :=
  sound _ (.split 6 (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 4 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2108 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, false), (6, false), (0, false), (6, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2109 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, false), (6, false), (0, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2110 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, false), (6, false), (0, false), (6, true), (3, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (721/512) (455/256) (973/512))) (.leaf true (.grouped (25/16) (857/512) (233/128)))) (by decide +kernel)

theorem part2111 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, false), (6, false), (0, false), (6, true), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2112 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, false), (6, false), (0, true), (6, false), (5, false)]) :=
  sound _ (.split 2 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.grouped (379/256) (821/512) (985/512))) (.leaf false (.secondMoment (203/128))))) (by decide +kernel)

theorem part2113 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, false), (6, false), (0, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2114 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, false), (6, false), (0, true), (6, true), (3, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.grouped (815/512) (913/512) (487/256))) (.leaf false (.grouped (383/256) (913/512) (243/128)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2115 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, false), (6, false), (0, true), (6, true), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2116 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, false), (6, true), (0, false), (3, false), (1, false)]) :=
  sound _ (.leaf true (.grouped (99/64) (957/512) (63/32))) (by decide +kernel)

theorem part2117 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, false), (6, true), (0, false), (3, false), (1, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf true (.grouped (785/512) (915/512) (971/512))) (.leaf true (.grouped (25/16) (461/256) (969/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2118 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, false), (6, true), (0, false), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.exclude 5)) (.split 4 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
