module

public import FivePointEnergy.TaskStatements.G2
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Basic
import FivePointEnergy.Tasks.G2.Task_G2_2
public import FivePointEnergy.Tasks.G2.Task_G2_N
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.Matrix.PosDef

/-! Schwartz v4, §5.4: signs of the shifted centre characteristic polynomial. -/

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open TaskStatements.G2
open Tasks.G2.Task_G2_2 (M_eq centerHessian_eq)
open Tasks.G2.Task_G2_2.Data (M s)
open scoped BigOperators

/-- The centre Hessian matrix in the seven stereographic coordinates. -/
def centerHessianMatrix (a : LocalPotential) : Matrix (Fin 7) (Fin 7) ℝ :=
  Matrix.of (centerHessian a)

/-- The centre Hessian shifted by 39 times the identity. -/
def shiftedCenterHessian (a : LocalPotential) : Matrix (Fin 7) (Fin 7) ℝ :=
  centerHessianMatrix a - Matrix.scalar (Fin 7) 39

private def weights : Fin 7 → ℚ := ![1, 1, 1/3, 1, 1/3, 1, 1/3]

private def ratNegShifted (a : LocalPotential) : Matrix (Fin 7) (Fin 7) ℚ :=
  Matrix.of fun i j => -(M a i j * weights j)

private def S : Matrix (Fin 7) (Fin 7) ℝ := Matrix.diagonal s
private def T : Matrix (Fin 7) (Fin 7) ℝ :=
  Matrix.diagonal fun i => s i * (weights i : ℝ)

private theorem scale_inv : T * S = 1 := by
  rw [S, T, Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
  congr 1
  funext i
  have h : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  fin_cases i <;> norm_num [s, weights] <;> nlinarith

private theorem ratNegShifted_map (a : LocalPotential) :
    (ratNegShifted a).map (Rat.castHom ℝ) = S * (-shiftedCenterHessian a) * T := by
  ext i j
  rw [T, Matrix.mul_diagonal, S, Matrix.diagonal_mul]
  simp only [ratNegShifted, Matrix.map_apply, Matrix.of_apply, Rat.cast_neg, Rat.cast_mul,
    Rat.coe_castHom, shiftedCenterHessian, Matrix.neg_apply, Matrix.sub_apply, centerHessianMatrix,
    Matrix.scalar_apply, Matrix.diagonal_apply, centerHessian_eq, M_eq]
  split <;> ring

private theorem charpoly_eq_rat {R : Matrix (Fin 7) (Fin 7) ℚ}
    {H : Matrix (Fin 7) (Fin 7) ℝ} (hR : R.map (Rat.castHom ℝ) = S * (-H) * T) :
    (-H).charpoly = R.charpoly.map (Rat.castHom ℝ) := by
  rw [← Matrix.charpoly_map, hR, Matrix.charpoly_mul_comm, ← mul_assoc, scale_inv, one_mul]

/- Reflection of the three equatorial points splits the matrix into a four-dimensional
even block and a three-dimensional odd block. The columns below give the corresponding basis. -/
private def basisChange : Matrix (Fin 7) (Fin 7) ℚ := Matrix.of
  ![![1, 0, 0, 0, 0, 0, 0], ![0, 0, 1, 0, 0, 1, 0], ![0, 0, 0, 1, 0, 0, 1], ![0, 1, 0, 0, 0, 0, 0], ![0, 0, 0, 0, 1, 0, 0], ![0, 0, 1, 0, 0, -1, 0], ![0, 0, 0, -1, 0, 0, 1]]
private def basisChangeInv : Matrix (Fin 7) (Fin 7) ℚ := Matrix.of
  ![![1, 0, 0, 0, 0, 0, 0], ![0, 0, 0, 1, 0, 0, 0], ![0, 1/2, 0, 0, 0, 1/2, 0], ![0, 0, 1/2, 0, 0, 0, -1/2], ![0, 0, 0, 0, 1, 0, 0], ![0, 1/2, 0, 0, 0, -1/2, 0], ![0, 0, 1/2, 0, 0, 0, 1/2]]
private def leftBlock : LocalPotential → Matrix (Fin 4) (Fin 4) ℚ
  | .g4 => Matrix.of
      ![![-249, 0, 288, 96], ![0, -249, 288, -96], ![144, 144, -861, 0], ![144, -144, 0, -231]]
  | .g5Flat => Matrix.of
      ![![-871, -50, 960, 165], ![-50, -871, 960, -165], ![480, 480, -2661, 0], ![495/2, -495/2, 0, -231]]
  | .g6 => Matrix.of
      ![![-2841, 0, 2880, 576], ![0, -2841, 2880, -576], ![1440, 1440, -8655, 0], ![864, -864, 0, -609]]
  | .scaledG10Sharp => Matrix.of
      ![![-9393/2, 0, 9471/2, 603], ![0, -9393/2, 9471/2, -603], ![9471/4, 9471/4, -455259/32, 0], ![1809/2, -1809/2, 0, -40071/128]]
private def rightBlock : LocalPotential → Matrix (Fin 3) (Fin 3) ℚ
  | .g4 => Matrix.of
      ![![-249, -864, -96], ![-144, -825, 0], ![-48, 0, -51]]
  | .g5Flat => Matrix.of
      ![![-871, -2880, -165], ![-480, -2841, 0], ![-165/2, 0, -51]]
  | .g6 => Matrix.of
      ![![-2841, -8640, -576], ![-1440, -8601, 0], ![-288, 0, -177]]
  | .scaledG10Sharp => Matrix.of
      ![![-9393/2, -28413/2, -603], ![-9471/4, -28335/2, 0], ![-603/2, 0, -10029/128]]

private def blocked (A : Matrix (Fin 4) (Fin 4) ℚ) (B : Matrix (Fin 3) (Fin 3) ℚ) :
    Matrix (Fin 7) (Fin 7) ℚ :=
  (Matrix.reindex finSumFinEquiv finSumFinEquiv)
    (Matrix.fromBlocks A (0 : Matrix (Fin 4) (Fin 3) ℚ) 0 B)

set_option maxHeartbeats 0 in
private theorem basis_inv : basisChange * basisChangeInv = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> decide +kernel

set_option maxRecDepth 4096 in
set_option maxHeartbeats 0 in
private theorem change_basis (a : LocalPotential) :
    basisChangeInv * (ratNegShifted a * basisChange) = blocked (leftBlock a) (rightBlock a) := by
  ext i j
  cases a <;> fin_cases i <;> fin_cases j <;> decide +kernel

private theorem charpoly_eq_blocks {R : Matrix (Fin 7) (Fin 7) ℚ}
    {A : Matrix (Fin 4) (Fin 4) ℚ} {B : Matrix (Fin 3) (Fin 3) ℚ}
    (hR : basisChangeInv * (R * basisChange) = blocked A B) :
    R.charpoly = A.charpoly * B.charpoly := by
  calc
    _ = (basisChangeInv * (R * basisChange)).charpoly := by
      rw [Matrix.charpoly_mul_comm, mul_assoc, basis_inv, mul_one]
    _ = _ := by
      rw [hR, blocked, Matrix.charpoly_reindex, Matrix.charpoly_fromBlocks_zero₂₁]

private def centerCharacteristicCoeffs : LocalPotential → Fin 8 → ℚ
  | .g4 => ![1295156264853105, 546793743816315, 17271800735769, 203783246955,
      1086029019, 2614041, 2715, 1]
  | .g5Flat => ![2811005731989683316, 243306286869274722, 6486455738857617/2,
      29212007721795/2, 56456252145/2, 48221947/2, 8397, 1]
  | .g6 => ![8335071414005671609695, 210888552906082680219, 1074383602375800951,
      1559048283878715, 931096314981, 244201257, 26565, 1]
  | .scaledG10Sharp => ![584579254167061974921672243/16777216,
      2417877724335048096984103059/4194304, 34265487473123227686052245/4194304,
      4790978932580293157181/524288, 1935533189531297241/524288,
      10274573353131/16384, 171501/4, 1]

private def detFin : (n : ℕ) → Matrix (Fin n) (Fin n) ℚ → ℚ
  | 0, _ => 1
  | n+1, A => ∑ j : Fin (n+1), if A 0 j = 0 then 0 else
      (-1)^j.val * A 0 j * detFin n (A.submatrix Fin.succ j.succAbove)

private theorem detFin_eq (n : ℕ) (A : Matrix (Fin n) (Fin n) ℚ) :
    detFin n A = A.det := by
  induction n with
  | zero => simp [detFin, Matrix.det_fin_zero]
  | succ n ih =>
    rw [detFin, Matrix.det_succ_row_zero]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [ih]
    split <;> simp_all

private def detAt {n : ℕ} (A : Matrix (Fin n) (Fin n) ℚ) (x : ℚ) : ℚ :=
  detFin n (Matrix.of fun i j => (if i = j then x else 0) - A i j)

private theorem charpoly_eval {n : ℕ} (A : Matrix (Fin n) (Fin n) ℚ) (x : ℚ) :
    A.charpoly.eval x = detAt A x := by
  rw [Matrix.eval_charpoly, detAt, detFin_eq]
  congr

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem detAt_eq (a : LocalPotential) (i : Fin 8) :
    detAt (leftBlock a) (i.val : ℚ) * detAt (rightBlock a) (i.val : ℚ) =
      ∑ j : Fin 8, centerCharacteristicCoeffs a j * (i.val : ℚ)^j.val := by
  cases a <;> fin_cases i <;> decide +kernel

private theorem charpoly_eq_of_evals {R : Matrix (Fin 7) (Fin 7) ℚ}
    {A : Matrix (Fin 4) (Fin 4) ℚ} {B : Matrix (Fin 3) (Fin 3) ℚ} {c : Fin 8 → ℚ}
    (hR : R.charpoly = A.charpoly * B.charpoly)
    (h : ∀ i : Fin 8, detAt A (i.val : ℚ) * detAt B (i.val : ℚ) =
      ∑ j : Fin 8, c j * (i.val : ℚ)^j.val) :
    R.charpoly = ∑ j : Fin 8, Polynomial.monomial j.val (c j) := by
  let x (i : Fin 8) : ℚ := i.val
  have hx : Function.Injective x := by
    intro i j h
    apply Fin.ext
    change (i.val : ℚ) = (j.val : ℚ) at h
    exact_mod_cast h
  apply Polynomial.eq_of_natDegree_lt_card_of_eval_eq _ _ hx
  · intro i
    rw [Polynomial.eval_finsetSum, hR, Polynomial.eval_mul, charpoly_eval,
      charpoly_eval]
    simp only [Polynomial.eval_monomial]
    exact h i
  · have hdegree :
        (∑ j : Fin 8, Polynomial.monomial j.val (c j)).natDegree ≤ 7 := by
      apply Polynomial.natDegree_sum_le_of_forall_le
      intro j _
      exact (Polynomial.natDegree_monomial_le _).trans (Nat.le_of_lt_succ j.isLt)
    simpa [Matrix.charpoly_natDegree_eq_dim] using (Nat.lt_succ_of_le hdegree)

set_option maxHeartbeats 0 in
private theorem coeff_pos (a : LocalPotential) (j : Fin 8) : 0 < centerCharacteristicCoeffs a j := by
  cases a <;> fin_cases j <;> norm_num [centerCharacteristicCoeffs]

private theorem eval_charpoly_pos {H : Matrix (Fin 7) (Fin 7) ℝ} {R : Matrix (Fin 7) (Fin 7) ℚ}
    {c : Fin 8 → ℚ} (hR : R.map (Rat.castHom ℝ) = S * (-H) * T)
    (hpoly : R.charpoly = ∑ j : Fin 8, Polynomial.monomial j.val (c j))
    (hpos : ∀ j, 0 < c j) {x : ℝ} (hx : 0 ≤ x) :
    0 < (-H).charpoly.eval x := by
  rw [charpoly_eq_rat hR, hpoly]
  simp only [Polynomial.map_sum, Polynomial.map_monomial, Polynomial.eval_finsetSum,
    Polynomial.eval_monomial, Rat.coe_castHom]
  have h (j : Fin 8) : 0 < (c j : ℝ) := by exact_mod_cast hpos j
  have hconst : 0 < (c 0 : ℝ) * x^(0 : Fin 8).val := by simpa using h 0
  exact hconst.trans_le (Finset.single_le_sum (fun j _ => mul_nonneg (h j).le (pow_nonneg hx _))
    (Finset.mem_univ 0))

/-- The characteristic polynomial of 39I − H is positive on the nonnegative real axis. -/
theorem centerShiftedCharpoly_pos (a : LocalPotential) {x : ℝ} (hx : 0 ≤ x) :
    0 < (Matrix.charpoly (-shiftedCenterHessian a)).eval x :=
  eval_charpoly_pos (ratNegShifted_map a)
    (charpoly_eq_of_evals (charpoly_eq_blocks (change_basis a)) (detAt_eq a)) (coeff_pos a) hx

/-- The characteristic polynomial of H evaluated at 39 + t has negative value for t ≤ 0. -/
theorem centerCharpoly_shift_neg (a : LocalPotential) {t : ℝ} (ht : t ≤ 0) :
    (centerHessianMatrix a).charpoly.eval (39 + t) < 0 := by
  have h := centerShiftedCharpoly_pos a (neg_nonneg.mpr ht)
  rw [Matrix.eval_charpoly]
  rw [Matrix.eval_charpoly, shiftedCenterHessian] at h
  have hmat : Matrix.scalar (Fin 7) (-t) -
        -(centerHessianMatrix a - Matrix.scalar (Fin 7) 39) =
      -(Matrix.scalar (Fin 7) (39 + t) - centerHessianMatrix a) := by
    rw [map_neg, map_add]
    abel
  rw [hmat, Matrix.det_neg] at h
  norm_num at h
  simpa only [Matrix.scalar_apply] using h

private theorem hessian_hermitian {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F) :
    (Matrix.of fun i j : Fin 7 => mixedPartial ![i,j] F tbpCenter).IsHermitian := by
  ext i j
  simp only [Matrix.conjTranspose_apply, star_trivial, Matrix.of_apply]
  unfold mixedPartial
  have hc : ContDiffAt ℝ ⊤ F tbpCenter := hF.contDiffAt
  have h := hc.isSymmSndFDerivAt le_top
  convert (h.iteratedFDeriv_cons (v := coordDirection j) (w := coordDirection i)) using 2 <;>
    funext k <;> fin_cases k <;> rfl

private theorem quadratic_margin_of_charpoly {H : Matrix (Fin 7) (Fin 7) ℝ} (hH : H.IsHermitian)
    (hc : ∀ x : ℝ, 0 ≤ x → 0 < (-(H - Matrix.scalar (Fin 7) 39)).charpoly.eval x)
    (v : Coordinates) (hv : v ≠ 0) :
    39 * (∑ i : Fin 7, v i ^ 2) < ∑ i : Fin 7, ∑ j : Fin 7, v i * H i j * v j := by
  let M := H - Matrix.scalar (Fin 7) 39
  have hh : M.IsHermitian := hH.sub (by rw [Matrix.scalar_apply]; exact Matrix.isHermitian_diagonal _)
  have hp : M.PosDef := hh.posDef_iff_eigenvalues_pos.mpr fun i => by
    by_contra! hle
    let eigenvalue := hh.eigenvalues i
    have hroot : (M.charpoly).eval eigenvalue = 0 := by
      rw [hh.charpoly_eq, Polynomial.eval_prod]
      apply Finset.prod_eq_zero (Finset.mem_univ i)
      simp [eigenvalue]
    have hzero : ((-M).charpoly).eval (-eigenvalue) = 0 := by
      rw [Matrix.eval_charpoly] at hroot ⊢
      rw [show Matrix.scalar (Fin 7) (-eigenvalue) - -M =
        -(Matrix.scalar (Fin 7) eigenvalue - M) by
          change Matrix.scalar (Fin 7) (-eigenvalue) - -(H - Matrix.scalar (Fin 7) 39) =
            -(Matrix.scalar (Fin 7) eigenvalue - (H - Matrix.scalar (Fin 7) 39))
          rw [map_neg, sub_neg_eq_add, neg_sub]
          abel,
        Matrix.det_neg, hroot, mul_zero]
    exact (ne_of_gt (hc _ (neg_nonneg.mpr hle))) hzero
  have hv' : (fun i : Fin 7 => v i) ≠ 0 := by
    intro h
    apply hv
    ext i
    exact congrFun h i
  have hform := hp.dotProduct_mulVec_pos hv'
  dsimp only [M] at hform
  rw [Matrix.sub_mulVec, dotProduct_sub, Matrix.scalar_apply,
    Matrix.diagonal_const_mulVec] at hform
  simp only [dotProduct, Matrix.mulVec,
    Finset.mul_sum, Pi.smul_apply, smul_eq_mul, Pi.star_apply, star_trivial] at hform
  have heq : ∑ i : Fin 7, v i * (39 * v i) = 39 * ∑ i : Fin 7, v i ^ 2 := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => by ring
  rw [heq] at hform
  convert sub_pos.mp hform using 1
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring


/-- Lemma L21: the four centre Hessians have all eigenvalues strictly larger than 39. -/
theorem lemma54_via_charpoly (a : LocalPotential) (v : Coordinates) (hv : v ≠ 0) :
    39 * (∑ i : Fin 7, v i ^ 2) <
      ∑ i : Fin 7, ∑ j : Fin 7, v i * centerHessian a i j * v j :=
  quadratic_margin_of_charpoly
    (hessian_hermitian (Tasks.G2.Task_G2_1.smooth_localEnergy a))
    (fun _ hx => centerShiftedCharpoly_pos a hx) v hv

section Cubic

open Tasks.G2.Task_G2_N (cubic contDiff_cubic hessian hessEntry hessA hessB)

private def cubicHess : Matrix (Fin 7) (Fin 7) ℝ :=
  Matrix.of fun i j => 3 * mixedPartial ![i,j] cubic tbpCenter

private def cubicShift : Matrix (Fin 7) (Fin 7) ℝ :=
  cubicHess - Matrix.scalar (Fin 7) 39

private def cubicRational : Matrix (Fin 7) (Fin 7) ℚ := Matrix.of
  ![![-177, 108, 54, 0, 0, 108, -54], ![108, -1299/2, 0, 108, -108, -81/2, 0],
    ![162, 0, -489/2, -162, -54, 0, 567/4], ![0, 108, -54, -177, 0, 108, 54],
    ![0, -324, -54, 0, -177, 324, -54], ![108, -81/2, 0, 108, 108, -1299/2, 0],
    ![-162, 0, 567/4, 162, -54, 0, -489/2]]

private def cubicLeft : Matrix (Fin 4) (Fin 4) ℚ := Matrix.of
  ![![-177, 0, 216, 108], ![0, -177, 216, -108], ![108, 108, -690, 0], ![162, -162, 0, -1545/4]]

private def cubicRight : Matrix (Fin 3) (Fin 3) ℚ := Matrix.of
  ![![-177, -648, -108], ![-108, -609, 0], ![-54, 0, -411/4]]

private def cubicCoeffs : Fin 8 → ℚ :=
  ![6714081235835883/8, 4924489600092699/16, 10492374311487, 1070552778165/8,
    6110181513/8, 31696947/16, 2319, 1]

set_option maxHeartbeats 0 in
private theorem cubicRat_map : cubicRational.map (Rat.castHom ℝ) = S * (-cubicShift) * T := by
  ext i j
  rw [T, Matrix.mul_diagonal, S, Matrix.diagonal_mul]
  simp only [Matrix.map_apply, Rat.coe_castHom, Matrix.neg_apply, cubicShift, Matrix.sub_apply,
    cubicHess, Matrix.of_apply, hessian, hessEntry, Matrix.scalar_apply, Matrix.diagonal_apply]
  have h : Real.sqrt 3 ^ 2 = 3 := Real.sq_sqrt (by norm_num)
  fin_cases i <;> fin_cases j <;>
    norm_num [cubicRational, s, weights, hessA, hessB] <;> nlinarith

set_option maxRecDepth 4096 in
set_option maxHeartbeats 0 in
private theorem cubic_basis :
    basisChangeInv * (cubicRational * basisChange) = blocked cubicLeft cubicRight := by
  ext i j
  fin_cases i <;> fin_cases j <;> decide +kernel

set_option maxRecDepth 8192 in
set_option maxHeartbeats 0 in
private theorem cubic_eval (i : Fin 8) :
    detAt cubicLeft (i.val : ℚ) * detAt cubicRight (i.val : ℚ) =
      ∑ j : Fin 8, cubicCoeffs j * (i.val : ℚ)^j.val := by
  fin_cases i <;> decide +kernel

private theorem cubic_hess_hermitian : cubicHess.IsHermitian := by
  let H := Matrix.of fun i j : Fin 7 => mixedPartial ![i,j] cubic tbpCenter
  have hH : H.IsHermitian := hessian_hermitian contDiff_cubic
  ext i j
  have h := congrArg (fun A : Matrix (Fin 7) (Fin 7) ℝ => A i j) hH.eq
  simp only [H, Matrix.conjTranspose_apply, star_trivial, Matrix.of_apply] at h
  simp [cubicHess, h]

/-- The scaled cubic in §3.7 also satisfies the §5.4 characteristic-polynomial margin. -/
theorem scaledCubicCenterMargin_via_charpoly (v : Coordinates) (hv : v ≠ 0) :
    39 * (∑ i : Fin 7, v i^2) <
      3 * (∑ i : Fin 7, ∑ j : Fin 7, v i * mixedPartial ![i,j] cubic tbpCenter * v j) := by
  have hc := quadratic_margin_of_charpoly cubic_hess_hermitian (fun _ hx =>
    eval_charpoly_pos cubicRat_map (charpoly_eq_of_evals (charpoly_eq_blocks cubic_basis) cubic_eval)
      (fun j => by fin_cases j <;> norm_num [cubicCoeffs]) hx) v hv
  convert hc using 1
  simp only [cubicHess, Matrix.of_apply, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

end Cubic

end FivePointEnergy.PaperV4
