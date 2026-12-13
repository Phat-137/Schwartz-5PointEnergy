module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.FlatIntervals
public import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133131.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.G6.GeometryDual.Flat
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133131 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133131.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(5286113595 / 4294967296 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (24608117381 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (123964546267 / 68719476736 : ℚ), (16169288643 / 68719476736 : ℚ), (13743895347 / 17179869184 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (5286113595 / 8589934592 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-54975581389 / 68719476736 : ℚ), (-1 / 1 : ℚ), (-54975581389 / 68719476736 : ℚ), (0 / 1 : ℚ), (-60634832415 / 68719476736 : ℚ), (-45812984491 / 68719476736 : ℚ), (22906492245 / 34359738368 : ℚ), (-20615843021 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-3303820997 / 8589934592 : ℚ), (-164926744167 / 137438953472 : ℚ), (0 / 1 : ℚ), (-200326632482253217755 / 590295810358705651712 : ℚ), (-137438953473 / 137438953472 : ℚ), (0 / 1 : ℚ), (-68111055043635711937 / 295147905179352825856 : ℚ), (-3022314549058563169321 / 4722366482869645213696 : ℚ), (-1679063638390302019129 / 4722366482869645213696 : ℚ), (824540179524670934325 / 4722366482869645213696 : ℚ), (-2518595457557965237999 / 4722366482869645213696 : ℚ), (-54975581389 / 68719476736 : ℚ), (-954437177 / 8589934592 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-57872138278040692455 / 590295810358705651712 : ℚ)]
private def hi : Fin 50 → ℚ := ![(32597700503 / 8589934592 : ℚ), (99848812353 / 68719476736 : ℚ), (143312413023 / 68719476736 : ℚ), (190300089423 / 68719476736 : ℚ), (129354309151 / 34359738368 : ℚ), (54975581389 / 17179869184 : ℚ), (45812984491 / 34359738368 : ℚ), (16816274069 / 4294967296 : ℚ), (65447120701 / 68719476736 : ℚ), (152709948303 / 68719476736 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (3 / 2 : ℚ), (0 / 1 : ℚ), (3303820997 / 8589934592 : ℚ), (54975581389 / 68719476736 : ℚ), (0 / 1 : ℚ), (-22906492245 / 68719476736 : ℚ), (-7635497415 / 17179869184 : ℚ), (30541989661 / 68719476736 : ℚ), (-35995916385 / 68719476736 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (954437177 / 8589934592 : ℚ), (164926744167 / 137438953472 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-40362106690018856925 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (3153289585690005469 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (60634832415 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (20615843021 / 34359738368 : ℚ), (2518595457557965237999 / 4722366482869645213696 : ℚ), (30541989661 / 68719476736 : ℚ), (1250038186672282325715 / 2361183241434822606848 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := FlatIntervals.values

private theorem bounds_checked : FlatIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  FlatIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (150654237459/68719476736), (6553/8192)),
  (.tangent 0 (323333948231/137438953472), (1639/8192)),
  (.pair 0 true, (6424673/65536)),
  (.tangent 1 (898639311177/1099511627776), 1),
  (.pair 1 false, (1492185/65536)),
  (.tangent 2 (1863061369299/1099511627776), (9675/16384)),
  (.tangent 2 (1003186891161/549755813888), (6709/16384)),
  (.pair 2 true, (722241/32768)),
  (.tangent 3 (2357606663405/1099511627776), 1),
  (.north 0 true, (2644227/32768)),
  (.tangent 4 (2032433384543/1099511627776), (17399/65536)),
  (.tangent 4 (283316735683/137438953472), (48137/65536)),
  (.pair 3 true, (3723375/65536)),
  (.tangent 5 (274877906945/274877906944), (2985/65536)),
  (.tangent 5 (164926744167/137438953472), (62551/65536)),
  (.pair 4 false, (974945/65536)),
  (.tangent 6 (595568798383/549755813888), 1),
  (.north 1 false, (593533/32768)),
  (.tangent 7 (1136812208973/549755813888), (11201/32768)),
  (.tangent 7 (2418720256783/1099511627776), (21567/32768)),
  (.pair 5 true, (2730047/32768)),
  (.tangent 8 (318814099/536870912), 1),
  (.north 2 false, (1597651/65536)),
  (.tangent 9 (513105426297/274877906944), 1),
  (.north 3 true, (2340079/65536)),
  (.product 0 0 0, (6424673/32768)),
  (.product 0 2 0, (4224333/32768)),
  (.product 0 2 1, (550085/8192)),
  (.product 1 0 2, (150605/4096)),
  (.product 1 0 3, (287345/32768)),
  (.product 1 2 3, (1492185/32768)),
  (.product 2 0 1, (722241/16384)),
  (.product 2 2 0, (722241/16384)),
  (.product 3 0 0, (3723375/32768)),
  (.product 3 1 0, (3723375/32768)),
  (.product 3 2 1, (3723375/32768)),
  (.product 4 1 3, (974945/32768)),
  (.product 4 2 2, (974945/32768)),
  (.product 5 0 1, (2730047/16384)),
  (.product 5 1 0, (2730047/16384)),
  (.product 5 2 1, (2730047/16384)),
  (.supportLower 0 1, (2237741/65536)),
  (.supportLower 1 0, (1096813/16384)),
  (.supportLower 2 (1/16), (1529401/16384)),
  (.supportLower 3 (1/4), (105619/4096))]

private theorem arithmetic : Rules.check witnesses .flat box lo hi objective (-180) = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g5Flat box := by
  intro x hx _
  have h : (((-180) : ℚ) : ℝ) < dot (fun i => (objective i : ℝ)) (values x) :=
    Rules.sound (m := .flat) hx (valueBounds x hx) arithmetic
  rw [PotentialId.tbpEnergy_eq, flat_energy_eq]
  change ((-180 : ℚ) : ℝ) < dot (fun i => (sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)] i : ℝ)) (values x) at h
  rw [dot_sparseFast] at h
  norm_num [values, add_assoc] at h ⊢
  exact h

private def address : List (Fin 7 × Bool) := [(1, false), (4, false), (3, true), (2, true), (5, true), (4, false), (6, true), (3, false)]
private def stage0 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 :=
  blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 1 false = stage1 :=
  blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 4 false = stage2 :=
  blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 3 true = stage3 :=
  blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 2 true = stage4 :=
  blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 5 true = stage5 :=
  blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 4 false = stage6 :=
  blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 6 true = stage7 :=
  blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, -17179869184/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 3 false = stage8 :=
  blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq] <;> rfl

theorem cert2 : StrictOnBlock .g5Flat (boxAt [(1, false), (4, false), (3, true), (2, true), (5, true), (4, false), (6, true), (3, false)]) := by
  change StrictOnBlock .g5Flat (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert2

end
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133131.DualReplacement
