module

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.PowerIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
public import FivePointEnergy.Tasks.G6.Batches.g4_root0_1133031.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.G6.GeometryDual.Power
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g4_root0_1133031 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.QuarticShapeReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g4_root0_1133031.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨70866960384/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨4294967296/68719476736, 8589934592/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(72548939759 / 34359738368 : ℚ), (0 / 1 : ℚ), (118336175437 / 68719476736 : ℚ), (141666843663 / 68719476736 : ℚ), (77641717711 / 68719476736 : ℚ), (49953898881 / 68719476736 : ℚ), (77766578715 / 68719476736 : ℚ), (29736791751 / 17179869184 : ℚ), (2 / 1 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (4160995839 / 4294967296 : ℚ), (0 / 1 : ℚ), (2113945095 / 68719476736 : ℚ), (363595115 / 4294967296 : ℚ), (-63992740241 / 68719476736 : ℚ), (-29836187379 / 68719476736 : ℚ), (-5 / 4 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-6850539737 / 68719476736 : ℚ), (54804317895 / 68719476736 : ℚ), (-20615843021 / 34359738368 : ℚ), (1512917760595726485 / 18446744073709551616 : ℚ), (0 / 1 : ℚ), (-242477053838827155 / 9223372036854775808 : ℚ), (-44230235855 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-60600197660311934027 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-167543822360300845 / 4611686018427387904 : ℚ), (-61083979325 / 274877906944 : ℚ), (-17044758234078589201 / 147573952589676412928 : ℚ), (-57471292292482878903 / 590295810358705651712 : ℚ), (-83691645531999787505 / 4722366482869645213696 : ℚ), (-939535397476714008169 / 1180591620717411303424 : ℚ), (52241853037866749427 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-39710809061004933897 / 295147905179352825856 : ℚ)]
private def hi : Fin 50 → ℚ := ![(20143419897 / 8589934592 : ℚ), (9002881907 / 17179869184 : ℚ), (135262465623 / 68719476736 : ℚ), (145760945151 / 68719476736 : ℚ), (128412980193 / 68719476736 : ℚ), (75812479849 / 68719476736 : ℚ), (5636440021 / 4294967296 : ℚ), (10570837225 / 4294967296 : ℚ), (10516162349 / 4294967296 : ℚ), (66686356123 / 68719476736 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (256 / 1 : ℚ), (8846047171 / 8589934592 : ℚ), (0 / 1 : ℚ), (8126945 / 134217728 : ℚ), (12216795865 / 68719476736 : ℚ), (-7635497415 / 8589934592 : ℚ), (-2953494571 / 8589934592 : ℚ), (-6663706835 / 8589934592 : ℚ), (266354561 / 2147483648 : ℚ), (1926227757 / 8589934592 : ℚ), (0 / 1 : ℚ), (14681906009 / 17179869184 : ℚ), (-17688149337 / 34359738368 : ℚ), (108070352500267747915 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-6243525361474579245 / 590295810358705651712 : ℚ), (-27727656412750859565 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (15654347038612365 / 1152921504606846976 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-37391776530578652015 / 2361183241434822606848 : ℚ), (-2422891252998111025 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-418458227618110741425 / 590295810358705651712 : ℚ), (615098155350605431959 / 2361183241434822606848 : ℚ), (34252698685 / 274877906944 : ℚ), (3910592629670457049 / 36893488147419103232 : ℚ), (0 / 1 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 4

private theorem bounds_checked : PowerIntervals.check 4 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def r0 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-203729533736704520620766113725003701 / 5192296858534827628530496329220096 : ℚ))], (-359633309595801622306263858569439820559386474803 / 5708990770823839524233143877797980545530986496 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-359633309595801622306263858569439820559386474803 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-203729533736704520620766113725003701 / 5192296858534827628530496329220096 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-359633309595801622306263858569439820559386474803 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 0 1)) + (((-203729533736704520620766113725003701 / 5192296858534827628530496329220096 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := quartic_tangent x 0 1 (t := (588416257901 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (292005 / 8192 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparseFast [(1, (-1 / 1 : ℚ)), (35, (2 / 1 : ℚ)), (36, (2 / 1 : ℚ)), (37, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (58847 / 16384 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(1, (-1 / 1 : ℚ)), (35, (2 / 1 : ℚ)), (36, (2 / 1 : ℚ)), (37, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 1) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (0))))
  have h := pair_eq x 0 2
  norm_num at *
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-137117034584298590011731944978352597 / 5192296858534827628530496329220096 : ℚ))], (-212117485895757320362209688288730130617904066483 / 5708990770823839524233143877797980545530986496 : ℚ)⟩, (20223 / 65536 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((-212117485895757320362209688288730130617904066483 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-137117034584298590011731944978352597 / 5192296858534827628530496329220096 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-212117485895757320362209688288730130617904066483 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 0 3)) + (((-137117034584298590011731944978352597 / 5192296858534827628530496329220096 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := quartic_tangent x 0 3 (t := (515660427213 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-1124163267196541748437088397960715359 / 41538374868278621028243970633760768 : ℚ))], (-3506660934233899301506118825360834818270055736963 / 91343852333181432387730302044767688728495783936 : ℚ)⟩, (45313 / 65536 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((-3506660934233899301506118825360834818270055736963 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-1124163267196541748437088397960715359 / 41538374868278621028243970633760768 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-3506660934233899301506118825360834818270055736963 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 0 3)) + (((-1124163267196541748437088397960715359 / 41538374868278621028243970633760768 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := quartic_tangent x 0 3 (t := (1039783999519 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (1524973 / 65536 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-2843181952963846686308009684435247 / 81129638414606681695789005144064 : ℚ))], (-1208353839707976864000892231888734303587369283 / 22300745198530623141535718272648361505980416 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((-1208353839707976864000892231888734303587369283 / 22300745198530623141535718272648361505980416 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-2843181952963846686308009684435247 / 81129638414606681695789005144064 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1208353839707976864000892231888734303587369283 / 22300745198530623141535718272648361505980416 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 0 4)) + (((-2843181952963846686308009684435247 / 81129638414606681695789005144064 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := quartic_tangent x 0 4 (t := (141666843663 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (999723 / 32768 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-1005765676559413432629026453753488127 / 41538374868278621028243970633760768 : ℚ))], (-3023084839927780395201396146021812862842198717443 / 91343852333181432387730302044767688728495783936 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((-3023084839927780395201396146021812862842198717443 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-1005765676559413432629026453753488127 / 41538374868278621028243970633760768 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-3023084839927780395201396146021812862842198717443 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 1 2)) + (((-1005765676559413432629026453753488127 / 41538374868278621028243970633760768 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := quartic_tangent x 1 2 (t := (1001918210303 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (1351431 / 65536 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-36126019261508840875209234131657 / 10141204801825835211973625643008 : ℚ))], (-3582735389236131955994794274234173028311203 / 1393796574908163946345982392040522594123776 : ℚ)⟩, (29165 / 32768 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((-3582735389236131955994794274234173028311203 / 1393796574908163946345982392040522594123776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-36126019261508840875209234131657 / 10141204801825835211973625643008 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-3582735389236131955994794274234173028311203 / 1393796574908163946345982392040522594123776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 1 3)) + (((-36126019261508840875209234131657 / 10141204801825835211973625643008 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := quartic_tangent x 1 3 (t := (33057755993 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-2485795523924609388680845445189857 / 649037107316853453566312041152512 : ℚ))], (-1010202541850182155663045652806056950437321603 / 356811923176489970264571492362373784095686656 : ℚ)⟩, (3603 / 32768 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((-1010202541850182155663045652806056950437321603 / 356811923176489970264571492362373784095686656 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-2485795523924609388680845445189857 / 649037107316853453566312041152512 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1010202541850182155663045652806056950437321603 / 356811923176489970264571492362373784095686656 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 1 3)) + (((-2485795523924609388680845445189857 / 649037107316853453566312041152512 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := quartic_tangent x 1 3 (t := (135463346593 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-470304331594237547866739059675875 / 81129638414606681695789005144064 : ℚ))], (-109721876468786207119762030243947046722001875 / 22300745198530623141535718272648361505980416 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((-109721876468786207119762030243947046722001875 / 22300745198530623141535718272648361505980416 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-470304331594237547866739059675875 / 81129638414606681695789005144064 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-109721876468786207119762030243947046722001875 / 22300745198530623141535718272648361505980416 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 1 4)) + (((-470304331594237547866739059675875 / 81129638414606681695789005144064 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := quartic_tangent x 1 4 (t := (77766578715 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparseFast [(6, (-1 / 1 : ℚ)), (25, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (71861 / 65536 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(6, (-1 / 1 : ℚ)), (25, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-179038582226393772065887571381829379 / 5192296858534827628530496329220096 : ℚ))], (-302726259562274041176488770898478885618963616083 / 5708990770823839524233143877797980545530986496 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((-302726259562274041176488770898478885618963616083 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-179038582226393772065887571381829379 / 5192296858534827628530496329220096 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-302726259562274041176488770898478885618963616083 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 2 3)) + (((-179038582226393772065887571381829379 / 5192296858534827628530496329220096 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := quartic_tangent x 2 3 (t := (563614568059 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (2024397 / 65536 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-32 / 1 : ℚ))], (-48 / 1 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((-48 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-32 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-48 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 2 4)) + (((-32 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := quartic_tangent x 2 4 (t := (2 / 1 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (227781 / 8192 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-955689889086784179939466202887879767 / 332306998946228968225951765070086144 : ℚ))], (-2824081612606137979328227590437097522088149618723 / 1461501637330902918203684832716283019655932542976 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((-2824081612606137979328227590437097522088149618723 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-955689889086784179939466202887879767 / 332306998946228968225951765070086144 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2824081612606137979328227590437097522088149618723 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (quarticEnergy (chordBase x 3 4)) + (((-955689889086784179939466202887879767 / 332306998946228968225951765070086144 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := quartic_tangent x 3 4 (t := (985006274823 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparseFast [(9, (-1 / 1 : ℚ)), (31, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (46911 / 65536 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(9, (-1 / 1 : ℚ)), (31, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparseFast [(32, (1 / 1 : ℚ)), (20, (-363595115 / 4294967296 : ℚ)), (23, (-4160995839 / 4294967296 : ℚ))], (-1512917760595726485 / 18446744073709551616 : ℚ)⟩, (4672081 / 65536 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((-1512917760595726485 / 18446744073709551616 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(32, (1 / 1 : ℚ)), (20, (-363595115 / 4294967296 : ℚ)), (23, (-4160995839 / 4294967296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1512917760595726485 / 18446744073709551616 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-363595115 / 4294967296 : ℚ) : ℝ) * (coord x 0 0) + (((-4160995839 / 4294967296 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (29836187379 / 68719476736 : ℚ)), (25, (-2113945095 / 68719476736 : ℚ))], (63072061963337956005 / 4722366482869645213696 : ℚ)⟩, (4672081 / 65536 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((63072061963337956005 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (29836187379 / 68719476736 : ℚ)), (25, (-2113945095 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((63072061963337956005 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((29836187379 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((-2113945095 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparseFast [(35, (-1 / 1 : ℚ)), (20, (-6663706835 / 8589934592 : ℚ)), (26, (4160995839 / 4294967296 : ℚ))], (-27727656412750859565 / 36893488147419103232 : ℚ)⟩, (58847 / 8192 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((-27727656412750859565 / 36893488147419103232 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(35, (-1 / 1 : ℚ)), (20, (-6663706835 / 8589934592 : ℚ)), (26, (4160995839 / 4294967296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-27727656412750859565 / 36893488147419103232 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((-6663706835 / 8589934592 : ℚ) : ℝ) * (coord x 0 0) + (((4160995839 / 4294967296 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.2.2
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparseFast [(37, (-1 / 1 : ℚ)), (22, (1926227757 / 8589934592 : ℚ)), (28, (2113945095 / 68719476736 : ℚ))], (4071939718763001915 / 590295810358705651712 : ℚ)⟩, (58847 / 8192 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((4071939718763001915 / 590295810358705651712 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(37, (-1 / 1 : ℚ)), (22, (1926227757 / 8589934592 : ℚ)), (28, (2113945095 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((4071939718763001915 / 590295810358705651712 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (((1926227757 / 8589934592 : ℚ) : ℝ) * (coord x 0 2) + (((2113945095 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.2.2
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-8846047171 / 8589934592 : ℚ))], (0 / 1 : ℚ)⟩, (3049947 / 65536 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-8846047171 / 8589934592 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-8846047171 / 8589934592 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (20615843021 / 34359738368 : ℚ)), (31, (-2113945095 / 68719476736 : ℚ))], (43580760233532931995 / 2361183241434822606848 : ℚ)⟩, (3049947 / 65536 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((43580760233532931995 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (20615843021 / 34359738368 : ℚ)), (31, (-2113945095 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((43580760233532931995 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((20615843021 / 34359738368 : ℚ) : ℝ) * (coord x 0 2) + (((-2113945095 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (5 / 4 : ℚ)), (26, (-363595115 / 4294967296 : ℚ))], (1817975575 / 17179869184 : ℚ)⟩, (2702861 / 65536 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((1817975575 / 17179869184 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (5 / 4 : ℚ)), (26, (-363595115 / 4294967296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((1817975575 / 17179869184 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((5 / 4 : ℚ) : ℝ) * (coord x 1 0) + (((-363595115 / 4294967296 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (63992740241 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (2702861 / 65536 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (63992740241 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 1) + (((63992740241 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (0 / 1 : ℚ)), (28, (29836187379 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (2702861 / 65536 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (0 / 1 : ℚ)), (28, (29836187379 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 2) + (((29836187379 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (6663706835 / 8589934592 : ℚ))], (0 / 1 : ℚ)⟩, (2024397 / 32768 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (6663706835 / 8589934592 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (((6663706835 / 8589934592 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-54804317895 / 68719476736 : ℚ)), (30, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (792963 / 16384 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-54804317895 / 68719476736 : ℚ)), (30, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-54804317895 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (20615843021 / 34359738368 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (2024397 / 32768 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (20615843021 / 34359738368 : ℚ)), (31, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((20615843021 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparseFast [(20, (8576 / 8585 : ℚ)), (21, (0 / 1 : ℚ)), (22, (393 / 8585 : ℚ))], (18138057 / 18140105 : ℚ)⟩, (380763 / 32768 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((18138057 / 18140105 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(20, (8576 / 8585 : ℚ)), (21, (0 / 1 : ℚ)), (22, (393 / 8585 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((18138057 / 18140105 : ℚ) : ℝ) ≤ ((8576 / 8585 : ℚ) : ℝ) * (coord x 0 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 1) + (((393 / 8585 : ℚ) : ℝ) * (coord x 0 2) + (0)))
  have hq : ((1089 / 1024 : ℚ) : ℝ) ≤ ((normBounds (box 0)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 0 (q := ((1089 / 1024 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparseFast [(26, (-576 / 581 : ℚ)), (27, (32 / 581 : ℚ)), (28, (69 / 581 : ℚ))], (576 / 581 : ℚ)⟩, (114625 / 32768 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((576 / 581 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(26, (-576 / 581 : ℚ)), (27, (32 / 581 : ℚ)), (28, (69 / 581 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((576 / 581 : ℚ) : ℝ) ≤ ((-576 / 581 : ℚ) : ℝ) * (coord x 2 0) + (((32 / 581 : ℚ) : ℝ) * (coord x 2 1) + (((69 / 581 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have hq : ((1 / 1 : ℚ) : ℝ) ≤ ((normBounds (box 2)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 2 (q := ((1 / 1 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (1, (1 / 1 : ℚ)), (2, (1 / 1 : ℚ)), (3, (1 / 1 : ℚ)), (4, (1 / 1 : ℚ)), (5, (1 / 1 : ℚ)), (6, (1 / 1 : ℚ)), (7, (1 / 1 : ℚ)), (8, (1 / 1 : ℚ)), (9, (1 / 1 : ℚ))], (15 / 1 : ℚ)⟩, (58847 / 16384 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((15 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (1, (1 / 1 : ℚ)), (2, (1 / 1 : ℚ)), (3, (1 / 1 : ℚ)), (4, (1 / 1 : ℚ)), (5, (1 / 1 : ℚ)), (6, (1 / 1 : ℚ)), (7, (1 / 1 : ℚ)), (8, (1 / 1 : ℚ)), (9, (1 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((15 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (0))))))))))
  have h := FivePointEnergy.Tasks.G6.TightPairBounds.firstMoment_le _hx
  have hl : (15 / 1 : ℚ) ≤ FivePointEnergy.Tasks.G6.TightPairBounds.firstMoment box := by decide +kernel
  have hb := (Rat.cast_le.mpr hl).trans h
  simp [FivePointEnergy.energy, G, chordBase, Fin.sum_univ_succ] at hb ⊢
  linarith only [hb]

private def terms : List (Term ℚ 50) := [r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34]
private theorem admissible (x : Configuration) (hx : Contains box x) :
    ∀ t ∈ terms, (t.row.rhs : ℝ) ≤ dot (fun i => (t.row.weights i : ℝ)) (values x) := by
  intro t ht
  simp only [terms, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact r0_valid x hx
  · exact r1_valid x hx
  · exact r2_valid x hx
  · exact r3_valid x hx
  · exact r4_valid x hx
  · exact r5_valid x hx
  · exact r6_valid x hx
  · exact r7_valid x hx
  · exact r8_valid x hx
  · exact r9_valid x hx
  · exact r10_valid x hx
  · exact r11_valid x hx
  · exact r12_valid x hx
  · exact r13_valid x hx
  · exact r14_valid x hx
  · exact r15_valid x hx
  · exact r16_valid x hx
  · exact r17_valid x hx
  · exact r18_valid x hx
  · exact r19_valid x hx
  · exact r20_valid x hx
  · exact r21_valid x hx
  · exact r22_valid x hx
  · exact r23_valid x hx
  · exact r24_valid x hx
  · exact r25_valid x hx
  · exact r26_valid x hx
  · exact r27_valid x hx
  · exact r28_valid x hx
  · exact r29_valid x hx
  · exact r30_valid x hx
  · exact r31_valid x hx
  · exact r32_valid x hx
  · exact r33_valid x hx
  · exact r34_valid x hx

private theorem arithmetic : sparseCheck lo hi objective terms (99) = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g4 box := by
  intro x hx _
  have h := check_sound lo hi objective (values x) terms (99)
    (valueBounds x hx) (admissible x hx)
    (by simpa only [sparseCheck_eq_check] using arithmetic)
  rw [PotentialId.tbpEnergy_eq, quartic_energy_eq]
  change ((99 : ℚ) : ℝ) < dot (fun i => (sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)] i : ℝ)) (values x) at h
  rw [dot_sparseFast] at h
  norm_num [values, add_assoc] at h ⊢
  exact h

private def address : List (Fin 7 × Bool) := [(3, true), (3, true), (4, false), (0, false), (1, false), (0, false), (5, true), (2, false), (6, true), (4, false), (0, false), (1, false), (5, true), (2, true), (6, false), (2, false), (5, true), (4, false), (1, false), (6, false), (2, true), (0, true), (6, false), (5, true), (1, true)]
private def stage0 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 3 true = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 3 true = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 4 false = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 0 false = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 1 false = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 0 false = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 5 true = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 2 false = stage8 := by
  exact blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage9_eq : child stage8 6 true = stage9 := by
  exact blockEq_sound (by decide +kernel)
private def stage10 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage10_eq : child stage9 4 false = stage10 := by
  exact blockEq_sound (by decide +kernel)
private def stage11 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage11_eq : child stage10 0 false = stage11 := by
  exact blockEq_sound (by decide +kernel)
private def stage12 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage12_eq : child stage11 1 false = stage12 := by
  exact blockEq_sound (by decide +kernel)
private def stage13 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage13_eq : child stage12 5 true = stage13 := by
  exact blockEq_sound (by decide +kernel)
private def stage14 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage14_eq : child stage13 2 true = stage14 := by
  exact blockEq_sound (by decide +kernel)
private def stage15 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage15_eq : child stage14 6 false = stage15 := by
  exact blockEq_sound (by decide +kernel)
private def stage16 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage16_eq : child stage15 2 false = stage16 := by
  exact blockEq_sound (by decide +kernel)
private def stage17 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage17_eq : child stage16 5 true = stage17 := by
  exact blockEq_sound (by decide +kernel)
private def stage18 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage18_eq : child stage17 4 false = stage18 := by
  exact blockEq_sound (by decide +kernel)
private def stage19 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage19_eq : child stage18 1 false = stage19 := by
  exact blockEq_sound (by decide +kernel)
private def stage20 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage20_eq : child stage19 6 false = stage20 := by
  exact blockEq_sound (by decide +kernel)
private def stage21 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage21_eq : child stage20 2 true = stage21 := by
  exact blockEq_sound (by decide +kernel)
private def stage22 : Block := ![⟨70866960384/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage22_eq : child stage21 0 true = stage22 := by
  exact blockEq_sound (by decide +kernel)
private def stage23 : Block := ![⟨70866960384/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage23_eq : child stage22 6 false = stage23 := by
  exact blockEq_sound (by decide +kernel)
private def stage24 : Block := ![⟨70866960384/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage24_eq : child stage23 5 true = stage24 := by
  exact blockEq_sound (by decide +kernel)
private def stage25 : Block := ![⟨70866960384/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨4294967296/68719476736, 8589934592/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage25_eq : child stage24 1 true = stage25 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq, stage20_eq, stage21_eq, stage22_eq, stage23_eq, stage24_eq, stage25_eq] <;> rfl

theorem cert99 : StrictOnBlock .g4 (boxAt [(3, true), (3, true), (4, false), (0, false), (1, false), (0, false), (5, true), (2, false), (6, true), (4, false), (0, false), (1, false), (5, true), (2, true), (6, false), (2, false), (5, true), (4, false), (1, false), (6, false), (2, true), (0, true), (6, false), (5, true), (1, true)]) := by
  change StrictOnBlock .g4 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert99

end
end FivePointEnergy.Tasks.G6.Batches.g4_root0_1133031.DualReplacement
