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

private def box : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-42949672960/68719476736, -34359738368/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(31979002001 / 34359738368 : ℚ), (71888233863 / 34359738368 : ℚ), (0 / 1 : ℚ), (173918446143 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (76354974151 / 34359738368 : ℚ), (0 / 1 : ℚ), (16169288643 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (14283788545 / 17179869184 : ℚ), (0 / 1 : ℚ), (18239746335 / 68719476736 : ℚ), (-17965876271 / 34359738368 : ℚ), (-1 / 1 : ℚ), (7635497415 / 68719476736 : ℚ), (7635497415 / 17179869184 : ℚ), (0 / 1 : ℚ), (-60634832415 / 68719476736 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-666013933701363483523 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (139269535991148224025 / 4722366482869645213696 : ℚ), (109063830511754111175 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (-763632978255662323005 / 2361183241434822606848 : ℚ), (-37071052013 / 34359738368 : ℚ), (0 / 1 : ℚ), (-12593965347 / 34359738368 : ℚ), (-987684493161064320419 / 2361183241434822606848 : ℚ), (-30541989661 / 68719476736 : ℚ), (-257360803136627689635 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-4244438269 / 17179869184 : ℚ), (-54975581389 / 68719476736 : ℚ), (0 / 1 : ℚ), (-694465659275853477045 / 2361183241434822606848 : ℚ)]
private def hi : Fin 50 → ℚ := ![(104460532565 / 68719476736 : ℚ), (231087244557 / 68719476736 : ℚ), (154230907269 / 68719476736 : ℚ), (46953703715 / 17179869184 : ℚ), (52579015327 / 34359738368 : ℚ), (220620960607 / 68719476736 : ℚ), (21424307453 / 8589934592 : ℚ), (67628691391 / 17179869184 : ℚ), (65447120701 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (37071052013 / 34359738368 : ℚ), (0 / 1 : ℚ), (12593965347 / 34359738368 : ℚ), (-27317059075 / 68719476736 : ℚ), (-12935430915 / 17179869184 : ℚ), (4244438269 / 17179869184 : ℚ), (54975581389 / 68719476736 : ℚ), (30541989661 / 68719476736 : ℚ), (-35995916385 / 68719476736 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-390191095498573295875 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (53454308477266664343 / 590295810358705651712 : ℚ), (2038002637116533786057 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-656556383958270198975 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (144241784783724099681 / 1180591620717411303424 : ℚ), (-208579333952564791125 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-274846726508223644775 / 4722366482869645213696 : ℚ), (17965876271 / 34359738368 : ℚ), (0 / 1 : ℚ), (48612596148737081087 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (30541989661 / 68719476736 : ℚ), (60634832415 / 68719476736 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (168418536567/137438953472), 1),
  (.pair 0 true, (86081/65536)),
  (.tangent 1 (662416647735/274877906944), 1),
  (.pair 1 true, (818107/16384)),
  (.tangent 2 (154230907269/274877906944), (14443/65536)),
  (.tangent 2 (771154536345/1099511627776), (51093/65536)),
  (.pair 2 false, (157787/32768)),
  (.tangent 3 (173918446143/68719476736), 1),
  (.north 0 true, (891467/16384)),
  (.tangent 4 (157737045981/137438953472), 1),
  (.tangent 5 (661862881821/549755813888), (65039/65536)),
  (.tangent 5 (1544346724249/1099511627776), (497/65536)),
  (.pair 4 true, (31595/32768)),
  (.tangent 6 (76354974151/34359738368), 1),
  (.north 1 true, (6775/16384)),
  (.tangent 7 (202886074173/137438953472), (13673/65536)),
  (.tangent 7 (473400839737/274877906944), (51863/65536)),
  (.pair 5 true, (209837/16384)),
  (.tangent 8 (153993225173/549755813888), 1),
  (.north 2 false, (390527/65536)),
  (.tangent 9 (916259689815/549755813888), 1),
  (.north 3 true, (817341/65536)),
  (.product 0 0 1, (86081/32768)),
  (.product 0 2 0, (86081/32768)),
  (.product 1 0 0, (818107/8192)),
  (.product 1 2 0, (818107/8192)),
  (.product 2 0 2, (157787/16384)),
  (.product 2 2 3, (157787/16384)),
  (.product 4 0 0, (118841/65536)),
  (.product 4 0 1, (7539/65536)),
  (.product 4 1 1, (31595/16384)),
  (.product 4 2 0, (31595/16384)),
  (.product 5 0 0, (1678697/65536)),
  (.product 5 1 1, (107051/32768)),
  (.product 5 2 0, (1678697/65536)),
  (.supportLower 0 (441/256), (3661995/65536)),
  (.supportUpper 1, (145429/65536)),
  (.supportLower 2 (1/16), (990221/65536)),
  (.firstMoment 15, (396289/65536))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 3), (1, 2), (0, 1), (2, 0), (0, 0), (1, 2), (2, 1)]
private def packedChild (b : Block) (step : Fin 4 × Fin 4) : Block :=
  if step.1 = 0 then xChild b (step.2 == 1) else
    xyChild b step.1 (step.2 == 1 || step.2 == 2) (step.2 == 2 || step.2 == 3)
private def stage0 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -137438953472/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : QuarticBelow.checkedRoot shardRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : packedChild stage0 (1, 3) = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : packedChild stage1 (1, 2) = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨90194313216/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : packedChild stage2 (0, 1) = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨90194313216/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (2, 0) = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (0, 0) = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-42949672960/68719476736, -34359738368/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : packedChild stage5 (1, 2) = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-42949672960/68719476736, -34359738368/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : packedChild stage6 (2, 1) = stage7 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : subBox address = box := by
  simp only [subBox, QuarticBelow.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (QuarticBelow.checkedRoot shardRoot) (1, 3)) (1, 2)) (0, 1)) (2, 0)) (0, 0)) (1, 2)) (2, 1)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq] <;> rfl

theorem cert65 : StrictOnBlock .g4 (subBox [(1, 3), (1, 2), (0, 1), (2, 0), (0, 0), (1, 2), (2, 1)]) := by
  change StrictOnBlock .g4 (subBox address)
  rw [box_decoded]
  exact certificate

#print axioms cert65

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.DualReplacement
