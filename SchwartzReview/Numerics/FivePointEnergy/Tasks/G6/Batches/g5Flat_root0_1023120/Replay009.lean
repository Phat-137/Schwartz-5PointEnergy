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

theorem part799 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part800 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part801 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (491/256) (391/256) (521/256))) (by decide +kernel)

theorem part802 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (491/256) (723/512) (1039/512))) (by decide +kernel)

theorem part803 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part804 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, true), (2, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (485/256) (3/2) (33/16))) (.leaf false (.secondMoment (485/256)))) (by decide +kernel)

theorem part805 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, true), (2, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part806 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, true), (2, true), (6, true), (0, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (1007/512) (11/8) (523/256))) (by decide +kernel)

theorem part807 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, true), (2, true), (6, true), (0, false), (3, true)]) :=
  sound _ (.leaf false (.grouped (469/256) (11/8) (1067/512))) (by decide +kernel)

theorem part808 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, false), (6, true), (1, true), (2, true), (6, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (249/128) (11/8) (523/256))) (by decide +kernel)

theorem part809 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, true), (1, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (963/512) (19/16) (263/128))) (.leaf false (.grouped (977/512) (19/16) (523/256)))) (.leaf false (.grouped (249/128) (19/16) (1033/512)))) (by decide +kernel)

theorem part810 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, true), (1, true), (2, false), (0, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part811 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, true), (1, true), (2, false), (0, false), (6, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (995/512) (657/512) (1059/512))) (by decide +kernel)

theorem part812 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, true), (1, true), (2, false), (0, false), (6, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (977/512) (625/512) (1053/512))) (by decide +kernel)

theorem part813 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, true), (1, true), (2, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part814 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, true), (1, true), (2, false), (0, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (249/128) (625/512) (521/256))) (by decide +kernel)

theorem part815 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, true), (1, true), (2, true), (0, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part816 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, true), (1, true), (2, true), (0, false), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (995/512) (585/512) (531/256))) (.leaf false (.grouped (977/512) (553/512) (33/16)))) (by decide +kernel)

theorem part817 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, false), (6, true), (2, true), (1, true), (2, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (511/256) (267/256) (1043/512))) (.leaf false (.grouped (501/256) (267/256) (1037/512)))) (by decide +kernel)

theorem part818 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part819 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part820 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part821 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part822 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (979/512) (665/512) (129/64))) (by decide +kernel)

theorem part823 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (977/512) (633/512) (995/512))) (by decide +kernel)

theorem part824 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, true), (3, false), (2, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (501/256) (633/512) (1059/512))) (by decide +kernel)

theorem part825 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, true), (3, false), (2, false), (4, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part826 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, true), (3, false), (2, false), (4, true), (5, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (501/256) (325/256) (129/64))) (by decide +kernel)

theorem part827 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, true), (3, false), (2, false), (4, true), (5, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (1011/512) (333/256) (1043/512))) (by decide +kernel)

theorem part828 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, true), (3, false), (2, false), (4, true), (5, true), (3, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (247/128) (317/256) (265/128))) (by decide +kernel)

theorem part829 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, true), (3, false), (2, false), (4, true), (5, true), (3, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (1001/512) (285/256) (495/256))) (by decide +kernel)

theorem part830 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, true), (3, false), (2, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (501/256) (307/256) (529/256))) (by decide +kernel)

theorem part831 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, true), (3, false), (2, true), (4, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part832 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, true), (3, false), (2, true), (4, true), (5, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (505/256) (617/512) (1049/512))) (by decide +kernel)

theorem part833 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, true), (3, false), (2, true), (4, true), (5, false), (6, true), (1, true)]) :=
  sound _ (.leaf false (.grouped (497/256) (661/512) (1017/512))) (by decide +kernel)

theorem part834 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, true), (3, false), (2, true), (4, true), (5, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (505/256) (617/512) (1049/512))) (by decide +kernel)

theorem part835 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, true), (3, false), (2, true), (4, true), (5, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.grouped (513/256) (5/4) (525/256))) (by decide +kernel)

theorem part836 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, true), (3, false), (2, true), (4, true), (5, true), (1, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (505/256) (309/256) (1051/512))) (by decide +kernel)

theorem part837 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (497/256) (623/512) (1023/512))) (by decide +kernel)

theorem part838 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, true), (3, true), (4, true), (5, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (985/512) (651/512) (1017/512))) (.leaf false (.grouped (977/512) (651/512) (63/32)))) (by decide +kernel)

theorem part839 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, false), (6, true), (1, true), (3, true), (4, true), (5, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (963/512) (657/512) (1051/512))) (.leaf false (.grouped (469/256) (625/512) (127/64)))) (.leaf false (.grouped (237/128) (561/512) (1011/512)))) (by decide +kernel)

theorem part840 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part841 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (995/512) (627/512) (533/256))) (.leaf false (.grouped (977/512) (531/512) (249/128)))) (by decide +kernel)

theorem part842 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, true), (2, false), (3, false), (5, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (501/256) (295/256) (529/256))) (by decide +kernel)

theorem part843 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, true), (2, false), (3, false), (5, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part844 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, true), (2, false), (3, false), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1003/512) (595/512) (1053/512))) (.leaf false (.grouped (1017/512) (595/512) (983/512)))) (by decide +kernel)

theorem part845 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, true), (2, false), (3, false), (5, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (501/256) (595/512) (995/512))) (by decide +kernel)

theorem part846 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, true), (2, false), (3, false), (5, true), (4, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (505/256) (299/256) (1049/512))) (by decide +kernel)

theorem part847 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, true), (2, false), (3, false), (5, true), (4, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (513/256) (315/256) (525/256))) (by decide +kernel)

theorem part848 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, true), (2, false), (3, false), (5, true), (4, true), (1, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (521/256) (159/128) (525/256))) (by decide +kernel)

theorem part849 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, true), (2, false), (3, true)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (2/1) (313/256) (1085/512))) (.leaf false (.grouped (999/512) (265/256) (509/256)))) (.leaf false (.grouped (945/512) (265/256) (253/128)))) (by decide +kernel)

theorem part850 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, true), (2, true), (3, false), (5, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (501/256) (603/512) (1025/512))) (by decide +kernel)

theorem part851 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, true), (2, true), (3, false), (5, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part852 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, true), (2, true), (3, false), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1003/512) (9/8) (1053/512))) (.leaf false (.secondMoment (507/256)))) (by decide +kernel)

theorem part853 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, true), (2, true), (3, false), (5, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (501/256) (1/1) (995/512))) (by decide +kernel)

theorem part854 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, true), (2, true), (3, false), (5, true), (4, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (505/256) (289/256) (1049/512))) (by decide +kernel)

theorem part855 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, true), (2, true), (3, false), (5, true), (4, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1035/512) (573/512) (527/256))) (.leaf false (.grouped (1017/512) (573/512) (983/512)))) (by decide +kernel)

theorem part856 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, true), (2, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (497/256) (255/256) (513/256))) (by decide +kernel)

theorem part857 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, false), (6, true), (2, true), (6, true), (1, true), (2, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (519/256) (311/256) (1051/512))) (.leaf false (.grouped (253/128) (255/256) (253/128)))) (by decide +kernel)

theorem part858 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part859 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part860 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, false), (6, true), (1, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (995/512) (557/512) (267/128))) (.leaf false (.grouped (977/512) (493/512) (997/512)))) (by decide +kernel)

theorem part861 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, false), (6, true), (1, true), (2, false), (3, false), (5, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (501/256) (551/512) (993/512))) (by decide +kernel)

theorem part862 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, false), (6, true), (1, true), (2, false), (3, false), (5, false), (4, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part863 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, false), (6, true), (1, true), (2, false), (3, false), (5, false), (4, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1035/512) (139/128) (527/256))) (.leaf false (.secondMoment (127/64)))) (by decide +kernel)

theorem part864 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, false), (6, true), (1, true), (2, false), (3, false), (5, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (501/256) (123/128) (995/512))) (by decide +kernel)

theorem part865 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, false), (6, true), (1, true), (2, false), (3, false), (5, true), (4, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (505/256) (279/256) (1049/512))) (by decide +kernel)

theorem part866 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, false), (6, true), (1, true), (2, false), (3, false), (5, true), (4, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1003/512) (553/512) (527/256))) (.leaf false (.secondMoment (127/64)))) (by decide +kernel)

theorem part867 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, false), (6, true), (1, true), (2, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1027/512) (293/256) (527/256))) (.leaf false (.grouped (1009/512) (245/256) (1015/512)))) (by decide +kernel)

theorem part868 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, false), (6, true), (1, true), (2, true), (0, false), (5, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (1021/512) (467/512) (127/64))) (by decide +kernel)

theorem part869 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, false), (6, true), (1, true), (2, true), (0, false), (5, false), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1051/512) (563/512) (1053/512))) (.leaf false (.grouped (499/256) (467/512) (1023/512)))) (by decide +kernel)

theorem part870 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, false), (6, true), (1, true), (2, true), (0, false), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1033/512) (67/64) (33/16))) (.leaf false (.grouped (995/512) (59/64) (1027/512)))) (by decide +kernel)

theorem part871 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, false), (6, true), (1, true), (2, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1005/512) (267/256) (1003/512))) (.leaf false (.grouped (245/128) (235/256) (999/512)))) (by decide +kernel)

theorem part872 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, true), (1, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (1063/512) (139/128) (1061/512))) (.leaf false (.grouped (501/256) (127/128) (135/64)))) (by decide +kernel)

theorem part873 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part874 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, true), (1, true), (6, true), (0, false), (3, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (995/512) (55/64) (499/256))) (.split 2 (.split 0 (.leaf false (.grouped (129/64) (257/256) (33/16))) (.leaf false (.grouped (1007/512) (257/256) (263/128)))) (.leaf false (.grouped (1043/512) (275/256) (515/256))))) (by decide +kernel)

theorem part875 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, true), (1, true), (6, true), (0, false), (3, true)]) :=
  sound _ (.leaf false (.grouped (1043/512) (67/64) (529/256))) (by decide +kernel)

theorem part876 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, false), (6, true), (2, true), (6, true), (2, true), (1, true), (6, true), (0, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (1025/512) (281/256) (1017/512))) (.leaf false (.grouped (1025/512) (263/256) (1035/512)))) (by decide +kernel)

theorem part877 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part878 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part879 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, true), (2, true), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part880 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, true), (2, true), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part881 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, false), (1, true), (2, true), (0, false), (1, true), (2, true), (6, false), (2, true), (2, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 0 (.split 3 (.leaf false (.secondMoment (483/256))) (.leaf false (.secondMoment (489/256)))) (.leaf false (.secondMoment (479/256))))) (by decide +kernel)

theorem part882 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part883 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part884 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (971/512) (403/256) (513/256))) (.leaf false (.grouped (997/512) (391/256) (1011/512)))) (by decide +kernel)

theorem part885 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, false), (2, true), (0, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part886 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, false), (2, true), (0, false), (6, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (519/256) (733/512) (1015/512))) (by decide +kernel)

theorem part887 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, false), (2, true), (0, false), (6, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (485/256) (733/512) (1035/512))) (.leaf false (.grouped (983/512) (733/512) (1031/512)))) (by decide +kernel)

theorem part888 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, false), (2, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (997/512) (755/512) (519/256))) (by decide +kernel)

theorem part889 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part890 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, true), (6, true), (2, false), (3, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (999/512) (3/2) (2/1))) (.leaf false (.grouped (1045/512) (3/2) (255/128)))) (.leaf false (.grouped (129/64) (3/2) (253/128)))) (by decide +kernel)

theorem part891 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, true), (6, true), (2, false), (3, true)]) :=
  sound _ (.split 0 (.split 4 (.leaf false (.grouped (481/256) (47/32) (1047/512))) (.leaf false (.secondMoment (237/128)))) (.leaf false (.grouped (971/512) (49/32) (2/1)))) (by decide +kernel)

theorem part892 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, true), (6, true), (2, true), (0, false), (3, false), (4, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (513/256) (361/256) (515/256))) (by decide +kernel)

theorem part893 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, true), (6, true), (2, true), (0, false), (3, false), (4, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (497/256) (43/32) (1029/512))) (by decide +kernel)

theorem part894 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, true), (6, true), (2, true), (0, false), (3, false), (4, true), (3, false)]) :=
  sound _ (.split 5 (.leaf false (.grouped (129/64) (183/128) (975/512))) (.split 0 (.leaf false (.grouped (529/256) (705/512) (1015/512))) (.leaf false (.grouped (1071/512) (705/512) (947/512))))) (by decide +kernel)

theorem part895 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, true), (6, true), (2, true), (0, false), (3, false), (4, true), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.secondMoment (451/256))) (.split 4 (.leaf false (.grouped (499/256) (737/512) (513/256))) (.split 0 (.leaf false (.secondMoment (219/128))) (.leaf false (.firstMoment (1609/1024)))))) (by decide +kernel)

theorem part896 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, true), (6, true), (2, true), (0, false), (3, true), (4, false), (5, false)]) :=
  sound _ (.leaf false (.grouped (481/256) (175/128) (1047/512))) (by decide +kernel)

theorem part897 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, true), (6, true), (2, true), (0, false), (3, true), (4, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (955/512) (705/512) (1055/512))) (.leaf false (.grouped (969/512) (705/512) (1051/512)))) (by decide +kernel)

theorem part898 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, true), (6, true), (2, true), (0, false), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (105/64))) (.split 4 (.split 0 (.leaf false (.secondMoment (449/256))) (.leaf false (.secondMoment (447/256)))) (.leaf false (.secondMoment (223/128))))) (by decide +kernel)

theorem part899 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, true), (6, true), (2, true), (0, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (1053/512) (11/8) (255/128))) (by decide +kernel)

theorem part900 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, true), (6, true), (2, true), (0, true), (3, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1037/512) (11/8) (503/256))) (.leaf false (.grouped (541/256) (11/8) (501/256)))) (by decide +kernel)

theorem part901 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, true), (6, true), (2, true), (0, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (247/128) (11/8) (1037/512))) (by decide +kernel)

theorem part902 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, false), (6, true), (1, true), (6, true), (2, true), (0, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (979/512) (11/8) (255/128))) (.leaf false (.secondMoment (227/128)))) (by decide +kernel)

theorem part903 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part904 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, false), (2, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (1003/512) (43/32) (255/128))) (by decide +kernel)

theorem part905 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, false), (2, false), (1, true)]) :=
  sound _ (.leaf false (.grouped (971/512) (167/128) (1019/512))) (by decide +kernel)

theorem part906 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (1003/512) (657/512) (1021/512))) (by decide +kernel)

theorem part907 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, false), (2, true), (1, true)]) :=
  sound _ (.leaf false (.grouped (1003/512) (159/128) (255/128))) (by decide +kernel)

theorem part908 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part909 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (987/512) (319/256) (2/1))) (by decide +kernel)

theorem part910 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (1003/512) (685/512) (1025/512))) (by decide +kernel)

theorem part911 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, false), (6, true), (1, true), (2, false), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (513/256) (655/512) (1031/512))) (by decide +kernel)

theorem part912 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, false), (6, true), (1, true), (2, false), (3, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1043/512) (655/512) (1017/512))) (.leaf false (.grouped (33/16) (655/512) (253/128)))) (by decide +kernel)

theorem part913 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, false), (6, true), (1, true), (2, false), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (481/256) (655/512) (263/128))) (by decide +kernel)

theorem part914 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, false), (6, true), (1, true), (2, false), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (123/64) (655/512) (1035/512))) (.leaf false (.secondMoment (121/64)))) (by decide +kernel)

theorem part915 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, false), (6, true), (1, true), (2, true), (3, false), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1031/512) (633/512) (511/256))) (.leaf false (.grouped (1045/512) (633/512) (1017/512)))) (by decide +kernel)

theorem part916 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, false), (6, true), (1, true), (2, true), (3, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (503/256) (319/256) (1021/512))) (by decide +kernel)

theorem part917 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, false), (6, true), (1, true), (2, true), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (481/256) (637/512) (1053/512))) (.split 0 (.leaf false (.grouped (123/64) (637/512) (259/128))) (.leaf false (.secondMoment (487/256))))) (by decide +kernel)

theorem part918 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, true), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part919 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, true), (1, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (1011/512) (337/256) (65/32))) (by decide +kernel)

theorem part920 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part921 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, true), (1, true), (6, true), (2, false), (3, false), (5, false)]) :=
  sound _ (.leaf false (.grouped (507/256) (663/512) (1033/512))) (by decide +kernel)

theorem part922 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, true), (1, true), (6, true), (2, false), (3, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (503/256) (155/128) (1021/512))) (by decide +kernel)

theorem part923 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, true), (1, true), (6, true), (2, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (509/256) (667/512) (265/128))) (.leaf false (.grouped (983/512) (619/512) (519/256)))) (by decide +kernel)

theorem part924 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, true), (1, true), (6, true), (2, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1031/512) (75/64) (511/256))) (.leaf false (.grouped (1045/512) (75/64) (127/64)))) (by decide +kernel)

theorem part925 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, false), (6, true), (1, true), (2, true), (1, true), (6, true), (2, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (501/256) (75/64) (523/256))) (.leaf false (.grouped (983/512) (75/64) (65/32)))) (by decide +kernel)

theorem part926 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, true), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part927 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, true), (1, false), (6, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (249/128) (597/512) (1025/512))) (by decide +kernel)

theorem part928 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, true), (1, false), (6, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (505/256) (597/512) (1019/512))) (by decide +kernel)

theorem part929 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part930 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, true), (1, true), (6, true), (2, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part931 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, true), (1, true), (6, true), (2, false), (1, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (1003/512) (591/512) (1027/512))) (by decide +kernel)

theorem part932 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, true), (1, true), (6, true), (2, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part933 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, true), (1, true), (6, true), (2, false), (1, true), (6, true), (2, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (503/256) (315/256) (1017/512))) (by decide +kernel)

theorem part934 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, true), (1, true), (6, true), (2, false), (1, true), (6, true), (2, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (485/256) (291/256) (131/64))) (.leaf false (.grouped (983/512) (291/256) (1041/512)))) (by decide +kernel)

theorem part935 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, true), (1, true), (6, true), (2, false), (1, true), (6, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (257/128) (563/512) (259/128))) (.leaf false (.grouped (505/256) (563/512) (515/256)))) (by decide +kernel)

theorem part936 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, true), (1, true), (6, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (1019/512) (289/256) (1025/512))) (by decide +kernel)

theorem part937 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, true), (1, true), (6, true), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part938 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, true), (1, true), (6, true), (2, true), (1, true), (6, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (511/256) (73/64) (1033/512))) (by decide +kernel)

theorem part939 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, false), (2, true), (1, true), (6, true), (2, true), (1, true), (6, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (485/256) (67/64) (263/128))) (.leaf false (.grouped (983/512) (67/64) (981/512)))) (by decide +kernel)

theorem part940 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part941 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (997/512) (693/512) (259/128))) (by decide +kernel)

theorem part942 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, false), (6, true), (1, true), (2, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (997/512) (683/512) (65/32))) (by decide +kernel)

theorem part943 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, false), (6, true), (1, true), (2, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part944 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, false), (6, true), (1, true), (2, false), (1, true), (6, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (129/64) (323/256) (1005/512))) (by decide +kernel)

theorem part945 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, false), (6, true), (1, true), (2, false), (1, true), (6, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (987/512) (323/256) (1025/512))) (by decide +kernel)

theorem part946 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, false), (6, true), (1, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (997/512) (77/64) (1009/512))) (by decide +kernel)

theorem part947 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, false), (6, true), (1, true), (2, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part948 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, false), (6, true), (1, true), (2, true), (1, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (991/512) (609/512) (255/128))) (.leaf false (.grouped (259/128) (609/512) (507/256)))) (by decide +kernel)

theorem part949 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, true), (1, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (997/512) (591/512) (999/512))) (by decide +kernel)

theorem part950 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, true), (1, false), (1, true)]) :=
  sound _ (.leaf false (.grouped (1013/512) (615/512) (1029/512))) (by decide +kernel)

theorem part951 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, true), (1, true), (1, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part952 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, true), (1, true), (1, false), (6, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (997/512) (581/512) (505/256))) (by decide +kernel)

theorem part953 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, true), (1, true), (1, false), (6, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (1029/512) (273/256) (1013/512))) (by decide +kernel)

theorem part954 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, true), (1, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part955 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, true), (1, true), (1, true), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part956 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, true), (1, true), (1, true), (6, true), (2, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (997/512) (143/128) (1015/512))) (by decide +kernel)

theorem part957 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, true), (1, true), (1, true), (6, true), (2, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (129/64) (263/256) (999/512))) (by decide +kernel)

theorem part958 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, false), (6, true), (2, true), (0, true), (2, true), (1, true), (1, true), (6, true), (2, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (1003/512) (263/256) (1027/512))) (by decide +kernel)

theorem part959 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part960 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part961 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part962 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part963 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part964 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, true), (1, true), (2, true), (3, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part965 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, true), (1, true), (2, true), (3, false), (2, true), (6, false)]) :=
  sound _ (.leaf false (.secondMoment (487/256))) (by decide +kernel)

theorem part966 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, true), (1, true), (2, true), (3, false), (2, true), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 0 (.split 4 (.split 2 (.leaf false (.exclude 5)) (.split 5 (.leaf false (.secondMoment (479/256))) (.split 0 (.leaf false (.secondMoment (475/256))) (.leaf false (.secondMoment (475/256)))))) (.leaf false (.secondMoment (125/64)))) (.leaf false (.secondMoment (239/128))))) (by decide +kernel)

theorem part967 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, true), (1, true), (2, true), (3, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part968 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, false), (4, true), (1, true), (2, true), (0, false), (6, false), (2, true), (2, true), (1, true), (2, true), (3, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.firstMoment (475/256))) (.split 5 (.leaf false (.secondMoment (465/256))) (.split 0 (.split 5 (.leaf false (.secondMoment (463/256))) (.leaf false (.secondMoment (231/128)))) (.leaf false (.secondMoment (467/256))))))) (by decide +kernel)

theorem part969 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, true), (3, false), (3, false)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part970 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, true), (3, false), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part971 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, false), (4, true), (3, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part972 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, true), (5, true), (0, false), (4, false), (6, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
