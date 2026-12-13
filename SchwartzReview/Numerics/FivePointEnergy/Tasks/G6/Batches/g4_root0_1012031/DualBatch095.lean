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

private def box : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨8589934592/68719476736, 17179869184/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(98914398331 / 68719476736 : ℚ), (147706325429 / 68719476736 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (138504371715 / 68719476736 : ℚ), (35402435325 / 34359738368 : ℚ), (79409173117 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (58812155601 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1041204193 / 4294967296 : ℚ), (-38355056783 / 34359738368 : ℚ), (532709121 / 68719476736 : ℚ), (2721563435 / 17179869184 : ℚ), (59113528375 / 68719476736 : ℚ), (-14507445089 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-38524555141 / 137438953472 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (160061012217212049435 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-143729917345101656015 / 2361183241434822606848 : ℚ), (-37 / 32 : ℚ), (0 / 1 : ℚ), (-9907321135 / 68719476736 : ℚ), (-24619701443870994743 / 295147905179352825856 : ℚ), (-2505257282226141880869 / 2361183241434822606848 : ℚ), (-140508890881587943731 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-38355056783 / 34359738368 : ℚ), (-9685295379 / 68719476736 : ℚ), (-23645411351 / 68719476736 : ℚ), (0 / 1 : ℚ), (-166157339220224639947 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(127341285701 / 68719476736 : ℚ), (96059483611 / 34359738368 : ℚ), (144043834229 / 68719476736 : ℚ), (157253595741 / 68719476736 : ℚ), (2077679783 / 4294967296 : ℚ), (177214351235 / 68719476736 : ℚ), (78404772115 / 34359738368 : ℚ), (68499222003 / 17179869184 : ℚ), (52861135951 / 34359738368 : ℚ), (183251937963 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (37 / 32 : ℚ), (0 / 1 : ℚ), (9907321135 / 68719476736 : ℚ), (-941362695 / 8589934592 : ℚ), (-59034181357 / 68719476736 : ℚ), (9685295379 / 68719476736 : ℚ), (23645411351 / 68719476736 : ℚ), (65317522443 / 68719476736 : ℚ), (-15858340785 / 68719476736 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-55363569295316704695 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (95955331607084535165 / 4722366482869645213696 : ℚ), (874880219987 / 2199023255552 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (113470987378754709605 / 2361183241434822606848 : ℚ), (-2561978289785057325 / 147573952589676412928 : ℚ), (-3489718754741915504875 / 4722366482869645213696 : ℚ), (-8447882780095799985 / 4722366482869645213696 : ℚ), (1041204193 / 4294967296 : ℚ), (0 / 1 : ℚ), (110928071749641565617 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (65317522443 / 68719476736 : ℚ), (14507445089 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (466724811749/274877906944), 1),
  (.pair 0 true, (641613/32768)),
  (.tangent 1 (635237943509/274877906944), 1),
  (.pair 1 true, (3235413/65536)),
  (.tangent 2 (432131502687/1099511627776), (60523/65536)),
  (.tangent 2 (144043834229/274877906944), (5013/65536)),
  (.pair 2 true, (8791/32768)),
  (.tangent 3 2, 1),
  (.north 0 true, (1400377/65536)),
  (.tangent 4 (6233039349/68719476736), 1),
  (.pair 3 true, (49/16384)),
  (.tangent 5 (531643053705/274877906944), 1),
  (.pair 4 true, (948311/32768)),
  (.tangent 6 (138504371715/68719476736), 1),
  (.north 1 true, (1896691/65536)),
  (.tangent 7 (1074419008605/549755813888), (11281/65536)),
  (.tangent 7 (588007508643/274877906944), (54255/65536)),
  (.pair 5 true, (1230599/32768)),
  (.tangent 8 (1454738461367/1099511627776), 1),
  (.north 2 true, (607149/65536)),
  (.tangent 9 (183251937963/137438953472), (15739/32768)),
  (.tangent 9 (1649267441667/1099511627776), (17029/32768)),
  (.north 3 true, (758239/65536)),
  (.product 0 0 1, (641613/16384)),
  (.product 0 2 0, (641613/16384)),
  (.product 1 0 0, (3235413/32768)),
  (.product 1 2 0, (3235413/32768)),
  (.product 2 0 0, (35165/65536)),
  (.product 2 2 0, (35165/65536)),
  (.product 3 0 0, (391/65536)),
  (.product 3 1 1, (391/65536)),
  (.product 3 2 0, (391/65536)),
  (.product 4 0 0, (92733/2048)),
  (.product 4 0 1, (825789/65536)),
  (.product 4 1 0, (3793245/65536)),
  (.product 4 2 0, (3793245/65536)),
  (.product 5 0 0, (1230599/16384)),
  (.product 5 1 0, (1230599/16384)),
  (.product 5 2 0, (1070617/32768)),
  (.product 5 2 1, (1390581/32768)),
  (.supportLower 0 1, (710667/65536)),
  (.supportUpper 1, (379/65536)),
  (.supportUpper 2, (369/65536))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 2), (0, 0), (2, 3), (1, 2), (2, 0), (0, 0), (1, 3), (2, 2)]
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
private def stage3 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : packedChild stage2 (2, 3) = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (1, 2) = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (2, 0) = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : packedChild stage5 (0, 0) = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : packedChild stage6 (1, 3) = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 79456894976/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨8589934592/68719476736, 17179869184/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : packedChild stage7 (2, 2) = stage8 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : subBox address = box := by
  simp only [subBox, QuarticBelow.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (QuarticBelow.checkedRoot shardRoot) (1, 2)) (0, 0)) (2, 3)) (1, 2)) (2, 0)) (0, 0)) (1, 3)) (2, 2)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq] <;> rfl

theorem cert95 : StrictOnBlock .g4 (subBox [(1, 2), (0, 0), (2, 3), (1, 2), (2, 0), (0, 0), (1, 3), (2, 2)]) := by
  change StrictOnBlock .g4 (subBox address)
  rw [box_decoded]
  exact certificate

#print axioms cert95

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.DualReplacement
