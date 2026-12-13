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

theorem part1031 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, false), (0, false), (1, true), (5, false), (2, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1032 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, false), (0, false), (1, true), (5, false), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1033 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, false), (0, false), (1, true), (5, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1034 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, false), (0, false), (1, true), (5, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1035 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, false), (0, false), (1, true), (5, true), (2, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1036 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, false), (0, false), (1, true), (5, true), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1037 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, false), (0, true), (4, false), (1, false), (2, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1038 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, false), (0, true), (4, false), (1, false), (2, false), (0, true), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1039 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, false), (0, true), (4, false), (1, false), (2, false), (0, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1040 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, false), (0, true), (4, false), (1, false), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1041 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, false), (0, true), (4, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1042 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, false), (0, true), (4, false), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1043 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, false), (0, true), (4, false), (1, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1044 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, false), (0, true), (4, false), (1, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part1045 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, false), (0, true), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part1046 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, true), (0, false), (5, false), (2, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1047 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, true), (0, false), (5, false), (2, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1048 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, true), (0, false), (5, false), (2, false), (1, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1049 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, true), (0, false), (5, false), (2, false), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1050 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, true), (0, false), (5, false), (2, true)]) :=
  sound _ (.split 1 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1051 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, true), (0, false), (5, true), (2, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1052 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, true), (0, false), (5, true), (2, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1053 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, true), (0, false), (5, true), (2, false), (1, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1054 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, true), (0, false), (5, true), (2, false), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1055 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, true), (0, false), (5, true), (2, true)]) :=
  sound _ (.split 1 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1056 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, true), (0, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1057 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, true), (0, true), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf true (.firstMoment (1597/1024))) (by decide +kernel)

theorem part1058 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, true), (0, true), (4, false), (6, true), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.exclude 6)) (.split 6 (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (415/256)))) (.split 3 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))))) (by decide +kernel)

theorem part1059 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, false), (5, false), (2, true), (1, true), (0, true), (4, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 4 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part1060 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, true), (4, true)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1061 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1062 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1063 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, false), (1, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1064 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, false), (1, false), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1065 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, false), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1066 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, false), (1, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1067 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, false), (1, true), (2, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1068 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, false), (1, true), (2, false), (6, true), (6, true), (6, true), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.secondMoment (203/128)))) (by decide +kernel)

theorem part1069 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, false), (1, true), (2, false), (6, true), (6, true), (6, true), (1, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (279/128) (269/256) (479/256))) (.leaf true (.grouped (529/256) (301/256) (239/128)))) (by decide +kernel)

theorem part1070 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, false), (1, true), (2, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1071 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, false), (1, true), (2, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1072 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, false), (1, true), (2, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1073 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, false), (1, true), (2, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.secondMoment (51/32))))) (by decide +kernel)

theorem part1074 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, true), (1, false), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1075 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, true), (1, false), (5, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1076 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, true), (1, true), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1077 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, false), (4, true), (1, true), (5, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))))) (.leaf true (.secondMoment (3/2)))) (by decide +kernel)

theorem part1078 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, true), (1, false), (4, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1079 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, true), (1, false), (4, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1080 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, true), (1, false), (4, false), (1, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1081 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, true), (1, false), (4, false), (1, false), (6, true), (6, true), (6, true), (2, false)]) :=
  sound _ (.split 2 (.leaf true (.grouped (2/1) (603/512) (127/64))) (.leaf true (.grouped (33/16) (535/512) (127/64)))) (by decide +kernel)

theorem part1082 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, true), (1, false), (4, false), (1, false), (6, true), (6, true), (6, true), (2, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.grouped (513/256) (269/256) (507/256)))) (by decide +kernel)

theorem part1083 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, true), (1, false), (4, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1084 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, true), (1, false), (4, false), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1085 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, true), (1, false), (4, false), (1, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1086 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, true), (1, false), (4, false), (1, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.split 2 (.leaf true (.secondMoment (205/128))) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1087 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, true), (1, false), (4, true), (1, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1088 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, true), (1, false), (4, true), (1, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1089 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, true), (1, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1090 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, true), (1, true), (4, false), (6, true), (6, false)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (1601/1024))) (.leaf true (.secondMoment (205/128)))) (by decide +kernel)

theorem part1091 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, true), (1, true), (4, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (1639/1024))) (.leaf true (.secondMoment (105/64)))))) (by decide +kernel)

theorem part1092 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, true), (1, true), (4, false), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.firstMoment (3/2))) (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))))) (by decide +kernel)

theorem part1093 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, false), (2, true), (1, true), (4, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1094 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1095 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1096 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, false), (1, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1097 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, false), (1, false), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.split 4 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1098 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, false), (1, true), (2, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1099 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, false), (1, true), (2, false), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1100 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, false), (1, true), (2, false), (4, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1101 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, false), (1, true), (2, false), (4, false), (6, true), (6, true), (6, true), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.grouped (33/16) (77/64) (7/4)))) (by decide +kernel)

theorem part1102 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, false), (1, true), (2, false), (4, false), (6, true), (6, true), (6, true), (1, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (279/128) (539/512) (479/256))) (.leaf true (.grouped (529/256) (603/512) (239/128)))) (by decide +kernel)

theorem part1103 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, false), (1, true), (2, false), (4, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1104 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, false), (1, true), (2, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1105 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, false), (1, true), (2, true), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1106 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, false), (1, true), (2, true), (4, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1107 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, false), (1, true), (2, true), (4, false), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.secondMoment (407/256))))) (by decide +kernel)

theorem part1108 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, false), (1, true), (2, true), (4, true), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1109 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, false), (1, true), (2, true), (4, true), (5, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1110 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, true), (1, false), (1, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1111 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, true), (1, false), (1, false), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1112 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, true), (1, false), (1, false), (4, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1113 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, true), (1, false), (1, false), (4, false), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 2 (.leaf true (.grouped (35/16) (123/128) (239/128))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part1114 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, true), (1, false), (1, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2))))))) (by decide +kernel)

theorem part1115 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, true), (1, false), (1, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1116 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, true), (1, false), (1, true), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1117 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, true), (1, false), (1, true), (4, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1118 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, true), (1, false), (1, true), (4, false), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.split 2 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1119 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, true), (1, false), (1, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2))))))) (by decide +kernel)

theorem part1120 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, true), (1, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1121 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, true), (1, true), (4, false), (6, true), (6, false)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (799/512))) (.leaf true (.firstMoment (399/256)))) (by decide +kernel)

theorem part1122 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, true), (1, true), (4, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (1637/1024))) (.leaf true (.firstMoment (1635/1024)))))) (by decide +kernel)

theorem part1123 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, true), (1, true), (4, false), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.firstMoment (3/2))) (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))))) (by decide +kernel)

theorem part1124 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, false), (5, true), (2, true), (1, true), (4, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1125 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1126 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1127 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
