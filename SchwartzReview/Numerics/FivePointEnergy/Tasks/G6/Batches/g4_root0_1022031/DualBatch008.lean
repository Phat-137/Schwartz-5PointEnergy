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

private def box : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(3302872985 / 8589934592 : ℚ), (26817356775 / 17179869184 : ℚ), (4804776421 / 68719476736 : ℚ), (2 / 1 : ℚ), (56751722853 / 68719476736 : ℚ), (6108397931 / 34359738368 : ℚ), (0 / 1 : ℚ), (79049855589 / 68719476736 : ℚ), (0 / 1 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (26817356775 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-4042322161 / 8589934592 : ℚ), (-54975581389 / 68719476736 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-45812984491 / 68719476736 : ℚ), (22906492245 / 34359738368 : ℚ), (-20615843021 / 34359738368 : ℚ), (-20211610805 / 34359738368 : ℚ), (0 / 1 : ℚ), (-7542381593 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-7542381593 / 34359738368 : ℚ), (-229064922455 / 274877906944 : ℚ), (0 / 1 : ℚ), (-155492554925767912453 / 1180591620717411303424 : ℚ), (-16340368453311709921 / 73786976294838206464 : ℚ), (-3022314549058563169321 / 4722366482869645213696 : ℚ), (1295705996395911468225 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (-54975581389 / 68719476736 : ℚ), (-954437177 / 8589934592 : ℚ), (-185190842469518605051 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-954437177 / 8589934592 : ℚ)]
private def hi : Fin 50 → ℚ := ![(2 / 1 : ℚ), (54571349173 / 17179869184 : ℚ), (70395561535 / 34359738368 : ℚ), (41902119961 / 17179869184 : ℚ), (4 / 1 : ℚ), (3931372181 / 1073741824 : ℚ), (65447120701 / 68719476736 : ℚ), (4 / 1 : ℚ), (65447120701 / 68719476736 : ℚ), (152709948303 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (5 / 4 : ℚ), (0 / 1 : ℚ), (7542381593 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-35995916385 / 68719476736 : ℚ), (4042322161 / 8589934592 : ℚ), (54975581389 / 68719476736 : ℚ), (-35995916385 / 68719476736 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (954437177 / 8589934592 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (20211610805 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (7198729395479682961 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (185190842469518605051 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (20615843021 / 34359738368 : ℚ), (0 / 1 : ℚ), (54975581389 / 68719476736 : ℚ), (20615843021 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (68053972477/68719476736), (3651/8192)),
  (.tangent 0 (149984941153/137438953472), (4541/8192)),
  (.tangent 1 (311677827593/137438953472), 1),
  (.pair 1 true, (2754911/65536)),
  (.tangent 2 (1028780849279/1099511627776), (3153/32768)),
  (.tangent 2 (145595899491/137438953472), (29615/32768)),
  (.tangent 3 (602552485039/274877906944), 1),
  (.north 0 true, (2458927/65536)),
  (.tangent 4 (1998658486103/1099511627776), (10089/32768)),
  (.tangent 4 (1108392335097/549755813888), (22679/32768)),
  (.pair 3 true, (417345/16384)),
  (.tangent 5 (144129103585/137438953472), 1),
  (.tangent 6 (65447120701/68719476736), 1),
  (.north 1 true, (874437/65536)),
  (.tangent 7 (1219882998777/549755813888), 1),
  (.pair 5 true, (80055/2048)),
  (.tangent 8 (589024086309/1099511627776), 1),
  (.north 2 false, (2047/512)),
  (.tangent 9 (1954687338273/1099511627776), (8591/32768)),
  (.tangent 9 (513105426297/274877906944), (24177/32768)),
  (.north 3 true, (670937/32768)),
  (.product 1 0 0, (1627307/32768)),
  (.product 1 0 1, (281901/8192)),
  (.product 1 2 0, (1000895/16384)),
  (.product 1 2 1, (753121/32768)),
  (.product 3 0 0, (3338761/65536)),
  (.product 3 1 0, (3338761/65536)),
  (.product 3 2 1, (3338761/65536)),
  (.product 5 0 0, (80055/1024)),
  (.product 5 1 0, (80055/1024)),
  (.product 5 2 1, (80055/1024)),
  (.supportLower 0 1, (267161/16384)),
  (.supportLower 2 0, (802849/32768)),
  (.firstMoment 15, (302319/65536))]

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

private def address : List (Fin 7 × Bool) := [(3, false), (4, false), (1, true), (2, true), (5, true), (6, true), (0, false), (3, false), (1, true)]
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
private def stage5 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 5 true = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 6 true = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 0 false = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 3 false = stage8 := by
  exact blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage9_eq : child stage8 1 true = stage9 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq] <;> rfl

theorem cert8 : StrictOnBlock .g4 (boxAt [(3, false), (4, false), (1, true), (2, true), (5, true), (6, true), (0, false), (3, false), (1, true)]) := by
  change StrictOnBlock .g4 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert8

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1022031.DualReplacement
