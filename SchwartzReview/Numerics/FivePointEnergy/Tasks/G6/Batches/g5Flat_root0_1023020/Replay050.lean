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

theorem part2250 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, false), (5, true), (4, false), (0, true), (5, false), (2, false)]) :=
  sound _ (.split 4 (.split 3 (.leaf true (.firstMoment (3/2))) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2251 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, false), (5, true), (4, false), (0, true), (5, false), (2, true)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2252 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, false), (5, true), (4, false), (0, true), (5, true), (2, false), (1, false), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2253 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, false), (5, true), (4, false), (0, true), (5, true), (2, false), (1, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2254 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, false), (5, true), (4, false), (0, true), (5, true), (2, false), (1, true), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2255 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, false), (5, true), (4, false), (0, true), (5, true), (2, false), (1, true), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2256 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, false), (5, true), (4, false), (0, true), (5, true), (2, true)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.firstMoment (3/2))) (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2257 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, false), (5, true), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2258 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, true), (4, false), (3, false)]) :=
  sound _ (.split 4 (.split 5 (.leaf false (.secondMoment (3/2))) (.split 0 (.split 4 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2259 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, true), (4, false), (3, true), (5, false)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2260 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, true), (4, false), (3, true), (5, true), (2, false), (1, false), (5, false)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2261 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, true), (4, false), (3, true), (5, true), (2, false), (1, false), (5, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2262 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, true), (4, false), (3, true), (5, true), (2, false), (1, true), (5, false)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2263 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, true), (4, false), (3, true), (5, true), (2, false), (1, true), (5, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2264 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, true), (4, false), (3, true), (5, true), (2, true), (1, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2265 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, true), (4, false), (3, true), (5, true), (2, true), (1, true)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2266 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, false), (0, true), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2267 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, false), (4, false), (3, false), (0, false), (2, false), (1, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2268 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, false), (4, false), (3, false), (0, false), (2, false), (1, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 4 (.split 2 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2269 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, false), (4, false), (3, false), (0, false), (2, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.secondMoment (387/256))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2270 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, false), (4, false), (3, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2271 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, false), (4, false), (3, true), (0, false), (2, false), (1, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2272 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, false), (4, false), (3, true), (0, false), (2, false), (1, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 3 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2273 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, false), (4, false), (3, true), (0, false), (2, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2274 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, false), (4, false), (3, true), (0, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2275 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, false), (4, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2276 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, false), (4, false), (2, false), (1, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2277 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, false), (4, false), (2, false), (1, false), (0, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2278 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, false), (4, false), (2, false), (1, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2279 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, false), (4, false), (2, false), (1, true), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2280 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, false), (4, false), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.firstMoment (781/512))) (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2281 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2282 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, true), (4, false), (2, false), (1, false), (0, false), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2283 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (2, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2284 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (2, true), (1, false)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2285 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (2, true), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2286 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, true), (4, false), (2, false), (1, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2287 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, true), (4, false), (2, false), (1, true), (2, false), (0, false), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2288 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, true), (4, false), (2, false), (1, true), (2, false), (0, false), (1, true)]) :=
  sound _ (.split 1 (.split 2 (.leaf false (.grouped (535/256) (591/512) (503/256))) (.split 0 (.leaf false (.grouped (259/128) (603/512) (519/256))) (.leaf false (.grouped (67/32) (571/512) (251/128))))) (.leaf false (.grouped (535/256) (581/512) (1005/512)))) (by decide +kernel)

theorem part2289 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, true), (4, false), (2, false), (1, true), (2, false), (0, true)]) :=
  sound _ (.split 4 (.split 1 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.grouped (255/128) (637/512) (971/512)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2290 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, true), (4, false), (2, false), (1, true), (2, true), (0, false), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2291 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, true), (4, false), (2, false), (1, true), (2, true), (0, false), (5, true), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2292 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, true), (4, false), (2, false), (1, true), (2, true), (0, false), (5, true), (1, true)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2293 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, true), (4, false), (2, false), (1, true), (2, true), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2294 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, true), (4, false), (2, true), (1, false), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2295 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, true), (4, false), (2, true), (1, false), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2296 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, true), (4, false), (2, true), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.firstMoment (1591/1024))) (.split 6 (.split 0 (.leaf false (.firstMoment (1543/1024))) (.leaf false (.firstMoment (1539/1024)))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2297 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, false), (5, true), (4, true)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2298 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, false), (2, false), (1, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2299 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, false), (2, false), (1, false), (0, true)]) :=
  sound _ (.split 4 (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2300 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, false), (2, false), (1, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2301 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, false), (2, false), (1, true), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2302 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, false), (2, true)]) :=
  sound _ (.split 4 (.split 0 (.split 2 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (3/2)))) (by decide +kernel)

theorem part2303 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, true), (2, false), (1, false), (0, false), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2304 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, true), (2, false), (1, false), (0, false), (5, true), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2305 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, true), (2, false), (1, false), (0, false), (5, true), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2306 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, true), (2, false), (1, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2307 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, true), (2, false), (1, true), (2, false), (0, false), (1, false), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2308 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, true), (2, false), (1, true), (2, false), (0, false), (1, false), (5, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2309 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, true), (2, false), (1, true), (2, false), (0, false), (1, true)]) :=
  sound _ (.split 1 (.split 2 (.leaf false (.grouped (1063/512) (591/512) (1009/512))) (.split 1 (.leaf false (.grouped (1031/512) (151/128) (65/32))) (.leaf false (.grouped (1063/512) (571/512) (63/32))))) (.leaf false (.grouped (1063/512) (581/512) (63/32)))) (by decide +kernel)

theorem part2310 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, true), (2, false), (1, true), (2, false), (0, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2311 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, true), (2, false), (1, true), (2, true), (0, false), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2312 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, true), (2, false), (1, true), (2, true), (0, false), (5, true), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2313 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, true), (2, false), (1, true), (2, true), (0, false), (5, true), (1, true)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.secondMoment (3/2))) (.leaf false (.secondMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
