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

theorem part152 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, true), (4, false), (4, true), (5, false), (1, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (1619/1024))) (by decide +kernel)

theorem part153 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, true), (4, false), (4, true), (5, false), (1, true), (3, false), (4, true)]) :=
  sound _ (.leaf false (.grouped (261/128) (687/512) (983/512))) (by decide +kernel)

theorem part154 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, true), (4, false), (4, true), (5, false), (1, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.secondMoment (429/256))) (by decide +kernel)

theorem part155 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, true), (4, false), (4, true), (5, false), (1, true), (3, true), (4, true)]) :=
  sound _ (.leaf false (.grouped (985/512) (687/512) (515/256))) (by decide +kernel)

theorem part156 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, true), (4, false), (4, true), (5, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (13/8))) (.leaf false (.firstMoment (1567/1024)))) (by decide +kernel)

theorem part157 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, true), (4, false), (4, true), (5, true), (4, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (253/128) (363/256) (999/512))) (by decide +kernel)

theorem part158 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, true), (4, false), (4, true), (5, true), (4, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (261/128) (169/128) (1001/512))) (by decide +kernel)

theorem part159 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, false), (6, true), (1, true), (2, true), (0, true), (4, true)]) :=
  sound _ (.leaf false (.grouped (515/256) (365/256) (999/512))) (by decide +kernel)

theorem part160 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, false), (3, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part161 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, false), (3, true), (1, false)]) :=
  sound _ (.leaf false (.secondMoment (503/256))) (by decide +kernel)

theorem part162 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, false), (3, true), (1, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (125/64))) (.leaf false (.secondMoment (493/256))))) (by decide +kernel)

theorem part163 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, false), (2, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (867/512) (793/512) (253/128))) (.leaf false (.grouped (431/256) (793/512) (471/256)))) (by decide +kernel)

theorem part164 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, false), (2, false), (6, true), (0, false)]) :=
  sound _ (.leaf true (.grouped (853/512) (389/256) (1015/512))) (by decide +kernel)

theorem part165 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, false), (2, false), (6, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (57/32) (829/512) (1037/512))) (by decide +kernel)

theorem part166 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, false), (2, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (821/512) (379/256) (489/256))) (.leaf false (.secondMoment (7/4)))) (by decide +kernel)

theorem part167 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, false), (2, true), (4, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part168 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, false), (2, true), (4, true), (6, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (905/512) (97/64) (525/256))) (.leaf false (.grouped (899/512) (97/64) (253/128)))) (by decide +kernel)

theorem part169 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, false), (2, true), (4, true), (6, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (873/512) (797/512) (967/512))) (.leaf false (.grouped (899/512) (797/512) (481/256)))) (by decide +kernel)

theorem part170 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, false), (3, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part171 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, false), (3, true), (4, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.secondMoment (511/256))) (.leaf false (.secondMoment (499/256)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part172 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, false), (3, true), (4, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part173 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, true), (5, false), (4, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (431/256) (97/64) (999/512))) (.leaf false (.grouped (889/512) (89/64) (993/512)))) (by decide +kernel)

theorem part174 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, true), (5, false), (4, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (53/32) (97/64) (1067/512))) (.leaf false (.secondMoment (507/256)))) (by decide +kernel)

theorem part175 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, true), (5, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part176 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, true), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 4 (.split 3 (.leaf false (.grouped (913/512) (805/512) (987/512))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (113/64))))) (by decide +kernel)

theorem part177 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, true), (5, true), (0, false), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.grouped (211/128) (743/512) (975/512))) (.leaf false (.grouped (853/512) (187/128) (1005/512)))) (by decide +kernel)

theorem part178 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, true), (5, true), (0, false), (2, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (111/64) (777/512) (519/256))) (.leaf false (.grouped (451/256) (777/512) (485/256)))) (by decide +kernel)

theorem part179 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, true), (5, true), (0, false), (2, true), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (111/64) (733/512) (981/512))) (.leaf false (.grouped (115/64) (791/512) (1079/512)))) (by decide +kernel)

theorem part180 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, true), (5, true), (0, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (873/512) (793/512) (961/512))) (.leaf false (.grouped (443/256) (761/512) (959/512)))) (by decide +kernel)

theorem part181 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, true), (5, true), (0, true), (2, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (921/512) (777/512) (513/256))) (by decide +kernel)

theorem part182 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, false), (6, true), (5, true), (0, true), (2, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (211/128) (777/512) (973/512))) (.leaf false (.grouped (857/512) (713/512) (485/256)))) (by decide +kernel)

theorem part183 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, false), (3, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (111/64) (345/256) (133/64))) (.leaf false (.secondMoment (445/256)))) (by decide +kernel)

theorem part184 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, false), (3, false), (4, true), (5, false), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (443/256) (169/128) (263/128))) (.leaf false (.grouped (225/128) (169/128) (131/64))))) (by decide +kernel)

theorem part185 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, false), (3, false), (4, true), (5, false), (4, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (461/256) (353/256) (1023/512))) (.leaf false (.grouped (117/64) (353/256) (1019/512)))) (.leaf false (.secondMoment (423/256)))) (by decide +kernel)

theorem part186 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, false), (3, false), (4, true), (5, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part187 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, false), (3, false), (4, true), (5, true), (6, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (911/512) (363/256) (133/64))) (.leaf false (.grouped (911/512) (169/128) (65/32)))) (by decide +kernel)

theorem part188 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, false), (3, true), (4, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (905/512) (687/512) (1071/512))) (.leaf false (.grouped (855/512) (687/512) (1067/512)))) (.leaf false (.secondMoment (461/256)))) (by decide +kernel)

theorem part189 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, false), (3, true), (4, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part190 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, false), (3, true), (4, true), (4, false), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.grouped (933/512) (729/512) (273/128)))) (by decide +kernel)

theorem part191 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, false), (3, true), (4, true), (4, true), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part192 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, false), (3, true), (4, true), (4, true), (5, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part193 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (219/128))) (.split 0 (.leaf false (.grouped (229/128) (353/256) (1095/512))) (.leaf false (.secondMoment (29/16))))) (by decide +kernel)

theorem part194 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, true), (4, true), (3, false), (5, false), (4, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (779/512))) (.leaf false (.firstMoment (769/512)))) (by decide +kernel)

theorem part195 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, true), (4, true), (3, false), (5, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (53/32))) (.leaf false (.firstMoment (1565/1024)))) (by decide +kernel)

theorem part196 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, true), (4, true), (3, false), (5, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (937/512) (721/512) (271/128))) (.leaf false (.grouped (893/512) (697/512) (33/16)))) (by decide +kernel)

theorem part197 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, true), (4, true), (3, false), (5, true), (4, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (949/512) (689/512) (1023/512))) (.leaf false (.grouped (961/512) (689/512) (1019/512)))) (by decide +kernel)

theorem part198 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, true), (4, true), (3, false), (5, true), (4, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (955/512) (11/8) (255/128))) (by decide +kernel)

theorem part199 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, true), (4, true), (3, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part200 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, true), (4, true), (3, true), (4, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (889/512) (739/512) (269/128))) (.leaf false (.grouped (443/256) (723/512) (65/32)))) (by decide +kernel)

theorem part201 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, true), (4, true), (3, true), (4, true), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part202 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, false), (6, true), (1, true), (2, true), (0, true), (4, true), (3, true), (4, true), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (223/128) (331/256) (241/128))) (.leaf false (.grouped (237/128) (183/128) (1075/512)))) (by decide +kernel)

theorem part203 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, false), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part204 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1719/1024))) (by decide +kernel)

theorem part205 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, true), (6, true), (1, false), (3, false)]) :=
  sound _ (.leaf false (.firstMoment (1619/1024))) (by decide +kernel)

theorem part206 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, true), (6, true), (1, false), (3, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (901/512) (729/512) (133/64))) (.leaf false (.grouped (55/32) (697/512) (63/32)))) (.leaf false (.firstMoment (1597/1024)))) (by decide +kernel)

theorem part207 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, true), (6, true), (1, true), (3, false)]) :=
  sound _ (.split 2 (.split 3 (.leaf false (.secondMoment (109/64))) (.split 0 (.leaf false (.secondMoment (441/256))) (.leaf false (.firstMoment (1669/1024))))) (.leaf false (.firstMoment (203/128)))) (by decide +kernel)

theorem part208 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, true), (6, true), (1, true), (3, true), (4, false), (2, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (801/512))) (by decide +kernel)

theorem part209 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, true), (6, true), (1, true), (3, true), (4, false), (2, false), (4, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (407/256))) (.split 1 (.leaf false (.firstMoment (1627/1024))) (.leaf false (.secondMoment (465/256))))) (by decide +kernel)

theorem part210 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, true), (6, true), (1, true), (3, true), (4, false), (2, false), (4, true), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 3 (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.split 4 (.split 0 (.leaf false (.secondMoment (443/256))) (.leaf false (.firstMoment (1553/1024)))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part211 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, true), (6, true), (1, true), (3, true), (4, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (1603/1024))) (by decide +kernel)

theorem part212 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, false), (0, true), (2, true), (6, true), (1, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (437/256))) (.leaf false (.firstMoment (1567/1024)))) (by decide +kernel)

theorem part213 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part214 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part215 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part216 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, false), (2, true), (2, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part217 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, false), (2, true), (2, true), (1, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 5 (.leaf false (.secondMoment (31/16))) (.split 0 (.leaf false (.firstMoment (1847/1024))) (.leaf false (.secondMoment (475/256))))))) (by decide +kernel)

theorem part218 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part219 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part220 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part221 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, false), (2, true), (2, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (65/32))) (.leaf false (.secondMoment (515/256)))))) (by decide +kernel)

theorem part222 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (467/256))) (by decide +kernel)

theorem part223 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, true), (5, false), (6, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (109/64))) (.leaf false (.firstMoment (851/512)))) (by decide +kernel)

theorem part224 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, true), (5, false), (6, true), (5, true), (0, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (1659/1024))) (.leaf false (.secondMoment (425/256)))) (by decide +kernel)

theorem part225 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, true), (5, false), (6, true), (5, true), (0, false), (5, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (105/64))) (.leaf false (.firstMoment (421/256)))) (.leaf false (.firstMoment (831/512)))) (by decide +kernel)

theorem part226 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, true), (5, false), (6, true), (5, true), (0, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (833/512))) (.leaf false (.firstMoment (835/512)))) (by decide +kernel)

theorem part227 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, true), (5, false), (6, true), (5, true), (0, true), (5, true)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.secondMoment (427/256))) (.leaf false (.firstMoment (1691/1024)))) (.leaf false (.firstMoment (1669/1024)))) (by decide +kernel)

theorem part228 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, true), (5, true), (0, false), (5, false), (5, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (107/64))) (by decide +kernel)

theorem part229 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, true), (5, true), (0, false), (5, false), (5, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (823/512))) (.leaf false (.secondMoment (425/256)))) (by decide +kernel)

theorem part230 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, true), (5, true), (0, false), (5, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (1641/1024))) (.leaf false (.firstMoment (1645/1024)))) (by decide +kernel)

theorem part231 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, true), (5, true), (0, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (1657/1024))) (by decide +kernel)

theorem part232 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, true), (5, true), (0, true), (5, false), (0, false)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.secondMoment (107/64))) (.leaf false (.firstMoment (415/256)))) (.leaf false (.firstMoment (1649/1024)))) (by decide +kernel)

theorem part233 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, true), (5, true), (0, true), (5, false), (0, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.secondMoment (107/64))) (.leaf false (.firstMoment (1665/1024)))) (.leaf false (.secondMoment (425/256)))) (by decide +kernel)

theorem part234 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, false), (3, true), (3, true), (5, true), (0, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (1657/1024))) (.leaf false (.firstMoment (1661/1024)))) (by decide +kernel)

theorem part235 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part236 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part237 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (57/32) (359/256) (251/128))) (.leaf false (.grouped (471/256) (359/256) (249/128)))) (by decide +kernel)

theorem part238 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (57/32) (723/512) (535/256))) (.leaf false (.grouped (471/256) (723/512) (249/128)))) (by decide +kernel)

theorem part239 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, true), (0, false), (2, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (981/512) (379/256) (133/64))) (.split 0 (.leaf false (.grouped (117/64) (379/256) (543/256))) (.leaf false (.grouped (111/64) (379/256) (1081/512))))) (by decide +kernel)

theorem part240 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, true), (0, false), (2, true), (0, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (125/64) (93/64) (1079/512))) (.split 0 (.leaf false (.grouped (249/128) (355/256) (271/128))) (.leaf false (.grouped (251/128) (339/256) (1081/512))))) (by decide +kernel)

theorem part241 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, true), (0, false), (2, true), (0, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (989/512) (363/256) (1065/512))) (.split 0 (.leaf false (.grouped (249/128) (371/256) (1089/512))) (.leaf false (.grouped (987/512) (363/256) (543/256))))) (by decide +kernel)

theorem part242 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, true), (0, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (483/256) (379/256) (533/256))) (.leaf false (.grouped (949/512) (379/256) (531/256)))) (by decide +kernel)

theorem part243 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, true), (0, true), (2, true), (0, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (483/256) (89/64) (267/128))) (.leaf false (.grouped (495/256) (347/256) (1053/512)))) (by decide +kernel)

theorem part244 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, true), (0, true), (2, true), (0, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (987/512) (347/256) (527/256))) (by decide +kernel)

theorem part245 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, true), (0, true), (2, true), (0, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (949/512) (363/256) (1075/512))) (by decide +kernel)

theorem part246 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part247 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, true), (2, false), (6, true), (0, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (61/32) (661/512) (537/256))) (by decide +kernel)

theorem part248 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, true), (2, false), (6, true), (0, false), (1, true), (3, false), (0, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (495/256) (169/128) (1073/512))) (.leaf false (.grouped (503/256) (19/16) (1075/512)))) (by decide +kernel)

theorem part249 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, true), (2, false), (6, true), (0, false), (1, true), (3, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1001/512) (657/512) (535/256))) (.leaf false (.grouped (993/512) (657/512) (1067/512)))) (by decide +kernel)

theorem part250 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, true), (2, false), (6, true), (0, false), (1, true), (3, true), (0, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (123/64) (169/128) (549/256))) (.leaf false (.grouped (125/64) (19/16) (551/256)))) (by decide +kernel)

theorem part251 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, true), (2, false), (6, true), (0, false), (1, true), (3, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (249/128) (673/512) (1095/512))) (.leaf false (.grouped (987/512) (657/512) (273/128)))) (by decide +kernel)

theorem part252 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, true), (2, false), (6, true), (0, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (471/256) (597/512) (999/512))) (by decide +kernel)

theorem part253 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, true), (2, false), (6, true), (0, true), (1, true), (0, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (251/128) (673/512) (265/128))) (.split 0 (.leaf false (.grouped (995/512) (625/512) (1089/512))) (.leaf false (.grouped (485/256) (625/512) (543/256))))) (by decide +kernel)

theorem part254 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, true), (2, false), (6, true), (0, true), (1, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1001/512) (673/512) (267/128))) (.leaf false (.grouped (985/512) (657/512) (1065/512)))) (by decide +kernel)

theorem part255 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, true), (2, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (61/32) (257/256) (1011/512))) (.leaf false (.grouped (503/256) (257/256) (997/512)))) (by decide +kernel)

theorem part256 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, true), (2, true), (1, true), (0, false), (3, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part257 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, true), (2, true), (1, true), (0, false), (3, false), (6, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (503/256) (143/128) (539/256))) (.leaf false (.grouped (957/512) (143/128) (535/256)))) (.leaf false (.grouped (1061/512) (73/64) (1073/512)))) (by decide +kernel)

theorem part258 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, true), (2, true), (1, true), (0, false), (3, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (131/64) (585/512) (277/128))) (.leaf false (.grouped (127/64) (553/512) (275/128))))) (by decide +kernel)

theorem part259 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, true), (2, true), (1, true), (0, true), (3, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (251/128) (585/512) (531/256))) (.leaf false (.grouped (987/512) (553/512) (1055/512))))) (by decide +kernel)

theorem part260 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, false), (6, true), (2, true), (2, true), (1, true), (0, true), (3, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (967/512) (553/512) (1093/512))) (.leaf false (.grouped (981/512) (553/512) (543/256))))) (by decide +kernel)

theorem part261 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part262 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part263 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part264 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, false), (6, true), (6, true), (6, true), (2, false), (3, false), (0, false), (1, false), (0, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (117/64) (47/32) (255/128))) (by decide +kernel)

theorem part265 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, false), (6, true), (6, true), (6, true), (2, false), (3, false), (0, false), (1, false), (0, false), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (59/32) (755/512) (67/32))) (.split 5 (.split 6 (.leaf false (.exclude 5)) (.leaf false (.grouped (121/64) (399/256) (1027/512)))) (.leaf false (.grouped (15/8) (391/256) (1011/512))))) (by decide +kernel)

theorem part266 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, false), (6, true), (6, true), (6, true), (2, false), (3, false), (0, false), (1, false), (0, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (957/512) (705/512) (251/128))) (.split 5 (.split 0 (.leaf false (.grouped (969/512) (765/512) (1039/512))) (.leaf false (.grouped (945/512) (749/512) (251/128)))) (.leaf false (.grouped (957/512) (385/256) (503/256))))) (by decide +kernel)

theorem part267 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, false), (6, true), (6, true), (6, true), (2, false), (3, false), (0, false), (1, true), (4, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (59/32) (697/512) (1017/512))) (.split 0 (.split 5 (.split 0 (.leaf false (.grouped (241/128) (189/128) (2/1))) (.leaf false (.grouped (235/128) (181/128) (511/256)))) (.leaf false (.grouped (121/64) (761/512) (511/256)))) (.split 0 (.leaf false (.grouped (237/128) (727/512) (1019/512))) (.leaf false (.grouped (955/512) (663/512) (127/64)))))) (by decide +kernel)

theorem part268 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, false), (6, true), (6, true), (6, true), (2, false), (3, false), (0, false), (1, true), (4, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part269 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, false), (6, true), (6, true), (6, true), (2, false), (3, false), (0, false), (1, true), (4, true), (5, false), (6, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (119/64) (397/256) (63/32))) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.split 1 (.split 4 (.leaf false (.grouped (957/512) (191/128) (509/256))) (.split 1 (.leaf false (.grouped (963/512) (781/512) (257/128))) (.leaf false (.grouped (963/512) (779/512) (257/128))))) (.split 4 (.leaf false (.grouped (957/512) (381/256) (1019/512))) (.leaf false (.grouped (963/512) (381/256) (1013/512))))) (.split 4 (.leaf false (.grouped (239/128) (763/512) (253/128))) (.split 0 (.leaf false (.grouped (959/512) (779/512) (63/32))) (.leaf false (.grouped (935/512) (731/512) (1005/512)))))))) (by decide +kernel)

theorem part270 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, false), (6, true), (6, true), (6, true), (2, false), (3, false), (0, false), (1, true), (4, true), (5, true)]) :=
  sound _ (.split 0 (.split 5 (.split 2 (.leaf false (.secondMoment (121/64))) (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (235/128) (191/128) (983/512))) (.leaf false (.grouped (237/128) (183/128) (253/128)))))) (.leaf false (.grouped (59/32) (779/512) (979/512)))) (.split 2 (.leaf false (.secondMoment (483/256))) (.split 5 (.split 0 (.leaf false (.grouped (237/128) (783/512) (31/16))) (.split 0 (.leaf false (.grouped (481/256) (759/512) (503/256))) (.leaf false (.grouped (965/512) (727/512) (1005/512))))) (.leaf false (.grouped (15/8) (381/256) (503/256)))))) (by decide +kernel)

theorem part271 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, false), (6, true), (6, true), (6, true), (2, false), (3, false), (0, true), (1, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (123/64) (49/32) (1033/512))) (.leaf false (.grouped (121/64) (45/32) (1047/512)))) (.leaf false (.grouped (987/512) (47/32) (513/256)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
