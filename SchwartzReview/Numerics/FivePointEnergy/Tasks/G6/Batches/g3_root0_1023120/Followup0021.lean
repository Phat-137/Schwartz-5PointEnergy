module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

public import FivePointEnergy.Tasks.G6.GeometryDual.CubicIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
import FivePointEnergy.Tasks.G6.GeometryDual.PairSquare
public import FivePointEnergy.Tasks.G6.Batches.g3_root0_1023120.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g3_root0_1023120 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g3_root0_1023120.FollowupDual
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(0 / 1 : ℚ), (0 / 1 : ℚ), (53606718319 / 34359738368 : ℚ), (173918446143 / 68719476736 : ℚ), (64138178285 / 34359738368 : ℚ), (0 / 1 : ℚ), (13743895347 / 17179869184 : ℚ), (18325193795 / 34359738368 : ℚ), (13743895347 / 17179869184 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (14283788545 / 17179869184 : ℚ), (0 / 1 : ℚ), (18239746335 / 68719476736 : ℚ), (-1 / 1 : ℚ), (-45812984491 / 68719476736 : ℚ), (-20615843021 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-20615843021 / 34359738368 : ℚ), (0 / 1 : ℚ), (22906492245 / 34359738368 : ℚ), (-20615843021 / 34359738368 : ℚ), (-37071052013 / 34359738368 : ℚ), (0 / 1 : ℚ), (-259635212605665793287 / 1180591620717411303424 : ℚ), (-37071052013 / 34359738368 : ℚ), (0 / 1 : ℚ), (-259635212605665793287 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-259635212605665793287 / 1180591620717411303424 : ℚ), (524707386970245140025 / 1180591620717411303424 : ℚ), (-2098829547972606529081 / 4722366482869645213696 : ℚ), (-19676527014438391717 / 295147905179352825856 : ℚ), (-45812984491 / 68719476736 : ℚ), (-45812984491 / 68719476736 : ℚ), (-19676527014438391717 / 295147905179352825856 : ℚ), (-45812984491 / 68719476736 : ℚ), (0 / 1 : ℚ), (-19676527014438391717 / 295147905179352825856 : ℚ)]
private def hi : Fin 50 → ℚ := ![(66856065833 / 68719476736 : ℚ), (66856065833 / 68719476736 : ℚ), (239659676987 / 68719476736 : ℚ), (46953703715 / 17179869184 : ℚ), (4 / 1 : ℚ), (186916976723 / 68719476736 : ℚ), (152709948303 / 68719476736 : ℚ), (130651844659 / 34359738368 : ℚ), (152709948303 / 68719476736 : ℚ), (152709948303 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (37071052013 / 34359738368 : ℚ), (0 / 1 : ℚ), (12593965347 / 34359738368 : ℚ), (-22906492245 / 34359738368 : ℚ), (0 / 1 : ℚ), (954437177 / 8589934592 : ℚ), (-22906492245 / 34359738368 : ℚ), (45812984491 / 68719476736 : ℚ), (954437177 / 8589934592 : ℚ), (45812984491 / 68719476736 : ℚ), (1 / 1 : ℚ), (954437177 / 8589934592 : ℚ), (-327191491535262333525 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (12020148733026505419 / 295147905179352825856 : ℚ), (-327191491535262333525 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (12020148733026505419 / 295147905179352825856 : ℚ), (1698335530936623330383 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (12020148733026505419 / 295147905179352825856 : ℚ), (1 / 1 : ℚ), (0 / 1 : ℚ), (425012983466514406441 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (425012983466514406441 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (45812984491 / 68719476736 : ℚ), (425012983466514406441 / 1180591620717411303424 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (467992460831/1099511627776), 1),
  (.pair 0 true, (35619/65536)),
  (.tangent 1 (66856065833/137438953472), (15039/32768)),
  (.tangent 1 (601704592497/1099511627776), (17729/32768)),
  (.pair 1 true, (53209/65536)),
  (.tangent 2 (561299986901/274877906944), (21989/32768)),
  (.tangent 2 (2377646187953/1099511627776), (10779/32768)),
  (.pair 2 true, (852563/65536)),
  (.tangent 3 (173918446143/68719476736), 1),
  (.north 0 true, (282417/32768)),
  (.tangent 4 (1246113178121/549755813888), 1),
  (.pair 3 true, (63133/4096)),
  (.tangent 5 (934584883615/1099511627776), (33899/65536)),
  (.tangent 5 (560750930169/549755813888), (31637/65536)),
  (.pair 4 true, (86111/32768)),
  (.tangent 6 (317636692467/274877906944), (1975/32768)),
  (.tangent 6 (1368281136783/1099511627776), (30793/32768)),
  (.north 1 true, (75487/16384)),
  (.tangent 7 (74488519227/34359738368), 1),
  (.pair 5 true, (924017/65536)),
  (.tangent 8 (1954687338273/1099511627776), 1),
  (.north 2 true, (310689/32768)),
  (.tangent 9 (1368281136783/1099511627776), 1),
  (.north 3 true, (304475/65536)),
  (.product 0 0 1, (35619/32768)),
  (.product 0 2 0, (35619/32768)),
  (.product 1 0 1, (106417/65536)),
  (.product 1 2 0, (106417/65536)),
  (.product 2 0 0, (1527471/65536)),
  (.product 2 0 1, (177655/65536)),
  (.product 2 2 0, (1705125/65536)),
  (.product 3 0 1, (63133/2048)),
  (.product 3 1 0, (63133/2048)),
  (.product 3 2 0, (346781/32768)),
  (.product 4 0 1, (344443/65536)),
  (.product 4 1 0, (344443/65536)),
  (.product 4 2 0, (344443/65536)),
  (.product 5 0 1, (1848035/65536)),
  (.product 5 1 0, (187949/8192)),
  (.product 5 1 1, (344443/65536)),
  (.product 5 2 0, (1424775/65536))]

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

private def address : List (Fin 7 × Bool) := [(0, true), (5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false)]
private def stage0 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨90194313216/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 0 true = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨90194313216/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 5 false = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨90194313216/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 6 true = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 0 false = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 1 false = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 2 true = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 4 false = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨90194313216/68719476736, 100931731456/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 3 false = stage8 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq] <;> rfl

theorem cert21 : StrictOnBlock .g3 (boxAt [(0, true), (5, false), (6, true), (0, false), (1, false), (2, true), (4, false), (3, false)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert21

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1023120.FollowupDual
