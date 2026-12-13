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

private def box : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨8589934592/68719476736, 17179869184/68719476736, 17179869184/68719476736, 25769803776/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(59145404893 / 34359738368 : ℚ), (131486208995 / 68719476736 : ℚ), (0 / 1 : ℚ), (39313398935 / 17179869184 : ℚ), (3770138961 / 17179869184 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (37181552627 / 68719476736 : ℚ), (4979672227 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (58367188275 / 68719476736 : ℚ), (0 / 1 : ℚ), (4953660567 / 34359738368 : ℚ), (-266354561 / 2147483648 : ℚ), (-9 / 8 : ℚ), (0 / 1 : ℚ), (1857283155 / 8589934592 : ℚ), (7635497415 / 17179869184 : ℚ), (-29380066141 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-5140040681642508477 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (108404395587871007625 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-16746404804585700293 / 73786976294838206464 : ℚ), (-19297738557 / 17179869184 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-8134998248222193821 / 147573952589676412928 : ℚ), (-401173161489 / 549755813888 : ℚ), (-3889307565707971189 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (-9 / 8 : ℚ), (-132379129 / 1073741824 : ℚ), (-30541989661 / 68719476736 : ℚ), (0 / 1 : ℚ), (-336497128622891821343 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(35484106293 / 17179869184 : ℚ), (96464575585 / 34359738368 : ℚ), (37399696091 / 17179869184 : ℚ), (2717475721 / 1073741824 : ℚ), (83885875713 / 68719476736 : ℚ), (160133821547 / 68719476736 : ℚ), (154383481983 / 68719476736 : ℚ), (273687959295 / 68719476736 : ℚ), (11601989579 / 17179869184 : ℚ), (183251937963 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (19297738557 / 17179869184 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (0 / 1 : ℚ), (-941362695 / 1073741824 : ℚ), (132379129 / 1073741824 : ℚ), (30541989661 / 68719476736 : ℚ), (44574795721 / 68719476736 : ℚ), (-22757748789 / 34359738368 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (75455054160644417 / 2305843009213693952 : ℚ), (589391331488575059177 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-112734162769761303363 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (6528259500227982979 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (-7187772424249933425 / 18446744073709551616 : ℚ), (0 / 1 : ℚ), (266354561 / 2147483648 : ℚ), (0 / 1 : ℚ), (1516170745985366867 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (44574795721 / 68719476736 : ℚ), (29380066141 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (484986046837/274877906944), 1),
  (.pair 0 true, (584665/32768)),
  (.tangent 1 (2410994054795/1099511627776), 1),
  (.pair 1 true, (2493451/65536)),
  (.tangent 2 (37399696091/137438953472), 1),
  (.pair 2 false, (33151/8192)),
  (.tangent 3 (39313398935/17179869184), 1),
  (.north 0 true, (1180169/32768)),
  (.tangent 4 (464671046097/549755813888), 1),
  (.pair 3 false, (112195/65536)),
  (.tangent 5 (800669107735/549755813888), (25321/65536)),
  (.tangent 5 (1761472037017/1099511627776), (40215/65536)),
  (.pair 4 true, (87977/8192)),
  (.tangent 6 2, 1),
  (.north 1 true, (465471/65536)),
  (.tangent 7 (251742910255/137438953472), (20143/65536)),
  (.tangent 7 (562612422177/274877906944), (45393/65536)),
  (.pair 5 true, (1781535/65536)),
  (.tangent 8 (14098292799/34359738368), 1),
  (.north 2 false, (252381/65536)),
  (.tangent 9 (2015771317593/1099511627776), 1),
  (.north 3 true, (1344851/65536)),
  (.product 0 0 0, (2338659/65536)),
  (.product 0 2 0, (2338659/65536)),
  (.product 1 0 0, (4986903/65536)),
  (.product 1 2 0, (4986903/65536)),
  (.product 2 0 2, (33151/4096)),
  (.product 2 2 3, (33151/4096)),
  (.product 3 0 3, (112195/32768)),
  (.product 3 1 3, (112195/32768)),
  (.product 3 2 3, (112195/32768)),
  (.product 4 0 0, (1407633/65536)),
  (.product 4 1 0, (1407633/65536)),
  (.product 4 2 0, (1407633/65536)),
  (.product 5 0 0, (3563071/65536)),
  (.product 5 1 0, (3563071/65536)),
  (.product 5 2 0, (1314113/65536)),
  (.product 5 2 1, (1124479/32768)),
  (.supportLower 0 (1369/1024), (1347939/65536)),
  (.supportLower 1 1, (73043/32768)),
  (.supportLower 2 (5/64), (228773/32768)),
  (.firstMoment 15, (135245/32768))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 2), (0, 0), (2, 0), (1, 2), (2, 3), (0, 1), (1, 2), (2, 1)]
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
private def stage4 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (1, 2) = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (2, 3) = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : packedChild stage5 (0, 1) = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : packedChild stage6 (1, 2) = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨8589934592/68719476736, 17179869184/68719476736, 17179869184/68719476736, 25769803776/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : packedChild stage7 (2, 1) = stage8 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : subBox address = box := by
  simp only [subBox, QuarticBelow.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (QuarticBelow.checkedRoot shardRoot) (1, 2)) (0, 0)) (2, 0)) (1, 2)) (2, 3)) (0, 1)) (1, 2)) (2, 1)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq] <;> rfl

theorem cert75 : StrictOnBlock .g4 (subBox [(1, 2), (0, 0), (2, 0), (1, 2), (2, 3), (0, 1), (1, 2), (2, 1)]) := by
  change StrictOnBlock .g4 (subBox address)
  rw [box_decoded]
  exact certificate

#print axioms cert75

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.DualReplacement
