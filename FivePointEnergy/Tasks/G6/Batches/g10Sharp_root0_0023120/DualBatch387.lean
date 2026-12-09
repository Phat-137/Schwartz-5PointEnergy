module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate
public import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023120.Base

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023120 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023120.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 10000000

private def box : Block := ![⟨66840428544/68719476736, 66907537408/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-67108864/68719476736, 0/68719476736, -48721035264/68719476736, -48586817536/68719476736⟩, ⟨-66035122176/68719476736, -65498251264/68719476736, 0/68719476736, 536870912/68719476736⟩, ⟨0/68719476736, 536870912/68719476736, 48318382080/68719476736, 48586817536/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(138475261503 / 68719476736 : ℚ), (152073939 / 34359738368 : ℚ), (138662981991 / 68719476736 : ℚ), (33407374151 / 17179869184 : ℚ), (138187230765 / 68719476736 : ℚ), (30330547977 / 68719476736 : ℚ), (45806459553 / 34359738368 : ℚ), (137826322277 / 68719476736 : ℚ), (65422840715 / 34359738368 : ℚ), (45468694785 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (68693074559 / 68719476736 : ℚ), (0 / 1 : ℚ), (-952364217 / 34359738368 : ℚ), (-89484801 / 68719476736 : ℚ), (-64846435981 / 68719476736 : ℚ), (-22913017183 / 68719476736 : ℚ), (-2145779999 / 2147483648 : ℚ), (0 / 1 : ℚ), (-3296636021 / 68719476736 : ℚ), (0 / 1 : ℚ), (64663947069 / 68719476736 : ℚ), (-23250781951 / 68719476736 : ℚ), (-1536788498452547277 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (10438606706483542137 / 1180591620717411303424 : ℚ), (-36851062815379322323 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (2509999512868453851 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (21028649848467732621 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-2280194774474851133 / 295147905179352825856 : ℚ), (31096864206725945523 / 2361183241434822606848 : ℚ), (-64293782635813101 / 4722366482869645213696 : ℚ), (-4201208428867636914377 / 4722366482869645213696 : ℚ), (260527966414334783733 / 2361183241434822606848 : ℚ), (-1541717825801291699 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (62644861251686838159 / 4722366482869645213696 : ℚ)]
private def hi : Fin 50 → ℚ := ![(69354567069 / 34359738368 : ℚ), (398119383 / 68719476736 : ℚ), (35041080459 / 17179869184 : ℚ), (33441829031 / 17179869184 : ℚ), (69908082237 / 34359738368 : ℚ), (31016801951 / 68719476736 : ℚ), (91950335867 / 68719476736 : ℚ), (17591321179 / 8589934592 : ℚ), (65985002413 / 34359738368 : ℚ), (45810188203 / 34359738368 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (17173737677 / 17179869184 : ℚ), (0 / 1 : ℚ), (-917909337 / 34359738368 : ℚ), (0 / 1 : ℚ), (-32393497761 / 34359738368 : ℚ), (-11372154401 / 34359738368 : ℚ), (-34319081157 / 34359738368 : ℚ), (35162993 / 4294967296 : ℚ), (-2734474323 / 68719476736 : ℚ), (718488301 / 68719476736 : ℚ), (64787036717 / 68719476736 : ℚ), (-22909288533 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (21821537668595340711 / 2361183241434822606848 : ℚ), (-2357483200714172984763 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (3139598182873660557 / 2361183241434822606848 : ℚ), (12339129605367416777 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (22143212747401847367 / 2361183241434822606848 : ℚ), (192014696200295199 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (75535877795269748843 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (-2094691424597074012509 / 2361183241434822606848 : ℚ), (532745566361449264033 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (2278106118570613981 / 295147905179352825856 : ℚ), (76649365296083256971 / 4722366482869645213696 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := Rules.values .sharp
private def address : List (Fin 7 × Bool) := [(5, false), (0, true), (5, false), (5, false), (4, false), (0, true), (5, false), (3, false), (6, true), (4, false), (4, false), (1, true), (0, true), (3, false), (2, false), (1, true), (6, false), (3, false), (3, false), (0, true), (1, true), (2, true), (6, true), (2, false), (1, true), (3, true), (6, true), (2, false), (0, true), (1, true), (5, false), (4, false), (0, false), (6, false), (2, true), (1, true), (6, true), (5, false), (2, false), (0, false), (3, false), (1, true), (4, false), (0, true), (5, false), (2, true), (6, false), (1, true), (4, false), (0, false), (0, false), (2, false), (6, false), (1, true), (2, true), (1, true), (4, false), (3, true)]

private def witnesses : Rules.Witness := [
  (.tangent 0 (69354567069/34359738368), 1),
  (.pair 0 true, (453210549/65536)),
  (.tangent 1 (2527154529/549755813888), 1),
  (.pair 1 true, (40971/65536)),
  (.tangent 2 (556153267809/274877906944), (30079/65536)),
  (.tangent 2 (2226114411081/1099511627776), (35457/65536)),
  (.pair 2 true, (115781137/16384)),
  (.tangent 3 (33407374151/17179869184), 1),
  (.north 0 true, (307827817/65536)),
  (.tangent 4 (278003395239/137438953472), (28991/65536)),
  (.tangent 4 (2225656095621/1099511627776), (36545/65536)),
  (.pair 3 true, (231159249/32768)),
  (.tangent 5 (245046272725/549755813888), 1),
  (.pair 4 true, (22505/2048)),
  (.tangent 6 (1466818955979/1099511627776), 1),
  (.north 1 true, (34154535/65536)),
  (.tangent 7 (2225550886517/1099511627776), 1),
  (.pair 5 true, (231664921/32768)),
  (.tangent 8 (527598938455/274877906944), (22727/65536)),
  (.tangent 8 (65985002413/34359738368), (42809/65536)),
  (.north 2 true, (153726841/32768)),
  (.tangent 9 (91449629697/68719476736), 1),
  (.north 3 true, (16899549/32768)),
  (.product 0 0 0, (462107391/32768)),
  (.product 0 2 0, (906421099/65536)),
  (.product 1 0 0, (81943/65536)),
  (.product 1 2 0, (81943/65536)),
  (.product 2 0 0, (115781137/8192)),
  (.product 2 2 0, (115781137/8192)),
  (.product 3 0 0, (924636995/65536)),
  (.product 3 1 0, (19587555/2048)),
  (.product 3 1 1, (297835235/65536)),
  (.product 3 2 1, (924636995/65536)),
  (.product 4 0 1, (22505/1024)),
  (.product 4 1 1, (22505/1024)),
  (.product 4 2 0, (22505/1024)),
  (.product 5 0 0, (926659685/65536)),
  (.product 5 1 0, (759690473/65536)),
  (.product 5 1 1, (41742303/16384)),
  (.product 5 2 1, (926659685/65536)),
  (.supportUpper 0, (321461/16384)),
  (.supportUpper 1, (2007615/32768)),
  (.supportLower 2 (3721/4096), (1123219/65536)),
  (.pairSquare 4 (157250875/34359738368) (-182447717/137438953472) (-91817396469/137438953472), (3421253/65536))]

private theorem bounds_checked : SharpIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  SharpIntervals.check_sound hx bounds_checked i

private theorem arithmetic : Rules.check witnesses .sharp box lo hi objective 10518 = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g10Sharp box := by
  intro x hx _
  have h := Rules.sound hx (valueBounds x hx) arithmetic
  rw [PotentialId.tbpEnergy_eq, sharp_energy_eq]
  rw [show objective = sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1),
    (16,1), (17,1), (18,1), (19,1)] by rfl, dot_sparseFast] at h
  norm_num [values, Rules.values, SharpIntervals.values, SharpIntervals.value, CubicIntervals.slots, CubicIntervals.Slot.value, add_assoc] at h ⊢
  exact h

private theorem box_decoded : boxAt address = box :=
  blockEq_sound (by decide +kernel)

theorem cert387 : StrictOnBlock .g10Sharp (boxAt [(5, false), (0, true), (5, false), (5, false), (4, false), (0, true), (5, false), (3, false), (6, true), (4, false), (4, false), (1, true), (0, true), (3, false), (2, false), (1, true), (6, false), (3, false), (3, false), (0, true), (1, true), (2, true), (6, true), (2, false), (1, true), (3, true), (6, true), (2, false), (0, true), (1, true), (5, false), (4, false), (0, false), (6, false), (2, true), (1, true), (6, true), (5, false), (2, false), (0, false), (3, false), (1, true), (4, false), (0, true), (5, false), (2, true), (6, false), (1, true), (4, false), (0, false), (0, false), (2, false), (6, false), (1, true), (2, true), (1, true), (4, false), (3, true)]) := by
  change StrictOnBlock .g10Sharp (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert387

end
end FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023120.DualReplacement
