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

private def box : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(11358887805 / 68719476736 : ℚ), (0 / 1 : ℚ), (80690664125 / 34359738368 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (123221130699 / 68719476736 : ℚ), (11584892629 / 17179869184 : ℚ), (0 / 1 : ℚ), (105722271901 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (58812155601 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-53634713551 / 68719476736 : ℚ), (-61083979321 / 68719476736 : ℚ), (-7108911387 / 68719476736 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (16659267087 / 68719476736 : ℚ), (56871291091 / 68719476736 : ℚ), (-7929170393 / 34359738368 : ℚ), (-1984484401387 / 2199023255552 : ℚ), (0 / 1 : ℚ), (-70430268031267264245 / 4722366482869645213696 : ℚ), (-37 / 32 : ℚ), (0 / 1 : ℚ), (-9907321135 / 68719476736 : ℚ), (979767408119262004287 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (-78556837417585156055 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-61083979321 / 68719476736 : ℚ), (-11453246123 / 34359738368 : ℚ), (-1016758469016197567081 / 2361183241434822606848 : ℚ), (-4070457305164547569671 / 4722366482869645213696 : ℚ), (-90814740062233636339 / 1180591620717411303424 : ℚ), (-18957097031 / 34359738368 : ℚ), (0 / 1 : ℚ), (-954437177 / 8589934592 : ℚ)]
private def hi : Fin 50 → ℚ := ![(91766362585 / 68719476736 : ℚ), (144043834229 / 68719476736 : ℚ), (14207322135 / 4294967296 : ℚ), (157253595741 / 68719476736 : ℚ), (15 / 4 : ℚ), (61140023957 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (272332741139 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (152709948303 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (37 / 32 : ℚ), (0 / 1 : ℚ), (9907321135 / 68719476736 : ℚ), (-7635497415 / 17179869184 : ℚ), (-20113017581 / 34359738368 : ℚ), (11453246123 / 34359738368 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (18957097031 / 34359738368 : ℚ), (66637068351 / 68719476736 : ℚ), (954437177 / 8589934592 : ℚ), (-449060062062013271415 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (113470987378754709605 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (113470987378754709605 / 2361183241434822606848 : ℚ), (701412590147 / 1099511627776 : ℚ), (0 / 1 : ℚ), (9455915615721835895 / 590295810358705651712 : ℚ), (53634713551 / 68719476736 : ℚ), (0 / 1 : ℚ), (131176846754014531129 / 1180591620717411303424 : ℚ), (-127201790778583080105 / 1180591620717411303424 : ℚ), (-1143853277567451670871 / 2361183241434822606848 : ℚ), (10931403897122314771 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (66637068351 / 68719476736 : ℚ), (7929170393 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (51562625195/68719476736), (18459/65536)),
  (.tangent 0 (226352369475/274877906944), (47077/65536)),
  (.pair 0 true, (126945/65536)),
  (.tangent 1 (1008306839603/1099511627776), (7977/16384)),
  (.tangent 1 (144043834229/137438953472), (8407/16384)),
  (.pair 1 true, (191315/65536)),
  (.tangent 2 (678493225955/274877906944), 1),
  (.pair 2 true, (598939/32768)),
  (.tangent 3 2, 1),
  (.north 0 true, (480881/65536)),
  (.tangent 4 (15/8), 1),
  (.pair 3 true, (675/64)),
  (.tangent 6 (126973056153/68719476736), (33007/65536)),
  (.tangent 6 (130724981607/68719476736), (32529/65536)),
  (.north 1 true, (675/64)),
  (.tangent 7 (1048696075997/549755813888), (54653/65536)),
  (.tangent 7 (2323385322617/1099511627776), (10883/65536)),
  (.pair 5 true, (725/64)),
  (.tangent 8 (549755813889/549755813888), (13247/32768)),
  (.tangent 8 (1282763565741/1099511627776), (19521/32768)),
  (.north 2 true, (29863/8192)),
  (.tangent 9 (1057222719017/549755813888), 1),
  (.north 3 true, (727101/65536)),
  (.product 0 0 0, (253891/65536)),
  (.product 0 2 0, (253891/65536)),
  (.product 1 0 0, (191315/32768)),
  (.product 1 2 0, (191315/32768)),
  (.product 2 0 0, (598939/16384)),
  (.product 2 2 0, (598939/16384)),
  (.product 3 0 0, (217287/65536)),
  (.product 3 0 1, (1165113/65536)),
  (.product 3 1 0, (675/32)),
  (.product 3 2 0, (675/32)),
  (.product 5 0 0, (725/32)),
  (.product 5 1 0, (725/32)),
  (.product 5 2 0, (1461851/65536)),
  (.product 5 2 1, (22949/65536))]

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

private def address : List (Fin 7 × Bool) := [(0, false), (5, false), (6, true), (1, false), (0, false), (2, false), (2, false), (5, true), (6, true)]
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
private def stage9 : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736, 68719476736/68719476736⟩]
private theorem stage9_eq : child stage8 6 true = stage9 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq] <;> rfl

theorem cert26 : StrictOnBlock .g3 (boxAt [(0, false), (5, false), (6, true), (1, false), (0, false), (2, false), (2, false), (5, true), (6, true)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert26

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1023120.FollowupDual
