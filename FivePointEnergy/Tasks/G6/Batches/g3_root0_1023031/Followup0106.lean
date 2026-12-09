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

private def box : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -73014444032/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(7092387783 / 8589934592 : ℚ), (0 / 1 : ℚ), (34457922167 / 34359738368 : ℚ), (39313398935 / 17179869184 : ℚ), (111891090095 / 68719476736 : ℚ), (4837136147 / 17179869184 : ℚ), (13743895347 / 17179869184 : ℚ), (150565836833 / 68719476736 : ℚ), (72880472575 / 34359738368 : ℚ), (79409173117 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (58367188275 / 68719476736 : ℚ), (0 / 1 : ℚ), (4953660567 / 34359738368 : ℚ), (-26178848281 / 68719476736 : ℚ), (-65970697667 / 68719476736 : ℚ), (-20615843021 / 34359738368 : ℚ), (-36314145505 / 34359738368 : ℚ), (0 / 1 : ℚ), (4160995839 / 68719476736 : ℚ), (-23645411351 / 68719476736 : ℚ), (59113528375 / 68719476736 : ℚ), (-14507445089 / 34359738368 : ℚ), (-505192569850106870517 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-11750867100182372533 / 73786976294838206464 : ℚ), (-700780885876346736285 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (20612161007105380713 / 2361183241434822606848 : ℚ), (-456302966324318160507 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-8269128700212779497 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (-264246080810711239947 / 2361183241434822606848 : ℚ), (-2729107342720708709 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (-4309042525444640240481 / 4722366482869645213696 : ℚ), (251486972453194416225 / 4722366482869645213696 : ℚ), (43553630926345974525 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (-1920482944897147481 / 36893488147419103232 : ℚ)]
private def hi : Fin 50 → ℚ := ![(66433171859 / 34359738368 : ℚ), (33197553867 / 68719476736 : ℚ), (55846567 / 33554432 : ℚ), (2717475721 / 1073741824 : ℚ), (190854334625 / 68719476736 : ℚ), (50097307835 / 34359738368 : ℚ), (52861135951 / 34359738368 : ℚ), (100364055477 / 34359738368 : ℚ), (154383481983 / 68719476736 : ℚ), (52861135951 / 34359738368 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (19297738557 / 17179869184 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (0 / 1 : ℚ), (-3272356035 / 4294967296 : ℚ), (-15858340785 / 68719476736 : ℚ), (-16003165815 / 17179869184 : ℚ), (4005506841 / 34359738368 : ℚ), (132379129 / 1073741824 : ℚ), (-2721563435 / 17179869184 : ℚ), (65317522443 / 68719476736 : ℚ), (-15858340785 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-78556837404702325095 / 2361183241434822606848 : ℚ), (-934059792120148819125 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (75455054160644417 / 2305843009213693952 : ℚ), (-158850005413000724625 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-78556837404702325095 / 2361183241434822606848 : ℚ), (950662505629553126905 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-65986490019828993615 / 4722366482869645213696 : ℚ), (619009636299664237631 / 4722366482869645213696 : ℚ), (-193440511328074993125 / 295147905179352825856 : ℚ), (299083210590601373869 / 1180591620717411303424 : ℚ), (858662908325792627255 / 2361183241434822606848 : ℚ), (261629782982607532563 / 2361183241434822606848 : ℚ), (-65986490019828993615 / 4722366482869645213696 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def r0 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-730335872980089074043075 / 75557863725914323419136 : ℚ))], (-120116333614465285930400664096598625 / 10384593717069655257060992658440192 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-120116333614465285930400664096598625 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-730335872980089074043075 / 75557863725914323419136 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-120116333614465285930400664096598625 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1 ^ 3) + (((-730335872980089074043075 / 75557863725914323419136 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := Cubic.tangent x 0 1 (t := (493401754145 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (633465 / 65536 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparseFast [(1, (-1 / 1 : ℚ)), (35, (2 / 1 : ℚ)), (36, (2 / 1 : ℚ)), (37, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (39665 / 32768 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(1, (-1 / 1 : ℚ)), (35, (2 / 1 : ℚ)), (36, (2 / 1 : ℚ)), (37, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 1) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (0))))
  have h := pair_eq x 0 2
  norm_num at *
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-2151227315982532204872075 / 302231454903657293676544 : ℚ))], (-607222105984556444336259921723380125 / 83076749736557242056487941267521536 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((-607222105984556444336259921723380125 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-2151227315982532204872075 / 302231454903657293676544 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-607222105984556444336259921723380125 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3 ^ 3) + (((-2151227315982532204872075 / 302231454903657293676544 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := Cubic.tangent x 0 3 (t := (846803266405 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (466473 / 65536 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-4636630007467377402675 / 295147905179352825856 : ℚ))], (-60760561732519012276522137050375 / 2535301200456458802993406410752 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((-60760561732519012276522137050375 / 2535301200456458802993406410752 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-4636630007467377402675 / 295147905179352825856 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-60760561732519012276522137050375 / 2535301200456458802993406410752 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4 ^ 3) + (((-4636630007467377402675 / 295147905179352825856 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := Cubic.tangent x 0 4 (t := (39313398935 / 17179869184 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (586815 / 65536 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-207923489049195792081075 / 18889465931478580854784 : ℚ))], (-18246242782267278927683127381346375 / 1298074214633706907132624082305024 : ℚ)⟩, (31755 / 65536 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((-18246242782267278927683127381346375 / 1298074214633706907132624082305024 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-207923489049195792081075 / 18889465931478580854784 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-18246242782267278927683127381346375 / 1298074214633706907132624082305024 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2 ^ 3) + (((-207923489049195792081075 / 18889465931478580854784 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := Cubic.tangent x 1 2 (t := (263263802455 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-3580910188386982456341675 / 302231454903657293676544 : ℚ))], (-1304092091067071456301335140954214125 / 83076749736557242056487941267521536 : ℚ)⟩, (33781 / 65536 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((-1304092091067071456301335140954214125 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-3580910188386982456341675 / 302231454903657293676544 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1304092091067071456301335140954214125 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2 ^ 3) + (((-3580910188386982456341675 / 302231454903657293676544 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := Cubic.tangent x 1 2 (t := (1092536832085 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (749785 / 65536 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-382140398620908740937843 / 302231454903657293676544 : ℚ))], (-45462419636088826322719438693579929 / 83076749736557242056487941267521536 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((-45462419636088826322719438693579929 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-382140398620908740937843 / 302231454903657293676544 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-45462419636088826322719438693579929 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3 ^ 3) + (((-382140398620908740937843 / 302231454903657293676544 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := Cubic.tangent x 1 3 (t := (356903534409 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (82863 / 65536 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-566683977927864751227 / 295147905179352825856 : ℚ))], (-2596148429154077018678025946923 / 2535301200456458802993406410752 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((-2596148429154077018678025946923 / 2535301200456458802993406410752 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-566683977927864751227 / 295147905179352825856 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2596148429154077018678025946923 / 2535301200456458802993406410752 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4 ^ 3) + (((-566683977927864751227 / 295147905179352825856 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := Cubic.tangent x 1 4 (t := (13743895347 / 17179869184 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparseFast [(6, (-1 / 1 : ℚ)), (25, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (25435 / 16384 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(6, (-1 / 1 : ℚ)), (25, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-18143225038058715703726803 / 1208925819614629174706176 : ℚ))], (-14872701066358024271452461587162907849 / 664613997892457936451903530140172288 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((-14872701066358024271452461587162907849 / 664613997892457936451903530140172288 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-18143225038058715703726803 / 1208925819614629174706176 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-14872701066358024271452461587162907849 / 664613997892457936451903530140172288 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3 ^ 3) + (((-18143225038058715703726803 / 1208925819614629174706176 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := Cubic.tangent x 2 3 (t := (2459215663449 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (491773 / 32768 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-15934689848265981391875 / 1180591620717411303424 : ℚ))], (-387109242159226589378668755109375 / 20282409603651670423947251286016 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((-387109242159226589378668755109375 / 20282409603651670423947251286016 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-15934689848265981391875 / 1180591620717411303424 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-387109242159226589378668755109375 / 20282409603651670423947251286016 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4 ^ 3) + (((-15934689848265981391875 / 1180591620717411303424 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := Cubic.tangent x 2 4 (t := (72880472575 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (876583 / 65536 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-18917450325377026487067 / 4722366482869645213696 : ℚ))], (-500739695940037424868732588192613 / 162259276829213363391578010288128 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((-500739695940037424868732588192613 / 162259276829213363391578010288128 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-18917450325377026487067 / 4722366482869645213696 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-500739695940037424868732588192613 / 162259276829213363391578010288128 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4 ^ 3) + (((-18917450325377026487067 / 4722366482869645213696 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := Cubic.tangent x 3 4 (t := (79409173117 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparseFast [(9, (-1 / 1 : ℚ)), (31, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (2409 / 2048 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(9, (-1 / 1 : ℚ)), (31, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-19297738557 / 17179869184 : ℚ))], (0 / 1 : ℚ)⟩, (1266931 / 65536 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-19297738557 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-19297738557 / 17179869184 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (20615843021 / 34359738368 : ℚ)), (25, (-4953660567 / 34359738368 : ℚ))], (102123888628589852907 / 1180591620717411303424 : ℚ)⟩, (1266931 / 65536 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((102123888628589852907 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (20615843021 / 34359738368 : ℚ)), (25, (-4953660567 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((102123888628589852907 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((20615843021 / 34359738368 : ℚ) : ℝ) * (coord x 0 2) + (((-4953660567 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparseFast [(35, (-1 / 1 : ℚ)), (20, (-16003165815 / 17179869184 : ℚ)), (26, (58367188275 / 68719476736 : ℚ))], (-934059792120148819125 / 1180591620717411303424 : ℚ)⟩, (158661 / 65536 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((-934059792120148819125 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(35, (-1 / 1 : ℚ)), (20, (-16003165815 / 17179869184 : ℚ)), (26, (58367188275 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-934059792120148819125 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((-16003165815 / 17179869184 : ℚ) : ℝ) * (coord x 0 0) + (((58367188275 / 68719476736 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.2.2
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparseFast [(37, (-1 / 1 : ℚ)), (22, (132379129 / 1073741824 : ℚ)), (28, (4953660567 / 34359738368 : ℚ))], (655761271221106143 / 36893488147419103232 : ℚ)⟩, (158661 / 65536 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((655761271221106143 / 36893488147419103232 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(37, (-1 / 1 : ℚ)), (22, (132379129 / 1073741824 : ℚ)), (28, (4953660567 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((655761271221106143 / 36893488147419103232 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (((132379129 / 1073741824 : ℚ) : ℝ) * (coord x 0 2) + (((4953660567 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.2.2
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (2721563435 / 17179869184 : ℚ)), (29, (-19297738557 / 17179869184 : ℚ))], (52520019634920863295 / 295147905179352825856 : ℚ)⟩, (466473 / 32768 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((52520019634920863295 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(38, (1 / 1 : ℚ)), (20, (2721563435 / 17179869184 : ℚ)), (29, (-19297738557 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((52520019634920863295 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((2721563435 / 17179869184 : ℚ) : ℝ) * (coord x 0 0) + (((-19297738557 / 17179869184 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (14507445089 / 34359738368 : ℚ)), (31, (-4953660567 / 34359738368 : ℚ))], (71864958665297105463 / 1180591620717411303424 : ℚ)⟩, (466473 / 32768 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((71864958665297105463 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (14507445089 / 34359738368 : ℚ)), (31, (-4953660567 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((71864958665297105463 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((14507445089 / 34359738368 : ℚ) : ℝ) * (coord x 0 2) + (((-4953660567 / 34359738368 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (16003165815 / 17179869184 : ℚ)), (26, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (749785 / 32768 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (16003165815 / 17179869184 : ℚ)), (26, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((16003165815 / 17179869184 : ℚ) : ℝ) * (coord x 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (65970697667 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (749785 / 32768 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (65970697667 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 1) + (((65970697667 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (-4160995839 / 68719476736 : ℚ)), (28, (20615843021 / 34359738368 : ℚ))], (85782437027858189619 / 2361183241434822606848 : ℚ)⟩, (749785 / 32768 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((85782437027858189619 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (-4160995839 / 68719476736 : ℚ)), (28, (20615843021 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((85782437027858189619 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((-4160995839 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((20615843021 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparseFast [(44, (1 / 1 : ℚ)), (23, (2721563435 / 17179869184 : ℚ)), (29, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (165727 / 65536 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(44, (1 / 1 : ℚ)), (23, (2721563435 / 17179869184 : ℚ)), (29, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((2721563435 / 17179869184 : ℚ) : ℝ) * (coord x 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparseFast [(46, (1 / 1 : ℚ)), (25, (14507445089 / 34359738368 : ℚ)), (31, (20615843021 / 34359738368 : ℚ))], (-299083210590601373869 / 1180591620717411303424 : ℚ)⟩, (165727 / 65536 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((-299083210590601373869 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(46, (1 / 1 : ℚ)), (25, (14507445089 / 34359738368 : ℚ)), (31, (20615843021 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-299083210590601373869 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((14507445089 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((20615843021 / 34359738368 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparseFast [(47, (1 / 1 : ℚ)), (26, (2721563435 / 17179869184 : ℚ)), (29, (16003165815 / 17179869184 : ℚ))], (-43553630926345974525 / 295147905179352825856 : ℚ)⟩, (281253 / 16384 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((-43553630926345974525 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(47, (1 / 1 : ℚ)), (26, (2721563435 / 17179869184 : ℚ)), (29, (16003165815 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-43553630926345974525 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((2721563435 / 17179869184 : ℚ) : ℝ) * (coord x 2 0) + (((16003165815 / 17179869184 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-59113528375 / 68719476736 : ℚ)), (30, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (491773 / 16384 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-59113528375 / 68719476736 : ℚ)), (30, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-59113528375 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (14507445089 / 34359738368 : ℚ)), (31, (-4160995839 / 68719476736 : ℚ))], (60365418649849984671 / 2361183241434822606848 : ℚ)⟩, (491773 / 16384 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((60365418649849984671 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (14507445089 / 34359738368 : ℚ)), (31, (-4160995839 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((60365418649849984671 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((14507445089 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (((-4160995839 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def terms : List (Term ℚ 50) := [r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33]
private theorem admissible (x : Configuration) (hx : Contains box x) :
    ∀ t ∈ terms, (t.row.rhs : ℝ) ≤ dot (fun i => (t.row.weights i : ℝ)) (values x) := by
  intro t ht
  simp only [terms, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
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

private def address : List (Fin 7 × Bool) := [(3, true), (4, false), (5, true), (6, true), (1, true), (2, false), (0, false), (0, true), (4, false), (3, true), (5, true), (6, false), (1, true), (2, true), (3, true), (4, false), (5, false), (3, false), (6, true)]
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
private def stage5 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 1 true = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 2 false = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 0 false = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 0 true = stage8 := by
  exact blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage9_eq : child stage8 4 false = stage9 := by
  exact blockEq_sound (by decide +kernel)
private def stage10 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage10_eq : child stage9 3 true = stage10 := by
  exact blockEq_sound (by decide +kernel)
private def stage11 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage11_eq : child stage10 5 true = stage11 := by
  exact blockEq_sound (by decide +kernel)
private def stage12 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage12_eq : child stage11 6 false = stage12 := by
  exact blockEq_sound (by decide +kernel)
private def stage13 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage13_eq : child stage12 1 true = stage13 := by
  exact blockEq_sound (by decide +kernel)
private def stage14 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage14_eq : child stage13 2 true = stage14 := by
  exact blockEq_sound (by decide +kernel)
private def stage15 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage15_eq : child stage14 3 true = stage15 := by
  exact blockEq_sound (by decide +kernel)
private def stage16 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage16_eq : child stage15 4 false = stage16 := by
  exact blockEq_sound (by decide +kernel)
private def stage17 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage17_eq : child stage16 5 false = stage17 := by
  exact blockEq_sound (by decide +kernel)
private def stage18 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -73014444032/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage18_eq : child stage17 3 false = stage18 := by
  exact blockEq_sound (by decide +kernel)
private def stage19 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -73014444032/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩]
private theorem stage19_eq : child stage18 6 true = stage19 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq] <;> rfl

theorem cert106 : StrictOnBlock .g3 (boxAt [(3, true), (4, false), (5, true), (6, true), (1, true), (2, false), (0, false), (0, true), (4, false), (3, true), (5, true), (6, false), (1, true), (2, true), (3, true), (4, false), (5, false), (3, false), (6, true)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert106

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031.FollowupDual
