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

theorem part821 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, true), (5, true), (0, true), (5, true), (2, true), (1, false), (4, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part822 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, true), (5, true), (0, true), (5, true), (2, true), (1, false), (4, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part823 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, true), (5, true), (0, true), (5, true), (2, true), (1, false), (4, false), (1, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part824 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, true), (5, true), (0, true), (5, true), (2, true), (1, false), (4, false), (1, false), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 2 (.leaf true (.grouped (565/256) (489/512) (237/128))) (.leaf true (.secondMoment (111/64))))) (by decide +kernel)

theorem part825 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, true), (5, true), (0, true), (5, true), (2, true), (1, false), (4, false), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part826 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, true), (5, true), (0, true), (5, true), (2, true), (1, false), (4, false), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part827 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, true), (5, true), (0, true), (5, true), (2, true), (1, false), (4, false), (1, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part828 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, true), (5, true), (0, true), (5, true), (2, true), (1, false), (4, false), (1, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.split 2 (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part829 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, true), (5, true), (0, true), (5, true), (2, true), (1, false), (4, true), (1, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2))))))) (by decide +kernel)

theorem part830 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, true), (5, true), (0, true), (5, true), (2, true), (1, false), (4, true), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2))))))) (by decide +kernel)

theorem part831 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, true), (5, true), (0, true), (5, true), (2, true), (1, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part832 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, true), (5, true), (0, true), (5, true), (2, true), (1, true), (4, false), (6, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (207/128)))) (by decide +kernel)

theorem part833 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, true), (5, true), (0, true), (5, true), (2, true), (1, true), (4, false), (6, true), (6, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.secondMoment (421/256))) (.leaf true (.secondMoment (211/128)))))) (by decide +kernel)

theorem part834 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, true), (5, true), (0, true), (5, true), (2, true), (1, true), (4, false), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))) (by decide +kernel)

theorem part835 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, false), (0, true), (5, true), (0, true), (5, true), (2, true), (1, true), (4, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part836 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, true), (5, false)]) :=
  sound _ (.split 4 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part837 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, false), (4, true), (5, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf true (.firstMoment (3/2))) (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part838 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, false), (0, false), (5, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part839 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, false), (0, false), (5, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part840 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, false), (0, false), (5, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 4 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part841 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, false), (0, false), (5, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part842 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, false), (0, false), (5, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part843 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, false), (0, false), (5, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 4 (.leaf true (.secondMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part844 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part845 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, false), (0, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part846 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, false), (0, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part847 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, false), (0, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part848 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, false), (5, false), (2, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part849 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, false), (5, false), (2, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part850 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, false), (5, false), (2, false), (1, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part851 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, false), (5, false), (2, false), (1, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part852 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, false), (5, false), (2, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part853 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, false), (5, false), (2, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part854 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, false), (5, false), (2, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part855 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part856 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part857 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, false), (1, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part858 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, false), (1, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part859 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part860 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part861 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, false), (5, true), (2, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part862 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part863 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part864 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part865 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, false), (1, true), (0, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part866 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, false), (1, false), (4, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part867 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, false), (1, false), (4, true)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part868 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, false), (1, true), (5, false), (2, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part869 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, false), (1, true), (5, false), (2, false), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part870 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, false), (1, true), (5, false), (2, false), (4, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part871 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, false), (1, true), (5, false), (2, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part872 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, false), (1, true), (5, false), (2, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part873 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, false), (1, true), (5, true), (2, false), (4, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part874 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, false), (1, true), (5, true), (2, false), (4, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part875 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, false), (1, true), (5, true), (2, false), (4, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part876 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, false), (1, true), (5, true), (2, false), (4, true)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part877 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, false), (1, true), (5, true), (2, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part878 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, false), (5, false), (4, false), (2, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part879 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, false), (5, false), (4, false), (2, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part880 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, false), (5, false), (4, false), (2, false), (0, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part881 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, false), (5, false), (4, false), (2, false), (0, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part882 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, false), (5, false), (4, false), (2, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 1 (.leaf true (.firstMoment (3/2))) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))))) (by decide +kernel)

theorem part883 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, false), (5, false), (4, true)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part884 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, false), (5, true), (4, false), (2, false), (0, false)]) :=
  sound _ (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (by decide +kernel)

theorem part885 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, false), (5, true), (4, false), (2, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part886 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, false), (5, true), (4, false), (2, false), (0, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part887 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, false), (5, true), (4, false), (2, false), (0, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part888 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, false), (5, true), (4, false), (2, true)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.split 1 (.leaf true (.firstMoment (3/2))) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))))) (by decide +kernel)

theorem part889 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, false), (5, true), (4, true)]) :=
  sound _ (.split 2 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part890 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part891 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part892 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part893 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, true), (6, true), (6, true), (6, true), (2, false)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part894 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, false), (0, true), (1, true), (6, true), (6, true), (6, true), (2, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part895 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, true), (0, false), (5, false), (2, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part896 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, true), (0, false), (5, false), (2, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part897 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, true), (0, false), (5, false), (2, false), (1, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part898 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, true), (0, false), (5, false), (2, false), (1, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part899 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, true), (0, false), (5, false), (2, true)]) :=
  sound _ (.split 4 (.split 1 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (1541/1024)))) (by decide +kernel)

theorem part900 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, true), (0, false), (5, true), (2, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part901 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, true), (0, false), (5, true), (2, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part902 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, true), (0, false), (5, true), (2, false), (1, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part903 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, true), (0, false), (5, true), (2, false), (1, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part904 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, true), (0, false), (5, true), (2, true)]) :=
  sound _ (.split 4 (.split 1 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (.leaf true (.firstMoment (385/256)))) (by decide +kernel)

theorem part905 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, true), (0, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part906 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, true), (0, true), (6, true), (6, false)]) :=
  sound _ (.leaf true (.secondMoment (409/256))) (by decide +kernel)

theorem part907 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, true), (0, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.leaf true (.secondMoment (105/64))))) (by decide +kernel)

theorem part908 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, false), (2, true), (1, true), (0, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.secondMoment (387/256)))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))))) (by decide +kernel)

theorem part909 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, true), (2, false), (1, false)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part910 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, true), (2, false), (1, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part911 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, false), (4, true), (2, true)]) :=
  sound _ (.split 4 (.split 6 (.leaf false (.empty)) (.split 6 (.leaf false (.empty)) (.split 6 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2)))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part912 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, true), (4, false), (2, false), (1, false), (0, false), (5, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part913 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, true), (4, false), (2, false), (1, false), (0, false), (5, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part914 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, true), (4, false), (2, false), (1, false), (0, false), (5, false), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 6 (.leaf false (.exclude 5)) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part915 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part916 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part917 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, true), (4, false), (2, false), (1, false), (0, false), (5, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 4 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part918 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, true), (4, false), (2, false), (1, false), (0, true), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part919 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, true), (4, false), (2, false), (1, false), (0, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part920 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, true), (4, false), (2, false), (1, false), (0, true), (6, true), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part921 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, true), (4, false), (2, false), (1, false), (0, true), (6, true), (6, true), (6, true)]) :=
  sound _ (.split 6 (.leaf false (.exclude 5)) (.split 5 (.leaf true (.secondMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (by decide +kernel)

theorem part922 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, true), (4, false), (2, false), (1, true), (0, false), (5, false), (2, false), (1, false), (6, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part923 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, true), (5, false), (3, true), (1, true), (2, true), (4, true), (5, true), (0, false), (5, false), (4, false), (5, true), (4, false), (2, false), (1, true), (0, false), (5, false), (2, false), (1, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
