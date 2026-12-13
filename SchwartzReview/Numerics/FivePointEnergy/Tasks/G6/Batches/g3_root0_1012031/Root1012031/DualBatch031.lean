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

private def box : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(57266230611 / 68719476736 : ℚ), (1577491575 / 1073741824 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (141603770243 / 68719476736 : ℚ), (123793442683 / 68719476736 : ℚ), (0 / 1 : ℚ), (7635497415 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1577491575 / 2147483648 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-30541989661 / 68719476736 : ℚ), (-41648167719 / 34359738368 : ℚ), (2082408385 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-52357696561 / 68719476736 : ℚ), (3272356035 / 8589934592 : ℚ), (-26724240953 / 34359738368 : ℚ), (-641381782881 / 1099511627776 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-1099511627781 / 1099511627776 : ℚ), (0 / 1 : ℚ), (-15232605500151965569 / 73786976294838206464 : ℚ), (-123460561647693177421 / 590295810358705651712 : ℚ), (-168355311335558520759 / 295147905179352825856 : ℚ), (-620384165 / 2147483648 : ℚ), (10708314019800921225 / 147573952589676412928 : ℚ), (-2180602127753037514359 / 2361183241434822606848 : ℚ), (-16579295908885709245 / 73786976294838206464 : ℚ), (-211646677107443788321 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (1224317236263905326725 / 4722366482869645213696 : ℚ)]
private def hi : Fin 50 → ℚ := ![(128747100093 / 68719476736 : ℚ), (222327718853 / 68719476736 : ℚ), (49489103251 / 34359738368 : ℚ), (2717475721 / 1073741824 : ℚ), (33549912885 / 17179869184 : ℚ), (72679358081 / 34359738368 : ℚ), (177143540031 / 68719476736 : ℚ), (66174310931 / 17179869184 : ℚ), (30541989661 / 68719476736 : ℚ), (45812984491 / 34359738368 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (21 / 16 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (-3272356035 / 17179869184 : ℚ), (-1527099483 / 2147483648 : ℚ), (620384165 / 2147483648 : ℚ), (4042322161 / 8589934592 : ℚ), (4042322161 / 8589934592 : ℚ), (-53448481905 / 68719476736 : ℚ), (-3272356035 / 8589934592 : ℚ), (52357696561 / 68719476736 : ℚ), (-22906492245 / 68719476736 : ℚ), (-5162114075612905125 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (353614056264724045 / 4611686018427387904 : ℚ), (84888765381 / 137438953472 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-5162114075612905125 / 18446744073709551616 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-111301566884492773425 / 4722366482869645213696 : ℚ), (1599108227039837255821 / 4722366482869645213696 : ℚ), (-4997213209240429905 / 18446744073709551616 : ℚ), (-47700671521925474325 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (211646677107443788321 / 590295810358705651712 : ℚ), (26724240953 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (636832018593/549755813888), (34293/65536)),
  (.tangent 0 (336286226667/274877906944), (31243/65536)),
  (.tangent 1 (1171780460559/549755813888), (24987/65536)),
  (.tangent 1 (2464929179171/1099511627776), (40549/65536)),
  (.pair 1 true, (673599/65536)),
  (.tangent 2 (445401929259/549755813888), (20187/65536)),
  (.tangent 2 (247445516255/274877906944), (45349/65536)),
  (.pair 2 false, (8021/4096)),
  (.tangent 3 (18889845403/8589934592), 1),
  (.north 0 true, (672441/65536)),
  (.tangent 4 (436148867505/274877906944), 1),
  (.pair 3 true, (27081/8192)),
  (.tangent 5 (654114222729/549755813888), 1),
  (.tangent 6 (141603770243/68719476736), 1),
  (.north 1 true, (27081/8192)),
  (.tangent 7 (2403406486051/1099511627776), 1),
  (.pair 5 true, (165269/16384)),
  (.tangent 8 (91625968983/549755813888), 1),
  (.north 2 false, (136437/32768)),
  (.tangent 9 (45812984491/34359738368), 1),
  (.north 3 true, (88187/16384)),
  (.product 1 0 0, (548661/65536)),
  (.product 1 0 1, (798537/65536)),
  (.product 1 2 0, (673599/32768)),
  (.product 2 0 2, (8021/2048)),
  (.product 2 2 3, (8021/2048)),
  (.product 3 0 0, (433297/65536)),
  (.product 3 1 0, (433297/65536)),
  (.product 3 2 0, (433297/65536)),
  (.product 5 0 0, (165269/8192)),
  (.product 5 1 0, (303139/32768)),
  (.product 5 1 1, (715875/65536)),
  (.product 5 2 1, (165269/8192)),
  (.supportLower 0 1, (288687/32768)),
  (.supportLower 2 0, (259033/16384)),
  (.supportLower 3 (1/8), (575507/65536)),
  (.firstMoment 15, (4349/1024))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 2), (0, 0), (2, 0), (1, 3), (2, 0), (3, 1), (3, 3)]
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
private def stage4 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (1, 3) = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (2, 0) = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage6_eq : packedChild stage5 (3, 1) = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage7_eq : packedChild stage6 (3, 3) = stage7 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, PairReplay.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (SecondMomentReplay.checkedRoot shardRoot (13 / 8)) (1, 2)) (0, 0)) (2, 0)) (1, 3)) (2, 0)) (3, 1)) (3, 3)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq] <;> rfl

theorem cert31 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 0), (1, 3), (2, 0), (3, 1), (3, 3)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert31

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.DualReplacement
