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

theorem part2119 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, false), (6, true), (0, true), (6, false), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (387/256) (933/512) (479/256))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2120 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, false), (6, true), (0, true), (6, false), (4, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2121 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, false), (6, true), (0, true), (6, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (387/256) (497/256) (939/512))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2122 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, false), (6, true), (0, true), (6, true), (4, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf true (.grouped (405/256) (479/256) (125/64))) (.leaf false (.grouped (103/64) (481/256) (125/64)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2123 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, true), (6, false), (0, false), (6, false), (5, false)]) :=
  sound _ (.split 2 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.grouped (393/256) (821/512) (245/128))) (.leaf false (.secondMoment (99/64))))) (by decide +kernel)

theorem part2124 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, true), (6, false), (0, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2125 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, true), (6, false), (0, false), (6, true), (5, false)]) :=
  sound _ (.split 5 (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2126 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, true), (6, false), (0, false), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2127 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, true), (6, false), (0, true), (6, false), (5, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (3/2)))) (by decide +kernel)

theorem part2128 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, true), (6, false), (0, true), (6, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2129 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, true), (6, false), (0, true), (6, true), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (813/512) (849/512) (483/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2130 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, true), (6, false), (0, true), (6, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2131 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, true), (6, true), (6, false), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (423/256) (933/512) (983/512))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2132 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, true), (6, true), (6, false), (4, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2133 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, true), (6, true), (6, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (407/256) (497/256) (467/256))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2134 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, false), (1, true), (5, true), (0, true), (6, true), (6, true), (4, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2135 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, false), (4, false), (0, false), (2, false)]) :=
  sound _ (.leaf true (.grouped (729/512) (455/256) (1055/512))) (by decide +kernel)

theorem part2136 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, false), (4, false), (0, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (745/512) (457/256) (1021/512))) (by decide +kernel)

theorem part2137 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, false), (4, false), (0, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (775/512) (917/512) (253/128))) (by decide +kernel)

theorem part2138 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, false), (4, false), (0, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (807/512) (457/256) (255/128))) (by decide +kernel)

theorem part2139 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, false), (4, true), (5, false), (6, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (785/512) (809/512) (985/512))) (.leaf false (.grouped (815/512) (809/512) (979/512))))) (by decide +kernel)

theorem part2140 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, false), (4, true), (5, false), (6, false), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (785/512) (887/512) (973/512))) (.leaf false (.grouped (815/512) (887/512) (485/256))))) (by decide +kernel)

theorem part2141 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, false), (4, true), (5, false), (6, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (411/256) (463/256) (521/256))) (.leaf false (.grouped (213/128) (463/256) (505/256)))) (.leaf false (.secondMoment (233/128)))) (by decide +kernel)

theorem part2142 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, false), (4, true), (5, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (793/512) (445/256) (999/512))) (.leaf false (.grouped (847/512) (229/128) (1043/512)))) (by decide +kernel)

theorem part2143 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, false), (6, false), (4, false), (0, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (809/512) (433/256) (1071/512))) (by decide +kernel)

theorem part2144 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, false), (6, false), (4, false), (0, false), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (809/512) (845/512) (559/256))) (.leaf false (.grouped (777/512) (759/512) (1103/512)))) (by decide +kernel)

theorem part2145 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, false), (6, false), (4, false), (0, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (799/512) (417/256) (1073/512))) (.leaf false (.grouped (407/256) (417/256) (535/256)))) (.leaf false (.grouped (839/512) (49/32) (135/64)))) (by decide +kernel)

theorem part2146 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, false), (6, false), (4, true), (6, false), (4, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2147 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, false), (6, false), (4, true), (6, false), (4, false), (5, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (209/128) (827/512) (237/128)))) (by decide +kernel)

theorem part2148 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, false), (6, false), (4, true), (6, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (415/256)))) (by decide +kernel)

theorem part2149 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, false), (6, false), (4, true), (6, true), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (411/256) (851/512) (1007/512))) (.leaf false (.grouped (197/128) (787/512) (1001/512))))) (by decide +kernel)

theorem part2150 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, false), (6, false), (4, true), (6, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (431/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2151 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, false), (6, true), (4, false), (2, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (769/512) (919/512) (1041/512))) (.leaf false (.grouped (49/32) (919/512) (1039/512)))) (by decide +kernel)

theorem part2152 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, false), (6, true), (4, false), (2, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (807/512) (919/512) (129/64))) (by decide +kernel)

theorem part2153 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, false), (6, true), (4, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (761/512) (917/512) (537/256))) (.leaf false (.grouped (743/512) (869/512) (1039/512)))) (by decide +kernel)

theorem part2154 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, false), (6, true), (4, true), (4, false), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (227/128)))) (by decide +kernel)

theorem part2155 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, false), (6, true), (4, true), (4, false), (5, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (375/256) (893/512) (263/128))) (.leaf false (.grouped (415/256) (893/512) (493/256)))) (.split 0 (.leaf false (.grouped (781/512) (893/512) (985/512))) (.leaf false (.grouped (795/512) (893/512) (983/512))))) (by decide +kernel)

theorem part2156 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, false), (6, true), (4, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2157 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, true), (6, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (377/256) (857/512) (495/256))) (.leaf false (.grouped (769/512) (857/512) (987/512)))) (by decide +kernel)

theorem part2158 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, true), (6, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (45/32) (857/512) (1047/512))) (.leaf false (.grouped (767/512) (825/512) (981/512)))) (by decide +kernel)

theorem part2159 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, false), (1, true), (5, true), (6, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (759/512) (923/512) (521/256))) (.split 5 (.split 0 (.leaf false (.grouped (817/512) (911/512) (1041/512))) (.leaf false (.grouped (879/512) (911/512) (1039/512)))) (.leaf false (.secondMoment (443/256))))) (by decide +kernel)

theorem part2160 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, false), (4, false), (5, false), (6, false), (6, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (723/512) (225/128) (1069/512))) (.leaf false (.secondMoment (529/256)))) (by decide +kernel)

theorem part2161 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, false), (4, false), (5, false), (6, false), (6, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (257/128))) (.leaf false (.secondMoment (507/256)))) (by decide +kernel)

theorem part2162 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, false), (4, false), (5, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2163 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, false), (4, false), (5, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2164 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, false), (4, false), (5, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2165 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, false), (4, true), (5, false), (6, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (487/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2166 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, false), (4, true), (5, false), (6, true)]) :=
  sound _ (.split 4 (.split 4 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (473/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2167 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, false), (4, true), (5, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (91/64) (893/512) (953/512))) (.leaf false (.grouped (411/256) (893/512) (507/256)))) (by decide +kernel)

theorem part2168 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, false), (4, true), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (99/64) (959/512) (247/128))) (.leaf false (.grouped (411/256) (959/512) (989/512)))) (by decide +kernel)

theorem part2169 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, true), (5, false), (4, false), (6, false), (6, false), (5, false), (4, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2170 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, true), (5, false), (4, false), (6, false), (6, false), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2171 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, true), (5, false), (4, false), (6, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2172 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, true), (5, false), (4, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2173 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, true), (5, false), (4, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2174 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, true), (5, false), (4, true), (6, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2175 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, true), (5, false), (4, true), (6, false), (6, true)]) :=
  sound _ (.split 4 (.split 4 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2176 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, true), (5, false), (4, true), (6, true), (4, false)]) :=
  sound _ (.split 4 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.secondMoment (231/128))) (.leaf false (.secondMoment (465/256))))) (by decide +kernel)

theorem part2177 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, true), (5, false), (4, true), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2178 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, true), (5, true), (6, false), (0, false)]) :=
  sound _ (.split 5 (.split 6 (.leaf false (.grouped (797/512) (837/512) (59/32))) (.leaf false (.grouped (765/512) (877/512) (499/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2179 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, true), (5, true), (6, false), (0, true)]) :=
  sound _ (.split 5 (.split 6 (.leaf false (.grouped (827/512) (837/512) (125/64))) (.leaf false (.grouped (795/512) (813/512) (31/16)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2180 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, true), (5, true), (6, true), (4, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2181 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, true), (5, true), (6, true), (4, true), (5, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (793/512) (911/512) (969/512))) (.leaf false (.secondMoment (7/4)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2182 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, false), (3, true), (1, true), (5, true), (6, true), (4, true), (5, true)]) :=
  sound _ (.leaf false (.secondMoment (435/256))) (by decide +kernel)

theorem part2183 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, true), (5, false), (4, false), (6, false), (6, false), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (1557/1024))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2184 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, true), (5, false), (4, false), (6, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2185 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, true), (5, false), (4, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2186 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, true), (5, false), (4, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2187 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, true), (5, false), (4, true)]) :=
  sound _ (.split 6 (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 4 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2188 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, true), (5, true), (6, false), (4, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2189 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, true), (5, true), (6, false), (4, true)]) :=
  sound _ (.split 4 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2190 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, true), (5, true), (6, true), (4, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2191 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, false), (3, true), (5, true), (6, true), (4, true)]) :=
  sound _ (.split 4 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2192 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, false), (1, false), (4, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (787/512) (913/512) (1043/512))) (by decide +kernel)

theorem part2193 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, false), (1, false), (4, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (861/512) (865/512) (1011/512))) (by decide +kernel)

theorem part2194 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, false), (1, false), (4, true), (5, false), (6, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (193/128) (841/512) (525/256))) (.leaf false (.grouped (393/256) (841/512) (127/64)))) (.leaf false (.grouped (773/512) (809/512) (65/32)))) (by decide +kernel)

theorem part2195 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, false), (1, false), (4, true), (5, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (875/512) (463/256) (1031/512))) (.leaf false (.grouped (805/512) (463/256) (1001/512)))) (by decide +kernel)

theorem part2196 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, false), (1, false), (4, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (843/512) (221/128) (505/256))) (.leaf false (.grouped (869/512) (221/128) (505/256)))) (by decide +kernel)

theorem part2197 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, false), (1, true), (5, false), (4, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (175/128) (113/64) (263/128))) (.leaf false (.grouped (357/256) (109/64) (525/256)))) (by decide +kernel)

theorem part2198 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, false), (1, true), (5, false), (4, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (733/512) (109/64) (1041/512))) (by decide +kernel)

theorem part2199 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, false), (1, true), (5, false), (4, true), (6, false), (4, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (51/32) (773/512) (1001/512))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2200 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, false), (1, true), (5, false), (4, true), (6, false), (4, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (51/32) (423/256) (521/256))) (.leaf false (.grouped (421/256) (391/256) (487/256)))) (by decide +kernel)

theorem part2201 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, false), (1, true), (5, false), (4, true), (6, false), (4, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.secondMoment (213/128))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2202 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, false), (1, true), (5, false), (4, true), (6, true), (4, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (841/512) (445/256) (1033/512))) (.leaf false (.grouped (887/512) (445/256) (129/64)))) (.leaf false (.grouped (453/256) (445/256) (1025/512)))) (by decide +kernel)

theorem part2203 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, false), (1, true), (5, false), (4, true), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2204 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, false), (1, true), (5, true), (6, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (749/512) (793/512) (489/256))) (.leaf false (.grouped (381/256) (793/512) (975/512)))) (by decide +kernel)

theorem part2205 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, false), (1, true), (5, true), (6, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (399/256) (817/512) (65/32))) (by decide +kernel)

theorem part2206 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, false), (1, true), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (883/512) (923/512) (129/64))) (.leaf false (.grouped (423/256) (923/512) (967/512)))) (by decide +kernel)

theorem part2207 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, true), (1, false), (4, false), (5, false), (6, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (383/256) (217/128) (255/128))) (.leaf false (.secondMoment (255/128)))) (by decide +kernel)

theorem part2208 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, true), (1, false), (4, false), (5, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2209 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, true), (1, false), (4, false), (5, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2210 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, true), (1, false), (4, false), (5, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2211 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, true), (1, false), (4, true), (5, false)]) :=
  sound _ (.split 6 (.split 6 (.leaf false (.secondMoment (29/16))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.split 4 (.split 0 (.leaf false (.secondMoment (59/32))) (.leaf false (.secondMoment (233/128)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2212 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, true), (1, false), (4, true), (5, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (425/256) (893/512) (947/512))) (.leaf false (.grouped (203/128) (893/512) (473/256)))) (by decide +kernel)

theorem part2213 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, true), (1, false), (4, true), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (393/256) (959/512) (927/512))) (.leaf false (.secondMoment (449/256)))) (by decide +kernel)

theorem part2214 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, true), (1, true), (5, false), (4, false), (6, false), (6, false), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (57/32))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2215 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, true), (1, true), (5, false), (4, false), (6, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2216 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, true), (1, true), (5, false), (4, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2217 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, true), (1, true), (5, false), (4, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2218 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, true), (1, true), (5, false), (4, true), (6, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2219 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, true), (1, true), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 4 (.split 4 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2220 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, true), (1, true), (5, true), (6, false), (0, false)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.grouped (753/512) (191/128) (491/256))) (.leaf false (.grouped (383/256) (191/128) (979/512)))) (.leaf false (.grouped (95/64) (831/512) (243/128)))) (by decide +kernel)

theorem part2221 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, true), (1, true), (5, true), (6, false), (0, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (393/256) (411/256) (241/128))) (.leaf false (.grouped (393/256) (209/128) (1039/512)))) (by decide +kernel)

theorem part2222 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, false), (3, true), (1, true), (5, true), (6, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (785/512) (859/512) (955/512))) (.leaf false (.grouped (399/256) (859/512) (477/256)))) (.leaf false (.grouped (409/256) (859/512) (949/512)))) (by decide +kernel)

theorem part2223 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, true), (1, false), (4, false), (5, false), (6, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2224 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, true), (1, false), (4, false), (5, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2225 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, true), (1, false), (4, false), (5, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2226 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, true), (1, false), (4, false), (5, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2227 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, true), (1, false), (4, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2228 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, true), (1, false), (4, true), (5, true)]) :=
  sound _ (.split 4 (.leaf false (.exclude 5)) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2229 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, true), (1, true), (5, false), (4, false), (6, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (415/256))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2230 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, true), (1, true), (5, false), (4, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2231 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, true), (1, true), (5, false), (4, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2232 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, true), (1, true), (5, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 4 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2233 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, true), (1, true), (5, true), (6, false), (4, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2234 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, true), (1, true), (5, true), (6, false), (4, true)]) :=
  sound _ (.split 4 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2235 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, false), (2, true), (0, true), (3, true), (1, true), (5, true), (6, true)]) :=
  sound _ (.split 4 (.leaf false (.exclude 5)) (.split 4 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2236 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, true), (5, false), (4, false), (6, false)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2237 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, true), (5, false), (4, false), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2238 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2239 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, true), (5, true), (6, false), (5, false)]) :=
  sound _ (.split 4 (.split 3 (.split 4 (.split 3 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2240 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, true), (5, true), (6, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2241 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, true), (4, true), (5, true), (6, true)]) :=
  sound _ (.split 3 (.split 4 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
