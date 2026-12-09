module

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.PowerIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
public import FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.Setup
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.G6.GeometryDual.Power
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031 (shardRoot subBox)
open FivePointEnergy.Tasks.G6.PairBatches

namespace FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, -85899345920/68719476736, -77309411328/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(26681502115 / 17179869184 : ℚ), (105251165819 / 68719476736 : ℚ), (0 / 1 : ℚ), (39313398935 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (77191740991 / 34359738368 : ℚ), (17965876269 / 34359738368 : ℚ), (16169288643 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (58367188275 / 68719476736 : ℚ), (0 / 1 : ℚ), (4953660567 / 34359738368 : ℚ), (-3689636335 / 17179869184 : ℚ), (-37654507801 / 34359738368 : ℚ), (8472264255 / 68719476736 : ℚ), (0 / 1 : ℚ), (7635497415 / 17179869184 : ℚ), (-60634832415 / 68719476736 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-71201637363237668595 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (41968721353197132585 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-34561373824233446295 / 147573952589676412928 : ℚ), (-19297738557 / 17179869184 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-112688834796419932435 / 1180591620717411303424 : ℚ), (-2070078458276610915589 / 2361183241434822606848 : ℚ), (-62005862436426825315 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (-37654507801 / 34359738368 : ℚ), (-1022611261 / 4294967296 : ℚ), (-30541989661 / 68719476736 : ℚ), (0 / 1 : ℚ), (-694465659275853477045 / 2361183241434822606848 : ℚ)]
private def hi : Fin 50 → ℚ := ![(67402424923 / 34359738368 : ℚ), (195674036679 / 68719476736 : ℚ), (37399696091 / 17179869184 : ℚ), (2717475721 / 1073741824 : ℚ), (76205551503 / 68719476736 : ℚ), (177863897603 / 68719476736 : ℚ), (170162513823 / 68719476736 : ℚ), (4 / 1 : ℚ), (65447120701 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (19297738557 / 17179869184 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (-6663706835 / 68719476736 : ℚ), (-29451204315 / 34359738368 : ℚ), (1022611261 / 4294967296 : ℚ), (30541989661 / 68719476736 : ℚ), (54975581389 / 68719476736 : ℚ), (-35995916385 / 68719476736 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-388941831447849359625 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (582880312530534053 / 9223372036854775808 : ℚ), (589391331488575059177 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-178311551569403690295 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (6528259500227982979 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (-224874594415819345725 / 590295810358705651712 : ℚ), (-304966915714604318175 / 4722366482869645213696 : ℚ), (3689636335 / 17179869184 : ℚ), (0 / 1 : ℚ), (11712218460384391103 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (54975581389 / 68719476736 : ℚ), (60634832415 / 68719476736 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def r0 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-85733134173063077100636954345637437 / 5192296858534827628530496329220096 : ℚ))], (-113410393050634882472597353031535533906136455763 / 5708990770823839524233143877797980545530986496 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-113410393050634882472597353031535533906136455763 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-85733134173063077100636954345637437 / 5192296858534827628530496329220096 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-113410393050634882472597353031535533906136455763 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 0 1)) + (((-85733134173063077100636954345637437 / 5192296858534827628530496329220096 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := quartic_tangent x 0 1 (t := (440943454533 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (135263 / 8192 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparseFast [(11, (1 / 1 : ℚ)), (1, (-21559110345337254208063422202276687 / 649037107316853453566312041152512 : ℚ))], (-18000961451082329392692331054576352206356461763 / 356811923176489970264571492362373784095686656 : ℚ)⟩, (4155 / 16384 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((-18000961451082329392692331054576352206356461763 / 356811923176489970264571492362373784095686656 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(11, (1 / 1 : ℚ)), (1, (-21559110345337254208063422202276687 / 649037107316853453566312041152512 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-18000961451082329392692331054576352206356461763 / 356811923176489970264571492362373784095686656 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 0 2)) + (((-21559110345337254208063422202276687 / 649037107316853453566312041152512 : ℚ) : ℝ) * (chordBase x 0 2) + (0))
  have h := quartic_tangent x 0 2 (t := (278319484783 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparseFast [(11, (1 / 1 : ℚ)), (1, (-194350730638389391244908600079809041 / 5192296858534827628530496329220096 : ℚ))], (-337729884574403185275495124009969438788724522563 / 5708990770823839524233143877797980545530986496 : ℚ)⟩, (12229 / 16384 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((-337729884574403185275495124009969438788724522563 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(11, (1 / 1 : ℚ)), (1, (-194350730638389391244908600079809041 / 5192296858534827628530496329220096 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-337729884574403185275495124009969438788724522563 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 0 2)) + (((-194350730638389391244908600079809041 / 5192296858534827628530496329220096 : ℚ) : ℝ) * (chordBase x 0 2) + (0))
  have h := quartic_tangent x 0 2 (t := (579244687281 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparseFast [(1, (1 / 1 : ℚ)), (35, (-2 / 1 : ℚ)), (36, (-2 / 1 : ℚ)), (37, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (148939 / 4096 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(1, (1 / 1 : ℚ)), (35, (-2 / 1 : ℚ)), (36, (-2 / 1 : ℚ)), (37, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (0))))
  have h := pair_eq x 0 2
  norm_num at *
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-1412433415523816646973727845002417 / 649037107316853453566312041152512 : ℚ))], (-475421224404274777523016506379912740644067523 / 356811923176489970264571492362373784095686656 : ℚ)⟩, (13553 / 16384 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((-475421224404274777523016506379912740644067523 / 356811923176489970264571492362373784095686656 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-1412433415523816646973727845002417 / 649037107316853453566312041152512 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-475421224404274777523016506379912740644067523 / 356811923176489970264571492362373784095686656 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 0 3)) + (((-1412433415523816646973727845002417 / 649037107316853453566312041152512 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := quartic_tangent x 0 3 (t := (112199088273 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-17943135612024781848592172253178853 / 5192296858534827628530496329220096 : ℚ))], (-14092424194995848652256328787878648028227236083 / 5708990770823839524233143877797980545530986496 : ℚ)⟩, (2831 / 16384 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((-14092424194995848652256328787878648028227236083 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-17943135612024781848592172253178853 / 5192296858534827628530496329220096 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-14092424194995848652256328787878648028227236083 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 0 3)) + (((-17943135612024781848592172253178853 / 5192296858534827628530496329220096 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := quartic_tangent x 0 3 (t := (261797872637 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (157109 / 65536 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-60760561732519012276522137050375 / 1267650600228229401496703205376 : ℚ))], (-7166112608715644076297231924660409699051875 / 87112285931760246646623899502532662132736 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((-7166112608715644076297231924660409699051875 / 87112285931760246646623899502532662132736 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-60760561732519012276522137050375 / 1267650600228229401496703205376 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-7166112608715644076297231924660409699051875 / 87112285931760246646623899502532662132736 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 0 4)) + (((-60760561732519012276522137050375 / 1267650600228229401496703205376 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := quartic_tangent x 0 4 (t := (39313398935 / 17179869184 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (1038535 / 32768 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-151793771389267480955557207733200761 / 332306998946228968225951765070086144 : ℚ))], (-242918089332228048509437515407481309983910169443 / 1461501637330902918203684832716283019655932542976 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((-242918089332228048509437515407481309983910169443 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-151793771389267480955557207733200761 / 332306998946228968225951765070086144 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-242918089332228048509437515407481309983910169443 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 1 2)) + (((-151793771389267480955557207733200761 / 332306998946228968225951765070086144 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := quartic_tangent x 1 2 (t := (533438860521 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (1871 / 4096 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-4101955486368512108764483403271840483 / 332306998946228968225951765070086144 : ℚ))], (-19698924346186853700992295221833860952724875680723 / 1461501637330902918203684832716283019655932542976 : ℚ)⟩, (62757 / 65536 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((-19698924346186853700992295221833860952724875680723 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-4101955486368512108764483403271840483 / 332306998946228968225951765070086144 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-19698924346186853700992295221833860952724875680723 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 1 3)) + (((-4101955486368512108764483403271840483 / 332306998946228968225951765070086144 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := quartic_tangent x 1 3 (t := (1600775078427 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-703353135522721555000768759134403375 / 41538374868278621028243970633760768 : ℚ))], (-1876516951130434928078065007414443392082464151875 / 91343852333181432387730302044767688728495783936 : ℚ)⟩, (2779 / 65536 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((-1876516951130434928078065007414443392082464151875 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-703353135522721555000768759134403375 / 41538374868278621028243970633760768 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1876516951130434928078065007414443392082464151875 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 1 3)) + (((-703353135522721555000768759134403375 / 41538374868278621028243970633760768 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := quartic_tangent x 1 3 (t := (889319488015 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (821719 / 65536 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-459951996680561752578279406062271 / 10141204801825835211973625643008 : ℚ))], (-106513486188177643708210711095564414747751683 / 1393796574908163946345982392040522594123776 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((-106513486188177643708210711095564414747751683 / 1393796574908163946345982392040522594123776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-459951996680561752578279406062271 / 10141204801825835211973625643008 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-106513486188177643708210711095564414747751683 / 1393796574908163946345982392040522594123776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 1 4)) + (((-459951996680561752578279406062271 / 10141204801825835211973625643008 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := quartic_tangent x 1 4 (t := (77191740991 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (687635 / 65536 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-126616600737643660280917696066194081 / 5192296858534827628530496329220096 : ℚ))], (-190740150614882473106671951751394634970919649923 / 5708990770823839524233143877797980545530986496 : ℚ)⟩, (21767 / 65536 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((-190740150614882473106671951751394634970919649923 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-126616600737643660280917696066194081 / 5192296858534827628530496329220096 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-190740150614882473106671951751394634970919649923 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 2 3)) + (((-126616600737643660280917696066194081 / 5192296858534827628530496329220096 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := quartic_tangent x 2 3 (t := (502146241761 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-1419146254457738391666250897806078125 / 41538374868278621028243970633760768 : ℚ))], (-4784363059174451743578552321694746169361344921875 / 91343852333181432387730302044767688728495783936 : ℚ)⟩, (43769 / 65536 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((-4784363059174451743578552321694746169361344921875 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-1419146254457738391666250897806078125 / 41538374868278621028243970633760768 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-4784363059174451743578552321694746169361344921875 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 2 3)) + (((-1419146254457738391666250897806078125 / 41538374868278621028243970633760768 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := quartic_tangent x 2 3 (t := (1123765560725 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (506539 / 16384 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-2662149082428056706677642457577179 / 5192296858534827628530496329220096 : ℚ))], (-1106872892381340775727439882171171249917456883 / 5708990770823839524233143877797980545530986496 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((-1106872892381340775727439882171171249917456883 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-2662149082428056706677642457577179 / 5192296858534827628530496329220096 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1106872892381340775727439882171171249917456883 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 2 4)) + (((-2662149082428056706677642457577179 / 5192296858534827628530496329220096 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := quartic_tangent x 2 4 (t := (138593902659 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (33601 / 65536 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-769229164231579529989298628164418375 / 41538374868278621028243970633760768 : ℚ))], (-2114441026246436258926494753934005009292159051875 / 91343852333181432387730302044767688728495783936 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((-2114441026246436258926494753934005009292159051875 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-769229164231579529989298628164418375 / 41538374868278621028243970633760768 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2114441026246436258926494753934005009292159051875 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 3 4)) + (((-769229164231579529989298628164418375 / 41538374868278621028243970633760768 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := quartic_tangent x 3 4 (t := (916259689815 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (606815 / 32768 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparseFast [(32, (1 / 1 : ℚ)), (20, (3689636335 / 17179869184 : ℚ)), (23, (-58367188275 / 68719476736 : ℚ))], (215353698631225972125 / 1180591620717411303424 : ℚ)⟩, (2164209 / 65536 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((215353698631225972125 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(32, (1 / 1 : ℚ)), (20, (3689636335 / 17179869184 : ℚ)), (23, (-58367188275 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((215353698631225972125 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((3689636335 / 17179869184 : ℚ) : ℝ) * (coord x 0 0) + (((-58367188275 / 68719476736 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (-8472264255 / 68719476736 : ℚ)), (25, (-4953660567 / 34359738368 : ℚ))], (-41968721353197132585 / 2361183241434822606848 : ℚ)⟩, (2164209 / 65536 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((-41968721353197132585 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (-8472264255 / 68719476736 : ℚ)), (25, (-4953660567 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-41968721353197132585 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((-8472264255 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((-4953660567 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparseFast [(35, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (26, (-58367188275 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (148939 / 2048 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(35, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (26, (-58367188275 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-58367188275 / 68719476736 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparseFast [(37, (1 / 1 : ℚ)), (22, (60634832415 / 68719476736 : ℚ)), (28, (-4953660567 / 34359738368 : ℚ))], (300364378320838879305 / 2361183241434822606848 : ℚ)⟩, (148939 / 2048 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((300364378320838879305 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(37, (1 / 1 : ℚ)), (22, (60634832415 / 68719476736 : ℚ)), (28, (-4953660567 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((300364378320838879305 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (((60634832415 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((-4953660567 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-19297738557 / 17179869184 : ℚ))], (0 / 1 : ℚ)⟩, (314217 / 65536 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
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

private def r29 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (1 / 1 : ℚ)), (31, (-4953660567 / 34359738368 : ℚ))], (4953660567 / 34359738368 : ℚ)⟩, (314217 / 65536 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((4953660567 / 34359738368 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (1 / 1 : ℚ)), (31, (-4953660567 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((4953660567 / 34359738368 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((1 / 1 : ℚ) : ℝ) * (coord x 0 2) + (((-4953660567 / 34359738368 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (0 / 1 : ℚ)), (26, (3689636335 / 17179869184 : ℚ))], (0 / 1 : ℚ)⟩, (1871 / 2048 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (0 / 1 : ℚ)), (26, (3689636335 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 0) + (((3689636335 / 17179869184 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (-54975581389 / 68719476736 : ℚ)), (27, (29451204315 / 34359738368 : ℚ))], (1619097079823350493535 / 2361183241434822606848 : ℚ)⟩, (1871 / 2048 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((1619097079823350493535 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (-54975581389 / 68719476736 : ℚ)), (27, (29451204315 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((1619097079823350493535 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-54975581389 / 68719476736 : ℚ) : ℝ) * (coord x 1 1) + (((29451204315 / 34359738368 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (60634832415 / 68719476736 : ℚ)), (28, (-8472264255 / 68719476736 : ℚ))], (513714323277519825825 / 4722366482869645213696 : ℚ)⟩, (1871 / 2048 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((513714323277519825825 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (60634832415 / 68719476736 : ℚ)), (28, (-8472264255 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((513714323277519825825 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((60634832415 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((-8472264255 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparseFast [(44, (1 / 1 : ℚ)), (23, (1 / 1 : ℚ)), (29, (3689636335 / 17179869184 : ℚ))], (-3689636335 / 17179869184 : ℚ)⟩, (821719 / 32768 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((-3689636335 / 17179869184 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(44, (1 / 1 : ℚ)), (23, (1 / 1 : ℚ)), (29, (3689636335 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-3689636335 / 17179869184 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((1 / 1 : ℚ) : ℝ) * (coord x 1 0) + (((3689636335 / 17179869184 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparseFast [(45, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (30, (37654507801 / 34359738368 : ℚ))], (0 / 1 : ℚ)⟩, (821719 / 32768 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(45, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (30, (37654507801 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 1) + (((37654507801 / 34359738368 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r35 : Term ℚ 50 := ⟨⟨sparseFast [(46, (1 / 1 : ℚ)), (25, (1 / 1 : ℚ)), (31, (-8472264255 / 68719476736 : ℚ))], (8472264255 / 68719476736 : ℚ)⟩, (821719 / 32768 : ℚ)⟩
private theorem r35_valid (x : Configuration) (_hx : Contains box x) :
    (r35.row.rhs : ℝ) ≤ dot (fun i => (r35.row.weights i : ℝ)) (values x) := by
  change ((8472264255 / 68719476736 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(46, (1 / 1 : ℚ)), (25, (1 / 1 : ℚ)), (31, (-8472264255 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((8472264255 / 68719476736 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((1 / 1 : ℚ) : ℝ) * (coord x 1 2) + (((-8472264255 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r36 : Term ℚ 50 := ⟨⟨sparseFast [(47, (1 / 1 : ℚ)), (26, (1 / 1 : ℚ)), (29, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (506539 / 8192 : ℚ)⟩
private theorem r36_valid (x : Configuration) (_hx : Contains box x) :
    (r36.row.rhs : ℝ) ≤ dot (fun i => (r36.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(47, (1 / 1 : ℚ)), (26, (1 / 1 : ℚ)), (29, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((1 / 1 : ℚ) : ℝ) * (coord x 2 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r37 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (0 / 1 : ℚ)), (30, (-7635497415 / 17179869184 : ℚ))], (0 / 1 : ℚ)⟩, (506539 / 8192 : ℚ)⟩
private theorem r37_valid (x : Configuration) (_hx : Contains box x) :
    (r37.row.rhs : ℝ) ≤ dot (fun i => (r37.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (0 / 1 : ℚ)), (30, (-7635497415 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 1) + (((-7635497415 / 17179869184 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r38 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (1 / 1 : ℚ)), (31, (60634832415 / 68719476736 : ℚ))], (-60634832415 / 68719476736 : ℚ)⟩, (770529 / 32768 : ℚ)⟩
private theorem r38_valid (x : Configuration) (_hx : Contains box x) :
    (r38.row.rhs : ℝ) ≤ dot (fun i => (r38.row.weights i : ℝ)) (values x) := by
  change ((-60634832415 / 68719476736 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (1 / 1 : ℚ)), (31, (60634832415 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-60634832415 / 68719476736 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((1 / 1 : ℚ) : ℝ) * (coord x 2 2) + (((60634832415 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r39 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (-11453246123 / 34359738368 : ℚ)), (31, (35995916385 / 68719476736 : ℚ))], (412270089780333425355 / 2361183241434822606848 : ℚ)⟩, (1255627 / 32768 : ℚ)⟩
private theorem r39_valid (x : Configuration) (_hx : Contains box x) :
    (r39.row.rhs : ℝ) ≤ dot (fun i => (r39.row.weights i : ℝ)) (values x) := by
  change ((412270089780333425355 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (-11453246123 / 34359738368 : ℚ)), (31, (35995916385 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((412270089780333425355 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((-11453246123 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (((35995916385 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r40 : Term ℚ 50 := ⟨⟨sparseFast [(20, (-10112 / 10337 : ℚ)), (21, (0 / 1 : ℚ)), (22, (-2145 / 10337 : ℚ))], (-1 / 1 : ℚ)⟩, (475139 / 65536 : ℚ)⟩
private theorem r40_valid (x : Configuration) (_hx : Contains box x) :
    (r40.row.rhs : ℝ) ≤ dot (fun i => (r40.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(20, (-10112 / 10337 : ℚ)), (21, (0 / 1 : ℚ)), (22, (-2145 / 10337 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((-10112 / 10337 : ℚ) : ℝ) * (coord x 0 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 1) + (((-2145 / 10337 : ℚ) : ℝ) * (coord x 0 2) + (0)))
  have h := (support _hx 0).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

private def r41 : Term ℚ 50 := ⟨⟨sparseFast [(23, (48 / 313 : ℚ)), (24, (304 / 313 : ℚ)), (25, (-57 / 313 : ℚ))], (-1 / 1 : ℚ)⟩, (12329 / 16384 : ℚ)⟩
private theorem r41_valid (x : Configuration) (_hx : Contains box x) :
    (r41.row.rhs : ℝ) ≤ dot (fun i => (r41.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(23, (48 / 313 : ℚ)), (24, (304 / 313 : ℚ)), (25, (-57 / 313 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((48 / 313 : ℚ) : ℝ) * (coord x 1 0) + (((304 / 313 : ℚ) : ℝ) * (coord x 1 1) + (((-57 / 313 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h := (support _hx 1).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

private def r42 : Term ℚ 50 := ⟨⟨sparseFast [(26, (-8 / 37 : ℚ)), (27, (-24 / 37 : ℚ)), (28, (27 / 37 : ℚ))], (-1 / 1 : ℚ)⟩, (79117 / 65536 : ℚ)⟩
private theorem r42_valid (x : Configuration) (_hx : Contains box x) :
    (r42.row.rhs : ℝ) ≤ dot (fun i => (r42.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(26, (-8 / 37 : ℚ)), (27, (-24 / 37 : ℚ)), (28, (27 / 37 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((-8 / 37 : ℚ) : ℝ) * (coord x 2 0) + (((-24 / 37 : ℚ) : ℝ) * (coord x 2 1) + (((27 / 37 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h := (support _hx 2).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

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

private def address : List (Fin 4 × Fin 4) := [(1, 2), (0, 0), (2, 0), (1, 2), (2, 3), (0, 1), (1, 0)]
private def packedChild (b : Block) (step : Fin 4 × Fin 4) : Block :=
  if step.1 = 0 then xChild b (step.2 == 1) else
    xyChild b step.1 (step.2 == 1 || step.2 == 2) (step.2 == 2 || step.2 == 3)
private def stage0 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -137438953472/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : QuarticBelow.checkedRoot shardRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : packedChild stage0 (1, 2) = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : packedChild stage1 (0, 0) = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : packedChild stage2 (2, 0) = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (1, 2) = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (2, 3) = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : packedChild stage5 (0, 1) = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, -85899345920/68719476736, -77309411328/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : packedChild stage6 (1, 0) = stage7 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : subBox address = box := by
  simp only [subBox, QuarticBelow.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (QuarticBelow.checkedRoot shardRoot) (1, 2)) (0, 0)) (2, 0)) (1, 2)) (2, 3)) (0, 1)) (1, 0)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq] <;> rfl

theorem cert50 : StrictOnBlock .g4 (subBox [(1, 2), (0, 0), (2, 0), (1, 2), (2, 3), (0, 1), (1, 0)]) := by
  change StrictOnBlock .g4 (subBox address)
  rw [box_decoded]
  exact certificate

#print axioms cert50

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.DualReplacement
