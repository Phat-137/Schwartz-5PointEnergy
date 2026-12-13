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

private def box : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-42949672960/68719476736, -34359738368/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 25769803776/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(43118103049 / 68719476736 : ℚ), (105251165819 / 68719476736 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (443392847 / 68719476736 : ℚ), (0 / 1 : ℚ), (76354974151 / 34359738368 : ℚ), (16286457401 / 17179869184 : ℚ), (16169288643 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1577491575 / 2147483648 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-17965876271 / 34359738368 : ℚ), (-1 / 1 : ℚ), (7635497415 / 68719476736 : ℚ), (0 / 1 : ℚ), (15934951127 / 34359738368 : ℚ), (-60634832415 / 68719476736 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-377283401691 / 549755813888 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-34561373824233446295 / 147573952589676412928 : ℚ), (-21 / 16 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-35785670043759985461 / 295147905179352825856 : ℚ), (-45185409361 / 68719476736 : ℚ), (-257360803136627689635 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-4244438269 / 17179869184 : ℚ), (-1991868891 / 8589934592 : ℚ), (0 / 1 : ℚ), (-694465659275853477045 / 2361183241434822606848 : ℚ)]
private def hi : Fin 50 → ℚ := ![(53159290327 / 34359738368 : ℚ), (179268200183 / 68719476736 : ℚ), (37399696091 / 17179869184 : ℚ), (2717475721 / 1073741824 : ℚ), (19575732787 / 17179869184 : ℚ), (220620960607 / 68719476736 : ℚ), (21424307453 / 8589934592 : ℚ), (4 / 1 : ℚ), (37145663101 / 68719476736 : ℚ), (183251937963 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (21 / 16 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (-27317059075 / 68719476736 : ℚ), (-12935430915 / 17179869184 : ℚ), (4244438269 / 17179869184 : ℚ), (1991868891 / 8589934592 : ℚ), (45185409361 / 68719476736 : ℚ), (-50146645185 / 68719476736 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-43092430544589793125 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (2419296167667841637 / 36893488147419103232 : ℚ), (41829246711 / 137438953472 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (6528259500227982979 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (-206125459437209891205 / 590295810358705651712 : ℚ), (-382894579680989696775 / 4722366482869645213696 : ℚ), (17965876271 / 34359738368 : ℚ), (0 / 1 : ℚ), (48612596148737081087 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (45185409361 / 68719476736 : ℚ), (60634832415 / 68719476736 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (1132292992019/1099511627776), 1),
  (.pair 0 true, (51785/32768)),
  (.tangent 1 (142259683001/68719476736), (61609/65536)),
  (.tangent 1 (587542990595/274877906944), (3927/65536)),
  (.pair 1 true, (740969/65536)),
  (.tangent 2 (261797872637/274877906944), 1),
  (.pair 2 true, (36703/32768)),
  (.tangent 3 (34929730441/17179869184), 1),
  (.north 0 true, (176951/16384)),
  (.tangent 4 (863549206863/1099511627776), 1),
  (.pair 3 true, (4085/16384)),
  (.tangent 5 (1544346724249/1099511627776), (9385/32768)),
  (.tangent 5 (220620960607/137438953472), (23383/32768)),
  (.pair 4 true, (367669/65536)),
  (.tangent 6 (76354974151/34359738368), 1),
  (.north 1 true, (190249/32768)),
  (.tangent 7 (287590717213/137438953472), (25407/32768)),
  (.tangent 7 (627614453761/274877906944), (7361/32768)),
  (.pair 5 true, (396393/32768)),
  (.tangent 8 (181795245289/549755813888), 1),
  (.north 2 false, (83437/65536)),
  (.tangent 9 (2015771317593/1099511627776), 1),
  (.north 3 true, (555885/65536)),
  (.product 0 0 0, (51785/16384)),
  (.product 0 2 0, (51785/16384)),
  (.product 1 0 0, (740969/32768)),
  (.product 1 2 0, (740969/32768)),
  (.product 2 0 1, (146811/65536)),
  (.product 2 2 0, (146811/65536)),
  (.product 3 0 0, (4085/8192)),
  (.product 3 1 0, (4085/8192)),
  (.product 3 2 0, (4085/8192)),
  (.product 4 0 0, (18017/8192)),
  (.product 4 0 1, (591201/65536)),
  (.product 4 1 0, (367669/32768)),
  (.product 4 2 0, (367669/32768)),
  (.product 5 0 0, (539023/32768)),
  (.product 5 0 1, (253763/32768)),
  (.product 5 1 0, (396393/16384)),
  (.product 5 2 0, (29841/8192)),
  (.product 5 2 1, (336711/16384)),
  (.supportUpper 0, (27363/16384)),
  (.supportUpper 1, (545/2048)),
  (.supportUpper 2, (28799/32768)),
  (.firstMoment 15, (13117/8192))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 3), (1, 2), (0, 0), (2, 0), (2, 3), (1, 2), (2, 0)]
private def packedChild (b : Block) (step : Fin 4 × Fin 4) : Block :=
  if step.1 = 0 then xChild b (step.2 == 1) else
    xyChild b step.1 (step.2 == 1 || step.2 == 2) (step.2 == 2 || step.2 == 3)
private def stage0 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -137438953472/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : SecondMomentReplay.checkedRoot shardRoot (13 / 8) = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -103079215104/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : packedChild stage0 (1, 3) = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : packedChild stage1 (1, 2) = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : packedChild stage2 (0, 0) = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (2, 0) = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (2, 3) = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-42949672960/68719476736, -34359738368/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : packedChild stage5 (1, 2) = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-42949672960/68719476736, -34359738368/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 25769803776/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : packedChild stage6 (2, 0) = stage7 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, PairReplay.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (SecondMomentReplay.checkedRoot shardRoot (13 / 8)) (1, 3)) (1, 2)) (0, 0)) (2, 0)) (2, 3)) (1, 2)) (2, 0)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq] <;> rfl

theorem cert55 : StrictOnBlock .g3 (boxAt [(1, 3), (1, 2), (0, 0), (2, 0), (2, 3), (1, 2), (2, 0)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert55

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.DualReplacement
