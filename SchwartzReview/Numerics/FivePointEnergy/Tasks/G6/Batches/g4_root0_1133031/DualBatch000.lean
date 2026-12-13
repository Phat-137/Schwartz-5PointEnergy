module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.PowerIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
public import FivePointEnergy.Tasks.G6.Batches.g4_root0_1133031.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.G6.GeometryDual.Power
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g4_root0_1133031 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.QuarticShapeReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g4_root0_1133031.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨85899345920/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(5286113595 / 4294967296 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (167608479843 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1527099483 / 1073741824 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (26430567975 / 34359738368 : ℚ), (0 / 1 : ℚ), (15084763185 / 68719476736 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-1 / 1 : ℚ), (-5 / 4 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-54975581389 / 68719476736 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-3303820997 / 8589934592 : ℚ), (-201130175815 / 137438953472 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-2211449670060282381407 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-3303820997 / 8589934592 : ℚ), (-274877906945 / 274877906944 : ℚ), (-30541989661 / 68719476736 : ℚ), (-620384165 / 2147483648 : ℚ), (-3022314549058563169321 / 4722366482869645213696 : ℚ), (-54975581389 / 68719476736 : ℚ), (-954437177 / 8589934592 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-620384165 / 2147483648 : ℚ)]
private def hi : Fin 50 → ℚ := ![(63433363141 / 17179869184 : ℚ), (77529666065 / 68719476736 : ℚ), (127382444683 / 68719476736 : ℚ), (190300089423 / 68719476736 : ℚ), (70925287101 / 34359738368 : ℚ), (4 / 1 : ℚ), (152709948303 / 68719476736 : ℚ), (8080901431 / 2147483648 : ℚ), (177143540031 / 68719476736 : ℚ), (45812984491 / 34359738368 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (40226035163 / 34359738368 : ℚ), (0 / 1 : ℚ), (3303820997 / 8589934592 : ℚ), (54975581389 / 68719476736 : ℚ), (0 / 1 : ℚ), (954437177 / 8589934592 : ℚ), (-1527099483 / 2147483648 : ℚ), (30541989661 / 68719476736 : ℚ), (620384165 / 2147483648 : ℚ), (0 / 1 : ℚ), (54975581389 / 68719476736 : ℚ), (-22906492245 / 68719476736 : ℚ), (2211449670060282381407 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (3153289585690005469 / 73786976294838206464 : ℚ), (-40362106690018856925 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (2049638230533312505 / 18446744073709551616 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-345539010914864000325 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (592117711098102205 / 18446744073709551616 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (274877906945 / 274877906944 : ℚ), (1679063638390302019129 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (126866726281/68719476736), 1),
  (.pair 0 true, (1023229/65536)),
  (.tangent 1 (232588998195/1099511627776), 1),
  (.pair 1 false, (155939/16384)),
  (.tangent 2 (891677112781/549755813888), 1),
  (.pair 2 true, (492307/65536)),
  (.tangent 3 (167608479843/68719476736), 1),
  (.north 0 true, (1839385/65536)),
  (.tangent 4 (212775861303/137438953472), 1),
  (.pair 3 true, (346459/65536)),
  (.tangent 5 (5/4), (22725/32768)),
  (.tangent 5 (3/2), (10043/32768)),
  (.tangent 6 (152709948303/137438953472), (23731/32768)),
  (.tangent 6 (1374389534727/1099511627776), (9037/32768)),
  (.north 1 false, (224611/65536)),
  (.tangent 7 (63947290851/34359738368), (3137/4096)),
  (.tangent 7 (17243498329/8589934592), (959/4096)),
  (.pair 5 true, (1164477/65536)),
  (.tangent 8 (1139216214335/549755813888), (59503/65536)),
  (.tangent 8 (2318137015229/1099511627776), (6033/65536)),
  (.north 2 true, (858915/32768)),
  (.tangent 9 (45812984491/68719476736), 1),
  (.north 3 false, (274283/32768)),
  (.product 0 0 0, (1125991/65536)),
  (.product 0 2 0, (1023229/32768)),
  (.product 1 0 3, (1247513/65536)),
  (.product 1 2 3, (1247513/65536)),
  (.product 2 0 1, (984613/65536)),
  (.product 2 2 0, (984613/65536)),
  (.product 3 0 0, (346459/32768)),
  (.product 3 1 0, (346459/32768)),
  (.product 3 2 0, (346459/32768)),
  (.product 5 0 1, (2328953/65536)),
  (.product 5 1 1, (566355/32768)),
  (.product 5 2 0, (2328953/65536)),
  (.supportLower 0 (25/16), (233121/16384)),
  (.supportLower 2 1, (496473/32768)),
  (.supportLower 3 0, (566355/32768)),
  (.firstMoment 15, (313119/32768))]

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

private def address : List (Fin 7 × Bool) := [(3, true), (3, true), (4, false), (0, true), (5, true), (1, false), (6, false)]
private def stage0 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 3 true = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 3 true = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 4 false = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨85899345920/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 0 true = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨85899345920/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 5 true = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨85899345920/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 1 false = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨85899345920/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage7_eq : child stage6 6 false = stage7 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq] <;> rfl

theorem cert0 : StrictOnBlock .g4 (boxAt [(3, true), (3, true), (4, false), (0, true), (5, true), (1, false), (6, false)]) := by
  change StrictOnBlock .g4 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert0

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1133031.DualReplacement
