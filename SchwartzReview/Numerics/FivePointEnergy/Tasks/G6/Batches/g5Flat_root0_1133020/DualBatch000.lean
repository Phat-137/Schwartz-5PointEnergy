module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.FlatIntervals
public import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133020.Base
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
open FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133020 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133020.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨85899345920/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(5286113595 / 4294967296 : ℚ), (0 / 1 : ℚ), (5286113595 / 4294967296 : ℚ), (167608479843 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (76354974151 / 34359738368 : ℚ), (0 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (26430567975 / 34359738368 : ℚ), (0 / 1 : ℚ), (15084763185 / 68719476736 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-1 / 1 : ℚ), (-9544371769 / 8589934592 : ℚ), (1527099483 / 4294967296 : ℚ), (7635497415 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-3303820997 / 8589934592 : ℚ), (-383932234388538513347 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (115179670304954666775 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-3303820997 / 8589934592 : ℚ), (-9544371769 / 8589934592 : ℚ), (-45812984491 / 68719476736 : ℚ), (-941878793 / 2147483648 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-11453246123 / 34359738368 : ℚ), (-9544371769 / 8589934592 : ℚ), (0 / 1 : ℚ), (-941878793 / 2147483648 : ℚ)]
private def hi : Fin 50 → ℚ := ![(273115869079 / 68719476736 : ℚ), (101270807825 / 68719476736 : ℚ), (273115869079 / 68719476736 : ℚ), (190300089423 / 68719476736 : ℚ), (39383091931 / 17179869184 : ℚ), (4 / 1 : ℚ), (183251937963 / 68719476736 : ℚ), (3893099011 / 1073741824 : ℚ), (197719196223 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (40226035163 / 34359738368 : ℚ), (0 / 1 : ℚ), (3303820997 / 8589934592 : ℚ), (1 / 1 : ℚ), (0 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-1205604855 / 2147483648 : ℚ), (45812984491 / 68719476736 : ℚ), (941878793 / 2147483648 : ℚ), (1 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (40226035163 / 34359738368 : ℚ), (0 / 1 : ℚ), (37839475024976244631 / 295147905179352825856 : ℚ), (-31864821071067518625 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (3111798932942416621 / 18446744073709551616 : ℚ), (40226035163 / 34359738368 : ℚ), (0 / 1 : ℚ), (37839475024976244631 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (10787569634263169539 / 73786976294838206464 : ℚ), (1 / 1 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (0 / 1 : ℚ), (45812984491 / 68719476736 : ℚ), (10787569634263169539 / 73786976294838206464 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := FlatIntervals.values

private theorem bounds_checked : FlatIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  FlatIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (526849321639/274877906944), 1),
  (.pair 0 true, (2783779/65536)),
  (.tangent 1 (708895654775/1099511627776), 1),
  (.pair 1 false, (1581779/65536)),
  (.tangent 2 (526849321639/274877906944), 1),
  (.pair 2 true, (2783779/65536)),
  (.tangent 3 (167608479843/68719476736), 1),
  (.north 0 true, (6030907/65536)),
  (.tangent 4 (196915459655/137438953472), (4899/8192)),
  (.tangent 4 (433214011241/274877906944), (3293/8192)),
  (.tangent 5 (5/4), (1563/65536)),
  (.tangent 5 (3/2), (63973/65536)),
  (.tangent 6 (1282763565741/1099511627776), (635/32768)),
  (.tangent 6 (183251937963/137438953472), (32133/32768)),
  (.north 1 false, (611073/65536)),
  (.tangent 7 (27251693077/17179869184), (27425/65536)),
  (.tangent 7 (3893099011/2147483648), (38111/65536)),
  (.pair 5 true, (643979/32768)),
  (.tangent 8 (76354974151/34359738368), 1),
  (.north 2 true, (2344167/65536)),
  (.tangent 9 (549755813889/549755813888), (2287/8192)),
  (.tangent 9 (1282763565741/1099511627776), (5905/8192)),
  (.north 3 false, (277333/16384)),
  (.product 0 2 0, (2783779/32768)),
  (.product 1 0 3, (3163557/65536)),
  (.product 1 2 2, (3163557/65536)),
  (.product 2 0 0, (2783779/32768)),
  (.product 2 2 0, (2783779/32768)),
  (.product 5 0 0, (643979/16384)),
  (.product 5 1 0, (476789/32768)),
  (.product 5 1 1, (1622337/65536)),
  (.product 5 2 0, (643979/16384)),
  (.supportLower 0 (25/16), (466713/16384)),
  (.supportLower 2 (5/4), (3058781/65536)),
  (.supportLower 3 0, (66591/2048))]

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

private def address : List (Fin 7 × Bool) := [(3, true), (3, true), (4, true), (0, true)]
private def stage0 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 :=
  blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 3 true = stage1 :=
  blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 3 true = stage2 :=
  blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 4 true = stage3 :=
  blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨85899345920/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 0 true = stage4 :=
  blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq] <;> rfl

theorem cert0 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, true), (0, true)]) := by
  change StrictOnBlock .g5Flat (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert0

end
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133020.DualReplacement
