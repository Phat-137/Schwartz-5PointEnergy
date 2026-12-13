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

private def box : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(11358887805 / 68719476736 : ℚ), (0 / 1 : ℚ), (163251950893 / 68719476736 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (123221130699 / 68719476736 : ℚ), (10907853449 / 34359738368 : ℚ), (0 / 1 : ℚ), (16361780175 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (58812155601 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-53634713551 / 68719476736 : ℚ), (-61083979321 / 68719476736 : ℚ), (-7108911387 / 68719476736 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (5286113595 / 17179869184 : ℚ), (22906492245 / 34359738368 : ℚ), (-17997958193 / 34359738368 : ℚ), (-1984484401387 / 2199023255552 : ℚ), (0 / 1 : ℚ), (-70430268031267264245 / 4722366482869645213696 : ℚ), (-37 / 32 : ℚ), (0 / 1 : ℚ), (-9907321135 / 68719476736 : ℚ), (310887735273701495595 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-178311551592355309055 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-61083979321 / 68719476736 : ℚ), (-11453246123 / 34359738368 : ℚ), (-2457166300091190537541 / 4722366482869645213696 : ℚ), (-3874762242366327607261 / 4722366482869645213696 : ℚ), (-206135044895893335739 / 1180591620717411303424 : ℚ), (-45812984491 / 68719476736 : ℚ), (0 / 1 : ℚ), (-206135044895893335739 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(91766362585 / 68719476736 : ℚ), (144043834229 / 68719476736 : ℚ), (242429821095 / 68719476736 : ℚ), (157253595741 / 68719476736 : ℚ), (15 / 4 : ℚ), (72456600341 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (271718390773 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (30805282675 / 17179869184 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (37 / 32 : ℚ), (0 / 1 : ℚ), (9907321135 / 68719476736 : ℚ), (-7635497415 / 17179869184 : ℚ), (-20113017581 / 34359738368 : ℚ), (11453246123 / 34359738368 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (45812984491 / 68719476736 : ℚ), (63433363141 / 68719476736 : ℚ), (-3554455693 / 34359738368 : ℚ), (-449060062062013271415 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (113470987378754709605 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (113470987378754709605 / 2361183241434822606848 : ℚ), (1695080426167 / 2199023255552 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (53634713551 / 68719476736 : ℚ), (0 / 1 : ℚ), (131176846754014531129 / 1180591620717411303424 : ℚ), (-40362106690018856925 / 295147905179352825856 : ℚ), (-460718681242725159345 / 1180591620717411303424 : ℚ), (127945889940967643691 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (63433363141 / 68719476736 : ℚ), (17997958193 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (306759844255/274877906944), 1),
  (.pair 0 true, (61215/16384)),
  (.tangent 1 (720219171145/1099511627776), (7817/32768)),
  (.tangent 1 (432131502687/549755813888), (24951/32768)),
  (.pair 1 true, (56311/32768)),
  (.tangent 2 (692596738673/274877906944), 1),
  (.pair 2 true, (1248195/65536)),
  (.tangent 3 2, (40969/65536)),
  (.tangent 3 (2218837897821/1099511627776), (24567/65536)),
  (.north 0 true, (791769/65536)),
  (.tangent 4 (105/64), (3053/32768)),
  (.tangent 4 (15/8), (29715/32768)),
  (.pair 3 true, (676107/65536)),
  (.tangent 5 (72456600341/274877906944), 1),
  (.pair 4 true, (13661/65536)),
  (.tangent 6 (126973056153/68719476736), (5741/8192)),
  (.tangent 6 (130724981607/68719476736), (2451/8192)),
  (.north 1 true, (683263/65536)),
  (.tangent 7 (293534097671/137438953472), 1),
  (.pair 5 true, (448403/32768)),
  (.tangent 8 (183251937963/137438953472), (27465/32768)),
  (.tangent 8 (1649267441667/1099511627776), (5303/32768)),
  (.north 2 true, (182275/32768)),
  (.tangent 9 (90723250075/68719476736), 1),
  (.north 3 true, (21417/4096)),
  (.product 0 0 0, (489721/65536)),
  (.product 0 2 0, (489721/65536)),
  (.product 1 0 0, (56311/16384)),
  (.product 1 2 0, (56311/16384)),
  (.product 2 0 0, (530169/16384)),
  (.product 2 2 0, (1248195/32768)),
  (.product 3 0 0, (106881/16384)),
  (.product 3 0 1, (924691/65536)),
  (.product 3 1 0, (1352215/65536)),
  (.product 3 2 0, (1352215/65536)),
  (.product 4 0 0, (13661/32768)),
  (.product 4 1 0, (13661/32768)),
  (.product 4 2 0, (13661/32768)),
  (.product 5 0 0, (448403/16384)),
  (.product 5 1 0, (1769327/65536)),
  (.product 5 1 1, (12143/32768)),
  (.product 5 2 0, (960291/65536)),
  (.product 5 2 1, (833321/65536))]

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

private def address : List (Fin 7 × Bool) := [(0, false), (5, false), (6, true), (1, false), (0, false), (2, false), (2, false), (5, true), (6, false)]
private def stage0 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 0 false = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 5 false = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 6 true = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 1 false = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 0 false = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 2 false = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 2 false = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 5 true = stage8 := by
  exact blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage9_eq : child stage8 6 false = stage9 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq] <;> rfl

theorem cert25 : StrictOnBlock .g3 (boxAt [(0, false), (5, false), (6, true), (1, false), (0, false), (2, false), (2, false), (5, true), (6, false)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert25

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1023120.FollowupDual
