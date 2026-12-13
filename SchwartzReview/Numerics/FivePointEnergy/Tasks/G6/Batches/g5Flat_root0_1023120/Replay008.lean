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

theorem part659 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, true), (1, false), (4, false), (2, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (405/256))) (by decide +kernel)

theorem part660 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, true), (1, false), (4, false), (2, false), (1, true)]) :=
  sound _ (.split 6 (.split 2 (.leaf false (.grouped (483/256) (659/512) (1005/512))) (.leaf false (.grouped (515/256) (591/512) (1071/512)))) (.leaf false (.grouped (475/256) (693/512) (1025/512)))) (by decide +kernel)

theorem part661 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, true), (1, false), (4, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (775/512))) (.split 2 (.split 0 (.leaf false (.grouped (995/512) (573/512) (1077/512))) (.leaf false (.grouped (485/256) (573/512) (1009/512)))) (.leaf false (.grouped (499/256) (269/256) (1013/512))))) (by decide +kernel)

theorem part662 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, true), (1, false), (4, true), (2, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.leaf false (.grouped (465/256) (681/512) (243/128)))) (by decide +kernel)

theorem part663 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, true), (1, false), (4, true), (2, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (121/64) (681/512) (519/256))) (by decide +kernel)

theorem part664 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, true), (1, false), (4, true), (2, false), (6, true), (1, true), (2, false), (5, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (121/64) (663/512) (261/128))) (by decide +kernel)

theorem part665 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, true), (1, false), (4, true), (2, false), (6, true), (1, true), (2, false), (5, false), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.grouped (981/512) (335/256) (127/64))) (.split 0 (.leaf false (.grouped (241/128) (593/512) (247/128))) (.leaf false (.grouped (971/512) (657/512) (985/512))))) (by decide +kernel)

theorem part666 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, true), (1, false), (4, true), (2, false), (6, true), (1, true), (2, false), (5, true)]) :=
  sound _ (.leaf false (.secondMoment (461/256))) (by decide +kernel)

theorem part667 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, true), (1, false), (4, true), (2, false), (6, true), (1, true), (2, true), (5, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (121/64) (141/128) (983/512))) (by decide +kernel)

theorem part668 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, true), (1, false), (4, true), (2, false), (6, true), (1, true), (2, true), (5, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (243/128) (659/512) (501/256))) (.leaf false (.grouped (987/512) (643/512) (507/256)))) (by decide +kernel)

theorem part669 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, true), (1, false), (4, true), (2, false), (6, true), (1, true), (2, true), (5, true)]) :=
  sound _ (.leaf false (.secondMoment (467/256))) (by decide +kernel)

theorem part670 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, true), (1, false), (4, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (123/64) (655/512) (1033/512))) (by decide +kernel)

theorem part671 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, true), (1, false), (4, true), (2, true), (1, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (453/256)))) (by decide +kernel)

theorem part672 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, true), (1, false), (4, true), (2, true), (1, true), (6, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (125/64) (583/512) (1047/512))) (by decide +kernel)

theorem part673 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, true), (1, false), (4, true), (2, true), (1, true), (6, true), (1, true), (5, false)]) :=
  sound _ (.split 2 (.split 0 (.leaf false (.grouped (241/128) (303/256) (495/256))) (.leaf false (.grouped (971/512) (287/256) (493/256)))) (.leaf false (.grouped (125/64) (569/512) (2/1)))) (by decide +kernel)

theorem part674 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, false), (6, true), (2, true), (1, false), (4, true), (2, true), (1, true), (6, true), (1, true), (5, true)]) :=
  sound _ (.leaf false (.secondMoment (467/256))) (by decide +kernel)

theorem part675 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, true), (5, false)]) :=
  sound _ (.split 3 (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part676 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, false), (4, true), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part677 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part678 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part679 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, false), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part680 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, false), (1, true), (2, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part681 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part682 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, false), (4, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (231/128)))) (by decide +kernel)

theorem part683 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, false), (4, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part684 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, false), (4, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (459/256))) (.leaf false (.secondMoment (459/256))))) (by decide +kernel)

theorem part685 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (431/256))) (by decide +kernel)

theorem part686 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (55/32)))) (by decide +kernel)

theorem part687 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, false), (6, true), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (485/256) (401/256) (973/512))) (by decide +kernel)

theorem part688 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, false), (6, true), (1, false), (2, true)]) :=
  sound _ (.leaf false (.grouped (485/256) (743/512) (259/128))) (by decide +kernel)

theorem part689 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, false), (6, true), (1, true), (5, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (913/512) (735/512) (1003/512))) (.leaf false (.grouped (921/512) (735/512) (1001/512)))) (by decide +kernel)

theorem part690 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, false), (6, true), (1, true), (5, false), (4, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (963/512) (409/256) (1005/512))) (.leaf false (.grouped (469/256) (377/256) (1003/512)))) (by decide +kernel)

theorem part691 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, false), (6, true), (1, true), (5, false), (4, true), (2, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.leaf false (.grouped (979/512) (699/512) (1039/512)))) (by decide +kernel)

theorem part692 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, false), (6, true), (1, true), (5, false), (4, true), (2, true), (6, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (979/512) (733/512) (521/256))) (.leaf false (.grouped (493/256) (733/512) (1039/512)))) (by decide +kernel)

theorem part693 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, false), (6, true), (1, true), (5, false), (4, true), (2, true), (6, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (979/512) (175/128) (521/256))) (.leaf false (.grouped (493/256) (175/128) (1039/512)))) (by decide +kernel)

theorem part694 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, false), (6, true), (1, true), (5, true)]) :=
  sound _ (.leaf false (.secondMoment (445/256))) (by decide +kernel)

theorem part695 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.split 5 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (101/64))))) (by decide +kernel)

theorem part696 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (917/512) (361/256) (251/128))) (by decide +kernel)

theorem part697 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, false), (2, true), (3, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (955/512) (11/8) (497/256))) (by decide +kernel)

theorem part698 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, false), (2, true), (3, false), (2, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1001/512) (167/128) (989/512))) (.leaf false (.grouped (63/32) (151/128) (493/256)))) (by decide +kernel)

theorem part699 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, false), (2, true), (3, false), (2, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (965/512) (151/128) (253/128))) (by decide +kernel)

theorem part700 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, false), (2, true), (3, false), (2, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (485/256) (167/128) (125/64))) (.leaf false (.grouped (977/512) (167/128) (997/512)))) (by decide +kernel)

theorem part701 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, false), (2, true), (3, true)]) :=
  sound _ (.split 4 (.leaf false (.grouped (471/256) (717/512) (1031/512))) (.split 2 (.leaf false (.grouped (117/64) (47/32) (999/512))) (.split 1 (.leaf false (.grouped (123/64) (19/16) (509/256))) (.split 0 (.leaf false (.grouped (965/512) (695/512) (1021/512))) (.leaf false (.grouped (231/128) (663/512) (509/256))))))) (by decide +kernel)

theorem part702 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.leaf false (.grouped (909/512) (749/512) (955/512)))) (by decide +kernel)

theorem part703 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (917/512) (723/512) (973/512))) (by decide +kernel)

theorem part704 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (3, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (955/512) (735/512) (481/256))) (by decide +kernel)

theorem part705 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (3, false), (2, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (949/512) (349/256) (243/128))) (by decide +kernel)

theorem part706 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (3, false), (2, true), (4, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1003/512) (333/256) (463/256))) (.leaf false (.grouped (505/256) (333/256) (987/512)))) (by decide +kernel)

theorem part707 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (3, false), (2, true), (4, true), (3, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (469/256) (349/256) (939/512))) (by decide +kernel)

theorem part708 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (3, false), (2, true), (4, true), (3, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (945/512) (349/256) (117/64))) (by decide +kernel)

theorem part709 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (471/256) (185/128) (125/64))) (by decide +kernel)

theorem part710 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (3, true), (4, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (113/64) (735/512) (477/256))) (by decide +kernel)

theorem part711 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (3, true), (4, true), (2, true), (0, false)]) :=
  sound _ (.split 3 (.leaf false (.grouped (113/64) (349/256) (953/512))) (.leaf false (.grouped (233/128) (349/256) (967/512)))) (by decide +kernel)

theorem part712 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, false), (1, true), (6, true), (2, true), (3, true), (4, true), (2, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (229/128) (361/256) (239/128))) (by decide +kernel)

theorem part713 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, false), (5, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part714 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, false), (5, true), (1, false), (2, false)]) :=
  sound _ (.leaf false (.secondMoment (225/128))) (by decide +kernel)

theorem part715 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, false), (5, true), (1, false), (2, true)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (441/256))) (.leaf false (.secondMoment (55/32))))) (by decide +kernel)

theorem part716 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, false), (5, true), (1, true), (3, false), (2, false)]) :=
  sound _ (.leaf false (.firstMoment (435/256))) (by decide +kernel)

theorem part717 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, false), (5, true), (1, true), (3, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (955/512) (179/128) (461/256))) (.leaf false (.grouped (481/256) (181/128) (919/512)))) (by decide +kernel)

theorem part718 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, false), (5, true), (1, true), (3, true)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (27/16))) (.leaf false (.secondMoment (431/256))))) (by decide +kernel)

theorem part719 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, false)]) :=
  sound _ (.split 4 (.leaf false (.grouped (939/512) (795/512) (491/256))) (.split 3 (.leaf false (.grouped (997/512) (763/512) (121/64))) (.split 0 (.leaf false (.secondMoment (441/256))) (.leaf false (.secondMoment (55/32)))))) (by decide +kernel)

theorem part720 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, false), (4, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (487/256) (373/256) (981/512))) (by decide +kernel)

theorem part721 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, false), (4, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (503/256) (617/512) (491/256))) (by decide +kernel)

theorem part722 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, false), (4, false), (2, true), (1, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (495/256) (705/512) (977/512))) (by decide +kernel)

theorem part723 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, false), (4, false), (2, true), (1, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (493/256) (673/512) (497/256))) (by decide +kernel)

theorem part724 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, false), (4, false), (2, true), (1, true), (3, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (993/512) (673/512) (987/512))) (.leaf false (.grouped (125/64) (609/512) (123/64)))) (by decide +kernel)

theorem part725 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, false), (4, true), (5, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.secondMoment (207/128))) (.leaf false (.secondMoment (413/256)))) (.split 4 (.split 0 (.leaf false (.firstMoment (1589/1024))) (.leaf false (.firstMoment (1585/1024)))) (.leaf false (.firstMoment (1539/1024))))) (by decide +kernel)

theorem part726 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (981/512) (365/256) (933/512))) (by decide +kernel)

theorem part727 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, true), (4, false), (5, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (915/512) (739/512) (489/256))) (.leaf false (.grouped (939/512) (739/512) (1007/512)))) (by decide +kernel)

theorem part728 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, true), (4, false), (5, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (107/64))) (.leaf false (.secondMoment (427/256)))) (by decide +kernel)

theorem part729 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, true), (4, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (941/512) (373/256) (501/256))) (by decide +kernel)

theorem part730 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, false), (2, true), (3, true), (4, true)]) :=
  sound _ (.split 5 (.split 4 (.leaf false (.secondMoment (53/32))) (.leaf false (.firstMoment (777/512)))) (.leaf false (.secondMoment (53/32)))) (by decide +kernel)

theorem part731 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (3, false), (4, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (503/256) (755/512) (983/512))) (by decide +kernel)

theorem part732 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (3, false), (4, false), (2, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (477/256) (735/512) (119/64))) (.leaf false (.grouped (977/512) (735/512) (949/512)))) (by decide +kernel)

theorem part733 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (3, false), (4, false), (2, true), (2, true), (5, false), (0, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (493/256) (695/512) (473/256))) (by decide +kernel)

theorem part734 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (3, false), (4, false), (2, true), (2, true), (5, false), (0, false), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (475/256) (695/512) (233/128))) (by decide +kernel)

theorem part735 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (3, false), (4, false), (2, true), (2, true), (5, false), (0, false), (3, true), (4, true)]) :=
  sound _ (.leaf false (.grouped (961/512) (695/512) (231/128))) (by decide +kernel)

theorem part736 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (3, false), (4, false), (2, true), (2, true), (5, false), (0, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (497/256) (695/512) (911/512))) (by decide +kernel)

theorem part737 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (3, false), (4, false), (2, true), (2, true), (5, false), (0, true), (3, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (957/512) (663/512) (929/512))) (by decide +kernel)

theorem part738 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (3, false), (4, false), (2, true), (2, true), (5, false), (0, true), (3, true), (4, true)]) :=
  sound _ (.leaf false (.grouped (121/64) (663/512) (921/512))) (by decide +kernel)

theorem part739 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (3, false), (4, false), (2, true), (2, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (487/256) (669/512) (459/256))) (by decide +kernel)

theorem part740 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (3, false), (4, true), (5, false)]) :=
  sound _ (.split 4 (.split 3 (.leaf false (.grouped (503/256) (373/256) (969/512))) (.leaf false (.grouped (977/512) (373/256) (457/256)))) (.leaf false (.grouped (251/128) (373/256) (483/256)))) (by decide +kernel)

theorem part741 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (3, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (997/512) (47/32) (121/64))) (by decide +kernel)

theorem part742 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (3, true), (4, false), (5, false), (2, false)]) :=
  sound _ (.leaf false (.secondMoment (447/256))) (by decide +kernel)

theorem part743 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (3, true), (4, false), (5, false), (2, true), (4, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (449/256) (729/512) (949/512))) (.leaf false (.grouped (901/512) (713/512) (237/128)))) (.leaf false (.grouped (899/512) (729/512) (473/256)))) (by decide +kernel)

theorem part744 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (3, true), (4, false), (5, false), (2, true), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (7/4) (729/512) (235/128))) (.leaf false (.secondMoment (213/128)))) (by decide +kernel)

theorem part745 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (3, true), (4, false), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.secondMoment (433/256))) (.leaf false (.secondMoment (27/16)))) (by decide +kernel)

theorem part746 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, false), (4, true), (6, true), (1, true), (3, true), (4, true)]) :=
  sound _ (.split 5 (.split 4 (.leaf false (.grouped (915/512) (381/256) (29/16))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (457/256) (97/64) (469/256)))) (by decide +kernel)

theorem part747 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, false), (1, true), (6, true), (5, true)]) :=
  sound _ (.split 4 (.leaf false (.secondMoment (433/256))) (.split 6 (.split 0 (.leaf false (.secondMoment (431/256))) (.leaf false (.secondMoment (215/128)))) (.leaf false (.grouped (463/256) (397/256) (465/256))))) (by decide +kernel)

theorem part748 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, true), (1, false), (4, false), (2, false), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (807/512))) (by decide +kernel)

theorem part749 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, true), (1, false), (4, false), (2, false), (1, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.grouped (969/512) (83/64) (1017/512))) (.leaf false (.grouped (961/512) (41/32) (507/256)))) (.leaf false (.grouped (949/512) (677/512) (1003/512)))) (by decide +kernel)

theorem part750 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, true), (1, false), (4, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.firstMoment (1547/1024))) (.split 2 (.leaf false (.grouped (997/512) (605/512) (1035/512))) (.leaf false (.grouped (981/512) (269/256) (503/256))))) (by decide +kernel)

theorem part751 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, true), (1, false), (4, true), (2, false), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (109/64))) (.leaf false (.secondMoment (109/64))))) (by decide +kernel)

theorem part752 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, true), (1, false), (4, true), (2, false), (6, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (491/256) (681/512) (1033/512))) (by decide +kernel)

theorem part753 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, true), (1, false), (4, true), (2, false), (6, true), (1, true), (2, false), (5, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (491/256) (663/512) (519/256))) (by decide +kernel)

theorem part754 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, true), (1, false), (4, true), (2, false), (6, true), (1, true), (2, false), (5, false), (1, true)]) :=
  sound _ (.split 6 (.leaf false (.grouped (1011/512) (335/256) (521/256))) (.leaf false (.grouped (507/256) (689/512) (261/128)))) (by decide +kernel)

theorem part755 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, true), (1, false), (4, true), (2, false), (6, true), (1, true), (2, false), (5, true)]) :=
  sound _ (.leaf false (.secondMoment (115/64))) (by decide +kernel)

theorem part756 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, true), (1, false), (4, true), (2, false), (6, true), (1, true), (2, true), (5, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (491/256) (157/128) (65/32))) (by decide +kernel)

theorem part757 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, true), (1, false), (4, true), (2, false), (6, true), (1, true), (2, true), (5, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1011/512) (611/512) (1043/512))) (.leaf false (.grouped (493/256) (611/512) (65/32)))) (by decide +kernel)

theorem part758 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, true), (1, false), (4, true), (2, false), (6, true), (1, true), (2, true), (5, true)]) :=
  sound _ (.leaf false (.secondMoment (233/128))) (by decide +kernel)

theorem part759 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, true), (1, false), (4, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (491/256) (647/512) (513/256))) (by decide +kernel)

theorem part760 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, true), (1, false), (4, true), (2, true), (1, true), (6, false)]) :=
  sound _ (.split 5 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (113/64)))) (by decide +kernel)

theorem part761 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, true), (1, false), (4, true), (2, true), (1, true), (6, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (491/256) (583/512) (65/32))) (by decide +kernel)

theorem part762 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, true), (1, false), (4, true), (2, true), (1, true), (6, true), (1, true), (6, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (1011/512) (573/512) (1045/512))) (.leaf false (.grouped (979/512) (59/64) (493/256)))) (by decide +kernel)

theorem part763 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, false), (6, true), (2, true), (1, false), (4, true), (2, true), (1, true), (6, true), (1, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1011/512) (573/512) (131/64))) (.leaf false (.grouped (509/256) (573/512) (261/128)))) (by decide +kernel)

theorem part764 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, true), (3, false), (5, false)]) :=
  sound _ (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part765 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, true), (3, false), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part766 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, false), (0, true), (4, true), (3, true)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part767 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, false), (6, false), (3, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part768 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, false), (6, false), (3, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part769 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, false), (6, false), (3, false), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part770 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, false), (6, false), (3, false), (1, true), (2, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part771 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, false), (6, false), (3, false), (1, true), (2, true), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part772 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, false), (6, false), (3, false), (1, true), (2, true), (2, true), (2, true), (1, true)]) :=
  sound _ (.split 5 (.split 2 (.leaf false (.exclude 5)) (.split 3 (.leaf false (.secondMoment (237/128))) (.leaf false (.secondMoment (483/256))))) (.leaf false (.firstMoment (433/256)))) (by decide +kernel)

theorem part773 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, false), (6, false), (3, true), (4, false), (5, false), (4, false), (5, false), (1, false)]) :=
  sound _ (.split 3 (.leaf false (.exclude 5)) (.leaf false (.firstMoment (97/64)))) (by decide +kernel)

theorem part774 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, false), (6, false), (3, true), (4, false), (5, false), (4, false), (5, false), (1, true)]) :=
  sound _ (.split 3 (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (109/64)))) (.leaf false (.firstMoment (411/256)))) (by decide +kernel)

theorem part775 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, false), (6, false), (3, true), (4, false), (5, false), (4, false), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (107/64))) (.leaf false (.firstMoment (1635/1024)))) (by decide +kernel)

theorem part776 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, false), (6, false), (3, true), (4, false), (5, false), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (459/256))) (.leaf false (.secondMoment (459/256))))))) (by decide +kernel)

theorem part777 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, false), (6, false), (3, true), (4, false), (5, true)]) :=
  sound _ (.leaf false (.secondMoment (215/128))) (by decide +kernel)

theorem part778 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, false), (6, false), (3, true), (4, true), (5, false)]) :=
  sound _ (.split 5 (.split 3 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (397/256)))) (by decide +kernel)

theorem part779 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, false), (6, false), (3, true), (4, true), (5, true)]) :=
  sound _ (.leaf false (.secondMoment (403/256))) (by decide +kernel)

theorem part780 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, true), (6, false), (3, false), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part781 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, true), (6, false), (3, false), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part782 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, true), (6, false), (3, false), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part783 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, true), (6, false), (3, false), (1, true), (2, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part784 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, true), (6, false), (3, false), (1, true), (2, true), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part785 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, true), (6, false), (3, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 4 (.leaf false (.secondMoment (121/64))) (.split 0 (.leaf false (.secondMoment (465/256))) (.leaf false (.secondMoment (29/16)))))) (by decide +kernel)

theorem part786 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, true), (6, false), (3, false), (1, true), (2, true), (2, true), (2, true), (1, true), (5, true)]) :=
  sound _ (.leaf false (.firstMoment (1727/1024))) (by decide +kernel)

theorem part787 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, true), (6, false), (3, true), (4, false), (5, false), (4, false), (5, false), (1, false)]) :=
  sound _ (.split 2 (.leaf false (.grouped (927/512) (703/512) (541/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part788 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, true), (6, false), (3, true), (4, false), (5, false), (4, false), (5, false), (1, true)]) :=
  sound _ (.split 3 (.split 2 (.leaf false (.exclude 5)) (.leaf false (.secondMoment (435/256)))) (.leaf false (.firstMoment (1647/1024)))) (by decide +kernel)

theorem part789 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, true), (6, false), (3, true), (4, false), (5, false), (4, false), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (107/64))) (.leaf false (.firstMoment (1639/1024)))) (by decide +kernel)

theorem part790 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, true), (6, false), (3, true), (4, false), (5, false), (4, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (229/128))) (.leaf false (.secondMoment (457/256))))))) (by decide +kernel)

theorem part791 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, true), (6, false), (3, true), (4, false), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (431/256))) (.leaf false (.firstMoment (1623/1024)))) (by decide +kernel)

theorem part792 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, true), (6, false), (3, true), (4, true), (5, false)]) :=
  sound _ (.split 6 (.leaf false (.firstMoment (1549/1024))) (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part793 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, false), (0, true), (6, false), (3, true), (4, true), (5, true)]) :=
  sound _ (.split 3 (.leaf false (.secondMoment (405/256))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part794 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, true), (0, true), (3, true), (4, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part795 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part796 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part797 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part798 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, true), (3, false), (6, false), (2, true), (2, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (487/256))) (.leaf false (.firstMoment (1871/1024))))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
