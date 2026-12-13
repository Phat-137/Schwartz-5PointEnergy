module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.PowerIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
public import FivePointEnergy.Tasks.G6.Batches.g4_root0_1133131.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.G6.GeometryDual.Power
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g4_root0_1133131 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.QuarticShapeReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g4_root0_1133131.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(26817356775 / 17179869184 : ℚ), (0 / 1 : ℚ), (26945058473 / 34359738368 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (167477503741 / 68719476736 : ℚ), (16361780175 / 17179869184 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (26817356775 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-1 / 1 : ℚ), (-63433363141 / 68719476736 : ℚ), (5286113595 / 17179869184 : ℚ), (-17997958193 / 34359738368 : ℚ), (-26178848281 / 68719476736 : ℚ), (3272356035 / 4294967296 : ℚ), (-20615843021 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-7542381593 / 34359738368 : ℚ), (-317166815705 / 274877906944 : ℚ), (0 / 1 : ℚ), (-135747468586466741449 / 1180591620717411303424 : ℚ), (-130894241405 / 274877906944 : ℚ), (0 / 1 : ℚ), (-155492554925767912453 / 1180591620717411303424 : ℚ), (-3487286018136038182849 / 4722366482869645213696 : ℚ), (-45812984491 / 68719476736 : ℚ), (-17177920409490941161 / 295147905179352825856 : ℚ), (-1439197404342398242309 / 4722366482869645213696 : ℚ), (-1 / 1 : ℚ), (-19676527014438391717 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (17298045724293795825 / 73786976294838206464 : ℚ), (-18739549535990303249 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(262959081711 / 68719476736 : ℚ), (32963001037 / 34359738368 : ℚ), (17294147693 / 8589934592 : ℚ), (41902119961 / 17179869184 : ℚ), (52357696561 / 17179869184 : ℚ), (54975581389 / 17179869184 : ℚ), (152709948303 / 68719476736 : ℚ), (135141123529 / 34359738368 : ℚ), (30805282675 / 17179869184 : ℚ), (35400942561 / 17179869184 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (5 / 4 : ℚ), (0 / 1 : ℚ), (7542381593 / 34359738368 : ℚ), (54975581389 / 68719476736 : ℚ), (0 / 1 : ℚ), (954437177 / 8589934592 : ℚ), (-22906492245 / 34359738368 : ℚ), (45812984491 / 68719476736 : ℚ), (-3554455693 / 34359738368 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (1041204193 / 34359738368 : ℚ), (274877906945 / 274877906944 : ℚ), (0 / 1 : ℚ), (7198729395479682961 / 295147905179352825856 : ℚ), (-614291574997935709875 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (7853159339837619449 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (17997958193 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (20615843021 / 34359738368 : ℚ), (1660612389621816610621 / 4722366482869645213696 : ℚ), (45812984491 / 68719476736 : ℚ), (371043080805408821053 / 1180591620717411303424 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (1013845071411/549755813888), 1),
  (.pair 0 true, (1288515/65536)),
  (.tangent 1 (32963001037/137438953472), 1),
  (.pair 1 false, (352033/65536)),
  (.tangent 2 (1064593920053/549755813888), 1),
  (.pair 2 true, (386995/16384)),
  (.tangent 3 (587467721853/274877906944), (55109/65536)),
  (.tangent 3 (297505051723/137438953472), (10427/65536)),
  (.north 0 true, (138703/4096)),
  (.tangent 4 (52357696561/34359738368), 1),
  (.pair 3 true, (571889/65536)),
  (.tangent 5 (54975581389/68719476736), (10561/16384)),
  (.tangent 5 (274877906945/274877906944), (5823/16384)),
  (.pair 4 false, (87983/32768)),
  (.tangent 6 (152709948303/137438953472), 1),
  (.north 1 true, (493/8192)),
  (.tangent 7 (1442624773245/549755813888), 1),
  (.pair 5 true, (4381211/65536)),
  (.tangent 8 (23583531425/17179869184), 1),
  (.north 2 true, (322471/65536)),
  (.tangent 9 (12286209477/8589934592), 1),
  (.north 3 true, (411401/65536)),
  (.product 0 0 0, (1352737/65536)),
  (.product 0 2 0, (2577029/65536)),
  (.product 1 0 2, (352033/32768)),
  (.product 1 2 3, (352033/32768)),
  (.product 2 0 1, (3095959/65536)),
  (.product 2 2 0, (3095959/65536)),
  (.product 3 0 0, (571889/32768)),
  (.product 3 1 0, (571889/32768)),
  (.product 3 2 0, (239617/65536)),
  (.product 3 2 1, (904161/65536)),
  (.product 4 1 3, (87983/16384)),
  (.product 4 2 2, (87983/16384)),
  (.product 5 0 1, (6566939/65536)),
  (.product 5 1 0, (4381211/32768)),
  (.product 5 2 0, (1747327/65536)),
  (.product 5 2 1, (3507547/32768)),
  (.supportLower 0 1, (163605/16384)),
  (.supportLower 2 (5/16), (1078101/65536)),
  (.supportLower 3 (1/4), (3206815/65536)),
  (.firstMoment (4428648200974142827441/295147905179352825856), (177825/32768))]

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

private def address : List (Fin 7 × Bool) := [(1, false), (4, false), (3, false), (0, false), (5, true), (6, true), (4, true), (5, true), (3, true)]
private def stage0 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 1 false = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 4 false = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 3 false = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 0 false = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 5 true = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 6 true = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 4 true = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 5 true = stage8 := by
  exact blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage9_eq : child stage8 3 true = stage9 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq] <;> rfl

theorem cert13 : StrictOnBlock .g4 (boxAt [(1, false), (4, false), (3, false), (0, false), (5, true), (6, true), (4, true), (5, true), (3, true)]) := by
  change StrictOnBlock .g4 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert13

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1133131.DualReplacement
