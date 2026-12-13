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

theorem part1875 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, false), (3, true), (0, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (897/512) (431/256) (1055/512))) (by decide +kernel)

theorem part1876 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, false), (3, false), (6, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (481/256) (795/512) (489/256))) (by decide +kernel)

theorem part1877 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, false), (3, false), (6, false), (1, true)]) :=
  sound _ (.leaf false (.grouped (481/256) (781/512) (1069/512))) (by decide +kernel)

theorem part1878 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, false), (3, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (481/256) (855/512) (1043/512))) (by decide +kernel)

theorem part1879 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, false), (3, true), (1, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (425/256) (431/256) (535/256))) (by decide +kernel)

theorem part1880 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, false), (3, true), (1, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (865/512) (431/256) (1069/512))) (by decide +kernel)

theorem part1881 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, false), (3, true), (1, true), (6, false), (0, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (215/128) (749/512) (1057/512))) (by decide +kernel)

theorem part1882 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, false), (3, true), (1, true), (6, false), (0, false), (3, true)]) :=
  sound _ (.leaf false (.grouped (845/512) (837/512) (553/256))) (by decide +kernel)

theorem part1883 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, false), (3, true), (1, true), (6, false), (0, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (437/256) (749/512) (527/256))) (by decide +kernel)

theorem part1884 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, false), (3, true), (1, true), (6, false), (0, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (835/512) (813/512) (1087/512))) (by decide +kernel)

theorem part1885 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, false), (3, true), (1, true), (6, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (857/512) (449/256) (31/16))) (by decide +kernel)

theorem part1886 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, false), (3, true), (1, true), (6, true), (4, true)]) :=
  sound _ (.leaf false (.grouped (845/512) (417/256) (67/32))) (by decide +kernel)

theorem part1887 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, true), (0, false), (1, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (873/512) (799/512) (265/128))) (.leaf false (.grouped (873/512) (771/512) (1081/512)))) (by decide +kernel)

theorem part1888 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, true), (0, false), (1, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (955/512) (825/512) (525/256))) (by decide +kernel)

theorem part1889 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, true), (0, false), (1, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (401/256) (777/512) (551/256))) (by decide +kernel)

theorem part1890 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, true), (0, true), (1, false)]) :=
  sound _ (.split 1 (.leaf false (.grouped (111/64) (799/512) (529/256))) (.leaf false (.grouped (113/64) (803/512) (531/256)))) (by decide +kernel)

theorem part1891 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, true), (0, true), (1, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (485/256) (825/512) (1047/512))) (by decide +kernel)

theorem part1892 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, false), (1, true), (2, true), (0, true), (1, true), (3, true)]) :=
  sound _ (.leaf false (.grouped (801/512) (761/512) (1083/512))) (by decide +kernel)

theorem part1893 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, true), (6, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (59/32) (893/512) (969/512))) (by decide +kernel)

theorem part1894 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, true), (6, false), (1, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.secondMoment (415/256))) (.leaf false (.secondMoment (413/256)))) (.leaf false (.grouped (55/32) (831/512) (61/32)))) (by decide +kernel)

theorem part1895 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, true), (6, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (55/32) (959/512) (959/512))) (by decide +kernel)

theorem part1896 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, false), (2, true), (0, true), (5, true), (6, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (873/512) (859/512) (489/256))) (.leaf false (.grouped (111/64) (923/512) (489/256)))) (by decide +kernel)

theorem part1897 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, false), (3, false), (6, false), (6, false), (5, false), (6, false), (1, false)]) :=
  sound _ (.leaf false (.secondMoment (127/64))) (by decide +kernel)

theorem part1898 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, false), (3, false), (6, false), (6, false), (5, false), (6, false), (1, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (243/128) (413/256) (1023/512))) (.split 0 (.leaf false (.grouped (975/512) (201/128) (255/128))) (.leaf false (.grouped (1021/512) (193/128) (1017/512))))) (by decide +kernel)

theorem part1899 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, false), (3, false), (6, false), (6, false), (5, false), (6, true)]) :=
  sound _ (.split 0 (.leaf true (.grouped (979/512) (803/512) (1025/512))) (.split 0 (.leaf true (.grouped (1009/512) (815/512) (1023/512))) (.leaf true (.grouped (245/128) (791/512) (1051/512))))) (by decide +kernel)

theorem part1900 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, false), (3, false), (6, false), (6, false), (5, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (1005/512) (51/32) (959/512))) (by decide +kernel)

theorem part1901 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, false), (3, false), (6, false), (6, false), (5, true), (1, true), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (983/512) (809/512) (1027/512))) (.leaf false (.grouped (967/512) (793/512) (2/1)))) (by decide +kernel)

theorem part1902 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, false), (3, false), (6, false), (6, false), (5, true), (1, true), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (491/256) (777/512) (1053/512))) (.leaf false (.grouped (249/128) (777/512) (525/256)))) (by decide +kernel)

theorem part1903 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, false), (3, false), (6, false), (6, true), (5, false)]) :=
  sound _ (.split 4 (.split 0 (.leaf true (.grouped (979/512) (27/16) (969/512))) (.split 0 (.leaf true (.grouped (1009/512) (811/512) (969/512))) (.leaf false (.grouped (245/128) (395/256) (1029/512))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1904 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, false), (3, false), (6, false), (6, true), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (255/128) (893/512) (513/256))) (.split 1 (.leaf false (.grouped (243/128) (811/512) (1057/512))) (.split 0 (.leaf false (.grouped (957/512) (51/32) (133/64))) (.leaf false (.grouped (987/512) (97/64) (265/128)))))) (by decide +kernel)

theorem part1905 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, false), (3, false), (6, true)]) :=
  sound _ (.split 1 (.leaf true (.secondMoment (505/256))) (.split 0 (.split 0 (.leaf true (.grouped (977/512) (905/512) (1039/512))) (.leaf true (.grouped (971/512) (221/128) (1065/512)))) (.split 2 (.leaf false (.grouped (987/512) (453/256) (533/256))) (.leaf false (.grouped (979/512) (425/256) (1075/512)))))) (by decide +kernel)

theorem part1906 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, false), (3, true), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.split 5 (.leaf false (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1907 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, false), (3, true), (5, true), (6, false), (6, false)]) :=
  sound _ (.split 1 (.leaf true (.firstMoment (391/256))) (.split 4 (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1908 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, false), (3, true), (5, true), (6, false), (6, true)]) :=
  sound _ (.split 5 (.leaf true (.firstMoment (3/2))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1909 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, false), (3, true), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1910 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, true), (6, false), (0, false)]) :=
  sound _ (.split 6 (.leaf true (.secondMoment (417/256))) (.leaf true (.grouped (113/64) (857/512) (981/512)))) (by decide +kernel)

theorem part1911 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, true), (6, false), (0, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (907/512) (829/512) (935/512))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1912 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, true), (6, false), (0, true), (6, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.grouped (913/512) (427/256) (503/256))) (.leaf true (.grouped (119/64) (859/512) (509/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1913 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, false), (5, true), (6, true)]) :=
  sound _ (.split 1 (.leaf true (.firstMoment (829/512))) (.split 5 (.split 0 (.leaf true (.grouped (7/4) (449/256) (265/128))) (.split 0 (.leaf false (.grouped (921/512) (915/512) (531/256))) (.leaf false (.grouped (117/64) (899/512) (531/256))))) (.leaf false (.secondMoment (431/256))))) (by decide +kernel)

theorem part1914 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, false), (6, false), (6, false), (5, false), (3, false), (0, false)]) :=
  sound _ (.split 0 (.leaf true (.firstMoment (3/2))) (.leaf true (.grouped (1013/512) (755/512) (255/128)))) (by decide +kernel)

theorem part1915 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, false), (6, false), (6, false), (5, false), (3, false), (0, true), (1, false)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1916 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, false), (6, false), (6, false), (5, false), (3, false), (0, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (505/256) (181/128) (521/256))) (.leaf false (.grouped (1057/512) (189/128) (503/256)))) (by decide +kernel)

theorem part1917 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, false), (6, false), (6, false), (5, false), (3, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (491/256) (99/64) (237/128))) (.split 4 (.split 4 (.split 0 (.leaf false (.grouped (975/512) (189/128) (1059/512))) (.leaf false (.grouped (989/512) (189/128) (509/256)))) (.leaf false (.grouped (31/16) (777/512) (941/512)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1918 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, false), (6, false), (6, false), (5, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (1005/512) (809/512) (255/128))) (by decide +kernel)

theorem part1919 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, false), (6, false), (6, false), (5, true), (1, true), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (983/512) (773/512) (513/256))) (.leaf false (.grouped (999/512) (773/512) (511/256)))) (by decide +kernel)

theorem part1920 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, false), (6, false), (6, false), (5, true), (1, true), (0, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (1021/512) (401/256) (1017/512))) (by decide +kernel)

theorem part1921 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, false), (6, false), (6, false), (5, true), (1, true), (0, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (1021/512) (47/32) (255/128))) (by decide +kernel)

theorem part1922 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, false), (6, false), (6, true), (5, false), (3, false)]) :=
  sound _ (.split 0 (.leaf true (.secondMoment (3/2))) (.split 0 (.leaf false (.grouped (1009/512) (367/256) (261/128))) (.leaf false (.grouped (1039/512) (359/256) (521/256))))) (by decide +kernel)

theorem part1923 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, false), (6, false), (6, true), (5, false), (3, true)]) :=
  sound _ (.split 4 (.split 0 (.leaf false (.grouped (121/64) (407/256) (963/512))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1924 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, false), (6, false), (6, true), (5, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (247/128) (823/512) (1019/512))) (by decide +kernel)

theorem part1925 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, false), (6, false), (6, true), (5, true), (1, true), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1005/512) (51/32) (1027/512))) (.leaf false (.grouped (1003/512) (47/32) (511/256)))) (by decide +kernel)

theorem part1926 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, false), (6, false), (6, true), (5, true), (1, true), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1005/512) (765/512) (1027/512))) (.leaf false (.grouped (1035/512) (765/512) (255/128)))) (by decide +kernel)

theorem part1927 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, false), (6, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (241/128) (435/256) (1071/512))) (.split 0 (.split 0 (.leaf false (.grouped (491/256) (405/256) (1073/512))) (.leaf true (.grouped (971/512) (397/256) (1057/512)))) (.split 0 (.leaf false (.grouped (249/128) (397/256) (527/256))) (.leaf false (.grouped (1011/512) (397/256) (1053/512)))))) (by decide +kernel)

theorem part1928 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, true), (6, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (499/256) (417/256) (235/128))) (.leaf false (.grouped (1013/512) (385/256) (937/512)))) (by decide +kernel)

theorem part1929 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, true), (6, false), (0, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (257/128) (385/256) (499/256))) (.leaf false (.grouped (1011/512) (385/256) (249/128)))) (by decide +kernel)

theorem part1930 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, false), (5, true), (6, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (973/512) (217/128) (513/256))) (.leaf false (.grouped (987/512) (217/128) (529/256)))) (by decide +kernel)

theorem part1931 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, true), (5, false), (5, false)]) :=
  sound _ (.split 4 (.split 6 (.split 6 (.split 6 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1932 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, true), (5, false), (5, true), (6, false), (6, false), (5, false)]) :=
  sound _ (.split 3 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (417/256)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1933 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, true), (5, false), (5, true), (6, false), (6, false), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.grouped (899/512) (815/512) (481/256))) (.split 3 (.split 0 (.leaf false (.secondMoment (427/256))) (.leaf false (.grouped (943/512) (779/512) (483/256)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1934 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, true), (5, false), (5, true), (6, false), (6, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf true (.secondMoment (199/128))) (.leaf false (.firstMoment (3/2)))) (.split 4 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2))))) (by decide +kernel)

theorem part1935 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, true), (5, false), (5, true), (6, true)]) :=
  sound _ (.split 5 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1936 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, true), (5, true), (6, false), (0, false)]) :=
  sound _ (.split 5 (.split 6 (.leaf true (.grouped (229/128) (209/128) (959/512))) (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2))))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1937 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, true), (5, true), (6, false), (0, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (907/512) (805/512) (473/256))) (.leaf false (.grouped (889/512) (805/512) (943/512)))) (by decide +kernel)

theorem part1938 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, true), (5, true), (6, false), (0, true), (6, true)]) :=
  sound _ (.split 5 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1939 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, false), (2, true), (3, true), (5, true), (6, true)]) :=
  sound _ (.split 5 (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (57/32) (875/512) (1003/512)))) (by decide +kernel)

theorem part1940 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, false), (4, true), (4, true)]) :=
  sound _ (.split 4 (.split 5 (.leaf true (.firstMoment (3/2))) (.split 5 (.leaf true (.firstMoment (3/2))) (.leaf true (.firstMoment (3/2))))) (.leaf true (.firstMoment (3/2)))) (by decide +kernel)

theorem part1941 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, false), (0, false), (5, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (495/256) (915/512) (65/32))) (by decide +kernel)

theorem part1942 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, false), (0, false), (5, false), (3, true)]) :=
  sound _ (.leaf true (.grouped (885/512) (7/4) (263/128))) (by decide +kernel)

theorem part1943 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, false), (0, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (225/128) (907/512) (127/64))) (by decide +kernel)

theorem part1944 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, false), (0, true), (5, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (1017/512) (915/512) (1041/512))) (by decide +kernel)

theorem part1945 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, false), (0, true), (5, false), (3, true), (6, false)]) :=
  sound _ (.leaf false (.grouped (55/32) (53/32) (255/128))) (by decide +kernel)

theorem part1946 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, false), (0, true), (5, false), (3, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (53/32) (249/128) (1011/512))) (by decide +kernel)

theorem part1947 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, false), (0, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (903/512) (923/512) (509/256))) (by decide +kernel)

theorem part1948 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, false), (3, false), (2, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (491/256) (13/8) (245/128))) (by decide +kernel)

theorem part1949 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, false), (3, false), (2, false), (4, true), (5, false)]) :=
  sound _ (.leaf false (.grouped (121/64) (205/128) (525/256))) (by decide +kernel)

theorem part1950 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, false), (3, false), (2, false), (4, true), (5, true)]) :=
  sound _ (.leaf false (.grouped (123/64) (805/512) (1027/512))) (by decide +kernel)

theorem part1951 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, false), (3, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (1003/512) (201/128) (511/256))) (by decide +kernel)

theorem part1952 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, false), (3, false), (2, true), (1, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (495/256) (415/256) (1029/512))) (by decide +kernel)

theorem part1953 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, false), (3, false), (2, true), (1, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (1017/512) (383/256) (2/1))) (by decide +kernel)

theorem part1954 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, false), (3, true), (5, false), (4, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (407/256) (99/64) (1065/512))) (.leaf false (.grouped (207/128) (99/64) (499/256)))) (.leaf false (.grouped (847/512) (99/64) (527/256)))) (by decide +kernel)

theorem part1955 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, false), (3, true), (5, false), (4, true), (4, false)]) :=
  sound _ (.split 3 (.split 0 (.leaf false (.grouped (893/512) (99/64) (985/512))) (.leaf false (.grouped (983/512) (99/64) (981/512)))) (.leaf false (.secondMoment (465/256)))) (by decide +kernel)

theorem part1956 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, false), (3, true), (5, false), (4, true), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.grouped (909/512) (103/64) (951/512))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1957 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, false), (3, true), (5, true), (0, false), (2, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (847/512) (837/512) (981/512))) (.leaf false (.grouped (215/128) (837/512) (979/512)))) (by decide +kernel)

theorem part1958 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, false), (3, true), (5, true), (0, false), (2, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (847/512) (789/512) (131/64))) (.leaf false (.grouped (215/128) (789/512) (981/512)))) (by decide +kernel)

theorem part1959 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, false), (3, true), (5, true), (0, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (55/32) (837/512) (973/512))) (by decide +kernel)

theorem part1960 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, false), (3, true), (5, true), (0, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (55/32) (789/512) (519/256))) (by decide +kernel)

theorem part1961 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, true), (3, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (475/256) (409/256) (525/256))) (by decide +kernel)

theorem part1962 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, true), (3, false), (4, true), (2, false)]) :=
  sound _ (.leaf false (.grouped (123/64) (815/512) (133/64))) (by decide +kernel)

theorem part1963 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, true), (3, false), (4, true), (2, true)]) :=
  sound _ (.leaf false (.grouped (121/64) (407/256) (269/128))) (by decide +kernel)

theorem part1964 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, true), (3, true), (4, false), (0, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (439/256) (441/256) (1059/512))) (.leaf false (.grouped (223/128) (441/256) (529/256)))) (by decide +kernel)

theorem part1965 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, true), (3, true), (4, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (911/512) (441/256) (1051/512))) (by decide +kernel)

theorem part1966 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, true), (3, true), (4, true), (5, false), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (943/512) (873/512) (261/128))) (.leaf false (.grouped (937/512) (873/512) (489/256)))) (by decide +kernel)

theorem part1967 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, true), (3, true), (4, true), (5, false), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (907/512) (873/512) (243/128))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1968 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, true), (3, true), (4, true), (5, true), (3, false), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (893/512) (887/512) (997/512))) (.leaf false (.grouped (983/512) (887/512) (995/512)))) (by decide +kernel)

theorem part1969 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, true), (3, true), (4, true), (5, true), (3, false), (4, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (929/512) (823/512) (123/64))) (.leaf false (.firstMoment (3/2)))) (by decide +kernel)

theorem part1970 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, true), (3, true), (4, true), (5, true), (3, true), (4, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (885/512) (887/512) (993/512))) (.leaf false (.grouped (911/512) (887/512) (991/512)))) (by decide +kernel)

theorem part1971 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, false), (6, true), (3, true), (4, true), (5, true), (3, true), (4, true)]) :=
  sound _ (.leaf false (.firstMoment (3/2))) (by decide +kernel)

theorem part1972 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, true), (4, false), (3, false)]) :=
  sound _ (.leaf false (.grouped (475/256) (463/256) (1055/512))) (by decide +kernel)

theorem part1973 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, true), (4, false), (3, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (837/512) (447/256) (1041/512))) (by decide +kernel)

theorem part1974 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, true), (4, false), (3, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (847/512) (463/256) (521/256))) (by decide +kernel)

theorem part1975 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, true), (4, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (971/512) (463/256) (1049/512))) (.leaf false (.grouped (1029/512) (463/256) (525/256)))) (by decide +kernel)

theorem part1976 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, true), (4, true), (3, true), (5, false)]) :=
  sound _ (.split 0 (.split 0 (.leaf false (.grouped (449/256) (113/64) (1033/512))) (.leaf false (.grouped (55/32) (115/64) (1033/512)))) (.leaf false (.grouped (899/512) (115/64) (257/128)))) (by decide +kernel)

theorem part1977 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, true), (4, true), (3, true), (5, true), (3, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (911/512) (929/512) (525/256))) (.leaf false (.grouped (937/512) (929/512) (493/256)))) (by decide +kernel)

theorem part1978 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, false), (6, true), (4, true), (3, true), (5, true), (3, true)]) :=
  sound _ (.split 2 (.leaf false (.grouped (107/64) (463/256) (1033/512))) (.split 0 (.leaf false (.grouped (843/512) (909/512) (489/256))) (.leaf false (.grouped (435/256) (973/512) (489/256))))) (by decide +kernel)

theorem part1979 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, true), (6, false), (0, false)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.grouped (219/128) (867/512) (121/64)))) (by decide +kernel)

theorem part1980 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, true), (6, false), (0, true)]) :=
  sound _ (.split 6 (.split 0 (.leaf false (.firstMoment (3/2))) (.leaf false (.firstMoment (3/2)))) (.leaf false (.secondMoment (399/256)))) (by decide +kernel)

theorem part1981 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, true), (6, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (219/128) (959/512) (129/64))) (by decide +kernel)

theorem part1982 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, false), (1, true), (5, true), (6, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (903/512) (959/512) (517/256))) (by decide +kernel)

theorem part1983 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (987/512) (833/512) (131/64))) (by decide +kernel)

theorem part1984 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, false), (1, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (491/256) (829/512) (969/512))) (by decide +kernel)

theorem part1985 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, false), (1, true), (4, true), (5, false), (2, false), (0, false), (6, false)]) :=
  sound _ (.leaf false (.grouped (987/512) (385/256) (1057/512))) (by decide +kernel)

theorem part1986 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, false), (1, true), (4, true), (5, false), (2, false), (0, false), (6, true)]) :=
  sound _ (.leaf false (.grouped (1003/512) (855/512) (523/256))) (by decide +kernel)

theorem part1987 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, false), (1, true), (4, true), (5, false), (2, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (997/512) (773/512) (1025/512))) (by decide +kernel)

theorem part1988 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, false), (1, true), (4, true), (5, false), (2, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (1003/512) (787/512) (1031/512))) (by decide +kernel)

theorem part1989 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, false), (1, true), (4, true), (5, false), (2, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (1029/512) (787/512) (257/128))) (by decide +kernel)

theorem part1990 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, false), (1, true), (4, true), (5, true), (6, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (1003/512) (793/512) (481/256))) (.leaf false (.grouped (1029/512) (793/512) (479/256)))) (by decide +kernel)

theorem part1991 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, false), (1, true), (4, true), (5, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (127/64) (859/512) (1041/512))) (by decide +kernel)

theorem part1992 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, false), (2, false), (5, false), (4, false)]) :=
  sound _ (.leaf false (.grouped (449/256) (27/16) (1027/512))) (by decide +kernel)

theorem part1993 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, false), (2, false), (5, false), (4, true), (6, false), (0, false)]) :=
  sound _ (.leaf false (.grouped (873/512) (797/512) (1025/512))) (by decide +kernel)

theorem part1994 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, false), (2, false), (5, false), (4, true), (6, false), (0, true)]) :=
  sound _ (.leaf false (.grouped (899/512) (861/512) (1023/512))) (by decide +kernel)

theorem part1995 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, false), (2, false), (5, false), (4, true), (6, true)]) :=
  sound _ (.leaf false (.grouped (427/256) (473/256) (1013/512))) (by decide +kernel)

theorem part1996 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, false), (2, false), (5, true)]) :=
  sound _ (.leaf false (.grouped (449/256) (113/64) (263/128))) (by decide +kernel)

theorem part1997 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, false), (2, true), (0, false)]) :=
  sound _ (.leaf false (.grouped (853/512) (425/256) (1061/512))) (by decide +kernel)

theorem part1998 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, false), (2, true), (0, true)]) :=
  sound _ (.leaf false (.grouped (55/32) (425/256) (253/128))) (by decide +kernel)

theorem part1999 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, true), (5, false), (2, false), (6, false), (0, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (853/512) (795/512) (259/128))) (by decide +kernel)

theorem part2000 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, true), (5, false), (2, false), (6, false), (0, false), (1, true), (3, false)]) :=
  sound _ (.leaf false (.grouped (927/512) (781/512) (269/128))) (by decide +kernel)

theorem part2001 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, true), (5, false), (2, false), (6, false), (0, false), (1, true), (3, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (849/512) (781/512) (263/128))) (.leaf false (.grouped (831/512) (749/512) (1049/512)))) (by decide +kernel)

theorem part2002 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, true), (5, false), (2, false), (6, false), (0, true), (1, false)]) :=
  sound _ (.leaf false (.grouped (55/32) (795/512) (129/64))) (by decide +kernel)

theorem part2003 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, true), (5, false), (2, false), (6, false), (0, true), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (873/512) (749/512) (519/256))) (.leaf false (.grouped (443/256) (813/512) (259/128)))) (by decide +kernel)

theorem part2004 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, true), (5, false), (2, false), (6, true), (4, false)]) :=
  sound _ (.leaf false (.grouped (417/256) (855/512) (533/256))) (by decide +kernel)

theorem part2005 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, true), (5, false), (2, false), (6, true), (4, true), (5, false)]) :=
  sound _ (.split 0 (.leaf false (.grouped (873/512) (849/512) (121/64))) (.leaf false (.grouped (899/512) (913/512) (967/512)))) (by decide +kernel)

theorem part2006 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, true), (5, false), (2, false), (6, true), (4, true), (5, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (873/512) (429/256) (977/512))) (.leaf false (.grouped (899/512) (461/256) (61/32)))) (by decide +kernel)

theorem part2007 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, true), (5, false), (2, true), (0, false), (1, false)]) :=
  sound _ (.leaf false (.grouped (853/512) (51/32) (1061/512))) (by decide +kernel)

theorem part2008 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, true), (0, false), (1, false), (2, false), (3, false), (0, true), (4, false), (2, true), (3, true), (1, true), (5, false), (2, true), (0, false), (1, true)]) :=
  sound _ (.split 0 (.leaf false (.grouped (815/512) (761/512) (131/64))) (.leaf false (.grouped (215/128) (761/512) (1045/512)))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120
