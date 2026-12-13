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

theorem part1128 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, false), (6, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1129 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, false), (6, true), (6, true), (6, true), (6, true), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 4 (.split 2 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.grouped (255/128) (641/512) (443/256))))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part1130 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, false), (6, true), (6, true), (6, true), (6, true), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 2 (.leaf true (.grouped (1021/512) (667/512) (889/512))) (.split 4 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1131 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, false), (1, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1132 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, false), (1, false), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1133 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, false), (1, false), (4, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1134 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, false), (1, false), (4, false), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 2 (.leaf true (.grouped (533/256) (491/512) (949/512))) (.leaf true (.grouped (533/256) (113/128) (237/128))))) (by decide +kernel)

theorem part1135 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, false), (1, false), (4, true), (0, false)]) :=
  sound _ (.split 4 (.split 2 (.split 1 (.leaf true (.grouped (133/64) (539/512) (1007/512))) (.split 2 (.leaf true (.grouped (133/64) (589/512) (65/32))) (.leaf true (.grouped (133/64) (261/256) (63/32))))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1136 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, false), (1, false), (4, true), (0, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 2 (.leaf true (.grouped (1069/512) (481/512) (943/512))) (.leaf true (.firstMoment (3/2))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1137 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, false), (1, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1138 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, false), (1, true), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1139 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, false), (1, true), (4, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1140 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, false), (1, true), (4, false), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.split 2 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2))))))) (by decide +kernel)

theorem part1141 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, false), (1, true), (4, true), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1142 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, false), (1, true), (4, true), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2))))))) (by decide +kernel)

theorem part1143 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1144 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, true), (4, false), (6, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (827/512)))) (by decide +kernel)

theorem part1145 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, true), (4, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 6 (.leaf true (.secondMoment (427/256))) (.leaf true (.secondMoment (419/256)))))) (by decide +kernel)

theorem part1146 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, true), (4, false), (6, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.leaf true (.secondMoment (411/256))))) (by decide +kernel)

theorem part1147 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, true), (4, false), (6, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1148 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, false), (2, true), (1, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.firstMoment (3/2))) (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))))) (by decide +kernel)

theorem part1149 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1150 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1151 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, false), (1, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1152 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, false), (1, false), (6, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1153 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, false), (1, false), (6, true), (6, true), (6, true), (6, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part1154 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, false), (1, false), (6, true), (6, true), (6, true), (6, true), (2, true)]) :=
  sound _ (.split 1 (.leaf true (.grouped (1069/512) (595/512) (237/128))) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.secondMoment (51/32))) (.leaf true (.grouped (519/256) (621/512) (443/256)))))) (by decide +kernel)

theorem part1155 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, false), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1156 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, false), (1, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1157 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, false), (1, true), (2, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1158 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, false), (1, true), (2, false), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.grouped (1021/512) (167/128) (445/256))))) (by decide +kernel)

theorem part1159 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, false), (1, true), (2, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1160 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, false), (1, true), (2, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1161 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, false), (1, true), (2, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1162 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, false), (1, true), (2, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.split 4 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.secondMoment (407/256)))) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1163 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, true), (1, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1164 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, true), (1, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1165 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, true), (1, false), (1, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1166 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, true), (1, false), (1, false), (6, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1167 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, true), (1, false), (1, false), (6, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 2 (.leaf true (.grouped (1069/512) (139/128) (1011/512))) (.leaf true (.grouped (1069/512) (259/256) (947/512)))) (by decide +kernel)

theorem part1168 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, true), (1, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1169 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, true), (1, false), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1170 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, true), (1, false), (1, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1171 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, true), (1, false), (1, true), (6, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1172 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, true), (1, false), (1, true), (6, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 4 (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part1173 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, true), (1, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1174 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, true), (1, true), (4, false), (6, true), (6, false)]) :=
  sound _ (.split 0 (.leaf true (.secondMoment (205/128))) (.leaf true (.secondMoment (411/256)))) (by decide +kernel)

theorem part1175 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, true), (1, true), (4, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.secondMoment (421/256))) (.leaf true (.secondMoment (421/256)))))) (by decide +kernel)

theorem part1176 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, true), (1, true), (4, false), (6, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.secondMoment (101/64))) (.leaf true (.secondMoment (405/256))))) (by decide +kernel)

theorem part1177 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, true), (1, true), (4, false), (6, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1178 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, false), (0, true), (5, true), (2, true), (1, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.firstMoment (3/2))) (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))))) (by decide +kernel)

theorem part1179 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, false), (4, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.firstMoment (3/2))) (.split 0 (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.split 5 (.leaf false (.firstMoment (3/2))) (.split 2 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1180 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1181 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1182 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, false), (1, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1183 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, false), (1, false), (6, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1184 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, false), (1, false), (6, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.secondMoment (3/2)))) (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1185 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, false), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1186 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, false), (1, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1187 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, false), (1, true), (2, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1188 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, false), (1, true), (2, false), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 1 (.split 1 (.leaf true (.grouped (1069/512) (621/512) (509/256))) (.leaf true (.grouped (1069/512) (309/256) (1017/512)))) (.leaf true (.grouped (1069/512) (69/64) (953/512))))) (by decide +kernel)

theorem part1189 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, false), (1, true), (2, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1190 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, false), (1, true), (2, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1191 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, false), (1, true), (2, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1192 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, false), (1, true), (2, true), (6, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1193 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, false), (1, true), (2, true), (6, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 5 (.leaf false (.secondMoment (201/128))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1194 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, false), (2, false), (2, false), (1, false), (2, false), (4, false)]) :=
  sound _ (.leaf true (.grouped (533/256) (549/512) (251/128))) (by decide +kernel)

theorem part1195 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, false), (2, false), (2, false), (1, false), (2, false), (4, true)]) :=
  sound _ (.leaf false (.grouped (271/128) (279/256) (249/128))) (by decide +kernel)

theorem part1196 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, false), (2, false), (2, false), (1, false), (2, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (1065/512) (539/512) (1003/512))) (.leaf true (.grouped (535/256) (539/512) (125/64)))) (by decide +kernel)

theorem part1197 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, false), (2, false), (2, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1198 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, false), (2, false), (2, false), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1199 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, false), (2, false), (2, false), (1, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.grouped (1069/512) (139/128) (505/256)))) (by decide +kernel)

theorem part1200 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, false), (2, false), (2, true), (1, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (1065/512) (525/512) (501/256))) (.leaf true (.grouped (535/256) (525/512) (999/512)))) (by decide +kernel)

theorem part1201 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, false), (2, false), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1202 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, false), (2, false), (2, true), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1203 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, false), (2, false), (2, true), (1, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.grouped (1069/512) (67/64) (505/256)))) (by decide +kernel)

theorem part1204 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, false), (2, true), (1, false)]) :=
  sound _ (.split 2 (.leaf true (.grouped (1037/512) (269/256) (129/64))) (.leaf true (.grouped (1069/512) (487/512) (125/64)))) (by decide +kernel)

theorem part1205 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, false), (2, true), (1, true), (2, false), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (1079/512) (517/512) (1003/512)))))) (by decide +kernel)

theorem part1206 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, false), (2, true), (1, true), (2, false), (4, true)]) :=
  sound _ (.leaf true (.grouped (1069/512) (507/512) (1005/512))) (by decide +kernel)

theorem part1207 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, false), (2, true), (1, true), (2, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (1079/512) (249/256) (1003/512)))))) (.leaf true (.grouped (1069/512) (61/64) (1005/512)))) (by decide +kernel)

theorem part1208 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1209 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1210 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1211 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, true), (6, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1212 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, true), (6, true), (6, true), (6, true), (6, true), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 5 (.leaf false (.secondMoment (403/256))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1213 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, false), (1, true), (6, true), (6, true), (6, true), (6, true), (2, true)]) :=
  sound _ (.split 1 (.leaf true (.grouped (1069/512) (255/256) (1013/512))) (.split 4 (.split 2 (.leaf true (.grouped (533/256) (257/256) (1017/512))) (.leaf true (.secondMoment (227/128)))) (.leaf true (.secondMoment (413/256))))) (by decide +kernel)

theorem part1214 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1215 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, true), (6, true), (6, false)]) :=
  sound _ (.split 0 (.leaf true (.secondMoment (207/128))) (.leaf true (.secondMoment (415/256)))) (by decide +kernel)

theorem part1216 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.secondMoment (109/64))) (.leaf true (.secondMoment (437/256))))))) (by decide +kernel)

theorem part1217 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, true), (6, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.secondMoment (413/256))) (.leaf true (.secondMoment (207/128)))))) (by decide +kernel)

theorem part1218 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, false), (0, true), (2, true), (1, true), (6, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part1219 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, true), (5, true), (4, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.firstMoment (3/2))) (.split 0 (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 5 (.split 2 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1220 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, false), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1221 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, false), (5, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1222 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, false), (5, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1223 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, false), (5, false), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (1053/512) (359/256) (951/512))) (.split 0 (.leaf true (.grouped (1033/512) (45/32) (481/256))) (.leaf true (.grouped (999/512) (23/16) (477/256))))) (by decide +kernel)

theorem part1224 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1225 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, false), (1, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part1226 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, false), (1, true), (2, false), (0, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1227 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, false), (1, true), (2, false), (0, false), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.grouped (495/256) (325/256) (1031/512))) (.leaf true (.grouped (249/128) (325/256) (257/128))))) (by decide +kernel)

theorem part1228 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, false), (1, true), (2, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1229 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, false), (1, true), (2, false), (0, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1230 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, false), (1, true), (2, false), (0, true), (6, true), (6, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (985/512) (333/256) (1025/512))) (.leaf true (.grouped (983/512) (337/256) (511/256)))) (by decide +kernel)

theorem part1231 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, true), (0, false), (1, false), (2, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (3/2))) (.split 4 (.leaf true (.firstMoment (3/2))) (.split 4 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
