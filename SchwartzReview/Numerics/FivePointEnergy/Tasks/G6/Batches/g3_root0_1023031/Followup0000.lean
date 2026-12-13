module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

public import FivePointEnergy.Tasks.G6.GeometryDual.CubicIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
import FivePointEnergy.Tasks.G6.GeometryDual.PairSquare
public import FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031.FollowupDual
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (56866275985 / 34359738368 : ℚ), (18325193795 / 34359738368 : ℚ), (13743895347 / 17179869184 : ℚ), (25524377073 / 17179869184 : ℚ), (2 / 1 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (18875736099 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-45812984491 / 68719476736 : ℚ), (-20615843021 / 34359738368 : ℚ), (-3 / 2 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-45812984491 / 68719476736 : ℚ), (22906492245 / 34359738368 : ℚ), (-20615843021 / 34359738368 : ℚ), (-13 / 8 : ℚ), (0 / 1 : ℚ), (-319215760114511814649 / 1180591620717411303424 : ℚ), (-39 / 16 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-595568798383 / 549755813888 : ℚ), (0 / 1 : ℚ), (-319215760114511814649 / 1180591620717411303424 : ℚ), (224874594415819345725 / 590295810358705651712 : ℚ), (-1399219698663675347551 / 4722366482869645213696 : ℚ), (-151790351239513419659 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-45812984491 / 68719476736 : ℚ), (-19676527014438391717 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-151790351239513419659 / 590295810358705651712 : ℚ)]
private def hi : Fin 50 → ℚ := ![(23496358999 / 17179869184 : ℚ), (30209604427 / 17179869184 : ℚ), (36080183065 / 17179869184 : ℚ), (49843740637 / 17179869184 : ℚ), (4 / 1 : ℚ), (130651844659 / 34359738368 : ℚ), (152709948303 / 68719476736 : ℚ), (33268953023 / 8589934592 : ℚ), (196341362103 / 68719476736 : ℚ), (152709948303 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (13 / 8 : ℚ), (0 / 1 : ℚ), (15484002269 / 34359738368 : ℚ), (-22906492245 / 34359738368 : ℚ), (0 / 1 : ℚ), (954437177 / 8589934592 : ℚ), (-9817068105 / 17179869184 : ℚ), (30541989661 / 68719476736 : ℚ), (7362801079 / 17179869184 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (954437177 / 8589934592 : ℚ), (-432376902570410052255 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (14778507414285954613 / 295147905179352825856 : ℚ), (-185304386815890022395 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (114005628613431648251 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (14778507414285954613 / 295147905179352825856 : ℚ), (3 / 2 : ℚ), (0 / 1 : ℚ), (7027331076653313983 / 147573952589676412928 : ℚ), (45812984491 / 68719476736 : ℚ), (0 / 1 : ℚ), (425012983466514406441 / 1180591620717411303424 : ℚ), (137438953473 / 137438953472 : ℚ), (30541989661 / 68719476736 : ℚ), (7027331076653313983 / 147573952589676412928 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.pair 0 false, (18319/65536)),
  (.tangent 1 (90628813281/274877906944), 1),
  (.pair 1 true, (5343/16384)),
  (.tangent 2 (396882013715/274877906944), (2157/4096)),
  (.tangent 2 (108240549195/68719476736), (1939/4096)),
  (.pair 2 true, (446749/65536)),
  (.tangent 3 2, 1),
  (.north 0 true, 12),
  (.tangent 4 (1312723803195/549755813888), 1),
  (.pair 3 true, (1121007/65536)),
  (.tangent 5 (46406856511/34359738368), 1),
  (.pair 4 true, (179323/32768)),
  (.tangent 6 (537539018019/549755813888), (15607/65536)),
  (.tangent 6 (1172812402953/1099511627776), (49929/65536)),
  (.north 1 true, (53797/16384)),
  (.tangent 7 (531430620087/274877906944), (23/4096)),
  (.tangent 7 (143111037265/68719476736), (4073/4096)),
  (.pair 5 true, (426011/32768)),
  (.tangent 8 (333780315575/137438953472), (34833/65536)),
  (.tangent 8 (2729144933231/1099511627776), (30703/65536)),
  (.north 2 true, (591909/32768)),
  (.tangent 9 (537539018019/549755813888), (15607/65536)),
  (.tangent 9 (1172812402953/1099511627776), (49929/65536)),
  (.north 3 true, (53797/16384)),
  (.product 0 0 3, (18319/32768)),
  (.product 0 2 3, (18319/32768)),
  (.product 1 0 1, (42745/65536)),
  (.product 2 0 1, (446749/32768)),
  (.product 2 2 0, (586431/16384)),
  (.product 2 2 3, (726113/32768)),
  (.product 3 0 1, (104191/65536)),
  (.product 3 1 0, (1121007/32768)),
  (.product 3 2 0, (1121007/32768)),
  (.product 4 0 1, (179323/16384)),
  (.product 4 1 0, (179323/16384)),
  (.product 4 2 0, (179323/16384)),
  (.product 5 0 1, (1704045/65536)),
  (.product 5 1 0, (628107/65536)),
  (.product 5 1 1, (537969/32768)),
  (.product 5 2 0, (1704045/65536))]

private theorem arithmetic : Rules.check witnesses .cubic box lo hi objective 51 = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g3 box := by
  intro x hx _
  have h : ((51 : ℚ) : ℝ) < dot (fun i => (objective i : ℝ)) (values x) :=
    Rules.sound (m := .cubic) hx (valueBounds x hx) arithmetic
  rw [PotentialId.tbpEnergy_eq, Cubic.energy_eq]
  change ((51 : ℚ) : ℝ) < dot (fun i => (sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)] i : ℝ)) (values x) at h
  rw [dot_sparseFast] at h
  norm_num [values, CubicIntervals.values, CubicIntervals.slots, CubicIntervals.Slot.value, add_assoc] at h ⊢
  exact h

private def address : List (Fin 7 × Bool) := [(3, true), (4, false), (5, true), (6, true), (1, false), (2, true)]
private def stage0 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 3 true = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 4 false = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 5 true = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 6 true = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 1 false = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 2 true = stage6 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq] <;> rfl

theorem cert0 : StrictOnBlock .g3 (boxAt [(3, true), (4, false), (5, true), (6, true), (1, false), (2, true)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert0

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031.FollowupDual
