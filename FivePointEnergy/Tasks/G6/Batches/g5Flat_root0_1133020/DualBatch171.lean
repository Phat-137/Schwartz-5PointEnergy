module

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.FlatIntervals
public import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133020.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.G6.GeometryDual.Flat
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133020 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133020.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨70866960384/68719476736, 71940702208/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 36507222016/68719476736, 38654705664/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(33670488487 / 17179869184 : ℚ), (0 / 1 : ℚ), (66958495583 / 34359738368 : ℚ), (141666843663 / 68719476736 : ℚ), (104374303557 / 68719476736 : ℚ), (3303382721 / 4294967296 : ℚ), (9651611901 / 8589934592 : ℚ), (118061164401 / 68719476736 : ℚ), (2 / 1 : ℚ), (1890701521 / 2147483648 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (67622846763 / 68719476736 : ℚ), (0 / 1 : ℚ), (2113945095 / 68719476736 : ℚ), (0 / 1 : ℚ), (-32081241129 / 34359738368 : ℚ), (-7528257283 / 17179869184 : ℚ), (-17 / 16 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (56770532033 / 68719476736 : ℚ), (-2404265775 / 4294967296 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-5920611393211114721 / 295147905179352825856 : ℚ), (-74085645057 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1890839115171689925 / 73786976294838206464 : ℚ), (-6544712071 / 68719476736 : ℚ), (-8544984897249939369 / 73786976294838206464 : ℚ), (-34866124493549186655 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-471013766908043044161 / 590295810358705651712 : ℚ), (430898754385687146585 / 2361183241434822606848 : ℚ), (-56770532037 / 549755813888 : ℚ), (0 / 1 : ℚ), (-11135037854780170875 / 295147905179352825856 : ℚ)]
private def hi : Fin 50 → ℚ := ![(74220187701 / 34359738368 : ℚ), (5866102095 / 34359738368 : ℚ), (148816210863 / 68719476736 : ℚ), (143730567767 / 68719476736 : ℚ), (2 / 1 : ℚ), (70576535291 / 68719476736 : ℚ), (44358604031 / 34359738368 : ℚ), (152007046257 / 68719476736 : ℚ), (73350844021 / 34359738368 : ℚ), (66686356123 / 68719476736 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (4357979121 / 4294967296 : ℚ), (0 / 1 : ℚ), (786451787 / 17179869184 : ℚ), (384983063 / 4294967296 : ℚ), (-61597290071 / 68719476736 : ℚ), (-24360872705 / 68719476736 : ℚ), (-64088109451 / 68719476736 : ℚ), (266354561 / 2147483648 : ℚ), (4631367285 / 68719476736 : ℚ), (3339443061 / 34359738368 : ℚ), (14681906009 / 17179869184 : ℚ), (-17688149337 / 34359738368 : ℚ), (1677748150492627623 / 18446744073709551616 : ℚ), (0 / 1 : ℚ), (-51497547364654131975 / 4722366482869645213696 : ℚ), (-4333820404735345057113 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (3642347077541588295 / 1180591620717411303424 : ℚ), (14553223135606329381 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (-37391776530578652015 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1285629018337875843 / 147573952589676412928 : ℚ), (-3496910929121698344343 / 4722366482869645213696 : ℚ), (18099931330911389325 / 73786976294838206464 : ℚ), (0 / 1 : ℚ), (3910592629670457049 / 36893488147419103232 : ℚ), (0 / 1 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := FlatIntervals.values

private theorem bounds_checked : FlatIntervals.check box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  FlatIntervals.check_sound hx bounds_checked i

private def r0 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-300363062101662962566095844982979274238988759205 / 5708990770823839524233143877797980545530986496 : ℚ))], (-48350366832354057892038358371147143530818717877757582508599 / 392318858461667547739736838950479151006397215279002157056 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-48350366832354057892038358371147143530818717877757582508599 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-300363062101662962566095844982979274238988759205 / 5708990770823839524233143877797980545530986496 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-48350366832354057892038358371147143530818717877757582508599 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 1)) + (((-300363062101662962566095844982979274238988759205 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := flat_tangent x 0 1 (t := (545607026519 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (3447999 / 65536 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparseFast [(11, (1 / 1 : ℚ)), (1, (25 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(11, (1 / 1 : ℚ)), (1, (25 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 2)) + (((25 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (0))
  have h := flat_tangent x 0 2 (t := (0 / 1 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparseFast [(1, (-1 / 1 : ℚ)), (35, (2 / 1 : ℚ)), (36, (2 / 1 : ℚ)), (37, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (25 / 1 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(1, (-1 / 1 : ℚ)), (35, (2 / 1 : ℚ)), (36, (2 / 1 : ℚ)), (37, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 1) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (0))))
  have h := pair_eq x 0 2
  norm_num at *
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-316696708108484119401262268004765061459305232805 / 5708990770823839524233143877797980545530986496 : ℚ))], (-50588477847114197726888839271509691492415609945651658977801 / 392318858461667547739736838950479151006397215279002157056 : ℚ)⟩, (477 / 4096 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((-50588477847114197726888839271509691492415609945651658977801 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-316696708108484119401262268004765061459305232805 / 5708990770823839524233143877797980545530986496 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-50588477847114197726888839271509691492415609945651658977801 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 3)) + (((-316696708108484119401262268004765061459305232805 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := flat_tangent x 0 3 (t := (550567184361 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-84289566363417064938878923992925632801574522636405 / 1461501637330902918203684832716283019655932542976 : ℚ))], (-53578798130451555888255760596687864926606990517463062616221701 / 401734511064747568885490523085290650630550748445698208825344 : ℚ)⟩, (3619 / 4096 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((-53578798130451555888255760596687864926606990517463062616221701 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-84289566363417064938878923992925632801574522636405 / 1461501637330902918203684832716283019655932542976 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-53578798130451555888255760596687864926606990517463062616221701 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 3)) + (((-84289566363417064938878923992925632801574522636405 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := flat_tangent x 0 3 (t := (2217167957141 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (940721 / 16384 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-1456404436216695861463094096331681468329438405 / 22300745198530623141535718272648361505980416 : ℚ))], (-57061224833165239988811804169164155265752341425403134543 / 383123885216472214589586756787577295904684780545900544 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((-57061224833165239988811804169164155265752341425403134543 / 383123885216472214589586756787577295904684780545900544 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-1456404436216695861463094096331681468329438405 / 22300745198530623141535718272648361505980416 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-57061224833165239988811804169164155265752341425403134543 / 383123885216472214589586756787577295904684780545900544 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 4)) + (((-1456404436216695861463094096331681468329438405 / 22300745198530623141535718272648361505980416 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := flat_tangent x 0 4 (t := (141666843663 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (460507 / 8192 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-4183764279974787117173651829715070205598204266805 / 91343852333181432387730302044767688728495783936 : ℚ))], (-1379419430826896841583805926111209975359161185451685671645301 / 12554203470773361527671578846415332832204710888928069025792 : ℚ)⟩, (7099 / 8192 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((-1379419430826896841583805926111209975359161185451685671645301 / 12554203470773361527671578846415332832204710888928069025792 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-4183764279974787117173651829715070205598204266805 / 91343852333181432387730302044767688728495783936 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1379419430826896841583805926111209975359161185451685671645301 / 12554203470773361527671578846415332832204710888928069025792 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 1 2)) + (((-4183764279974787117173651829715070205598204266805 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := flat_tangent x 1 2 (t := (1066446977861 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-73507534897501524700966445712724260078100880132405 / 1461501637330902918203684832716283019655932542976 : ℚ))], (-47670615800728278786690696553579048847882302981517424639651957 / 401734511064747568885490523085290650630550748445698208825344 : ℚ)⟩, (1093 / 8192 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((-47670615800728278786690696553579048847882302981517424639651957 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-73507534897501524700966445712724260078100880132405 / 1461501637330902918203684832716283019655932542976 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-47670615800728278786690696553579048847882302981517424639651957 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 1 2)) + (((-73507534897501524700966445712724260078100880132405 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := flat_tangent x 1 2 (t := (2165958605637 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (760249 / 16384 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (1836326562840552813391090644785996137572339137195 / 91343852333181432387730302044767688728495783936 : ℚ))], (-48921458644337712289017959400801083710934160435588854524093 / 12554203470773361527671578846415332832204710888928069025792 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((-48921458644337712289017959400801083710934160435588854524093 / 12554203470773361527671578846415332832204710888928069025792 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (1836326562840552813391090644785996137572339137195 / 91343852333181432387730302044767688728495783936 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-48921458644337712289017959400801083710934160435588854524093 / 12554203470773361527671578846415332832204710888928069025792 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 1 3)) + (((1836326562840552813391090644785996137572339137195 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := flat_tangent x 1 3 (t := (546889870573 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparseFast [(5, (-1 / 1 : ℚ)), (44, (2 / 1 : ℚ)), (45, (2 / 1 : ℚ)), (46, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (329375 / 16384 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(5, (-1 / 1 : ℚ)), (44, (2 / 1 : ℚ)), (45, (2 / 1 : ℚ)), (46, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (92724969357302896889368800591243924044395 / 5444517870735015415413993718908291383296 : ℚ))], (-83752783828205279828299243863863430472812564159501 / 11692013098647223345629478661730264157247460343808 : ℚ)⟩, (2125 / 16384 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((-83752783828205279828299243863863430472812564159501 / 11692013098647223345629478661730264157247460343808 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (92724969357302896889368800591243924044395 / 5444517870735015415413993718908291383296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-83752783828205279828299243863863430472812564159501 / 11692013098647223345629478661730264157247460343808 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 1 4)) + (((92724969357302896889368800591243924044395 / 5444517870735015415413993718908291383296 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := flat_tangent x 1 4 (t := (9651611901 / 8589934592 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (1528171331948780485873923972876520669387920163595 / 91343852333181432387730302044767688728495783936 : ℚ))], (-94194743788669994468524865007784405452399669175449743311451 / 12554203470773361527671578846415332832204710888928069025792 : ℚ)⟩, (14259 / 16384 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((-94194743788669994468524865007784405452399669175449743311451 / 12554203470773361527671578846415332832204710888928069025792 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (1528171331948780485873923972876520669387920163595 / 91343852333181432387730302044767688728495783936 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-94194743788669994468524865007784405452399669175449743311451 / 12554203470773361527671578846415332832204710888928069025792 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 1 4)) + (((1528171331948780485873923972876520669387920163595 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := flat_tangent x 1 4 (t := (623455318091 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparseFast [(6, (-1 / 1 : ℚ)), (25, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (137371 / 8192 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(6, (-1 / 1 : ℚ)), (25, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-1104913369085711447334091880357262191907960005 / 22300745198530623141535718272648361505980416 : ℚ))], (-44897003532375918308273255125167585731322919345514057649 / 383123885216472214589586756787577295904684780545900544 : ℚ)⟩, (7291 / 16384 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((-44897003532375918308273255125167585731322919345514057649 / 383123885216472214589586756787577295904684780545900544 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-1104913369085711447334091880357262191907960005 / 22300745198530623141535718272648361505980416 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-44897003532375918308273255125167585731322919345514057649 / 383123885216472214589586756787577295904684780545900544 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 2 3)) + (((-1104913369085711447334091880357262191907960005 / 22300745198530623141535718272648361505980416 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := flat_tangent x 2 3 (t := (135034105329 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-1211880212864738938662706869367221750863742725 / 22300745198530623141535718272648361505980416 : ℚ))], (-48536635493224277569688506921860457995781326814631090625 / 383123885216472214589586756787577295904684780545900544 : ℚ)⟩, (9093 / 16384 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((-48536635493224277569688506921860457995781326814631090625 / 383123885216472214589586756787577295904684780545900544 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-1211880212864738938662706869367221750863742725 / 22300745198530623141535718272648361505980416 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-48536635493224277569688506921860457995781326814631090625 / 383123885216472214589586756787577295904684780545900544 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 2 3)) + (((-1211880212864738938662706869367221750863742725 / 22300745198530623141535718272648361505980416 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := flat_tangent x 2 3 (t := (137155722945 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (3421509 / 65536 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-55 / 1 : ℚ))], (-128 / 1 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((-128 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-55 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-128 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 2 4)) + (((-55 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := flat_tangent x 2 4 (t := (2 / 1 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (3377201 / 65536 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (32033486072240158744059267236193202836303948225995 / 1461501637330902918203684832716283019655932542976 : ℚ))], (-877590845428524571098452389720622292828992475983748088711243 / 401734511064747568885490523085290650630550748445698208825344 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((-877590845428524571098452389720622292828992475983748088711243 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (32033486072240158744059267236193202836303948225995 / 1461501637330902918203684832716283019655932542976 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-877590845428524571098452389720622292828992475983748088711243 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 3 4)) + (((32033486072240158744059267236193202836303948225995 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := flat_tangent x 3 4 (t := (974223086203 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparseFast [(9, (-1 / 1 : ℚ)), (31, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (1436431 / 65536 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(9, (-1 / 1 : ℚ)), (31, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-67622846763 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (3447999 / 32768 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-67622846763 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-67622846763 / 68719476736 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (7528257283 / 17179869184 : ℚ)), (25, (-2113945095 / 68719476736 : ℚ))], (15914322557295876885 / 1180591620717411303424 : ℚ)⟩, (3447999 / 32768 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((15914322557295876885 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (7528257283 / 17179869184 : ℚ)), (25, (-2113945095 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((15914322557295876885 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((7528257283 / 17179869184 : ℚ) : ℝ) * (coord x 0 2) + (((-2113945095 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparseFast [(35, (-1 / 1 : ℚ)), (20, (-17 / 16 : ℚ)), (26, (4357979121 / 4294967296 : ℚ))], (-74085645057 / 68719476736 : ℚ)⟩, (50 / 1 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((-74085645057 / 68719476736 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(35, (-1 / 1 : ℚ)), (20, (-17 / 16 : ℚ)), (26, (4357979121 / 4294967296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-74085645057 / 68719476736 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((-17 / 16 : ℚ) : ℝ) * (coord x 0 0) + (((4357979121 / 4294967296 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparseFast [(37, (-1 / 1 : ℚ)), (22, (0 / 1 : ℚ)), (28, (786451787 / 17179869184 : ℚ))], (0 / 1 : ℚ)⟩, (50 / 1 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(37, (-1 / 1 : ℚ)), (22, (0 / 1 : ℚ)), (28, (786451787 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 2) + (((786451787 / 17179869184 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-67622846763 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (7525769 / 65536 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-67622846763 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-67622846763 / 68719476736 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (2404265775 / 4294967296 : ℚ)), (31, (-2113945095 / 68719476736 : ℚ))], (5082485842137623625 / 295147905179352825856 : ℚ)⟩, (7525769 / 65536 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((5082485842137623625 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (2404265775 / 4294967296 : ℚ)), (31, (-2113945095 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((5082485842137623625 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((2404265775 / 4294967296 : ℚ) : ℝ) * (coord x 0 2) + (((-2113945095 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (17 / 16 : ℚ)), (26, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (6081993 / 65536 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (17 / 16 : ℚ)), (26, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((17 / 16 : ℚ) : ℝ) * (coord x 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (-266354561 / 2147483648 : ℚ)), (27, (61597290071 / 68719476736 : ℚ))], (16406719155650863831 / 147573952589676412928 : ℚ)⟩, (6081993 / 65536 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((16406719155650863831 / 147573952589676412928 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (-266354561 / 2147483648 : ℚ)), (27, (61597290071 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((16406719155650863831 / 147573952589676412928 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-266354561 / 2147483648 : ℚ) : ℝ) * (coord x 1 1) + (((61597290071 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (0 / 1 : ℚ)), (28, (7528257283 / 17179869184 : ℚ))], (0 / 1 : ℚ)⟩, (6081993 / 65536 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (0 / 1 : ℚ)), (28, (7528257283 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 2) + (((7528257283 / 17179869184 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparseFast [(44, (-1 / 1 : ℚ)), (23, (3339443061 / 34359738368 : ℚ)), (29, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (2634999 / 65536 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(44, (-1 / 1 : ℚ)), (23, (3339443061 / 34359738368 : ℚ)), (29, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((3339443061 / 34359738368 : ℚ) : ℝ) * (coord x 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.2.2
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparseFast [(45, (-1 / 1 : ℚ)), (24, (56770532033 / 68719476736 : ℚ)), (30, (-61597290071 / 68719476736 : ℚ))], (-3496910929121698344343 / 4722366482869645213696 : ℚ)⟩, (2634999 / 65536 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((-3496910929121698344343 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(45, (-1 / 1 : ℚ)), (24, (56770532033 / 68719476736 : ℚ)), (30, (-61597290071 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-3496910929121698344343 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((56770532033 / 68719476736 : ℚ) : ℝ) * (coord x 1 1) + (((-61597290071 / 68719476736 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).2.2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r35 : Term ℚ 50 := ⟨⟨sparseFast [(46, (-1 / 1 : ℚ)), (25, (-2404265775 / 4294967296 : ℚ)), (31, (-24360872705 / 68719476736 : ℚ))], (58570012493763171375 / 295147905179352825856 : ℚ)⟩, (18533 / 4096 : ℚ)⟩
private theorem r35_valid (x : Configuration) (_hx : Contains box x) :
    (r35.row.rhs : ℝ) ≤ dot (fun i => (r35.row.weights i : ℝ)) (values x) := by
  change ((58570012493763171375 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(46, (-1 / 1 : ℚ)), (25, (-2404265775 / 4294967296 : ℚ)), (31, (-24360872705 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((58570012493763171375 / 295147905179352825856 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((-2404265775 / 4294967296 : ℚ) : ℝ) * (coord x 1 2) + (((-24360872705 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r36 : Term ℚ 50 := ⟨⟨sparseFast [(46, (-1 / 1 : ℚ)), (25, (-17688149337 / 34359738368 : ℚ)), (31, (-7528257283 / 17179869184 : ℚ))], (133160939069061871371 / 590295810358705651712 : ℚ)⟩, (2338471 / 65536 : ℚ)⟩
private theorem r36_valid (x : Configuration) (_hx : Contains box x) :
    (r36.row.rhs : ℝ) ≤ dot (fun i => (r36.row.weights i : ℝ)) (values x) := by
  change ((133160939069061871371 / 590295810358705651712 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(46, (-1 / 1 : ℚ)), (25, (-17688149337 / 34359738368 : ℚ)), (31, (-7528257283 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((133160939069061871371 / 590295810358705651712 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((-17688149337 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((-7528257283 / 17179869184 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.2.2
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r37 : Term ℚ 50 := ⟨⟨sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (17 / 16 : ℚ))], (0 / 1 : ℚ)⟩, (3421509 / 32768 : ℚ)⟩
private theorem r37_valid (x : Configuration) (_hx : Contains box x) :
    (r37.row.rhs : ℝ) ≤ dot (fun i => (r37.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (17 / 16 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (((17 / 16 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r38 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-56770532033 / 68719476736 : ℚ)), (30, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (3421509 / 32768 : ℚ)⟩
private theorem r38_valid (x : Configuration) (_hx : Contains box x) :
    (r38.row.rhs : ℝ) ≤ dot (fun i => (r38.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-56770532033 / 68719476736 : ℚ)), (30, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-56770532033 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r39 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (2404265775 / 4294967296 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (3421509 / 32768 : ℚ)⟩
private theorem r39_valid (x : Configuration) (_hx : Contains box x) :
    (r39.row.rhs : ℝ) ≤ dot (fun i => (r39.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (2404265775 / 4294967296 : ℚ)), (31, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((2404265775 / 4294967296 : ℚ) : ℝ) * (coord x 2 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r40 : Term ℚ 50 := ⟨⟨sparseFast [(20, (34048 / 34073 : ℚ)), (21, (0 / 1 : ℚ)), (22, (1305 / 34073 : ℚ))], (71994201 / 71996249 : ℚ)⟩, (871039 / 16384 : ℚ)⟩
private theorem r40_valid (x : Configuration) (_hx : Contains box x) :
    (r40.row.rhs : ℝ) ≤ dot (fun i => (r40.row.weights i : ℝ)) (values x) := by
  change ((71994201 / 71996249 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(20, (34048 / 34073 : ℚ)), (21, (0 / 1 : ℚ)), (22, (1305 / 34073 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((71994201 / 71996249 : ℚ) : ℝ) ≤ ((34048 / 34073 : ℚ) : ℝ) * (coord x 0 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 1) + (((1305 / 34073 : ℚ) : ℝ) * (coord x 0 2) + (0)))
  have hq : ((1089 / 1024 : ℚ) : ℝ) ≤ ((normBounds (box 0)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 0 (q := ((1089 / 1024 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r41 : Term ℚ 50 := ⟨⟨sparseFast [(23, (32 / 733 : ℚ)), (24, (-672 / 733 : ℚ)), (25, (-291 / 733 : ℚ))], (65109 / 65237 : ℚ)⟩, (1551593 / 65536 : ℚ)⟩
private theorem r41_valid (x : Configuration) (_hx : Contains box x) :
    (r41.row.rhs : ℝ) ≤ dot (fun i => (r41.row.weights i : ℝ)) (values x) := by
  change ((65109 / 65237 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(23, (32 / 733 : ℚ)), (24, (-672 / 733 : ℚ)), (25, (-291 / 733 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((65109 / 65237 : ℚ) : ℝ) ≤ ((32 / 733 : ℚ) : ℝ) * (coord x 1 0) + (((-672 / 733 : ℚ) : ℝ) * (coord x 1 1) + (((-291 / 733 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have hq : ((25 / 64 : ℚ) : ℝ) ≤ ((normBounds (box 1)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 1 (q := ((25 / 64 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r42 : Term ℚ 50 := ⟨⟨sparseFast [(26, (-2112 / 2117 : ℚ)), (27, (128 / 2117 : ℚ)), (28, (69 / 2117 : ℚ))], (2112 / 2117 : ℚ)⟩, (1666373 / 32768 : ℚ)⟩
private theorem r42_valid (x : Configuration) (_hx : Contains box x) :
    (r42.row.rhs : ℝ) ≤ dot (fun i => (r42.row.weights i : ℝ)) (values x) := by
  change ((2112 / 2117 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(26, (-2112 / 2117 : ℚ)), (27, (128 / 2117 : ℚ)), (28, (69 / 2117 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2112 / 2117 : ℚ) : ℝ) ≤ ((-2112 / 2117 : ℚ) : ℝ) * (coord x 2 0) + (((128 / 2117 : ℚ) : ℝ) * (coord x 2 1) + (((69 / 2117 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have hq : ((1 / 1 : ℚ) : ℝ) ≤ ((normBounds (box 2)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 2 (q := ((1 / 1 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r43 : Term ℚ 50 := ⟨⟨sparseFast [(29, (256 / 5325 : ℚ)), (30, (896 / 1065 : ℚ)), (31, (-2867 / 5325 : ℚ))], (1396297 / 1398345 : ℚ)⟩, (2807397 / 65536 : ℚ)⟩
private theorem r43_valid (x : Configuration) (_hx : Contains box x) :
    (r43.row.rhs : ℝ) ≤ dot (fun i => (r43.row.weights i : ℝ)) (values x) := by
  change ((1396297 / 1398345 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(29, (256 / 5325 : ℚ)), (30, (896 / 1065 : ℚ)), (31, (-2867 / 5325 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((1396297 / 1398345 : ℚ) : ℝ) ≤ ((256 / 5325 : ℚ) : ℝ) * (coord x 3 0) + (((896 / 1065 : ℚ) : ℝ) * (coord x 3 1) + (((-2867 / 5325 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have hq : ((289 / 1024 : ℚ) : ℝ) ≤ ((normBounds (box 3)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 3 (q := ((289 / 1024 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def terms : List (Term ℚ 50) := [r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43]
private theorem admissible (x : Configuration) (hx : Contains box x) :
    ∀ t ∈ terms, (t.row.rhs : ℝ) ≤ dot (fun i => (t.row.weights i : ℝ)) (values x) := by
  intro t ht
  simp only [terms, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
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
  · exact r35_valid x hx
  · exact r36_valid x hx
  · exact r37_valid x hx
  · exact r38_valid x hx
  · exact r39_valid x hx
  · exact r40_valid x hx
  · exact r41_valid x hx
  · exact r42_valid x hx
  · exact r43_valid x hx

private theorem arithmetic : sparseCheck lo hi objective terms (-180) = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g5Flat box := by
  intro x hx _
  have h := check_sound lo hi objective (values x) terms (-180)
    (valueBounds x hx) (admissible x hx)
    (by simpa only [sparseCheck_eq_check] using arithmetic)
  rw [PotentialId.tbpEnergy_eq, flat_energy_eq]
  change ((-180 : ℚ) : ℝ) < dot (fun i => (sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)] i : ℝ)) (values x) at h
  rw [dot_sparseFast] at h
  norm_num [values, add_assoc] at h ⊢
  exact h

private def address : List (Fin 7 × Bool) := [(3, true), (3, true), (4, false), (0, false), (0, false), (1, false), (5, false), (0, false), (2, false), (6, true), (3, true), (1, false), (5, false), (5, false), (1, false), (4, false), (2, true), (6, false), (2, false), (6, false), (4, false), (0, true), (6, false), (5, false), (2, true), (1, false), (6, true), (0, false), (3, true)]
private def stage0 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 :=
  blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 3 true = stage1 :=
  blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 3 true = stage2 :=
  blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 4 false = stage3 :=
  blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 0 false = stage4 :=
  blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 0 false = stage5 :=
  blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 1 false = stage6 :=
  blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 5 false = stage7 :=
  blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 0 false = stage8 :=
  blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage9_eq : child stage8 2 false = stage9 :=
  blockEq_sound (by decide +kernel)
private def stage10 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage10_eq : child stage9 6 true = stage10 :=
  blockEq_sound (by decide +kernel)
private def stage11 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage11_eq : child stage10 3 true = stage11 :=
  blockEq_sound (by decide +kernel)
private def stage12 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage12_eq : child stage11 1 false = stage12 :=
  blockEq_sound (by decide +kernel)
private def stage13 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage13_eq : child stage12 5 false = stage13 :=
  blockEq_sound (by decide +kernel)
private def stage14 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage14_eq : child stage13 5 false = stage14 :=
  blockEq_sound (by decide +kernel)
private def stage15 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage15_eq : child stage14 1 false = stage15 :=
  blockEq_sound (by decide +kernel)
private def stage16 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage16_eq : child stage15 4 false = stage16 :=
  blockEq_sound (by decide +kernel)
private def stage17 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage17_eq : child stage16 2 true = stage17 :=
  blockEq_sound (by decide +kernel)
private def stage18 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage18_eq : child stage17 6 false = stage18 :=
  blockEq_sound (by decide +kernel)
private def stage19 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage19_eq : child stage18 2 false = stage19 :=
  blockEq_sound (by decide +kernel)
private def stage20 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage20_eq : child stage19 6 false = stage20 :=
  blockEq_sound (by decide +kernel)
private def stage21 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage21_eq : child stage20 4 false = stage21 :=
  blockEq_sound (by decide +kernel)
private def stage22 : Block := ![⟨70866960384/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage22_eq : child stage21 0 true = stage22 :=
  blockEq_sound (by decide +kernel)
private def stage23 : Block := ![⟨70866960384/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage23_eq : child stage22 6 false = stage23 :=
  blockEq_sound (by decide +kernel)
private def stage24 : Block := ![⟨70866960384/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage24_eq : child stage23 5 false = stage24 :=
  blockEq_sound (by decide +kernel)
private def stage25 : Block := ![⟨70866960384/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage25_eq : child stage24 2 true = stage25 :=
  blockEq_sound (by decide +kernel)
private def stage26 : Block := ![⟨70866960384/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage26_eq : child stage25 1 false = stage26 :=
  blockEq_sound (by decide +kernel)
private def stage27 : Block := ![⟨70866960384/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 36507222016/68719476736, 38654705664/68719476736⟩]
private theorem stage27_eq : child stage26 6 true = stage27 :=
  blockEq_sound (by decide +kernel)
private def stage28 : Block := ![⟨70866960384/68719476736, 71940702208/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 36507222016/68719476736, 38654705664/68719476736⟩]
private theorem stage28_eq : child stage27 0 false = stage28 :=
  blockEq_sound (by decide +kernel)
private def stage29 : Block := ![⟨70866960384/68719476736, 71940702208/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 36507222016/68719476736, 38654705664/68719476736⟩]
private theorem stage29_eq : child stage28 3 true = stage29 :=
  blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq, stage20_eq, stage21_eq, stage22_eq, stage23_eq, stage24_eq, stage25_eq, stage26_eq, stage27_eq, stage28_eq, stage29_eq] <;> rfl

theorem cert171 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (0, false), (1, false), (5, false), (0, false), (2, false), (6, true), (3, true), (1, false), (5, false), (5, false), (1, false), (4, false), (2, true), (6, false), (2, false), (6, false), (4, false), (0, true), (6, false), (5, false), (2, true), (1, false), (6, true), (0, false), (3, true)]) := by
  change StrictOnBlock .g5Flat (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert171

end
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1133020.DualReplacement
