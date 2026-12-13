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

private def box : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-25769803776/68719476736, -17179869184/68719476736, -85899345920/68719476736, -77309411328/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(24090476005 / 17179869184 : ℚ), (92989664011 / 68719476736 : ℚ), (0 / 1 : ℚ), (173918446143 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (156809544229 / 68719476736 : ℚ), (17965876269 / 34359738368 : ℚ), (16169288643 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (14283788545 / 17179869184 : ℚ), (0 / 1 : ℚ), (18239746335 / 68719476736 : ℚ), (-5354764421 / 17179869184 : ℚ), (-73792726697 / 68719476736 : ℚ), (4842647689 / 34359738368 : ℚ), (0 / 1 : ℚ), (7635497415 / 17179869184 : ℚ), (-60634832415 / 68719476736 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-198506750368252829473 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (88328665437133969815 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-763632978255662323005 / 2361183241434822606848 : ℚ), (-37071052013 / 34359738368 : ℚ), (0 / 1 : ℚ), (-12593965347 / 34359738368 : ℚ), (-163545159583272651281 / 1180591620717411303424 : ℚ), (-4056798052447156642133 / 4722366482869645213696 : ℚ), (-67740508671919830375 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (-73792726697 / 68719476736 : ℚ), (-1117188025 / 4294967296 : ℚ), (-30541989661 / 68719476736 : ℚ), (0 / 1 : ℚ), (-694465659275853477045 / 2361183241434822606848 : ℚ)]
private def hi : Fin 50 → ℚ := ![(32194182053 / 17179869184 : ℚ), (184234740257 / 68719476736 : ℚ), (154230907269 / 68719476736 : ℚ), (46953703715 / 17179869184 : ℚ), (38223992609 / 34359738368 : ℚ), (48048435277 / 17179869184 : ℚ), (5412155321 / 2147483648 : ℚ), (4 / 1 : ℚ), (65447120701 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (37071052013 / 34359738368 : ℚ), (0 / 1 : ℚ), (12593965347 / 34359738368 : ℚ), (-3272356035 / 17179869184 : ℚ), (-28600013439 / 34359738368 : ℚ), (1117188025 / 4294967296 : ℚ), (30541989661 / 68719476736 : ℚ), (54975581389 / 68719476736 : ℚ), (-35995916385 / 68719476736 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-46741641647894619075 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (14069827272933369675 / 147573952589676412928 : ℚ), (1132223687303439237593 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-656556383958270198975 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (144241784783724099681 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-218375328682449760185 / 590295810358705651712 : ℚ), (-174315541295257484265 / 2361183241434822606848 : ℚ), (5354764421 / 17179869184 : ℚ), (0 / 1 : ℚ), (12795429415993277075 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (54975581389 / 68719476736 : ℚ), (60634832415 / 68719476736 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (25103439261/17179869184), (8723/32768)),
  (.tangent 0 (25609920889/17179869184), (24045/32768)),
  (.pair 0 true, (385769/65536)),
  (.tangent 1 (1063275078949/549755813888), (35665/65536)),
  (.tangent 1 (69306101067/34359738368), (29871/65536)),
  (.pair 1 true, (179565/16384)),
  (.tangent 2 (771154536345/1099511627776), (55/65536)),
  (.tangent 2 (462692721807/549755813888), (65481/65536)),
  (.pair 2 true, (92659/65536)),
  (.tangent 3 (173918446143/68719476736), 1),
  (.north 0 true, (184715/16384)),
  (.tangent 4 (267567948263/549755813888), 1),
  (.tangent 5 (336339046939/274877906944), (6239/32768)),
  (.tangent 5 (48048435277/34359738368), (26529/32768)),
  (.pair 4 true, (160369/32768)),
  (.tangent 6 (156809544229/68719476736), 1),
  (.north 1 true, (109173/32768)),
  (.tangent 7 (1123765560725/549755813888), 1),
  (.pair 5 true, (387469/32768)),
  (.tangent 8 (138593902659/274877906944), 1),
  (.north 2 true, (3409/65536)),
  (.tangent 9 (1649267441667/1099511627776), (26397/65536)),
  (.tangent 9 (916259689815/549755813888), (39139/65536)),
  (.north 3 true, (228883/32768)),
  (.product 0 0 0, (771537/65536)),
  (.product 0 2 0, (771537/65536)),
  (.product 1 0 1, (179565/8192)),
  (.product 1 2 0, (179565/8192)),
  (.product 2 0 1, (185317/65536)),
  (.product 2 2 0, (185317/65536)),
  (.product 4 0 0, (160369/16384)),
  (.product 4 1 0, (160369/16384)),
  (.product 4 2 0, (160369/16384)),
  (.product 5 0 0, (1549875/65536)),
  (.product 5 1 0, (1549875/65536)),
  (.product 5 2 0, (678547/65536)),
  (.product 5 2 1, (871329/65536)),
  (.supportLower 0 (441/256), (13119/2048)),
  (.firstMoment 15, (46573/65536))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 2), (0, 1), (1, 3), (2, 0), (0, 0), (2, 3), (1, 1)]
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
private def stage7 : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-25769803776/68719476736, -17179869184/68719476736, -85899345920/68719476736, -77309411328/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : packedChild stage6 (1, 1) = stage7 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, PairReplay.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (SecondMomentReplay.checkedRoot shardRoot (13 / 8)) (1, 2)) (0, 1)) (1, 3)) (2, 0)) (0, 0)) (2, 3)) (1, 1)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq] <;> rfl

theorem cert53 : StrictOnBlock .g3 (boxAt [(1, 2), (0, 1), (1, 3), (2, 0), (0, 0), (2, 3), (1, 1)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert53

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.DualReplacement
