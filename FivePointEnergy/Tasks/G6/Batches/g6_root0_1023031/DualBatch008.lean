module

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.PowerIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
public import FivePointEnergy.Tasks.G6.Batches.g6_root0_1023031.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.G6.GeometryDual.Power
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g6_root0_1023031 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g6_root0_1023031.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨68719476736/68719476736, 70866960384/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -42949672960/68719476736, -38654705664/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 4294967296/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(121824865481 / 68719476736 : ℚ), (0 / 1 : ℚ), (120772981149 / 68719476736 : ℚ), (2 / 1 : ℚ), (58653029487 / 34359738368 : ℚ), (62580117209 / 68719476736 : ℚ), (66068577039 / 68719476736 : ℚ), (270127465 / 134217728 : ℚ), (68853432831 / 34359738368 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (8325691455 / 8589934592 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1626496491 / 17179869184 : ℚ), (-7721289521 / 8589934592 : ℚ), (-35685188217 / 68719476736 : ℚ), (-36436057841 / 34359738368 : ℚ), (251719695 / 4294967296 : ℚ), (133956095 / 68719476736 : ℚ), (-6850539737 / 68719476736 : ℚ), (54804317895 / 68719476736 : ℚ), (-20615843021 / 34359738368 : ℚ), (-53674384203 / 549755813888 : ℚ), (0 / 1 : ℚ), (-9429566078895516729 / 590295810358705651712 : ℚ), (-1202389908753 / 1099511627776 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-226067811321 / 2199023255552 : ℚ), (0 / 1 : ℚ), (-5447595031768596877 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (-2056600680719855281 / 18446744073709551616 : ℚ), (-165271213267281280845 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (-113363247015598631689 / 147573952589676412928 : ℚ), (263873468994389234193 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (13795326185212442025 / 295147905179352825856 : ℚ), (-95479540920154967985 / 2361183241434822606848 : ℚ)]
private def hi : Fin 50 → ℚ := ![(2 / 1 : ℚ), (6745312381 / 34359738368 : ℚ), (2 / 1 : ℚ), (8854177729 / 4294967296 : ℚ), (144257445761 / 68719476736 : ℚ), (44081991199 / 34359738368 : ℚ), (19441644679 / 17179869184 : ℚ), (166398146913 / 68719476736 : ℚ), (73350844021 / 34359738368 : ℚ), (66686356123 / 68719476736 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (33 / 32 : ℚ), (0 / 1 : ℚ), (264243137 / 8589934592 : ℚ), (0 / 1 : ℚ), (-14638468417 / 17179869184 : ℚ), (-14918093689 / 34359738368 : ℚ), (-64088109451 / 68719476736 : ℚ), (266354561 / 2147483648 : ℚ), (4631367285 / 68719476736 : ℚ), (0 / 1 : ℚ), (14681906009 / 17179869184 : ℚ), (-17688149337 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-533577825223295441205 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (1223807019987573045 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (59263120224259535931 / 590295810358705651712 : ℚ), (-3684790805194372815 / 73786976294838206464 : ℚ), (-1998369575422584455 / 2361183241434822606848 : ℚ), (11142378843686562867 / 1180591620717411303424 : ℚ), (-802251276621185422215 / 1180591620717411303424 : ℚ), (735680238456510883557 / 2361183241434822606848 : ℚ), (249606662099400927817 / 2361183241434822606848 : ℚ), (3910592629670457049 / 36893488147419103232 : ℚ), (-2369435412961359015 / 2361183241434822606848 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 6

private theorem bounds_checked : PowerIntervals.check 6 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def r0 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-3877762203012384523584825768141327164863503759877032573417729 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))], (-6803335785373944244286736317089886087381576997072090594285247792985105645 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ)⟩, (3075 / 4096 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-6803335785373944244286736317089886087381576997072090594285247792985105645 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-3877762203012384523584825768141327164863503759877032573417729 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-6803335785373944244286736317089886087381576997072090594285247792985105645 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 0 1)) + (((-3877762203012384523584825768141327164863503759877032573417729 / 25108406941546723055343157692830665664409421777856138051584 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := sextic_tangent x 0 1 (t := (1052669363803 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-128758612928952240128910264391495756030884182185877959269353271 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))], (-455151571040042567700921125834161022759966665827580946206265508401186279645 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ)⟩, (1021 / 4096 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((-455151571040042567700921125834161022759966665827580946206265508401186279645 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-128758612928952240128910264391495756030884182185877959269353271 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-455151571040042567700921125834161022759966665827580946206265508401186279645 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 0 1)) + (((-128758612928952240128910264391495756030884182185877959269353271 / 803469022129495137770981046170581301261101496891396417650688 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := sextic_tangent x 0 1 (t := (2120952815597 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (4403727 / 32768 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparseFast [(1, (-1 / 1 : ℚ)), (35, (2 / 1 : ℚ)), (36, (2 / 1 : ℚ)), (37, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (704465 / 32768 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(1, (-1 / 1 : ℚ)), (35, (2 / 1 : ℚ)), (36, (2 / 1 : ℚ)), (37, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 1) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (0))))
  have h := pair_eq x 0 2
  norm_num at *
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-192 / 1 : ℚ))], (-320 / 1 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((-320 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-192 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-320 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 0 3)) + (((-192 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := sextic_tangent x 0 3 (t := (2 / 1 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (5586991 / 32768 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-148539297155295588585298935389706008050165314008990766147 / 766247770432944429179173513575154591809369561091801088 : ℚ))], (-34090560067230571400786325778345124102067418283220462440676470659205 / 105312291668557186697918027683670432318895095400549111254310977536 : ℚ)⟩, (725 / 4096 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((-34090560067230571400786325778345124102067418283220462440676470659205 / 105312291668557186697918027683670432318895095400549111254310977536 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-148539297155295588585298935389706008050165314008990766147 / 766247770432944429179173513575154591809369561091801088 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-34090560067230571400786325778345124102067418283220462440676470659205 / 105312291668557186697918027683670432318895095400549111254310977536 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 0 4)) + (((-148539297155295588585298935389706008050165314008990766147 / 766247770432944429179173513575154591809369561091801088 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := sextic_tangent x 0 4 (t := (137703196609 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-4686561304320451549323371151318601440576948798552691779 / 23945242826029513411849172299223580994042798784118784 : ℚ))], (-538827386974805890505653796990953160584824152367371329187743373445 / 1645504557321206042154969182557350504982735865633579863348609024 : ℚ)⟩, (3371 / 4096 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((-538827386974805890505653796990953160584824152367371329187743373445 / 1645504557321206042154969182557350504982735865633579863348609024 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-4686561304320451549323371151318601440576948798552691779 / 23945242826029513411849172299223580994042798784118784 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-538827386974805890505653796990953160584824152367371329187743373445 / 1645504557321206042154969182557350504982735865633579863348609024 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 0 4)) + (((-4686561304320451549323371151318601440576948798552691779 / 23945242826029513411849172299223580994042798784118784 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := sextic_tangent x 0 4 (t := (68983719873 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (5698057 / 32768 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-4271058426307218534440748636522158219063861549339641032352221 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))], (-7639538318814600996005563272500641436193532133637340471750170785790949445 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((-7639538318814600996005563272500641436193532133637340471750170785790949445 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-4271058426307218534440748636522158219063861549339641032352221 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-7639538318814600996005563272500641436193532133637340471750170785790949445 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 1 2)) + (((-4271058426307218534440748636522158219063861549339641032352221 / 25108406941546723055343157692830665664409421777856138051584 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := sextic_tangent x 1 2 (t := (1073205405727 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (9739053 / 65536 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-8498807253413109008453824512978450635388848974685904759834375 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))], (-17444321193720357836194904545379464794204320694832166417062005957581328125 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((-17444321193720357836194904545379464794204320694832166417062005957581328125 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-8498807253413109008453824512978450635388848974685904759834375 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-17444321193720357836194904545379464794204320694832166417062005957581328125 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 1 3)) + (((-8498807253413109008453824512978450635388848974685904759834375 / 803469022129495137770981046170581301261101496891396417650688 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := sextic_tangent x 1 3 (t := (1231536662045 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparseFast [(5, (-1 / 1 : ℚ)), (44, (2 / 1 : ℚ)), (45, (2 / 1 : ℚ)), (46, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (715713 / 65536 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(5, (-1 / 1 : ℚ)), (44, (2 / 1 : ℚ)), (45, (2 / 1 : ℚ)), (46, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-7032879288726863893327753872031616255500929992949004346653053 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))], (-13899023673903554888421936515501303617027566912105166481419990399339449605 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((-13899023673903554888421936515501303617027566912105166481419990399339449605 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-7032879288726863893327753872031616255500929992949004346653053 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-13899023673903554888421936515501303617027566912105166481419990399339449605 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 1 4)) + (((-7032879288726863893327753872031616255500929992949004346653053 / 803469022129495137770981046170581301261101496891396417650688 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := sextic_tangent x 1 4 (t := (1185775251071 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparseFast [(6, (-1 / 1 : ℚ)), (25, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (208821 / 16384 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(6, (-1 / 1 : ℚ)), (25, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-5639111873102145510309945274598543153872724514689330054575779 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))], (-10662949474123528305960073154340503424319637492455153316364855844399237445 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((-10662949474123528305960073154340503424319637492455153316364855844399237445 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-5639111873102145510309945274598543153872724514689330054575779 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-10662949474123528305960073154340503424319637492455153316364855844399237445 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 2 3)) + (((-5639111873102145510309945274598543153872724514689330054575779 / 25108406941546723055343157692830665664409421777856138051584 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sextic_tangent x 2 3 (t := (1134534981473 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (13309839 / 65536 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-161091346252313273471731840083412974724082481861164244171 / 766247770432944429179173513575154591809369561091801088 : ℚ))], (-37576052315502817077433155533316389012924442840109303926758228988245 / 105312291668557186697918027683670432318895095400549111254310977536 : ℚ)⟩, (835 / 4096 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((-37576052315502817077433155533316389012924442840109303926758228988245 / 105312291668557186697918027683670432318895095400549111254310977536 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-161091346252313273471731840083412974724082481861164244171 / 766247770432944429179173513575154591809369561091801088 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-37576052315502817077433155533316389012924442840109303926758228988245 / 105312291668557186697918027683670432318895095400549111254310977536 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 2 4)) + (((-161091346252313273471731840083412974724082481861164244171 / 766247770432944429179173513575154591809369561091801088 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := sextic_tangent x 2 4 (t := (139955571257 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-168297285392831786879261191771980455041002256195949430328029 / 784637716923335095479473677900958302012794430558004314112 : ℚ))], (-157658369866517850257382586256061051832484087038058893174146299788453445 / 431359146674410236714672241392314090778194310760649159697657763987456 : ℚ)⟩, (3261 / 4096 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((-157658369866517850257382586256061051832484087038058893174146299788453445 / 431359146674410236714672241392314090778194310760649159697657763987456 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-168297285392831786879261191771980455041002256195949430328029 / 784637716923335095479473677900958302012794430558004314112 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-157658369866517850257382586256061051832484087038058893174146299788453445 / 431359146674410236714672241392314090778194310760649159697657763987456 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 2 4)) + (((-168297285392831786879261191771980455041002256195949430328029 / 784637716923335095479473677900958302012794430558004314112 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := sextic_tangent x 2 4 (t := (562070990623 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (1573881 / 8192 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-1471195719124209727074181533100000930424160501124521 / 748288838313422294120286634350736906063837462003712 : ℚ))], (-33699933330995908304978305827677382122253817079644154065839645 / 25711008708143844408671393477458601640355247900524685364822016 : ℚ)⟩, (22991 / 65536 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((-33699933330995908304978305827677382122253817079644154065839645 / 25711008708143844408671393477458601640355247900524685364822016 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-1471195719124209727074181533100000930424160501124521 / 748288838313422294120286634350736906063837462003712 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-33699933330995908304978305827677382122253817079644154065839645 / 25711008708143844408671393477458601640355247900524685364822016 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 3 4)) + (((-1471195719124209727074181533100000930424160501124521 / 748288838313422294120286634350736906063837462003712 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := sextic_tangent x 3 4 (t := (13743895347 / 17179869184 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-1687678431694380082426383123171878897941771198319391266078829 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))], (-2507102782654794041548284145797926242545562581366235225950506750305566245 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ)⟩, (42545 / 65536 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((-2507102782654794041548284145797926242545562581366235225950506750305566245 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-1687678431694380082426383123171878897941771198319391266078829 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2507102782654794041548284145797926242545562581366235225950506750305566245 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 3 4)) + (((-1687678431694380082426383123171878897941771198319391266078829 / 803469022129495137770981046170581301261101496891396417650688 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := sextic_tangent x 3 4 (t := (891320076943 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparseFast [(9, (-1 / 1 : ℚ)), (31, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (637181 / 32768 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(9, (-1 / 1 : ℚ)), (31, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-33 / 32 : ℚ))], (0 / 1 : ℚ)⟩, (4403727 / 16384 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-33 / 32 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-33 / 32 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (35685188217 / 68719476736 : ℚ)), (25, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (4403727 / 16384 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (35685188217 / 68719476736 : ℚ)), (25, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((35685188217 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparseFast [(35, (-1 / 1 : ℚ)), (20, (-36436057841 / 34359738368 : ℚ)), (26, (33 / 32 : ℚ))], (-1202389908753 / 1099511627776 : ℚ)⟩, (2817859 / 65536 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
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

private def r26 : Term ℚ 50 := ⟨⟨sparseFast [(37, (-1 / 1 : ℚ)), (22, (4631367285 / 68719476736 : ℚ)), (28, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (2817859 / 65536 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(37, (-1 / 1 : ℚ)), (22, (4631367285 / 68719476736 : ℚ)), (28, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (((4631367285 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.2.2
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-33 / 32 : ℚ))], (0 / 1 : ℚ)⟩, (22347965 / 65536 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-33 / 32 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-33 / 32 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (20615843021 / 34359738368 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (22347965 / 65536 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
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

private def r29 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (64088109451 / 68719476736 : ℚ)), (26, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (9739053 / 32768 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (64088109451 / 68719476736 : ℚ)), (26, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((64088109451 / 68719476736 : ℚ) : ℝ) * (coord x 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (-251719695 / 4294967296 : ℚ)), (27, (7721289521 / 8589934592 : ℚ))], (1943600643232816095 / 36893488147419103232 : ℚ)⟩, (9739053 / 32768 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((1943600643232816095 / 36893488147419103232 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (-251719695 / 4294967296 : ℚ)), (27, (7721289521 / 8589934592 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((1943600643232816095 / 36893488147419103232 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-251719695 / 4294967296 : ℚ) : ℝ) * (coord x 1 1) + (((7721289521 / 8589934592 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (-133956095 / 68719476736 : ℚ)), (28, (35685188217 / 68719476736 : ℚ))], (4780248462889332615 / 4722366482869645213696 : ℚ)⟩, (7655489 / 65536 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((4780248462889332615 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (-133956095 / 68719476736 : ℚ)), (28, (35685188217 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((4780248462889332615 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((-133956095 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((35685188217 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (-4631367285 / 68719476736 : ℚ)), (28, (14918093689 / 34359738368 : ℚ))], (69091171065799564365 / 2361183241434822606848 : ℚ)⟩, (11822617 / 65536 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((69091171065799564365 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (-4631367285 / 68719476736 : ℚ)), (28, (14918093689 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((69091171065799564365 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((-4631367285 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((14918093689 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparseFast [(44, (-1 / 1 : ℚ)), (23, (0 / 1 : ℚ)), (29, (-1626496491 / 17179869184 : ℚ))], (0 / 1 : ℚ)⟩, (1431427 / 65536 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(44, (-1 / 1 : ℚ)), (23, (0 / 1 : ℚ)), (29, (-1626496491 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 0) + (((-1626496491 / 17179869184 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.2.2
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparseFast [(45, (-1 / 1 : ℚ)), (24, (54804317895 / 68719476736 : ℚ)), (30, (-14638468417 / 17179869184 : ℚ))], (-802251276621185422215 / 1180591620717411303424 : ℚ)⟩, (1431427 / 65536 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((-802251276621185422215 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(45, (-1 / 1 : ℚ)), (24, (54804317895 / 68719476736 : ℚ)), (30, (-14638468417 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-802251276621185422215 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((54804317895 / 68719476736 : ℚ) : ℝ) * (coord x 1 1) + (((-14638468417 / 17179869184 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).2.2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r35 : Term ℚ 50 := ⟨⟨sparseFast [(46, (-1 / 1 : ℚ)), (25, (-20615843021 / 34359738368 : ℚ)), (31, (-14918093689 / 34359738368 : ℚ))], (307549077664994794469 / 1180591620717411303424 : ℚ)⟩, (1431427 / 65536 : ℚ)⟩
private theorem r35_valid (x : Configuration) (_hx : Contains box x) :
    (r35.row.rhs : ℝ) ≤ dot (fun i => (r35.row.weights i : ℝ)) (values x) := by
  change ((307549077664994794469 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(46, (-1 / 1 : ℚ)), (25, (-20615843021 / 34359738368 : ℚ)), (31, (-14918093689 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((307549077664994794469 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((-20615843021 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((-14918093689 / 34359738368 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r36 : Term ℚ 50 := ⟨⟨sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (64088109451 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (6258111 / 16384 : ℚ)⟩
private theorem r36_valid (x : Configuration) (_hx : Contains box x) :
    (r36.row.rhs : ℝ) ≤ dot (fun i => (r36.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (64088109451 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (((64088109451 / 68719476736 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r37 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-54804317895 / 68719476736 : ℚ)), (30, (-251719695 / 4294967296 : ℚ))], (-13795326185212442025 / 295147905179352825856 : ℚ)⟩, (13309839 / 32768 : ℚ)⟩
private theorem r37_valid (x : Configuration) (_hx : Contains box x) :
    (r37.row.rhs : ℝ) ≤ dot (fun i => (r37.row.weights i : ℝ)) (values x) := by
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

private def r38 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (20615843021 / 34359738368 : ℚ)), (31, (-133956095 / 68719476736 : ℚ))], (2761617826226162995 / 2361183241434822606848 : ℚ)⟩, (13309839 / 32768 : ℚ)⟩
private theorem r38_valid (x : Configuration) (_hx : Contains box x) :
    (r38.row.rhs : ℝ) ≤ dot (fun i => (r38.row.weights i : ℝ)) (values x) := by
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

private def r39 : Term ℚ 50 := ⟨⟨sparseFast [(20, (8320 / 8321 : ℚ)), (21, (0 / 1 : ℚ)), (22, (129 / 8321 : ℚ))], (8320 / 8321 : ℚ)⟩, (2988499 / 65536 : ℚ)⟩
private theorem r39_valid (x : Configuration) (_hx : Contains box x) :
    (r39.row.rhs : ℝ) ≤ dot (fun i => (r39.row.weights i : ℝ)) (values x) := by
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

private def r40 : Term ℚ 50 := ⟨⟨sparseFast [(26, (-1056 / 1061 : ℚ)), (27, (96 / 1061 : ℚ)), (28, (37 / 1061 : ℚ))], (543781 / 544293 : ℚ)⟩, (2919677 / 65536 : ℚ)⟩
private theorem r40_valid (x : Configuration) (_hx : Contains box x) :
    (r40.row.rhs : ℝ) ≤ dot (fun i => (r40.row.weights i : ℝ)) (values x) := by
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

private def r41 : Term ℚ 50 := ⟨⟨sparseFast [(29, (-32 / 657 : ℚ)), (30, (544 / 657 : ℚ)), (31, (-367 / 657 : ℚ))], (3277 / 3285 : ℚ)⟩, (839307 / 16384 : ℚ)⟩
private theorem r41_valid (x : Configuration) (_hx : Contains box x) :
    (r41.row.rhs : ℝ) ≤ dot (fun i => (r41.row.weights i : ℝ)) (values x) := by
  change ((3277 / 3285 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(29, (-32 / 657 : ℚ)), (30, (544 / 657 : ℚ)), (31, (-367 / 657 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((3277 / 3285 : ℚ) : ℝ) ≤ ((-32 / 657 : ℚ) : ℝ) * (coord x 3 0) + (((544 / 657 : ℚ) : ℝ) * (coord x 3 1) + (((-367 / 657 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have hq : ((1 / 4 : ℚ) : ℝ) ≤ ((normBounds (box 3)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 3 (q := ((1 / 4 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r42 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (1, (1 / 1 : ℚ)), (2, (1 / 1 : ℚ)), (3, (1 / 1 : ℚ)), (4, (1 / 1 : ℚ)), (5, (1 / 1 : ℚ)), (6, (1 / 1 : ℚ)), (7, (1 / 1 : ℚ)), (8, (1 / 1 : ℚ)), (9, (1 / 1 : ℚ))], (15 / 1 : ℚ)⟩, (704465 / 32768 : ℚ)⟩
private theorem r42_valid (x : Configuration) (_hx : Contains box x) :
    (r42.row.rhs : ℝ) ≤ dot (fun i => (r42.row.weights i : ℝ)) (values x) := by
  change ((15 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (1, (1 / 1 : ℚ)), (2, (1 / 1 : ℚ)), (3, (1 / 1 : ℚ)), (4, (1 / 1 : ℚ)), (5, (1 / 1 : ℚ)), (6, (1 / 1 : ℚ)), (7, (1 / 1 : ℚ)), (8, (1 / 1 : ℚ)), (9, (1 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((15 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (0))))))))))
  have h := FivePointEnergy.Tasks.G6.TightPairBounds.firstMoment_le _hx
  have hl : (15 / 1 : ℚ) ≤ FivePointEnergy.Tasks.G6.TightPairBounds.firstMoment box := by decide +kernel
  have hb := (Rat.cast_le.mpr hl).trans h
  simp [FivePointEnergy.energy, G, chordBase, Fin.sum_univ_succ] at hb ⊢
  linarith only [hb]

private def terms : List (Term ℚ 50) := [r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42]
private theorem admissible (x : Configuration) (hx : Contains box x) :
    ∀ t ∈ terms, (t.row.rhs : ℝ) ≤ dot (fun i => (t.row.weights i : ℝ)) (values x) := by
  intro t ht
  simp only [terms, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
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
  · exact r41_valid x hx
  · exact r42_valid x hx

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

private def address : List (Fin 7 × Bool) := [(3, true), (3, true), (4, false), (0, false), (5, true), (0, false), (6, true), (4, false), (1, true), (2, false), (5, true), (0, false), (3, true), (1, true), (6, false), (2, true), (5, true), (2, true), (1, true), (6, false), (4, false), (5, true), (2, false), (0, false), (6, false), (1, true), (4, true), (3, true)]
private def stage0 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 3 true = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 3 true = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 4 false = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 0 false = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 5 true = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 0 false = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 6 true = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 4 false = stage8 := by
  exact blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage9_eq : child stage8 1 true = stage9 := by
  exact blockEq_sound (by decide +kernel)
private def stage10 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage10_eq : child stage9 2 false = stage10 := by
  exact blockEq_sound (by decide +kernel)
private def stage11 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage11_eq : child stage10 5 true = stage11 := by
  exact blockEq_sound (by decide +kernel)
private def stage12 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage12_eq : child stage11 0 false = stage12 := by
  exact blockEq_sound (by decide +kernel)
private def stage13 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage13_eq : child stage12 3 true = stage13 := by
  exact blockEq_sound (by decide +kernel)
private def stage14 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage14_eq : child stage13 1 true = stage14 := by
  exact blockEq_sound (by decide +kernel)
private def stage15 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage15_eq : child stage14 6 false = stage15 := by
  exact blockEq_sound (by decide +kernel)
private def stage16 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage16_eq : child stage15 2 true = stage16 := by
  exact blockEq_sound (by decide +kernel)
private def stage17 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage17_eq : child stage16 5 true = stage17 := by
  exact blockEq_sound (by decide +kernel)
private def stage18 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage18_eq : child stage17 2 true = stage18 := by
  exact blockEq_sound (by decide +kernel)
private def stage19 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage19_eq : child stage18 1 true = stage19 := by
  exact blockEq_sound (by decide +kernel)
private def stage20 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage20_eq : child stage19 6 false = stage20 := by
  exact blockEq_sound (by decide +kernel)
private def stage21 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage21_eq : child stage20 4 false = stage21 := by
  exact blockEq_sound (by decide +kernel)
private def stage22 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage22_eq : child stage21 5 true = stage22 := by
  exact blockEq_sound (by decide +kernel)
private def stage23 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -42949672960/68719476736, -38654705664/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage23_eq : child stage22 2 false = stage23 := by
  exact blockEq_sound (by decide +kernel)
private def stage24 : Block := ![⟨68719476736/68719476736, 70866960384/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -42949672960/68719476736, -38654705664/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage24_eq : child stage23 0 false = stage24 := by
  exact blockEq_sound (by decide +kernel)
private def stage25 : Block := ![⟨68719476736/68719476736, 70866960384/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -42949672960/68719476736, -38654705664/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage25_eq : child stage24 6 false = stage25 := by
  exact blockEq_sound (by decide +kernel)
private def stage26 : Block := ![⟨68719476736/68719476736, 70866960384/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -42949672960/68719476736, -38654705664/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage26_eq : child stage25 1 true = stage26 := by
  exact blockEq_sound (by decide +kernel)
private def stage27 : Block := ![⟨68719476736/68719476736, 70866960384/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -42949672960/68719476736, -38654705664/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 4294967296/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage27_eq : child stage26 4 true = stage27 := by
  exact blockEq_sound (by decide +kernel)
private def stage28 : Block := ![⟨68719476736/68719476736, 70866960384/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -42949672960/68719476736, -38654705664/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 4294967296/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage28_eq : child stage27 3 true = stage28 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq, stage20_eq, stage21_eq, stage22_eq, stage23_eq, stage24_eq, stage25_eq, stage26_eq, stage27_eq, stage28_eq] <;> rfl

theorem cert8 : StrictOnBlock .g6 (boxAt [(3, true), (3, true), (4, false), (0, false), (5, true), (0, false), (6, true), (4, false), (1, true), (2, false), (5, true), (0, false), (3, true), (1, true), (6, false), (2, true), (5, true), (2, true), (1, true), (6, false), (4, false), (5, true), (2, false), (0, false), (6, false), (1, true), (4, true), (3, true)]) := by
  change StrictOnBlock .g6 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert8

end
end FivePointEnergy.Tasks.G6.Batches.g6_root0_1023031.DualReplacement
