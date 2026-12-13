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

private def box : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(151683326799 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (16169288643 / 68719476736 : ℚ), (22906492245 / 17179869184 : ℚ), (0 / 1 : ℚ), (13743895347 / 17179869184 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (26817356775 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (3272356035 / 8589934592 : ℚ), (-52357696561 / 68719476736 : ℚ), (-60634832415 / 68719476736 : ℚ), (-54975581389 / 68719476736 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-20615843021 / 34359738368 : ℚ), (87755939285419387125 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (-457331043901535737095 / 2361183241434822606848 : ℚ), (-274877906945 / 274877906944 : ℚ), (0 / 1 : ℚ), (-7542381593 / 34359738368 : ℚ), (-5 / 4 : ℚ), (0 / 1 : ℚ), (-155492554925767912453 / 1180591620717411303424 : ℚ), (-3022314549058563169321 / 4722366482869645213696 : ℚ), (-2878394808629820903229 / 4722366482869645213696 : ℚ), (524707386970245140025 / 4722366482869645213696 : ℚ), (-54975581389 / 68719476736 : ℚ), (-3198216454027316815081 / 4722366482869645213696 : ℚ), (-694465659275853477045 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-11453246123 / 34359738368 : ℚ)]
private def hi : Fin 50 → ℚ := ![(128499834547 / 34359738368 : ℚ), (2 / 1 : ℚ), (99820161331 / 68719476736 : ℚ), (41902119961 / 17179869184 : ℚ), (129354309151 / 34359738368 : ℚ), (46732666253 / 17179869184 : ℚ), (45812984491 / 34359738368 : ℚ), (4 / 1 : ℚ), (45812984491 / 34359738368 : ℚ), (183251937963 / 68719476736 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (5 / 4 : ℚ), (0 / 1 : ℚ), (7542381593 / 34359738368 : ℚ), (54975581389 / 68719476736 : ℚ), (0 / 1 : ℚ), (-22906492245 / 68719476736 : ℚ), (0 / 1 : ℚ), (54975581389 / 68719476736 : ℚ), (-22906492245 / 68719476736 : ℚ), (-7635497415 / 17179869184 : ℚ), (61083979321 / 68719476736 : ℚ), (11453246123 / 34359738368 : ℚ), (274877906945 / 274877906944 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-204763858332645236625 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (86384752738213813939 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (60634832415 / 68719476736 : ℚ), (-24986066046202149525 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (1250038186672282325715 / 2361183241434822606848 : ℚ), (54975581389 / 68719476736 : ℚ), (3358127276725628456869 / 4722366482869645213696 : ℚ), (20615843021 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := FlatIntervals.values

private theorem bounds_checked : FlatIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  FlatIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (2742882255669/1099511627776), (5961/32768)),
  (.tangent 0 (712049649491/274877906944), (26807/32768)),
  (.pair 0 true, (6370415/32768)),
  (.tangent 1 (13/8), (28407/32768)),
  (.tangent 1 (7/4), (4361/32768)),
  (.pair 1 true, (751409/65536)),
  (.tangent 2 (99820161331/137438953472), (7329/32768)),
  (.tangent 2 (898381451979/1099511627776), (25439/32768)),
  (.pair 2 false, (1504625/65536)),
  (.tangent 3 (617637248225/274877906944), 1),
  (.north 0 true, (3357127/32768)),
  (.tangent 4 (905480164057/549755813888), 1),
  (.pair 3 true, (773095/65536)),
  (.tangent 5 (46732666253/34359738368), (1915/8192)),
  (.tangent 5 (420593996277/274877906944), (6277/8192)),
  (.tangent 6 (786905380661/1099511627776), 1),
  (.north 1 false, (1552431/65536)),
  (.tangent 7 (503942829393/274877906944), (8359/65536)),
  (.tangent 7 (137438953471/68719476736), (57177/65536)),
  (.pair 5 true, (3407921/65536)),
  (.tangent 8 (412316860419/549755813888), 1),
  (.north 2 false, (5995/256)),
  (.tangent 9 (238227519351/137438953472), 1),
  (.north 3 true, (1319465/65536)),
  (.product 0 0 0, (6370415/16384)),
  (.product 0 2 0, (1123671/8192)),
  (.product 0 2 1, (4123073/16384)),
  (.product 1 0 1, (751409/32768)),
  (.product 1 2 1, (751409/32768)),
  (.product 2 0 3, (1504625/32768)),
  (.product 2 2 2, (1504625/32768)),
  (.product 3 0 0, (773095/32768)),
  (.product 3 1 0, (773095/32768)),
  (.product 3 2 1, (773095/32768)),
  (.product 5 0 1, (3407921/32768)),
  (.product 5 1 1, (489309/16384)),
  (.product 5 2 1, (3407921/32768)),
  (.supportLower 0 1, (11121443/65536)),
  (.supportLower 2 0, (315965/16384)),
  (.supportLower 3 (1/4), (354749/8192))]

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

private def address : List (Fin 7 × Bool) := [(1, false), (4, false), (3, true), (2, true), (5, false), (0, false), (1, true)]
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
private def stage5 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 5 false = stage5 :=
  blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 0 false = stage6 :=
  blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 1 true = stage7 :=
  blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq] <;> rfl

theorem cert1 : StrictOnBlock .g5Flat (boxAt [(1, false), (4, false), (3, true), (2, true), (5, false), (0, false), (1, true)]) := by
  change StrictOnBlock .g5Flat (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert1

end
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133131.DualReplacement
