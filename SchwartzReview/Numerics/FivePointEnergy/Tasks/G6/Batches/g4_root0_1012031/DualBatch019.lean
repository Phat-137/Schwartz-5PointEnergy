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

private def box : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(57266230611 / 68719476736 : ℚ), (9593476863 / 4294967296 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (141603770243 / 68719476736 : ℚ), (11584892629 / 17179869184 : ℚ), (105722271901 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1577491575 / 2147483648 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-30541989661 / 68719476736 : ℚ), (-41648167719 / 34359738368 : ℚ), (2082408385 / 68719476736 : ℚ), (16659267087 / 68719476736 : ℚ), (56871291091 / 68719476736 : ℚ), (-7929170393 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-641381782881 / 1099511627776 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (26279853475417292025 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (-4519564269476294689 / 73786976294838206464 : ℚ), (-21 / 16 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-578987461523375796491 / 2361183241434822606848 : ℚ), (-2775311798984914761369 / 2361183241434822606848 : ℚ), (-4919131753404026845 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (-41648167719 / 34359738368 : ℚ), (-620384165 / 2147483648 : ℚ), (-18957097031 / 34359738368 : ℚ), (0 / 1 : ℚ), (-954437177 / 8589934592 : ℚ)]
private def hi : Fin 50 → ℚ := ![(128747100093 / 68719476736 : ℚ), (119210161939 / 34359738368 : ℚ), (37399696091 / 17179869184 : ℚ), (2717475721 / 1073741824 : ℚ), (54620572745 / 68719476736 : ℚ), (105878897491 / 34359738368 : ℚ), (177143540031 / 68719476736 : ℚ), (272332741139 / 68719476736 : ℚ), (152709948303 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (21 / 16 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (-3272356035 / 17179869184 : ℚ), (-1527099483 / 2147483648 : ℚ), (620384165 / 2147483648 : ℚ), (18957097031 / 34359738368 : ℚ), (66637068351 / 68719476736 : ℚ), (954437177 / 8589934592 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-5162114075612905125 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (353614056264724045 / 4611686018427387904 : ℚ), (398099037651 / 549755813888 : ℚ), (0 / 1 : ℚ), (544021625066497921 / 18446744073709551616 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (6528259500227982979 / 73786976294838206464 : ℚ), (-54515053190821320045 / 1180591620717411303424 : ℚ), (-86848119222608605953 / 147573952589676412928 : ℚ), (592117711098102205 / 18446744073709551616 : ℚ), (30541989661 / 68719476736 : ℚ), (0 / 1 : ℚ), (7105412532556842295 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (66637068351 / 68719476736 : ℚ), (7929170393 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (11625833169/8589934592), 1),
  (.pair 0 true, (324947/32768)),
  (.tangent 1 (1355352079569/549755813888), 1),
  (.pair 1 true, (3928139/65536)),
  (.tangent 2 (37399696091/68719476736), (17367/65536)),
  (.tangent 2 (186998480455/274877906944), (48169/65536)),
  (.pair 2 true, (71861/65536)),
  (.tangent 3 2, 1),
  (.north 0 true, (1068895/65536)),
  (.tangent 5 (952910077419/549755813888), (26923/32768)),
  (.tangent 5 (529394487455/274877906944), (5845/32768)),
  (.pair 4 true, (1455691/65536)),
  (.tangent 6 (141603770243/68719476736), 1),
  (.north 1 true, (1455691/65536)),
  (.tangent 7 (1048696075997/549755813888), 1),
  (.pair 5 true, (909807/32768)),
  (.tangent 8 (1010235042615/549755813888), (11667/65536)),
  (.tangent 8 (64608055051/34359738368), (53869/65536)),
  (.north 2 true, (1722135/65536)),
  (.tangent 9 (549755813889/549755813888), (8605/32768)),
  (.tangent 9 (1282763565741/1099511627776), (24163/32768)),
  (.north 3 true, (375799/65536)),
  (.product 0 0 1, (324947/16384)),
  (.product 0 2 0, (324947/16384)),
  (.product 1 0 0, (7856277/65536)),
  (.product 1 2 0, (7856277/65536)),
  (.product 2 0 0, (71861/32768)),
  (.product 2 2 0, (71861/32768)),
  (.product 4 0 0, (426493/16384)),
  (.product 4 0 1, (1205411/65536)),
  (.product 4 1 0, (2911383/65536)),
  (.product 4 2 0, (2911383/65536)),
  (.product 5 0 0, (3639229/65536)),
  (.product 5 1 1, (3639229/65536)),
  (.product 5 2 0, (3639229/65536)),
  (.supportLower 0 1, (382307/16384)),
  (.supportLower 2 (5/8), (15485/256))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 2), (0, 0), (2, 3), (1, 3), (2, 2)]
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
private def stage5 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (2, 2) = stage5 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : subBox address = box := by
  simp only [subBox, QuarticBelow.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (QuarticBelow.checkedRoot shardRoot) (1, 2)) (0, 0)) (2, 3)) (1, 3)) (2, 2)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq] <;> rfl

theorem cert19 : StrictOnBlock .g4 (subBox [(1, 2), (0, 0), (2, 3), (1, 3), (2, 2)]) := by
  change StrictOnBlock .g4 (subBox address)
  rw [box_decoded]
  exact certificate

#print axioms cert19

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.DualReplacement
