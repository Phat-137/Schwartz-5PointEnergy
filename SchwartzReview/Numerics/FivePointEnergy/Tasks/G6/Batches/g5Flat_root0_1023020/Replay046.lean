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

theorem part1958 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, false), (4, false), (6, true), (4, false), (2, false), (1, true), (5, false), (2, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1959 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, false), (4, false), (6, true), (4, false), (2, false), (1, true), (5, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1960 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, false), (4, false), (6, true), (4, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1961 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, false), (4, false), (6, true), (4, true), (1, true), (5, false), (6, false), (2, false), (2, false), (2, false), (3, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1962 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, false), (4, false), (6, true), (4, true), (1, true), (5, false), (6, false), (2, false), (2, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1963 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, false), (4, false), (6, true), (4, true), (1, true), (5, false), (6, false), (2, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1964 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, false), (4, false), (6, true), (4, true), (1, true), (5, false), (6, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1965 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, false), (4, false), (6, true), (4, true), (1, true), (5, false), (6, true), (2, false), (2, false), (2, false), (3, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part1966 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, false), (4, false), (6, true), (4, true), (1, true), (5, false), (6, true), (2, false), (2, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1967 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, false), (4, false), (6, true), (4, true), (1, true), (5, false), (6, true), (2, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1968 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, false), (4, false), (6, true), (4, true), (1, true), (5, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1969 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, true), (6, false), (6, false), (4, true)]) :=
  sound _ (.split 5 (.split 5 (.split 5 (.split 5 (.leaf true (.secondMoment (219/128))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1970 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, true), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1971 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, false), (2, true), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1972 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, true), (6, false), (6, false), (4, false)]) :=
  sound _ (.split 6 (.split 5 (.split 2 (.split 5 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf true (.firstMoment (1907/1024))) (.split 5 (.split 4 (.split 0 (.leaf false (.secondMoment (247/128))) (.split 3 (.leaf false (.secondMoment (243/128))) (.leaf false (.secondMoment (491/256))))) (.split 3 (.leaf true (.secondMoment (473/256))) (.split 0 (.leaf false (.secondMoment (15/8))) (.leaf false (.secondMoment (477/256)))))) (.leaf false (.exclude 5))))) (.leaf false (.exclude 5))) (.leaf false (.secondMoment (125/64)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1973 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, true), (6, false), (6, false), (4, true)]) :=
  sound _ (.split 5 (.split 5 (.leaf true (.secondMoment (231/128))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1974 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, true), (6, false), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1975 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, false), (1, true), (2, true), (6, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1976 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, true), (2, false), (5, false), (1, false), (1, false)]) :=
  sound _ (.split 0 (.leaf true (.grouped (1047/512) (555/512) (535/256))) (.split 2 (.leaf true (.grouped (1045/512) (541/512) (263/128))) (.leaf true (.grouped (1045/512) (505/512) (1049/512))))) (by decide +kernel)

theorem part1977 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, true), (2, false), (5, false), (1, false), (1, true)]) :=
  sound _ (.split 2 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf true (.firstMoment (3/2))) (.split 0 (.split 6 (.split 1 (.leaf true (.grouped (1047/512) (445/512) (63/32))) (.leaf true (.grouped (1047/512) (439/512) (63/32)))) (.leaf true (.grouped (1047/512) (273/256) (1009/512)))) (.split 4 (.split 5 (.split 1 (.leaf false (.grouped (511/256) (279/256) (1027/512))) (.split 6 (.split 0 (.leaf false (.grouped (531/256) (109/128) (125/64))) (.leaf false (.grouped (537/256) (109/128) (993/512)))) (.leaf false (.grouped (503/256) (135/128) (997/512))))) (.leaf false (.grouped (503/256) (529/512) (249/128)))) (.split 6 (.split 0 (.leaf true (.grouped (267/128) (221/256) (249/128))) (.split 0 (.leaf true (.grouped (1077/512) (221/256) (495/256))) (.leaf true (.grouped (271/128) (221/256) (493/256))))) (.leaf true (.grouped (507/256) (289/256) (497/256)))))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1978 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, true), (2, false), (5, false), (1, true), (6, false), (2, false), (4, false), (0, false)]) :=
  sound _ (.split 2 (.split 5 (.split 0 (.leaf true (.grouped (251/128) (501/512) (951/512))) (.split 6 (.leaf false (.secondMoment (113/64))) (.leaf false (.grouped (1019/512) (559/512) (479/256))))) (.leaf false (.secondMoment (221/128)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1979 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, true), (2, false), (5, false), (1, true), (6, false), (2, false), (4, false), (0, true)]) :=
  sound _ (.split 2 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf true (.firstMoment (791/512))) (.split 6 (.split 5 (.split 4 (.split 5 (.split 0 (.leaf false (.secondMoment (453/256))) (.split 0 (.leaf false (.secondMoment (225/128))) (.leaf false (.secondMoment (449/256))))) (.leaf false (.secondMoment (449/256)))) (.split 3 (.leaf true (.secondMoment (445/256))) (.split 0 (.leaf false (.secondMoment (225/128))) (.split 0 (.leaf false (.secondMoment (7/4))) (.leaf false (.secondMoment (447/256))))))) (.leaf false (.secondMoment (221/128)))) (.split 5 (.split 4 (.split 3 (.split 0 (.leaf false (.secondMoment (225/128))) (.leaf false (.secondMoment (7/4)))) (.split 0 (.leaf false (.grouped (1053/512) (511/512) (941/512))) (.split 0 (.leaf false (.secondMoment (453/256))) (.leaf false (.secondMoment (113/64)))))) (.split 0 (.split 0 (.leaf false (.grouped (1061/512) (511/512) (937/512))) (.leaf true (.grouped (1001/512) (511/512) (467/256)))) (.split 3 (.leaf false (.secondMoment (223/128))) (.split 0 (.leaf false (.grouped (501/256) (511/512) (935/512))) (.leaf false (.grouped (503/256) (511/512) (233/128))))))) (.leaf false (.secondMoment (223/128))))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1980 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, true), (2, false), (5, false), (1, true), (6, false), (2, false), (4, true)]) :=
  sound _ (.split 5 (.split 2 (.split 0 (.leaf true (.firstMoment (13/8))) (.split 4 (.split 4 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.firstMoment (1639/1024))) (.split 6 (.split 0 (.leaf false (.secondMoment (441/256))) (.leaf false (.secondMoment (439/256)))) (.split 0 (.leaf false (.secondMoment (443/256))) (.leaf false (.grouped (507/256) (511/512) (929/512)))))))) (.leaf true (.firstMoment (1587/1024)))) (.leaf false (.exclude 6)))) (.leaf false (.exclude 5))) (.leaf true (.secondMoment (425/256)))) (by decide +kernel)

theorem part1981 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, true), (2, false), (5, false), (1, true), (6, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1982 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, true), (2, false), (5, false), (1, true), (6, true), (4, false), (2, false), (0, false)]) :=
  sound _ (.split 2 (.split 5 (.split 0 (.leaf true (.grouped (259/128) (541/512) (119/64))) (.split 6 (.leaf false (.grouped (1019/512) (531/512) (943/512))) (.leaf false (.grouped (1051/512) (69/64) (943/512))))) (.leaf false (.grouped (1047/512) (547/512) (1007/512)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1983 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, true), (2, false), (5, false), (1, true), (6, true), (4, false), (2, false), (0, true), (4, false), (5, false)]) :=
  sound _ (.split 2 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.grouped (135/64) (477/512) (31/16))) (.split 0 (.split 6 (.split 0 (.leaf false (.grouped (1053/512) (531/512) (941/512))) (.leaf false (.grouped (1059/512) (531/512) (469/256)))) (.leaf false (.grouped (961/512) (73/64) (939/512)))) (.split 3 (.leaf false (.grouped (241/128) (589/512) (945/512))) (.split 6 (.leaf false (.grouped (997/512) (531/512) (937/512))) (.leaf false (.grouped (997/512) (69/64) (469/256)))))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1984 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, true), (2, false), (5, false), (1, true), (6, true), (4, false), (2, false), (0, true), (4, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (435/256))) (.leaf false (.grouped (251/128) (537/512) (465/256)))) (by decide +kernel)

theorem part1985 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, true), (2, false), (5, false), (1, true), (6, true), (4, false), (2, false), (0, true), (4, true)]) :=
  sound _ (.split 2 (.split 5 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 0 (.split 6 (.split 0 (.leaf false (.grouped (1061/512) (531/512) (939/512))) (.leaf false (.grouped (501/256) (531/512) (935/512)))) (.leaf false (.grouped (121/64) (73/64) (485/256)))) (.split 3 (.leaf true (.grouped (509/256) (589/512) (15/8))) (.split 6 (.leaf false (.grouped (243/128) (563/512) (967/512))) (.leaf false (.grouped (251/128) (69/64) (117/64)))))))) (.leaf false (.grouped (63/32) (547/512) (465/256)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1986 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, true), (2, false), (5, false), (1, true), (6, true), (4, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1987 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, true), (2, false), (5, false), (1, true), (6, true), (4, true)]) :=
  sound _ (.split 2 (.split 2 (.split 5 (.split 4 (.split 4 (.split 0 (.leaf true (.firstMoment (1671/1024))) (.split 0 (.leaf true (.grouped (251/128) (541/512) (939/512))) (.split 0 (.leaf true (.grouped (1011/512) (541/512) (467/256))) (.leaf true (.grouped (985/512) (573/512) (931/512)))))) (.leaf true (.firstMoment (397/256)))) (.leaf false (.exclude 6))) (.leaf true (.grouped (507/256) (547/512) (931/512)))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1988 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, true), (2, false), (5, true), (1, false)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 1 (.leaf false (.grouped (17/8) (59/64) (245/128))) (.leaf true (.grouped (981/512) (69/64) (247/128))))) (by decide +kernel)

theorem part1989 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, true), (2, false), (5, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (415/256))) (.split 4 (.leaf false (.secondMoment (207/128))) (.leaf false (.secondMoment (407/256))))) (by decide +kernel)

theorem part1990 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, false), (5, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1991 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, false), (2, false), (4, false), (1, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1031/512) (651/512) (545/256))) (.leaf false (.grouped (1043/512) (651/512) (1099/512)))) (by decide +kernel)

theorem part1992 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, false), (2, false), (4, false), (1, false), (0, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (511/256) (661/512) (1079/512))) (.leaf false (.grouped (527/256) (633/512) (1085/512)))) (by decide +kernel)

theorem part1993 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, false), (2, false), (4, false), (1, true), (4, false), (0, false), (5, false)]) :=
  sound _ (.split 2 (.split 1 (.leaf false (.grouped (505/256) (75/64) (537/256))) (.split 2 (.split 0 (.leaf false (.grouped (517/256) (635/512) (1081/512))) (.leaf false (.grouped (515/256) (635/512) (537/256)))) (.leaf false (.exclude 5)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1994 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, false), (2, false), (4, false), (1, true), (4, false), (0, false), (5, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (489/256) (305/256) (1013/512))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1995 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, false), (2, false), (4, false), (1, true), (4, false), (0, true), (2, false), (5, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (1033/512) (79/64) (1061/512))) (.split 2 (.split 0 (.leaf false (.grouped (1041/512) (651/512) (267/128))) (.leaf false (.grouped (259/128) (651/512) (531/256)))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part1996 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, false), (2, false), (4, false), (1, true), (4, false), (0, true), (2, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (1033/512) (321/256) (1065/512))) (by decide +kernel)

theorem part1997 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, false), (2, false), (4, false), (1, true), (4, false), (0, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part1998 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, false), (2, false), (4, false), (1, true), (4, true), (5, false), (0, false)]) :=
  sound _ (.split 2 (.split 1 (.leaf false (.grouped (1041/512) (41/32) (67/32))) (.split 2 (.split 0 (.leaf false (.grouped (1041/512) (635/512) (1079/512))) (.leaf false (.grouped (1037/512) (651/512) (1073/512)))) (.leaf false (.exclude 5)))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part1999 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, false), (2, false), (4, false), (1, true), (4, true), (5, false), (0, true), (2, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (33/16) (41/32) (1091/512))) (.split 2 (.split 0 (.leaf false (.grouped (65/32) (659/512) (533/256))) (.leaf false (.grouped (257/128) (659/512) (265/128)))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part2000 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, false), (2, false), (4, false), (1, true), (4, true), (5, false), (0, true), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2001 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, false), (2, false), (4, false), (1, true), (4, true), (5, true)]) :=
  sound _ (.split 2 (.split 0 (.leaf true (.grouped (985/512) (329/256) (1027/512))) (.split 0 (.leaf false (.grouped (125/64) (305/256) (251/128))) (.leaf false (.grouped (253/128) (305/256) (531/256))))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2002 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, false), (2, false), (4, true), (5, false), (5, false)]) :=
  sound _ (.split 1 (.leaf true (.grouped (523/256) (639/512) (17/8))) (.split 2 (.split 6 (.split 1 (.leaf true (.grouped (507/256) (289/256) (529/256))) (.split 2 (.leaf true (.grouped (523/256) (613/512) (265/128))) (.leaf false (.exclude 5)))) (.leaf true (.grouped (523/256) (615/512) (531/256)))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part2003 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, false), (2, false), (4, true), (5, false), (5, true)]) :=
  sound _ (.split 1 (.leaf true (.grouped (523/256) (627/512) (529/256))) (.split 2 (.split 6 (.split 2 (.split 0 (.leaf true (.grouped (1055/512) (131/128) (1013/512))) (.leaf true (.grouped (523/256) (147/128) (1061/512)))) (.leaf true (.grouped (531/256) (601/512) (531/256)))) (.leaf true (.grouped (523/256) (309/256) (133/64)))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part2004 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, false), (2, false), (4, true), (5, true)]) :=
  sound _ (.split 1 (.leaf true (.grouped (507/256) (607/512) (265/128))) (.split 2 (.split 0 (.leaf true (.grouped (1055/512) (273/256) (253/128))) (.leaf true (.grouped (515/256) (329/256) (515/256)))) (.leaf false (.exclude 5)))) (by decide +kernel)

theorem part2005 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2006 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, false), (4, false), (4, false), (2, false), (1, true), (5, false), (2, false), (2, false), (3, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part2007 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, false), (4, false), (4, false), (2, false), (1, true), (5, false), (2, false), (2, false), (3, true), (6, false), (0, false), (3, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part2008 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, false), (4, false), (4, false), (2, false), (1, true), (5, false), (2, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2009 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, false), (4, false), (4, false), (2, false), (1, true), (5, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2010 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, false), (4, false), (4, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2011 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, false), (4, false), (4, true), (1, true), (6, false), (5, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2012 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, false), (4, false), (4, true), (1, true), (6, true), (5, false), (2, false)]) :=
  sound _ (.split 2 (.split 2 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 0 (.split 3 (.leaf false (.exclude 6)) (.split 4 (.split 1 (.split 0 (.split 1 (.leaf true (.grouped (515/256) (337/256) (1053/512))) (.split 1 (.leaf true (.grouped (519/256) (665/512) (1053/512))) (.leaf true (.grouped (519/256) (665/512) (1053/512))))) (.split 6 (.split 4 (.split 3 (.leaf true (.grouped (1037/512) (655/512) (523/256))) (.split 1 (.leaf false (.grouped (1045/512) (5/4) (1049/512))) (.leaf false (.grouped (1045/512) (639/512) (525/256))))) (.leaf true (.grouped (129/64) (663/512) (131/64)))) (.split 0 (.leaf false (.grouped (507/256) (659/512) (1049/512))) (.leaf false (.grouped (255/128) (659/512) (1047/512)))))) (.split 4 (.split 3 (.leaf true (.grouped (1029/512) (21/16) (523/256))) (.split 6 (.split 1 (.split 0 (.leaf false (.grouped (1045/512) (331/256) (1061/512))) (.leaf false (.grouped (1045/512) (319/256) (525/256)))) (.leaf true (.grouped (521/256) (327/256) (1051/512)))) (.leaf true (.grouped (509/256) (337/256) (259/128))))) (.leaf true (.grouped (1031/512) (83/64) (525/256))))) (.split 1 (.leaf true (.grouped (263/128) (617/512) (135/64))) (.leaf false (.grouped (1035/512) (81/64) (131/64)))))) (.split 3 (.split 4 (.split 3 (.leaf true (.grouped (247/128) (649/512) (999/512))) (.split 6 (.split 1 (.split 0 (.leaf false (.grouped (1021/512) (639/512) (519/256))) (.leaf false (.grouped (1013/512) (607/512) (501/256)))) (.leaf true (.grouped (513/256) (327/256) (259/128)))) (.leaf true (.grouped (493/256) (683/512) (251/128))))) (.leaf true (.grouped (541/256) (553/512) (501/256)))) (.split 4 (.split 1 (.split 1 (.split 0 (.split 3 (.leaf false (.grouped (499/256) (325/256) (521/256))) (.leaf false (.grouped (511/256) (325/256) (1045/512)))) (.leaf false (.grouped (1017/512) (325/256) (65/32)))) (.split 6 (.split 0 (.split 1 (.leaf false (.grouped (513/256) (655/512) (1043/512))) (.leaf false (.grouped (517/256) (663/512) (1051/512)))) (.leaf false (.grouped (1025/512) (655/512) (65/32)))) (.leaf false (.grouped (1021/512) (683/512) (521/256))))) (.split 2 (.split 1 (.split 4 (.split 3 (.leaf false (.grouped (2/1) (673/512) (1041/512))) (.split 0 (.leaf false (.grouped (1021/512) (649/512) (523/256))) (.leaf false (.grouped (249/128) (649/512) (1043/512))))) (.leaf false (.grouped (511/256) (665/512) (521/256)))) (.split 3 (.leaf false (.grouped (1017/512) (649/512) (65/32))) (.split 0 (.leaf false (.grouped (511/256) (649/512) (523/256))) (.leaf false (.grouped (997/512) (649/512) (521/256)))))) (.leaf false (.exclude 5)))) (.split 1 (.split 0 (.leaf false (.grouped (1007/512) (673/512) (513/256))) (.leaf false (.grouped (1007/512) (649/512) (1007/512)))) (.leaf false (.grouped (1003/512) (81/64) (1009/512))))))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)

theorem part2013 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, false), (4, false), (4, true), (1, true), (6, true), (5, false), (2, true)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part2014 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, true), (1, true), (2, true), (1, true), (0, false), (5, false), (6, false), (2, false), (6, true), (1, true), (2, false), (2, false), (5, false), (4, false), (4, true), (1, true), (6, true), (5, true)]) :=
  sound _ (.split 2 (.split 2 (.split 2 (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 0 (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.grouped (997/512) (169/128) (499/256))) (.split 5 (.split 4 (.split 6 (.split 0 (.leaf true (.grouped (503/256) (641/512) (989/512))) (.split 0 (.leaf false (.grouped (253/128) (641/512) (509/256))) (.leaf false (.grouped (127/64) (609/512) (127/64))))) (.leaf true (.grouped (995/512) (677/512) (987/512)))) (.leaf true (.grouped (255/128) (619/512) (953/512)))) (.leaf true (.grouped (499/256) (669/512) (123/64)))))) (.split 3 (.split 4 (.split 0 (.leaf false (.grouped (989/512) (167/128) (487/256))) (.leaf true (.grouped (1015/512) (167/128) (985/512)))) (.leaf true (.grouped (541/256) (139/128) (501/256)))) (.split 4 (.split 0 (.split 6 (.split 3 (.leaf false (.grouped (499/256) (643/512) (977/512))) (.split 0 (.leaf false (.grouped (255/128) (643/512) (491/256))) (.leaf false (.grouped (2/1) (643/512) (253/128))))) (.leaf false (.grouped (489/256) (339/256) (245/128)))) (.split 3 (.leaf false (.grouped (1005/512) (167/128) (495/256))) (.split 0 (.leaf false (.grouped (245/128) (167/128) (979/512))) (.leaf false (.grouped (999/512) (163/128) (1009/512)))))) (.split 1 (.split 0 (.leaf false (.grouped (999/512) (669/512) (1027/512))) (.leaf false (.grouped (1007/512) (653/512) (1007/512)))) (.leaf false (.grouped (1019/512) (667/512) (65/32))))))))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (.leaf false (.exclude 5))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
