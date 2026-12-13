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

private def box : Block := ![⟨85899345920/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(26430567975 / 17179869184 : ℚ), (8858221917 / 68719476736 : ℚ), (0 / 1 : ℚ), (167608479843 / 68719476736 : ℚ), (14372701013 / 68719476736 : ℚ), (0 / 1 : ℚ), (13743895347 / 17179869184 : ℚ), (7635497415 / 4294967296 : ℚ), (0 / 1 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (26430567975 / 34359738368 : ℚ), (0 / 1 : ℚ), (15084763185 / 68719476736 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-20615843021 / 34359738368 : ℚ), (-4042322161 / 8589934592 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-20615843021 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-68111055043635711937 / 295147905179352825856 : ℚ), (-162606593388560147243 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (-3303820997 / 8589934592 : ℚ), (-40226035163 / 34359738368 : ℚ), (0 / 1 : ℚ), (-68111055043635711937 / 295147905179352825856 : ℚ), (-185190842469518605051 / 590295810358705651712 : ℚ), (-4042322161 / 8589934592 : ℚ), (-954437177 / 8589934592 : ℚ), (-45812984491 / 68719476736 : ℚ), (-45812984491 / 68719476736 : ℚ), (-19676527014438391717 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-954437177 / 8589934592 : ℚ)]
private def hi : Fin 50 → ℚ := ![(61083979321 / 17179869184 : ℚ), (14246720787 / 8589934592 : ℚ), (9103862303 / 8589934592 : ℚ), (190300089423 / 68719476736 : ℚ), (54975581389 / 17179869184 : ℚ), (186916976723 / 68719476736 : ℚ), (152709948303 / 68719476736 : ℚ), (268090798131 / 68719476736 : ℚ), (30541989661 / 68719476736 : ℚ), (152709948303 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (40226035163 / 34359738368 : ℚ), (0 / 1 : ℚ), (3303820997 / 8589934592 : ℚ), (45812984491 / 68719476736 : ℚ), (-22906492245 / 34359738368 : ℚ), (954437177 / 8589934592 : ℚ), (0 / 1 : ℚ), (4042322161 / 8589934592 : ℚ), (-53448481905 / 68719476736 : ℚ), (-22906492245 / 34359738368 : ℚ), (45812984491 / 68719476736 : ℚ), (954437177 / 8589934592 : ℚ), (1842874725056939657033 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (3153289585690005469 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-806257692134682667425 / 4722366482869645213696 : ℚ), (-605431600350282853875 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (3153289585690005469 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (20615843021 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (425012983466514406441 / 1180591620717411303424 : ℚ), (4042322161 / 8589934592 : ℚ), (185190842469518605051 / 590295810358705651712 : ℚ), (20615843021 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (263424660819/137438953472), 1),
  (.pair 0 true, (921861/32768)),
  (.tangent 1 (1718464716357/1099511627776), 1),
  (.pair 1 true, (998777/65536)),
  (.tangent 2 (27311586909/137438953472), 1),
  (.tangent 3 (167608479843/68719476736), 1),
  (.north 0 true, (2105011/65536)),
  (.tangent 4 (234275026569/137438953472), 1),
  (.pair 3 true, (1296283/65536)),
  (.tangent 5 (1682252790507/1099511627776), (59013/65536)),
  (.tangent 5 (934584883615/549755813888), (6523/65536)),
  (.pair 4 true, (971573/65536)),
  (.tangent 6 (1563749870613/1099511627776), (3237/4096)),
  (.tangent 6 (207685529691/137438953472), (859/4096)),
  (.north 1 true, (783611/65536)),
  (.tangent 7 (1123266508611/549755813888), 1),
  (.pair 5 true, (2233979/65536)),
  (.tangent 8 (213793927627/1099511627776), 1),
  (.north 2 false, (65/32768)),
  (.tangent 9 (1954687338273/1099511627776), (20725/65536)),
  (.tangent 9 (513105426297/274877906944), (44811/65536)),
  (.north 3 true, (1629587/65536)),
  (.product 0 0 0, (921861/16384)),
  (.product 0 2 0, (921861/16384)),
  (.product 1 0 1, (1997555/65536)),
  (.product 1 2 0, (1997555/65536)),
  (.product 3 0 0, (1898367/65536)),
  (.product 3 0 1, (694199/65536)),
  (.product 3 1 0, (1296283/32768)),
  (.product 3 2 0, (1296283/32768)),
  (.product 4 0 0, (971573/32768)),
  (.product 4 1 0, (971573/32768)),
  (.product 4 2 1, (971573/32768)),
  (.product 5 0 1, (2221219/32768)),
  (.product 5 1 1, (2064593/32768)),
  (.product 5 2 1, (4467959/65536)),
  (.supportLower 2 0, (10327/1024)),
  (.firstMoment 15, (2057/65536))]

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

private def address : List (Fin 7 × Bool) := [(1, false), (4, false), (3, true), (2, false), (5, false), (0, true), (6, false), (3, true), (4, false)]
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
private def stage4 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 2 false = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 5 false = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨85899345920/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 0 true = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨85899345920/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage7_eq : child stage6 6 false = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨85899345920/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage8_eq : child stage7 3 true = stage8 := by
  exact blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨85899345920/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage9_eq : child stage8 4 false = stage9 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq] <;> rfl

theorem cert17 : StrictOnBlock .g4 (boxAt [(1, false), (4, false), (3, true), (2, false), (5, false), (0, true), (6, false), (3, true), (4, false)]) := by
  change StrictOnBlock .g4 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert17

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1133131.DualReplacement
