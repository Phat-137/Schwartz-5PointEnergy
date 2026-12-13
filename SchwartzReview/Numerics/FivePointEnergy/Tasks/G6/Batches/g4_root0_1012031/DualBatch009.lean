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

private def box : Block := ![⟨90194313216/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(45457621379 / 68719476736 : ℚ), (50138674013 / 34359738368 : ℚ), (0 / 1 : ℚ), (173918446143 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (76354974151 / 34359738368 : ℚ), (9162596897 / 34359738368 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (12387201815 / 17179869184 : ℚ), (0 / 1 : ℚ), (18239746335 / 68719476736 : ℚ), (-40226035163 / 68719476736 : ℚ), (-9544371769 / 8589934592 : ℚ), (7635497415 / 68719476736 : ℚ), (0 / 1 : ℚ), (22906492245 / 34359738368 : ℚ), (-20615843021 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-3299724041435111124863 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (139269535991148224025 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-319215760114511814649 / 1180591620717411303424 : ℚ), (-82029561901 / 68719476736 : ℚ), (0 / 1 : ℚ), (-15484002269 / 34359738368 : ℚ), (-1842874725056939657033 / 4722366482869645213696 : ℚ), (-9544371769 / 8589934592 : ℚ), (-510015580155694119125 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-9544371769 / 8589934592 : ℚ), (-24739011625 / 68719476736 : ℚ), (-45812984491 / 68719476736 : ℚ), (0 / 1 : ℚ), (-236118324152644857583 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(31125302339 / 17179869184 : ℚ), (61083979321 / 17179869184 : ℚ), (19760536229 / 8589934592 : ℚ), (49843740637 / 17179869184 : ℚ), (84295891465 / 68719476736 : ℚ), (29297962277 / 8589934592 : ℚ), (93458488361 / 34359738368 : ℚ), (4 / 1 : ℚ), (152709948303 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (82029561901 / 68719476736 : ℚ), (0 / 1 : ℚ), (15484002269 / 34359738368 : ℚ), (-1527099483 / 4294967296 : ℚ), (-43980465111 / 68719476736 : ℚ), (24739011625 / 68719476736 : ℚ), (45812984491 / 68719476736 : ℚ), (1 / 1 : ℚ), (954437177 / 8589934592 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-18916489487503161645 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (383058912134317377125 / 2361183241434822606848 : ℚ), (3758019047174037477391 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (14778507414285954613 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (177342088955947453087 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-1007438182996614564195 / 2361183241434822606848 : ℚ), (23611832417135182625 / 590295810358705651712 : ℚ), (40226035163 / 68719476736 : ℚ), (0 / 1 : ℚ), (283341988980883179875 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (20615843021 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (1122539881949/1099511627776), 1),
  (.pair 0 true, (139481/32768)),
  (.tangent 1 (272583980681/137438953472), 1),
  (.pair 1 true, (2045085/65536)),
  (.tangent 2 (138323753603/137438953472), (12045/16384)),
  (.tangent 2 (19760536229/17179869184), (4339/16384)),
  (.pair 2 true, (151055/32768)),
  (.tangent 3 (173918446143/68719476736), 1),
  (.north 0 true, (1433835/65536)),
  (.tangent 4 (84295891465/549755813888), 1),
  (.pair 3 true, (945/65536)),
  (.tangent 5 (205085735939/137438953472), (15865/16384)),
  (.tangent 5 (29297962277/17179869184), (519/16384)),
  (.pair 4 true, (442295/32768)),
  (.tangent 6 (76354974151/34359738368), 1),
  (.north 1 true, (405419/32768)),
  (.tangent 7 (458129844901/274877906944), (36337/65536)),
  (.tangent 7 (1044536046377/549755813888), (29199/65536)),
  (.pair 5 true, (1474015/65536)),
  (.tangent 8 (1563749870613/1099511627776), (28753/32768)),
  (.tangent 8 (207685529691/137438953472), (4015/32768)),
  (.north 2 true, (772555/65536)),
  (.tangent 9 (183251937963/137438953472), 1),
  (.north 3 true, (310689/32768)),
  (.product 0 0 0, (557925/65536)),
  (.product 0 2 0, (557925/65536)),
  (.product 1 0 0, (2045085/32768)),
  (.product 1 2 0, (2045085/32768)),
  (.product 2 0 1, (604219/65536)),
  (.product 2 2 0, (604219/65536)),
  (.product 3 0 0, (945/32768)),
  (.product 3 1 1, (945/32768)),
  (.product 3 2 0, (945/32768)),
  (.product 4 0 0, (401231/65536)),
  (.product 4 0 1, (683975/32768)),
  (.product 4 1 0, (442295/16384)),
  (.product 4 2 0, (442295/16384)),
  (.product 5 0 0, (2948029/65536)),
  (.product 5 1 0, (736705/16384)),
  (.product 5 1 1, (605/32768)),
  (.product 5 2 0, (338777/8192)),
  (.product 5 2 1, (237813/65536)),
  (.supportUpper 0, (351019/65536)),
  (.supportUpper 1, (2231/65536))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 3), (1, 2), (0, 1), (2, 3)]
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
private def stage4 : Block := ![⟨90194313216/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (2, 3) = stage4 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : subBox address = box := by
  simp only [subBox, QuarticBelow.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (QuarticBelow.checkedRoot shardRoot) (1, 3)) (1, 2)) (0, 1)) (2, 3)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq] <;> rfl

theorem cert9 : StrictOnBlock .g4 (subBox [(1, 3), (1, 2), (0, 1), (2, 3)]) := by
  change StrictOnBlock .g4 (subBox address)
  rw [box_decoded]
  exact certificate

#print axioms cert9

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.DualReplacement
