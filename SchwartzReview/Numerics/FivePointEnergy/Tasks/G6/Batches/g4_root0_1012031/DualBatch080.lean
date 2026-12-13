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

private def box : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨8589934592/68719476736, 17179869184/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(100166638147 / 68719476736 : ℚ), (133877425423 / 68719476736 : ℚ), (0 / 1 : ℚ), (39313398935 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (138504371715 / 68719476736 : ℚ), (23445184761 / 34359738368 : ℚ), (9286415775 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (58367188275 / 68719476736 : ℚ), (0 / 1 : ℚ), (4953660567 / 34359738368 : ℚ), (-1041204193 / 4294967296 : ℚ), (-38355056783 / 34359738368 : ℚ), (532709121 / 68719476736 : ℚ), (6787108813 / 34359738368 : ℚ), (42838115367 / 68719476736 : ℚ), (-25073322593 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-20092886300966169501 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (2638860166378931607 / 2361183241434822606848 : ℚ), (396144457931282767575 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-14291595121781805289 / 73786976294838206464 : ℚ), (-19297738557 / 17179869184 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-29735483561266626747 / 295147905179352825856 : ℚ), (-520639887868384513941 / 590295810358705651712 : ℚ), (-242842535446159197747 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-38355056783 / 34359738368 : ℚ), (-9685295379 / 68719476736 : ℚ), (-28558743579 / 68719476736 : ℚ), (0 / 1 : ℚ), (-287170934779005556939 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(129787550091 / 68719476736 : ℚ), (191218570345 / 68719476736 : ℚ), (37399696091 / 17179869184 : ℚ), (2717475721 / 1073741824 : ℚ), (60304648989 / 68719476736 : ℚ), (177214351235 / 68719476736 : ℚ), (78404772115 / 34359738368 : ℚ), (273787121599 / 68719476736 : ℚ), (65447120701 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (19297738557 / 17179869184 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (-941362695 / 8589934592 : ℚ), (-59034181357 / 68719476736 : ℚ), (9685295379 / 68719476736 : ℚ), (28558743579 / 68719476736 : ℚ), (13574217627 / 17179869184 : ℚ), (-35995916385 / 68719476736 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-54944693654126401125 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (5520541590693530667 / 147573952589676412928 : ℚ), (551119167103944475503 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-178311551569403690295 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (6528259500227982979 / 73786976294838206464 : ℚ), (-6389131043463931035 / 295147905179352825856 : ℚ), (-2528913071567566613019 / 4722366482869645213696 : ℚ), (-19175352977042847585 / 4722366482869645213696 : ℚ), (1041204193 / 4294967296 : ℚ), (0 / 1 : ℚ), (110928071749641565617 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (13574217627 / 17179869184 : ℚ), (25073322593 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (55637240063/34359738368), 1),
  (.pair 0 true, (1012385/65536)),
  (.tangent 1 (1214372265689/549755813888), 1),
  (.pair 1 true, (2724845/65536)),
  (.tangent 2 (37399696091/274877906944), 1),
  (.pair 2 false, (49967/32768)),
  (.tangent 3 (39313398935/17179869184), 1),
  (.north 0 true, (2112819/65536)),
  (.tangent 4 (301523244945/549755813888), 1),
  (.pair 3 false, (7/8)),
  (.tangent 5 (886071756175/549755813888), (63437/65536)),
  (.tangent 5 (1949357863585/1099511627776), (2099/65536)),
  (.pair 4 true, (504311/32768)),
  (.tangent 6 (138504371715/68719476736), 1),
  (.north 1 true, (836127/65536)),
  (.tangent 7 (1055813212407/549755813888), (15157/16384)),
  (.tangent 7 (2338523176891/1099511627776), (1227/16384)),
  (.pair 5 true, (1806137/65536)),
  (.tangent 8 (382069677603/549755813888), 1),
  (.north 2 false, (12599/65536)),
  (.tangent 9 (916259689815/549755813888), 1),
  (.north 3 true, (1113035/65536)),
  (.product 0 0 0, (914381/65536)),
  (.product 0 0 1, (555195/32768)),
  (.product 0 2 0, (1012385/32768)),
  (.product 1 0 0, (2724845/32768)),
  (.product 1 2 0, (2724845/32768)),
  (.product 2 0 2, (49967/16384)),
  (.product 2 2 3, (49967/16384)),
  (.product 3 0 2, (114687/65536)),
  (.product 3 1 3, (114687/65536)),
  (.product 3 2 3, (114687/65536)),
  (.product 4 0 0, (504311/16384)),
  (.product 4 1 0, (504311/16384)),
  (.product 4 2 0, (504311/16384)),
  (.product 5 0 0, (3612275/65536)),
  (.product 5 1 0, (3612275/65536)),
  (.product 5 2 0, (1557639/65536)),
  (.product 5 2 1, (513659/16384)),
  (.supportLower 0 (1369/1024), (953755/65536)),
  (.supportLower 1 (65/64), (92283/65536)),
  (.supportLower 2 (5/32), (179461/65536)),
  (.firstMoment 15, (50297/32768))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 2), (0, 0), (2, 0), (1, 2), (2, 3), (0, 1), (1, 3), (2, 2)]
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
private def stage4 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (1, 2) = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (2, 3) = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : packedChild stage5 (0, 1) = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : packedChild stage6 (1, 3) = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨8589934592/68719476736, 17179869184/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : packedChild stage7 (2, 2) = stage8 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : subBox address = box := by
  simp only [subBox, QuarticBelow.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (QuarticBelow.checkedRoot shardRoot) (1, 2)) (0, 0)) (2, 0)) (1, 2)) (2, 3)) (0, 1)) (1, 3)) (2, 2)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq] <;> rfl

theorem cert80 : StrictOnBlock .g4 (subBox [(1, 2), (0, 0), (2, 0), (1, 2), (2, 3), (0, 1), (1, 3), (2, 2)]) := by
  change StrictOnBlock .g4 (subBox address)
  rw [box_decoded]
  exact certificate

#print axioms cert80

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.DualReplacement
