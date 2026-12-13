module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.PowerIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
public import FivePointEnergy.Tasks.G6.Batches.g6_root0_1133031.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.G6.GeometryDual.Power
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g6_root0_1133031 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g6_root0_1133031.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨80530636800/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(56879539045 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (159056498977 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (13743895347 / 17179869184 : ℚ), (1527099483 / 1073741824 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (28702879249 / 34359738368 : ℚ), (0 / 1 : ℚ), (675548297 / 4294967296 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-20615843021 / 34359738368 : ℚ), (-5 / 4 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-54975581389 / 68719476736 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-101704290334878207791 / 590295810358705651712 : ℚ), (-194543771195 / 137438953472 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-2139031385410743257971 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-4933307371 / 17179869184 : ℚ), (-229064922455 / 274877906944 : ℚ), (-30541989661 / 68719476736 : ℚ), (-12789742558354162465 / 73786976294838206464 : ℚ), (-2518595457557965237999 / 4722366482869645213696 : ℚ), (-54975581389 / 68719476736 : ℚ), (-954437177 / 8589934592 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-620384165 / 2147483648 : ℚ)]
private def hi : Fin 50 → ℚ := ![(61083979321 / 17179869184 : ℚ), (33598314767 / 34359738368 : ℚ), (130233104971 / 68719476736 : ℚ), (22113176555 / 8589934592 : ℚ), (70925287101 / 34359738368 : ℚ), (54975581389 / 17179869184 : ℚ), (152709948303 / 68719476736 : ℚ), (8080901431 / 2147483648 : ℚ), (177143540031 / 68719476736 : ℚ), (45812984491 / 34359738368 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (38908754239 / 34359738368 : ℚ), (0 / 1 : ℚ), (4933307371 / 17179869184 : ℚ), (45812984491 / 68719476736 : ℚ), (-22906492245 / 34359738368 : ℚ), (954437177 / 8589934592 : ℚ), (-1527099483 / 2147483648 : ℚ), (30541989661 / 68719476736 : ℚ), (620384165 / 2147483648 : ℚ), (0 / 1 : ℚ), (54975581389 / 68719476736 : ℚ), (-22906492245 / 68719476736 : ℚ), (1782526154515437507349 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (4708531960450531667 / 147573952589676412928 : ℚ), (-43832152061759328267 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (3060545774046180215 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-15474441826353456765 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (592117711098102205 / 18446744073709551616 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (20615843021 / 34359738368 : ℚ), (274877906945 / 274877906944 : ℚ), (1679063638390302019129 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 6

private theorem bounds_checked : PowerIntervals.check 6 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (520324731957/274877906944), 1),
  (.pair 0 true, (9556539/65536)),
  (.tangent 1 (100794944301/549755813888), 1),
  (.tangent 2 (1953496574565/1099511627776), 1),
  (.pair 2 true, (3480649/32768)),
  (.tangent 3 (159056498977/68719476736), 1),
  (.north 0 true, (6347611/32768)),
  (.tangent 4 (212775861303/137438953472), (7425/16384)),
  (.tangent 4 (922028732313/549755813888), (8959/16384)),
  (.pair 3 true, (4437977/65536)),
  (.tangent 5 (384829069723/274877906944), (29529/32768)),
  (.tangent 5 (54975581389/34359738368), (3239/32768)),
  (.pair 4 true, (1156619/32768)),
  (.tangent 6 (317636692467/274877906944), 1),
  (.north 1 true, (405053/32768)),
  (.tangent 7 (63947290851/34359738368), (7393/65536)),
  (.tangent 7 (17243498329/8589934592), (58143/65536)),
  (.pair 5 true, (6181037/32768)),
  (.tangent 8 (1139216214335/549755813888), 1),
  (.north 2 true, (15024861/65536)),
  (.tangent 9 (320690891437/549755813888), 1),
  (.north 3 true, (13239/32768)),
  (.product 0 0 0, (8856097/32768)),
  (.product 0 2 0, (19113079/65536)),
  (.product 2 0 1, (3480649/16384)),
  (.product 2 2 0, (3480649/16384)),
  (.product 3 0 0, (8875955/65536)),
  (.product 3 1 0, (8875955/65536)),
  (.product 3 2 0, (8875955/65536)),
  (.product 4 0 0, (1156619/16384)),
  (.product 4 1 0, (1156619/16384)),
  (.product 4 2 0, (1156619/16384)),
  (.product 5 0 1, (22599101/65536)),
  (.product 5 1 1, (11094943/65536)),
  (.product 5 2 0, (24724149/65536)),
  (.supportLower 3 0, (685373/65536)),
  (.firstMoment 15, (81/65536))]

private theorem arithmetic : Rules.check witnesses .sextic box lo hi objective 387 = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g6 box := by
  intro x hx _
  have h : ((387 : ℚ) : ℝ) < dot (fun i => (objective i : ℝ)) (values x) :=
    Rules.sound (m := .sextic) hx (valueBounds x hx) arithmetic
  rw [PotentialId.tbpEnergy_eq, sextic_energy_eq]
  change ((387 : ℚ) : ℝ) < dot (fun i => (sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)] i : ℝ)) (values x) at h
  rw [dot_sparseFast] at h
  norm_num [values, add_assoc] at h ⊢
  exact h

private def address : List (Fin 7 × Bool) := [(3, true), (3, true), (4, false), (1, false), (5, true), (0, true), (2, false), (6, false)]
private def stage0 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 3 true = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 3 true = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 4 false = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 1 false = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 5 true = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨80530636800/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 0 true = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨80530636800/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 2 false = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨80530636800/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage8_eq : child stage7 6 false = stage8 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq] <;> rfl

theorem cert0 : StrictOnBlock .g6 (boxAt [(3, true), (3, true), (4, false), (1, false), (5, true), (0, true), (2, false), (6, false)]) := by
  change StrictOnBlock .g6 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert0

end
end FivePointEnergy.Tasks.G6.Batches.g6_root0_1133031.DualReplacement
