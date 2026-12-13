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

theorem part2383 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, false), (5, true), (0, false), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2384 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, false), (5, true), (0, false), (5, true)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2385 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, false), (5, true), (0, true)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2386 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, false), (4, false), (3, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2387 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, false), (4, false), (3, false), (5, true)]) :=
  sound _ (.split 0 (.split 4 (.split 5 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2388 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, false), (4, false), (3, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2389 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, false), (4, false), (3, true), (5, true), (0, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.firstMoment (3/2))) (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2390 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, false), (4, false), (3, true), (5, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2391 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, false), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2392 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, false), (4, false), (3, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.firstMoment (3/2))) (.split 6 (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))))) (by decide +kernel)

theorem part2393 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, false), (4, false), (3, false), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2394 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, false), (4, false), (3, true), (0, false), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.firstMoment (3/2))) (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2395 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, false), (4, false), (3, true), (0, false), (5, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))))) (by decide +kernel)

theorem part2396 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, false), (4, false), (3, true), (0, false), (5, true), (2, true), (1, false)]) :=
  sound _ (.split 4 (.split 0 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2397 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, false), (4, false), (3, true), (0, false), (5, true), (2, true), (1, true)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (393/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2398 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, false), (4, false), (3, true), (0, true)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2399 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, false), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2400 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, true), (0, false), (4, false), (3, false), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))))) (by decide +kernel)

theorem part2401 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, true), (0, false), (4, false), (3, false), (2, true)]) :=
  sound _ (.split 4 (.split 0 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2402 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, true), (0, false), (4, false), (3, true), (5, false), (2, false), (1, false), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2403 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, true), (0, false), (4, false), (3, true), (5, false), (2, false), (1, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2404 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, true), (0, false), (4, false), (3, true), (5, false), (2, false), (1, true), (0, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2405 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, true), (0, false), (4, false), (3, true), (5, false), (2, false), (1, true), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2406 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, true), (0, false), (4, false), (3, true), (5, false), (2, true), (1, false)]) :=
  sound _ (.split 4 (.split 0 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2407 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, true), (0, false), (4, false), (3, true), (5, false), (2, true), (1, true)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2408 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, true), (0, false), (4, false), (3, true), (5, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))))) (by decide +kernel)

theorem part2409 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, true), (0, false), (4, false), (3, true), (5, true), (2, true)]) :=
  sound _ (.split 4 (.split 0 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2410 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, true), (0, false), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2411 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, true), (0, true), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.firstMoment (3/2))) (.split 6 (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (401/256))) (.leaf false (.firstMoment (3/2))))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))))) (by decide +kernel)

theorem part2412 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, true), (5, true), (5, true), (0, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2413 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, false), (0, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1803/1024))) (by decide +kernel)

theorem part2414 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, false), (0, false), (6, true), (2, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (197/128))) (.leaf false (.secondMoment (445/256)))) (by decide +kernel)

theorem part2415 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, false), (0, false), (6, true), (2, false), (4, true), (4, false), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2416 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, false), (0, false), (6, true), (2, false), (4, true), (4, false), (3, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (775/512))) (.leaf false (.secondMoment (221/128)))) (by decide +kernel)

theorem part2417 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, false), (0, false), (6, true), (2, false), (4, true), (4, true), (5, false), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (1601/1024))) (by decide +kernel)

theorem part2418 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, false), (0, false), (6, true), (2, false), (4, true), (4, true), (5, false), (3, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (457/256))) (.split 2 (.leaf false (.grouped (1035/512) (287/256) (1025/512))) (.leaf false (.firstMoment (1813/1024))))) (by decide +kernel)

theorem part2419 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, false), (0, false), (6, true), (2, false), (4, true), (4, true), (5, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.secondMoment (209/128)))) (by decide +kernel)

theorem part2420 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, false), (0, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (245/128))) (by decide +kernel)

theorem part2421 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1771/1024))) (by decide +kernel)

theorem part2422 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, false), (0, true), (6, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (7/4))) (.leaf false (.secondMoment (445/256)))) (by decide +kernel)

theorem part2423 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, false), (0, true), (6, true), (3, true), (2, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (1543/1024))) (by decide +kernel)

theorem part2424 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, false), (0, true), (6, true), (3, true), (2, false), (4, true)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (55/32))) (.split 3 (.leaf false (.firstMoment (1571/1024))) (.split 0 (.leaf false (.secondMoment (451/256))) (.leaf false (.firstMoment (821/512)))))) (by decide +kernel)

theorem part2425 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, false), (0, true), (6, true), (3, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1761/1024))) (by decide +kernel)

theorem part2426 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (509/256))) (by decide +kernel)

theorem part2427 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (813/512))) (.leaf false (.firstMoment (203/128)))) (by decide +kernel)

theorem part2428 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, false), (3, true), (3, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.secondMoment (115/64))) (.leaf false (.secondMoment (455/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2429 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, false), (3, true), (3, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.secondMoment (465/256))) (.leaf false (.secondMoment (115/64)))) (.leaf false (.secondMoment (417/256)))) (by decide +kernel)

theorem part2430 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, false), (1, false), (3, false)]) :=
  sound _ (.leaf false (.secondMoment (471/256))) (by decide +kernel)

theorem part2431 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, false), (1, false), (3, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (231/128))) (.split 0 (.leaf false (.secondMoment (473/256))) (.leaf false (.secondMoment (117/64))))) (by decide +kernel)

theorem part2432 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, false), (1, false), (3, true), (4, true)]) :=
  sound _ (.split 2 (.split 2 (.split 0 (.leaf true (.grouped (521/256) (541/512) (255/128))) (.leaf false (.grouped (531/256) (541/512) (503/256)))) (.leaf false (.secondMoment (491/256)))) (.leaf false (.secondMoment (251/128)))) (by decide +kernel)

theorem part2433 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, false), (1, true), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (1773/1024))) (by decide +kernel)

theorem part2434 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, false), (1, true), (3, true), (4, false), (2, false), (3, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.secondMoment (475/256))) (.leaf false (.secondMoment (59/32)))) (.leaf false (.secondMoment (469/256)))) (by decide +kernel)

theorem part2435 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, false), (1, true), (3, true), (4, false), (2, false), (3, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (495/256))) (by decide +kernel)

theorem part2436 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, false), (1, true), (3, true), (4, false), (2, false), (3, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (487/256))) (.split 0 (.leaf false (.grouped (1033/512) (63/64) (1035/512))) (.leaf false (.secondMoment (15/8))))) (by decide +kernel)

theorem part2437 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, false), (1, true), (3, true), (4, false), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (497/256))) (by decide +kernel)

theorem part2438 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, false), (1, true), (3, true), (4, true), (2, false), (0, false)]) :=
  sound _ (.split 3 (.leaf true (.secondMoment (477/256))) (.split 6 (.leaf false (.firstMoment (1925/1024))) (.split 6 (.leaf false (.secondMoment (245/128))) (.split 0 (.leaf false (.grouped (1049/512) (65/64) (519/256))) (.leaf false (.grouped (33/16) (63/64) (509/256))))))) (by decide +kernel)

theorem part2439 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, false), (1, true), (3, true), (4, true), (2, false), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (235/128))) (.split 3 (.leaf false (.secondMoment (119/64))) (.leaf false (.secondMoment (15/8))))) (by decide +kernel)

theorem part2440 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, false), (1, true), (3, true), (4, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (499/256))) (by decide +kernel)

theorem part2441 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, true), (0, false), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (193/128))) (by decide +kernel)

theorem part2442 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, true), (0, false), (3, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (469/256))) (by decide +kernel)

theorem part2443 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, true), (0, false), (3, true), (6, true), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (1055/512) (529/512) (1011/512))) (.leaf false (.firstMoment (431/256)))) (by decide +kernel)

theorem part2444 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, true), (0, false), (3, true), (6, true), (1, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (445/256))) (.split 5 (.split 4 (.leaf false (.secondMoment (443/256))) (.leaf false (.secondMoment (453/256)))) (.leaf false (.firstMoment (787/512))))) (by decide +kernel)

theorem part2445 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (233/128))) (by decide +kernel)

theorem part2446 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, true), (0, true), (6, true), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2447 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, false), (4, true), (5, true), (0, true), (6, true), (3, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.secondMoment (221/128))) (.split 4 (.leaf false (.secondMoment (433/256))) (.split 0 (.leaf false (.secondMoment (223/128))) (.leaf false (.secondMoment (223/128)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2448 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (253/128))) (by decide +kernel)

theorem part2449 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (501/256))) (by decide +kernel)

theorem part2450 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, true), (6, true), (3, false)]) :=
  sound _ (.split 2 (.split 0 (.split 1 (.leaf false (.secondMoment (29/16))) (.leaf false (.secondMoment (231/128)))) (.leaf false (.secondMoment (453/256)))) (.leaf false (.firstMoment (457/256)))) (by decide +kernel)

theorem part2451 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, true), (6, true), (3, true), (2, false), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (441/256))) (.leaf false (.secondMoment (447/256)))) (by decide +kernel)

theorem part2452 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, true), (6, true), (3, true), (2, false), (4, true), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (481/256))) (.split 2 (.split 5 (.split 3 (.leaf false (.secondMoment (233/128))) (.leaf false (.grouped (263/128) (533/512) (1015/512)))) (.leaf false (.grouped (67/32) (545/512) (503/256)))) (.leaf false (.secondMoment (61/32))))) (by decide +kernel)

theorem part2453 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, true), (6, true), (3, true), (2, false), (4, true), (1, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (461/256))) (.split 5 (.leaf false (.secondMoment (473/256))) (.split 0 (.leaf false (.secondMoment (221/128))) (.leaf false (.firstMoment (1613/1024)))))) (by decide +kernel)

theorem part2454 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, true), (6, true), (3, true), (2, false), (4, true), (1, true), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (461/256))) (.split 0 (.split 5 (.leaf false (.secondMoment (475/256))) (.leaf false (.secondMoment (7/4)))) (.leaf false (.secondMoment (117/64))))) (by decide +kernel)

theorem part2455 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, false), (1, true), (0, true), (6, true), (3, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (941/512))) (by decide +kernel)

theorem part2456 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (465/256))) (by decide +kernel)

theorem part2457 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, false), (6, true), (4, false), (2, false), (0, false), (5, false), (1, false), (2, false), (3, false)]) :=
  sound _ (.leaf false (.secondMoment (453/256))) (by decide +kernel)

theorem part2458 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, false), (6, true), (4, false), (2, false), (0, false), (5, false), (1, false), (2, false), (3, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (475/256))) (by decide +kernel)

theorem part2459 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, false), (6, true), (4, false), (2, false), (0, false), (5, false), (1, false), (2, false), (3, true), (6, true)]) :=
  sound _ (.split 3 (.leaf true (.secondMoment (57/32))) (.split 1 (.leaf false (.secondMoment (229/128))) (.split 4 (.leaf false (.secondMoment (225/128))) (.split 0 (.leaf false (.secondMoment (465/256))) (.leaf false (.secondMoment (231/128))))))) (by decide +kernel)

theorem part2460 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, false), (6, true), (4, false), (2, false), (0, false), (5, false), (1, false), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (479/256))) (by decide +kernel)

theorem part2461 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, false), (6, true), (4, false), (2, false), (0, false), (5, false), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1799/1024))) (by decide +kernel)

theorem part2462 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, false), (6, true), (4, false), (2, false), (0, false), (5, false), (1, true), (2, false), (6, true), (4, false), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (1733/1024))) (by decide +kernel)

theorem part2463 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, false), (6, true), (4, false), (2, false), (0, false), (5, false), (1, true), (2, false), (6, true), (4, false), (3, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.secondMoment (451/256))) (.leaf false (.secondMoment (449/256)))) (.leaf false (.secondMoment (7/4)))) (by decide +kernel)

theorem part2464 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, false), (6, true), (4, false), (2, false), (0, false), (5, false), (1, true), (2, false), (6, true), (4, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.secondMoment (7/4))) (.leaf false (.secondMoment (447/256)))) (.leaf false (.secondMoment (223/128)))) (by decide +kernel)

theorem part2465 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, false), (6, true), (4, false), (2, false), (0, false), (5, false), (1, true), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1799/1024))) (by decide +kernel)

theorem part2466 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, false), (6, true), (4, false), (2, false), (0, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (417/256))) (.leaf false (.secondMoment (415/256)))) (by decide +kernel)

theorem part2467 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, false), (6, true), (4, false), (2, false), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (429/256))) (.split 2 (.split 6 (.leaf false (.secondMoment (7/4))) (.split 5 (.split 1 (.leaf false (.secondMoment (455/256))) (.leaf false (.secondMoment (443/256)))) (.leaf false (.firstMoment (389/256))))) (.leaf false (.secondMoment (7/4))))) (by decide +kernel)

theorem part2468 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, false), (6, true), (4, false), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (465/256))) (by decide +kernel)

theorem part2469 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, false), (6, true), (4, true), (2, false), (0, false)]) :=
  sound _ (.split 5 (.split 1 (.leaf true (.secondMoment (57/32))) (.leaf true (.secondMoment (111/64)))) (.leaf true (.firstMoment (1561/1024)))) (by decide +kernel)

theorem part2470 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, false), (6, true), (4, true), (2, false), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (1587/1024))) (.split 5 (.split 0 (.leaf true (.secondMoment (109/64))) (.leaf false (.secondMoment (27/16)))) (.leaf false (.secondMoment (205/128))))) (by decide +kernel)

theorem part2471 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, false), (6, true), (4, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (457/256))) (by decide +kernel)

theorem part2472 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, true), (6, false)]) :=
  sound _ (.split 2 (.split 1 (.leaf false (.secondMoment (499/256))) (.split 0 (.leaf false (.secondMoment (483/256))) (.leaf false (.secondMoment (119/64))))) (.leaf false (.firstMoment (901/512)))) (by decide +kernel)

theorem part2473 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, true), (1, true), (3, true), (6, true), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (31/16))) (.split 2 (.split 4 (.split 1 (.leaf false (.secondMoment (253/128))) (.leaf false (.secondMoment (243/128)))) (.split 1 (.leaf false (.secondMoment (125/64))) (.split 0 (.leaf false (.secondMoment (241/128))) (.leaf false (.firstMoment (223/128)))))) (.leaf false (.secondMoment (479/256))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
