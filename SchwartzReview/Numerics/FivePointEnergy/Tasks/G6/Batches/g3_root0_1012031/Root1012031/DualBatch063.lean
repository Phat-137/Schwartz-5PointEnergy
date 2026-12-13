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

private def box : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-42949672960/68719476736, -34359738368/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(31979002001 / 34359738368 : ℚ), (141789273989 / 68719476736 : ℚ), (0 / 1 : ℚ), (173918446143 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (76354974151 / 34359738368 : ℚ), (0 / 1 : ℚ), (7635497415 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (14283788545 / 17179869184 : ℚ), (0 / 1 : ℚ), (18239746335 / 68719476736 : ℚ), (-17965876271 / 34359738368 : ℚ), (-1 / 1 : ℚ), (7635497415 / 68719476736 : ℚ), (3272356035 / 8589934592 : ℚ), (3272356035 / 8589934592 : ℚ), (-26724240953 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-666013933701363483523 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (139269535991148224025 / 4722366482869645213696 : ℚ), (46741641647894619075 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (-336564164486960255691 / 1180591620717411303424 : ℚ), (-37071052013 / 34359738368 : ℚ), (0 / 1 : ℚ), (-12593965347 / 34359738368 : ℚ), (-940651898249488204031 / 2361183241434822606848 : ℚ), (-52357696561 / 68719476736 : ℚ), (-113429391010890230357 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-4244438269 / 17179869184 : ℚ), (-52357696561 / 68719476736 : ℚ), (0 / 1 : ℚ), (-306079309085065075219 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(104460532565 / 68719476736 : ℚ), (116466724259 / 34359738368 : ℚ), (154230907269 / 68719476736 : ℚ), (46953703715 / 17179869184 : ℚ), (72113358827 / 68719476736 : ℚ), (220620960607 / 68719476736 : ℚ), (21424307453 / 8589934592 : ℚ), (271060158237 / 68719476736 : ℚ), (45812984491 / 34359738368 : ℚ), (183251937963 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (37071052013 / 34359738368 : ℚ), (0 / 1 : ℚ), (12593965347 / 34359738368 : ℚ), (-27317059075 / 68719476736 : ℚ), (-12935430915 / 17179869184 : ℚ), (4244438269 / 17179869184 : ℚ), (52357696561 / 68719476736 : ℚ), (52357696561 / 68719476736 : ℚ), (-22906492245 / 68719476736 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-390191095498573295875 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (53454308477266664343 / 590295810358705651712 : ℚ), (1940954892493702227293 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-417808607973444672075 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (144241784783724099681 / 1180591620717411303424 : ℚ), (-89391143122527767625 / 590295810358705651712 : ℚ), (-42329335420025822025 / 147573952589676412928 : ℚ), (-174902462323415046675 / 4722366482869645213696 : ℚ), (17965876271 / 34359738368 : ℚ), (0 / 1 : ℚ), (48612596148737081087 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (52357696561 / 68719476736 : ℚ), (26724240953 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (168418536567/137438953472), 1),
  (.pair 0 true, (198345/65536)),
  (.tangent 1 (2724349256469/1099511627776), 1),
  (.pair 1 true, (555085/32768)),
  (.tangent 2 (462692721807/1099511627776), 1),
  (.pair 2 false, (62069/65536)),
  (.tangent 3 (173918446143/68719476736), 1),
  (.north 0 true, (998485/65536)),
  (.tangent 4 (72113358827/137438953472), 1),
  (.pair 3 false, (42759/65536)),
  (.tangent 5 (1544346724249/1099511627776), (37483/65536)),
  (.tangent 5 (220620960607/137438953472), (28053/65536)),
  (.pair 4 true, (170907/32768)),
  (.tangent 6 (76354974151/34359738368), 1),
  (.north 1 true, (281743/65536)),
  (.tangent 7 (1897421107659/1099511627776), (2955/8192)),
  (.tangent 7 (271060158237/137438953472), (5237/8192)),
  (.pair 5 true, (301599/32768)),
  (.tangent 8 (91625968981/137438953472), 1),
  (.north 2 false, (297/2048)),
  (.tangent 9 (1649267441667/1099511627776), (505/32768)),
  (.tangent 9 (916259689815/549755813888), (32263/32768)),
  (.north 3 true, (447649/65536)),
  (.product 0 0 1, (198345/32768)),
  (.product 0 2 0, (198345/32768)),
  (.product 1 0 0, (2220339/65536)),
  (.product 1 2 0, (2220339/65536)),
  (.product 2 0 2, (124137/65536)),
  (.product 2 2 3, (124137/65536)),
  (.product 3 0 2, (85517/65536)),
  (.product 3 1 3, (85517/65536)),
  (.product 3 2 3, (85517/65536)),
  (.product 4 0 0, (429909/65536)),
  (.product 4 0 1, (253719/65536)),
  (.product 4 1 0, (683629/65536)),
  (.product 4 2 0, (683629/65536)),
  (.product 5 0 0, (1206397/65536)),
  (.product 5 1 0, (154567/16384)),
  (.product 5 1 1, (18379/2048)),
  (.product 5 2 0, (1206397/65536)),
  (.supportLower 0 (441/256), (856855/65536)),
  (.supportLower 1 (5/4), (74977/65536)),
  (.supportLower 2 (1/8), (1150811/65536)),
  (.firstMoment 15, (96885/65536))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 3), (1, 2), (0, 1), (2, 0), (0, 0), (1, 2), (2, 2)]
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
private def stage7 : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-42949672960/68719476736, -34359738368/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : packedChild stage6 (2, 2) = stage7 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, PairReplay.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (SecondMomentReplay.checkedRoot shardRoot (13 / 8)) (1, 3)) (1, 2)) (0, 1)) (2, 0)) (0, 0)) (1, 2)) (2, 2)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq] <;> rfl

theorem cert63 : StrictOnBlock .g3 (boxAt [(1, 3), (1, 2), (0, 1), (2, 0), (0, 0), (1, 2), (2, 2)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert63

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.DualReplacement
