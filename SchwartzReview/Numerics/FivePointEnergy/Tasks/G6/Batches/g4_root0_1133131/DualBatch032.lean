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

private def box : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(26817356775 / 17179869184 : ℚ), (3302872985 / 8589934592 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (56751722853 / 68719476736 : ℚ), (2373885217 / 17179869184 : ℚ), (0 / 1 : ℚ), (144886384447 / 68719476736 : ℚ), (0 / 1 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (26817356775 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-54975581389 / 68719476736 : ℚ), (-1 / 1 : ℚ), (-4042322161 / 8589934592 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-65970697667 / 68719476736 : ℚ), (0 / 1 : ℚ), (-20615843021 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-7542381593 / 34359738368 : ℚ), (-20211610805 / 34359738368 : ℚ), (0 / 1 : ℚ), (-7542381593 / 34359738368 : ℚ), (-329853488335 / 274877906944 : ℚ), (0 / 1 : ℚ), (-155492554925767912453 / 1180591620717411303424 : ℚ), (-16340368453311709921 / 73786976294838206464 : ℚ), (-3022314549058563169321 / 4722366482869645213696 : ℚ), (1295705996395911468225 / 4722366482869645213696 : ℚ), (-266674813155945098387 / 590295810358705651712 : ℚ), (-2518595457557965237999 / 4722366482869645213696 : ℚ), (127945889919415229805 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (127945889919415229805 / 2361183241434822606848 : ℚ)]
private def hi : Fin 50 → ℚ := ![(54571349173 / 17179869184 : ℚ), (2 / 1 : ℚ), (32963001037 / 34359738368 : ℚ), (41902119961 / 17179869184 : ℚ), (4 / 1 : ℚ), (54975581389 / 17179869184 : ℚ), (65447120701 / 68719476736 : ℚ), (267656155695 / 68719476736 : ℚ), (65447120701 / 68719476736 : ℚ), (30805282675 / 17179869184 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (5 / 4 : ℚ), (0 / 1 : ℚ), (7542381593 / 34359738368 : ℚ), (4042322161 / 8589934592 : ℚ), (0 / 1 : ℚ), (-35995916385 / 68719476736 : ℚ), (0 / 1 : ℚ), (54975581389 / 68719476736 : ℚ), (-35995916385 / 68719476736 : ℚ), (-22906492245 / 34359738368 : ℚ), (45812984491 / 68719476736 : ℚ), (-3554455693 / 34359738368 : ℚ), (20211610805 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-614291574997935709875 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (20615843021 / 34359738368 : ℚ), (266674813155945098387 / 590295810358705651712 : ℚ), (2518595457557965237999 / 4722366482869645213696 : ℚ), (20615843021 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (67511709749/34359738368), 1),
  (.pair 0 true, (994255/32768)),
  (.tangent 1 (123561957273/68719476736), 1),
  (.pair 1 true, (761947/32768)),
  (.tangent 2 (32963001037/549755813888), 1),
  (.pair 2 true, (57/65536)),
  (.tangent 3 (587467721853/274877906944), 1),
  (.north 0 true, (2559013/65536)),
  (.tangent 4 (445133075503/274877906944), (173/256)),
  (.tangent 4 (1998658486103/1099511627776), (83/256)),
  (.pair 3 true, (1262809/65536)),
  (.tangent 5 (28674733303/17179869184), (17859/65536)),
  (.tangent 5 (127849357255/68719476736), (47677/65536)),
  (.pair 4 true, (780119/32768)),
  (.tangent 6 (981706810515/1099511627776), 1),
  (.north 1 true, (186589/65536)),
  (.tangent 7 (144886384447/68719476736), (1309/32768)),
  (.tangent 7 (76279747575/34359738368), (31459/32768)),
  (.pair 5 true, (178239/4096)),
  (.tangent 8 (719918327711/1099511627776), 1),
  (.north 2 true, (73585/65536)),
  (.tangent 9 (30805282675/17179869184), 1),
  (.north 3 true, (1723947/65536)),
  (.product 0 0 0, (3977019/65536)),
  (.product 0 2 1, (3977019/65536)),
  (.product 1 0 1, (761947/16384)),
  (.product 1 2 0, (377571/8192)),
  (.product 1 2 1, (6805/16384)),
  (.product 2 0 0, (113/65536)),
  (.product 2 2 1, (113/65536)),
  (.product 3 0 1, (1262809/32768)),
  (.product 3 1 0, (1262809/32768)),
  (.product 3 2 1, (1262809/32768)),
  (.product 4 0 0, (3120477/65536)),
  (.product 4 1 0, (3120477/65536)),
  (.product 4 2 1, (3120477/65536)),
  (.product 5 0 0, (5703649/65536)),
  (.product 5 1 1, (4462467/65536)),
  (.product 5 2 1, (5703649/65536)),
  (.supportUpper 0, (109/65536)),
  (.supportLower 1 0, (116823/16384)),
  (.supportLower 2 0, (1029053/32768)),
  (.supportLower 3 (1/4), (3120129/65536))]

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

private def address : List (Fin 7 × Bool) := [(1, false), (4, false), (3, true), (2, true), (5, false), (0, false), (1, false), (6, false), (3, true), (5, true)]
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
private def stage5 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 5 false = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 0 false = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 1 false = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage8_eq : child stage7 6 false = stage8 := by
  exact blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage9_eq : child stage8 3 true = stage9 := by
  exact blockEq_sound (by decide +kernel)
private def stage10 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage10_eq : child stage9 5 true = stage10 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq] <;> rfl

theorem cert32 : StrictOnBlock .g4 (boxAt [(1, false), (4, false), (3, true), (2, true), (5, false), (0, false), (1, false), (6, false), (3, true), (5, true)]) := by
  change StrictOnBlock .g4 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert32

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1133131.DualReplacement
