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

private def box : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(46854188683 / 34359738368 : ℚ), (1577491575 / 1073741824 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (8189639699 / 68719476736 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (123793442683 / 68719476736 : ℚ), (0 / 1 : ℚ), (7635497415 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1577491575 / 2147483648 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1041204193 / 4294967296 : ℚ), (-5 / 4 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-52357696561 / 68719476736 : ℚ), (3272356035 / 8589934592 : ℚ), (-26724240953 / 34359738368 : ℚ), (-21865288053 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-1099511627781 / 1099511627776 : ℚ), (0 / 1 : ℚ), (-15232605500151965569 / 73786976294838206464 : ℚ), (-4208882783490021073 / 36893488147419103232 : ℚ), (-20211610805 / 34359738368 : ℚ), (-1022611261 / 4294967296 : ℚ), (0 / 1 : ℚ), (-261788482805 / 274877906944 : ℚ), (-27328509740215171733 / 147573952589676412928 : ℚ), (-211646677107443788321 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (1224317236263905326725 / 4722366482869645213696 : ℚ)]
private def hi : Fin 50 → ℚ := ![(73062273483 / 34359738368 : ℚ), (222327718853 / 68719476736 : ℚ), (49489103251 / 34359738368 : ℚ), (2717475721 / 1073741824 : ℚ), (2 / 1 : ℚ), (61466462495 / 34359738368 : ℚ), (170162513823 / 68719476736 : ℚ), (66174310931 / 17179869184 : ℚ), (30541989661 / 68719476736 : ℚ), (45812984491 / 34359738368 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (21 / 16 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (0 / 1 : ℚ), (-3272356035 / 4294967296 : ℚ), (1022611261 / 4294967296 : ℚ), (4042322161 / 8589934592 : ℚ), (4042322161 / 8589934592 : ℚ), (-53448481905 / 68719476736 : ℚ), (-3272356035 / 8589934592 : ℚ), (52357696561 / 68719476736 : ℚ), (-22906492245 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (582880312530534053 / 9223372036854775808 : ℚ), (84888765381 / 137438953472 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-5162114075612905125 / 18446744073709551616 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (54515053195134880273 / 295147905179352825856 : ℚ), (-10708314019800921225 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (211646677107443788321 / 590295810358705651712 : ℚ), (26724240953 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (51768204583/34359738368), 1),
  (.pair 0 true, (247223/65536)),
  (.tangent 1 (1171780460559/549755813888), (12563/32768)),
  (.tangent 1 (2464929179171/1099511627776), (20205/32768)),
  (.pair 1 true, (47041/4096)),
  (.tangent 2 (346423722757/549755813888), (6517/8192)),
  (.tangent 2 (49489103251/68719476736), (1675/8192)),
  (.pair 2 false, (116123/65536)),
  (.tangent 3 (18889845403/8589934592), 1),
  (.north 0 true, (375849/32768)),
  (.tangent 4 (420506500115/274877906944), 1),
  (.pair 3 true, (130519/32768)),
  (.tangent 5 (553198162455/549755813888), 1),
  (.tangent 6 2, 1),
  (.north 1 true, (130519/32768)),
  (.tangent 7 (636077571773/274877906944), 1),
  (.pair 5 true, (53357/4096)),
  (.tangent 8 (30541989661/137438953472), 1),
  (.north 2 false, (189369/65536)),
  (.tangent 9 (45812984491/34359738368), 1),
  (.north 3 true, (517937/65536)),
  (.product 0 0 0, (247223/32768)),
  (.product 1 0 0, (65677/8192)),
  (.product 1 0 1, (122487/8192)),
  (.product 1 2 0, (47041/2048)),
  (.product 2 0 2, (116123/32768)),
  (.product 2 2 3, (116123/32768)),
  (.product 3 0 0, (522075/65536)),
  (.product 3 1 0, (522075/65536)),
  (.product 3 2 0, (522075/65536)),
  (.product 5 0 0, (53357/2048)),
  (.product 5 1 0, (264919/16384)),
  (.product 5 1 1, (161937/16384)),
  (.product 5 2 1, (53357/2048)),
  (.supportLower 0 1, (261841/32768)),
  (.supportLower 2 0, (126129/8192)),
  (.supportLower 3 (1/8), (260369/32768)),
  (.firstMoment 15, (99539/32768))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 2), (0, 0), (2, 0), (1, 2), (2, 0), (3, 1), (3, 3)]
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
private def stage5 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (2, 0) = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage6_eq : packedChild stage5 (3, 1) = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage7_eq : packedChild stage6 (3, 3) = stage7 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, PairReplay.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (SecondMomentReplay.checkedRoot shardRoot (13 / 8)) (1, 2)) (0, 0)) (2, 0)) (1, 2)) (2, 0)) (3, 1)) (3, 3)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq] <;> rfl

theorem cert25 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 0), (1, 2), (2, 0), (3, 1), (3, 3)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert25

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.DualReplacement
