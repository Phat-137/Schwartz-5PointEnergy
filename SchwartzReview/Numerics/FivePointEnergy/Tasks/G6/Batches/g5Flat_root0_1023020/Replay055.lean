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

theorem part2691 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, false), (2, true), (4, false), (1, true), (2, false), (5, true)]) :=
  sound _ (.split 1 (.leaf true (.firstMoment (3/2))) (.leaf true (.grouped (285/128) (99/64) (993/512)))) (by decide +kernel)

theorem part2692 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, false), (2, true), (4, false), (1, true), (2, true), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2693 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, false), (2, true), (4, false), (1, true), (2, true), (3, true), (5, false), (3, false)]) :=
  sound _ (.leaf true (.grouped (153/64) (787/512) (231/128))) (by decide +kernel)

theorem part2694 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, false), (2, true), (4, false), (1, true), (2, true), (3, true), (5, false), (3, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.grouped (1127/512) (675/512) (127/64)))) (by decide +kernel)

theorem part2695 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, false), (2, true), (4, false), (1, true), (2, true), (3, true), (5, true)]) :=
  sound _ (.leaf true (.grouped (71/32) (763/512) (247/128))) (by decide +kernel)

theorem part2696 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, false), (2, true), (4, true)]) :=
  sound _ (.split 1 (.leaf true (.firstMoment (3/2))) (.leaf true (.grouped (73/32) (375/256) (1011/512)))) (by decide +kernel)

theorem part2697 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, true), (4, false), (2, false), (1, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2698 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, true), (4, false), (2, false), (1, true), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2699 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, true), (4, false), (2, false), (1, true), (3, true)]) :=
  sound _ (.split 2 (.split 3 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.grouped (1127/512) (85/64) (1023/512))))) (.leaf true (.grouped (17/8) (21/16) (249/128)))) (by decide +kernel)

theorem part2700 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, true), (4, false), (2, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2701 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, false), (2, true), (4, true)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2702 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, false), (4, false), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2703 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, false), (4, false), (3, true), (3, false)]) :=
  sound _ (.split 4 (.split 3 (.leaf true (.firstMoment (3/2))) (.split 6 (.leaf true (.firstMoment (3/2))) (.split 6 (.split 6 (.split 5 (.leaf true (.firstMoment (3/2))) (.split 4 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2704 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, false), (4, false), (3, true), (3, true), (4, false), (5, false)]) :=
  sound _ (.split 6 (.leaf true (.firstMoment (3/2))) (.split 6 (.split 6 (.split 3 (.leaf true (.firstMoment (3/2))) (.split 6 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2705 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, false), (4, false), (3, true), (3, true), (4, false), (5, true), (3, false), (6, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2706 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, false), (4, false), (3, true), (3, true), (4, false), (5, true), (3, false), (6, true), (6, false)]) :=
  sound _ (.split 6 (.split 4 (.split 6 (.split 5 (.leaf true (.firstMoment (3/2))) (.split 6 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2707 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, false), (4, false), (3, true), (3, true), (4, false), (5, true), (3, false), (6, true), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2708 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, false), (4, false), (3, true), (3, true), (4, false), (5, true), (3, true), (6, false)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (3/2))) (.split 2 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))))) (by decide +kernel)

theorem part2709 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, false), (4, false), (3, true), (3, true), (4, false), (5, true), (3, true), (6, true), (6, false), (6, false), (5, false)]) :=
  sound _ (.split 6 (.split 2 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2710 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, false), (4, false), (3, true), (3, true), (4, false), (5, true), (3, true), (6, true), (6, false), (6, false), (5, true), (2, false)]) :=
  sound _ (.split 6 (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2711 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, false), (4, false), (3, true), (3, true), (4, false), (5, true), (3, true), (6, true), (6, false), (6, false), (5, true), (2, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2712 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, false), (4, false), (3, true), (3, true), (4, false), (5, true), (3, true), (6, true), (6, false), (6, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2713 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, false), (4, false), (3, true), (3, true), (4, false), (5, true), (3, true), (6, true), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2714 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, false), (4, false), (3, true), (3, true), (4, true)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (3/2))) (.split 4 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part2715 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2716 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2717 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, false), (5, false), (6, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2718 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, false), (5, false), (6, true)]) :=
  sound _ (.split 6 (.split 6 (.split 4 (.split 6 (.split 3 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2719 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, false), (5, true)]) :=
  sound _ (.split 6 (.leaf true (.firstMoment (3/2))) (.split 6 (.split 6 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part2720 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, true), (5, false), (6, false)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2721 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, true), (5, false), (6, true), (6, false), (6, false), (6, false), (5, false), (3, false)]) :=
  sound _ (.split 6 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2722 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, true), (5, false), (6, true), (6, false), (6, false), (6, false), (5, false), (3, true), (2, false)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2723 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, true), (5, false), (6, true), (6, false), (6, false), (6, false), (5, false), (3, true), (2, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2724 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, true), (5, false), (6, true), (6, false), (6, false), (6, false), (5, true), (0, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2725 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, true), (5, false), (6, true), (6, false), (6, false), (6, false), (5, true), (0, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2726 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, true), (5, false), (6, true), (6, false), (6, false), (6, true), (5, false)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2727 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, true), (5, false), (6, true), (6, false), (6, false), (6, true), (5, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2728 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, true), (5, false), (6, true), (6, false), (6, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2729 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, true), (5, false), (6, true), (6, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2730 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, true), (5, true), (6, false)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2731 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, true), (5, true), (6, true), (6, false), (6, false), (6, false), (0, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2732 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, true), (5, true), (6, true), (6, false), (6, false), (6, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2733 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, true), (5, true), (6, true), (6, false), (6, false), (6, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2734 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, true), (5, true), (6, true), (6, false), (6, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2735 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, false), (3, true), (3, true), (5, true), (6, true), (6, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2736 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, false), (5, true), (4, true)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2737 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, true), (6, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2738 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, true), (6, true), (6, false)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (3/2))) (.split 4 (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part2739 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, false), (5, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.split 3 (.leaf true (.firstMoment (3/2))) (.split 5 (.split 1 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2740 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, false), (4, false), (2, false), (5, false), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2741 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, false), (4, false), (2, false), (5, false), (3, true), (3, false)]) :=
  sound _ (.split 1 (.leaf true (.grouped (141/64) (649/512) (483/256))) (.split 2 (.split 1 (.leaf true (.grouped (145/64) (667/512) (243/128))) (.leaf true (.grouped (145/64) (643/512) (971/512)))) (.leaf true (.grouped (141/64) (313/256) (125/64))))) (by decide +kernel)

theorem part2742 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, false), (4, false), (2, false), (5, false), (3, true), (3, true), (4, false), (3, false)]) :=
  sound _ (.split 1 (.leaf true (.firstMoment (3/2))) (.split 6 (.leaf true (.firstMoment (3/2))) (.split 6 (.split 2 (.split 1 (.leaf true (.grouped (283/128) (149/128) (975/512))) (.leaf true (.grouped (269/128) (153/128) (511/256)))) (.leaf true (.secondMoment (415/256)))) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2743 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, false), (4, false), (2, false), (5, false), (3, true), (3, true), (4, false), (3, true)]) :=
  sound _ (.split 1 (.split 2 (.leaf true (.grouped (541/256) (675/512) (989/512))) (.leaf true (.firstMoment (3/2)))) (.split 6 (.leaf true (.secondMoment (225/128))) (.split 6 (.split 6 (.split 5 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))))) (.leaf true (.secondMoment (3/2)))) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2744 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, false), (4, false), (2, false), (5, false), (3, true), (3, true), (4, true)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2745 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, false), (4, false), (2, false), (5, true), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2746 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, false), (4, false), (2, false), (5, true), (3, true), (3, false)]) :=
  sound _ (.split 1 (.leaf true (.grouped (145/64) (173/128) (487/256))) (.split 2 (.leaf true (.grouped (145/64) (665/512) (975/512))) (.leaf true (.grouped (145/64) (151/128) (975/512))))) (by decide +kernel)

theorem part2747 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, false), (4, false), (2, false), (5, true), (3, true), (3, true), (1, false), (4, false)]) :=
  sound _ (.split 2 (.leaf true (.grouped (17/8) (343/256) (511/256))) (.leaf true (.grouped (35/16) (665/512) (993/512)))) (by decide +kernel)

theorem part2748 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, false), (4, false), (2, false), (5, true), (3, true), (3, true), (1, false), (4, true)]) :=
  sound _ (.leaf true (.grouped (569/256) (85/64) (987/512))) (by decide +kernel)

theorem part2749 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, false), (4, false), (2, false), (5, true), (3, true), (3, true), (1, true), (6, false)]) :=
  sound _ (.split 2 (.split 2 (.leaf true (.grouped (541/256) (573/512) (1013/512))) (.leaf true (.grouped (541/256) (539/512) (1013/512)))) (.leaf true (.secondMoment (483/256)))) (by decide +kernel)

theorem part2750 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, false), (4, false), (2, false), (5, true), (3, true), (3, true), (1, true), (6, true), (6, false), (6, false), (6, false)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 2 (.split 0 (.leaf false (.grouped (1109/512) (271/256) (985/512))) (.leaf false (.grouped (1135/512) (239/256) (909/512)))) (.leaf false (.secondMoment (59/32))))) (by decide +kernel)

theorem part2751 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, false), (4, false), (2, false), (5, true), (3, true), (3, true), (1, true), (6, true), (6, false), (6, false), (6, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 2 (.split 0 (.leaf false (.grouped (1115/512) (291/256) (991/512))) (.leaf false (.grouped (1205/512) (259/256) (915/512)))) (.leaf false (.grouped (1127/512) (569/512) (1029/512))))) (by decide +kernel)

theorem part2752 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, false), (4, false), (2, false), (5, true), (3, true), (3, true), (1, true), (6, true), (6, false), (6, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.grouped (1127/512) (671/512) (1023/512)))) (.leaf true (.grouped (547/256) (305/256) (1025/512)))) (by decide +kernel)

theorem part2753 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, false), (4, false), (2, false), (5, true), (3, true), (3, true), (1, true), (6, true), (6, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.grouped (1127/512) (165/128) (1005/512)))) (by decide +kernel)

theorem part2754 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, false), (4, false), (2, true)]) :=
  sound _ (.split 6 (.leaf true (.secondMoment (2/1))) (.split 3 (.leaf true (.firstMoment (387/256))) (.split 3 (.leaf true (.secondMoment (225/128))) (.split 1 (.leaf true (.firstMoment (777/512))) (.split 6 (.split 0 (.leaf true (.firstMoment (1827/1024))) (.leaf false (.secondMoment (489/256)))) (.leaf false (.exclude 5))))))) (by decide +kernel)

theorem part2755 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, false), (4, true)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (3/2))) (.split 1 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part2756 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, true), (4, false), (2, false), (5, false), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2757 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, true), (4, false), (2, false), (5, false), (3, true), (3, false)]) :=
  sound _ (.split 4 (.split 3 (.leaf true (.firstMoment (3/2))) (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2758 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, true), (4, false), (2, false), (5, false), (3, true), (3, true), (4, false), (3, false)]) :=
  sound _ (.split 6 (.leaf true (.firstMoment (3/2))) (.split 6 (.split 6 (.split 5 (.leaf true (.firstMoment (3/2))) (.split 3 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2759 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, true), (4, false), (2, false), (5, false), (3, true), (3, true), (4, false), (3, true)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (3/2))) (.split 6 (.leaf true (.firstMoment (3/2))) (.split 6 (.split 6 (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2760 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, true), (4, false), (2, false), (5, false), (3, true), (3, true), (4, true)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2761 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, true), (4, false), (2, false), (5, true), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2762 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, true), (4, false), (2, false), (5, true), (3, true), (3, false)]) :=
  sound _ (.split 6 (.leaf true (.firstMoment (3/2))) (.split 6 (.split 6 (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part2763 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, true), (4, false), (2, false), (5, true), (3, true), (3, true), (5, false), (6, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2764 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, true), (4, false), (2, false), (5, true), (3, true), (3, true), (5, false), (6, true), (6, false), (6, false)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 4 (.split 2 (.split 0 (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.exclude 5))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part2765 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, true), (4, false), (2, false), (5, true), (3, true), (3, true), (5, false), (6, true), (6, false), (6, true)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (3/2))) (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part2766 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, true), (4, false), (2, false), (5, true), (3, true), (3, true), (5, false), (6, true), (6, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2767 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, true), (4, false), (2, false), (5, true), (3, true), (3, true), (5, true), (6, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2768 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, true), (4, false), (2, false), (5, true), (3, true), (3, true), (5, true), (6, true), (6, false)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 4 (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part2769 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, true), (4, false), (2, false), (5, true), (3, true), (3, true), (5, true), (6, true), (6, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2770 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, true), (4, false), (2, true)]) :=
  sound _ (.split 6 (.leaf true (.secondMoment (61/32))) (.split 6 (.split 6 (.split 6 (.split 1 (.leaf true (.secondMoment (499/256))) (.leaf true (.secondMoment (481/256)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
