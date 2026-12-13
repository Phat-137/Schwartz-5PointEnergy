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

private def box : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-42949672960/68719476736, -34359738368/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(43118103049 / 68719476736 : ℚ), (54977202099 / 34359738368 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (76354974151 / 34359738368 : ℚ), (36602895419 / 34359738368 : ℚ), (8472264255 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1577491575 / 2147483648 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-17965876271 / 34359738368 : ℚ), (-1 / 1 : ℚ), (7635497415 / 68719476736 : ℚ), (0 / 1 : ℚ), (5571849465 / 8589934592 : ℚ), (-25887474113 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-377283401691 / 549755813888 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-14755655034402706249 / 73786976294838206464 : ℚ), (-21 / 16 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-266941754921505996311 / 2361183241434822606848 : ℚ), (-54975581389 / 68719476736 : ℚ), (-109877785812964030397 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-4244438269 / 17179869184 : ℚ), (-14858265241 / 68719476736 : ℚ), (0 / 1 : ℚ), (-296495612518980113899 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(53159290327 / 34359738368 : ℚ), (88220949865 / 34359738368 : ℚ), (37399696091 / 17179869184 : ℚ), (2717475721 / 1073741824 : ℚ), (61453607595 / 68719476736 : ℚ), (220620960607 / 68719476736 : ℚ), (21424307453 / 8589934592 : ℚ), (4 / 1 : ℚ), (57690424915 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (21 / 16 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (-27317059075 / 68719476736 : ℚ), (-12935430915 / 17179869184 : ℚ), (4244438269 / 17179869184 : ℚ), (14858265241 / 68719476736 : ℚ), (54975581389 / 68719476736 : ℚ), (-19937132139 / 34359738368 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-43092430544589793125 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (2419296167667841637 / 36893488147419103232 : ℚ), (312023570061 / 1099511627776 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (6528259500227982979 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (-72074273823287210475 / 147573952589676412928 : ℚ), (-152229920909847920685 / 2361183241434822606848 : ℚ), (17965876271 / 34359738368 : ℚ), (0 / 1 : ℚ), (48612596148737081087 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (54975581389 / 68719476736 : ℚ), (25887474113 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (1132292992019/1099511627776), 1),
  (.pair 0 true, (104253/32768)),
  (.tangent 1 (589414481739/274877906944), 1),
  (.pair 1 true, (903989/65536)),
  (.tangent 2 (112199088273/137438953472), (2399/4096)),
  (.tangent 2 (261797872637/274877906944), (1697/4096)),
  (.pair 2 true, (75315/32768)),
  (.tangent 3 2, (25003/32768)),
  (.tangent 3 (34929730441/17179869184), (7765/32768)),
  (.north 0 true, (396333/32768)),
  (.tangent 4 (553082468355/1099511627776), 1),
  (.pair 3 true, (49749/65536)),
  (.tangent 5 (1985588645463/1099511627776), 1),
  (.pair 4 true, (160295/16384)),
  (.tangent 6 (76354974151/34359738368), 1),
  (.north 1 true, (167975/16384)),
  (.tangent 7 (595331337511/274877906944), (38867/65536)),
  (.tangent 7 (1291498733075/549755813888), (26669/65536)),
  (.pair 5 true, (494243/32768)),
  (.tangent 8 (661231751795/1099511627776), 1),
  (.north 2 true, (35553/32768)),
  (.tangent 9 (916259689815/549755813888), (63823/65536)),
  (.tangent 9 (2015771317593/1099511627776), (1713/65536)),
  (.north 3 true, (549131/65536)),
  (.product 0 0 0, (417013/65536)),
  (.product 0 2 0, (417013/65536)),
  (.product 1 0 0, (903989/32768)),
  (.product 1 2 0, (903989/32768)),
  (.product 2 0 1, (75315/16384)),
  (.product 2 2 0, (75315/16384)),
  (.product 3 0 0, (99497/65536)),
  (.product 3 1 0, (99497/65536)),
  (.product 3 2 0, (99497/65536)),
  (.product 4 0 0, (8505/2048)),
  (.product 4 0 1, (126275/8192)),
  (.product 4 1 0, (160295/8192)),
  (.product 4 2 0, (160295/8192)),
  (.product 5 0 0, (80643/4096)),
  (.product 5 0 1, (686685/65536)),
  (.product 5 1 0, (494243/16384)),
  (.product 5 2 0, (67571/8192)),
  (.product 5 2 1, (1436405/65536)),
  (.supportUpper 0, (55087/16384)),
  (.supportUpper 1, (74267/65536)),
  (.supportUpper 2, (8495/4096))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 3), (1, 2), (0, 0), (2, 0), (2, 3), (1, 2), (2, 3)]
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
private def stage4 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (2, 0) = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (2, 3) = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-42949672960/68719476736, -34359738368/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : packedChild stage5 (1, 2) = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-42949672960/68719476736, -34359738368/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : packedChild stage6 (2, 3) = stage7 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, PairReplay.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (SecondMomentReplay.checkedRoot shardRoot (13 / 8)) (1, 3)) (1, 2)) (0, 0)) (2, 0)) (2, 3)) (1, 2)) (2, 3)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq] <;> rfl

theorem cert58 : StrictOnBlock .g3 (boxAt [(1, 3), (1, 2), (0, 0), (2, 0), (2, 3), (1, 2), (2, 3)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert58

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.DualReplacement
