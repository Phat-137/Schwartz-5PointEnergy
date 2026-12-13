module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.PowerIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
public import FivePointEnergy.Tasks.G6.Batches.g4_root0_1022031.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.G6.GeometryDual.Power
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g4_root0_1022031 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.QuarticShapeReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g4_root0_1022031.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨77309411328/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(0 / 1 : ℚ), (39197848689 / 17179869184 : ℚ), (0 / 1 : ℚ), (38388121487 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (16169288643 / 68719476736 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (60339052743 / 68719476736 : ℚ), (0 / 1 : ℚ), (4028383119 / 34359738368 : ℚ), (-54975581389 / 68719476736 : ℚ), (-54975581389 / 68719476736 : ℚ), (-1 / 1 : ℚ), (3272356035 / 8589934592 : ℚ), (0 / 1 : ℚ), (-60634832415 / 68719476736 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-20615843021 / 34359738368 : ℚ), (-4168709722852667442847 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (-7542381593 / 34359738368 : ℚ), (197450863389739354005 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-457331043901535737095 / 2361183241434822606848 : ℚ), (-75828388123 / 68719476736 : ℚ), (0 / 1 : ℚ), (-155492554925767912453 / 1180591620717411303424 : ℚ), (-3022314549058563169321 / 4722366482869645213696 : ℚ), (-2878394808629820903229 / 4722366482869645213696 : ℚ), (524707386970245140025 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (-3358127276725628456869 / 4722366482869645213696 : ℚ), (-11453246123 / 34359738368 : ℚ), (-54975581389 / 68719476736 : ℚ), (0 / 1 : ℚ), (-694465659275853477045 / 2361183241434822606848 : ℚ)]
private def hi : Fin 50 → ℚ := ![(132067775981 / 68719476736 : ℚ), (15433947519 / 4294967296 : ℚ), (93860748715 / 68719476736 : ℚ), (41902119961 / 17179869184 : ℚ), (129354309151 / 34359738368 : ℚ), (4 / 1 : ℚ), (45812984491 / 34359738368 : ℚ), (7 / 2 : ℚ), (45812984491 / 34359738368 : ℚ), (183251937963 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (75828388123 / 68719476736 : ℚ), (0 / 1 : ℚ), (7542381593 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-22906492245 / 68719476736 : ℚ), (54975581389 / 68719476736 : ℚ), (52357696561 / 68719476736 : ℚ), (-22906492245 / 68719476736 : ℚ), (-7635497415 / 17179869184 : ℚ), (61083979321 / 68719476736 : ℚ), (11453246123 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-92276126675262412155 / 2361183241434822606848 : ℚ), (4168709722852667442847 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (-92276126675262412155 / 2361183241434822606848 : ℚ), (-460718681242725159345 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (86384752738213813939 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (60634832415 / 68719476736 : ℚ), (54975581389 / 68719476736 : ℚ), (0 / 1 : ℚ), (20615843021 / 34359738368 : ℚ), (-24986066046202149525 / 147573952589676412928 : ℚ), (3198216454027316815081 / 4722366482869645213696 : ℚ), (1250038186672282325715 / 2361183241434822606848 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (660338879905/549755813888), 1),
  (.pair 0 true, (21647/16384)),
  (.tangent 1 (336120730899/137438953472), (1789/2048)),
  (.tangent 1 (694779403185/274877906944), (259/2048)),
  (.pair 1 true, (3517119/65536)),
  (.tangent 2 (844746738435/1099511627776), 1),
  (.pair 2 false, (248817/65536)),
  (.tangent 3 (322917965029/137438953472), 1),
  (.north 0 true, (758091/16384)),
  (.tangent 4 (388062927453/274877906944), (63043/65536)),
  (.tangent 4 (905480164057/549755813888), (2493/65536)),
  (.pair 3 true, (386407/65536)),
  (.tangent 5 (3/2), (7733/8192)),
  (.tangent 5 (7/4), (459/8192)),
  (.pair 4 true, (546183/65536)),
  (.tangent 6 (137438953473/137438953472), (4359/8192)),
  (.tangent 6 (595568798383/549755813888), (3833/8192)),
  (.north 1 false, (36133/32768)),
  (.tangent 7 (49/32), 1),
  (.pair 5 true, (143373/16384)),
  (.tangent 8 (355724350161/549755813888), 1),
  (.north 2 false, (296681/65536)),
  (.tangent 9 (1777543798233/1099511627776), (64835/65536)),
  (.tangent 9 (238227519351/137438953472), (701/65536)),
  (.north 3 true, (371351/32768)),
  (.product 0 0 1, (21647/8192)),
  (.product 0 2 1, (21647/8192)),
  (.product 1 0 0, (3517119/32768)),
  (.product 1 2 0, (6301891/65536)),
  (.product 1 2 1, (366173/32768)),
  (.product 2 0 3, (497633/65536)),
  (.product 2 2 2, (497633/65536)),
  (.product 3 0 0, (386407/32768)),
  (.product 3 1 0, (386407/32768)),
  (.product 3 2 1, (386407/32768)),
  (.product 4 0 1, (546183/32768)),
  (.product 4 1 0, (546183/32768)),
  (.product 4 2 1, (546183/32768)),
  (.product 5 0 0, (143373/8192)),
  (.product 5 1 1, (143373/8192)),
  (.product 5 2 0, (143373/8192)),
  (.supportLower 0 (81/64), (2943821/65536)),
  (.supportLower 2 (1/16), (965605/65536)),
  (.firstMoment 15, (91925/16384))]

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

private def address : List (Fin 7 × Bool) := [(3, false), (4, false), (1, true), (2, true), (5, false), (0, false), (3, true), (0, true)]
private def stage0 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 3 false = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 4 false = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 1 true = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 2 true = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 5 false = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 0 false = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 3 true = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨77309411328/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 0 true = stage8 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq] <;> rfl

theorem cert4 : StrictOnBlock .g4 (boxAt [(3, false), (4, false), (1, true), (2, true), (5, false), (0, false), (3, true), (0, true)]) := by
  change StrictOnBlock .g4 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert4

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1022031.DualReplacement
