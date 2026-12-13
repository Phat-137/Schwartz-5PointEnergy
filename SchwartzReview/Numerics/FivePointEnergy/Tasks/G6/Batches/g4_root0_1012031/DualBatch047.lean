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

private def box : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-60129542144/68719476736, -51539607552/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(44100521817 / 68719476736 : ℚ), (28887814467 / 17179869184 : ℚ), (0 / 1 : ℚ), (39313398935 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (167608479843 / 68719476736 : ℚ), (9162596897 / 34359738368 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (58367188275 / 68719476736 : ℚ), (0 / 1 : ℚ), (4953660567 / 34359738368 : ℚ), (-2717719419 / 4294967296 : ℚ), (-7542381593 / 8589934592 : ℚ), (15084763185 / 68719476736 : ℚ), (0 / 1 : ℚ), (22906492245 / 34359738368 : ℚ), (-20615843021 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-52445838819143938383 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (74724796552067825895 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-11750867100182372533 / 73786976294838206464 : ℚ), (-19297738557 / 17179869184 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-124506837593536530729 / 295147905179352825856 : ℚ), (-7542381593 / 8589934592 : ℚ), (-481973486410638977155 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-7542381593 / 8589934592 : ℚ), (-23378791055 / 68719476736 : ℚ), (-45812984491 / 68719476736 : ℚ), (0 / 1 : ℚ), (-236118324152644857583 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(10991892133 / 8589934592 : ℚ), (61083979321 / 17179869184 : ℚ), (37399696091 / 17179869184 : ℚ), (2717475721 / 1073741824 : ℚ), (2568124775 / 2147483648 : ℚ), (3749872431 / 1073741824 : ℚ), (92098267791 / 34359738368 : ℚ), (4 / 1 : ℚ), (152709948303 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (19297738557 / 17179869184 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (-36447899263 / 68719476736 : ℚ), (-45340685681 / 68719476736 : ℚ), (23378791055 / 68719476736 : ℚ), (45812984491 / 68719476736 : ℚ), (1 / 1 : ℚ), (954437177 / 8589934592 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-2127361398511754741325 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (13325725577673307015 / 147573952589676412928 : ℚ), (884086997223213719487 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (544021625066497921 / 18446744073709551616 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (6528259500227982979 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (-1038596064934809043845 / 2361183241434822606848 : ℚ), (22313587336207051735 / 590295810358705651712 : ℚ), (2717719419 / 4294967296 : ℚ), (0 / 1 : ℚ), (267763048011105829765 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (20615843021 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (924781425307/1099511627776), 1),
  (.pair 0 true, (19497/8192)),
  (.tangent 1 (131649340295/68719476736), (12357/65536)),
  (.tangent 1 (279396763017/137438953472), (53179/65536)),
  (.pair 1 true, (2134569/65536)),
  (.tangent 2 (336597264819/274877906944), (447/32768)),
  (.tangent 2 (186998480455/137438953472), (32321/32768)),
  (.pair 2 true, (657833/65536)),
  (.tangent 3 (39313398935/17179869184), 1),
  (.north 0 true, (235425/8192)),
  (.tangent 4 (7704374325/17179869184), 1),
  (.pair 3 true, (11821/32768)),
  (.tangent 5 (26249107017/17179869184), (1751/32768)),
  (.tangent 5 (3749872431/2147483648), (31017/32768)),
  (.pair 4 true, (1371105/65536)),
  (.tangent 6 (167608479843/68719476736), 1),
  (.north 1 true, (169253/8192)),
  (.tangent 7 (1044536046377/549755813888), 1),
  (.pair 5 true, (899023/32768)),
  (.tangent 8 (207685529691/137438953472), (8595/16384)),
  (.tangent 8 (1759218604443/1099511627776), (7789/16384)),
  (.north 2 true, (246245/16384)),
  (.tangent 9 (1282763565741/1099511627776), 1),
  (.north 3 true, (416275/65536)),
  (.product 0 0 0, (19497/4096)),
  (.product 0 2 0, (19497/4096)),
  (.product 1 0 0, (4269139/65536)),
  (.product 1 2 0, (4269139/65536)),
  (.product 2 0 1, (657833/32768)),
  (.product 2 2 0, (657833/32768)),
  (.product 3 0 0, (47285/65536)),
  (.product 3 1 1, (47285/65536)),
  (.product 3 2 0, (47285/65536)),
  (.product 4 0 0, (228799/65536)),
  (.product 4 0 1, (2513411/65536)),
  (.product 4 1 0, (2742209/65536)),
  (.product 4 2 0, (2742209/65536)),
  (.product 5 0 0, (3596091/65536)),
  (.product 5 1 0, (3564893/65536)),
  (.product 5 1 1, (15599/32768)),
  (.product 5 2 0, (1422945/32768)),
  (.product 5 2 1, (750201/65536)),
  (.supportUpper 0, (201785/65536)),
  (.supportUpper 1, (62061/65536))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 3), (1, 3), (0, 0), (1, 2), (0, 1), (2, 3)]
private def packedChild (b : Block) (step : Fin 4 × Fin 4) : Block :=
  if step.1 = 0 then xChild b (step.2 == 1) else
    xyChild b step.1 (step.2 == 1 || step.2 == 2) (step.2 == 2 || step.2 == 3)
private def stage0 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -137438953472/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : QuarticBelow.checkedRoot shardRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : packedChild stage0 (1, 3) = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : packedChild stage1 (1, 3) = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : packedChild stage2 (0, 0) = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-60129542144/68719476736, -51539607552/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (1, 2) = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-60129542144/68719476736, -51539607552/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (0, 1) = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨79456894976/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-60129542144/68719476736, -51539607552/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : packedChild stage5 (2, 3) = stage6 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : subBox address = box := by
  simp only [subBox, QuarticBelow.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (QuarticBelow.checkedRoot shardRoot) (1, 3)) (1, 3)) (0, 0)) (1, 2)) (0, 1)) (2, 3)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq] <;> rfl

theorem cert47 : StrictOnBlock .g4 (subBox [(1, 3), (1, 3), (0, 0), (1, 2), (0, 1), (2, 3)]) := by
  change StrictOnBlock .g4 (subBox address)
  rw [box_decoded]
  exact certificate

#print axioms cert47

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1012031.DualReplacement
