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

theorem part2771 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, false), (1, true), (4, true)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part2772 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, true), (6, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2773 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, true), (6, true), (6, false)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (3/2))) (.split 4 (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part2774 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, false), (1, true), (2, true), (5, true), (6, true), (6, true)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (3/2))) (.split 4 (.split 6 (.split 5 (.split 3 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part2775 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, false), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2776 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, false), (5, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part2777 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, false), (2, false), (4, false), (0, false), (2, false)]) :=
  sound _ (.split 1 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 3 (.leaf false (.firstMoment (3/2))) (.split 5 (.split 2 (.leaf false (.grouped (583/256) (105/64) (247/128))) (.split 0 (.leaf false (.grouped (297/128) (103/64) (123/64))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2778 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, false), (2, false), (4, false), (0, false), (2, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1173/512) (833/512) (251/128))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2779 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, false), (2, false), (4, false), (0, false), (2, true), (1, true), (5, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (155/64) (93/64) (881/512))) (by decide +kernel)

theorem part2780 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, false), (2, false), (4, false), (0, false), (2, true), (1, true), (5, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (283/128) (43/32) (987/512))) (.leaf false (.grouped (605/256) (93/64) (897/512)))) (by decide +kernel)

theorem part2781 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, false), (2, false), (4, false), (0, false), (2, true), (1, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1173/512) (47/32) (225/128))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2782 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, false), (2, false), (4, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2783 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, false), (2, false), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.secondMoment (387/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2784 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, false), (2, true), (4, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2785 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, false), (2, true), (4, false), (3, true)]) :=
  sound _ (.split 0 (.split 1 (.leaf false (.firstMoment (3/2))) (.split 2 (.split 0 (.leaf false (.grouped (285/128) (345/256) (491/256))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2786 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, false), (2, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2787 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, false), (4, false), (0, false), (3, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2788 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, false), (4, false), (0, false), (3, true), (5, false), (5, false), (4, false)]) :=
  sound _ (.split 3 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (3/2)))) (.split 6 (.leaf false (.firstMoment (3/2))) (.split 6 (.split 6 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part2789 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, false), (4, false), (0, false), (3, true), (5, false), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2790 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, false), (4, false), (0, false), (3, true), (5, false), (5, true), (4, false), (0, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2791 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, false), (4, false), (0, false), (3, true), (5, false), (5, true), (4, false), (0, false), (6, true), (6, false)]) :=
  sound _ (.split 6 (.split 3 (.leaf false (.firstMoment (3/2))) (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2792 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, false), (4, false), (0, false), (3, true), (5, false), (5, true), (4, false), (0, false), (6, true), (6, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2793 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, false), (4, false), (0, false), (3, true), (5, false), (5, true), (4, false), (0, true)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (3/2))) (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2794 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, false), (4, false), (0, false), (3, true), (5, false), (5, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part2795 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, false), (4, false), (0, false), (3, true), (5, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2796 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, false), (4, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2797 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, false), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2798 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, true), (4, false), (0, false), (5, false), (3, false)]) :=
  sound _ (.split 0 (.leaf true (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2799 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, true), (4, false), (0, false), (5, false), (3, true), (1, false), (2, false), (4, false), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (143/64) (687/512) (955/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2800 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, true), (4, false), (0, false), (5, false), (3, true), (1, false), (2, false), (4, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (113/64))) (by decide +kernel)

theorem part2801 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, true), (4, false), (0, false), (5, false), (3, true), (1, false), (2, false), (4, false), (1, true), (6, true), (6, false)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.grouped (143/64) (313/256) (975/512))) (.leaf false (.secondMoment (7/4)))) (.leaf false (.secondMoment (415/256)))) (by decide +kernel)

theorem part2802 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, true), (4, false), (0, false), (5, false), (3, true), (1, false), (2, false), (4, false), (1, true), (6, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (1187/512) (713/512) (485/256))) (by decide +kernel)

theorem part2803 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, true), (4, false), (0, false), (5, false), (3, true), (1, false), (2, false), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2804 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, true), (4, false), (0, false), (5, false), (3, true), (1, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (7/4))) (.leaf false (.firstMoment (1629/1024)))) (by decide +kernel)

theorem part2805 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, true), (4, false), (0, false), (5, false), (3, true), (1, true), (2, false), (4, false), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part2806 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, true), (4, false), (0, false), (5, false), (3, true), (1, true), (2, false), (4, false), (5, true)]) :=
  sound _ (.split 0 (.split 6 (.leaf false (.firstMoment (3/2))) (.split 6 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2807 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, true), (4, false), (0, false), (5, false), (3, true), (1, true), (2, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2808 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, true), (4, false), (0, false), (5, false), (3, true), (1, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (111/64))) (.leaf false (.secondMoment (215/128)))) (by decide +kernel)

theorem part2809 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, true), (4, false), (0, false), (5, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2810 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, true), (4, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2811 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, false), (1, true), (2, true), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part2812 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
