module

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.PowerIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
public import FivePointEnergy.Tasks.G6.Batches.g4_root0_0023120.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.G6.GeometryDual.Power
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0023120 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.QuarticShapeReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g4_root0_0023120.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-60129542144/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(47298596463 / 34359738368 : ℚ), (304068481 / 17179869184 : ℚ), (2 / 1 : ℚ), (29798711151 / 17179869184 : ℚ), (93983896013 / 68719476736 : ℚ), (0 / 1 : ℚ), (98956046499 / 68719476736 : ℚ), (45203785621 / 34359738368 : ℚ), (98956046499 / 68719476736 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (68111339773 / 68719476736 : ℚ), (0 / 1 : ℚ), (-4561027217 / 34359738368 : ℚ), (-21144454381 / 68719476736 : ℚ), (-1 / 1 : ℚ), (-19241453487 / 68719476736 : ℚ), (-34055669887 / 34359738368 : ℚ), (0 / 1 : ℚ), (-19241453487 / 68719476736 : ℚ), (0 / 1 : ℚ), (3272356035 / 4294967296 : ℚ), (-20615843021 / 34359738368 : ℚ), (-21144454381 / 68719476736 : ℚ), (0 / 1 : ℚ), (-4748960662727520881 / 1180591620717411303424 : ℚ), (-34055669887 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-21144454381 / 68719476736 : ℚ), (-20034282050078870991 / 2361183241434822606848 : ℚ), (-553537463224724769061 / 4722366482869645213696 : ℚ), (-7721289521 / 8589934592 : ℚ), (-21465302195694987053 / 1180591620717411303424 : ℚ), (-891538215079593414247 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (20886305209451211915 / 590295810358705651712 : ℚ)]
private def hi : Fin 50 → ℚ := ![(35636825989 / 17179869184 : ℚ), (16803292069 / 68719476736 : ℚ), (200743115355 / 68719476736 : ℚ), (2 / 1 : ℚ), (190128838057 / 68719476736 : ℚ), (63868334779 / 68719476736 : ℚ), (35400942561 / 17179869184 : ℚ), (49635299979 / 17179869184 : ℚ), (62258671231 / 34359738368 : ℚ), (5357163509 / 4294967296 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (1 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-15858340785 / 17179869184 : ℚ), (1041204193 / 34359738368 : ℚ), (-15858340785 / 17179869184 : ℚ), (21144454381 / 68719476736 : ℚ), (-6460805505 / 68719476736 : ℚ), (26178848281 / 68719476736 : ℚ), (7721289521 / 8589934592 : ℚ), (-3232771083 / 8589934592 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (87760793048846555679 / 2361183241434822606848 : ℚ), (-1080132837443158541805 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (87760793048846555679 / 2361183241434822606848 : ℚ), (26178848281 / 68719476736 : ℚ), (0 / 1 : ℚ), (94029421120180502557 / 1180591620717411303424 : ℚ), (720088558340066924947 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (370233532292384459169 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (-51894137172881387475 / 73786976294838206464 : ℚ), (396678784583865064227 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (163262454039277841501 / 590295810358705651712 : ℚ), (396678784583865064227 / 2361183241434822606848 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def r0 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-1219738105517064319805540796591247727 / 41538374868278621028243970633760768 : ℚ))], (-3909699484230764731738475562445770619157631512643 / 91343852333181432387730302044767688728495783936 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-3909699484230764731738475562445770619157631512643 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-1219738105517064319805540796591247727 / 41538374868278621028243970633760768 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-3909699484230764731738475562445770619157631512643 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 0 1)) + (((-1219738105517064319805540796591247727 / 41538374868278621028243970633760768 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := quartic_tangent x 0 1 (t := (1068453265103 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (1873027 / 65536 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparseFast [(11, (1 / 1 : ℚ)), (1, (-8554893439913516316782586082321 / 5192296858534827628530496329220096 : ℚ))], (-524896963592205986716345408206033868514883 / 5708990770823839524233143877797980545530986496 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((-524896963592205986716345408206033868514883 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(11, (1 / 1 : ℚ)), (1, (-8554893439913516316782586082321 / 5192296858534827628530496329220096 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-524896963592205986716345408206033868514883 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 0 2)) + (((-8554893439913516316782586082321 / 5192296858534827628530496329220096 : ℚ) : ℝ) * (chordBase x 0 2) + (0))
  have h := quartic_tangent x 0 2 (t := (20452113841 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparseFast [(1, (-1 / 1 : ℚ)), (35, (2 / 1 : ℚ)), (36, (2 / 1 : ℚ)), (37, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (6409 / 8192 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(1, (-1 / 1 : ℚ)), (35, (2 / 1 : ℚ)), (36, (2 / 1 : ℚ)), (37, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 1) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (0))))
  have h := pair_eq x 0 2
  norm_num at *
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-1572290393797407133285968594291318179 / 41538374868278621028243970633760768 : ℚ))], (-5484852287510376154075929103306600043405720732883 / 91343852333181432387730302044767688728495783936 : ℚ)⟩, (8031 / 32768 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((-5484852287510376154075929103306600043405720732883 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-1572290393797407133285968594291318179 / 41538374868278621028243970633760768 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-5484852287510376154075929103306600043405720732883 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 0 3)) + (((-1572290393797407133285968594291318179 / 41538374868278621028243970633760768 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := quartic_tangent x 0 3 (t := (1162815789659 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-13633689661814760241027833305467543601 / 332306998946228968225951765070086144 : ℚ))], (-97710025552655565849485797103004540354911158814403 / 1461501637330902918203684832716283019655932542976 : ℚ)⟩, (24737 / 32768 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((-97710025552655565849485797103004540354911158814403 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-13633689661814760241027833305467543601 / 332306998946228968225951765070086144 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-97710025552655565849485797103004540354911158814403 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 0 3)) + (((-13633689661814760241027833305467543601 / 332306998946228968225951765070086144 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := quartic_tangent x 0 3 (t := (2388935741201 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (2586379 / 65536 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-264095852067558943317481840065359 / 10141204801825835211973625643008 : ℚ))], (-50831941179161316727174923078097701186336963 / 1393796574908163946345982392040522594123776 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((-50831941179161316727174923078097701186336963 / 1393796574908163946345982392040522594123776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-264095852067558943317481840065359 / 10141204801825835211973625643008 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-50831941179161316727174923078097701186336963 / 1393796574908163946345982392040522594123776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 0 4)) + (((-264095852067558943317481840065359 / 10141204801825835211973625643008 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := quartic_tangent x 0 4 (t := (64158449519 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (1655299 / 65536 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-161157244688931678224708801949994189 / 5192296858534827628530496329220096 : ℚ))], (-263100111959621147348740295880447829628757578643 / 5708990770823839524233143877797980545530986496 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((-263100111959621147348740295880447829628757578643 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-161157244688931678224708801949994189 / 5192296858534827628530496329220096 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-263100111959621147348740295880447829628757578643 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 1 2)) + (((-161157244688931678224708801949994189 / 5192296858534827628530496329220096 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := quartic_tangent x 1 2 (t := (544189232629 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (991355 / 32768 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-32566177992760006357858732926392375 / 41538374868278621028243970633760768 : ℚ))], (-31199213377711474863988350481973678568193651875 / 91343852333181432387730302044767688728495783936 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((-31199213377711474863988350481973678568193651875 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-32566177992760006357858732926392375 / 41538374868278621028243970633760768 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-31199213377711474863988350481973678568193651875 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 1 3)) + (((-32566177992760006357858732926392375 / 41538374868278621028243970633760768 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := quartic_tangent x 1 3 (t := (319341673895 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-4298501929727199530895604336491261489 / 332306998946228968225951765070086144 : ℚ))], (-20967376296487112410307495650686205119575582965443 / 1461501637330902918203684832716283019655932542976 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((-20967376296487112410307495650686205119575582965443 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-4298501929727199530895604336491261489 / 332306998946228968225951765070086144 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-20967376296487112410307495650686205119575582965443 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 1 4)) + (((-4298501929727199530895604336491261489 / 332306998946228968225951765070086144 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := quartic_tangent x 1 4 (t := (1625944467729 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (398175 / 32768 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-3015591902859665797317563924459539 / 81129638414606681695789005144064 : ℚ))], (-1307027361967973007386208582994043600011764243 / 22300745198530623141535718272648361505980416 : ℚ)⟩, (36057 / 65536 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((-1307027361967973007386208582994043600011764243 / 22300745198530623141535718272648361505980416 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-3015591902859665797317563924459539 / 81129638414606681695789005144064 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1307027361967973007386208582994043600011764243 / 22300745198530623141535718272648361505980416 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 2 3)) + (((-3015591902859665797317563924459539 / 81129638414606681695789005144064 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := quartic_tangent x 2 3 (t := (144474385579 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-1770954488069882842314618314161787209 / 41538374868278621028243970633760768 : ℚ))], (-6427831079771705133540345902760615894526903462563 / 91343852333181432387730302044767688728495783936 : ℚ)⟩, (29479 / 65536 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((-6427831079771705133540345902760615894526903462563 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-1770954488069882842314618314161787209 / 41538374868278621028243970633760768 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-6427831079771705133540345902760615894526903462563 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 2 3)) + (((-1770954488069882842314618314161787209 / 41538374868278621028243970633760768 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := quartic_tangent x 2 3 (t := (1209861898969 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (2545671 / 65536 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-914303920931763181309458788260913837 / 41538374868278621028243970633760768 : ℚ))], (-2662208287119028980119586942971968381662085900563 / 91343852333181432387730302044767688728495783936 : ℚ)⟩, (2127 / 32768 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((-2662208287119028980119586942971968381662085900563 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-914303920931763181309458788260913837 / 41538374868278621028243970633760768 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2662208287119028980119586942971968381662085900563 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 2 4)) + (((-914303920931763181309458788260913837 / 41538374868278621028243970633760768 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := quartic_tangent x 2 4 (t := (970577443733 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-7607204203594959688030522898528462589 / 332306998946228968225951765070086144 : ℚ))], (-44883634853577973797073495465959265750095264713043 / 1461501637330902918203684832716283019655932542976 : ℚ)⟩, (30641 / 32768 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((-44883634853577973797073495465959265750095264713043 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-7607204203594959688030522898528462589 / 332306998946228968225951765070086144 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-44883634853577973797073495465959265750095264713043 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 2 4)) + (((-7607204203594959688030522898528462589 / 332306998946228968225951765070086144 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := quartic_tangent x 2 4 (t := (1966716183429 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (180641 / 8192 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-43512250315292982291280925964887 / 10141204801825835211973625643008 : ℚ))], (-4591310318940299219260268576477864794544163 / 1393796574908163946345982392040522594123776 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((-4591310318940299219260268576477864794544163 / 1393796574908163946345982392040522594123776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-43512250315292982291280925964887 / 10141204801825835211973625643008 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-4591310318940299219260268576477864794544163 / 1393796574908163946345982392040522594123776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 3 4)) + (((-43512250315292982291280925964887 / 10141204801825835211973625643008 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := quartic_tangent x 3 4 (t := (35172549383 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (229811 / 65536 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-1 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (1873027 / 32768 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-1 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-1 / 1 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (19241453487 / 68719476736 : ℚ)), (25, (4561027217 / 34359738368 : ℚ))], (-87760793048846555679 / 2361183241434822606848 : ℚ)⟩, (1873027 / 32768 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((-87760793048846555679 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (19241453487 / 68719476736 : ℚ)), (25, (4561027217 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-87760793048846555679 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((19241453487 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((4561027217 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparseFast [(35, (-1 / 1 : ℚ)), (20, (-34055669887 / 34359738368 : ℚ)), (26, (1 / 1 : ℚ))], (-34055669887 / 34359738368 : ℚ)⟩, (102545 / 65536 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((-34055669887 / 34359738368 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(35, (-1 / 1 : ℚ)), (20, (-34055669887 / 34359738368 : ℚ)), (26, (1 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-34055669887 / 34359738368 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((-34055669887 / 34359738368 : ℚ) : ℝ) * (coord x 0 0) + (((1 / 1 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparseFast [(37, (-1 / 1 : ℚ)), (22, (-6460805505 / 68719476736 : ℚ)), (28, (-4561027217 / 34359738368 : ℚ))], (29467909752048429585 / 2361183241434822606848 : ℚ)⟩, (102545 / 65536 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((29467909752048429585 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(37, (-1 / 1 : ℚ)), (22, (-6460805505 / 68719476736 : ℚ)), (28, (-4561027217 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((29467909752048429585 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (((-6460805505 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((-4561027217 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.2.2
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-68111339773 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (2586379 / 32768 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-68111339773 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-68111339773 / 68719476736 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (20615843021 / 34359738368 : ℚ)), (31, (4561027217 / 34359738368 : ℚ))], (-94029421120180502557 / 1180591620717411303424 : ℚ)⟩, (1480717 / 65536 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((-94029421120180502557 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (20615843021 / 34359738368 : ℚ)), (31, (4561027217 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-94029421120180502557 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((20615843021 / 34359738368 : ℚ) : ℝ) * (coord x 0 2) + (((4561027217 / 34359738368 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (3232771083 / 8589934592 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (1846021 / 32768 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (3232771083 / 8589934592 : ℚ)), (31, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((3232771083 / 8589934592 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (34055669887 / 34359738368 : ℚ)), (26, (21144454381 / 68719476736 : ℚ))], (-720088558340066924947 / 2361183241434822606848 : ℚ)⟩, (1258439 / 65536 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((-720088558340066924947 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (34055669887 / 34359738368 : ℚ)), (26, (21144454381 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-720088558340066924947 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((34055669887 / 34359738368 : ℚ) : ℝ) * (coord x 1 0) + (((21144454381 / 68719476736 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (15858340785 / 17179869184 : ℚ)), (26, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (1353491 / 32768 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (15858340785 / 17179869184 : ℚ)), (26, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((15858340785 / 17179869184 : ℚ) : ℝ) * (coord x 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (1 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (991355 / 16384 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (1 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 1) + (((1 / 1 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (19241453487 / 68719476736 : ℚ)), (28, (19241453487 / 68719476736 : ℚ))], (-370233532292384459169 / 4722366482869645213696 : ℚ)⟩, (3885401 / 65536 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((-370233532292384459169 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (19241453487 / 68719476736 : ℚ)), (28, (19241453487 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-370233532292384459169 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((19241453487 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((19241453487 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (6460805505 / 68719476736 : ℚ)), (28, (-1041204193 / 34359738368 : ℚ))], (6727017781963482465 / 2361183241434822606848 : ℚ)⟩, (80019 / 65536 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((6727017781963482465 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (6460805505 / 68719476736 : ℚ)), (28, (-1041204193 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((6727017781963482465 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((6460805505 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((-1041204193 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (34055669887 / 34359738368 : ℚ))], (0 / 1 : ℚ)⟩, (5091343 / 65536 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (34055669887 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (((34055669887 / 34359738368 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r35 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-3272356035 / 4294967296 : ℚ)), (30, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (977795 / 16384 : ℚ)⟩
private theorem r35_valid (x : Configuration) (_hx : Contains box x) :
    (r35.row.rhs : ℝ) ≤ dot (fun i => (r35.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-3272356035 / 4294967296 : ℚ)), (30, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-3272356035 / 4294967296 : ℚ) : ℝ) * (coord x 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r36 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-7721289521 / 8589934592 : ℚ)), (30, (-21144454381 / 68719476736 : ℚ))], (-163262454039277841501 / 590295810358705651712 : ℚ)⟩, (1180163 / 65536 : ℚ)⟩
private theorem r36_valid (x : Configuration) (_hx : Contains box x) :
    (r36.row.rhs : ℝ) ≤ dot (fun i => (r36.row.weights i : ℝ)) (values x) := by
  change ((-163262454039277841501 / 590295810358705651712 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-7721289521 / 8589934592 : ℚ)), (30, (-21144454381 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-163262454039277841501 / 590295810358705651712 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-7721289521 / 8589934592 : ℚ) : ℝ) * (coord x 2 1) + (((-21144454381 / 68719476736 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r37 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (3232771083 / 8589934592 : ℚ)), (31, (6460805505 / 68719476736 : ℚ))], (-20886305209451211915 / 590295810358705651712 : ℚ)⟩, (5091343 / 65536 : ℚ)⟩
private theorem r37_valid (x : Configuration) (_hx : Contains box x) :
    (r37.row.rhs : ℝ) ≤ dot (fun i => (r37.row.weights i : ℝ)) (values x) := by
  change ((-20886305209451211915 / 590295810358705651712 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (3232771083 / 8589934592 : ℚ)), (31, (6460805505 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-20886305209451211915 / 590295810358705651712 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((3232771083 / 8589934592 : ℚ) : ℝ) * (coord x 2 2) + (((6460805505 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r38 : Term ℚ 50 := ⟨⟨sparseFast [(20, (480 / 481 : ℚ)), (21, (0 / 1 : ℚ)), (22, (-31 / 481 : ℚ))], (54225 / 54353 : ℚ)⟩, (101849 / 65536 : ℚ)⟩
private theorem r38_valid (x : Configuration) (_hx : Contains box x) :
    (r38.row.rhs : ℝ) ≤ dot (fun i => (r38.row.weights i : ℝ)) (values x) := by
  change ((54225 / 54353 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(20, (480 / 481 : ℚ)), (21, (0 / 1 : ℚ)), (22, (-31 / 481 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((54225 / 54353 : ℚ) : ℝ) ≤ ((480 / 481 : ℚ) : ℝ) * (coord x 0 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 1) + (((-31 / 481 : ℚ) : ℝ) * (coord x 0 2) + (0)))
  have hq : ((49 / 64 : ℚ) : ℝ) ≤ ((normBounds (box 0)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 0 (q := ((49 / 64 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r39 : Term ℚ 50 := ⟨⟨sparseFast [(26, (-32 / 33 : ℚ)), (27, (64 / 429 : ℚ)), (28, (-83 / 429 : ℚ))], (2113 / 2145 : ℚ)⟩, (252531 / 32768 : ℚ)⟩
private theorem r39_valid (x : Configuration) (_hx : Contains box x) :
    (r39.row.rhs : ℝ) ≤ dot (fun i => (r39.row.weights i : ℝ)) (values x) := by
  change ((2113 / 2145 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(26, (-32 / 33 : ℚ)), (27, (64 / 429 : ℚ)), (28, (-83 / 429 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2113 / 2145 : ℚ) : ℝ) ≤ ((-32 / 33 : ℚ) : ℝ) * (coord x 2 0) + (((64 / 429 : ℚ) : ℝ) * (coord x 2 1) + (((-83 / 429 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have hq : ((9 / 16 : ℚ) : ℝ) ≤ ((normBounds (box 2)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 2 (q := ((9 / 16 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r40 : Term ℚ 50 := ⟨⟨sparseFast [(29, (64 / 341 : ℚ)), (30, (288 / 341 : ℚ)), (31, (-171 / 341 : ℚ))], (333 / 341 : ℚ)⟩, (3359 / 512 : ℚ)⟩
private theorem r40_valid (x : Configuration) (_hx : Contains box x) :
    (r40.row.rhs : ℝ) ≤ dot (fun i => (r40.row.weights i : ℝ)) (values x) := by
  change ((333 / 341 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(29, (64 / 341 : ℚ)), (30, (288 / 341 : ℚ)), (31, (-171 / 341 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((333 / 341 : ℚ) : ℝ) ≤ ((64 / 341 : ℚ) : ℝ) * (coord x 3 0) + (((288 / 341 : ℚ) : ℝ) * (coord x 3 1) + (((-171 / 341 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have hq : ((1 / 4 : ℚ) : ℝ) ≤ ((normBounds (box 3)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 3 (q := ((1 / 4 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r41 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (1, (1 / 1 : ℚ)), (2, (1 / 1 : ℚ)), (3, (1 / 1 : ℚ)), (4, (1 / 1 : ℚ)), (5, (1 / 1 : ℚ)), (6, (1 / 1 : ℚ)), (7, (1 / 1 : ℚ)), (8, (1 / 1 : ℚ)), (9, (1 / 1 : ℚ))], (15 / 1 : ℚ)⟩, (12845 / 16384 : ℚ)⟩
private theorem r41_valid (x : Configuration) (_hx : Contains box x) :
    (r41.row.rhs : ℝ) ≤ dot (fun i => (r41.row.weights i : ℝ)) (values x) := by
  change ((15 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (1, (1 / 1 : ℚ)), (2, (1 / 1 : ℚ)), (3, (1 / 1 : ℚ)), (4, (1 / 1 : ℚ)), (5, (1 / 1 : ℚ)), (6, (1 / 1 : ℚ)), (7, (1 / 1 : ℚ)), (8, (1 / 1 : ℚ)), (9, (1 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((15 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (0))))))))))
  have h := FivePointEnergy.Tasks.G6.TightPairBounds.firstMoment_le _hx
  have hl : (15 / 1 : ℚ) ≤ FivePointEnergy.Tasks.G6.TightPairBounds.firstMoment box := by decide +kernel
  have hb := (Rat.cast_le.mpr hl).trans h
  simp [FivePointEnergy.energy, G, chordBase, Fin.sum_univ_succ] at hb ⊢
  linarith only [hb]

private def terms : List (Term ℚ 50) := [r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41]
private theorem admissible (x : Configuration) (hx : Contains box x) :
    ∀ t ∈ terms, (t.row.rhs : ℝ) ≤ dot (fun i => (t.row.weights i : ℝ)) (values x) := by
  intro t ht
  simp only [terms, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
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

private theorem arithmetic : sparseCheck lo hi objective terms (99) = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g4 box := by
  intro x hx _
  have h := check_sound lo hi objective (values x) terms (99)
    (valueBounds x hx) (admissible x hx)
    (by simpa only [sparseCheck_eq_check] using arithmetic)
  rw [PotentialId.tbpEnergy_eq, quartic_energy_eq]
  change ((99 : ℚ) : ℝ) < dot (fun i => (sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)] i : ℝ)) (values x) at h
  rw [dot_sparseFast] at h
  norm_num [values, add_assoc] at h ⊢
  exact h

private def address : List (Fin 7 × Bool) := [(0, true), (5, false), (5, false), (6, true), (4, false), (3, false), (0, true), (1, true), (2, false), (6, false), (4, false), (3, false), (3, true), (2, false), (1, true), (6, false), (0, true)]
private def stage0 : Block := ![⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 0 true = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 5 false = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 5 false = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 6 true = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 4 false = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 3 false = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 0 true = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 1 true = stage8 := by
  exact blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage9_eq : child stage8 2 false = stage9 := by
  exact blockEq_sound (by decide +kernel)
private def stage10 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage10_eq : child stage9 6 false = stage10 := by
  exact blockEq_sound (by decide +kernel)
private def stage11 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage11_eq : child stage10 4 false = stage11 := by
  exact blockEq_sound (by decide +kernel)
private def stage12 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage12_eq : child stage11 3 false = stage12 := by
  exact blockEq_sound (by decide +kernel)
private def stage13 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-60129542144/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage13_eq : child stage12 3 true = stage13 := by
  exact blockEq_sound (by decide +kernel)
private def stage14 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-60129542144/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage14_eq : child stage13 2 false = stage14 := by
  exact blockEq_sound (by decide +kernel)
private def stage15 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-60129542144/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage15_eq : child stage14 1 true = stage15 := by
  exact blockEq_sound (by decide +kernel)
private def stage16 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-60129542144/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage16_eq : child stage15 6 false = stage16 := by
  exact blockEq_sound (by decide +kernel)
private def stage17 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-60129542144/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage17_eq : child stage16 0 true = stage17 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq] <;> rfl

theorem cert3 : StrictOnBlock .g4 (boxAt [(0, true), (5, false), (5, false), (6, true), (4, false), (3, false), (0, true), (1, true), (2, false), (6, false), (4, false), (3, false), (3, true), (2, false), (1, true), (6, false), (0, true)]) := by
  change StrictOnBlock .g4 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert3

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_0023120.DualReplacement
