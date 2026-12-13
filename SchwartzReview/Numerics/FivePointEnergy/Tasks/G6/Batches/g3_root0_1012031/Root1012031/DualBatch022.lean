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

private def box : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -42949672960/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(31845611169 / 68719476736 : ℚ), (28887814467 / 17179869184 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (79948149405 / 34359738368 : ℚ), (28796733107 / 34359738368 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1577491575 / 2147483648 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-40226035163 / 68719476736 : ℚ), (-4042322161 / 4294967296 : ℚ), (11228672669 / 68719476736 : ℚ), (0 / 1 : ℚ), (3272356035 / 4294967296 : ℚ), (-20615843021 / 34359738368 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-844746738423 / 1099511627776 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-11750867100182372533 / 73786976294838206464 : ℚ), (-21 / 16 : ℚ), (0 / 1 : ℚ), (-569992073 / 2147483648 : ℚ), (-1053071271478348104803 / 4722366482869645213696 : ℚ), (-266674813155945098387 / 295147905179352825856 : ℚ), (-414837718679869949099 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-4042322161 / 4294967296 : ℚ), (-20122277719 / 68719476736 : ℚ), (-26178848281 / 68719476736 : ℚ), (0 / 1 : ℚ), (-236118324152644857583 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(100610459375 / 68719476736 : ℚ), (103079215105 / 34359738368 : ℚ), (37399696091 / 17179869184 : ℚ), (2717475721 / 1073741824 : ℚ), (7275451809 / 8589934592 : ℚ), (57826468903 / 17179869184 : ℚ), (177683508909 / 68719476736 : ℚ), (4 / 1 : ℚ), (52861135951 / 34359738368 : ℚ), (183251937963 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (21 / 16 : ℚ), (0 / 1 : ℚ), (569992073 / 2147483648 : ℚ), (-32338577287 / 68719476736 : ℚ), (-48597199017 / 68719476736 : ℚ), (20122277719 / 68719476736 : ℚ), (26178848281 / 68719476736 : ℚ), (65970697667 / 68719476736 : ℚ), (-15858340785 / 68719476736 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (11453246123 / 34359738368 : ℚ), (-51013833217728857025 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (11469538790534521487 / 147573952589676412928 : ℚ), (549755813901 / 1099511627776 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (6528259500227982979 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (-159027337487376017595 / 295147905179352825856 : ℚ), (-178068117748217505165 / 4722366482869645213696 : ℚ), (40226035163 / 68719476736 : ℚ), (0 / 1 : ℚ), (230465399271066033437 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (65970697667 / 68719476736 : ℚ), (20615843021 / 34359738368 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

private def witnesses : Rules.Witness := [
  (.tangent 0 (495441858073/549755813888), 1),
  (.pair 0 true, (145905/65536)),
  (.tangent 1 (598115789985/274877906944), 1),
  (.pair 1 true, (917103/65536)),
  (.tangent 2 (261797872637/274877906944), (17111/65536)),
  (.tangent 2 (37399696091/34359738368), (48425/65536)),
  (.pair 2 true, (204909/65536)),
  (.tangent 3 2, 1),
  (.north 0 true, (718887/65536)),
  (.tangent 4 (36377259045/137438953472), 1),
  (.tangent 5 (520438220127/274877906944), 1),
  (.pair 4 true, (691017/65536)),
  (.tangent 6 (79948149405/34359738368), 1),
  (.north 1 true, (691017/65536)),
  (.tangent 7 (556300525951/274877906944), (5107/8192)),
  (.tangent 7 (1221243272267/549755813888), (3085/8192)),
  (.pair 5 true, (853609/65536)),
  (.tangent 8 (668164758417/549755813888), 1),
  (.north 2 true, (34581/8192)),
  (.tangent 9 (549755813889/549755813888), (207/1024)),
  (.tangent 9 (1282763565741/1099511627776), (817/1024)),
  (.north 3 true, (29935/8192)),
  (.product 0 0 0, (291811/65536)),
  (.product 0 2 0, (291811/65536)),
  (.product 1 0 0, (917103/32768)),
  (.product 1 2 0, (917103/32768)),
  (.product 2 0 1, (409817/65536)),
  (.product 2 2 0, (409817/65536)),
  (.product 4 0 0, (214357/65536)),
  (.product 4 0 1, (291919/16384)),
  (.product 4 1 0, (691017/32768)),
  (.product 4 2 0, (691017/32768)),
  (.product 5 0 0, (1347365/65536)),
  (.product 5 0 1, (359853/65536)),
  (.product 5 1 0, (853609/32768)),
  (.product 5 2 0, (841777/65536)),
  (.product 5 2 1, (432721/32768)),
  (.supportUpper 0, (172619/65536)),
  (.firstMoment 15, (13773/65536))]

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

private def address : List (Fin 4 × Fin 4) := [(1, 3), (1, 2), (0, 0), (2, 3), (2, 0), (1, 3)]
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
private def stage4 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : packedChild stage3 (2, 3) = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -34359738368/68719476736, -85899345920/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : packedChild stage4 (2, 0) = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 90194313216/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-51539607552/68719476736, -42949672960/68719476736, -77309411328/68719476736, -68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : packedChild stage5 (1, 3) = stage6 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, PairReplay.subBox, address, List.foldl_cons, List.foldl_nil]
  change (packedChild (packedChild (packedChild (packedChild (packedChild (packedChild (SecondMomentReplay.checkedRoot shardRoot (13 / 8)) (1, 3)) (1, 2)) (0, 0)) (2, 3)) (2, 0)) (1, 3)) = box
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq] <;> rfl

theorem cert22 : StrictOnBlock .g3 (boxAt [(1, 3), (1, 2), (0, 0), (2, 3), (2, 0), (1, 3)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert22

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1012031.Root1012031.DualReplacement
