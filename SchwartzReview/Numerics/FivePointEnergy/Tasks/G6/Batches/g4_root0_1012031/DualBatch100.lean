module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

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

private def box : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-25769803776/68719476736, -17179869184/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(40880564627 / 34359738368 : ℚ), (128756132701 / 68719476736 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (141603770243 / 68719476736 : ℚ), (46465004493 / 34359738368 : ℚ), (9651611901 / 8589934592 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (58812155601 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-24076896959 / 68719476736 : ℚ), (-37483350947 / 34359738368 : ℚ), (2082408385 / 68719476736 : ℚ), (0 / 1 : ℚ), (7635497415 / 8589934592 : ℚ), (-7528257283 / 17179869184 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-890845187483 / 2199023255552 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-74584862489583576205 / 1180591620717411303424 : ℚ), (-37 / 32 : ℚ), (0 / 1 : ℚ), (-9907321135 / 68719476736 : ℚ), (-294142535210742274535 / 4722366482869645213696 : ℚ), (-2472802812870595140649 / 2361183241434822606848 : ℚ), (-87342762545396853857 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-37483350947 / 34359738368 : ℚ), (-11601989579 / 68719476736 : ℚ), (-12216795865 / 68719476736 : ℚ), (0 / 1 : ℚ), (-86222983539466263809 / 590295810358705651712 : ℚ)]
private def hi : Fin 50 → ℚ := ![(115522685651 / 68719476736 : ℚ), (82845146955 / 34359738368 : ℚ), (144043834229 / 68719476736 : ℚ), (157253595741 / 68719476736 : ℚ), (34783387225 / 68719476736 : ℚ), (96663703555 / 34359738368 : ℚ), (80321466315 / 34359738368 : ℚ), (4 / 1 : ℚ), (100697847099 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (37 / 32 : ℚ), (0 / 1 : ℚ), (9907321135 / 68719476736 : ℚ), (-14758545339 / 68719476736 : ℚ), (-57117487157 / 68719476736 : ℚ), (11601989579 / 68719476736 : ℚ), (12216795865 / 68719476736 : ℚ), (65970697667 / 68719476736 : ℚ), (-9185276593 / 34359738368 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-867981864921681293739 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (114944636564076452165 / 4722366482869645213696 : ℚ), (452021447005 / 2199023255552 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (113470987378754709605 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-436120425538569199155 / 590295810358705651712 : ℚ), (-19127496995807432305 / 2361183241434822606848 : ℚ), (24076896959 / 68719476736 : ℚ), (0 / 1 : ℚ), (132880442164768152217 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (65970697667 / 68719476736 : ℚ), (7528257283 / 17179869184 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (755373703223/549755813888), 1),
  (.pair 0 true, (680011/65536)),
  (.tangent 1 (2318637251679/1099511627776), 1),
  (.pair 1 true, (2458323/65536)),
  (.tangent 2 (144043834229/137438953472), (11169/32768)),
  (.tangent 2 (1296394508061/1099511627776), (21599/32768)),
  (.pair 2 true, (193045/32768)),
  (.tangent 3 2, 1),
  (.north 0 true, (1424787/65536)),
  (.tangent 4 (34783387225/274877906944), 1),
  (.pair 3 true, (531/65536)),
  (.tangent 5 (1063300739105/549755813888), 1),
  (.pair 4 true, (1896701/65536)),
  (.tangent 6 (141603770243/68719476736), 1),
  (.north 1 true, (1896879/65536)),
  (.tangent 7 (276833966951/137438953472), (11075/16384)),
  (.tangent 7 (1198309816783/549755813888), (5309/16384)),
  (.pair 5 true, (2327769/65536)),
  (.tangent 8 (1399800986565/1099511627776), 1),
  (.north 2 true, (2113/256)),
  (.tangent 9 (183251937963/137438953472), (4703/8192)),
  (.tangent 9 (1649267441667/1099511627776), (3489/8192)),
  (.north 3 true, (733543/65536)),
  (.product 0 0 0, (680011/32768)),
  (.product 0 2 0, (680011/32768)),
  (.product 1 0 0, (4916645/65536)),
  (.product 1 2 0, (4916645/65536)),
  (.product 2 0 1, (193045/16384)),
  (.product 2 2 0, (193045/16384)),
  (.product 3 0 0, (531/32768)),
  (.product 3 1 1, (531/32768)),
  (.product 3 2 0, (531/32768)),
  (.product 4 0 0, (1163647/65536)),
  (.product 4 0 1, (1314877/32768)),
  (.product 4 1 0, (3793401/65536)),
  (.product 4 2 0, (3793401/65536)),
  (.product 5 0 0, (2103759/32768)),
  (.product 5 0 1, (112005/16384)),
  (.product 5 1 0, (2327769/32768)),
  (.product 5 2 0, (246881/8192)),
  (.product 5 2 1, (1340245/32768)),
  (.supportUpper 0, (477853/65536)),
  (.supportUpper 1, (1069/65536)),
  (.supportUpper 2, (237/16384))]

private theorem arithmetic : Rules.check witnesses .quartic box lo hi objective 99 = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g4 box := by
  intro x hx _
  have h : ((99 : ℚ) : ℝ) < dot (fun i => (objective i : ℝ)) (values x) :=
    Rules.sound (m := .quartic) hx (valueBounds x hx) arithmetic
  rw [PotentialId.tbpEnergy_eq, quartic_energy_eq]
  change ((99 : ℚ) : ℝ) < dot (fun i => (sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)] i : ℝ)) (values x) at h
  rw [dot_sparseFast] at h
  norm_num [values, add_assoc] at h ⊢
  exact h

private def address : List (Fin 4 × Fin 4) := [(1, 2), (0, 0), (2, 3), (1, 3), (2, 0), (0, 0), (1, 2), (2, 3)]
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
private def stage3 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : packedChild stage2 (2, 3) = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (1, 3) = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (2, 0) = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : packedChild stage5 (0, 0) = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-25769803776/68719476736, -17179869184/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : packedChild stage6 (1, 2) = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-25769803776/68719476736, -17179869184/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : packedChild stage7 (2, 3) = stage8 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : subBox address = box := by
  simp only [subBox, QuarticBelow.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (QuarticBelow.checkedRoot shardRoot) (1, 2)) (0, 0)) (2, 3)) (1, 3)) (2, 0)) (0, 0)) (1, 2)) (2, 3)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq] <;> rfl

theorem cert100 : StrictOnBlock .g4 (subBox [(1, 2), (0, 0), (2, 3), (1, 3), (2, 0), (0, 0), (1, 2), (2, 3)]) := by
  change StrictOnBlock .g4 (subBox address)
  rw [box_decoded]
  exact certificate

#print axioms cert100

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.DualReplacement
