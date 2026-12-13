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

theorem part973 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, false), (4, false), (6, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part974 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, false), (4, false), (6, false), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part975 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, false), (4, false), (6, false), (1, true), (2, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part976 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, false), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part977 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, false), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, false), (0, false), (4, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (461/256)))) (by decide +kernel)

theorem part978 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, false), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, false), (0, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (461/256))) (by decide +kernel)

theorem part979 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, false), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, false), (0, false), (4, true), (6, true), (3, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (457/256)))) (by decide +kernel)

theorem part980 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, false), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, false), (0, false), (4, true), (6, true), (3, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (457/256))) (.leaf false (.secondMoment (57/32))))) (by decide +kernel)

theorem part981 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, false), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, false), (0, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (57/32))) (.leaf false (.secondMoment (455/256)))) (by decide +kernel)

theorem part982 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, false), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, false), (0, true), (4, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 3 (.leaf false (.secondMoment (457/256))) (.split 0 (.leaf false (.secondMoment (457/256))) (.leaf false (.secondMoment (57/32)))))) (by decide +kernel)

theorem part983 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, false), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, true)]) :=
  sound _ (.leaf false (.secondMoment (111/64))) (by decide +kernel)

theorem part984 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, false), (4, true), (3, false), (5, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part985 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, false), (4, true), (3, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part986 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, false), (4, true), (3, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part987 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, true), (4, false), (6, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part988 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, true), (4, false), (6, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part989 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, true), (4, false), (6, false), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part990 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, true), (4, false), (6, false), (1, true), (2, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part991 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, true), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part992 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, true), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (57/32))) (.leaf false (.secondMoment (455/256)))) (by decide +kernel)

theorem part993 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, true), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, false), (4, true)]) :=
  sound _ (.split 0 (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (455/256))) (.leaf false (.secondMoment (227/128))))) (.leaf false (.secondMoment (453/256)))) (by decide +kernel)

theorem part994 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, true), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, true)]) :=
  sound _ (.leaf false (.secondMoment (443/256))) (by decide +kernel)

theorem part995 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, true), (4, true), (3, false)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part996 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, true), (4, true), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part997 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part998 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part999 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, false), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1000 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, false), (1, true), (2, true), (2, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (515/256))) (by decide +kernel)

theorem part1001 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, false), (1, true), (2, true), (2, true), (6, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (501/256))) (.leaf false (.secondMoment (495/256))))) (by decide +kernel)

theorem part1002 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1777/1024))) (by decide +kernel)

theorem part1003 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, true), (5, false), (6, true), (4, false), (4, false)]) :=
  sound _ (.leaf false (.secondMoment (7/4))) (by decide +kernel)

theorem part1004 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, true), (5, false), (6, true), (4, false), (4, true)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (215/128))) (.leaf false (.firstMoment (211/128)))) (by decide +kernel)

theorem part1005 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, true), (5, false), (6, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (1657/1024))) (by decide +kernel)

theorem part1006 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, true), (5, true), (0, false), (5, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1743/1024))) (by decide +kernel)

theorem part1007 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, true), (5, true), (0, false), (5, false), (6, true), (5, false), (4, false)]) :=
  sound _ (.split 4 (.leaf false (.firstMoment (1685/1024))) (.split 0 (.leaf false (.firstMoment (1637/1024))) (.leaf false (.firstMoment (205/128))))) (by decide +kernel)

theorem part1008 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, true), (5, true), (0, false), (5, false), (6, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (1565/1024))) (by decide +kernel)

theorem part1009 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, true), (5, true), (0, false), (5, false), (6, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (413/256))) (.leaf false (.firstMoment (1655/1024)))) (by decide +kernel)

theorem part1010 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, true), (5, true), (0, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (13/8))) (.leaf false (.firstMoment (1667/1024)))) (by decide +kernel)

theorem part1011 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, true), (5, true), (0, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (875/512))) (by decide +kernel)

theorem part1012 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, true), (5, true), (0, true), (5, false), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (107/64))) (.split 0 (.leaf false (.firstMoment (1657/1024))) (.leaf false (.firstMoment (415/256))))) (by decide +kernel)

theorem part1013 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, false), (3, true), (5, true), (0, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (835/512))) (.leaf false (.firstMoment (1673/1024)))) (by decide +kernel)

theorem part1014 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, false), (3, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1015 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, false), (3, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1016 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, false), (3, false), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1017 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, false), (3, false), (1, true), (2, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1018 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, false), (3, false), (1, true), (2, true), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1019 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, false), (3, false), (1, true), (2, true), (2, true), (2, true), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (477/256))) (.split 0 (.split 4 (.leaf false (.secondMoment (467/256))) (.leaf false (.secondMoment (457/256)))) (.leaf false (.secondMoment (455/256))))) (by decide +kernel)

theorem part1020 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, false), (3, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (211/128))) (.leaf false (.firstMoment (391/256)))) (by decide +kernel)

theorem part1021 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, true), (3, false), (6, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1022 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, true), (3, false), (6, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1023 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, true), (3, false), (6, false), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1024 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, true), (3, false), (6, false), (1, true), (2, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1025 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, true), (3, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1026 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, true), (3, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true)]) :=
  sound _ (.split 0 (.split 5 (.leaf false (.firstMoment (1675/1024))) (.split 4 (.split 0 (.leaf false (.secondMoment (55/32))) (.leaf false (.firstMoment (1687/1024)))) (.leaf false (.secondMoment (215/128))))) (.leaf false (.secondMoment (447/256)))) (by decide +kernel)

theorem part1027 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, true), (3, false), (6, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1028 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, true), (3, false), (6, true), (5, true), (0, false), (4, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1029 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, true), (3, false), (6, true), (5, true), (0, false), (4, false), (5, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (407/256))) (.leaf false (.firstMoment (1539/1024)))) (by decide +kernel)

theorem part1030 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, true), (3, false), (6, true), (5, true), (0, false), (4, false), (5, true), (2, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1031 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, true), (3, false), (6, true), (5, true), (0, false), (4, false), (5, true), (2, true), (1, true)]) :=
  sound _ (.split 3 (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1032 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, true), (3, false), (6, true), (5, true), (0, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1033 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, true), (3, false), (6, true), (5, true), (0, true)]) :=
  sound _ (.split 4 (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1034 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, false), (6, true), (3, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (205/128))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1035 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, true), (3, false), (4, false), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1036 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, true), (3, false), (4, false), (5, true), (0, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1037 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, true), (3, false), (4, false), (5, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1038 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, true), (3, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1039 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, false), (4, true), (4, true), (3, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1040 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, true), (0, false), (6, false), (3, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1041 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, true), (0, false), (6, false), (3, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1042 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, true), (0, false), (6, false), (3, false), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1043 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, true), (0, false), (6, false), (3, false), (1, true), (2, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1044 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, true), (0, false), (6, false), (3, false), (1, true), (2, true), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1045 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, true), (0, false), (6, false), (3, false), (1, true), (2, true), (2, true), (2, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1046 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, true), (0, false), (6, false), (3, false), (1, true), (2, true), (2, true), (2, true), (1, true), (2, true)]) :=
  sound _ (.split 5 (.split 4 (.leaf false (.secondMoment (487/256))) (.split 6 (.leaf false (.secondMoment (483/256))) (.split 0 (.split 0 (.leaf false (.secondMoment (227/128))) (.leaf false (.secondMoment (453/256)))) (.leaf false (.secondMoment (453/256)))))) (.leaf false (.secondMoment (453/256)))) (by decide +kernel)

theorem part1047 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, true), (0, false), (6, false), (3, true), (4, false), (5, false), (4, false), (1, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (941/512) (707/512) (273/128))) (.leaf false (.grouped (939/512) (659/512) (527/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1048 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, true), (0, false), (6, false), (3, true), (4, false), (5, false), (4, false), (1, true)]) :=
  sound _ (.split 2 (.split 3 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (435/256))) (.leaf false (.firstMoment (837/512))))) (.split 2 (.split 3 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (223/128)))) (.leaf false (.secondMoment (119/64))))) (by decide +kernel)

theorem part1049 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, true), (0, false), (6, false), (3, true), (4, false), (5, false), (4, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (1593/1024))) (.split 0 (.leaf false (.firstMoment (389/256))) (.leaf false (.firstMoment (1557/1024))))) (by decide +kernel)

theorem part1050 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, true), (0, false), (6, false), (3, true), (4, false), (5, false), (4, true), (5, true)]) :=
  sound _ (.split 0 (.split 3 (.leaf false (.firstMoment (1593/1024))) (.leaf false (.firstMoment (393/256)))) (.leaf false (.secondMoment (103/64)))) (by decide +kernel)

theorem part1051 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, true), (0, false), (6, false), (3, true), (4, false), (5, true)]) :=
  sound _ (.split 5 (.split 0 (.split 3 (.leaf false (.secondMoment (425/256))) (.leaf false (.firstMoment (1609/1024)))) (.split 3 (.leaf false (.secondMoment (425/256))) (.leaf false (.firstMoment (403/256))))) (.leaf false (.secondMoment (425/256)))) (by decide +kernel)

theorem part1052 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, true), (0, false), (6, false), (3, true), (4, true), (5, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (775/512))) (.leaf false (.firstMoment (97/64)))) (by decide +kernel)

theorem part1053 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, true), (0, false), (6, false), (3, true), (4, true), (5, false), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1054 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, false), (6, true), (5, true), (0, false), (6, false), (3, true), (4, true), (5, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (203/128))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1055 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, true), (5, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1056 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, true), (4, true), (5, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1057 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (503/256))) (by decide +kernel)

theorem part1058 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (1773/1024))) (by decide +kernel)

theorem part1059 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (4, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (483/256))) (.split 0 (.leaf false (.secondMoment (119/64))) (.leaf false (.secondMoment (119/64))))) (by decide +kernel)

theorem part1060 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (4, true), (4, true), (3, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (127/64) (275/256) (267/128))) (.leaf false (.grouped (1031/512) (275/256) (1059/512)))) (.leaf false (.firstMoment (1963/1024)))) (by decide +kernel)

theorem part1061 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (4, true), (4, true), (3, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (1037/512) (283/256) (277/128))) (.leaf false (.grouped (989/512) (283/256) (275/128)))) (.leaf false (.firstMoment (115/64)))) (by decide +kernel)

theorem part1062 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, false), (2, false), (0, false), (5, false), (4, true)]) :=
  sound _ (.leaf true (.secondMoment (243/128))) (by decide +kernel)

theorem part1063 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, false), (2, false), (0, false), (5, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1747/1024))) (by decide +kernel)

theorem part1064 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, false), (2, false), (0, false), (5, true), (6, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (257/128) (269/256) (529/256))) (.leaf false (.secondMoment (117/64)))) (by decide +kernel)

theorem part1065 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, false), (2, false), (0, true), (5, false), (4, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (1777/1024))) (by decide +kernel)

theorem part1066 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, false), (2, false), (0, true), (5, false), (4, false), (4, true), (4, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (119/64))) (.leaf false (.secondMoment (235/128)))) (by decide +kernel)

theorem part1067 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, false), (2, false), (0, true), (5, false), (4, false), (4, true), (4, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (519/256) (283/256) (1077/512))) (.leaf false (.grouped (1013/512) (283/256) (1053/512)))) (.leaf false (.secondMoment (507/256)))) (by decide +kernel)

theorem part1068 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, false), (2, false), (0, true), (5, false), (4, true)]) :=
  sound _ (.leaf false (.grouped (1023/512) (563/512) (529/256))) (by decide +kernel)

theorem part1069 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, false), (2, false), (0, true), (5, true), (6, false)]) :=
  sound _ (.leaf false (.firstMoment (1749/1024))) (by decide +kernel)

theorem part1070 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, false), (2, false), (0, true), (5, true), (6, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (505/256) (285/256) (1043/512))) (.leaf false (.secondMoment (233/128)))) (by decide +kernel)

theorem part1071 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, false), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (489/256))) (by decide +kernel)

theorem part1072 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (3, false), (2, false), (4, false), (4, false)]) :=
  sound _ (.leaf false (.firstMoment (1673/1024))) (by decide +kernel)

theorem part1073 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (3, false), (2, false), (4, false), (4, true), (4, false), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (127/64))) (.leaf false (.secondMoment (499/256)))) (by decide +kernel)

theorem part1074 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (3, false), (2, false), (4, false), (4, true), (4, false), (6, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (995/512) (141/128) (1131/512))) (.leaf false (.grouped (993/512) (133/128) (271/128)))) (.leaf false (.firstMoment (1751/1024)))) (by decide +kernel)

theorem part1075 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (3, false), (2, false), (4, false), (4, true), (4, true), (4, false)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.exclude 5)) (.split 5 (.split 0 (.leaf false (.secondMoment (439/256))) (.leaf false (.firstMoment (393/256)))) (.split 0 (.leaf false (.grouped (989/512) (269/256) (1091/512))) (.leaf false (.grouped (955/512) (269/256) (269/128)))))) (.leaf false (.secondMoment (253/128)))) (by decide +kernel)

theorem part1076 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (3, false), (2, false), (4, false), (4, true), (4, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (777/512))) (.split 0 (.leaf false (.grouped (1041/512) (563/512) (279/128))) (.leaf false (.grouped (1007/512) (563/512) (1101/512))))) (by decide +kernel)

theorem part1077 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (3, false), (2, false), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (107/64)))) (by decide +kernel)

theorem part1078 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (3, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (887/512))) (by decide +kernel)

theorem part1079 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (3, true), (4, false), (2, false), (4, false)]) :=
  sound _ (.leaf false (.secondMoment (487/256))) (by decide +kernel)

theorem part1080 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (3, true), (4, false), (2, false), (4, true), (4, false), (3, false)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (495/256))) (.split 0 (.leaf false (.secondMoment (511/256))) (.leaf false (.secondMoment (503/256))))) (by decide +kernel)

theorem part1081 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (3, true), (4, false), (2, false), (4, true), (4, false), (3, true)]) :=
  sound _ (.split 6 (.leaf false (.secondMoment (261/128))) (.split 0 (.leaf false (.grouped (453/256) (269/256) (1129/512))) (.leaf false (.secondMoment (495/256))))) (by decide +kernel)

theorem part1082 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (3, true), (4, false), (2, false), (4, true), (4, true), (4, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1083 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (3, true), (4, false), (2, false), (4, true), (4, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1084 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (3, true), (4, false), (2, true)]) :=
  sound _ (.leaf false (.firstMoment (905/512))) (by decide +kernel)

theorem part1085 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, false), (6, true), (3, true), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1086 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, false)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (509/256))) (.leaf false (.secondMoment (533/256)))) (by decide +kernel)

theorem part1087 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (1, false), (4, false)]) :=
  sound _ (.leaf false (.secondMoment (121/64))) (by decide +kernel)

theorem part1088 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (1, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (2/1))) (by decide +kernel)

theorem part1089 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (1, false), (4, true), (6, true), (2, false), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (129/64)))) (by decide +kernel)

theorem part1090 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (1, false), (4, true), (6, true), (2, false), (6, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (1029/512) (33/32) (1073/512))) (.leaf false (.grouped (1037/512) (31/32) (267/128)))) (.leaf false (.grouped (1065/512) (33/32) (1091/512)))) (by decide +kernel)

theorem part1091 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (1, false), (4, true), (6, true), (2, true)]) :=
  sound _ (.leaf false (.secondMoment (517/256))) (by decide +kernel)

theorem part1092 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (1, true), (4, false)]) :=
  sound _ (.split 2 (.split 4 (.leaf false (.firstMoment (1797/1024))) (.split 6 (.leaf false (.secondMoment (505/256))) (.split 2 (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.grouped (971/512) (425/512) (1039/512))) (.leaf false (.grouped (987/512) (425/512) (515/256))))) (.leaf false (.secondMoment (247/128)))))) (.leaf false (.firstMoment (485/256)))) (by decide +kernel)

theorem part1093 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (1, true), (4, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (257/128))) (.leaf false (.secondMoment (2/1)))) (by decide +kernel)

theorem part1094 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (1, true), (4, true), (6, true), (2, false), (0, false), (1, false), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (259/128)))) (by decide +kernel)

theorem part1095 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (1, true), (4, true), (6, true), (2, false), (0, false), (1, false), (6, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (1029/512) (495/512) (269/128))) (.leaf false (.grouped (1037/512) (495/512) (67/32)))) (.leaf false (.grouped (1033/512) (461/512) (539/256)))) (by decide +kernel)

theorem part1096 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, true), (1, false), (0, false), (1, true), (6, true), (3, false), (2, false), (0, false), (5, false), (4, false), (1, true), (4, true), (6, true), (2, false), (0, false), (1, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (129/64)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
