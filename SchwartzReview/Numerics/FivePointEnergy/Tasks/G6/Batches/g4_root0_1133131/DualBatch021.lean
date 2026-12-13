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

private def box : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(26817356775 / 17179869184 : ℚ), (0 / 1 : ℚ), (64980518337 / 68719476736 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (155842460061 / 68719476736 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (26817356775 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-1 / 1 : ℚ), (-65970697667 / 68719476736 : ℚ), (0 / 1 : ℚ), (-20615843021 / 34359738368 : ℚ), (-16915563505 / 68719476736 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-7542381593 / 34359738368 : ℚ), (-329853488335 / 274877906944 : ℚ), (0 / 1 : ℚ), (-155492554925767912453 / 1180591620717411303424 : ℚ), (-84577817525 / 274877906944 : ℚ), (0 / 1 : ℚ), (-7542381593 / 34359738368 : ℚ), (-3626777458881270919463 / 4722366482869645213696 : ℚ), (-26178848281 / 68719476736 : ℚ), (-19676527014438391717 / 295147905179352825856 : ℚ), (-929942938209925608445 / 4722366482869645213696 : ℚ), (-54975581389 / 68719476736 : ℚ), (-954437177 / 8589934592 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (316169835735837989115 / 2361183241434822606848 : ℚ)]
private def hi : Fin 50 → ℚ := ![(262959081711 / 68719476736 : ℚ), (55709866159 / 68719476736 : ℚ), (2 / 1 : ℚ), (41902119961 / 17179869184 : ℚ), (54975581389 / 17179869184 : ℚ), (4 / 1 : ℚ), (152709948303 / 68719476736 : ℚ), (8002588637 / 2147483648 : ℚ), (52861135951 / 34359738368 : ℚ), (57690424915 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (5 / 4 : ℚ), (0 / 1 : ℚ), (7542381593 / 34359738368 : ℚ), (54975581389 / 68719476736 : ℚ), (0 / 1 : ℚ), (954437177 / 8589934592 : ℚ), (-3272356035 / 4294967296 : ℚ), (26178848281 / 68719476736 : ℚ), (-15858340785 / 68719476736 : ℚ), (0 / 1 : ℚ), (54975581389 / 68719476736 : ℚ), (-19937132139 / 34359738368 : ℚ), (274877906945 / 274877906944 : ℚ), (0 / 1 : ℚ), (7198729395479682961 / 295147905179352825856 : ℚ), (-87755939285419387125 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (20615843021 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (1115931525855293842835 / 4722366482869645213696 : ℚ), (1439197404342398242309 / 4722366482869645213696 : ℚ), (20615843021 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (1013845071411/549755813888), (46523/65536)),
  (.tangent 0 (2183379797433/1099511627776), (19013/65536)),
  (.pair 0 true, (1250693/65536)),
  (.tangent 1 (55709866159/549755813888), 1),
  (.pair 1 false, (511727/65536)),
  (.tangent 2 (1027053192641/549755813888), 1),
  (.pair 2 true, (74829/4096)),
  (.tangent 3 (587467721853/274877906944), 1),
  (.north 0 true, (2047013/65536)),
  (.tangent 4 (494780232501/274877906944), 1),
  (.pair 3 true, (127103/8192)),
  (.tangent 5 (5/4), 1),
  (.tangent 6 (763549741515/549755813888), (59275/65536)),
  (.tangent 6 (1679809431333/1099511627776), (6261/65536)),
  (.north 1 true, (106271/32768)),
  (.tangent 7 (2593719737299/1099511627776), 1),
  (.pair 5 true, (2929197/65536)),
  (.tangent 8 (52861135951/34359738368), 1),
  (.north 2 true, (1282839/65536)),
  (.tangent 9 (634594674065/1099511627776), 1),
  (.north 3 false, (14425/2048)),
  (.product 0 0 0, (2501387/65536)),
  (.product 0 2 0, (2299945/65536)),
  (.product 0 2 1, (100721/32768)),
  (.product 1 0 2, (511727/32768)),
  (.product 1 2 3, (511727/32768)),
  (.product 2 0 1, (2394529/65536)),
  (.product 2 2 0, (325927/16384)),
  (.product 2 2 1, (1090821/65536)),
  (.product 3 0 0, (127103/4096)),
  (.product 3 1 0, (127103/4096)),
  (.product 3 2 1, (127103/4096)),
  (.product 5 0 1, (1071565/16384)),
  (.product 5 1 1, (2861889/65536)),
  (.product 5 2 1, (5858395/65536)),
  (.supportLower 0 1, (989339/65536)),
  (.supportLower 2 (1/4), (1439233/65536)),
  (.supportLower 3 0, (2325285/65536)),
  (.firstMoment 15, (125/16))]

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

private def address : List (Fin 7 × Bool) := [(1, false), (4, false), (3, false), (0, false), (5, true), (6, false), (5, true), (3, true), (4, false), (5, true)]
private def stage0 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 1 false = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 4 false = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 3 false = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 0 false = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 5 true = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage6_eq : child stage5 6 false = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage7_eq : child stage6 5 true = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage8_eq : child stage7 3 true = stage8 := by
  exact blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage9_eq : child stage8 4 false = stage9 := by
  exact blockEq_sound (by decide +kernel)
private def stage10 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage10_eq : child stage9 5 true = stage10 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq] <;> rfl

theorem cert21 : StrictOnBlock .g4 (boxAt [(1, false), (4, false), (3, false), (0, false), (5, true), (6, false), (5, true), (3, true), (4, false), (5, true)]) := by
  change StrictOnBlock .g4 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert21

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1133131.DualReplacement
