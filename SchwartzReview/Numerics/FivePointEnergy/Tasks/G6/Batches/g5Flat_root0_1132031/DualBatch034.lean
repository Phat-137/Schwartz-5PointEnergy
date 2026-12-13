module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.FlatIntervals
public import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1132031.Base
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
open FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1132031 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1132031.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨85899345920/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(26430567975 / 17179869184 : ℚ), (131071925889 / 68719476736 : ℚ), (0 / 1 : ℚ), (167608479843 / 68719476736 : ℚ), (19249153145 / 68719476736 : ℚ), (0 / 1 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (16169288643 / 68719476736 : ℚ), (0 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (26430567975 / 34359738368 : ℚ), (0 / 1 : ℚ), (15084763185 / 68719476736 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-20615843021 / 34359738368 : ℚ), (3272356035 / 8589934592 : ℚ), (0 / 1 : ℚ), (-60634832415 / 68719476736 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-68111055043635711937 / 295147905179352825856 : ℚ), (86490228621468979125 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (-200326632482253217755 / 590295810358705651712 : ℚ), (-40226035163 / 34359738368 : ℚ), (0 / 1 : ℚ), (-3303820997 / 8589934592 : ℚ), (0 / 1 : ℚ), (-52357696561 / 68719476736 : ℚ), (-57872138278040692455 / 590295810358705651712 : ℚ), (-45812984491 / 68719476736 : ℚ), (-1 / 1 : ℚ), (-236118324152644857583 / 1180591620717411303424 : ℚ), (-54975581389 / 68719476736 : ℚ), (0 / 1 : ℚ), (-694465659275853477045 / 2361183241434822606848 : ℚ)]
private def hi : Fin 50 → ℚ := ![(61083979321 / 17179869184 : ℚ), (121580612687 / 34359738368 : ℚ), (38764833031 / 17179869184 : ℚ), (190300089423 / 68719476736 : ℚ), (31814572563 / 8589934592 : ℚ), (54975581389 / 17179869184 : ℚ), (152709948303 / 68719476736 : ℚ), (271060158237 / 68719476736 : ℚ), (45812984491 / 34359738368 : ℚ), (183251937963 / 68719476736 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (40226035163 / 34359738368 : ℚ), (0 / 1 : ℚ), (3303820997 / 8589934592 : ℚ), (45812984491 / 68719476736 : ℚ), (-22906492245 / 34359738368 : ℚ), (954437177 / 8589934592 : ℚ), (54975581389 / 68719476736 : ℚ), (52357696561 / 68719476736 : ℚ), (-22906492245 / 68719476736 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (1842874725056939657033 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (3153289585690005469 / 73786976294838206464 : ℚ), (2211449670060282381407 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-345539010914864000325 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (37839475024976244631 / 295147905179352825856 : ℚ), (2518595457557965237999 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (1250038186672282325715 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (20615843021 / 34359738368 : ℚ), (0 / 1 : ℚ), (52357696561 / 68719476736 : ℚ), (60634832415 / 68719476736 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := FlatIntervals.values

private theorem bounds_checked : FlatIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  FlatIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (123048977573/68719476736), 1),
  (.pair 0 true, (1730147/65536)),
  (.tangent 1 (2657597311649/1099511627776), 1),
  (.pair 1 true, (4772931/32768)),
  (.tangent 2 (348883497279/274877906944), (34913/65536)),
  (.tangent 2 (193824165155/137438953472), (30623/65536)),
  (.pair 2 false, (579747/65536)),
  (.tangent 3 (340889862081/137438953472), (13679/16384)),
  (.tangent 3 (687452626557/274877906944), (2705/16384)),
  (.north 0 true, (10831893/65536)),
  (.tangent 4 (1484323587115/1099511627776), (3025/8192)),
  (.tangent 4 (859795507237/549755813888), (5167/8192)),
  (.tangent 5 (384829069723/274877906944), (37543/65536)),
  (.tangent 5 (54975581389/34359738368), (27993/65536)),
  (.tangent 6 (733007751849/549755813888), (17629/65536)),
  (.tangent 6 (1563749870613/1099511627776), (47907/65536)),
  (.north 1 false, (94947/16384)),
  (.tangent 7 (813180474711/549755813888), (2377/32768)),
  (.tangent 7 (1897421107659/1099511627776), (30391/32768)),
  (.pair 5 true, (1170643/65536)),
  (.tangent 8 (355724350161/549755813888), 1),
  (.north 2 false, (1580959/65536)),
  (.tangent 9 (916259689815/549755813888), 1),
  (.north 3 true, (889995/65536)),
  (.product 0 2 0, (1730147/32768)),
  (.product 1 0 0, (4772931/16384)),
  (.product 1 2 0, (4772931/16384)),
  (.product 2 0 3, (579747/32768)),
  (.product 2 2 3, (579747/32768)),
  (.product 5 0 0, (2341287/65536)),
  (.product 5 2 0, (1357033/65536)),
  (.product 5 2 1, (984253/65536)),
  (.supportLower 0 (25/16), (3822477/32768))]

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

private def address : List (Fin 7 × Bool) := [(1, false), (3, false), (2, false), (0, true), (4, false), (3, true)]
private def stage0 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 :=
  blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 1 false = stage1 :=
  blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 3 false = stage2 :=
  blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 2 false = stage3 :=
  blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨85899345920/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 0 true = stage4 :=
  blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨85899345920/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 4 false = stage5 :=
  blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨85899345920/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 3 true = stage6 :=
  blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq] <;> rfl

theorem cert34 : StrictOnBlock .g5Flat (boxAt [(1, false), (3, false), (2, false), (0, true), (4, false), (3, true)]) := by
  change StrictOnBlock .g5Flat (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert34

end
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1132031.DualReplacement
