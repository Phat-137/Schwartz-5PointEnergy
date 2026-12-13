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

theorem part2242 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, false), (2, false), (4, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2243 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, false), (2, false), (4, false), (1, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2244 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, false), (2, false), (4, true), (5, false), (3, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2245 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, false), (2, false), (4, true), (5, false), (3, false), (1, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (959/512) (819/512) (963/512))) (.split 0 (.leaf false (.grouped (961/512) (23/16) (1095/512))) (.leaf false (.grouped (975/512) (47/32) (1071/512))))) (by decide +kernel)

theorem part2246 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, false), (2, false), (4, true), (5, false), (3, true), (4, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (843/512) (53/32) (1029/512))) (by decide +kernel)

theorem part2247 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, false), (2, false), (4, true), (5, false), (3, true), (4, false), (1, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (805/512) (827/512) (1111/512))) (.leaf false (.grouped (827/512) (803/512) (17/8)))) (.leaf false (.grouped (811/512) (795/512) (1057/512)))) (by decide +kernel)

theorem part2248 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, false), (2, false), (4, true), (5, false), (3, true), (4, true), (3, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2249 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, false), (2, false), (4, true), (5, false), (3, true), (4, true), (3, false), (1, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (831/512) (407/256) (137/64))) (.leaf false (.grouped (847/512) (391/256) (265/128)))) (.leaf false (.grouped (877/512) (391/256) (1103/512)))) (by decide +kernel)

theorem part2250 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, false), (2, false), (4, true), (5, false), (3, true), (4, true), (3, true), (6, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2251 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, false), (2, false), (4, true), (5, false), (3, true), (4, true), (3, true), (6, false), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (903/512) (47/32) (1109/512))) (.leaf false (.grouped (869/512) (47/32) (267/128))))) (by decide +kernel)

theorem part2252 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, false), (2, false), (4, true), (5, false), (3, true), (4, true), (3, true), (6, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (25/16) (427/256) (33/16))) (.leaf false (.grouped (879/512) (427/256) (527/256)))) (.leaf false (.grouped (869/512) (427/256) (269/128)))) (by decide +kernel)

theorem part2253 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, false), (2, false), (4, true), (5, true), (6, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (435/256) (735/512) (495/256))) (.leaf false (.grouped (233/128) (767/512) (1045/512))))) (by decide +kernel)

theorem part2254 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, false), (2, false), (4, true), (5, true), (6, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (221/128) (963/512) (15/8))) (by decide +kernel)

theorem part2255 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, false), (2, false), (4, true), (5, true), (6, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (451/256) (833/512) (523/256))) (.leaf false (.grouped (225/128) (833/512) (1041/512)))) (by decide +kernel)

theorem part2256 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, false), (2, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2257 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, false), (2, true), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 1 (.leaf false (.firstMoment (389/256))) (.split 0 (.leaf false (.firstMoment (1547/1024))) (.leaf false (.firstMoment (1543/1024)))))) (by decide +kernel)

theorem part2258 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, true), (1, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2259 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, true), (1, false), (4, true), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2260 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, true), (1, false), (4, true), (3, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (841/512) (201/128) (131/64))) (.leaf false (.grouped (899/512) (201/128) (507/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2261 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, true), (1, true), (3, false), (0, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (129/64) (401/256) (267/128))) (.leaf false (.grouped (1029/512) (401/256) (1033/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2262 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, true), (1, true), (3, false), (0, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (1017/512) (385/256) (1055/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2263 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, true), (1, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2264 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, true), (1, true), (3, true), (4, true), (2, false), (5, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (823/512) (391/256) (1081/512))) (.leaf false (.grouped (881/512) (391/256) (261/128)))) (by decide +kernel)

theorem part2265 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, true), (1, true), (3, true), (4, true), (2, false), (5, false), (4, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (929/512) (391/256) (67/32))) (.leaf false (.grouped (955/512) (391/256) (1035/512)))) (by decide +kernel)

theorem part2266 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, true), (1, true), (3, true), (4, true), (2, false), (5, false), (4, true), (3, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (827/512) (407/256) (1079/512))) (.leaf false (.grouped (105/64) (391/256) (261/128)))) (.leaf false (.grouped (215/128) (391/256) (1065/512)))) (by decide +kernel)

theorem part2267 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, true), (1, true), (3, true), (4, true), (2, false), (5, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.grouped (873/512) (703/512) (991/512))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (443/256) (833/512) (519/256)))) (by decide +kernel)

theorem part2268 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false), (0, true), (1, true), (3, true), (4, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2269 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, false), (3, false), (1, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (1539/1024))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2270 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, false), (3, false), (1, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2271 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, false), (3, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (1587/1024))) (.leaf false (.firstMoment (793/512)))) (by decide +kernel)

theorem part2272 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, false), (3, true), (0, false), (2, false), (4, false)]) :=
  sound _ (.split 1 (.split 0 (.leaf false (.grouped (691/512) (903/512) (493/256))) (.leaf false (.firstMoment (1665/1024)))) (.leaf false (.firstMoment (1637/1024)))) (by decide +kernel)

theorem part2273 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, false), (3, true), (0, false), (2, false), (4, true), (5, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2274 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, false), (3, true), (0, false), (2, false), (4, true), (5, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2275 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, false), (3, true), (0, false), (2, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2276 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, false), (3, true), (0, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (833/512))) (by decide +kernel)

theorem part2277 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, false), (3, true), (0, true), (2, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (663/512) (225/128) (995/512))) (.leaf false (.grouped (741/512) (225/128) (497/256)))) (by decide +kernel)

theorem part2278 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, false), (3, true), (0, true), (2, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (95/64) (225/128) (493/256))) (by decide +kernel)

theorem part2279 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, false), (3, true), (0, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (209/128))) (by decide +kernel)

theorem part2280 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, true), (3, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (779/512))) (.leaf false (.firstMoment (391/256)))) (by decide +kernel)

theorem part2281 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, true), (3, false), (1, true), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (105/64))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (771/512))))) (by decide +kernel)

theorem part2282 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, true), (3, false), (1, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2283 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, true), (3, true), (1, false), (2, false), (0, false), (0, false), (6, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.grouped (183/128) (49/32) (269/128))) (.leaf false (.grouped (179/128) (47/32) (67/32)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2284 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, true), (3, true), (1, false), (2, false), (0, false), (0, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2285 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, true), (3, true), (1, false), (2, false), (0, false), (0, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (763/512) (445/256) (1037/512))) (.leaf false (.grouped (745/512) (429/256) (485/256)))) (.leaf false (.firstMoment (809/512)))) (by decide +kernel)

theorem part2286 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, true), (3, true), (1, false), (2, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (379/256) (7/4) (1039/512))) (.leaf false (.secondMoment (437/256)))) (by decide +kernel)

theorem part2287 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, true), (3, true), (1, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2288 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, true), (3, true), (1, true), (2, false), (0, false), (1, false), (0, false)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.grouped (185/128) (197/128) (557/256))) (.leaf false (.exclude 5))) (.leaf false (.firstMoment (1599/1024)))) (by decide +kernel)

theorem part2289 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, true), (3, true), (1, true), (2, false), (0, false), (1, false), (0, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (393/256) (843/512) (1055/512))) (.leaf false (.firstMoment (405/256)))) (by decide +kernel)

theorem part2290 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, true), (3, true), (1, true), (2, false), (0, false), (1, true), (0, false)]) :=
  sound _ (.split 2 (.split 6 (.split 0 (.leaf false (.grouped (175/128) (725/512) (1045/512))) (.leaf false (.grouped (163/128) (661/512) (65/32)))) (.leaf false (.exclude 5))) (.leaf false (.firstMoment (1601/1024)))) (by decide +kernel)

theorem part2291 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, true), (3, true), (1, true), (2, false), (0, false), (1, true), (0, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (731/512) (195/128) (135/64))) (.leaf false (.grouped (745/512) (195/128) (253/128)))) (.leaf false (.firstMoment (1625/1024)))) (by decide +kernel)

theorem part2292 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, true), (3, true), (1, true), (2, false), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (437/256))) (.split 1 (.leaf false (.secondMoment (443/256))) (.leaf false (.secondMoment (223/128))))) (by decide +kernel)

theorem part2293 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, false), (1, true), (3, true), (1, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2294 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (5, false), (2, false), (6, false), (6, false), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (405/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2295 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (5, false), (2, false), (6, false), (6, false), (5, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2296 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (5, false), (2, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2297 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (5, false), (2, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2298 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (5, false), (2, true), (6, false), (4, false)]) :=
  sound _ (.split 1 (.split 6 (.leaf false (.secondMoment (241/128))) (.leaf false (.exclude 5))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (1561/1024))))) (by decide +kernel)

theorem part2299 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (5, false), (2, true), (6, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (421/256))) (.split 0 (.leaf false (.secondMoment (451/256))) (.leaf false (.secondMoment (223/128))))) (by decide +kernel)

theorem part2300 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (5, false), (2, true), (6, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (1771/1024)))))) (by decide +kernel)

theorem part2301 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (5, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2302 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, false), (5, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.firstMoment (395/256))) (.leaf false (.firstMoment (393/256)))))) (by decide +kernel)

theorem part2303 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, true), (1, false), (5, false), (6, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (1643/1024))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2304 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, true), (1, false), (5, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2305 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, true), (1, false), (5, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2306 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, true), (1, false), (5, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2307 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, true), (1, true), (2, false), (5, false), (6, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (1581/1024))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2308 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, true), (1, true), (2, false), (5, false), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2309 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, true), (1, true), (2, false), (5, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2310 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, true), (1, true), (2, false), (5, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2311 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, true), (1, true), (2, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (403/256))) (.split 1 (.leaf false (.secondMoment (111/64))) (.leaf false (.firstMoment (851/512))))) (by decide +kernel)

theorem part2312 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, false), (3, true), (0, true), (1, true), (2, true), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (113/64))) (.split 1 (.split 6 (.leaf false (.secondMoment (109/64))) (.leaf false (.exclude 5))) (.leaf false (.secondMoment (57/32))))) (by decide +kernel)

theorem part2313 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, false), (6, false), (3, false), (4, false), (3, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (237/128))) (.leaf false (.firstMoment (1555/1024)))) (by decide +kernel)

theorem part2314 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, false), (6, false), (3, false), (4, false), (3, false), (1, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2315 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, false), (6, false), (3, false), (4, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (443/256))) (.leaf false (.firstMoment (1545/1024)))) (by decide +kernel)

theorem part2316 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, false), (6, false), (3, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2317 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, false), (6, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2318 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, false), (6, true), (4, false), (3, false), (5, false)]) :=
  sound _ (.leaf false (.secondMoment (51/32))) (by decide +kernel)

theorem part2319 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, false), (6, true), (4, false), (3, false), (5, true), (0, false)]) :=
  sound _ (.split 3 (.split 1 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2320 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, false), (6, true), (4, false), (3, false), (5, true), (0, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2321 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, false), (6, true), (4, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2322 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, false), (6, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2323 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, true), (5, false)]) :=
  sound _ (.split 4 (.split 3 (.split 4 (.split 3 (.split 1 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (425/256)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2324 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, true), (5, true), (6, false), (4, false), (3, false)]) :=
  sound _ (.split 0 (.split 3 (.split 1 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2325 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, true), (5, true), (6, false), (4, false), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2326 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, true), (5, true), (6, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2327 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, false), (6, true), (5, true), (6, true)]) :=
  sound _ (.split 3 (.split 4 (.split 0 (.split 3 (.split 1 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.grouped (395/256) (229/128) (1067/512))) (.leaf false (.firstMoment (3/2))))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2328 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, false), (6, false), (0, false), (5, false)]) :=
  sound _ (.split 3 (.split 2 (.split 1 (.leaf false (.grouped (755/512) (815/512) (245/128))) (.split 0 (.leaf false (.grouped (843/512) (781/512) (541/256))) (.leaf false (.grouped (827/512) (749/512) (1077/512))))) (.leaf false (.grouped (835/512) (811/512) (1117/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2329 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, false), (6, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2330 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, false), (6, false), (0, true), (5, false)]) :=
  sound _ (.split 3 (.split 2 (.split 1 (.leaf false (.grouped (785/512) (815/512) (975/512))) (.split 0 (.leaf false (.grouped (421/256) (749/512) (1073/512))) (.leaf false (.grouped (107/64) (749/512) (267/128))))) (.leaf false (.grouped (817/512) (795/512) (1077/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2331 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, false), (6, false), (0, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2332 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, false), (6, true), (5, false), (6, false)]) :=
  sound _ (.split 3 (.split 4 (.split 2 (.split 0 (.leaf false (.grouped (91/64) (879/512) (1013/512))) (.leaf false (.grouped (379/256) (847/512) (977/512)))) (.leaf false (.secondMoment (419/256)))) (.leaf false (.secondMoment (97/64)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2333 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, false), (6, true), (5, false), (6, true)]) :=
  sound _ (.split 3 (.split 5 (.split 4 (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2334 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, false), (6, true), (5, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2335 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, true), (6, false), (0, false), (5, false)]) :=
  sound _ (.split 3 (.split 2 (.split 1 (.leaf false (.grouped (813/512) (815/512) (485/256))) (.split 0 (.leaf false (.grouped (403/256) (749/512) (125/64))) (.leaf false (.grouped (205/128) (749/512) (997/512))))) (.leaf false (.grouped (813/512) (763/512) (535/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2336 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, true), (6, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2337 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, true), (6, false), (0, true), (5, false)]) :=
  sound _ (.split 3 (.split 3 (.leaf false (.grouped (773/512) (51/32) (1083/512))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2338 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, true), (6, false), (0, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2339 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, true), (6, true), (5, false)]) :=
  sound _ (.split 6 (.split 3 (.split 0 (.split 3 (.leaf false (.grouped (779/512) (827/512) (985/512))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.split 3 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2340 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, true), (4, true), (5, true), (0, true), (6, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2341 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, false), (0, false), (4, false), (3, false), (2, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (265/128) (773/512) (1063/512))) (.leaf false (.grouped (521/256) (741/512) (1025/512)))) (by decide +kernel)

theorem part2342 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, false), (0, false), (4, false), (3, false), (2, false), (4, true)]) :=
  sound _ (.leaf true (.grouped (67/32) (729/512) (267/128))) (by decide +kernel)

theorem part2343 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, false), (0, false), (4, false), (3, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2344 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, true), (4, true), (5, false), (3, false), (4, false), (3, false), (0, false), (4, false), (3, true), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 2 (.split 0 (.leaf false (.grouped (975/512) (389/256) (1091/512))) (.leaf false (.grouped (1021/512) (389/256) (1069/512)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
