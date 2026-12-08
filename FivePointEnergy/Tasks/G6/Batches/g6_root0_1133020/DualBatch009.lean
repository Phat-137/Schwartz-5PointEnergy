module

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.PowerIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
public import FivePointEnergy.Tasks.G6.Batches.g6_root0_1133020.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.G6.GeometryDual.Power
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g6_root0_1133020 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g6_root0_1133020.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨68719476736/68719476736, 70866960384/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 4294967296/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 36507222016/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(16948285311 / 8589934592 : ℚ), (0 / 1 : ℚ), (33725554839 / 17179869184 : ℚ), (2 / 1 : ℚ), (104399819003 / 68719476736 : ℚ), (29073575215 / 34359738368 : ℚ), (9651611901 / 8589934592 : ℚ), (61888121065 / 34359738368 : ℚ), (68853432831 / 34359738368 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (8325691455 / 8589934592 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-32081241129 / 34359738368 : ℚ), (-7528257283 / 17179869184 : ℚ), (-36436057841 / 34359738368 : ℚ), (251719695 / 4294967296 : ℚ), (133956095 / 68719476736 : ℚ), (0 / 1 : ℚ), (54804317895 / 68719476736 : ℚ), (-20615843021 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1989290320603016771 / 147573952589676412928 : ℚ), (-1202389908753 / 1099511627776 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-5447595031768596877 / 295147905179352825856 : ℚ), (-14027265151273346983 / 147573952589676412928 : ℚ), (-8544984897249939369 / 73786976294838206464 : ℚ), (-34866124493549186655 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-114176096751379945401 / 147573952589676412928 : ℚ), (464594744400829736525 / 2361183241434822606848 : ℚ), (-249606662099400927817 / 2361183241434822606848 : ℚ), (13795326185212442025 / 295147905179352825856 : ℚ), (-95479540920154967985 / 2361183241434822606848 : ℚ)]
private def hi : Fin 50 → ℚ := ![(150143394551 / 68719476736 : ℚ), (6745312381 / 34359738368 : ℚ), (2368252995 / 1073741824 : ℚ), (8854177729 / 4294967296 : ℚ), (130123784137 / 68719476736 : ℚ), (38277029637 / 34359738368 : ℚ), (44358604031 / 34359738368 : ℚ), (151415763677 / 68719476736 : ℚ), (73350844021 / 34359738368 : ℚ), (15288387763 / 17179869184 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (33 / 32 : ℚ), (0 / 1 : ℚ), (264243137 / 8589934592 : ℚ), (384983063 / 4294967296 : ℚ), (-61597290071 / 68719476736 : ℚ), (-24360872705 / 68719476736 : ℚ), (-64088109451 / 68719476736 : ℚ), (266354561 / 2147483648 : ℚ), (4631367285 / 68719476736 : ℚ), (6850539737 / 68719476736 : ℚ), (3558967569 / 4294967296 : ℚ), (-19071350605 / 34359738368 : ℚ), (12704441079 / 137438953472 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-533577825223295441205 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (1223807019987573045 / 590295810358705651712 : ℚ), (226067811321 / 2199023255552 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-15505251069498648345 / 295147905179352825856 : ℚ), (-3263287378353886975 / 4722366482869645213696 : ℚ), (2637341771153474431 / 295147905179352825856 : ℚ), (-3375797466521611120545 / 4722366482869645213696 : ℚ), (155201370368027971943 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (947947244454232209 / 9223372036854775808 : ℚ), (-2554723653421687475 / 2361183241434822606848 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 6

private theorem bounds_checked : PowerIntervals.check 6 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def r0 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-149046716724074808841598347993986449705444261212809425117725053 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))], (-542514555934206181591612181454220883864284642215150257104055596059513273605 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-542514555934206181591612181454220883864284642215150257104055596059513273605 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-149046716724074808841598347993986449705444261212809425117725053 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-542514555934206181591612181454220883864284642215150257104055596059513273605 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 0 1)) + (((-149046716724074808841598347993986449705444261212809425117725053 / 803469022129495137770981046170581301261101496891396417650688 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := sextic_tangent x 0 1 (t := (2183937631871 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (1374701 / 8192 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparseFast [(1, (-1 / 1 : ℚ)), (35, (2 / 1 : ℚ)), (36, (2 / 1 : ℚ)), (37, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (579791 / 32768 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(1, (-1 / 1 : ℚ)), (35, (2 / 1 : ℚ)), (36, (2 / 1 : ℚ)), (37, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 1) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (0))))
  have h := pair_eq x 0 2
  norm_num at *
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-165871617464989729175833698773123379609604199242109648235447 / 784637716923335095479473677900958302012794430558004314112 : ℚ))], (-154935520048828421189995462659998594471502158680741992233217911728432605 / 431359146674410236714672241392314090778194310760649159697657763987456 : ℚ)⟩, (18925 / 65536 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((-154935520048828421189995462659998594471502158680741992233217911728432605 / 431359146674410236714672241392314090778194310760649159697657763987456 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-165871617464989729175833698773123379609604199242109648235447 / 784637716923335095479473677900958302012794430558004314112 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-154935520048828421189995462659998594471502158680741992233217911728432605 / 431359146674410236714672241392314090778194310760649159697657763987456 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 0 3)) + (((-165871617464989729175833698773123379609604199242109648235447 / 784637716923335095479473677900958302012794430558004314112 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := sextic_tangent x 0 3 (t := (560441342829 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-5379052492456907961760934517888573528011755389820677665625 / 24519928653854221733733552434404946937899825954937634816 : ℚ))], (-2530879322510322002683241892436905568473025813072442716465168206328125 / 6739986666787659948666753771754907668409286105635143120275902562304 : ℚ)⟩, (46611 / 65536 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((-2530879322510322002683241892436905568473025813072442716465168206328125 / 6739986666787659948666753771754907668409286105635143120275902562304 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-5379052492456907961760934517888573528011755389820677665625 / 24519928653854221733733552434404946937899825954937634816 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2530879322510322002683241892436905568473025813072442716465168206328125 / 6739986666787659948666753771754907668409286105635143120275902562304 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 0 3)) + (((-5379052492456907961760934517888573528011755389820677665625 / 24519928653854221733733552434404946937899825954937634816 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := sextic_tangent x 0 3 (t := (282303917955 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (3266605 / 16384 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-5056772424265583043499768770587759013309829446272718303 / 23945242826029513411849172299223580994042798784118784 : ℚ))], (-590299736684967031276667279742264234064840349037260345906666802605 / 1645504557321206042154969182557350504982735865633579863348609024 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((-590299736684967031276667279742264234064840349037260345906666802605 / 1645504557321206042154969182557350504982735865633579863348609024 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-5056772424265583043499768770587759013309829446272718303 / 23945242826029513411849172299223580994042798784118784 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-590299736684967031276667279742264234064840349037260345906666802605 / 1645504557321206042154969182557350504982735865633579863348609024 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 0 4)) + (((-5056772424265583043499768770587759013309829446272718303 / 23945242826029513411849172299223580994042798784118784 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := sextic_tangent x 0 4 (t := (70040692421 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (6340177 / 32768 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-111919220679408918257530791195014622889722864421115533371 / 766247770432944429179173513575154591809369561091801088 : ℚ))], (-24272254187447787600159358080151505099101261942810925215176039893045 / 105312291668557186697918027683670432318895095400549111254310977536 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((-24272254187447787600159358080151505099101261942810925215176039893045 / 105312291668557186697918027683670432318895095400549111254310977536 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-111919220679408918257530791195014622889722864421115533371 / 766247770432944429179173513575154591809369561091801088 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-24272254187447787600159358080151505099101261942810925215176039893045 / 105312291668557186697918027683670432318895095400549111254310977536 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 1 2)) + (((-111919220679408918257530791195014622889722864421115533371 / 766247770432944429179173513575154591809369561091801088 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := sextic_tangent x 1 2 (t := (130123784137 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (4206349 / 32768 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-6413427602839183076174199798095203383328956389544248500629 / 784637716923335095479473677900958302012794430558004314112 : ℚ))], (-3125595224136239164594641485017433197128114527328219136016801848977045 / 431359146674410236714672241392314090778194310760649159697657763987456 : ℚ)⟩, (28499 / 32768 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((-3125595224136239164594641485017433197128114527328219136016801848977045 / 431359146674410236714672241392314090778194310760649159697657763987456 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-6413427602839183076174199798095203383328956389544248500629 / 784637716923335095479473677900958302012794430558004314112 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-3125595224136239164594641485017433197128114527328219136016801848977045 / 431359146674410236714672241392314090778194310760649159697657763987456 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 1 3)) + (((-6413427602839183076174199798095203383328956389544248500629 / 784637716923335095479473677900958302012794430558004314112 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := sextic_tangent x 1 3 (t := (292411055463 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-216694046529761761578293333405833305635527434345243121371 / 24519928653854221733733552434404946937899825954937634816 : ℚ))], (-53634084790578144970540867558908159875496607758790415577881856605045 / 6739986666787659948666753771754907668409286105635143120275902562304 : ℚ)⟩, (4269 / 32768 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((-53634084790578144970540867558908159875496607758790415577881856605045 / 6739986666787659948666753771754907668409286105635143120275902562304 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-216694046529761761578293333405833305635527434345243121371 / 24519928653854221733733552434404946937899825954937634816 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-53634084790578144970540867558908159875496607758790415577881856605045 / 6739986666787659948666753771754907668409286105635143120275902562304 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 1 3)) + (((-216694046529761761578293333405833305635527434345243121371 / 24519928653854221733733552434404946937899825954937634816 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := sextic_tangent x 1 3 (t := (148506391337 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparseFast [(5, (-1 / 1 : ℚ)), (44, (2 / 1 : ℚ)), (45, (2 / 1 : ℚ)), (46, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (618241 / 65536 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(5, (-1 / 1 : ℚ)), (44, (2 / 1 : ℚ)), (45, (2 / 1 : ℚ)), (46, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-9245717972988293465337034864616433652366807805452668510897 / 784637716923335095479473677900958302012794430558004314112 : ℚ))], (-4847895713241371894086131900716518547638021577198636186271104277352205 / 431359146674410236714672241392314090778194310760649159697657763987456 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((-4847895713241371894086131900716518547638021577198636186271104277352205 / 431359146674410236714672241392314090778194310760649159697657763987456 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-9245717972988293465337034864616433652366807805452668510897 / 784637716923335095479473677900958302012794430558004314112 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-4847895713241371894086131900716518547638021577198636186271104277352205 / 431359146674410236714672241392314090778194310760649159697657763987456 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 1 4)) + (((-9245717972988293465337034864616433652366807805452668510897 / 784637716923335095479473677900958302012794430558004314112 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := sextic_tangent x 1 4 (t := (314603737259 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparseFast [(6, (-1 / 1 : ℚ)), (25, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (24209 / 4096 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(6, (-1 / 1 : ℚ)), (25, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-4734785655927028840783894964726044116284263643136884537421 / 24519928653854221733733552434404946937899825954937634816 : ℚ))], (-2171625269534618707868763502608279321021062106241407508863080568006245 / 6739986666787659948666753771754907668409286105635143120275902562304 : ℚ)⟩, (35289 / 65536 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((-2171625269534618707868763502608279321021062106241407508863080568006245 / 6739986666787659948666753771754907668409286105635143120275902562304 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-4734785655927028840783894964726044116284263643136884537421 / 24519928653854221733733552434404946937899825954937634816 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2171625269534618707868763502608279321021062106241407508863080568006245 / 6739986666787659948666753771754907668409286105635143120275902562304 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 2 3)) + (((-4734785655927028840783894964726044116284263643136884537421 / 24519928653854221733733552434404946937899825954937634816 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sextic_tangent x 2 3 (t := (275192005807 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-165136329477851390938845125849654114709908244442424413755120729 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))], (-613529785102866544673539484754584548565909713961590017604942562030690723645 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ)⟩, (30247 / 65536 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((-613529785102866544673539484754584548565909713961590017604942562030690723645 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-165136329477851390938845125849654114709908244442424413755120729 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-613529785102866544673539484754584548565909713961590017604942562030690723645 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 2 3)) + (((-165136329477851390938845125849654114709908244442424413755120729 / 803469022129495137770981046170581301261101496891396417650688 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sextic_tangent x 2 3 (t := (2229175568003 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (11871347 / 65536 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-4642471471725112937803259346486163388351008224622419453 / 23945242826029513411849172299223580994042798784118784 : ℚ))], (-532750162747097965598209663510263344551195854408613863573072102405 / 1645504557321206042154969182557350504982735865633579863348609024 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((-532750162747097965598209663510263344551195854408613863573072102405 / 1645504557321206042154969182557350504982735865633579863348609024 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-4642471471725112937803259346486163388351008224622419453 / 23945242826029513411849172299223580994042798784118784 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-532750162747097965598209663510263344551195854408613863573072102405 / 1645504557321206042154969182557350504982735865633579863348609024 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 2 4)) + (((-4642471471725112937803259346486163388351008224622419453 / 23945242826029513411849172299223580994042798784118784 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := sextic_tangent x 2 4 (t := (68853432831 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (10886841 / 65536 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-1471195719124209727074181533100000930424160501124521 / 748288838313422294120286634350736906063837462003712 : ℚ))], (-33699933330995908304978305827677382122253817079644154065839645 / 25711008708143844408671393477458601640355247900524685364822016 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((-33699933330995908304978305827677382122253817079644154065839645 / 25711008708143844408671393477458601640355247900524685364822016 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-1471195719124209727074181533100000930424160501124521 / 748288838313422294120286634350736906063837462003712 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-33699933330995908304978305827677382122253817079644154065839645 / 25711008708143844408671393477458601640355247900524685364822016 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 3 4)) + (((-1471195719124209727074181533100000930424160501124521 / 748288838313422294120286634350736906063837462003712 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := sextic_tangent x 3 4 (t := (13743895347 / 17179869184 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparseFast [(9, (-1 / 1 : ℚ)), (31, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (565461 / 32768 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(9, (-1 / 1 : ℚ)), (31, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-8325691455 / 8589934592 : ℚ))], (0 / 1 : ℚ)⟩, (18535589 / 65536 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-8325691455 / 8589934592 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-8325691455 / 8589934592 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (7528257283 / 17179869184 : ℚ)), (25, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (1374701 / 4096 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (7528257283 / 17179869184 : ℚ)), (25, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((7528257283 / 17179869184 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparseFast [(35, (-1 / 1 : ℚ)), (20, (-36436057841 / 34359738368 : ℚ)), (26, (33 / 32 : ℚ))], (-1202389908753 / 1099511627776 : ℚ)⟩, (579791 / 16384 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((-1202389908753 / 1099511627776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(35, (-1 / 1 : ℚ)), (20, (-36436057841 / 34359738368 : ℚ)), (26, (33 / 32 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1202389908753 / 1099511627776 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((-36436057841 / 34359738368 : ℚ) : ℝ) * (coord x 0 0) + (((33 / 32 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparseFast [(37, (-1 / 1 : ℚ)), (22, (133956095 / 68719476736 : ℚ)), (28, (264243137 / 8589934592 : ℚ))], (35396978763070015 / 590295810358705651712 : ℚ)⟩, (579791 / 16384 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((35396978763070015 / 590295810358705651712 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(37, (-1 / 1 : ℚ)), (22, (133956095 / 68719476736 : ℚ)), (28, (264243137 / 8589934592 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((35396978763070015 / 590295810358705651712 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (((133956095 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((264243137 / 8589934592 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-8325691455 / 8589934592 : ℚ))], (0 / 1 : ℚ)⟩, (3266605 / 8192 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-8325691455 / 8589934592 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-8325691455 / 8589934592 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (20615843021 / 34359738368 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (3266605 / 8192 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (20615843021 / 34359738368 : ℚ)), (31, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((20615843021 / 34359738368 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (36436057841 / 34359738368 : ℚ)), (26, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (4206349 / 16384 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (36436057841 / 34359738368 : ℚ)), (26, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((36436057841 / 34359738368 : ℚ) : ℝ) * (coord x 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (-251719695 / 4294967296 : ℚ)), (27, (32081241129 / 34359738368 : ℚ))], (8075480232213335655 / 147573952589676412928 : ℚ)⟩, (4206349 / 16384 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((8075480232213335655 / 147573952589676412928 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (-251719695 / 4294967296 : ℚ)), (27, (32081241129 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((8075480232213335655 / 147573952589676412928 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-251719695 / 4294967296 : ℚ) : ℝ) * (coord x 1 1) + (((32081241129 / 34359738368 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (-133956095 / 68719476736 : ℚ)), (28, (7528257283 / 17179869184 : ℚ))], (1008455947785989885 / 1180591620717411303424 : ℚ)⟩, (4206349 / 16384 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((1008455947785989885 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (-133956095 / 68719476736 : ℚ)), (28, (7528257283 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((1008455947785989885 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((-133956095 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((7528257283 / 17179869184 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparseFast [(44, (-1 / 1 : ℚ)), (23, (6850539737 / 68719476736 : ℚ)), (29, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (618241 / 32768 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(44, (-1 / 1 : ℚ)), (23, (6850539737 / 68719476736 : ℚ)), (29, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((6850539737 / 68719476736 : ℚ) : ℝ) * (coord x 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.2.2
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparseFast [(45, (-1 / 1 : ℚ)), (24, (54804317895 / 68719476736 : ℚ)), (30, (-61597290071 / 68719476736 : ℚ))], (-3375797466521611120545 / 4722366482869645213696 : ℚ)⟩, (618241 / 32768 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((-3375797466521611120545 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(45, (-1 / 1 : ℚ)), (24, (54804317895 / 68719476736 : ℚ)), (30, (-61597290071 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-3375797466521611120545 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((54804317895 / 68719476736 : ℚ) : ℝ) * (coord x 1 1) + (((-61597290071 / 68719476736 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).2.2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparseFast [(46, (-1 / 1 : ℚ)), (25, (-20615843021 / 34359738368 : ℚ)), (31, (-24360872705 / 68719476736 : ℚ))], (502219927540843641805 / 2361183241434822606848 : ℚ)⟩, (618241 / 32768 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((502219927540843641805 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(46, (-1 / 1 : ℚ)), (25, (-20615843021 / 34359738368 : ℚ)), (31, (-24360872705 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((502219927540843641805 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((-20615843021 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((-24360872705 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (36436057841 / 34359738368 : ℚ))], (0 / 1 : ℚ)⟩, (23742693 / 65536 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (36436057841 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (((36436057841 / 34359738368 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r35 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-54804317895 / 68719476736 : ℚ)), (30, (-251719695 / 4294967296 : ℚ))], (-13795326185212442025 / 295147905179352825856 : ℚ)⟩, (23742693 / 65536 : ℚ)⟩
private theorem r35_valid (x : Configuration) (_hx : Contains box x) :
    (r35.row.rhs : ℝ) ≤ dot (fun i => (r35.row.weights i : ℝ)) (values x) := by
  change ((-13795326185212442025 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-54804317895 / 68719476736 : ℚ)), (30, (-251719695 / 4294967296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-13795326185212442025 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-54804317895 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (((-251719695 / 4294967296 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r36 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (20615843021 / 34359738368 : ℚ)), (31, (-133956095 / 68719476736 : ℚ))], (2761617826226162995 / 2361183241434822606848 : ℚ)⟩, (23742693 / 65536 : ℚ)⟩
private theorem r36_valid (x : Configuration) (_hx : Contains box x) :
    (r36.row.rhs : ℝ) ≤ dot (fun i => (r36.row.weights i : ℝ)) (values x) := by
  change ((2761617826226162995 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (20615843021 / 34359738368 : ℚ)), (31, (-133956095 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2761617826226162995 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((20615843021 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (((-133956095 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r37 : Term ℚ 50 := ⟨⟨sparseFast [(20, (8320 / 8321 : ℚ)), (21, (0 / 1 : ℚ)), (22, (129 / 8321 : ℚ))], (8320 / 8321 : ℚ)⟩, (614901 / 16384 : ℚ)⟩
private theorem r37_valid (x : Configuration) (_hx : Contains box x) :
    (r37.row.rhs : ℝ) ≤ dot (fun i => (r37.row.weights i : ℝ)) (values x) := by
  change ((8320 / 8321 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(20, (8320 / 8321 : ℚ)), (21, (0 / 1 : ℚ)), (22, (129 / 8321 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((8320 / 8321 : ℚ) : ℝ) ≤ ((8320 / 8321 : ℚ) : ℝ) * (coord x 0 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 1) + (((129 / 8321 : ℚ) : ℝ) * (coord x 0 2) + (0)))
  have hq : ((1 / 1 : ℚ) : ℝ) ≤ ((normBounds (box 0)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 0 (q := ((1 / 1 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r38 : Term ℚ 50 := ⟨⟨sparseFast [(26, (-1056 / 1061 : ℚ)), (27, (96 / 1061 : ℚ)), (28, (37 / 1061 : ℚ))], (543781 / 544293 : ℚ)⟩, (1201481 / 32768 : ℚ)⟩
private theorem r38_valid (x : Configuration) (_hx : Contains box x) :
    (r38.row.rhs : ℝ) ≤ dot (fun i => (r38.row.weights i : ℝ)) (values x) := by
  change ((543781 / 544293 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(26, (-1056 / 1061 : ℚ)), (27, (96 / 1061 : ℚ)), (28, (37 / 1061 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((543781 / 544293 : ℚ) : ℝ) ≤ ((-1056 / 1061 : ℚ) : ℝ) * (coord x 2 0) + (((96 / 1061 : ℚ) : ℝ) * (coord x 2 1) + (((37 / 1061 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have hq : ((257 / 256 : ℚ) : ℝ) ≤ ((normBounds (box 2)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 2 (q := ((257 / 256 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r39 : Term ℚ 50 := ⟨⟨sparseFast [(29, (256 / 5189 : ℚ)), (30, (4224 / 5189 : ℚ)), (31, (-3003 / 5189 : ℚ))], (5181 / 5189 : ℚ)⟩, (1535475 / 32768 : ℚ)⟩
private theorem r39_valid (x : Configuration) (_hx : Contains box x) :
    (r39.row.rhs : ℝ) ≤ dot (fun i => (r39.row.weights i : ℝ)) (values x) := by
  change ((5181 / 5189 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(29, (256 / 5189 : ℚ)), (30, (4224 / 5189 : ℚ)), (31, (-3003 / 5189 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((5181 / 5189 : ℚ) : ℝ) ≤ ((256 / 5189 : ℚ) : ℝ) * (coord x 3 0) + (((4224 / 5189 : ℚ) : ℝ) * (coord x 3 1) + (((-3003 / 5189 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have hq : ((1 / 4 : ℚ) : ℝ) ≤ ((normBounds (box 3)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 3 (q := ((1 / 4 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r40 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (1, (1 / 1 : ℚ)), (2, (1 / 1 : ℚ)), (3, (1 / 1 : ℚ)), (4, (1 / 1 : ℚ)), (5, (1 / 1 : ℚ)), (6, (1 / 1 : ℚ)), (7, (1 / 1 : ℚ)), (8, (1 / 1 : ℚ)), (9, (1 / 1 : ℚ))], (15 / 1 : ℚ)⟩, (579791 / 32768 : ℚ)⟩
private theorem r40_valid (x : Configuration) (_hx : Contains box x) :
    (r40.row.rhs : ℝ) ≤ dot (fun i => (r40.row.weights i : ℝ)) (values x) := by
  change ((15 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (1, (1 / 1 : ℚ)), (2, (1 / 1 : ℚ)), (3, (1 / 1 : ℚ)), (4, (1 / 1 : ℚ)), (5, (1 / 1 : ℚ)), (6, (1 / 1 : ℚ)), (7, (1 / 1 : ℚ)), (8, (1 / 1 : ℚ)), (9, (1 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((15 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (0))))))))))
  have h := FivePointEnergy.Tasks.G6.TightPairBounds.firstMoment_le _hx
  have hl : (15 / 1 : ℚ) ≤ FivePointEnergy.Tasks.G6.TightPairBounds.firstMoment box := by decide +kernel
  have hb := (Rat.cast_le.mpr hl).trans h
  simp [FivePointEnergy.energy, G, chordBase, Fin.sum_univ_succ] at hb ⊢
  linarith only [hb]

private def terms : List (Term ℚ 50) := [r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40]
private theorem admissible (x : Configuration) (hx : Contains box x) :
    ∀ t ∈ terms, (t.row.rhs : ℝ) ≤ dot (fun i => (t.row.weights i : ℝ)) (values x) := by
  intro t ht
  simp only [terms, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact r0_valid x hx
  · exact r1_valid x hx
  · exact r2_valid x hx
  · exact r3_valid x hx
  · exact r4_valid x hx
  · exact r5_valid x hx
  · exact r6_valid x hx
  · exact r7_valid x hx
  · exact r8_valid x hx
  · exact r9_valid x hx
  · exact r10_valid x hx
  · exact r11_valid x hx
  · exact r12_valid x hx
  · exact r13_valid x hx
  · exact r14_valid x hx
  · exact r15_valid x hx
  · exact r16_valid x hx
  · exact r17_valid x hx
  · exact r18_valid x hx
  · exact r19_valid x hx
  · exact r20_valid x hx
  · exact r21_valid x hx
  · exact r22_valid x hx
  · exact r23_valid x hx
  · exact r24_valid x hx
  · exact r25_valid x hx
  · exact r26_valid x hx
  · exact r27_valid x hx
  · exact r28_valid x hx
  · exact r29_valid x hx
  · exact r30_valid x hx
  · exact r31_valid x hx
  · exact r32_valid x hx
  · exact r33_valid x hx
  · exact r34_valid x hx
  · exact r35_valid x hx
  · exact r36_valid x hx
  · exact r37_valid x hx
  · exact r38_valid x hx
  · exact r39_valid x hx
  · exact r40_valid x hx

private theorem arithmetic : sparseCheck lo hi objective terms (387) = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g6 box := by
  intro x hx _
  have h := check_sound lo hi objective (values x) terms (387)
    (valueBounds x hx) (admissible x hx)
    (by simpa only [sparseCheck_eq_check] using arithmetic)
  rw [PotentialId.tbpEnergy_eq, sextic_energy_eq]
  change ((387 : ℚ) : ℝ) < dot (fun i => (sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)] i : ℝ)) (values x) at h
  rw [dot_sparseFast] at h
  norm_num [values, add_assoc] at h ⊢
  exact h

private def address : List (Fin 7 × Bool) := [(3, true), (3, true), (4, false), (0, false), (0, false), (1, false), (5, false), (2, false), (6, true), (0, false), (1, false), (5, false), (3, true), (2, true), (6, false), (5, false), (1, false), (4, false), (2, false), (4, false), (6, false), (0, false), (2, true), (5, false), (6, false), (1, false), (4, true), (6, false), (3, true)]
private def stage0 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 3 true = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 3 true = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 4 false = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 0 false = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 0 false = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 1 false = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 5 false = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 2 false = stage8 := by
  exact blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage9_eq : child stage8 6 true = stage9 := by
  exact blockEq_sound (by decide +kernel)
private def stage10 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage10_eq : child stage9 0 false = stage10 := by
  exact blockEq_sound (by decide +kernel)
private def stage11 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage11_eq : child stage10 1 false = stage11 := by
  exact blockEq_sound (by decide +kernel)
private def stage12 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage12_eq : child stage11 5 false = stage12 := by
  exact blockEq_sound (by decide +kernel)
private def stage13 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage13_eq : child stage12 3 true = stage13 := by
  exact blockEq_sound (by decide +kernel)
private def stage14 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage14_eq : child stage13 2 true = stage14 := by
  exact blockEq_sound (by decide +kernel)
private def stage15 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage15_eq : child stage14 6 false = stage15 := by
  exact blockEq_sound (by decide +kernel)
private def stage16 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage16_eq : child stage15 5 false = stage16 := by
  exact blockEq_sound (by decide +kernel)
private def stage17 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage17_eq : child stage16 1 false = stage17 := by
  exact blockEq_sound (by decide +kernel)
private def stage18 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage18_eq : child stage17 4 false = stage18 := by
  exact blockEq_sound (by decide +kernel)
private def stage19 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage19_eq : child stage18 2 false = stage19 := by
  exact blockEq_sound (by decide +kernel)
private def stage20 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage20_eq : child stage19 4 false = stage20 := by
  exact blockEq_sound (by decide +kernel)
private def stage21 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage21_eq : child stage20 6 false = stage21 := by
  exact blockEq_sound (by decide +kernel)
private def stage22 : Block := ![⟨68719476736/68719476736, 70866960384/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage22_eq : child stage21 0 false = stage22 := by
  exact blockEq_sound (by decide +kernel)
private def stage23 : Block := ![⟨68719476736/68719476736, 70866960384/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage23_eq : child stage22 2 true = stage23 := by
  exact blockEq_sound (by decide +kernel)
private def stage24 : Block := ![⟨68719476736/68719476736, 70866960384/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage24_eq : child stage23 5 false = stage24 := by
  exact blockEq_sound (by decide +kernel)
private def stage25 : Block := ![⟨68719476736/68719476736, 70866960384/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage25_eq : child stage24 6 false = stage25 := by
  exact blockEq_sound (by decide +kernel)
private def stage26 : Block := ![⟨68719476736/68719476736, 70866960384/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage26_eq : child stage25 1 false = stage26 := by
  exact blockEq_sound (by decide +kernel)
private def stage27 : Block := ![⟨68719476736/68719476736, 70866960384/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 4294967296/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage27_eq : child stage26 4 true = stage27 := by
  exact blockEq_sound (by decide +kernel)
private def stage28 : Block := ![⟨68719476736/68719476736, 70866960384/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 4294967296/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 36507222016/68719476736⟩]
private theorem stage28_eq : child stage27 6 false = stage28 := by
  exact blockEq_sound (by decide +kernel)
private def stage29 : Block := ![⟨68719476736/68719476736, 70866960384/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 4294967296/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 36507222016/68719476736⟩]
private theorem stage29_eq : child stage28 3 true = stage29 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq, stage20_eq, stage21_eq, stage22_eq, stage23_eq, stage24_eq, stage25_eq, stage26_eq, stage27_eq, stage28_eq, stage29_eq] <;> rfl

theorem cert9 : StrictOnBlock .g6 (boxAt [(3, true), (3, true), (4, false), (0, false), (0, false), (1, false), (5, false), (2, false), (6, true), (0, false), (1, false), (5, false), (3, true), (2, true), (6, false), (5, false), (1, false), (4, false), (2, false), (4, false), (6, false), (0, false), (2, true), (5, false), (6, false), (1, false), (4, true), (6, false), (3, true)]) := by
  change StrictOnBlock .g6 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert9

end
end FivePointEnergy.Tasks.G6.Batches.g6_root0_1133020.DualReplacement
