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

private def box : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-25769803776/68719476736, -17179869184/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨8589934592/68719476736, 17179869184/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(40880564627 / 34359738368 : ℚ), (36553512941 / 17179869184 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (141603770243 / 68719476736 : ℚ), (23445184761 / 34359738368 : ℚ), (9286415775 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (58812155601 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-24076896959 / 68719476736 : ℚ), (-37483350947 / 34359738368 : ℚ), (2082408385 / 68719476736 : ℚ), (6787108813 / 34359738368 : ℚ), (42838115367 / 68719476736 : ℚ), (-25073322593 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-890845187483 / 2199023255552 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (399164499591074411613 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-248409458850301903055 / 2361183241434822606848 : ℚ), (-37 / 32 : ℚ), (0 / 1 : ℚ), (-9907321135 / 68719476736 : ℚ), (-687605926430085876261 / 4722366482869645213696 : ℚ), (-508807163143794542769 / 590295810358705651712 : ℚ), (-290900427434891258347 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-37483350947 / 34359738368 : ℚ), (-11601989579 / 68719476736 : ℚ), (-28558743579 / 68719476736 : ℚ), (0 / 1 : ℚ), (-287170934779005556939 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(115522685651 / 68719476736 : ℚ), (203481047999 / 68719476736 : ℚ), (144043834229 / 68719476736 : ℚ), (157253595741 / 68719476736 : ℚ), (14553858449 / 17179869184 : ℚ), (96663703555 / 34359738368 : ℚ), (80321466315 / 34359738368 : ℚ), (273787121599 / 68719476736 : ℚ), (65447120701 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (37 / 32 : ℚ), (0 / 1 : ℚ), (9907321135 / 68719476736 : ℚ), (-14758545339 / 68719476736 : ℚ), (-57117487157 / 68719476736 : ℚ), (11601989579 / 68719476736 : ℚ), (28558743579 / 68719476736 : ℚ), (13574217627 / 17179869184 : ℚ), (-35995916385 / 68719476736 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-867981864921681293739 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (114944636564076452165 / 4722366482869645213696 : ℚ), (1056673512423 / 2199023255552 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (113470987378754709605 / 2361183241434822606848 : ℚ), (-100167853137386972607 / 2361183241434822606848 : ℚ), (-2446805504304706841619 / 4722366482869645213696 : ℚ), (-74958198105882888225 / 4722366482869645213696 : ℚ), (24076896959 / 68719476736 : ℚ), (0 / 1 : ℚ), (132880442164768152217 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (13574217627 / 17179869184 : ℚ), (25073322593 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (428329186207/274877906944), 1),
  (.pair 0 true, (479799/32768)),
  (.tangent 1 (2511225816929/1099511627776), (1445/32768)),
  (.tangent 1 (642123203291/274877906944), (31323/32768)),
  (.pair 1 true, (3299855/65536)),
  (.tangent 2 (144043834229/549755813888), 1),
  (.pair 2 false, (13777/32768)),
  (.tangent 3 (1158955554583/549755813888), 1),
  (.north 0 true, (37871/1024)),
  (.tangent 4 (130984726041/274877906944), 1),
  (.pair 3 false, (61/1024)),
  (.tangent 5 (483318517775/274877906944), 1),
  (.pair 4 true, (696375/32768)),
  (.tangent 6 (141603770243/68719476736), 1),
  (.north 1 true, (695517/32768)),
  (.tangent 7 (1055813212407/549755813888), (647/8192)),
  (.tangent 7 (2338523176891/1099511627776), (7545/8192)),
  (.pair 5 true, (2437313/65536)),
  (.tangent 8 (735837897605/1099511627776), 1),
  (.north 2 true, (23153/32768)),
  (.tangent 9 (916259689815/549755813888), (35141/65536)),
  (.tangent 9 (2015771317593/1099511627776), (30395/65536)),
  (.north 3 true, (1367671/65536)),
  (.product 0 0 1, (479799/16384)),
  (.product 0 2 0, (479799/16384)),
  (.product 1 0 0, (6599711/65536)),
  (.product 1 2 0, (6599711/65536)),
  (.product 2 0 2, (13777/16384)),
  (.product 2 2 3, (13777/16384)),
  (.product 3 0 2, (61/512)),
  (.product 3 1 3, (61/512)),
  (.product 3 2 3, (61/512)),
  (.product 4 0 0, (1109671/32768)),
  (.product 4 0 1, (283079/32768)),
  (.product 4 1 0, (696375/16384)),
  (.product 4 2 0, (696375/16384)),
  (.product 5 0 0, (4874625/65536)),
  (.product 5 1 0, (4874625/65536)),
  (.product 5 2 0, (1293585/65536)),
  (.product 5 2 1, (223815/4096)),
  (.supportLower 0 1, (949257/65536)),
  (.supportLower 1 (17/16), (101/1024)),
  (.supportLower 2 (5/32), (11941/65536)),
  (.firstMoment 15, (32269/65536))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 2), (0, 0), (2, 0), (1, 3), (2, 3), (0, 0), (1, 2), (2, 2)]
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
private def stage4 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (1, 3) = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (2, 3) = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : packedChild stage5 (0, 0) = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-25769803776/68719476736, -17179869184/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : packedChild stage6 (1, 2) = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-25769803776/68719476736, -17179869184/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨8589934592/68719476736, 17179869184/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : packedChild stage7 (2, 2) = stage8 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : subBox address = box := by
  simp only [subBox, QuarticBelow.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (QuarticBelow.checkedRoot shardRoot) (1, 2)) (0, 0)) (2, 0)) (1, 3)) (2, 3)) (0, 0)) (1, 2)) (2, 2)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq] <;> rfl

theorem cert83 : StrictOnBlock .g4 (subBox [(1, 2), (0, 0), (2, 0), (1, 3), (2, 3), (0, 0), (1, 2), (2, 2)]) := by
  change StrictOnBlock .g4 (subBox address)
  rw [box_decoded]
  exact certificate

#print axioms cert83

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.DualReplacement
