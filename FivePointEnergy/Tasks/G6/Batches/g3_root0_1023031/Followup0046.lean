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

private def box : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -34359738368/68719476736, -17179869184/68719476736⟩, ⟨-85899345920/68719476736, -77309411328/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(18318492141 / 34359738368 : ℚ), (0 / 1 : ℚ), (18318492141 / 34359738368 : ℚ), (39313398935 / 17179869184 : ℚ), (14674550055 / 17179869184 : ℚ), (43594015445 / 34359738368 : ℚ), (16169288643 / 68719476736 : ℚ), (114040538421 / 68719476736 : ℚ), (156809544229 / 68719476736 : ℚ), (16169288643 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (58367188275 / 68719476736 : ℚ), (0 / 1 : ℚ), (4953660567 / 34359738368 : ℚ), (-30541989661 / 68719476736 : ℚ), (-54975581389 / 68719476736 : ℚ), (-60634832415 / 68719476736 : ℚ), (-73792726697 / 68719476736 : ℚ), (3272356035 / 17179869184 : ℚ), (4842647689 / 34359738368 : ℚ), (-30541989661 / 68719476736 : ℚ), (7635497415 / 17179869184 : ℚ), (-60634832415 / 68719476736 : ℚ), (-589391331488575059177 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-34561373824233446295 / 147573952589676412928 : ℚ), (-1424032747206860156229 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (23988832896872979663 / 1180591620717411303424 : ℚ), (-589391331488575059177 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-34561373824233446295 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (-375442801135189784141 / 1180591620717411303424 : ℚ), (-37616889877694708475 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (-3022314549058563169321 / 4722366482869645213696 : ℚ), (1295705996395911468225 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (24986066046202149525 / 295147905179352825856 : ℚ), (-37616889877694708475 / 147573952589676412928 : ℚ)]
private def hi : Fin 50 → ℚ := ![(63529927571 / 34359738368 : ℚ), (54589972339 / 68719476736 : ℚ), (63529927571 / 34359738368 : ℚ), (2717475721 / 1073741824 : ℚ), (45312736179 / 17179869184 : ℚ), (58746582153 / 17179869184 : ℚ), (65447120701 / 68719476736 : ℚ), (13616637057 / 4294967296 : ℚ), (177143540031 / 68719476736 : ℚ), (65447120701 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (19297738557 / 17179869184 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (0 / 1 : ℚ), (-7635497415 / 17179869184 : ℚ), (-35995916385 / 68719476736 : ℚ), (-13743895347 / 17179869184 : ℚ), (6829264769 / 17179869184 : ℚ), (620384165 / 2147483648 : ℚ), (0 / 1 : ℚ), (54975581389 / 68719476736 : ℚ), (-35995916385 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-178311551569403690295 / 2361183241434822606848 : ℚ), (-802192527350245456425 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (353614056264724045 / 4611686018427387904 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-178311551569403690295 / 2361183241434822606848 : ℚ), (2253776695836772679717 / 4722366482869645213696 : ℚ), (-24986066046202149525 / 295147905179352825856 : ℚ), (-174315541295257484265 / 2361183241434822606848 : ℚ), (932813132452630894921 / 4722366482869645213696 : ℚ), (-58300820774471682225 / 295147905179352825856 : ℚ), (3676582901995134732225 / 4722366482869645213696 : ℚ), (2253776695836772679717 / 4722366482869645213696 : ℚ), (375442801135189784141 / 1180591620717411303424 : ℚ), (-174315541295257484265 / 2361183241434822606848 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def r0 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-468574805173797817056147 / 75557863725914323419136 : ℚ))], (-61728612867898172080775687288303657 / 10384593717069655257060992658440192 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-61728612867898172080775687288303657 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-468574805173797817056147 / 75557863725914323419136 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-61728612867898172080775687288303657 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1 ^ 3) + (((-468574805173797817056147 / 75557863725914323419136 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := Cubic.tangent x 0 1 (t := (395210831993 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (50803 / 8192 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-160796186265716961659283 / 18889465931478580854784 : ℚ))], (-12408855690748245507014834123956009 / 1298074214633706907132624082305024 : ℚ)⟩, (38209 / 65536 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((-12408855690748245507014834123956009 / 1298074214633706907132624082305024 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-160796186265716961659283 / 18889465931478580854784 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-12408855690748245507014834123956009 / 1298074214633706907132624082305024 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3 ^ 3) + (((-160796186265716961659283 / 18889465931478580854784 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := Cubic.tangent x 0 3 (t := (231513992569 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-707520280040147701018827 / 75557863725914323419136 : ℚ))], (-114531897813162811848936038892204477 / 10384593717069655257060992658440192 : ℚ)⟩, (27327 / 65536 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((-114531897813162811848936038892204477 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-707520280040147701018827 / 75557863725914323419136 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-114531897813162811848936038892204477 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3 ^ 3) + (((-707520280040147701018827 / 75557863725914323419136 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := Cubic.tangent x 0 3 (t := (485633702853 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (290571 / 32768 : ℚ)⟩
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

private def r6 : Term ℚ 50 := ⟨⟨sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (871381 / 65536 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-37843995153686948183907 / 4722366482869645213696 : ℚ))], (-1416816432415350628817963250331953 / 162259276829213363391578010288128 : ℚ)⟩, (25311 / 65536 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((-1416816432415350628817963250331953 / 162259276829213363391578010288128 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-37843995153686948183907 / 4722366482869645213696 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1416816432415350628817963250331953 / 162259276829213363391578010288128 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2 ^ 3) + (((-37843995153686948183907 / 4722366482869645213696 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := Cubic.tangent x 1 2 (t := (112315025937 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-2698855882289884427067 / 295147905179352825856 : ℚ))], (-26982840052539651414874537682613 / 2535301200456458802993406410752 : ℚ)⟩, (40225 / 65536 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((-26982840052539651414874537682613 / 2535301200456458802993406410752 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-2698855882289884427067 / 295147905179352825856 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-26982840052539651414874537682613 / 2535301200456458802993406410752 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2 ^ 3) + (((-2698855882289884427067 / 295147905179352825856 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := Cubic.tangent x 1 2 (t := (29993643117 / 17179869184 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (285329 / 32768 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-535902294237271065603723 / 75557863725914323419136 : ℚ))], (-75499928850905250520033364168274461 / 10384593717069655257060992658440192 : ℚ)⟩, (14595 / 32768 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((-75499928850905250520033364168274461 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-535902294237271065603723 / 75557863725914323419136 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-75499928850905250520033364168274461 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3 ^ 3) + (((-535902294237271065603723 / 75557863725914323419136 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := Cubic.tangent x 1 3 (t := (422651272421 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-2534795261119391489556627 / 302231454903657293676544 : ℚ))], (-776662699070427600299058524975939927 / 83076749736557242056487941267521536 : ℚ)⟩, (18173 / 32768 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((-776662699070427600299058524975939927 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-2534795261119391489556627 / 302231454903657293676544 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-776662699070427600299058524975939927 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3 ^ 3) + (((-2534795261119391489556627 / 302231454903657293676544 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := Cubic.tangent x 1 3 (t := (919201693703 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (511865 / 65536 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-369823222265173491282075 / 302231454903657293676544 : ℚ))], (-43282205764070597047145867918905125 / 83076749736557242056487941267521536 : ℚ)⟩, (17417 / 65536 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((-43282205764070597047145867918905125 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-369823222265173491282075 / 302231454903657293676544 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-43282205764070597047145867918905125 / 83076749736557242056487941267521536 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4 ^ 3) + (((-369823222265173491282075 / 302231454903657293676544 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := Cubic.tangent x 1 4 (t := (351104553405 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-105887366116724469210267 / 75557863725914323419136 : ℚ))], (-6631081052321037978817972105579813 / 10384593717069655257060992658440192 : ℚ)⟩, (48119 / 65536 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((-6631081052321037978817972105579813 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-105887366116724469210267 / 75557863725914323419136 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-6631081052321037978817972105579813 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4 ^ 3) + (((-105887366116724469210267 / 75557863725914323419136 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := Cubic.tangent x 1 4 (t := (187871734717 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (44373 / 32768 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-940759035913921790491875 / 75557863725914323419136 : ℚ))], (-175604530180754390475305545465359375 / 10384593717069655257060992658440192 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((-175604530180754390475305545465359375 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-940759035913921790491875 / 75557863725914323419136 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-175604530180754390475305545465359375 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3 ^ 3) + (((-940759035913921790491875 / 75557863725914323419136 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := Cubic.tangent x 2 3 (t := (559987808175 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (407989 / 32768 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-1297862449699709978529483 / 75557863725914323419136 : ℚ))], (-284551657081010282294273481886286659 / 10384593717069655257060992658440192 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((-284551657081010282294273481886286659 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-1297862449699709978529483 / 75557863725914323419136 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-284551657081010282294273481886286659 / 10384593717069655257060992658440192 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4 ^ 3) + (((-1297862449699709978529483 / 75557863725914323419136 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := Cubic.tangent x 2 4 (t := (657739170619 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (281429 / 16384 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-304927289163545403 / 288230376151711744 : ℚ))], (-32405039651729397101012299 / 77371252455336267181195264 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((-32405039651729397101012299 / 77371252455336267181195264 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-304927289163545403 / 288230376151711744 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-32405039651729397101012299 / 77371252455336267181195264 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4 ^ 3) + (((-304927289163545403 / 288230376151711744 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := Cubic.tangent x 3 4 (t := (318814099 / 536870912 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (17333 / 16384 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-19297738557 / 17179869184 : ℚ))], (0 / 1 : ℚ)⟩, (50803 / 4096 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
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

private def r23 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (60634832415 / 68719476736 : ℚ)), (25, (-4953660567 / 34359738368 : ℚ))], (300364378320838879305 / 2361183241434822606848 : ℚ)⟩, (50803 / 4096 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((300364378320838879305 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (60634832415 / 68719476736 : ℚ)), (25, (-4953660567 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((300364378320838879305 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((60634832415 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((-4953660567 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-19297738557 / 17179869184 : ℚ))], (0 / 1 : ℚ)⟩, (290571 / 16384 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-19297738557 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-19297738557 / 17179869184 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (60634832415 / 68719476736 : ℚ)), (31, (-4953660567 / 34359738368 : ℚ))], (300364378320838879305 / 2361183241434822606848 : ℚ)⟩, (290571 / 16384 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((300364378320838879305 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (60634832415 / 68719476736 : ℚ)), (31, (-4953660567 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((300364378320838879305 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((60634832415 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((-4953660567 / 34359738368 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (13743895347 / 17179869184 : ℚ)), (26, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (285329 / 16384 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (13743895347 / 17179869184 : ℚ)), (26, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((13743895347 / 17179869184 : ℚ) : ℝ) * (coord x 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (-3272356035 / 17179869184 : ℚ)), (27, (54975581389 / 68719476736 : ℚ))], (179899675535927832615 / 1180591620717411303424 : ℚ)⟩, (285329 / 16384 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((179899675535927832615 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (-3272356035 / 17179869184 : ℚ)), (27, (54975581389 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((179899675535927832615 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-3272356035 / 17179869184 : ℚ) : ℝ) * (coord x 1 1) + (((54975581389 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (-4842647689 / 34359738368 : ℚ)), (28, (60634832415 / 68719476736 : ℚ))], (293633131067402038935 / 2361183241434822606848 : ℚ)⟩, (595851 / 65536 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((293633131067402038935 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (-4842647689 / 34359738368 : ℚ)), (28, (60634832415 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((293633131067402038935 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((-4842647689 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((60634832415 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (-620384165 / 2147483648 : ℚ)), (28, (35995916385 / 68719476736 : ℚ))], (22331296529918043525 / 147573952589676412928 : ℚ)⟩, (68183 / 8192 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((22331296529918043525 / 147573952589676412928 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (-620384165 / 2147483648 : ℚ)), (28, (35995916385 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((22331296529918043525 / 147573952589676412928 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((-620384165 / 2147483648 : ℚ) : ℝ) * (coord x 1 2) + (((35995916385 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparseFast [(45, (1 / 1 : ℚ)), (24, (-7635497415 / 17179869184 : ℚ)), (30, (54975581389 / 68719476736 : ℚ))], (419765909583831609435 / 1180591620717411303424 : ℚ)⟩, (525211 / 65536 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((419765909583831609435 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(45, (1 / 1 : ℚ)), (24, (-7635497415 / 17179869184 : ℚ)), (30, (54975581389 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((419765909583831609435 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-7635497415 / 17179869184 : ℚ) : ℝ) * (coord x 1 1) + (((54975581389 / 68719476736 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparseFast [(46, (1 / 1 : ℚ)), (25, (35995916385 / 68719476736 : ℚ)), (31, (35995916385 / 68719476736 : ℚ))], (-1295705996395911468225 / 4722366482869645213696 : ℚ)⟩, (1023729 / 65536 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((-1295705996395911468225 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(46, (1 / 1 : ℚ)), (25, (35995916385 / 68719476736 : ℚ)), (31, (35995916385 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1295705996395911468225 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((35995916385 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((35995916385 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (13743895347 / 17179869184 : ℚ))], (0 / 1 : ℚ)⟩, (1631957 / 65536 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (13743895347 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (((13743895347 / 17179869184 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-7635497415 / 17179869184 : ℚ)), (30, (-3272356035 / 17179869184 : ℚ))], (-24986066046202149525 / 295147905179352825856 : ℚ)⟩, (1103943 / 65536 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((-24986066046202149525 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-7635497415 / 17179869184 : ℚ)), (30, (-3272356035 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-24986066046202149525 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-7635497415 / 17179869184 : ℚ) : ℝ) * (coord x 2 1) + (((-3272356035 / 17179869184 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-54975581389 / 68719476736 : ℚ)), (30, (-6829264769 / 17179869184 : ℚ))], (-375442801135189784141 / 1180591620717411303424 : ℚ)⟩, (264007 / 32768 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((-375442801135189784141 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-54975581389 / 68719476736 : ℚ)), (30, (-6829264769 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-375442801135189784141 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-54975581389 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (((-6829264769 / 17179869184 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r35 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (60634832415 / 68719476736 : ℚ)), (31, (-4842647689 / 34359738368 : ℚ))], (293633131067402038935 / 2361183241434822606848 : ℚ)⟩, (1631957 / 65536 : ℚ)⟩
private theorem r35_valid (x : Configuration) (_hx : Contains box x) :
    (r35.row.rhs : ℝ) ≤ dot (fun i => (r35.row.weights i : ℝ)) (values x) := by
  change ((293633131067402038935 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (60634832415 / 68719476736 : ℚ)), (31, (-4842647689 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((293633131067402038935 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((60634832415 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (((-4842647689 / 34359738368 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def terms : List (Term ℚ 50) := [r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35]
private theorem admissible (x : Configuration) (hx : Contains box x) :
    ∀ t ∈ terms, (t.row.rhs : ℝ) ≤ dot (fun i => (t.row.weights i : ℝ)) (values x) := by
  intro t ht
  simp only [terms, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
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

private def address : List (Fin 7 × Bool) := [(3, true), (4, false), (5, true), (6, false), (1, true), (2, true), (0, false), (0, true), (5, true), (6, true), (3, true), (1, true), (2, false), (4, true), (3, false)]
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
private def stage4 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage4_eq : child stage3 6 false = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage5_eq : child stage4 1 true = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage6_eq : child stage5 2 true = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage7_eq : child stage6 0 false = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage8_eq : child stage7 0 true = stage8 := by
  exact blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage9_eq : child stage8 5 true = stage9 := by
  exact blockEq_sound (by decide +kernel)
private def stage10 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage10_eq : child stage9 6 true = stage10 := by
  exact blockEq_sound (by decide +kernel)
private def stage11 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage11_eq : child stage10 3 true = stage11 := by
  exact blockEq_sound (by decide +kernel)
private def stage12 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage12_eq : child stage11 1 true = stage12 := by
  exact blockEq_sound (by decide +kernel)
private def stage13 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -34359738368/68719476736, -17179869184/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage13_eq : child stage12 2 false = stage13 := by
  exact blockEq_sound (by decide +kernel)
private def stage14 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -34359738368/68719476736, -17179869184/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage14_eq : child stage13 4 true = stage14 := by
  exact blockEq_sound (by decide +kernel)
private def stage15 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -34359738368/68719476736, -17179869184/68719476736⟩, ⟨-85899345920/68719476736, -77309411328/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage15_eq : child stage14 3 false = stage15 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq] <;> rfl

theorem cert46 : StrictOnBlock .g3 (boxAt [(3, true), (4, false), (5, true), (6, false), (1, true), (2, true), (0, false), (0, true), (5, true), (6, true), (3, true), (1, true), (2, false), (4, true), (3, false)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert46

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031.FollowupDual
