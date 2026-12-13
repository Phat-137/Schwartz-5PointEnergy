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

private def box : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(5286113595 / 4294967296 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (69587827419 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (7635497415 / 4294967296 : ℚ), (0 / 1 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (5286113595 / 8589934592 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-54975581389 / 68719476736 : ℚ), (-1 / 1 : ℚ), (-4042322161 / 8589934592 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-45812984491 / 68719476736 : ℚ), (22906492245 / 34359738368 : ℚ), (-20615843021 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-3303820997 / 8589934592 : ℚ), (-12126966483 / 17179869184 : ℚ), (0 / 1 : ℚ), (-3303820997 / 8589934592 : ℚ), (-137438953473 / 137438953472 : ℚ), (0 / 1 : ℚ), (-68111055043635711937 / 295147905179352825856 : ℚ), (-222229010962613861629 / 590295810358705651712 : ℚ), (-222229010962613861629 / 590295810358705651712 : ℚ), (1224317236263905326725 / 4722366482869645213696 : ℚ), (-2518595457557965237999 / 4722366482869645213696 : ℚ), (-54975581389 / 68719476736 : ℚ), (-954437177 / 8589934592 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-954437177 / 8589934592 : ℚ)]
private def hi : Fin 50 → ℚ := ![(32597700503 / 8589934592 : ℚ), (2 / 1 : ℚ), (143312413023 / 68719476736 : ℚ), (190300089423 / 68719476736 : ℚ), (4 / 1 : ℚ), (54975581389 / 17179869184 : ℚ), (45812984491 / 34359738368 : ℚ), (268090798131 / 68719476736 : ℚ), (30541989661 / 68719476736 : ℚ), (152709948303 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (3 / 2 : ℚ), (0 / 1 : ℚ), (3303820997 / 8589934592 : ℚ), (54975581389 / 68719476736 : ℚ), (0 / 1 : ℚ), (-22906492245 / 68719476736 : ℚ), (0 / 1 : ℚ), (4042322161 / 8589934592 : ℚ), (-53448481905 / 68719476736 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (954437177 / 8589934592 : ℚ), (164926744167 / 137438953472 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (3153289585690005469 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (20615843021 / 34359738368 : ℚ), (185190842469518605051 / 590295810358705651712 : ℚ), (4042322161 / 8589934592 : ℚ), (20615843021 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (150654237459/68719476736), (64549/65536)),
  (.tangent 0 (323333948231/137438953472), (987/65536)),
  (.pair 0 true, (2715319/65536)),
  (.tangent 1 (5/4), 1),
  (.pair 1 true, (455377/65536)),
  (.tangent 2 (143312413023/137438953472), 1),
  (.pair 2 true, (120293/32768)),
  (.tangent 3 (2251884391503/1099511627776), 1),
  (.north 0 true, (1097715/32768)),
  (.tangent 4 (1172572857927/549755813888), 1),
  (.pair 3 true, (2486983/65536)),
  (.tangent 5 (164926744167/274877906944), 1),
  (.tangent 6 (687194767365/549755813888), 1),
  (.north 1 true, (455377/65536)),
  (.tangent 7 (2392455856713/1099511627776), (16869/32768)),
  (.tangent 7 (634594674051/274877906944), (15899/32768)),
  (.pair 5 true, (2898739/65536)),
  (.tangent 8 (274877906949/1099511627776), 1),
  (.north 2 false, (52527/65536)),
  (.tangent 9 (1123945219509/549755813888), 1),
  (.north 3 true, (2183469/65536)),
  (.product 0 0 0, (2715319/32768)),
  (.product 0 2 0, (71743/2048)),
  (.product 0 2 1, (1567431/32768)),
  (.product 1 0 0, (455377/32768)),
  (.product 1 2 0, (455377/32768)),
  (.product 2 0 0, (352619/65536)),
  (.product 2 0 1, (128553/65536)),
  (.product 2 2 0, (120293/16384)),
  (.product 3 0 0, (4973967/65536)),
  (.product 3 1 0, (4973967/65536)),
  (.product 3 2 1, (4973967/65536)),
  (.product 5 0 0, (636905/32768)),
  (.product 5 1 0, (2294341/32768)),
  (.product 5 1 1, (1208795/65536)),
  (.product 5 2 1, (5797477/65536)),
  (.supportUpper 0, (680261/65536)),
  (.supportLower 1 0, (2252791/65536)),
  (.supportLower 2 0, (1191065/65536)),
  (.supportLower 3 (1/4), (77031/8192)),
  (.firstMoment 15, (56623/65536))]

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

private def address : List (Fin 7 × Bool) := [(1, false), (4, false), (3, true), (2, true), (5, true), (4, false), (6, true), (3, true)]
private def stage0 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 1 false = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 4 false = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 3 true = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 2 true = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 5 true = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 4 false = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 6 true = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 3 true = stage8 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq] <;> rfl

theorem cert9 : StrictOnBlock .g4 (boxAt [(1, false), (4, false), (3, true), (2, true), (5, true), (4, false), (6, true), (3, true)]) := by
  change StrictOnBlock .g4 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert9

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1133131.DualReplacement
