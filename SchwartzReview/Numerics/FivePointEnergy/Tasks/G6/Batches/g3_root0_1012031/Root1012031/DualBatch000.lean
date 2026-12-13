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

private def box : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨34359738368/68719476736, 68719476736/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(57266230611 / 68719476736 : ℚ), (85074997023 / 34359738368 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (91625968981 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1577491575 / 2147483648 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-30541989661 / 68719476736 : ℚ), (-3 / 2 : ℚ), (0 / 1 : ℚ), (7635497415 / 17179869184 : ℚ), (7635497415 / 17179869184 : ℚ), (-11453246123 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-641381782881 / 1099511627776 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (12044932843096778625 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (-6528259500227982979 / 73786976294838206464 : ℚ), (-21 / 16 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-1865626264874719800181 / 4722366482869645213696 : ℚ), (-183251937963 / 137438953472 : ℚ), (-84327972912476966717 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-3 / 2 : ℚ), (-7362801079 / 17179869184 : ℚ), (-61083979321 / 68719476736 : ℚ), (0 / 1 : ℚ), (-11453246123 / 34359738368 : ℚ)]
private def hi : Fin 50 → ℚ := ![(153073021761 / 68719476736 : ℚ), (16654038659 / 4294967296 : ℚ), (37399696091 / 17179869184 : ℚ), (2717475721 / 1073741824 : ℚ), (30541989661 / 17179869184 : ℚ), (109078534503 / 34359738368 : ℚ), (196341362103 / 68719476736 : ℚ), (267242409529 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (21 / 16 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (0 / 1 : ℚ), (-9817068105 / 17179869184 : ℚ), (7362801079 / 17179869184 : ℚ), (61083979321 / 68719476736 : ℚ), (61083979321 / 68719476736 : ℚ), (11453246123 / 34359738368 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (4196738250105846767 / 36893488147419103232 : ℚ), (1282763565741 / 1099511627776 : ℚ), (0 / 1 : ℚ), (6528259500227982979 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (6528259500227982979 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (-74958198138606448575 / 295147905179352825856 : ℚ), (84327972912476966717 / 590295810358705651712 : ℚ), (30541989661 / 68719476736 : ℚ), (0 / 1 : ℚ), (84327972912476966717 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (61083979321 / 68719476736 : ℚ), (11453246123 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (793453613913/549755813888), 1),
  (.pair 0 true, (290691/65536)),
  (.tangent 1 (1601986513613/549755813888), 1),
  (.pair 1 true, (1550615/65536)),
  (.tangent 2 (37399696091/68719476736), 1),
  (.pair 2 false, (60623/65536)),
  (.tangent 3 2, 1),
  (.north 0 true, (667575/65536)),
  (.tangent 4 (30541989661/274877906944), 1),
  (.pair 3 false, (58215/32768)),
  (.tangent 5 (763549741521/549755813888), 1),
  (.pair 4 true, (130201/32768)),
  (.tangent 6 2, 1),
  (.north 1 true, (325085/65536)),
  (.tangent 7 (801727228587/549755813888), (4705/65536)),
  (.tangent 7 (1870696866703/1099511627776), (60831/65536)),
  (.pair 5 true, (439429/65536)),
  (.tangent 8 (962072674303/549755813888), (57335/65536)),
  (.tangent 8 (503942829397/274877906944), (8201/65536)),
  (.north 2 true, (245301/32768)),
  (.tangent 9 (549755813889/549755813888), (2097/65536)),
  (.tangent 9 (1282763565741/1099511627776), (63439/65536)),
  (.north 3 true, (36619/16384)),
  (.product 0 0 0, (155871/32768)),
  (.product 0 0 1, (33705/8192)),
  (.product 1 0 0, (3101231/65536)),
  (.product 1 2 0, (3195283/65536)),
  (.product 1 2 3, (23513/16384)),
  (.product 2 0 2, (60623/32768)),
  (.product 2 2 3, (60623/32768)),
  (.product 3 0 2, (232859/65536)),
  (.product 3 1 3, (232859/65536)),
  (.product 3 2 3, (232859/65536)),
  (.product 4 0 0, (520805/65536)),
  (.product 4 1 0, (520805/65536)),
  (.product 4 2 0, (520805/65536)),
  (.product 5 0 0, (439429/32768)),
  (.product 5 1 1, (439429/32768)),
  (.product 5 2 0, (439429/32768)),
  (.supportLower 0 1, (1375387/65536)),
  (.supportLower 1 1, (217335/65536)),
  (.supportLower 2 (1/2), (1739875/65536)),
  (.firstMoment 15, (118857/65536))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 2), (0, 0), (2, 2)]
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
private def stage3 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨34359738368/68719476736, 68719476736/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : packedChild stage2 (2, 2) = stage3 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, PairReplay.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (SecondMomentReplay.checkedRoot shardRoot (13 / 8)) (1, 2)) (0, 0)) (2, 2)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq] <;> rfl

theorem cert0 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 0), (2, 2)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert0

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.DualReplacement
