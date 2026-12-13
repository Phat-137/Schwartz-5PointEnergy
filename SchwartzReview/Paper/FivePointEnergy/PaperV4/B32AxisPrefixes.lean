module

public import FivePointEnergy.PaperV4.B32Signs
public import FivePointEnergy.PaperV4.PairedPrefixes
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

@[expose] public section
noncomputable section
namespace FivePointEnergy.PaperV4

open FivePointEnergy.Tasks.G3.PaperCube

/-! Coefficient prefix sums of the two axis restrictions needed by
Lemma 6.9. Each restricted derivative uses four free variables. -/

set_option maxHeartbeats 6000000
set_option maxRecDepth 4096

private def axisDPosTable : List (PrefixContribution 4 6) := [
  .pair 487853309244211200 ![0, 0, 0, 0] ![0, 0, 0, 2],
  .pair 2035421830918963200 ![0, 0, 0, 0] ![0, 1, 0, 0],
  .pair 60981663655526400 ![0, 0, 0, 0] ![0, 1, 0, 2],
  .pair 1492568110006272000 ![0, 0, 1, 0] ![0, 1, 1, 0],
  .pair 20502455884185600 ![0, 0, 1, 0] ![0, 1, 1, 2],
  .pair 407606442275635200 ![0, 0, 2, 0] ![0, 1, 2, 0],
  .pair 45680032323993600 ![0, 0, 2, 0] ![0, 1, 3, 0],
  .pair 6279112263991296 ![0, 2, 0, 0] ![0, 3, 0, 0],
  .pair 35871566856192 ![0, 2, 0, 2] ![0, 3, 0, 2],
  .pair 2586519231528960 ![0, 2, 1, 0] ![0, 3, 1, 0],
  .pair 12060268167168 ![0, 2, 1, 0] ![0, 3, 1, 2],
  .pair 239768495456256 ![0, 2, 2, 0] ![0, 3, 2, 0],
  .pair 26870607249408 ![0, 2, 2, 0] ![0, 3, 3, 0],
  .pair 2989297238016 ![0, 4, 0, 0] ![0, 5, 0, 0],
  .pair 1005022347264 ![0, 4, 1, 0] ![0, 5, 1, 0],
  .pair 1673383418353680384 ![1, 0, 0, 0] ![1, 1, 0, 0],
  .pair 9559772567175168 ![1, 0, 0, 2] ![1, 1, 0, 2],
  .pair 689307375202467840 ![1, 0, 1, 0] ![1, 1, 1, 0],
  .pair 3214061466550272 ![1, 0, 1, 0] ![1, 1, 1, 2],
  .pair 63898304039092224 ![1, 0, 2, 0] ![1, 1, 2, 0],
  .pair 7161016831967232 ![1, 0, 2, 0] ![1, 1, 3, 0],
  .pair 1593295427862528 ![1, 2, 0, 0] ![1, 3, 0, 0],
  .pair 535676911091712 ![1, 2, 1, 0] ![1, 3, 1, 0],
  .pair 377231423821578240 ![2, 0, 0, 0] ![2, 1, 0, 0],
  .pair 942189123207168 ![2, 0, 0, 2] ![2, 1, 0, 2],
  .pair 139315492593598464 ![2, 0, 1, 0] ![2, 1, 1, 0],
  .pair 316770481078272 ![2, 0, 1, 0] ![2, 1, 1, 2],
  .pair 6297669388468224 ![2, 0, 2, 0] ![2, 1, 2, 0],
  .pair 705773293535232 ![2, 0, 2, 0] ![2, 1, 3, 0],
  .pair 157031520534528 ![2, 2, 0, 0] ![2, 3, 0, 0],
  .pair 52795080179712 ![2, 2, 1, 0] ![2, 3, 1, 0],
  .pair 41848900222451712 ![3, 0, 0, 0] ![3, 1, 0, 0],
  .pair 14069888867893248 ![3, 0, 1, 0] ![3, 1, 1, 0],
  .pair 2062265515769856 ![4, 0, 0, 0] ![4, 1, 0, 0],
  .pair 693347888922624 ![4, 0, 1, 0] ![4, 1, 1, 0],
  .single 210511800576665190400 ![0, 0, 0, 0],
  .single 42262235553831321600 ![0, 0, 1, 0],
  .single 6905493433457049600 ![0, 0, 2, 0],
  .single 276392081558077440 ![0, 2, 0, 0],
  .single 1079033223708672 ![0, 2, 0, 2],
  .single 116053353795944448 ![0, 2, 1, 0],
  .single 19679160028889088 ![0, 2, 2, 0],
  .single 147963770830848 ![0, 4, 0, 0],
  .single 824633720832 ![0, 4, 0, 2],
  .single 53643067785216 ![0, 4, 1, 0],
  .single 9186532392960 ![0, 4, 2, 0],
  .single 34359738368 ![0, 6, 0, 0],
  .single 137419608834608988160 ![1, 0, 0, 0],
  .single 287562354118361088 ![1, 0, 0, 2],
  .single 30928218786619195392 ![1, 0, 1, 0],
  .single 5244496147698941952 ![1, 0, 2, 0],
  .single 116371230499536896 ![1, 2, 0, 0],
  .single 439529773203456 ![1, 2, 0, 2],
  .single 28591755129520128 ![1, 2, 1, 0],
  .single 4896421765447680 ![1, 2, 2, 0],
  .single 27470610825216 ![1, 4, 0, 0],
  .single 34047972529800216576 ![2, 0, 0, 0],
  .single 86908824295833600 ![2, 0, 0, 2],
  .single 6858065241805160448 ![2, 0, 1, 0],
  .single 1169333637879693312 ![2, 0, 2, 0],
  .single 18790197713960960 ![2, 2, 0, 0],
  .single 43319040147456 ![2, 2, 0, 2],
  .single 2817937404592128 ![2, 2, 1, 0],
  .single 482580029767680 ![2, 2, 2, 0],
  .single 2707440009216 ![2, 4, 0, 0],
  .single 4692037362656477184 ![3, 0, 0, 0],
  .single 11544524199297024 ![3, 0, 0, 2],
  .single 750980318323802112 ![3, 0, 1, 0],
  .single 128607577933086720 ![3, 0, 2, 0],
  .single 1443065524912128 ![3, 2, 0, 0],
  .single 391458588337897472 ![4, 0, 0, 0],
  .single 568900831936512 ![4, 0, 0, 2],
  .single 37007443571245056 ![4, 0, 1, 0],
  .single 6337633047183360 ![4, 0, 2, 0],
  .single 71112603992064 ![4, 2, 0, 0],
  .single 18951508963885056 ![5, 0, 0, 0],
  .single 622605663076352 ![6, 0, 0, 0]]

private theorem axisDPos_eval_eq (a b c d : ℝ) :
    B32AxisD a b c d true true = (16 * 2 / 512^8 : ℝ) *
      (axisDPosTable.map (PrefixContribution.evaluate ![a,b,c,d])).sum := by
  simp [B32AxisD, width, height, signed, axisDPosTable, PrefixContribution.evaluate, Fin.prod_univ_four]
  ring

private theorem axisDPos (a b c d : ℝ)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (hd : d ∈ UnitInterval) :
    0 ≤ B32AxisD a b c d true true := by
  rw [axisDPos_eval_eq]
  refine mul_nonneg (by positivity) (nonneg_of_paired_prefixes axisDPosTable (by decide +kernel) ![a,b,c,d] ?_)
  intro k
  fin_cases k <;> assumption

private def axisEPosTable : List (PrefixContribution 4 6) := [
  .pair 3739278070830167040 ![0, 0, 0, 0] ![0, 0, 0, 2],
  .pair 58838311693666971648 ![0, 0, 0, 0] ![0, 0, 1, 0],
  .pair 14853827200008835584 ![0, 0, 0, 0] ![0, 0, 2, 0],
  .pair 295239652557889536 ![0, 1, 0, 0] ![0, 1, 0, 2],
  .pair 161993716526573568 ![0, 1, 1, 0] ![0, 1, 1, 2],
  .pair 1208571306425892864 ![0, 1, 1, 0] ![0, 1, 2, 0],
  .pair 31636451622956544 ![0, 1, 1, 0] ![0, 1, 2, 2],
  .pair 532842495143841792 ![0, 1, 1, 0] ![0, 1, 3, 0],
  .pair 3545464406020992 ![0, 1, 1, 0] ![0, 1, 3, 2],
  .pair 100206253474629120 ![0, 1, 1, 0] ![0, 1, 4, 0],
  .pair 6738006699156096 ![0, 1, 1, 0] ![0, 1, 5, 0],
  .pair 5246518884827136 ![0, 2, 0, 0] ![0, 3, 0, 0],
  .pair 2878688840122368 ![0, 2, 1, 0] ![0, 3, 1, 0],
  .pair 562191560146944 ![0, 2, 2, 0] ![0, 3, 2, 0],
  .pair 63004226568192 ![0, 2, 3, 0] ![0, 3, 3, 0],
  .pair 19384927185426776064 ![1, 0, 0, 0] ![1, 0, 1, 0],
  .pair 9776019313340227584 ![1, 0, 0, 0] ![1, 0, 2, 0],
  .pair 2191176742645223424 ![1, 0, 0, 0] ![1, 0, 3, 0],
  .pair 184172183110266624 ![1, 0, 0, 0] ![1, 0, 4, 0],
  .pair 1910533688948312064 ![2, 0, 0, 0] ![2, 0, 1, 0],
  .pair 963501903478243584 ![2, 0, 0, 0] ![2, 0, 2, 0],
  .pair 215957323193399424 ![2, 0, 0, 0] ![2, 0, 3, 0],
  .pair 18151585354617624 ![2, 0, 0, 0] ![2, 0, 4, 0],
  .single 25891641898949503488 ![0, 0, 0, 0],
  .single 1364423375123407872 ![0, 0, 1, 2],
  .single 688092822799304832 ![0, 0, 2, 2],
  .single 924466923081321984 ![0, 0, 3, 0],
  .single 154227701661913152 ![0, 0, 3, 2],
  .single 1167446045330064864 ![0, 0, 4, 0],
  .single 12963104234514252 ![0, 0, 4, 2],
  .single 219827468559967632 ![0, 0, 5, 0],
  .single 12317918496894738 ![0, 0, 6, 0],
  .single 10753273304027455488 ![0, 1, 0, 0],
  .single 678855433852657152 ![0, 1, 1, 0],
  .single 156528684832522240 ![0, 2, 0, 0],
  .single 223320927323160576 ![0, 2, 1, 0],
  .single 78221632026230784 ![0, 2, 2, 0],
  .single 13640415052013568 ![0, 2, 3, 0],
  .single 1151796016949760 ![0, 2, 4, 0],
  .single 21589174609696022784 ![1, 0, 0, 0],
  .single 4194591848419295232 ![1, 1, 0, 0],
  .single 2301511727677833216 ![1, 1, 1, 0],
  .single 449472152337481728 ![1, 1, 2, 0],
  .single 50371879141269504 ![1, 1, 3, 0],
  .single 2127779228359463784 ![2, 0, 0, 0],
  .single 413409292752863232 ![2, 1, 0, 0],
  .single 226831684699017216 ![2, 1, 1, 0],
  .single 44298938090953728 ![2, 1, 2, 0],
  .single 4964536165365504 ![2, 1, 3, 0]]

private theorem axisEPos_eval_eq (a b c e : ℝ) :
    B32AxisE a b c e true = (16 * 2 / 512^8 : ℝ) *
      (axisEPosTable.map (PrefixContribution.evaluate ![a,b,c,e])).sum := by
  simp [B32AxisE, width, height, signed, axisEPosTable, PrefixContribution.evaluate, Fin.prod_univ_four]
  ring

private theorem axisEPos (a b c e : ℝ)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (he : e ∈ UnitInterval) :
    0 ≤ B32AxisE a b c e true := by
  rw [axisEPos_eval_eq]
  refine mul_nonneg (by positivity) (nonneg_of_paired_prefixes axisEPosTable (by decide +kernel) ![a,b,c,e] ?_)
  intro k
  fin_cases k <;> assumption

private def axisDNegTable : List (PrefixContribution 4 6) := [
  .pair 487853309244211200 ![0, 0, 0, 0] ![0, 0, 0, 2],
  .single 212608204071239680000 ![0, 0, 0, 0],
  .single 43775306119721779200 ![0, 0, 1, 0],
  .single 7358779908056678400 ![0, 0, 2, 0],
  .single 2035421830918963200 ![0, 1, 0, 0],
  .single 60981663655526400 ![0, 1, 0, 2],
  .single 1492568110006272000 ![0, 1, 1, 0],
  .single 20502455884185600 ![0, 1, 1, 2],
  .single 407606442275635200 ![0, 1, 2, 0],
  .single 45680032323993600 ![0, 1, 3, 0],
  .single 282671193822068736 ![0, 2, 0, 0],
  .single 1114904790564864 ![0, 2, 0, 2],
  .single 118651933295640576 ![0, 2, 1, 0],
  .single 19945799131594752 ![0, 2, 2, 0],
  .single 6279112263991296 ![0, 3, 0, 0],
  .single 35871566856192 ![0, 3, 0, 2],
  .single 2586519231528960 ![0, 3, 1, 0],
  .single 12060268167168 ![0, 3, 1, 2],
  .single 239768495456256 ![0, 3, 2, 0],
  .single 26870607249408 ![0, 3, 3, 0],
  .single 150953068068864 ![0, 4, 0, 0],
  .single 824633720832 ![0, 4, 0, 2],
  .single 54648090132480 ![0, 4, 1, 0],
  .single 9186532392960 ![0, 4, 2, 0],
  .single 2989297238016 ![0, 5, 0, 0],
  .single 1005022347264 ![0, 5, 1, 0],
  .single 34359738368 ![0, 6, 0, 0],
  .single 139092992252962668544 ![1, 0, 0, 0],
  .single 297122126685536256 ![1, 0, 0, 2],
  .single 31620740223288213504 ![1, 0, 1, 0],
  .single 5315555468570001408 ![1, 0, 2, 0],
  .single 1673383418353680384 ![1, 1, 0, 0],
  .single 9559772567175168 ![1, 1, 0, 2],
  .single 689307375202467840 ![1, 1, 1, 0],
  .single 3214061466550272 ![1, 1, 1, 2],
  .single 63898304039092224 ![1, 1, 2, 0],
  .single 7161016831967232 ![1, 1, 3, 0],
  .single 117964525927399424 ![1, 2, 0, 0],
  .single 439529773203456 ![1, 2, 0, 2],
  .single 29127432040611840 ![1, 2, 1, 0],
  .single 4896421765447680 ![1, 2, 2, 0],
  .single 1593295427862528 ![1, 3, 0, 0],
  .single 535676911091712 ![1, 3, 1, 0],
  .single 27470610825216 ![1, 4, 0, 0],
  .single 34425203953621794816 ![2, 0, 0, 0],
  .single 87851013419040768 ![2, 0, 0, 2],
  .single 6997697504879837184 ![2, 0, 1, 0],
  .single 1176337080561696768 ![2, 0, 2, 0],
  .single 377231423821578240 ![2, 1, 0, 0],
  .single 942189123207168 ![2, 1, 0, 2],
  .single 139315492593598464 ![2, 1, 1, 0],
  .single 316770481078272 ![2, 1, 1, 2],
  .single 6297669388468224 ![2, 1, 2, 0],
  .single 705773293535232 ![2, 1, 3, 0],
  .single 18947229234495488 ![2, 2, 0, 0],
  .single 43319040147456 ![2, 2, 0, 2],
  .single 2870732484771840 ![2, 2, 1, 0],
  .single 482580029767680 ![2, 2, 2, 0],
  .single 157031520534528 ![2, 3, 0, 0],
  .single 52795080179712 ![2, 3, 1, 0],
  .single 2707440009216 ![2, 4, 0, 0],
  .single 4733886262878928896 ![3, 0, 0, 0],
  .single 11544524199297024 ![3, 0, 0, 2],
  .single 765050207191695360 ![3, 0, 1, 0],
  .single 128607577933086720 ![3, 0, 2, 0],
  .single 41848900222451712 ![3, 1, 0, 0],
  .single 14069888867893248 ![3, 1, 1, 0],
  .single 1443065524912128 ![3, 2, 0, 0],
  .single 393520853853667328 ![4, 0, 0, 0],
  .single 568900831936512 ![4, 0, 0, 2],
  .single 37700791460167680 ![4, 0, 1, 0],
  .single 6337633047183360 ![4, 0, 2, 0],
  .single 2062265515769856 ![4, 1, 0, 0],
  .single 693347888922624 ![4, 1, 1, 0],
  .single 71112603992064 ![4, 2, 0, 0],
  .single 18951508963885056 ![5, 0, 0, 0],
  .single 622605663076352 ![6, 0, 0, 0]]

private theorem axisDNeg_eval_eq (a b c d : ℝ) :
    B32AxisD a b c d false true = (16 * 2 / 512^8 : ℝ) *
      (axisDNegTable.map (PrefixContribution.evaluate ![a,b,c,d])).sum := by
  simp [B32AxisD, width, height, signed, axisDNegTable, PrefixContribution.evaluate, Fin.prod_univ_four]
  ring

private theorem axisDNeg (a b c d : ℝ)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (hd : d ∈ UnitInterval) :
    0 ≤ B32AxisD a b c d false true := by
  rw [axisDNeg_eval_eq]
  refine mul_nonneg (by positivity) (nonneg_of_paired_prefixes axisDNegTable (by decide +kernel) ![a,b,c,d] ?_)
  intro k
  fin_cases k <;> assumption

private def axisENegTable : List (PrefixContribution 4 6) := [
  .pair 3739278070830167040 ![0, 0, 0, 0] ![0, 0, 0, 2],
  .pair 58838311693666971648 ![0, 0, 0, 0] ![0, 0, 1, 0],
  .pair 14853827200008835584 ![0, 0, 0, 0] ![0, 0, 2, 0],
  .pair 11048512956585345024 ![0, 0, 0, 0] ![0, 1, 0, 0],
  .pair 2724389128151728128 ![0, 0, 0, 0] ![0, 1, 1, 0],
  .pair 19384927185426776064 ![1, 0, 0, 0] ![1, 0, 1, 0],
  .pair 9776019313340227584 ![1, 0, 0, 0] ![1, 0, 2, 0],
  .pair 2191176742645223424 ![1, 0, 0, 0] ![1, 0, 3, 0],
  .pair 184172183110266624 ![1, 0, 0, 0] ![1, 0, 4, 0],
  .pair 4194591848419295232 ![1, 0, 0, 0] ![1, 1, 0, 0],
  .pair 2301511727677833216 ![1, 0, 0, 0] ![1, 1, 1, 0],
  .pair 449472152337481728 ![1, 0, 0, 0] ![1, 1, 2, 0],
  .pair 50371879141269504 ![1, 0, 0, 0] ![1, 1, 3, 0],
  .pair 1910533688948312064 ![2, 0, 0, 0] ![2, 0, 1, 0],
  .pair 963501903478243584 ![2, 0, 0, 0] ![2, 0, 2, 0],
  .pair 215957323193399424 ![2, 0, 0, 0] ![2, 0, 3, 0],
  .pair 18151585354617624 ![2, 0, 0, 0] ![2, 0, 4, 0],
  .pair 413409292752863232 ![2, 0, 0, 0] ![2, 1, 0, 0],
  .pair 226831684699017216 ![2, 0, 0, 0] ![2, 1, 1, 0],
  .pair 44298938090953728 ![2, 0, 0, 0] ![2, 1, 2, 0],
  .pair 4964536165365504 ![2, 0, 0, 0] ![2, 1, 3, 0],
  .single 12118739814212430336 ![0, 0, 0, 0],
  .single 1364423375123407872 ![0, 0, 1, 2],
  .single 688092822799304832 ![0, 0, 2, 2],
  .single 924466923081321984 ![0, 0, 3, 0],
  .single 154227701661913152 ![0, 0, 3, 2],
  .single 1167446045330064864 ![0, 0, 4, 0],
  .single 12963104234514252 ![0, 0, 4, 2],
  .single 219827468559967632 ![0, 0, 5, 0],
  .single 12317918496894738 ![0, 0, 6, 0],
  .single 295239652557889536 ![0, 1, 0, 2],
  .single 161993716526573568 ![0, 1, 1, 2],
  .single 1208571306425892864 ![0, 1, 2, 0],
  .single 31636451622956544 ![0, 1, 2, 2],
  .single 532842495143841792 ![0, 1, 3, 0],
  .single 3545464406020992 ![0, 1, 3, 2],
  .single 100206253474629120 ![0, 1, 4, 0],
  .single 6738006699156096 ![0, 1, 5, 0],
  .single 161775203717349376 ![0, 2, 0, 0],
  .single 226199616163282944 ![0, 2, 1, 0],
  .single 78783823586377728 ![0, 2, 2, 0],
  .single 13703419278581760 ![0, 2, 3, 0],
  .single 1151796016949760 ![0, 2, 4, 0],
  .single 5246518884827136 ![0, 3, 0, 0],
  .single 2878688840122368 ![0, 3, 1, 0],
  .single 562191560146944 ![0, 3, 2, 0],
  .single 63004226568192 ![0, 3, 3, 0],
  .single 14593227002120143104 ![1, 0, 0, 0],
  .single 1438274776651264104 ![2, 0, 0, 0]]

private theorem axisENeg_eval_eq (a b c e : ℝ) :
    B32AxisE a b c e false = (16 * 2 / 512^8 : ℝ) *
      (axisENegTable.map (PrefixContribution.evaluate ![a,b,c,e])).sum := by
  simp [B32AxisE, width, height, signed, axisENegTable, PrefixContribution.evaluate, Fin.prod_univ_four]
  ring

private theorem axisENeg (a b c e : ℝ)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (he : e ∈ UnitInterval) :
    0 ≤ B32AxisE a b c e false := by
  rw [axisENeg_eval_eq]
  refine mul_nonneg (by positivity) (nonneg_of_paired_prefixes axisENegTable (by decide +kernel) ![a,b,c,e] ?_)
  intro k
  fin_cases k <;> assumption

private theorem B32AxisD_eq_positive_offset (a b c d : ℝ) (s t : Bool) :
    B32AxisD a b c d s t = B32AxisD a b c d s true := by
  cases t
  · have h2 : (-(1/16 : ℝ))^2 = (1/16)^2 := by ring
    have h4 : (-(1/16 : ℝ))^4 = (1/16)^4 := by ring
    simp only [B32AxisD, Bool.false_eq_true, if_false, eq_self, if_true, h2, h4]
  · rfl

/-- First-axis second-derivative sign from the original numerator's
coefficient prefixes. -/
theorem B32_axis_d_via_prefixes (a b c : ℝ) (s t : Bool)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (d : ℝ) (hd : d ∈ UnitInterval) :
    0 ≤ deriv (deriv (fun u => B32Numerator a b c u 0 s t)) d := by
  rw [B32AxisD_eq, B32AxisD_eq_positive_offset]
  cases s
  · exact axisDNeg a b c d ha hb hc hd
  · exact axisDPos a b c d ha hb hc hd

/-- Second-axis second-derivative sign from the original numerator's
coefficient prefixes. -/
theorem B32_axis_e_via_prefixes (a b c : ℝ) (s t : Bool)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (e : ℝ) (he : e ∈ UnitInterval) :
    0 ≤ deriv (deriv (fun u => B32Numerator a b c 0 u s t)) e := by
  rw [B32AxisE_eq]
  cases s
  · exact axisENeg a b c e ha hb hc he
  · exact axisEPos a b c e ha hb hc he

end FivePointEnergy.PaperV4
