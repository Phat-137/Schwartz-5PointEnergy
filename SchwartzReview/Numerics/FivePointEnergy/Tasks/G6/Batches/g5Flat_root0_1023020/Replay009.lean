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

theorem part193 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, false), (6, true), (2, true), (4, false), (5, false), (1, true), (6, true), (6, true), (0, true), (2, true), (0, true), (3, false)]) :=
  sound _ (.split 5 (.split 1 (.leaf true (.secondMoment (479/256))) (.leaf true (.determinant (86308607765/68719476736) (1/1024)))) (.leaf true (.secondMoment (481/256)))) (by decide +kernel)

theorem part194 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, false), (6, true), (2, true), (4, true), (5, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part195 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, false), (6, true), (2, true), (4, true), (5, false), (6, true), (1, true), (4, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part196 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, false), (6, true), (2, true), (4, true), (5, false), (6, true), (1, true), (4, false), (6, true), (3, false)]) :=
  sound _ (.leaf false (.exclude 6)) (by decide +kernel)

theorem part197 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part198 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, false), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part199 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, false), (2, true), (1, true), (5, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part200 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, false), (2, true), (1, true), (5, true), (2, true), (4, false), (5, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 3 (.leaf true (.firstMoment (903/512))) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.split 3 (.leaf true (.firstMoment (1671/1024))) (.split 0 (.split 0 (.leaf false (.secondMoment (59/32))) (.leaf false (.secondMoment (471/256)))) (.split 5 (.split 3 (.split 0 (.leaf false (.firstMoment (231/128))) (.leaf false (.secondMoment (467/256)))) (.split 0 (.leaf false (.secondMoment (59/32))) (.leaf false (.secondMoment (59/32))))) (.leaf false (.secondMoment (29/16)))))) (.split 3 (.split 3 (.leaf true (.secondMoment (459/256))) (.split 0 (.split 0 (.leaf false (.firstMoment (1825/1024))) (.leaf false (.secondMoment (231/128)))) (.split 0 (.leaf false (.secondMoment (231/128))) (.leaf false (.secondMoment (231/128)))))) (.split 0 (.split 3 (.split 6 (.leaf false (.secondMoment (59/32))) (.split 0 (.leaf false (.secondMoment (59/32))) (.leaf false (.secondMoment (59/32))))) (.split 6 (.leaf false (.secondMoment (477/256))) (.split 0 (.leaf false (.secondMoment (477/256))) (.leaf false (.secondMoment (477/256)))))) (.split 3 (.split 6 (.leaf false (.secondMoment (473/256))) (.split 0 (.leaf false (.secondMoment (59/32))) (.leaf false (.secondMoment (59/32))))) (.split 6 (.leaf false (.secondMoment (477/256))) (.split 0 (.leaf false (.secondMoment (477/256))) (.leaf false (.secondMoment (477/256)))))))))))))) (by decide +kernel)

theorem part201 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, false), (2, true), (1, true), (5, true), (2, true), (4, false), (5, true)]) :=
  sound _ (.split 3 (.leaf true (.firstMoment (105/64))) (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (231/128))) (.split 3 (.leaf false (.secondMoment (227/128))) (.split 0 (.leaf false (.secondMoment (459/256))) (.leaf false (.secondMoment (115/64)))))))))) (by decide +kernel)

theorem part202 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, false), (2, true), (1, true), (5, true), (2, true), (4, true), (5, false), (0, false)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 3 (.leaf false (.empty)) (.split 3 (.leaf false (.exclude 6)) (.split 4 (.split 2 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.secondMoment (473/256))) (.split 3 (.leaf true (.secondMoment (117/64))) (.split 6 (.leaf false (.secondMoment (241/128))) (.split 0 (.leaf false (.secondMoment (241/128))) (.leaf false (.secondMoment (241/128)))))))) (.split 6 (.leaf true (.secondMoment (497/256))) (.leaf true (.secondMoment (499/256))))))))))) (by decide +kernel)

theorem part203 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, false), (2, true), (1, true), (5, true), (2, true), (4, true), (5, false), (0, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 3 (.leaf false (.exclude 6)) (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 3 (.split 0 (.leaf true (.secondMoment (115/64))) (.split 3 (.leaf true (.secondMoment (57/32))) (.split 5 (.split 4 (.split 0 (.leaf false (.secondMoment (225/128))) (.leaf false (.secondMoment (225/128)))) (.leaf false (.secondMoment (427/256)))) (.leaf false (.secondMoment (451/256)))))) (.split 4 (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.split 3 (.split 0 (.leaf false (.secondMoment (465/256))) (.leaf false (.secondMoment (465/256)))) (.split 6 (.leaf false (.secondMoment (483/256))) (.split 0 (.leaf false (.secondMoment (241/128))) (.leaf false (.secondMoment (241/128)))))) (.split 3 (.split 6 (.leaf false (.secondMoment (239/128))) (.split 0 (.leaf false (.secondMoment (477/256))) (.leaf false (.secondMoment (477/256))))) (.split 6 (.leaf false (.secondMoment (483/256))) (.split 0 (.leaf false (.secondMoment (483/256))) (.leaf false (.secondMoment (483/256))))))))) (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.split 6 (.leaf false (.secondMoment (495/256))) (.split 0 (.leaf false (.secondMoment (31/16))) (.leaf false (.secondMoment (495/256))))) (.split 6 (.split 0 (.leaf false (.secondMoment (123/64))) (.leaf false (.secondMoment (491/256)))) (.split 0 (.leaf false (.secondMoment (247/128))) (.leaf false (.secondMoment (493/256))))))))))))))) (by decide +kernel)

theorem part204 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, false), (2, true), (1, true), (5, true), (2, true), (4, true), (5, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 3 (.leaf false (.exclude 6)) (.split 3 (.leaf true (.secondMoment (447/256))) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf true (.secondMoment (113/64))) (.split 0 (.leaf false (.secondMoment (449/256))) (.split 0 (.leaf false (.secondMoment (7/4))) (.leaf false (.secondMoment (7/4)))))))))))) (by decide +kernel)

theorem part205 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, true), (5, false), (1, true), (4, false), (0, false), (3, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part206 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, true), (5, false), (1, true), (4, false), (0, false), (3, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part207 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, true), (5, false), (1, true), (4, false), (0, false), (3, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part208 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, true), (5, false), (1, true), (4, false), (0, false), (3, true), (2, false), (6, true), (6, true), (2, false), (0, false), (3, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part209 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, true), (5, false), (1, true), (4, false), (0, false), (3, true), (2, false), (6, true), (6, true), (2, false), (0, false), (3, true), (4, false)]) :=
  sound _ (.split 2 (.split 5 (.split 1 (.split 1 (.split 6 (.leaf false (.exclude 5)) (.leaf false (.determinant (42558249655/34359738368) (3/1024)))) (.leaf false (.determinant (85536725351/68719476736) (1/512)))) (.leaf false (.determinant (21623806029/17179869184) (1/512)))) (.split 1 (.split 3 (.leaf true (.firstMoment (237/128))) (.split 0 (.split 3 (.leaf true (.firstMoment (1905/1024))) (.split 5 (.split 1 (.split 6 (.leaf false (.exclude 5)) (.leaf false (.determinant (42458095229/34359738368) (1/256)))) (.leaf false (.determinant (42598062989/34359738368) (3/1024)))) (.split 4 (.split 0 (.leaf false (.secondMoment (241/128))) (.leaf false (.secondMoment (241/128)))) (.split 1 (.split 0 (.leaf false (.secondMoment (245/128))) (.leaf false (.secondMoment (491/256)))) (.leaf false (.determinant (42582056465/34359738368) (3/1024))))))) (.split 3 (.split 5 (.split 1 (.split 6 (.leaf false (.exclude 5)) (.leaf false (.determinant (84917163715/68719476736) (1/256)))) (.leaf false (.determinant (85196098845/68719476736) (3/1024)))) (.split 4 (.split 1 (.leaf false (.secondMoment (119/64))) (.split 0 (.leaf false (.secondMoment (15/8))) (.leaf false (.secondMoment (15/8))))) (.split 1 (.split 1 (.leaf false (.secondMoment (489/256))) (.leaf false (.determinant (84923921075/68719476736) (3/1024)))) (.leaf false (.determinant (42578194853/34359738368) (3/1024)))))) (.split 5 (.split 1 (.split 6 (.leaf false (.exclude 5)) (.leaf false (.determinant (2653031887/2147483648) (1/256)))) (.leaf false (.determinant (85194696117/68719476736) (3/1024)))) (.split 4 (.split 1 (.leaf false (.secondMoment (239/128))) (.split 0 (.leaf false (.secondMoment (241/128))) (.leaf false (.secondMoment (481/256))))) (.split 1 (.split 1 (.leaf false (.secondMoment (123/64))) (.leaf false (.determinant (42469598675/34359738368) (3/1024)))) (.leaf false (.determinant (85183484795/68719476736) (3/1024))))))))) (.split 5 (.leaf false (.determinant (10681348363/8589934592) (1/512))) (.split 4 (.split 5 (.leaf false (.determinant (85166942041/68719476736) (3/1024))) (.split 4 (.split 0 (.leaf false (.secondMoment (251/128))) (.split 2 (.leaf false (.determinant (85564662637/68719476736) (3/1024))) (.leaf false (.determinant (85395146587/68719476736) (3/1024))))) (.leaf false (.determinant (85072358685/68719476736) (3/1024))))) (.leaf false (.determinant (85196713583/68719476736) (3/1024))))))) (.split 5 (.split 1 (.split 1 (.split 6 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.determinant (42742992845/34359738368) (3/1024))) (.leaf false (.determinant (21322201171/17179869184) (3/1024))))) (.leaf false (.determinant (42585258117/34359738368) (1/512)))) (.leaf false (.determinant (21528523553/17179869184) (1/512)))) (.split 1 (.split 3 (.leaf true (.firstMoment (1895/1024))) (.split 0 (.split 3 (.leaf true (.firstMoment (119/64))) (.split 5 (.split 1 (.split 6 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.determinant (84750789091/68719476736) (1/256))) (.leaf false (.determinant (85297110793/68719476736) (3/1024))))) (.leaf false (.determinant (84838280263/68719476736) (3/1024)))) (.split 4 (.split 0 (.leaf false (.secondMoment (241/128))) (.leaf false (.secondMoment (241/128)))) (.split 1 (.split 0 (.leaf false (.secondMoment (245/128))) (.leaf false (.secondMoment (491/256)))) (.leaf false (.determinant (10601251619/8589934592) (3/1024))))))) (.split 3 (.split 5 (.split 1 (.split 6 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.determinant (42641078973/34359738368) (1/256))) (.leaf false (.determinant (85087929013/68719476736) (1/256))))) (.leaf false (.determinant (84838254091/68719476736) (3/1024)))) (.split 4 (.split 0 (.leaf false (.secondMoment (15/8))) (.leaf false (.secondMoment (479/256)))) (.split 1 (.split 0 (.leaf false (.secondMoment (61/32))) (.leaf false (.secondMoment (61/32)))) (.leaf false (.determinant (84802409773/68719476736) (3/1024)))))) (.split 5 (.split 1 (.split 6 (.leaf false (.exclude 5)) (.split 2 (.leaf false (.determinant (85259911825/68719476736) (1/256))) (.leaf false (.determinant (85065263835/68719476736) (1/256))))) (.leaf false (.determinant (84835778355/68719476736) (3/1024)))) (.split 4 (.split 0 (.leaf false (.secondMoment (481/256))) (.leaf false (.secondMoment (481/256)))) (.split 1 (.split 0 (.leaf false (.secondMoment (491/256))) (.leaf false (.secondMoment (491/256)))) (.leaf false (.determinant (42413972013/34359738368) (3/1024))))))))) (.split 5 (.leaf false (.determinant (42548000007/34359738368) (1/512))) (.split 4 (.split 3 (.leaf true (.firstMoment (1969/1024))) (.split 0 (.split 5 (.leaf false (.determinant (85181101651/68719476736) (3/1024))) (.split 0 (.leaf false (.secondMoment (499/256))) (.leaf false (.secondMoment (249/128))))) (.split 6 (.split 6 (.leaf false (.exclude 5)) (.leaf false (.determinant (85179694541/68719476736) (3/1024)))) (.leaf false (.determinant (10627934301/8589934592) (3/1024)))))) (.leaf false (.determinant (42425268885/34359738368) (3/1024)))))))) (by decide +kernel)

theorem part210 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, true), (5, false), (1, true), (4, false), (0, false), (3, true), (2, false), (6, true), (6, true), (2, false), (0, false), (3, true), (4, true)]) :=
  sound _ (.split 3 (.leaf false (.exclude 6)) (.split 2 (.split 5 (.split 6 (.leaf false (.exclude 5)) (.leaf false (.determinant (42909377929/34359738368) (1/512)))) (.split 1 (.split 5 (.leaf false (.determinant (42679507235/34359738368) (1/512))) (.split 1 (.split 2 (.leaf false (.determinant (85403694407/68719476736) (3/1024))) (.leaf false (.determinant (85232613045/68719476736) (3/1024)))) (.leaf false (.determinant (85492760849/68719476736) (1/512))))) (.split 5 (.leaf false (.determinant (86060205703/68719476736) (1/512))) (.split 4 (.leaf false (.determinant (21389831471/17179869184) (1/512))) (.leaf false (.determinant (85593922903/68719476736) (1/512))))))) (.split 5 (.split 6 (.leaf false (.exclude 5)) (.leaf false (.determinant (1334916375/1073741824) (1/512)))) (.split 1 (.split 1 (.split 0 (.split 5 (.leaf false (.determinant (42828609167/34359738368) (1/512))) (.split 2 (.leaf false (.determinant (85470521239/68719476736) (3/1024))) (.leaf false (.determinant (42639130367/34359738368) (3/1024))))) (.split 5 (.leaf false (.determinant (85468764011/68719476736) (1/512))) (.split 4 (.split 2 (.leaf false (.determinant (42702038583/34359738368) (3/1024))) (.leaf false (.determinant (21302679741/17179869184) (3/1024)))) (.leaf false (.determinant (42784360861/34359738368) (1/512)))))) (.leaf false (.determinant (84823042551/68719476736) (1/512)))) (.split 5 (.leaf false (.determinant (85718019615/68719476736) (1/512))) (.split 4 (.leaf false (.determinant (1331642849/1073741824) (1/512))) (.split 0 (.leaf false (.determinant (42807657701/34359738368) (1/512))) (.leaf true (.determinant (85616707375/68719476736) (1/512)))))))))) (by decide +kernel)

theorem part211 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, true), (5, false), (1, true), (4, false), (0, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part212 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, true), (5, false), (1, true), (4, false), (0, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part213 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, true), (5, false), (1, true), (4, false), (0, true), (2, false), (6, true), (6, true), (2, false), (0, false), (3, false)]) :=
  sound _ (.leaf false (.empty)) (by decide +kernel)

theorem part214 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, true), (5, false), (1, true), (4, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part215 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, true), (5, false), (1, true), (4, true), (2, false), (6, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part216 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, true), (1, true), (6, true), (2, true), (6, true), (5, false), (1, true), (4, true), (2, false), (6, true), (6, true), (3, false)]) :=
  sound _ (.leaf false (.exclude 6)) (by decide +kernel)

theorem part217 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, true), (4, false), (3, false)]) :=
  sound _ (.leaf false (.exclude 6)) (by decide +kernel)

theorem part218 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, true), (4, false), (3, true), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part219 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, true), (4, false), (3, true), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part220 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, true), (4, false), (3, true), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part221 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, true), (4, false), (3, true), (6, false), (2, true), (2, true), (1, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part222 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, true), (4, false), (3, true), (6, false), (2, true), (2, true), (1, true), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part223 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, true), (4, false), (3, true), (6, false), (2, true), (2, true), (1, true), (2, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 4 (.split 5 (.split 0 (.leaf false (.secondMoment (251/128))) (.leaf true (.secondMoment (497/256)))) (.leaf true (.secondMoment (15/8)))) (.leaf true (.firstMoment (493/256)))))) (by decide +kernel)

theorem part224 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, true), (4, true)]) :=
  sound _ (.leaf false (.exclude 6)) (by decide +kernel)

theorem part225 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, true), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part226 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, true), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part227 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, true), (6, false), (2, true), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.firstMoment (1727/1024))) (.leaf false (.secondMoment (221/128))))) (by decide +kernel)

theorem part228 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, false), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part229 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, false), (2, true), (2, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part230 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, false), (2, true), (2, true), (1, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part231 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, false), (2, true), (2, true), (1, true)]) :=
  sound _ (.split 2 (.leaf false (.exclude 5)) (.split 1 (.leaf false (.exclude 5)) (.split 0 (.leaf false (.secondMoment (485/256))) (.leaf false (.secondMoment (479/256)))))) (by decide +kernel)

theorem part232 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, false)]) :=
  sound _ (.leaf true (.firstMoment (3/2))) (by decide +kernel)

theorem part233 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part234 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, false), (6, false)]) :=
  sound _ (.leaf false (.exclude 5)) (by decide +kernel)

theorem part235 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, false), (6, true), (3, false), (2, false)]) :=
  sound _ (.leaf false (.grouped (1057/512) (361/256) (1025/512))) (by decide +kernel)

theorem part236 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, true), (4, false), (5, false), (6, true), (1, false), (3, true), (6, true), (2, false), (6, true), (3, false), (2, true)]) :=
  sound _ (.split 1 (.leaf false (.secondMoment (459/256))) (.split 0 (.leaf false (.grouped (1043/512) (347/256) (1033/512))) (.leaf false (.grouped (133/64) (347/256) (511/256))))) (by decide +kernel)
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020
