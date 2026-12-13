module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

public import FivePointEnergy.Tasks.G6.GeometryDual.CubicIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
import FivePointEnergy.Tasks.G6.GeometryDual.PairSquare
public import FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031 (shardRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches

namespace FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨90194313216/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(18036948891 / 34359738368 : ℚ), (50138674013 / 34359738368 : ℚ), (0 / 1 : ℚ), (173918446143 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (167608479843 / 68719476736 : ℚ), (9162596897 / 34359738368 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (12387201815 / 17179869184 : ℚ), (0 / 1 : ℚ), (18239746335 / 68719476736 : ℚ), (-45812984491 / 68719476736 : ℚ), (-33521695969 / 34359738368 : ℚ), (15084763185 / 68719476736 : ℚ), (0 / 1 : ℚ), (22906492245 / 34359738368 : ℚ), (-20615843021 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-3758019047174037477391 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (275142254017946676975 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-319215760114511814649 / 1180591620717411303424 : ℚ), (-82029561901 / 68719476736 : ℚ), (0 / 1 : ℚ), (-15484002269 / 34359738368 : ℚ), (-2098829547972606529081 / 4722366482869645213696 : ℚ), (-33521695969 / 34359738368 : ℚ), (-19417625341296953653 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (-33521695969 / 34359738368 : ℚ), (-941878793 / 2147483648 : ℚ), (-45812984491 / 68719476736 : ℚ), (0 / 1 : ℚ), (-236118324152644857583 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(117037014765 / 68719476736 : ℚ), (61083979321 / 17179869184 : ℚ), (19760536229 / 8589934592 : ℚ), (49843740637 / 17179869184 : ℚ), (5793601109 / 4294967296 : ℚ), (3893099011 / 1073741824 : ℚ), (197719196223 / 68719476736 : ℚ), (4 / 1 : ℚ), (152709948303 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (82029561901 / 68719476736 : ℚ), (0 / 1 : ℚ), (15484002269 / 34359738368 : ℚ), (-32985348833 / 68719476736 : ℚ), (-1205604855 / 2147483648 : ℚ), (941878793 / 2147483648 : ℚ), (45812984491 / 68719476736 : ℚ), (1 / 1 : ℚ), (954437177 / 8589934592 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-408596172932545731895 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (14584053367934981317 / 73786976294838206464 : ℚ), (3758019047174037477391 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (14778507414285954613 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (177342088955947453087 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-27616178261591849475 / 73786976294838206464 : ℚ), (898964136267087361 / 18446744073709551616 : ℚ), (45812984491 / 68719476736 : ℚ), (0 / 1 : ℚ), (10787569634263169539 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (20615843021 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (981997949427/1099511627776), 1),
  (.pair 0 true, (39207/16384)),
  (.tangent 1 (1162365207353/549755813888), (5069/16384)),
  (.tangent 1 (617197245991/274877906944), (11315/16384)),
  (.pair 1 true, (956473/65536)),
  (.tangent 2 (138323753603/137438953472), 1),
  (.pair 2 true, (49787/16384)),
  (.tangent 3 (173918446143/68719476736), 1),
  (.north 0 true, (348709/32768)),
  (.tangent 4 (5793601109/34359738368), 1),
  (.pair 3 true, (2795/32768)),
  (.tangent 5 (11679297033/8589934592), (539/8192)),
  (.tangent 5 (27251693077/17179869184), (7653/8192)),
  (.pair 4 true, (486071/65536)),
  (.tangent 6 (167608479843/68719476736), 1),
  (.north 1 true, (222619/32768)),
  (.tangent 7 (1044536046377/549755813888), 1),
  (.pair 5 true, (709755/65536)),
  (.tangent 8 (207685529691/137438953472), (58651/65536)),
  (.tangent 8 (1759218604443/1099511627776), (6885/65536)),
  (.north 2 true, (227329/32768)),
  (.tangent 9 (549755813889/549755813888), (1209/65536)),
  (.tangent 9 (1282763565741/1099511627776), (64327/65536)),
  (.north 3 true, (33287/8192)),
  (.product 0 0 0, (313655/65536)),
  (.product 0 2 0, (313655/65536)),
  (.product 1 0 0, (1912945/65536)),
  (.product 1 2 0, (1912945/65536)),
  (.product 2 0 1, (398295/65536)),
  (.product 2 2 0, (398295/65536)),
  (.product 3 0 0, (2795/16384)),
  (.product 3 1 1, (2795/16384)),
  (.product 3 2 0, (2795/16384)),
  (.product 4 0 0, (54365/16384)),
  (.product 4 0 1, (754683/65536)),
  (.product 4 1 0, (972143/65536)),
  (.product 4 2 0, (972143/65536)),
  (.product 5 0 0, (685919/32768)),
  (.product 5 0 1, (5959/8192)),
  (.product 5 1 0, (1413233/65536)),
  (.product 5 1 1, (1569/16384)),
  (.product 5 2 0, (709755/32768)),
  (.supportUpper 0, (224745/65536)),
  (.supportUpper 1, (15061/65536))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 3), (1, 3), (0, 1), (2, 3)]
private def packedChild (b : Block) (step : Fin 4 × Fin 4) : Block :=
  if step.1 = 0 then xChild b (step.2 == 1) else
    xyChild b step.1 (step.2 == 1 || step.2 == 2) (step.2 == 2 || step.2 == 3)
private def stage0 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -137438953472/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : SecondMomentReplay.checkedRoot shardRoot (13 / 8) = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : packedChild stage0 (1, 3) = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : packedChild stage1 (1, 3) = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨90194313216/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : packedChild stage2 (0, 1) = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨90194313216/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (2, 3) = stage4 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, PairReplay.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (SecondMomentReplay.checkedRoot shardRoot (13 / 8)) (1, 3)) (1, 3)) (0, 1)) (2, 3)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq] <;> rfl

theorem cert5 : StrictOnBlock .g3 (boxAt [(1, 3), (1, 3), (0, 1), (2, 3)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert5

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.DualReplacement
