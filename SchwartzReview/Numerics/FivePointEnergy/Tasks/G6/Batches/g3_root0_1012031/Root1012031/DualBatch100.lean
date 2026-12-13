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

private def box : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-25769803776/68719476736, -17179869184/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(21647700375 / 17179869184 : ℚ), (99484537357 / 68719476736 : ℚ), (0 / 1 : ℚ), (173918446143 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (141603770243 / 68719476736 : ℚ), (36602895419 / 34359738368 : ℚ), (8472264255 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (14283788545 / 17179869184 : ℚ), (0 / 1 : ℚ), (18239746335 / 68719476736 : ℚ), (-24076896959 / 68719476736 : ℚ), (-37483350947 / 34359738368 : ℚ), (2082408385 / 68719476736 : ℚ), (0 / 1 : ℚ), (5571849465 / 8589934592 : ℚ), (-25887474113 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-892555899478730528467 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (37982600708277018975 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-326025951900481562211 / 1180591620717411303424 : ℚ), (-37071052013 / 34359738368 : ℚ), (0 / 1 : ℚ), (-12593965347 / 34359738368 : ℚ), (-357740921197048302119 / 4722366482869645213696 : ℚ), (-2060669010719248725383 / 2361183241434822606848 : ℚ), (-300346204885658268427 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-37483350947 / 34359738368 : ℚ), (-11601989579 / 68719476736 : ℚ), (-14858265241 / 68719476736 : ℚ), (0 / 1 : ℚ), (-296495612518980113899 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(121402694753 / 68719476736 : ℚ), (74166645417 / 34359738368 : ℚ), (154230907269 / 68719476736 : ℚ), (46953703715 / 17179869184 : ℚ), (3807748105 / 4294967296 : ℚ), (96663703555 / 34359738368 : ℚ), (80321466315 / 34359738368 : ℚ), (4 / 1 : ℚ), (57690424915 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (37071052013 / 34359738368 : ℚ), (0 / 1 : ℚ), (12593965347 / 34359738368 : ℚ), (-14758545339 / 68719476736 : ℚ), (-57117487157 / 68719476736 : ℚ), (11601989579 / 68719476736 : ℚ), (14858265241 / 68719476736 : ℚ), (54975581389 / 68719476736 : ℚ), (-19937132139 / 34359738368 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-210807940854071341755 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (146115054714181118913 / 2361183241434822606848 : ℚ), (550811523572060980133 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-363648232862735960565 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (144241784783724099681 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-318250040257874821005 / 590295810358705651712 : ℚ), (-41517251139106585515 / 2361183241434822606848 : ℚ), (24076896959 / 68719476736 : ℚ), (0 / 1 : ℚ), (132880442164768152217 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (54975581389 / 68719476736 : ℚ), (25887474113 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (1629136076771/1099511627776), 1),
  (.pair 0 true, (431635/65536)),
  (.tangent 1 (2031391379005/1099511627776), 1),
  (.pair 1 true, (335551/32768)),
  (.tangent 2 (462692721807/549755813888), 1),
  (.pair 2 true, (139267/65536)),
  (.tangent 3 (173918446143/68719476736), 1),
  (.north 0 true, (316127/32768)),
  (.tangent 4 (34269732945/68719476736), 1),
  (.pair 3 true, (48895/65536)),
  (.tangent 5 (869973331995/549755813888), (8439/16384)),
  (.tangent 5 (483318517775/274877906944), (7945/16384)),
  (.pair 4 true, (548353/65536)),
  (.tangent 6 (141603770243/68719476736), 1),
  (.north 1 true, (116811/16384)),
  (.tangent 7 (595331337511/274877906944), 1),
  (.pair 5 true, (922229/65536)),
  (.tangent 8 (661231751795/1099511627776), 1),
  (.north 2 true, (35553/32768)),
  (.tangent 9 (916259689815/549755813888), (8083/8192)),
  (.tangent 9 (2015771317593/1099511627776), (109/8192)),
  (.north 3 true, (547659/65536)),
  (.product 0 0 1, (863269/65536)),
  (.product 0 2 0, (863269/65536)),
  (.product 1 0 1, (1342205/65536)),
  (.product 1 2 0, (1342205/65536)),
  (.product 2 0 0, (102171/65536)),
  (.product 2 0 1, (88181/32768)),
  (.product 2 2 0, (278533/65536)),
  (.product 3 0 1, (48895/32768)),
  (.product 3 1 0, (48895/32768)),
  (.product 3 2 0, (48895/32768)),
  (.product 4 0 0, (933877/65536)),
  (.product 4 0 1, (40707/16384)),
  (.product 4 1 0, (1096705/65536)),
  (.product 4 2 0, (1096705/65536)),
  (.product 5 0 0, (360589/16384)),
  (.product 5 0 1, (402103/65536)),
  (.product 5 1 0, (1844459/65536)),
  (.product 5 2 0, (381803/32768)),
  (.product 5 2 1, (1080853/65536)),
  (.supportLower 0 (441/256), (695/16384)),
  (.supportUpper 1, (66463/65536)),
  (.supportUpper 2, (36433/16384))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 2), (0, 1), (1, 3), (2, 0), (0, 0), (2, 3), (1, 2), (2, 3)]
private def packedChild (b : Block) (step : Fin 4 × Fin 4) : Block :=
  if step.1 = 0 then xChild b (step.2 == 1) else
    xyChild b step.1 (step.2 == 1 || step.2 == 2) (step.2 == 2 || step.2 == 3)
private def stage0 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -137438953472/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : SecondMomentReplay.checkedRoot shardRoot (13 / 8) = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : packedChild stage0 (1, 2) = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨90194313216/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : packedChild stage1 (0, 1) = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨90194313216/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : packedChild stage2 (1, 3) = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨90194313216/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (2, 0) = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (0, 0) = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : packedChild stage5 (2, 3) = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-25769803776/68719476736, -17179869184/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : packedChild stage6 (1, 2) = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-25769803776/68719476736, -17179869184/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : packedChild stage7 (2, 3) = stage8 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, PairReplay.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (SecondMomentReplay.checkedRoot shardRoot (13 / 8)) (1, 2)) (0, 1)) (1, 3)) (2, 0)) (0, 0)) (2, 3)) (1, 2)) (2, 3)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq] <;> rfl

theorem cert100 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 1), (1, 3), (2, 0), (0, 0), (2, 3), (1, 2), (2, 3)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert100

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.DualReplacement
