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

private def box : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-42949672960/68719476736, -34359738368/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨8589934592/68719476736, 17179869184/68719476736, 17179869184/68719476736, 25769803776/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(43118103049 / 68719476736 : ℚ), (8004713525 / 4294967296 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (76354974151 / 34359738368 : ℚ), (37181552627 / 68719476736 : ℚ), (4979672227 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1577491575 / 2147483648 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-17965876271 / 34359738368 : ℚ), (-1 / 1 : ℚ), (7635497415 / 68719476736 : ℚ), (1857283155 / 8589934592 : ℚ), (7635497415 / 17179869184 : ℚ), (-29380066141 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-377283401691 / 549755813888 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (2929848529401919125 / 18446744073709551616 : ℚ), (0 / 1 : ℚ), (-16746404804585700293 / 73786976294838206464 : ℚ), (-21 / 16 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-548713607319687234131 / 2361183241434822606848 : ℚ), (-44574795721 / 68719476736 : ℚ), (-124701877074611549929 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-4244438269 / 17179869184 : ℚ), (-30541989661 / 68719476736 : ℚ), (0 / 1 : ℚ), (-336497128622891821343 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(53159290327 / 34359738368 : ℚ), (217611676333 / 68719476736 : ℚ), (37399696091 / 17179869184 : ℚ), (2717475721 / 1073741824 : ℚ), (17379743225 / 17179869184 : ℚ), (220620960607 / 68719476736 : ℚ), (21424307453 / 8589934592 : ℚ), (273687959295 / 68719476736 : ℚ), (11601989579 / 17179869184 : ℚ), (183251937963 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (21 / 16 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (-27317059075 / 68719476736 : ℚ), (-12935430915 / 17179869184 : ℚ), (4244438269 / 17179869184 : ℚ), (30541989661 / 68719476736 : ℚ), (44574795721 / 68719476736 : ℚ), (-22757748789 / 34359738368 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-43092430544589793125 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (2419296167667841637 / 36893488147419103232 : ℚ), (641381782881 / 1099511627776 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (6528259500227982979 / 73786976294838206464 : ℚ), (-50735513664137381625 / 590295810358705651712 : ℚ), (-98768449313393584725 / 295147905179352825856 : ℚ), (-173766732049628880435 / 2361183241434822606848 : ℚ), (17965876271 / 34359738368 : ℚ), (0 / 1 : ℚ), (48612596148737081087 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (44574795721 / 68719476736 : ℚ), (29380066141 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (1258693947229/1099511627776), 1),
  (.pair 0 true, (165363/65536)),
  (.tangent 1 (1293212110999/549755813888), 1),
  (.pair 1 true, (995637/65536)),
  (.tangent 2 (186998480455/274877906944), 1),
  (.pair 2 false, (1303/65536)),
  (.tangent 3 (37209698733/17179869184), (7145/65536)),
  (.tangent 3 (18889845403/8589934592), (58391/65536)),
  (.north 0 true, (427689/32768)),
  (.tangent 4 (86898716125/137438953472), (5773/32768)),
  (.tangent 4 (191177175475/274877906944), (26995/32768)),
  (.pair 3 false, (99/65536)),
  (.tangent 5 (1544346724249/1099511627776), (49273/65536)),
  (.tangent 5 (220620960607/137438953472), (16263/65536)),
  (.pair 4 true, (325045/65536)),
  (.tangent 6 (76354974151/34359738368), 1),
  (.north 1 true, (324993/65536)),
  (.tangent 7 (562612422177/274877906944), 1),
  (.pair 5 true, (91419/8192)),
  (.tangent 8 (14098292799/34359738368), 1),
  (.north 2 false, (59193/65536)),
  (.tangent 9 (916259689815/549755813888), (13363/16384)),
  (.tangent 9 (2015771317593/1099511627776), (3021/16384)),
  (.north 3 true, (474987/65536)),
  (.product 0 0 1, (330727/65536)),
  (.product 0 2 0, (330727/65536)),
  (.product 1 0 0, (1991273/65536)),
  (.product 1 2 0, (1991273/65536)),
  (.product 2 0 2, (1303/32768)),
  (.product 2 2 3, (1303/32768)),
  (.product 3 0 2, (197/65536)),
  (.product 3 1 3, (197/65536)),
  (.product 3 2 3, (197/65536)),
  (.product 4 0 0, (54263/8192)),
  (.product 4 0 1, (107993/32768)),
  (.product 4 1 0, (325045/32768)),
  (.product 4 2 0, (325045/32768)),
  (.product 5 0 0, (1462703/65536)),
  (.product 5 1 0, (1462703/65536)),
  (.product 5 2 0, (277075/65536)),
  (.product 5 2 1, (296407/16384)),
  (.supportLower 0 1, (304867/65536)),
  (.supportLower 1 (5/4), (147/65536)),
  (.supportLower 2 (5/64), (179/32768)),
  (.firstMoment 15, (46147/32768))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 3), (1, 2), (0, 0), (2, 0), (2, 3), (1, 2), (2, 1)]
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
private def stage7 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-42949672960/68719476736, -34359738368/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨8589934592/68719476736, 17179869184/68719476736, 17179869184/68719476736, 25769803776/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : packedChild stage6 (2, 1) = stage7 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, PairReplay.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (SecondMomentReplay.checkedRoot shardRoot (13 / 8)) (1, 3)) (1, 2)) (0, 0)) (2, 0)) (2, 3)) (1, 2)) (2, 1)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq] <;> rfl

theorem cert56 : StrictOnBlock .g3 (boxAt [(1, 3), (1, 2), (0, 0), (2, 0), (2, 3), (1, 2), (2, 1)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert56

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.DualReplacement
