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

private def box : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(36320150087 / 34359738368 : ℚ), (141789273989 / 68719476736 : ℚ), (0 / 1 : ℚ), (173918446143 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (141603770243 / 68719476736 : ℚ), (0 / 1 : ℚ), (7635497415 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (14283788545 / 17179869184 : ℚ), (0 / 1 : ℚ), (18239746335 / 68719476736 : ℚ), (-30541989661 / 68719476736 : ℚ), (-41648167719 / 34359738368 : ℚ), (2082408385 / 68719476736 : ℚ), (3272356035 / 8589934592 : ℚ), (3272356035 / 8589934592 : ℚ), (-26724240953 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-1132223687303439237593 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (37982600708277018975 / 4722366482869645213696 : ℚ), (46741641647894619075 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (-336564164486960255691 / 1180591620717411303424 : ℚ), (-37071052013 / 34359738368 : ℚ), (0 / 1 : ℚ), (-12593965347 / 34359738368 : ℚ), (-1599108227039837255821 / 4722366482869645213696 : ℚ), (-2180602127753037514359 / 2361183241434822606848 : ℚ), (-16579295908885709245 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (-41648167719 / 34359738368 : ℚ), (-620384165 / 2147483648 : ℚ), (-52357696561 / 68719476736 : ℚ), (0 / 1 : ℚ), (-306079309085065075219 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(32556551769 / 17179869184 : ℚ), (116466724259 / 34359738368 : ℚ), (154230907269 / 68719476736 : ℚ), (46953703715 / 17179869184 : ℚ), (44422823429 / 34359738368 : ℚ), (105878897491 / 34359738368 : ℚ), (177143540031 / 68719476736 : ℚ), (271060158237 / 68719476736 : ℚ), (45812984491 / 34359738368 : ℚ), (183251937963 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (37071052013 / 34359738368 : ℚ), (0 / 1 : ℚ), (12593965347 / 34359738368 : ℚ), (-3272356035 / 17179869184 : ℚ), (-1527099483 / 2147483648 : ℚ), (620384165 / 2147483648 : ℚ), (52357696561 / 68719476736 : ℚ), (52357696561 / 68719476736 : ℚ), (-22906492245 / 68719476736 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-46741641647894619075 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (7813096675837530255 / 73786976294838206464 : ℚ), (1940954892493702227293 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-417808607973444672075 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (144241784783724099681 / 1180591620717411303424 : ℚ), (-10708314019800921225 / 147573952589676412928 : ℚ), (-4997213209240429905 / 18446744073709551616 : ℚ), (-47700671521925474325 / 4722366482869645213696 : ℚ), (30541989661 / 68719476736 : ℚ), (0 / 1 : ℚ), (7105412532556842295 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (52357696561 / 68719476736 : ℚ), (26724240953 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (376940061049/274877906944), 1),
  (.pair 0 true, (434187/65536)),
  (.tangent 1 (658301270485/274877906944), 1),
  (.pair 1 true, (839741/16384)),
  (.tangent 2 (462692721807/1099511627776), 1),
  (.pair 2 false, (222263/65536)),
  (.tangent 3 (173918446143/68719476736), 1),
  (.north 0 true, (1568295/32768)),
  (.tangent 4 (44422823429/68719476736), 1),
  (.pair 3 false, (21373/8192)),
  (.tangent 5 (741152282437/549755813888), (32001/32768)),
  (.tangent 5 (105878897491/68719476736), (767/32768)),
  (.pair 4 true, (101983/16384)),
  (.tangent 6 (141603770243/68719476736), 1),
  (.north 1 true, (16201/4096)),
  (.tangent 7 (1897421107659/1099511627776), 1),
  (.pair 5 true, (138175/8192)),
  (.tangent 8 (91625968981/137438953472), 1),
  (.north 2 false, (82063/32768)),
  (.tangent 9 (1649267441667/1099511627776), (815/4096)),
  (.tangent 9 (916259689815/549755813888), (3281/4096)),
  (.north 3 true, (226597/16384)),
  (.product 0 0 0, (156795/32768)),
  (.product 0 0 1, (554785/65536)),
  (.product 0 2 0, (434187/32768)),
  (.product 1 0 0, (6717929/65536)),
  (.product 1 2 0, (6717929/65536)),
  (.product 2 0 2, (222263/32768)),
  (.product 2 2 3, (222263/32768)),
  (.product 3 0 2, (341969/65536)),
  (.product 3 1 3, (341969/65536)),
  (.product 3 2 3, (341969/65536)),
  (.product 4 0 0, (815865/65536)),
  (.product 4 1 0, (815865/65536)),
  (.product 4 2 0, (815865/65536)),
  (.product 5 0 0, (2210801/65536)),
  (.product 5 1 0, (1825669/65536)),
  (.product 5 1 1, (96283/16384)),
  (.product 5 2 0, (2210801/65536)),
  (.supportLower 0 (441/256), (2910041/65536)),
  (.supportLower 1 (17/16), (278641/65536)),
  (.supportLower 2 (1/8), (683025/32768)),
  (.firstMoment 15, (120899/32768))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 2), (0, 1), (1, 3), (2, 0), (0, 0), (2, 2)]
private def packedChild (b : Block) (step : Fin 4 × Fin 4) : Block :=
  if step.1 = 0 then xChild b (step.2 == 1) else
    xyChild b step.1 (step.2 == 1 || step.2 == 2) (step.2 == 2 || step.2 == 3)
private def stage0 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -137438953472/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : QuarticBelow.checkedRoot shardRoot = stage0 := by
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
private def stage6 : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : packedChild stage5 (2, 2) = stage6 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : subBox address = box := by
  simp only [subBox, QuarticBelow.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (QuarticBelow.checkedRoot shardRoot) (1, 2)) (0, 1)) (1, 3)) (2, 0)) (0, 0)) (2, 2)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq] <;> rfl

theorem cert35 : StrictOnBlock .g4 (subBox [(1, 2), (0, 1), (1, 3), (2, 0), (0, 0), (2, 2)]) := by
  change StrictOnBlock .g4 (subBox address)
  rw [box_decoded]
  exact certificate

#print axioms cert35

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.DualReplacement
