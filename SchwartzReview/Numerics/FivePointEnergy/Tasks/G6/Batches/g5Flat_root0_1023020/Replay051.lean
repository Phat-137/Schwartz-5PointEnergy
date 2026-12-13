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

theorem part2314 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, true), (2, false), (1, true), (2, true), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2315 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, true), (2, true), (1, false), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2316 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, true), (2, true), (1, false), (1, true), (0, false)]) :=
  sound _ (.split 4 (.split 2 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2317 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, true), (2, true), (1, false), (1, true), (0, true)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2318 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, false), (5, true), (2, true), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.firstMoment (1593/1024))) (.split 6 (.split 0 (.leaf false (.firstMoment (193/128))) (.leaf false (.firstMoment (385/256)))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2319 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, false), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2320 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, true), (3, false), (4, false), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2321 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, true), (3, false), (4, false), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.firstMoment (785/512))) (.split 6 (.leaf false (.secondMoment (399/256))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2322 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, true), (3, false), (4, true)]) :=
  sound _ (.leaf false (.secondMoment (3/2))) (by decide +kernel)

theorem part2323 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, true), (3, true), (4, false), (2, false), (5, false)]) :=
  sound _ (.split 0 (.split 4 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2324 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, true), (3, true), (4, false), (2, false), (5, true), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2325 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, true), (3, true), (4, false), (2, false), (5, true), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2326 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, true), (3, true), (4, false), (2, true), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2327 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, true), (3, true), (4, false), (2, true), (1, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2328 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, false), (3, true), (5, true), (0, true), (3, true), (4, true)]) :=
  sound _ (.leaf false (.secondMoment (3/2))) (by decide +kernel)

theorem part2329 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, true), (3, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2330 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, false), (3, true), (4, true), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2331 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, false), (5, false), (2, true), (1, false), (3, false), (4, false), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2332 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, false), (5, false), (2, true), (1, false), (3, false), (4, false), (1, true), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2333 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, false), (5, false), (2, true), (1, false), (3, false), (4, false), (1, true), (0, true)]) :=
  sound _ (.split 2 (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (51/32)))) (by decide +kernel)

theorem part2334 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, false), (5, false), (2, true), (1, false), (3, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2335 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, false), (5, false), (2, true), (1, false), (3, true), (4, false), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2336 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, false), (5, false), (2, true), (1, false), (3, true), (4, false), (1, true), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2337 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, false), (5, false), (2, true), (1, false), (3, true), (4, false), (1, true), (0, true)]) :=
  sound _ (.split 4 (.split 2 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2338 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, false), (5, false), (2, true), (1, false), (3, true), (4, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2339 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, false), (5, false), (2, true), (1, true), (3, false), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.firstMoment (1589/1024))) (.split 6 (.split 0 (.leaf false (.firstMoment (1541/1024))) (.leaf false (.firstMoment (1537/1024)))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2340 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, false), (5, false), (2, true), (1, true), (3, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2341 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, false), (5, false), (2, true), (1, true), (3, true), (4, false), (0, false), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2342 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, false), (5, false), (2, true), (1, true), (3, true), (4, false), (0, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (101/64))) (.leaf false (.firstMoment (1549/1024)))) (by decide +kernel)

theorem part2343 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, false), (5, false), (2, true), (1, true), (3, true), (4, false), (0, true)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.secondMoment (101/64)))) (by decide +kernel)

theorem part2344 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, false), (5, false), (2, true), (1, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2345 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, false), (2, false), (3, false), (4, false), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2346 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, false), (2, false), (3, false), (4, false), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2347 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, false), (2, false), (3, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2348 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, false), (2, false), (3, true), (4, false), (1, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2349 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, false), (2, false), (3, true), (4, false), (1, false), (0, true)]) :=
  sound _ (.split 4 (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2350 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, false), (2, false), (3, true), (4, false), (1, true), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2351 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, false), (2, false), (3, true), (4, false), (1, true), (0, true)]) :=
  sound _ (.split 4 (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2352 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, false), (2, false), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2353 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, false), (2, true), (1, false), (3, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2354 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, false), (2, true), (1, false), (3, true), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2355 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, false), (2, true), (1, false), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2356 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, false), (2, true), (1, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.firstMoment (1581/1024))) (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.secondMoment (387/256)))) (by decide +kernel)

theorem part2357 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, false), (1, false), (3, false), (4, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2358 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, false), (1, false), (3, false), (4, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2359 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, false), (1, false), (3, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2360 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, false), (1, false), (3, true), (4, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2361 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, false), (1, false), (3, true), (4, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2362 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, false), (1, false), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2363 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, false), (1, true), (3, false), (4, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2364 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, false), (1, true), (3, false), (4, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2365 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, false), (1, true), (3, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2366 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, false), (1, true), (3, true), (4, false), (0, false), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2367 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, false), (1, true), (3, true), (4, false), (0, false), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2368 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, false), (1, true), (3, true), (4, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2369 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, false), (1, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2370 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, true), (1, false), (3, false), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2371 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, true), (1, false), (3, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2372 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, true), (1, false), (3, true), (4, false), (1, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2373 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, true), (1, false), (3, true), (4, false), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2374 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, true), (1, false), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2375 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, true), (1, true), (3, false)]) :=
  sound _ (.split 4 (.split 0 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (391/256)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2376 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, false), (3, true), (0, true), (5, true), (2, true), (1, true), (3, true)]) :=
  sound _ (.split 4 (.split 0 (.split 2 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (385/256)))) (.leaf false (.secondMoment (49/32)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2377 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, true), (3, false)]) :=
  sound _ (.split 4 (.split 0 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2378 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, false), (4, true), (5, true), (3, true), (5, false), (4, true), (3, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 0 (.split 4 (.split 5 (.leaf false (.secondMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))))) (by decide +kernel)

theorem part2379 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, false), (5, false), (4, false), (3, false)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2380 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, false), (5, false), (4, false), (3, true)]) :=
  sound _ (.split 0 (.split 5 (.leaf false (.firstMoment (3/2))) (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2381 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, false), (5, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2382 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, true), (6, false), (5, false), (1, true), (2, false), (3, true), (4, true), (5, false), (1, true), (2, true), (0, true), (4, true), (3, false), (5, true), (0, false), (5, false), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.firstMoment (3/2))) (.split 6 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (3/2)))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
