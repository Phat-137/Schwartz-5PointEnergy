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

private def box : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(31845611169 / 68719476736 : ℚ), (74697548631 / 34359738368 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (76354974151 / 34359738368 : ℚ), (10907853449 / 34359738368 : ℚ), (16361780175 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1577491575 / 2147483648 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-40226035163 / 68719476736 : ℚ), (-9544371769 / 8589934592 : ℚ), (7635497415 / 68719476736 : ℚ), (5286113595 / 17179869184 : ℚ), (22906492245 / 34359738368 : ℚ), (-17997958193 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-844746738423 / 1099511627776 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (8338799660605462125 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (-10258693500195404089 / 73786976294838206464 : ℚ), (-21 / 16 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-1842874725056939657033 / 4722366482869645213696 : ℚ), (-605431600375685566429 / 590295810358705651712 : ℚ), (-445251696962890993625 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-9544371769 / 8589934592 : ℚ), (-24739011625 / 68719476736 : ℚ), (-45812984491 / 68719476736 : ℚ), (0 / 1 : ℚ), (-206135044895893335739 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(57337436831 / 34359738368 : ℚ), (247027021207 / 68719476736 : ℚ), (37399696091 / 17179869184 : ℚ), (2717475721 / 1073741824 : ℚ), (7772814849 / 8589934592 : ℚ), (29297962277 / 8589934592 : ℚ), (93458488361 / 34359738368 : ℚ), (271718390773 / 68719476736 : ℚ), (30805282675 / 17179869184 : ℚ), (183251937963 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (21 / 16 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (-1527099483 / 4294967296 : ℚ), (-43980465111 / 68719476736 : ℚ), (24739011625 / 68719476736 : ℚ), (45812984491 / 68719476736 : ℚ), (63433363141 / 68719476736 : ℚ), (-3554455693 / 34359738368 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-2408986568619355725 / 9223372036854775808 : ℚ), (0 / 1 : ℚ), (14101040520104848625 / 147573952589676412928 : ℚ), (962072674311 / 1099511627776 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (6528259500227982979 / 73786976294838206464 : ℚ), (-8072421338003771385 / 73786976294838206464 : ℚ), (-1007438182996614564195 / 2361183241434822606848 : ℚ), (-27140037255633533595 / 2361183241434822606848 : ℚ), (40226035163 / 68719476736 : ℚ), (0 / 1 : ℚ), (283341988980883179875 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (63433363141 / 68719476736 : ℚ), (17997958193 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (1089334616155/1099511627776), 1),
  (.pair 0 true, (50999/32768)),
  (.tangent 1 (2878481175917/1099511627776), (3823/4096)),
  (.tangent 1 (1488056549931/549755813888), (273/4096)),
  (.pair 1 true, (315677/16384)),
  (.tangent 2 (186998480455/274877906944), 1),
  (.pair 2 true, (1/16384)),
  (.tangent 3 2, (3699/4096)),
  (.tangent 3 (34929730441/17179869184), (397/4096)),
  (.north 0 true, (697995/65536)),
  (.tangent 4 (7772814849/68719476736), 1),
  (.pair 3 false, (88471/65536)),
  (.tangent 5 (29297962277/17179869184), 1),
  (.pair 4 true, (480803/65536)),
  (.tangent 6 (76354974151/34359738368), 1),
  (.north 1 true, (247735/32768)),
  (.tangent 7 (2098370097493/1099511627776), 1),
  (.pair 5 true, (156275/16384)),
  (.tangent 8 (23583531425/17179869184), 1),
  (.north 2 true, (279505/65536)),
  (.tangent 9 (1282763565741/1099511627776), (12315/32768)),
  (.tangent 9 (183251937963/137438953472), (20453/32768)),
  (.north 3 true, (227751/65536)),
  (.product 0 0 0, (203997/65536)),
  (.product 0 2 0, (203997/65536)),
  (.product 1 0 0, (315677/8192)),
  (.product 1 2 0, (315677/8192)),
  (.product 2 0 0, (1/8192)),
  (.product 2 2 0, (1/8192)),
  (.product 3 0 2, (176943/65536)),
  (.product 3 1 3, (176943/65536)),
  (.product 3 2 3, (176943/65536)),
  (.product 4 0 0, (186147/65536)),
  (.product 4 0 1, (387729/32768)),
  (.product 4 1 0, (480803/32768)),
  (.product 4 2 0, (480803/32768)),
  (.product 5 0 0, (156275/8192)),
  (.product 5 1 0, (166881/32768)),
  (.product 5 1 1, (458219/32768)),
  (.product 5 2 0, (515053/32768)),
  (.product 5 2 1, (110047/32768)),
  (.supportLower 0 1, (664573/65536)),
  (.supportLower 1 (5/4), (96411/32768)),
  (.supportLower 2 (5/16), (1363475/65536)),
  (.firstMoment 15, (90987/65536))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 3), (1, 2), (0, 0), (2, 3), (2, 1)]
private def packedChild (b : Block) (step : Fin 4 × Fin 4) : Block :=
  if step.1 = 0 then xChild b (step.2 == 1) else
    xyChild b step.1 (step.2 == 1 || step.2 == 2) (step.2 == 2 || step.2 == 3)
private def stage0 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -137438953472/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : SecondMomentReplay.checkedRoot shardRoot (13 / 8) = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : packedChild stage0 (1, 3) = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : packedChild stage1 (1, 2) = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : packedChild stage2 (0, 0) = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (2, 3) = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (2, 1) = stage5 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, PairReplay.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (SecondMomentReplay.checkedRoot shardRoot (13 / 8)) (1, 3)) (1, 2)) (0, 0)) (2, 3)) (2, 1)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq] <;> rfl

theorem cert14 : StrictOnBlock .g3 (boxAt [(1, 3), (1, 2), (0, 0), (2, 3), (2, 1)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert14

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.DualReplacement
