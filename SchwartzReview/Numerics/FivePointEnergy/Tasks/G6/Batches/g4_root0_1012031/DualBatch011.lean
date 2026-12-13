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

private def box : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -103079215104/68719476736, -85899345920/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(14047803911 / 8589934592 : ℚ), (1577491575 / 1073741824 : ℚ), (0 / 1 : ℚ), (39313398935 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (167608479843 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (58367188275 / 68719476736 : ℚ), (0 / 1 : ℚ), (4953660567 / 34359738368 : ℚ), (-13089424141 / 68719476736 : ℚ), (-40226035163 / 34359738368 : ℚ), (15084763185 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-252596284934702304537 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (74724796552067825895 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-19297738557 / 17179869184 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-719598702198686911849 / 4722366482869645213696 : ℚ), (-2211449670060282381407 / 2361183241434822606848 : ℚ), (-27228471915 / 68719476736 : ℚ), (0 / 1 : ℚ), (-40226035163 / 34359738368 : ℚ), (-27228471915 / 68719476736 : ℚ), (-54975581389 / 68719476736 : ℚ), (0 / 1 : ℚ), (-11453246123 / 34359738368 : ℚ)]
private def hi : Fin 50 → ℚ := ![(151893092079 / 68719476736 : ℚ), (122945749627 / 34359738368 : ℚ), (37399696091 / 17179869184 : ℚ), (2717475721 / 1073741824 : ℚ), (127382444683 / 68719476736 : ℚ), (181770116365 / 68719476736 : ℚ), (191895897301 / 68719476736 : ℚ), (4 / 1 : ℚ), (45812984491 / 34359738368 : ℚ), (183251937963 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (19297738557 / 17179869184 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (0 / 1 : ℚ), (-51863756027 / 68719476736 : ℚ), (27228471915 / 68719476736 : ℚ), (54975581389 / 68719476736 : ℚ), (54975581389 / 68719476736 : ℚ), (-22906492245 / 68719476736 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (15520013151453129795 / 147573952589676412928 : ℚ), (1060904396663996915673 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-113470987362347802915 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (6528259500227982979 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-345539010914864000325 / 4722366482869645213696 : ℚ), (13089424141 / 68719476736 : ℚ), (0 / 1 : ℚ), (311854390395688135545 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (54975581389 / 68719476736 : ℚ), (1 / 1 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (1837629561399/1099511627776), 1),
  (.pair 0 true, (253921/16384)),
  (.tangent 1 (1025073744081/549755813888), 1),
  (.pair 1 true, (745637/32768)),
  (.tangent 2 (112199088273/137438953472), (8017/65536)),
  (.tangent 2 (261797872637/274877906944), (57519/65536)),
  (.pair 2 true, (4045/32768)),
  (.tangent 3 (39313398935/17179869184), 1),
  (.north 0 true, (1235371/65536)),
  (.tangent 4 (891677112781/1099511627776), (553/65536)),
  (.tangent 4 (127382444683/137438953472), (64983/65536)),
  (.tangent 5 (545310349095/549755813888), 1),
  (.pair 4 true, (47709/65536)),
  (.tangent 6 (167608479843/68719476736), 1),
  (.north 1 false, (49361/32768)),
  (.tangent 7 (7/4), 1),
  (.pair 5 true, (1196801/65536)),
  (.tangent 8 (137438953473/274877906944), (37/512)),
  (.tangent 8 (320690891437/549755813888), (475/512)),
  (.north 2 false, (157485/65536)),
  (.tangent 9 (1649267441667/1099511627776), 1),
  (.north 3 true, (676609/65536)),
  (.product 0 0 0, (2031369/65536)),
  (.product 0 2 0, (2031369/65536)),
  (.product 1 0 0, (745637/16384)),
  (.product 1 2 0, (745637/16384)),
  (.product 2 0 1, (4045/16384)),
  (.product 2 2 0, (4045/16384)),
  (.product 4 0 0, (95419/65536)),
  (.product 4 1 0, (95419/65536)),
  (.product 4 2 0, (95419/65536)),
  (.product 5 0 0, (2393603/65536)),
  (.product 5 1 1, (139637/65536)),
  (.product 5 2 0, (108493/8192)),
  (.product 5 2 1, (1525659/65536)),
  (.supportUpper 0, (395537/65536)),
  (.supportLower 2 0, (39273/8192)),
  (.firstMoment 15, (208127/65536))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 2), (0, 0), (2, 0), (1, 1), (0, 1)]
private def packedChild (b : Block) (step : Fin 4 × Fin 4) : Block :=
  if step.1 = 0 then xChild b (step.2 == 1) else
    xyChild b step.1 (step.2 == 1 || step.2 == 2) (step.2 == 2 || step.2 == 3)
private def stage0 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -137438953472/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : QuarticBelow.checkedRoot shardRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : packedChild stage0 (1, 2) = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : packedChild stage1 (0, 0) = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : packedChild stage2 (2, 0) = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -103079215104/68719476736, -85899345920/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (1, 1) = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -103079215104/68719476736, -85899345920/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (0, 1) = stage5 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : subBox address = box := by
  simp only [subBox, QuarticBelow.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (QuarticBelow.checkedRoot shardRoot) (1, 2)) (0, 0)) (2, 0)) (1, 1)) (0, 1)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq] <;> rfl

theorem cert11 : StrictOnBlock .g4 (subBox [(1, 2), (0, 0), (2, 0), (1, 1), (0, 1)]) := by
  change StrictOnBlock .g4 (subBox address)
  rw [box_decoded]
  exact certificate

#print axioms cert11

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.DualReplacement
