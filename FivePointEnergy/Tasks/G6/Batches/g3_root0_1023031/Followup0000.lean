module

public import FivePointEnergy.Tasks.G6.GeometryDual.CompactCertificate
public import FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031.FollowupDual
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 10000000

private def box : Block := ![⟨68719476736/68719476736, 111669149696/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (56866275985 / 34359738368 : ℚ), (18325193795 / 34359738368 : ℚ), (13743895347 / 17179869184 : ℚ), (25524377073 / 17179869184 : ℚ), (2 / 1 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (18875736099 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (-45812984491 / 68719476736 : ℚ), (-20615843021 / 34359738368 : ℚ), (-3 / 2 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-45812984491 / 68719476736 : ℚ), (22906492245 / 34359738368 : ℚ), (-20615843021 / 34359738368 : ℚ), (-13 / 8 : ℚ), (0 / 1 : ℚ), (-319215760114511814649 / 1180591620717411303424 : ℚ), (-39 / 16 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-595568798383 / 549755813888 : ℚ), (0 / 1 : ℚ), (-319215760114511814649 / 1180591620717411303424 : ℚ), (224874594415819345725 / 590295810358705651712 : ℚ), (-1399219698663675347551 / 4722366482869645213696 : ℚ), (-151790351239513419659 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-45812984491 / 68719476736 : ℚ), (-19676527014438391717 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-151790351239513419659 / 590295810358705651712 : ℚ)]
private def hi : Fin 50 → ℚ := ![(23496358999 / 17179869184 : ℚ), (30209604427 / 17179869184 : ℚ), (36080183065 / 17179869184 : ℚ), (49843740637 / 17179869184 : ℚ), (4 / 1 : ℚ), (130651844659 / 34359738368 : ℚ), (152709948303 / 68719476736 : ℚ), (33268953023 / 8589934592 : ℚ), (196341362103 / 68719476736 : ℚ), (152709948303 / 68719476736 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (64 / 1 : ℚ), (13 / 8 : ℚ), (0 / 1 : ℚ), (15484002269 / 34359738368 : ℚ), (-22906492245 / 34359738368 : ℚ), (0 / 1 : ℚ), (954437177 / 8589934592 : ℚ), (-9817068105 / 17179869184 : ℚ), (30541989661 / 68719476736 : ℚ), (7362801079 / 17179869184 : ℚ), (0 / 1 : ℚ), (1 / 1 : ℚ), (954437177 / 8589934592 : ℚ), (-432376902570410052255 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (14778507414285954613 / 295147905179352825856 : ℚ), (-185304386815890022395 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (114005628613431648251 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (14778507414285954613 / 295147905179352825856 : ℚ), (3 / 2 : ℚ), (0 / 1 : ℚ), (7027331076653313983 / 147573952589676412928 : ℚ), (45812984491 / 68719476736 : ℚ), (0 / 1 : ℚ), (425012983466514406441 / 1180591620717411303424 : ℚ), (137438953473 / 137438953472 : ℚ), (30541989661 / 68719476736 : ℚ), (7027331076653313983 / 147573952589676412928 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := CubicIntervals.values
private def address : List (Fin 7 × Bool) := [(3, true), (4, false), (5, true), (6, true), (1, false), (2, true)]

private def rows : List (SparseWitness 50) := [
  ⟨[(0, (-1 / 1 : ℚ)), (32, (2 / 1 : ℚ)), (33, (2 / 1 : ℚ)), (34, (2 / 1 : ℚ))], (-2 / 1 : ℚ), (18319 / 65536 : ℚ)⟩,
  ⟨[(11, (1 / 1 : ℚ)), (1, (-24640745390167085954883 / 75557863725914323419136 : ℚ))], (-744387171023371442132322999067041 / 10384593717069655257060992658440192 : ℚ), (1 / 1 : ℚ)⟩,
  ⟨[(1, (1 / 1 : ℚ)), (35, (-2 / 1 : ℚ)), (36, (-2 / 1 : ℚ)), (37, (-2 / 1 : ℚ))], (2 / 1 : ℚ), (5343 / 16384 : ℚ)⟩,
  ⟨[(12, (1 / 1 : ℚ)), (2, (-472545998431420344303675 / 75557863725914323419136 : ℚ))], (-62515002476809112524953721158300875 / 10384593717069655257060992658440192 : ℚ), (2157 / 4096 : ℚ)⟩,
  ⟨[(12, (1 / 1 : ℚ)), (2, (-35148049470105645444075 / 4722366482869645213696 : ℚ))], (-1268148059259087932512209219589875 / 162259276829213363391578010288128 : ℚ), (1939 / 4096 : ℚ)⟩,
  ⟨[(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ), (446749 / 65536 : ℚ)⟩,
  ⟨[(13, (1 / 1 : ℚ)), (3, (-12 / 1 : ℚ))], (-16 / 1 : ℚ), (1 / 1 : ℚ)⟩,
  ⟨[(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ), (12 / 1 : ℚ)⟩,
  ⟨[(14, (1 / 1 : ℚ)), (4, (-5169731350424235276624075 / 302231454903657293676544 : ℚ))], (-2262143133275108469676479538099639875 / 83076749736557242056487941267521536 : ℚ), (1 / 1 : ℚ)⟩,
  ⟨[(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ), (1121007 / 65536 : ℚ)⟩,
  ⟨[(15, (1 / 1 : ℚ)), (5, (-6460788993697629279363 / 1180591620717411303424 : ℚ))], (-99941635926124655096090358160831 / 20282409603651670423947251286016 : ℚ), (1 / 1 : ℚ)⟩,
  ⟨[(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))], (2 / 1 : ℚ), (179323 / 32768 : ℚ)⟩,
  ⟨[(16, (1 / 1 : ℚ)), (6, (-866844587678492420053083 / 302231454903657293676544 : ℚ))], (-155320929478593920787223033224500859 / 83076749736557242056487941267521536 : ℚ), (15607 / 65536 : ℚ)⟩,
  ⟨[(16, (1 / 1 : ℚ)), (6, (-4126466797561170129360627 / 1208925819614629174706176 : ℚ))], (-1613190480184495513140627603125577177 / 664613997892457936451903530140172288 : ℚ), (49929 / 65536 : ℚ)⟩,
  ⟨[(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))], (2 / 1 : ℚ), (53797 / 16384 : ℚ)⟩,
  ⟨[(17, (1 / 1 : ℚ)), (7, (-847255511898159983662707 / 75557863725914323419136 : ℚ))], (-150085840686722588837400723488998503 / 10384593717069655257060992658440192 : ℚ), (23 / 4096 : ℚ)⟩,
  ⟨[(17, (1 / 1 : ℚ)), (7, (-61442306961192656040675 / 4722366482869645213696 : ℚ))], (-2931024093723603702493789093584625 / 162259276829213363391578010288128 : ℚ), (4073 / 4096 : ℚ)⟩,
  ⟨[(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ), (426011 / 32768 : ℚ)⟩,
  ⟨[(18, (1 / 1 : ℚ)), (8, (-334227897196039762741875 / 18889465931478580854784 : ℚ))], (-37186231000020936549410388255734375 / 1298074214633706907132624082305024 : ℚ), (34833 / 65536 : ℚ)⟩,
  ⟨[(18, (1 / 1 : ℚ)), (8, (-22344696199741318344298083 / 1208925819614629174706176 : ℚ))], (-20327304806036666564073769066198765391 / 664613997892457936451903530140172288 : ℚ), (30703 / 65536 : ℚ)⟩,
  ⟨[(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ), (591909 / 32768 : ℚ)⟩,
  ⟨[(19, (1 / 1 : ℚ)), (9, (-866844587678492420053083 / 302231454903657293676544 : ℚ))], (-155320929478593920787223033224500859 / 83076749736557242056487941267521536 : ℚ), (15607 / 65536 : ℚ)⟩,
  ⟨[(19, (1 / 1 : ℚ)), (9, (-4126466797561170129360627 / 1208925819614629174706176 : ℚ))], (-1613190480184495513140627603125577177 / 664613997892457936451903530140172288 : ℚ), (49929 / 65536 : ℚ)⟩,
  ⟨[(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))], (2 / 1 : ℚ), (53797 / 16384 : ℚ)⟩,
  ⟨[(32, (-1 / 1 : ℚ)), (20, (-22906492245 / 34359738368 : ℚ)), (23, (18875736099 / 34359738368 : ℚ))], (-432376902570410052255 / 1180591620717411303424 : ℚ), (18319 / 32768 : ℚ)⟩,
  ⟨[(34, (-1 / 1 : ℚ)), (22, (954437177 / 8589934592 : ℚ)), (25, (0 / 1 : ℚ))], (0 / 1 : ℚ), (18319 / 32768 : ℚ)⟩,
  ⟨[(35, (1 / 1 : ℚ)), (20, (9817068105 / 17179869184 : ℚ)), (26, (-13 / 8 : ℚ))], (127621885365 / 137438953472 : ℚ), (42745 / 65536 : ℚ)⟩,
  ⟨[(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-13 / 8 : ℚ))], (0 / 1 : ℚ), (446749 / 32768 : ℚ)⟩,
  ⟨[(40, (1 / 1 : ℚ)), (22, (20615843021 / 34359738368 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ), (586431 / 16384 : ℚ)⟩,
  ⟨[(40, (-1 / 1 : ℚ)), (22, (954437177 / 8589934592 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ), (726113 / 32768 : ℚ)⟩,
  ⟨[(41, (1 / 1 : ℚ)), (23, (9817068105 / 17179869184 : ℚ)), (26, (22906492245 / 34359738368 : ℚ))], (-224874594415819345725 / 590295810358705651712 : ℚ), (104191 / 65536 : ℚ)⟩,
  ⟨[(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (45812984491 / 68719476736 : ℚ))], (0 / 1 : ℚ), (1121007 / 32768 : ℚ)⟩,
  ⟨[(43, (1 / 1 : ℚ)), (25, (0 / 1 : ℚ)), (28, (20615843021 / 34359738368 : ℚ))], (0 / 1 : ℚ), (1121007 / 32768 : ℚ)⟩,
  ⟨[(44, (1 / 1 : ℚ)), (23, (0 / 1 : ℚ)), (29, (22906492245 / 34359738368 : ℚ))], (0 / 1 : ℚ), (179323 / 16384 : ℚ)⟩,
  ⟨[(45, (1 / 1 : ℚ)), (24, (-22906492245 / 34359738368 : ℚ)), (30, (45812984491 / 68719476736 : ℚ))], (1049414773963396772295 / 2361183241434822606848 : ℚ), (179323 / 16384 : ℚ)⟩,
  ⟨[(46, (1 / 1 : ℚ)), (25, (20615843021 / 34359738368 : ℚ)), (31, (20615843021 / 34359738368 : ℚ))], (-425012983466514406441 / 1180591620717411303424 : ℚ), (179323 / 16384 : ℚ)⟩,
  ⟨[(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (9817068105 / 17179869184 : ℚ))], (0 / 1 : ℚ), (1704045 / 65536 : ℚ)⟩,
  ⟨[(48, (1 / 1 : ℚ)), (27, (-22906492245 / 34359738368 : ℚ)), (30, (0 / 1 : ℚ))], (0 / 1 : ℚ), (628107 / 65536 : ℚ)⟩,
  ⟨[(48, (1 / 1 : ℚ)), (27, (-1 / 1 : ℚ)), (30, (-30541989661 / 68719476736 : ℚ))], (-30541989661 / 68719476736 : ℚ), (537969 / 32768 : ℚ)⟩,
  ⟨[(49, (1 / 1 : ℚ)), (28, (20615843021 / 34359738368 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ), (1704045 / 65536 : ℚ)⟩]

private theorem bounds_checked : CubicIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  CubicIntervals.check_sound hx bounds_checked i

local macro "row " "(" h:term ")" : tactic =>
  `(tactic| check_sparse_row ($h) unfolding
    [values, CubicIntervals.values, CubicIntervals.slots, CubicIntervals.Slot.value, lo, hi, product, centerDot, centerCoord_zero,
      centerCoord_one, centerCoord_two, center_norm_sq, halfDiagSq, box])

private theorem valid (x : Configuration) (hx : Contains box x) :
    RowsValid (values x) rows := by
  unfold rows
  check_sparse_rows [
    row (pair_eq x 0 1),
    row (Cubic.tangent x 0 2 (t := (90628813281 / 274877906944 : ℝ)) (by norm_num)),
    row (pair_eq x 0 2),
    row (Cubic.tangent x 0 3 (t := (396882013715 / 274877906944 : ℝ)) (by norm_num)),
    row (Cubic.tangent x 0 3 (t := (108240549195 / 68719476736 : ℝ)) (by norm_num)),
    row (pair_eq x 0 3),
    row (Cubic.tangent x 0 4 (t := (2 / 1 : ℝ)) (by norm_num)),
    row (north_eq x 0),
    row (Cubic.tangent x 1 2 (t := (1312723803195 / 549755813888 : ℝ)) (by norm_num)),
    row (pair_eq x 1 2),
    row (Cubic.tangent x 1 3 (t := (46406856511 / 34359738368 : ℝ)) (by norm_num)),
    row (pair_eq x 1 3),
    row (Cubic.tangent x 1 4 (t := (537539018019 / 549755813888 : ℝ)) (by norm_num)),
    row (Cubic.tangent x 1 4 (t := (1172812402953 / 1099511627776 : ℝ)) (by norm_num)),
    row (north_eq x 1),
    row (Cubic.tangent x 2 3 (t := (531430620087 / 274877906944 : ℝ)) (by norm_num)),
    row (Cubic.tangent x 2 3 (t := (143111037265 / 68719476736 : ℝ)) (by norm_num)),
    row (pair_eq x 2 3),
    row (Cubic.tangent x 2 4 (t := (333780315575 / 137438953472 : ℝ)) (by norm_num)),
    row (Cubic.tangent x 2 4 (t := (2729144933231 / 1099511627776 : ℝ)) (by norm_num)),
    row (north_eq x 2),
    row (Cubic.tangent x 3 4 (t := (537539018019 / 549755813888 : ℝ)) (by norm_num)),
    row (Cubic.tangent x 3 4 (t := (1172812402953 / 1099511627776 : ℝ)) (by norm_num)),
    row (north_eq x 3),
    row ((productRows (show (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) from valueBounds x hx 20) (show (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) from valueBounds x hx 23)).2.2.2),
    row ((productRows (show (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) from valueBounds x hx 22) (show (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) from valueBounds x hx 25)).2.2.2),
    row ((productRows (show (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) from valueBounds x hx 20) (show (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) from valueBounds x hx 26)).2.1),
    row ((productRows (show (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) from valueBounds x hx 20) (show (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) from valueBounds x hx 29)).2.1),
    row ((productRows (show (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) from valueBounds x hx 22) (show (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) from valueBounds x hx 31)).1),
    row ((productRows (show (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) from valueBounds x hx 22) (show (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) from valueBounds x hx 31)).2.2.2),
    row ((productRows (show (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) from valueBounds x hx 23) (show (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) from valueBounds x hx 26)).2.1),
    row ((productRows (show (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) from valueBounds x hx 24) (show (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) from valueBounds x hx 27)).1),
    row ((productRows (show (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) from valueBounds x hx 25) (show (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) from valueBounds x hx 28)).1),
    row ((productRows (show (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) from valueBounds x hx 23) (show (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) from valueBounds x hx 29)).2.1),
    row ((productRows (show (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) from valueBounds x hx 24) (show (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) from valueBounds x hx 30)).1),
    row ((productRows (show (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) from valueBounds x hx 25) (show (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) from valueBounds x hx 31)).1),
    row ((productRows (show (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) from valueBounds x hx 26) (show (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) from valueBounds x hx 29)).2.1),
    row ((productRows (show (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) from valueBounds x hx 27) (show (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) from valueBounds x hx 30)).1),
    row ((productRows (show (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) from valueBounds x hx 27) (show (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) from valueBounds x hx 30)).2.1),
    row ((productRows (show (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) from valueBounds x hx 28) (show (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) from valueBounds x hx 31)).1)]

private theorem arithmetic : sparseCheck lo hi objective (rows.map SparseWitness.term) (51) = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g3 box := by
  intro x hx _
  have h := sparseWitness_sound lo hi objective (values x) rows 51
    (valueBounds x hx) (valid x hx) arithmetic
  rw [PotentialId.tbpEnergy_eq, Cubic.energy_eq]
  rw [show objective = sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1),
    (16,1), (17,1), (18,1), (19,1)] by rfl, dot_sparseFast] at h
  norm_num [values, CubicIntervals.values, CubicIntervals.slots, CubicIntervals.Slot.value, add_assoc] at h ⊢
  exact h

private theorem box_decoded : boxAt address = box :=
  blockEq_sound (by decide +kernel)

theorem cert0 : StrictOnBlock .g3 (boxAt [(3, true), (4, false), (5, true), (6, true), (1, false), (2, true)]) := by
  change StrictOnBlock .g3 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert0

end
end FivePointEnergy.Tasks.G6.Batches.g3_root0_1023031.FollowupDual
