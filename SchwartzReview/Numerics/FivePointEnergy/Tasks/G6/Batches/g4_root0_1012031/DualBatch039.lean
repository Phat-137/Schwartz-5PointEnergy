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

private def box : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-42949672960/68719476736, -34359738368/68719476736, -85899345920/68719476736, -77309411328/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(52550188091 / 68719476736 : ℚ), (105251165819 / 68719476736 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (165609670643 / 68719476736 : ℚ), (17965876269 / 34359738368 : ℚ), (16169288643 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1577491575 / 2147483648 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-4042322161 / 8589934592 : ℚ), (-8536580961 / 8589934592 : ℚ), (14085358585 / 68719476736 : ℚ), (0 / 1 : ℚ), (7635497415 / 17179869184 : ℚ), (-60634832415 / 68719476736 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-84888765381 / 137438953472 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-34561373824233446295 / 147573952589676412928 : ℚ), (-21 / 16 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-123460561647693177421 / 590295810358705651712 : ℚ), (-469303501405243334829 / 590295810358705651712 : ℚ), (-10506548912670559755 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (-8536580961 / 8589934592 : ℚ), (-173275797 / 536870912 : ℚ), (-30541989661 / 68719476736 : ℚ), (0 / 1 : ℚ), (-694465659275853477045 / 2361183241434822606848 : ℚ)]
private def hi : Fin 50 → ℚ := ![(113316060813 / 68719476736 : ℚ), (217611676333 / 68719476736 : ℚ), (37399696091 / 17179869184 : ℚ), (2717475721 / 1073741824 : ℚ), (76142688807 / 68719476736 : ℚ), (216902309393 / 68719476736 : ℚ), (181797557503 / 68719476736 : ℚ), (4 / 1 : ℚ), (65447120701 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (21 / 16 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (-1527099483 / 4294967296 : ℚ), (-3272356035 / 4294967296 : ℚ), (173275797 / 536870912 : ℚ), (30541989661 / 68719476736 : ℚ), (54975581389 / 68719476736 : ℚ), (-35995916385 / 68719476736 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-2408986568619355725 / 9223372036854775808 : ℚ), (0 / 1 : ℚ), (98765830732757181 / 1152921504606846976 : ℚ), (641381782881 / 1099511627776 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (6528259500227982979 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (-24986066046202149525 / 73786976294838206464 : ℚ), (-507015389878401915225 / 4722366482869645213696 : ℚ), (4042322161 / 8589934592 : ℚ), (0 / 1 : ℚ), (1984570350199985031 / 18446744073709551616 : ℚ), (0 / 1 : ℚ), (54975581389 / 68719476736 : ℚ), (60634832415 / 68719476736 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (633082059255/549755813888), 1),
  (.pair 0 true, (351333/65536)),
  (.tangent 1 (589545429047/274877906944), 1),
  (.pair 1 true, (1268635/32768)),
  (.tangent 2 (261797872637/274877906944), 1),
  (.pair 2 true, (44371/16384)),
  (.tangent 3 (17749861257/8589934592), (8243/16384)),
  (.tangent 3 (36069714587/17179869184), (8141/16384)),
  (.north 0 true, (290019/8192)),
  (.tangent 4 (76142688807/137438953472), (50221/65536)),
  (.tangent 4 (685284199263/1099511627776), (15315/65536)),
  (.tangent 5 (1518316165751/1099511627776), (95/16384)),
  (.tangent 5 (216902309393/137438953472), (16289/16384)),
  (.pair 4 true, (979429/65536)),
  (.tangent 6 (165609670643/68719476736), 1),
  (.north 1 true, (979429/65536)),
  (.tangent 7 (1123765560725/549755813888), 1),
  (.pair 5 true, (547507/16384)),
  (.tangent 8 (138593902659/274877906944), 1),
  (.north 2 false, (15389/65536)),
  (.tangent 9 (1649267441667/1099511627776), (2597/32768)),
  (.tangent 9 (916259689815/549755813888), (30171/32768)),
  (.north 3 true, (284643/16384)),
  (.product 0 0 0, (351333/32768)),
  (.product 0 2 0, (351333/32768)),
  (.product 1 0 0, (1268635/16384)),
  (.product 1 2 0, (1268635/16384)),
  (.product 2 0 1, (44371/8192)),
  (.product 2 2 0, (44371/8192)),
  (.product 4 0 0, (258081/32768)),
  (.product 4 0 1, (180337/8192)),
  (.product 4 1 0, (979429/32768)),
  (.product 4 2 0, (979429/32768)),
  (.product 5 0 0, (3727639/65536)),
  (.product 5 0 1, (5097/512)),
  (.product 5 1 0, (547507/8192)),
  (.product 5 2 0, (535965/32768)),
  (.product 5 2 1, (3308125/65536)),
  (.supportUpper 0, (334157/65536)),
  (.firstMoment 15, (24495/32768))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 3), (1, 2), (0, 0), (2, 0), (2, 3), (1, 1)]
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
private def stage3 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : packedChild stage2 (0, 0) = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (2, 0) = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (2, 3) = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-42949672960/68719476736, -34359738368/68719476736, -85899345920/68719476736, -77309411328/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : packedChild stage5 (1, 1) = stage6 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : subBox address = box := by
  simp only [subBox, QuarticBelow.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (QuarticBelow.checkedRoot shardRoot) (1, 3)) (1, 2)) (0, 0)) (2, 0)) (2, 3)) (1, 1)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq] <;> rfl

theorem cert39 : StrictOnBlock .g4 (subBox [(1, 3), (1, 2), (0, 0), (2, 0), (2, 3), (1, 1)]) := by
  change StrictOnBlock .g4 (subBox address)
  rw [box_decoded]
  exact certificate

#print axioms cert39

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.DualReplacement
