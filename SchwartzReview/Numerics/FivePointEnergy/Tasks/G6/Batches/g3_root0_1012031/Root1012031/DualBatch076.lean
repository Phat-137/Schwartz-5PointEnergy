module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

public import FivePointEnergy.Tasks.G6.GeometryDual.CubicIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
import FivePointEnergy.Tasks.G6.GeometryDual.PairSquare
public import FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031 (shardRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches

namespace FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨8589934592/68719476736, 17179869184/68719476736, 17179869184/68719476736, 25769803776/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(100166638147 / 68719476736 : ℚ), (131486208995 / 68719476736 : ℚ), (0 / 1 : ℚ), (39313398935 / 17179869184 : ℚ), (3275817145 / 34359738368 : ℚ), (0 / 1 : ℚ), (138504371715 / 68719476736 : ℚ), (37181552627 / 68719476736 : ℚ), (4979672227 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (58367188275 / 68719476736 : ℚ), (0 / 1 : ℚ), (4953660567 / 34359738368 : ℚ), (-1041204193 / 4294967296 : ℚ), (-38355056783 / 34359738368 : ℚ), (532709121 / 68719476736 : ℚ), (1857283155 / 8589934592 : ℚ), (7635497415 / 17179869184 : ℚ), (-29380066141 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-20092886300966169501 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (2638860166378931607 / 2361183241434822606848 : ℚ), (108404395587871007625 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-16746404804585700293 / 73786976294838206464 : ℚ), (-19297738557 / 17179869184 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-31800447697595848573 / 295147905179352825856 : ℚ), (-1709668820969580425543 / 2361183241434822606848 : ℚ), (-284554618830141662439 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-38355056783 / 34359738368 : ℚ), (-9685295379 / 68719476736 : ℚ), (-30541989661 / 68719476736 : ℚ), (0 / 1 : ℚ), (-336497128622891821343 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(129787550091 / 68719476736 : ℚ), (96464575585 / 34359738368 : ℚ), (37399696091 / 17179869184 : ℚ), (2717475721 / 1073741824 : ℚ), (81001852893 / 68719476736 : ℚ), (177214351235 / 68719476736 : ℚ), (78404772115 / 34359738368 : ℚ), (273687959295 / 68719476736 : ℚ), (11601989579 / 17179869184 : ℚ), (183251937963 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (19297738557 / 17179869184 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (-941362695 / 8589934592 : ℚ), (-59034181357 / 68719476736 : ℚ), (9685295379 / 68719476736 : ℚ), (30541989661 / 68719476736 : ℚ), (44574795721 / 68719476736 : ℚ), (-22757748789 / 34359738368 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-54944693654126401125 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (5520541590693530667 / 147573952589676412928 : ℚ), (589391331488575059177 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-112734162769761303363 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (6528259500227982979 / 73786976294838206464 : ℚ), (-1748377076168902725 / 73786976294838206464 : ℚ), (-450755339148014692155 / 1180591620717411303424 : ℚ), (-12123260353327004469 / 2361183241434822606848 : ℚ), (1041204193 / 4294967296 : ℚ), (0 / 1 : ℚ), (110928071749641565617 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (44574795721 / 68719476736 : ℚ), (29380066141 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (25967313035/17179869184), (13/32768)),
  (.tangent 0 (211441118273/137438953472), (32755/32768)),
  (.pair 0 true, (342685/65536)),
  (.tangent 1 (1236218498485/549755813888), 1),
  (.pair 1 true, (108939/8192)),
  (.tangent 2 (112199088273/274877906944), (19845/65536)),
  (.tangent 2 (37399696091/68719476736), (45691/65536)),
  (.pair 2 false, (36059/32768)),
  (.tangent 3 (39313398935/17179869184), 1),
  (.north 0 true, (804237/65536)),
  (.tangent 4 (424664167335/549755813888), (49287/65536)),
  (.tangent 4 (923778553273/1099511627776), (16249/65536)),
  (.tangent 5 (1594929161115/1099511627776), 1),
  (.pair 4 true, (291061/65536)),
  (.tangent 6 (138504371715/68719476736), 1),
  (.north 1 true, (30207/8192)),
  (.tangent 7 (562612422177/274877906944), 1),
  (.pair 5 true, (701007/65536)),
  (.tangent 8 (14098292799/34359738368), 1),
  (.north 2 false, (89537/65536)),
  (.tangent 9 (916259689815/549755813888), (7791/65536)),
  (.tangent 9 (2015771317593/1099511627776), (57745/65536)),
  (.north 3 true, (262275/32768)),
  (.product 0 0 0, (342685/32768)),
  (.product 0 2 0, (342685/32768)),
  (.product 1 0 0, (1743025/65536)),
  (.product 1 2 0, (1743025/65536)),
  (.product 2 0 2, (144237/65536)),
  (.product 2 2 3, (144237/65536)),
  (.product 4 0 0, (291061/32768)),
  (.product 4 1 0, (291061/32768)),
  (.product 4 2 0, (291061/32768)),
  (.product 5 0 0, (1402015/65536)),
  (.product 5 1 0, (1271297/65536)),
  (.product 5 1 1, (65359/32768)),
  (.product 5 2 0, (67587/8192)),
  (.product 5 2 1, (861319/65536)),
  (.supportLower 0 (1369/1024), (362855/65536)),
  (.supportLower 2 (5/64), (236927/65536)),
  (.firstMoment 15, (61319/32768))]

private theorem arithmetic : Rules.check witnesses .cubic box lo hi objective 51 = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g3 box := by
  intro x hx _
  have h : ((51 : ℚ) : ℝ) < dot (fun i => (objective i : ℝ)) (values x) :=
    Rules.sound (m := .cubic) hx (valueBounds x hx) arithmetic
  rw [PotentialId.tbpEnergy_eq, Cubic.energy_eq]
  change ((51 : ℚ) : ℝ) < dot (fun i => (sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)] i : ℝ)) (values x) at h
  rw [dot_sparseFast] at h
  norm_num [values, CubicIntervals.values, CubicIntervals.slots, CubicIntervals.Slot.value, add_assoc] at h ⊢
  exact h

private def address : List (Fin 4 × Fin 4) := [(1, 2), (0, 0), (2, 0), (1, 2), (2, 3), (0, 1), (1, 3), (2, 1)]
private def packedChild (b : Block) (step : Fin 4 × Fin 4) : Block :=
  if step.1 = 0 then xChild b (step.2 == 1) else
    xyChild b step.1 (step.2 == 1 || step.2 == 2) (step.2 == 2 || step.2 == 3)
private def stage0 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -137438953472/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : SecondMomentReplay.checkedRoot shardRoot (13 / 8) = stage0 := by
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
private def stage7 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : packedChild stage6 (1, 3) = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨8589934592/68719476736, 17179869184/68719476736, 17179869184/68719476736, 25769803776/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : packedChild stage7 (2, 1) = stage8 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, PairReplay.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (SecondMomentReplay.checkedRoot shardRoot (13 / 8)) (1, 2)) (0, 0)) (2, 0)) (1, 2)) (2, 3)) (0, 1)) (1, 3)) (2, 1)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq] <;> rfl

theorem cert76 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 0), (1, 2), (2, 3), (0, 1), (1, 3), (2, 1)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert76

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.DualReplacement
