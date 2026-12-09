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

private def box : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 4294967296/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(3909984233 / 2147483648 : ℚ), (58524477 / 17179869184 : ℚ), (2 / 1 : ℚ), (133076911119 / 68719476736 : ℚ), (29890315375 / 17179869184 : ℚ), (1344959091 / 2147483648 : ℚ), (9651611901 / 8589934592 : ℚ), (64981258333 / 34359738368 : ℚ), (64442330881 / 34359738368 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (8585607169 / 8589934592 : ℚ), (0 / 1 : ℚ), (-2181021177 / 68719476736 : ℚ), (-384983063 / 4294967296 : ℚ), (-65970697667 / 68719476736 : ℚ), (-7528257283 / 17179869184 : ℚ), (-68585520641 / 68719476736 : ℚ), (133956095 / 2147483648 : ℚ), (-4277145855 / 68719476736 : ℚ), (0 / 1 : ℚ), (54804317895 / 68719476736 : ℚ), (-20615843021 / 34359738368 : ℚ), (-384983063 / 4294967296 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-68585520641 / 68719476736 : ℚ), (0 / 1 : ℚ), (-580924938131538297 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-598231333467921959379 / 4722366482869645213696 : ℚ), (-2005185663708517763 / 590295810358705651712 : ℚ), (-2637341771153474431 / 295147905179352825856 : ℚ), (-968575582495049581003 / 1180591620717411303424 : ℚ), (336465737455239751665 / 2361183241434822606848 : ℚ), (-469847834534004211417 / 4722366482869645213696 : ℚ), (7341372414352820025 / 147573952589676412928 : ℚ), (-5491123817503368781 / 1180591620717411303424 : ℚ)]
private def hi : Fin 50 → ℚ := ![(69675205117 / 34359738368 : ℚ), (1756917807 / 68719476736 : ℚ), (153757258359 / 68719476736 : ℚ), (2 / 1 : ℚ), (36449563657 / 17179869184 : ℚ), (75325951309 / 68719476736 : ℚ), (49697377191 / 34359738368 : ℚ), (79035388865 / 34359738368 : ℚ), (34626092929 / 17179869184 : ℚ), (66686356123 / 68719476736 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-61597290071 / 68719476736 : ℚ), (-19022099545 / 68719476736 : ℚ), (-34005514261 / 34359738368 : ℚ), (9068137137 / 68719476736 : ℚ), (266354561 / 34359738368 : ℚ), (6850539737 / 68719476736 : ℚ), (14681906009 / 17179869184 : ℚ), (-17688149337 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (16419288560127482091 / 1180591620717411303424 : ℚ), (-291957987024773337109 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (9328545686872771335 / 4722366482869645213696 : ℚ), (6850539737 / 68719476736 : ℚ), (0 / 1 : ℚ), (44963590210508655717 / 2361183241434822606848 : ℚ), (26404263813821903383 / 295147905179352825856 : ℚ), (-8251332440493432745 / 147573952589676412928 : ℚ), (32199454433357011965 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-3375797466521611120545 / 4722366482869645213696 : ℚ), (155201370368027971943 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (133137537122156356233 / 1180591620717411303424 : ℚ), (88176967524600827955 / 2361183241434822606848 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := Rules.values .sharp
private def address : List (Fin 7 × Bool) := [(5, false), (0, true), (5, false), (5, false), (4, false), (0, true), (5, false), (3, false), (6, true), (4, false), (4, false), (1, true), (0, true), (3, false), (2, false), (1, true), (6, false), (3, false), (3, false), (0, true), (1, true), (2, true), (6, false), (2, false), (1, true), (0, true), (6, false), (4, true)]

private def witnesses : Rules.Witness := [
  (.tangent 0 (536055268769/274877906944), 1),
  (.pair 0 true, (333190769/65536)),
  (.tangent 1 (3395603163/549755813888), 1),
  (.pair 1 false, (3278887/16384)),
  (.tangent 2 (566074118775/274877906944), 1),
  (.pair 2 true, (259199513/32768)),
  (.tangent 3 (545393771535/274877906944), 1),
  (.north 0 true, (382863101/65536)),
  (.tangent 4 (8292484879/4294967296), (6645/32768)),
  (.tangent 4 (268639140269/137438953472), (26123/32768)),
  (.pair 3 true, (154825867/32768)),
  (.tangent 5 (269016544839/274877906944), 1),
  (.tangent 6 (650975950425/549755813888), 1),
  (.north 1 true, (4378761/32768)),
  (.tangent 7 (140503114565/68719476736), (29525/65536)),
  (.tangent 7 (284519761763/137438953472), (36011/65536)),
  (.pair 5 true, (258754459/32768)),
  (.tangent 8 (272198888455/137438953472), (53231/65536)),
  (.tangent 8 (1093605408797/549755813888), (12305/65536)),
  (.north 2 true, (47477719/8192)),
  (.tangent 9 (914741626413/1099511627776), 1),
  (.north 3 false, (897405/16384)),
  (.product 0 0 1, (333190769/32768)),
  (.product 0 2 0, (69791367/32768)),
  (.product 0 2 1, (526798805/65536)),
  (.product 1 0 2, (3278887/8192)),
  (.product 1 2 3, (3278887/8192)),
  (.product 2 0 1, (259199513/16384)),
  (.product 2 2 0, (157493213/32768)),
  (.product 2 2 1, (721811627/65536)),
  (.product 3 0 0, (619303469/65536)),
  (.product 3 1 0, (619303469/65536)),
  (.product 3 2 1, (619303469/65536)),
  (.product 5 0 0, (258754459/16384)),
  (.product 5 1 0, (258754459/16384)),
  (.product 5 2 0, (491524329/65536)),
  (.product 5 2 1, (543493507/65536)),
  (.supportLower 0 (961/1024), (64776421/32768)),
  (.supportLower 2 (113/128), (32670891/16384)),
  (.supportLower 3 (1/4), (9746685/8192)),
  (.firstMoment 15, (13170599/65536)),
  (.pairSquare 3 (-142756278171/137438953472) (-114213255561/137438953472) (-26439782705/68719476736), (23243389/65536))]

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

theorem cert27 : StrictOnBlock .g10Sharp (boxAt [(5, false), (0, true), (5, false), (5, false), (4, false), (0, true), (5, false), (3, false), (6, true), (4, false), (4, false), (1, true), (0, true), (3, false), (2, false), (1, true), (6, false), (3, false), (3, false), (0, true), (1, true), (2, true), (6, false), (2, false), (1, true), (0, true), (6, false), (4, true)]) := by
  change StrictOnBlock .g10Sharp (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert27

end
end FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023120.DualReplacement
