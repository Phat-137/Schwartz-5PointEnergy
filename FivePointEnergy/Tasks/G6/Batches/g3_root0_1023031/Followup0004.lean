module

public import FivePointEnergy.Tasks.G6.GeometryDual.CubicIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
import FivePointEnergy.Tasks.G6.GeometryDual.PairSquare
public import FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031.FollowupDual
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (143454799917 / 68719476736 : ℚ), (0 / 1 : ℚ), (91625968981 / 68719476736 : ℚ), (29451204315 / 17179869184 : ℚ), (2 / 1 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1577491575 / 2147483648 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-61083979321 / 68719476736 : ℚ), (-61083979321 / 68719476736 : ℚ), (-11453246123 / 34359738368 : ℚ), (-5 / 4 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-45812984491 / 68719476736 : ℚ), (22906492245 / 34359738368 : ℚ), (-20615843021 / 34359738368 : ℚ), (-1282763565741 / 1099511627776 : ℚ), (0 / 1 : ℚ), (-6528259500227982979 / 73786976294838206464 : ℚ), (-105 / 64 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-962072674311 / 1099511627776 : ℚ), (0 / 1 : ℚ), (-11750867100182372533 / 73786976294838206464 : ℚ), (24986066046202149525 / 73786976294838206464 : ℚ), (-63600895394150492953 / 295147905179352825856 : ℚ), (-11712218460384391103 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (-61083979321 / 68719476736 : ℚ), (-236118324152644857583 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-21081993228282859481 / 147573952589676412928 : ℚ)]
private def hi : Fin 50 → ℚ := ![(52363956449 / 34359738368 : ℚ), (2162595407 / 2147483648 : ℚ), (141492230437 / 68719476736 : ℚ), (2717475721 / 1073741824 : ℚ), (33268953023 / 8589934592 : ℚ), (102824698525 / 34359738368 : ℚ), (183251937963 / 68719476736 : ℚ), (32541762793 / 8589934592 : ℚ), (170162513823 / 68719476736 : ℚ), (152709948303 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (21 / 16 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (-7635497415 / 17179869184 : ℚ), (-7635497415 / 17179869184 : ℚ), (11453246123 / 34359738368 : ℚ), (-3272356035 / 4294967296 : ℚ), (1041204193 / 4294967296 : ℚ), (1022611261 / 4294967296 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (954437177 / 8589934592 : ℚ), (-12044932843096778625 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (6528259500227982979 / 73786976294838206464 : ℚ), (-5162114075612905125 / 9223372036854775808 : ℚ), (0 / 1 : ℚ), (582880312530534053 / 9223372036854775808 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (544021625066497921 / 18446744073709551616 : ℚ), (305419896605 / 274877906944 : ℚ), (0 / 1 : ℚ), (11712218460384391103 / 147573952589676412928 : ℚ), (2798439397281537710611 / 4722366482869645213696 : ℚ), (-174902462323415046675 / 590295810358705651712 : ℚ), (236118324152644857583 / 1180591620717411303424 : ℚ), (229064922455 / 274877906944 : ℚ), (1041204193 / 4294967296 : ℚ), (976018205117250197 / 36893488147419103232 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def r0 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-666302096203242791573043 / 302231454903657293676544 : ℚ))], (-104670641842392041371512023563212921 / 83076749736557242056487941267521536 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-104670641842392041371512023563212921 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-666302096203242791573043 / 302231454903657293676544 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-104670641842392041371512023563212921 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1 ^ 3) + (((-666302096203242791573043 / 302231454903657293676544 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := Cubic.tangent x 0 1 (t := (471275608041 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (144481 / 65536 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-2942947537283455054012443 / 302231454903657293676544 : ℚ))], (-971609825921728633476342021649764379 / 83076749736557242056487941267521536 : ℚ)⟩, (15499 / 16384 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((-971609825921728633476342021649764379 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-2942947537283455054012443 / 302231454903657293676544 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-971609825921728633476342021649764379 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3 ^ 3) + (((-2942947537283455054012443 / 302231454903657293676544 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := Cubic.tangent x 0 3 (t := (990445613059 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-13513534609975048717404075 / 1208925819614629174706176 : ℚ))], (-9560300765264822559716193361714153875 / 664613997892457936451903530140172288 : ℚ)⟩, (885 / 16384 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((-9560300765264822559716193361714153875 / 664613997892457936451903530140172288 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-13513534609975048717404075 / 1208925819614629174706176 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-9560300765264822559716193361714153875 / 664613997892457936451903530140172288 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3 ^ 3) + (((-13513534609975048717404075 / 1208925819614629174706176 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := Cubic.tangent x 0 3 (t := (2122383456555 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (321625 / 32768 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-12 / 1 : ℚ))], (-16 / 1 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((-16 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-12 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-16 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4 ^ 3) + (((-12 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := Cubic.tangent x 0 4 (t := (2 / 1 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (217055 / 32768 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-4841254740979452024904827 / 302231454903657293676544 : ℚ))], (-2050005474633738678428628177279677227 / 83076749736557242056487941267521536 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((-2050005474633738678428628177279677227 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-4841254740979452024904827 / 302231454903657293676544 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2050005474633738678428628177279677227 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2 ^ 3) + (((-4841254740979452024904827 / 302231454903657293676544 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := Cubic.tangent x 1 2 (t := (1270335223603 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (262445 / 16384 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-792968897006785288171875 / 302231454903657293676544 : ℚ))], (-135894646290707453559463825431640625 / 83076749736557242056487941267521536 : ℚ)⟩, (12403 / 65536 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((-135894646290707453559463825431640625 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-792968897006785288171875 / 302231454903657293676544 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-135894646290707453559463825431640625 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3 ^ 3) + (((-792968897006785288171875 / 302231454903657293676544 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := Cubic.tangent x 1 3 (t := (514123492625 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-285468802922442703741875 / 75557863725914323419136 : ℚ))], (-29353243598792809968844186293234375 / 10384593717069655257060992658440192 : ℚ)⟩, (53133 / 65536 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((-29353243598792809968844186293234375 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-285468802922442703741875 / 75557863725914323419136 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-29353243598792809968844186293234375 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3 ^ 3) + (((-285468802922442703741875 / 75557863725914323419136 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := Cubic.tangent x 1 3 (t := (308474095575 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (116643 / 32768 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-25185954575121522535083 / 4722366482869645213696 : ℚ))], (-769229164218986552701669147420141 / 162259276829213363391578010288128 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((-769229164218986552701669147420141 / 162259276829213363391578010288128 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-25185954575121522535083 / 4722366482869645213696 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-769229164218986552701669147420141 / 162259276829213363391578010288128 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4 ^ 3) + (((-25185954575121522535083 / 4722366482869645213696 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := Cubic.tangent x 1 4 (t := (91625968981 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (34993 / 16384 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-1002655136064432349558827 / 75557863725914323419136 : ℚ))], (-193217070037427256736272240584514477 / 10384593717069655257060992658440192 : ℚ)⟩, (2419 / 32768 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((-193217070037427256736272240584514477 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-1002655136064432349558827 / 75557863725914323419136 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-193217070037427256736272240584514477 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3 ^ 3) + (((-1002655136064432349558827 / 75557863725914323419136 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := Cubic.tangent x 2 3 (t := (578116232853 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-70628866441743854513883 / 4722366482869645213696 : ℚ))], (-3612363721503116282088191844575291 / 162259276829213363391578010288128 : ℚ)⟩, (30349 / 32768 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((-3612363721503116282088191844575291 / 162259276829213363391578010288128 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-70628866441743854513883 / 4722366482869645213696 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-3612363721503116282088191844575291 / 162259276829213363391578010288128 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3 ^ 3) + (((-70628866441743854513883 / 4722366482869645213696 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := Cubic.tangent x 2 3 (t := (153437138531 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (972015 / 65536 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-4303328738645892394053723 / 302231454903657293676544 : ℚ))], (-1718006899783866907189117744434406789 / 83076749736557242056487941267521536 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((-1718006899783866907189117744434406789 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-4303328738645892394053723 / 302231454903657293676544 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1718006899783866907189117744434406789 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4 ^ 3) + (((-4303328738645892394053723 / 302231454903657293676544 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := Cubic.tangent x 2 4 (t := (1197682308829 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (58321 / 4096 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-566683977927864751227 / 295147905179352825856 : ℚ))], (-2596148429154077018678025946923 / 2535301200456458802993406410752 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((-2596148429154077018678025946923 / 2535301200456458802993406410752 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-566683977927864751227 / 295147905179352825856 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2596148429154077018678025946923 / 2535301200456458802993406410752 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4 ^ 3) + (((-566683977927864751227 / 295147905179352825856 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := Cubic.tangent x 3 4 (t := (13743895347 / 17179869184 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (38881 / 32768 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparseFast [(32, (1 / 1 : ℚ)), (20, (7635497415 / 17179869184 : ℚ)), (23, (-21 / 16 : ℚ))], (160345445715 / 274877906944 : ℚ)⟩, (144481 / 32768 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((160345445715 / 274877906944 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(32, (1 / 1 : ℚ)), (20, (7635497415 / 17179869184 : ℚ)), (23, (-21 / 16 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((160345445715 / 274877906944 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((7635497415 / 17179869184 : ℚ) : ℝ) * (coord x 0 0) + (((-21 / 16 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (11453246123 / 34359738368 : ℚ)), (25, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (144481 / 32768 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (11453246123 / 34359738368 : ℚ)), (25, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((11453246123 / 34359738368 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-21 / 16 : ℚ))], (0 / 1 : ℚ)⟩, (321625 / 16384 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-21 / 16 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-21 / 16 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (20615843021 / 34359738368 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (321625 / 16384 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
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

private def r25 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (3272356035 / 4294967296 : ℚ)), (26, (7635497415 / 17179869184 : ℚ))], (-24986066046202149525 / 73786976294838206464 : ℚ)⟩, (497783 / 65536 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((-24986066046202149525 / 73786976294838206464 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (3272356035 / 4294967296 : ℚ)), (26, (7635497415 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-24986066046202149525 / 73786976294838206464 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((3272356035 / 4294967296 : ℚ) : ℝ) * (coord x 1 0) + (((7635497415 / 17179869184 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (61083979321 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (262445 / 8192 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (61083979321 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 1) + (((61083979321 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (0 / 1 : ℚ)), (28, (11453246123 / 34359738368 : ℚ))], (0 / 1 : ℚ)⟩, (262445 / 8192 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (0 / 1 : ℚ)), (28, (11453246123 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 2) + (((11453246123 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparseFast [(44, (1 / 1 : ℚ)), (23, (0 / 1 : ℚ)), (29, (7635497415 / 17179869184 : ℚ))], (0 / 1 : ℚ)⟩, (116643 / 16384 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(44, (1 / 1 : ℚ)), (23, (0 / 1 : ℚ)), (29, (7635497415 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 0) + (((7635497415 / 17179869184 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparseFast [(45, (1 / 1 : ℚ)), (24, (-22906492245 / 34359738368 : ℚ)), (30, (61083979321 / 68719476736 : ℚ))], (1399219698610226865645 / 2361183241434822606848 : ℚ)⟩, (116643 / 16384 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((1399219698610226865645 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(45, (1 / 1 : ℚ)), (24, (-22906492245 / 34359738368 : ℚ)), (30, (61083979321 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((1399219698610226865645 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-22906492245 / 34359738368 : ℚ) : ℝ) * (coord x 1 1) + (((61083979321 / 68719476736 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparseFast [(46, (1 / 1 : ℚ)), (25, (20615843021 / 34359738368 : ℚ)), (31, (11453246123 / 34359738368 : ℚ))], (-236118324152644857583 / 1180591620717411303424 : ℚ)⟩, (116643 / 16384 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((-236118324152644857583 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(46, (1 / 1 : ℚ)), (25, (20615843021 / 34359738368 : ℚ)), (31, (11453246123 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-236118324152644857583 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((20615843021 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((11453246123 / 34359738368 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (3272356035 / 4294967296 : ℚ))], (0 / 1 : ℚ)⟩, (972015 / 32768 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (3272356035 / 4294967296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (((3272356035 / 4294967296 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-22906492245 / 34359738368 : ℚ)), (30, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (233265 / 65536 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-22906492245 / 34359738368 : ℚ)), (30, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-22906492245 / 34359738368 : ℚ) : ℝ) * (coord x 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-1 / 1 : ℚ)), (30, (-1041204193 / 4294967296 : ℚ))], (-1041204193 / 4294967296 : ℚ)⟩, (1710765 / 65536 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((-1041204193 / 4294967296 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-1 / 1 : ℚ)), (30, (-1041204193 / 4294967296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1041204193 / 4294967296 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-1 / 1 : ℚ) : ℝ) * (coord x 2 1) + (((-1041204193 / 4294967296 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (20615843021 / 34359738368 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (972015 / 32768 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (20615843021 / 34359738368 : ℚ)), (31, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((20615843021 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def terms : List (Term ℚ 50) := [r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34]
private theorem admissible (x : Configuration) (hx : Contains box x) :
    ∀ t ∈ terms, (t.row.rhs : ℝ) ≤ dot (fun i => (t.row.weights i : ℝ)) (values x) := by
  intro t ht
  simp only [terms, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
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

private theorem arithmetic : sparseCheck lo hi objective terms (51) = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g3 box := by
  intro x hx _
  have h := check_sound lo hi objective (values x) terms (51)
    (valueBounds x hx) (admissible x hx)
    (by simpa only [sparseCheck_eq_check] using arithmetic)
  rw [PotentialId.tbpEnergy_eq, Cubic.energy_eq]
  change ((51 : ℚ) : ℝ) < dot (fun i => (sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)] i : ℝ)) (values x) at h
  rw [dot_sparseFast] at h
  norm_num [values, CubicIntervals.values, CubicIntervals.slots, CubicIntervals.Slot.value, add_assoc] at h ⊢
  exact h

private def address : List (Fin 7 × Bool) := [(3, true), (4, false), (5, true), (6, true), (1, false), (2, false), (3, true), (0, false), (4, false)]
private def stage0 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 3 true = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 4 false = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 5 true = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 6 true = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 1 false = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 2 false = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 3 true = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 0 false = stage8 := by
  exact blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage9_eq : child stage8 4 false = stage9 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq] <;> rfl

theorem cert4 : StrictOnBlock .g3 (boxAt [(3, true), (4, false), (5, true), (6, true), (1, false), (2, false), (3, true), (0, false), (4, false)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert4

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031.FollowupDual
