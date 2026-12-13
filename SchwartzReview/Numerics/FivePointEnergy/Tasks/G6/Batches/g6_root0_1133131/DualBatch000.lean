module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.PowerIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
public import FivePointEnergy.Tasks.G6.Batches.g6_root0_1133131.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.G6.GeometryDual.Power
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g6_root0_1133131 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g6_root0_1133131.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(12246561813 / 8589934592 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (21733577177 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (22906492245 / 17179869184 : ℚ), (0 / 1 : ℚ), (91625968981 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (12246561813 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-54975581389 / 68719476736 : ℚ), (-1 / 1 : ℚ), (-54975581389 / 68719476736 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-61083979321 / 68719476736 : ℚ), (7635497415 / 17179869184 : ℚ), (-11453246123 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-4933307371 / 17179869184 : ℚ), (-2363949999727 / 2199023255552 : ℚ), (0 / 1 : ℚ), (-4933307371 / 17179869184 : ℚ), (-2626611110803 / 2199023255552 : ℚ), (0 / 1 : ℚ), (-56502383520473072633 / 590295810358705651712 : ℚ), (-222229010962613861629 / 590295810358705651712 : ℚ), (-3022314549058563169321 / 4722366482869645213696 : ℚ), (824540179524670934325 / 4722366482869645213696 : ℚ), (-246921123291344032681 / 590295810358705651712 : ℚ), (-3358127276725628456869 / 4722366482869645213696 : ℚ), (-11453246123 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-11453246123 / 34359738368 : ℚ)]
private def hi : Fin 50 → ℚ := ![(112174439967 / 34359738368 : ℚ), (2 / 1 : ℚ), (53525554453 / 34359738368 : ℚ), (22113176555 / 8589934592 : ℚ), (4 / 1 : ℚ), (45812984491 / 17179869184 : ℚ), (65447120701 / 68719476736 : ℚ), (4 / 1 : ℚ), (45812984491 / 34359738368 : ℚ), (183251937963 / 68719476736 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (43 / 32 : ℚ), (0 / 1 : ℚ), (4933307371 / 17179869184 : ℚ), (4042322161 / 8589934592 : ℚ), (0 / 1 : ℚ), (-35995916385 / 68719476736 : ℚ), (0 / 1 : ℚ), (54975581389 / 68719476736 : ℚ), (-22906492245 / 68719476736 : ℚ), (-7635497415 / 17179869184 : ℚ), (61083979321 / 68719476736 : ℚ), (11453246123 / 34359738368 : ℚ), (173819852923 / 274877906944 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-93508591065799213395 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (56502383520473072633 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (3358127276725628456869 / 4722366482869645213696 : ℚ), (3358127276725628456869 / 4722366482869645213696 : ℚ), (11453246123 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 6

private theorem bounds_checked : PowerIntervals.check 6 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (1099720919607/549755813888), 1),
  (.pair 0 true, (12568141/65536)),
  (.tangent 1 (13/8), (2701/16384)),
  (.tangent 1 (7/4), (13683/16384)),
  (.pair 1 true, (6097691/65536)),
  (.tangent 2 (160576663359/274877906944), 1),
  (.tangent 3 (279811214315/137438953472), 1),
  (.north 0 true, (13726569/65536)),
  (.tangent 4 (2119747543201/1099511627776), 1),
  (.pair 3 true, (5222903/32768)),
  (.tangent 5 (137438953473/137438953472), 1),
  (.pair 4 true, (366465/65536)),
  (.tangent 6 (981706810515/1099511627776), 1),
  (.north 1 true, (98185/32768)),
  (.tangent 7 (595568798375/274877906944), (38229/65536)),
  (.tangent 7 (320690891433/137438953472), (27307/65536)),
  (.pair 5 true, (22257613/65536)),
  (.tangent 8 (45812984491/68719476736), 1),
  (.north 2 true, (12515/32768)),
  (.tangent 9 2, 1),
  (.north 3 true, (12556161/65536)),
  (.product 0 0 0, (24500553/65536)),
  (.product 0 2 0, (1097845/16384)),
  (.product 0 2 1, (10372451/32768)),
  (.product 1 0 1, (12195381/65536)),
  (.product 1 2 0, (12195381/65536)),
  (.product 3 0 0, (5222903/16384)),
  (.product 3 1 0, (5222903/16384)),
  (.product 3 2 1, (5222903/16384)),
  (.product 4 0 0, (732929/65536)),
  (.product 4 1 0, (732929/65536)),
  (.product 4 2 1, (732929/65536)),
  (.product 5 0 1, (44515227/65536)),
  (.product 5 1 0, (43782297/65536)),
  (.product 5 1 1, (732929/65536)),
  (.product 5 2 0, (3708749/16384)),
  (.product 5 2 1, (29680231/65536)),
  (.supportLower 1 0, (108117/16384)),
  (.supportLower 2 0, (3821627/32768)),
  (.firstMoment 15, (26751/65536))]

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

private def address : List (Fin 7 × Bool) := [(1, false), (4, false), (3, true), (2, true), (1, false), (5, false), (6, true)]
private def stage0 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 1 false = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 4 false = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 3 true = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 2 true = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 1 false = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 5 false = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 6 true = stage7 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq] <;> rfl

theorem cert0 : StrictOnBlock .g6 (boxAt [(1, false), (4, false), (3, true), (2, true), (1, false), (5, false), (6, true)]) := by
  change StrictOnBlock .g6 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert0

end
end FivePointEnergy.Tasks.G6.Batches.g6_root0_1133131.DualReplacement
