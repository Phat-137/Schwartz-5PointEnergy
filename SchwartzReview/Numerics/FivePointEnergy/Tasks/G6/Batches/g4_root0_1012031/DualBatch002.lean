module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.PowerIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
public import FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.Setup
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.G6.GeometryDual.Power
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031 (shardRoot subBox)
open FivePointEnergy.Tasks.G6.PairBatches

namespace FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨90194313216/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -103079215104/68719476736, -85899345920/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(114197290067 / 68719476736 : ℚ), (18875736099 / 17179869184 : ℚ), (0 / 1 : ℚ), (173918446143 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (167608479843 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (12387201815 / 17179869184 : ℚ), (0 / 1 : ℚ), (18239746335 / 68719476736 : ℚ), (-13089424141 / 68719476736 : ℚ), (-40226035163 / 34359738368 : ℚ), (15084763185 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-1073719727822603252041 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (275142254017946676975 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-15484002269 / 34359738368 : ℚ), (-82029561901 / 68719476736 : ℚ), (0 / 1 : ℚ), (-15484002269 / 34359738368 : ℚ), (-13089424141 / 68719476736 : ℚ), (-40226035163 / 34359738368 : ℚ), (-27228471915 / 68719476736 : ℚ), (0 / 1 : ℚ), (-40226035163 / 34359738368 : ℚ), (-27228471915 / 68719476736 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-11453246123 / 34359738368 : ℚ)]
private def hi : Fin 50 → ℚ := ![(161979636315 / 68719476736 : ℚ), (272420128807 / 68719476736 : ℚ), (19760536229 / 8589934592 : ℚ), (49843740637 / 17179869184 : ℚ), (155591268083 / 68719476736 : ℚ), (181770116365 / 68719476736 : ℚ), (191895897301 / 68719476736 : ℚ), (4 / 1 : ℚ), (183251937963 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (82029561901 / 68719476736 : ℚ), (0 / 1 : ℚ), (15484002269 / 34359738368 : ℚ), (0 / 1 : ℚ), (-51863756027 / 68719476736 : ℚ), (27228471915 / 68719476736 : ℚ), (1 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (421605720913262775135 / 2361183241434822606848 : ℚ), (82029561901 / 68719476736 : ℚ), (0 / 1 : ℚ), (177342088955947453087 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (177342088955947453087 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (311854390395688135545 / 2361183241434822606848 : ℚ), (13089424141 / 68719476736 : ℚ), (0 / 1 : ℚ), (311854390395688135545 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (1 / 1 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (30042520837/17179869184), 1),
  (.pair 0 true, (1241357/65536)),
  (.tangent 1 (498928961995/274877906944), 1),
  (.pair 1 true, (1407151/65536)),
  (.tangent 2 (98802681145/137438953472), (1811/16384)),
  (.tangent 2 (59281608687/68719476736), (14573/16384)),
  (.tangent 3 (173918446143/68719476736), 1),
  (.north 0 true, (1041509/65536)),
  (.tangent 4 (466773804249/549755813888), 1),
  (.tangent 5 (908850581825/1099511627776), (14499/16384)),
  (.tangent 5 (545310349095/549755813888), (1885/16384)),
  (.tangent 6 (167608479843/68719476736), 1),
  (.north 1 false, (329485/65536)),
  (.tangent 7 (5/4), (8349/32768)),
  (.tangent 7 (3/2), (24419/32768)),
  (.pair 5 true, (9833/1024)),
  (.tangent 8 (1282763565741/1099511627776), 1),
  (.north 2 true, (255821/65536)),
  (.tangent 9 (183251937963/137438953472), (23633/65536)),
  (.tangent 9 (1649267441667/1099511627776), (41903/65536)),
  (.north 3 true, (9833/1024)),
  (.product 0 0 0, (2482715/65536)),
  (.product 0 2 0, (2482715/65536)),
  (.product 1 0 0, (1745591/65536)),
  (.product 1 2 0, (1407151/32768)),
  (.product 5 0 0, (9833/512)),
  (.product 5 2 0, (9833/512)),
  (.supportUpper 0, (508271/65536)),
  (.firstMoment 15, (80227/32768))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 2), (0, 1), (1, 1)]
private def packedChild (b : Block) (step : Fin 4 × Fin 4) : Block :=
  if step.1 = 0 then xChild b (step.2 == 1) else
    xyChild b step.1 (step.2 == 1 || step.2 == 2) (step.2 == 2 || step.2 == 3)
private def stage0 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -137438953472/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : QuarticBelow.checkedRoot shardRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : packedChild stage0 (1, 2) = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨90194313216/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : packedChild stage1 (0, 1) = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨90194313216/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -103079215104/68719476736, -85899345920/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : packedChild stage2 (1, 1) = stage3 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : subBox address = box := by
  simp only [subBox, QuarticBelow.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (QuarticBelow.checkedRoot shardRoot) (1, 2)) (0, 1)) (1, 1)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq] <;> rfl

theorem cert2 : StrictOnBlock .g4 (subBox [(1, 2), (0, 1), (1, 1)]) := by
  change StrictOnBlock .g4 (subBox address)
  rw [box_decoded]
  exact certificate

#print axioms cert2

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.DualReplacement
