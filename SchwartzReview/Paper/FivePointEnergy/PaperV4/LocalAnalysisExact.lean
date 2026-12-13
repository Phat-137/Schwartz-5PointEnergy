module

public import FivePointEnergy.PaperV4.LocalAnalysis
import FivePointEnergy.Tasks.G2.Task_G2_1
import FivePointEnergy.Tasks.G2.Task_G2_5.Conditional
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
public import Mathlib.Analysis.Matrix.PosDef
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus
import Mathlib.Order.ConditionallyCompleteLattice.Finset

/-! The spectral and supremum statements in Schwartz v4, §5.2–§5.4. -/

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4.LocalAnalysisExact

open TaskStatements.G2
open scoped BigOperators Matrix Interval

/-- The Hessian in the seven coordinates of (46). -/
def hessian (F : Coordinates → ℝ) (q : Coordinates) : Matrix (Fin 7) (Fin 7) ℝ :=
  Matrix.of fun i j => mixedPartial ![i, j] F q

/-- The smallest eigenvalue of a real symmetric matrix. -/
def leastEigenvalue (A : Matrix (Fin 7) (Fin 7) ℝ) : ℝ := sInf (spectrum ℝ A)

/-- The supremum of the absolute derivatives of order `N` at the center, as in (55). -/
def centerDerivativeSup (F : Coordinates → ℝ) (N : ℕ) : ℝ :=
  ⨆ I : Fin N → Fin 7, |mixedPartial I F tbpCenter|

/-- The supremum of one absolute derivative on the closed cube, as in (48). -/
def derivativeSupOnCube (F : Coordinates → ℝ) {N : ℕ} (I : Fin N → Fin 7) : ℝ :=
  sSup ((fun q => |mixedPartial I F q|) '' localCube)

/-- The supremum over the derivatives of order `N` in (48). -/
def cubeDerivativeSup (F : Coordinates → ℝ) (N : ℕ) : ℝ :=
  ⨆ I : Fin N → Fin 7, derivativeSupOnCube F I

private theorem hessian_hermitian {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    (q : Coordinates) : (hessian F q).IsHermitian := by
  ext i j
  simp only [hessian, Matrix.conjTranspose_apply, star_trivial, Matrix.of_apply]
  unfold mixedPartial
  have hs := (hF.contDiffAt (x := q)).isSymmSndFDerivAt le_top
  convert (hs.iteratedFDeriv_cons (v := coordDirection j) (w := coordDirection i)) using 2 <;>
    funext k <;> fin_cases k <;> rfl

private theorem scalar_hermitian (r : ℝ) :
    (algebraMap ℝ (Matrix (Fin 7) (Fin 7) ℝ) r).IsHermitian := by
  change (Matrix.scalar (Fin 7) r).IsHermitian
  rw [Matrix.scalar_apply]
  exact Matrix.isHermitian_diagonal _

private theorem mem_shiftedSpectrum {A : Matrix (Fin 7) (Fin 7) ℝ} {x r : ℝ} :
    x ∈ spectrum ℝ (A - algebraMap ℝ _ r) ↔ x + r ∈ spectrum ℝ A := by
  rw [spectrum.mem_iff, spectrum.mem_iff, map_add]
  abel_nf

theorem lt_leastEigenvalue_iff {A : Matrix (Fin 7) (Fin 7) ℝ} (hA : A.IsHermitian) (r : ℝ) :
    r < leastEigenvalue A ↔ (A - algebraMap ℝ _ r).PosDef := by
  have hB := hA.sub (scalar_hermitian r)
  have hs : r < leastEigenvalue A ↔ ∀ x ∈ spectrum ℝ A, r < x := by
    rw [leastEigenvalue, hA.spectrum_real_eq_range_eigenvalues]
    change r < (⨅ i, hA.eigenvalues i) ↔ _
    obtain ⟨i, hi⟩ := exists_eq_ciInf_of_finite (f := hA.eigenvalues)
    constructor
    · rintro h x ⟨j, rfl⟩
      exact h.trans_le (ciInf_le (Set.finite_range _).bddBelow j)
    · intro h
      rw [← hi]
      exact h _ (Set.mem_range_self i)
  rw [hs, hB.posDef_iff_eigenvalues_pos]
  constructor
  · intro h i
    have hx : hB.eigenvalues i + r ∈ spectrum ℝ A :=
      mem_shiftedSpectrum.mp (hB.eigenvalues_mem_spectrum_real i)
    linarith [h _ hx]
  · intro h x hx
    have hy : x - r ∈ spectrum ℝ (A - algebraMap ℝ _ r) :=
      mem_shiftedSpectrum.mpr (by simpa only [sub_add_cancel] using hx)
    rw [hB.spectrum_real_eq_range_eigenvalues] at hy
    obtain ⟨i, hi⟩ := hy
    linarith [h i]

private theorem shifted_quadratic (A : Matrix (Fin 7) (Fin 7) ℝ) (r : ℝ) (x : Fin 7 → ℝ) :
    star x ⬝ᵥ ((A - algebraMap ℝ _ r) *ᵥ x) =
      (∑ i : Fin 7, ∑ j : Fin 7, x i * A i j * x j) - r * (∑ i : Fin 7, x i ^ 2) := by
  change star x ⬝ᵥ ((A - Matrix.scalar (Fin 7) r) *ᵥ x) = _
  rw [Matrix.sub_mulVec, dotProduct_sub, Matrix.scalar_apply, Matrix.diagonal_const_mulVec]
  simp only [dotProduct, Matrix.mulVec, Finset.mul_sum, Pi.smul_apply, smul_eq_mul,
    Pi.star_apply, star_trivial]
  congr 1
  · exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
  · exact Finset.sum_congr rfl fun i _ => by ring

private theorem lt_leastEigenvalue_iff_quadratic {A : Matrix (Fin 7) (Fin 7) ℝ}
    (hA : A.IsHermitian) (r : ℝ) :
    r < leastEigenvalue A ↔ ∀ x : Fin 7 → ℝ, x ≠ 0 →
      r * (∑ i : Fin 7, x i ^ 2) < ∑ i : Fin 7, ∑ j : Fin 7, x i * A i j * x j := by
  rw [lt_leastEigenvalue_iff hA, Matrix.posDef_iff_dotProduct_mulVec]
  simp only [hA.sub (scalar_hermitian r), true_and, shifted_quadratic, sub_pos]

private theorem center_mem_cube : tbpCenter ∈ localCube := by
  intro i
  norm_num

private theorem cube_compact : IsCompact localCube := by
  let e := PiLp.homeomorph 2 (fun _ : Fin 7 => ℝ)
  let box (i : Fin 7) := Set.Icc (tbpCenter i - 1 / 2 ^ (17 : ℕ))
    (tbpCenter i + 1 / 2 ^ (17 : ℕ))
  have hb : IsCompact (Set.pi Set.univ box) := isCompact_univ_pi fun _ => isCompact_Icc
  convert e.isCompact_preimage.mpr hb using 1
  ext q
  simp only [localCube, Set.mem_ofPred_eq, Set.mem_preimage, Set.mem_pi, Set.mem_univ,
    true_implies, box, Set.mem_Icc]
  constructor
  · intro h i
    obtain ⟨hlo,hhi⟩ := abs_le.mp (h i)
    change _ ≤ q i ∧ q i ≤ _
    exact ⟨by linarith, by linarith⟩
  · intro h i
    have hi := h i
    change _ ≤ q i ∧ q i ≤ _ at hi
    exact abs_le.mpr ⟨by linarith [hi.1], by linarith [hi.2]⟩

private theorem absPartial_le_centerSup (F : Coordinates → ℝ) {N : ℕ} (I : Fin N → Fin 7) :
    |mixedPartial I F tbpCenter| ≤ centerDerivativeSup F N := by
  unfold centerDerivativeSup
  exact le_ciSup (f := fun J : Fin N → Fin 7 => |mixedPartial J F tbpCenter|)
    (Set.finite_range _).bddAbove I

private theorem absPartial_le_cubeSup {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    {N : ℕ} (I : Fin N → Fin 7) {q : Coordinates} (hq : q ∈ localCube) :
    |mixedPartial I F q| ≤ cubeDerivativeSup F N := by
  have hc : Continuous (fun q => |mixedPartial I F q|) :=
    ((continuous_eval_const _).comp (hF.continuous_iteratedFDeriv (by simp))).abs
  exact (le_csSup (cube_compact.bddAbove_image hc.continuousOn) ⟨q, hq, rfl⟩).trans
    (le_ciSup (f := derivativeSupOnCube F) (Set.finite_range _).bddAbove I)

private theorem cubeDerivativeSup_le (F : Coordinates → ℝ) {N : ℕ} {M : ℝ}
    (hM : ∀ (I : Fin N → Fin 7) q, q ∈ localCube → |mixedPartial I F q| ≤ M) :
    cubeDerivativeSup F N ≤ M := by
  apply ciSup_le
  intro I
  apply csSup_le (Set.Nonempty.image _ ⟨tbpCenter, center_mem_cube⟩)
  rintro _ ⟨q, hq, rfl⟩
  exact hM I q hq

private theorem cubeDerivativeSup_nonneg {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F) (N : ℕ) :
    0 ≤ cubeDerivativeSup F N :=
  (abs_nonneg _).trans (absPartial_le_cubeSup hF (fun _ => 0) center_mem_cube)

def flatMatrix (A : Matrix (Fin 7) (Fin 7) ℝ) :
    EuclideanSpace ℝ (Fin 7 × Fin 7) := WithLp.toLp 2 (fun ij => A ij.1 ij.2)

/-- The Euclidean norm of the entries in (50). -/
def frobenius (A : Matrix (Fin 7) (Fin 7) ℝ) : ℝ := ‖flatMatrix A‖

private theorem hessianEntry_along_segment {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    (v : Coordinates) (t : ℝ) (i j : Fin 7) :
    HasDerivAt (fun s : ℝ => hessian F (tbpCenter + s • v) i j)
      (∑ k : Fin 7, v k * mixedPartial (Fin.cons k ![i,j]) F (tbpCenter + t • v)) t := by
  let p := tbpCenter + t • v
  let H := mixedPartial ![i, j] F
  have hsmooth := hF.differentiable_iteratedFDeriv (m := 2) (WithTop.coe_lt_top _)
  have hH : Differentiable ℝ H := hsmooth.continuousMultilinear_apply_const _
  have hp : HasDerivAt (fun s : ℝ => tbpCenter + s • v) v t := by
    change HasDerivAt ((fun _ : ℝ => tbpCenter) + (fun s => id s • v)) v t
    simpa only [one_smul, zero_add] using
      (hasDerivAt_const t tbpCenter).add ((hasDerivAt_id t).smul_const v)
  have hcoord (k : Fin 7) : fderiv ℝ H p (coordDirection k) =
      mixedPartial (Fin.cons k ![i,j]) F p := by
    let word : Fin 3 → Fin 7 := Fin.cons k ![i,j]
    have h := (hsmooth p).iteratedFDeriv_succ_apply_left'
      (m := fun l => coordDirection (word l))
    change fderiv ℝ (fun y => iteratedFDeriv ℝ 2 F y (fun l => coordDirection (![i, j] l))) p
      (coordDirection k) = _
    simpa only [word, mixedPartial, Fin.tail_def, Fin.cons_zero, Fin.cons_succ] using h.symm
  have h := (hH p).hasFDerivAt.comp_hasDerivAt t hp
  have hsum : fderiv ℝ H p v =
      ∑ k : Fin 7, v k * mixedPartial (Fin.cons k ![i,j]) F p := by
    calc
      _ = fderiv ℝ H p (∑ k : Fin 7, v k • coordDirection k) :=
        congrArg (fun x => fderiv ℝ H p x) (Tasks.G2.Task_G2_5.Conditional.coord_expand v)
      _ = _ := by simp only [map_sum, map_smul, hcoord, smul_eq_mul]
  change HasDerivAt _ (fderiv ℝ H p v) _ at h
  rw [hsum] at h
  exact h

/-- Equations (52)–(54) via the integral of the Hessian along the affine segment. -/
theorem frobenius_hessian_difference_le {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    {q : Coordinates} (hq : q ∈ localCube) :
    frobenius (hessian F q - hessian F tbpCenter) ≤ 7 * taylorScale * cubeDerivativeSup F 3 := by
  let v := q - tbpCenter
  let path (t : ℝ) := tbpCenter + t • v
  let D (t : ℝ) (ij : Fin 7 × Fin 7) :=
    ∑ k : Fin 7, v k * mixedPartial (Fin.cons k ![ij.1,ij.2]) F (path t)
  let e := (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 7 × Fin 7 => ℝ)).symm.toContinuousLinearMap
  let H (t : ℝ) := flatMatrix (hessian F (path t))
  let V (t : ℝ) := e (D t)
  let M := cubeDerivativeSup F 3
  let δ : ℝ := 1 / 2 ^ (17 : ℕ)
  have hM : 0 ≤ M := cubeDerivativeSup_nonneg hF 3
  have hderiv (t : ℝ) : HasDerivAt H (V t) t := by
    have h : HasDerivAt (fun t => fun ij : Fin 7 × Fin 7 => hessian F (path t) ij.1 ij.2)
        (D t) t := hasDerivAt_pi.mpr fun ij => hessianEntry_along_segment hF v t ij.1 ij.2
    exact (e.hasFDerivAt.comp_hasDerivAt t h)
  have hcV : Continuous V := by
    apply e.continuous.comp
    refine continuous_pi fun ij => continuous_finsetSum _ fun k _ => ?_
    apply continuous_const.mul
    apply ((continuous_eval_const _).comp (hF.continuous_iteratedFDeriv (by simp))).comp
    exact continuous_const.add (continuous_id.smul continuous_const)
  have hseg (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 1) : path t ∈ localCube := by
    intro i
    change |(tbpCenter + t • v) i - tbpCenter i| ≤ δ
    simpa [δ, PiLp.add_apply, PiLp.smul_apply, abs_mul, abs_of_nonneg ht.1] using
      (mul_le_of_le_one_left (abs_nonneg (v i)) ht.2).trans (hq i)
  have hv : ∑ k : Fin 7, v k ^ 2 ≤ 7 * δ ^ 2 := by
    calc
      _ ≤ ∑ _k : Fin 7, δ ^ 2 := Finset.sum_le_sum fun k _ => by
        rw [← sq_abs]
        exact pow_le_pow_left₀ (abs_nonneg _) (hq k) 2
      _ = _ := by simp
  have hspeed (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 1) : ‖V t‖ ≤ 49 * δ * M := by
    apply (sq_le_sq₀ (norm_nonneg _) (by positivity)).mp
    rw [EuclideanSpace.real_norm_sq_eq]
    change ∑ ij : Fin 7 × Fin 7, D t ij ^ 2 ≤ (49 * δ * M) ^ 2
    have hentry (ij : Fin 7 × Fin 7) : D t ij ^ 2 ≤ (7 * δ * M) ^ 2 := by
      let b (k : Fin 7) := mixedPartial (Fin.cons k ![ij.1,ij.2]) F (path t)
      have hb : ∑ k : Fin 7, b k ^ 2 ≤ 7 * M ^ 2 := by
        calc
          _ ≤ ∑ _k : Fin 7, M ^ 2 := Finset.sum_le_sum fun k _ => by
            rw [← sq_abs]
            exact pow_le_pow_left₀ (abs_nonneg _)
              (absPartial_le_cubeSup hF _ (hseg t ht)) 2
          _ = _ := by simp
      calc
        _ ≤ (∑ k : Fin 7, v k ^ 2) * (∑ k : Fin 7, b k ^ 2) :=
          Finset.sum_mul_sq_le_sq_mul_sq _ _ _
        _ ≤ (7 * δ ^ 2) * (7 * M ^ 2) := by gcongr
        _ = _ := by ring
    calc
      _ ≤ ∑ _ij : Fin 7 × Fin 7, (7 * δ * M) ^ 2 := Finset.sum_le_sum fun ij _ => hentry ij
      _ = _ := by simp; ring
  have hFTC := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (a := (0 : ℝ)) (b := (1 : ℝ)) (fun t _ => hderiv t) (hcV.intervalIntegrable _ _)
  have hnorm := intervalIntegral.norm_integral_le_of_norm_le_const (f := V) (a := (0 : ℝ))
    (b := (1 : ℝ)) (C := 49 * δ * M)
    (fun t ht => hspeed t (by
      have ht' := Set.uIoc_subset_uIcc ht
      rwa [Set.uIcc_of_le (zero_le_one : (0 : ℝ) ≤ 1)] at ht'))
  have hpath₁ : path 1 = q := by dsimp [path, v]; rw [one_smul]; abel
  have hpath₀ : path 0 = tbpCenter := by simp [path]
  rw [hFTC] at hnorm
  change ‖flatMatrix (hessian F (path 1)) - flatMatrix (hessian F (path 0))‖ ≤ _ at hnorm
  rw [hpath₁, hpath₀] at hnorm
  change ‖flatMatrix (hessian F q) - flatMatrix (hessian F tbpCenter)‖ ≤ _
  have hscale : 49 * δ = 7 * taylorScale := by
    rw [Tasks.G2.Task_G2_5.Conditional.taylorScale_eq]
    norm_num [δ]
  rw [hscale] at hnorm
  simpa only [sub_zero, abs_one, mul_one] using hnorm

/-- Lemma 5.2 (L1), stated with the smallest eigenvalue and the derivative supremum. -/
theorem lemma52 {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    (hM : cubeDerivativeSup F 3 < 2200 * leastEigenvalue (hessian F tbpCenter)) :
    ∀ q ∈ localCube, 0 < leastEigenvalue (hessian F q) := by
  let margin := (cubeDerivativeSup F 3 / 2200 + leastEigenvalue (hessian F tbpCenter)) / 2
  have hM0 := cubeDerivativeSup_nonneg hF 3
  have hmargin : margin < leastEigenvalue (hessian F tbpCenter) := by dsimp [margin]; linarith
  have hcenter := (lt_leastEigenvalue_iff_quadratic (hessian_hermitian hF tbpCenter) margin).mp
    hmargin
  intro q hq
  apply (lt_leastEigenvalue_iff_quadratic (hessian_hermitian hF q) 0).mpr
  intro x hx
  let D := hessian F q - hessian F tbpCenter
  let T := ∑ i : Fin 7, x i ^ 2
  let bound := 7 * taylorScale * cubeDerivativeSup F 3
  have hscale : 0 ≤ 7 * taylorScale := by
    rw [Tasks.G2.Task_G2_5.Conditional.taylorScale_eq]
    norm_num
  have hbound : 0 ≤ bound := mul_nonneg hscale hM0
  have hT : 0 ≤ T := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hbound_margin : bound ≤ margin := by
    have hsmall : cubeDerivativeSup F 3 ≤ 2200 * margin := by dsimp [margin]; linarith
    calc
      _ ≤ (7 * taylorScale) * (2200 * margin) := mul_le_mul_of_nonneg_left hsmall hscale
      _ ≤ _ := by rw [Tasks.G2.Task_G2_5.Conditional.taylorScale_eq]; linarith
  have hD : ∑ i : Fin 7, ∑ j : Fin 7, (D i j) ^ 2 ≤ bound ^ 2 := by
    have hnorm : ‖flatMatrix D‖ ≤ bound := frobenius_hessian_difference_le hF hq
    have hs := pow_le_pow_left₀ (norm_nonneg _) hnorm 2
    rw [EuclideanSpace.real_norm_sq_eq, Fintype.sum_prod_type] at hs
    exact hs
  have hxsq : ∑ i : Fin 7, ∑ j : Fin 7, (x i * x j) ^ 2 = T ^ 2 := by
    simp_rw [mul_pow, ← Finset.mul_sum, ← Finset.sum_mul, T, pow_two]
  have hprod : (∑ i : Fin 7, ∑ j : Fin 7, D i j * (x i * x j)) =
      ∑ i : Fin 7, ∑ j : Fin 7, x i * D i j * x j := by
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
  have hcs := Finset.sum_mul_sq_le_sq_mul_sq (Finset.univ : Finset (Fin 7 × Fin 7))
    (fun ij => D ij.1 ij.2) (fun ij => x ij.1 * x ij.2)
  simp only [Fintype.sum_prod_type] at hcs
  rw [hprod, hxsq] at hcs
  have habs : |∑ i : Fin 7, ∑ j : Fin 7, x i * D i j * x j| ≤ bound * T := by
    apply (sq_le_sq₀ (abs_nonneg _) (mul_nonneg hbound hT)).mp
    simpa only [sq_abs, mul_pow] using hcs.trans (mul_le_mul_of_nonneg_right hD (sq_nonneg T))
  have hdiff : (∑ i : Fin 7, ∑ j : Fin 7, x i * hessian F q i j * x j) -
      (∑ i : Fin 7, ∑ j : Fin 7, x i * hessian F tbpCenter i j * x j) =
        ∑ i : Fin 7, ∑ j : Fin 7, x i * D i j * x j := by
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    simp only [D, Matrix.sub_apply]
    ring
  have hlow := (abs_le.mp (habs.trans (mul_le_mul_of_nonneg_right hbound_margin hT))).1
  rw [← hdiff] at hlow
  rw [zero_mul]
  linarith [hcenter x hx]

/-- Lemma 5.4 (L21), in the spectral form of the paper. -/
theorem lemma54 (a : LocalPotential) : 39 < leastEigenvalue (hessian (localEnergy a) tbpCenter) := by
  apply (lt_leastEigenvalue_iff_quadratic
    (hessian_hermitian (Tasks.G2.Task_G2_1.smooth_localEnergy a) tbpCenter) 39).mpr
  intro x hx
  let v : Coordinates := WithLp.toLp 2 x
  have hv : v ≠ 0 := fun h => hx (congrArg (WithLp.ofLp : Coordinates → Fin 7 → ℝ) h)
  exact PaperV4.lemma54 a v hv

/-- Lemma 5.5 (L22), equation (56) for the four normalized energies. -/
theorem lemma55 (a : LocalPotential) : centerDerivativeSup (localEnergy a) 3 < 45893 ∧
    ∀ j : Fin 3, taylorScale ^ (j.val + 1) * centerDerivativeSup (localEnergy a) (j.val + 4) /
      ((j.val + 1).factorial : ℝ) < 75 := by
  constructor
  · obtain ⟨I, hI⟩ := exists_eq_ciSup_of_finite
      (f := fun I : Fin 3 → Fin 7 => |mixedPartial I (localEnergy a) tbpCenter|)
    rw [centerDerivativeSup, ← hI]
    exact PaperV4.lemma55.third a I
  · intro j
    obtain ⟨I, hI⟩ := exists_eq_ciSup_of_finite
      (f := fun I : Fin (j.val + 4) → Fin 7 => |mixedPartial I (localEnergy a) tbpCenter|)
    rw [centerDerivativeSup, ← hI]
    exact PaperV4.lemma55.higher a j I

/-- Lemma 5.6 (L23), expressed with the supremum over the whole cube. -/
theorem lemma56 (a : LocalPotential) : taylorScale ^ 4 * cubeDerivativeSup (localEnergy a) 7 /
    (4 : ℕ).factorial < 37664 := by
  obtain ⟨M, _, hs, hM⟩ := PaperV4.lemma56 a
  have hle := cubeDerivativeSup_le (localEnergy a) hM
  calc
    _ ≤ taylorScale ^ 4 * M / (4 : ℕ).factorial := by gcongr
    _ < 37664 := by norm_num at hs ⊢; exact hs

/-- Lemma 5.7 (L24), equation (57) after taking the supremum over all third derivatives. -/
theorem lemma57 {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F) :
    cubeDerivativeSup F 3 ≤ centerDerivativeSup F 3 +
      (∑ j : Fin 3, taylorScale ^ (j.val + 1) * centerDerivativeSup F (j.val + 4) /
        ((j.val + 1).factorial : ℝ)) + taylorScale ^ 4 * cubeDerivativeSup F 7 /
          (4 : ℕ).factorial := by
  apply cubeDerivativeSup_le
  intro I q hq
  let μ (j : Fin 3) := centerDerivativeSup F (j.val + 4)
  have hμ j : 0 ≤ μ j := (abs_nonneg _).trans (absPartial_le_centerSup F (fun _ => 0))
  have ht := PaperV4.lemma57 hF μ hμ (cubeDerivativeSup_nonneg hF 7)
    (fun _ J => absPartial_le_centerSup F J) (fun J _ hq' => absPartial_le_cubeSup hF J hq') q hq I
  have hI := absPartial_le_centerSup F I
  change _ ≤ centerDerivativeSup F 3 + (∑ j : Fin 3, taylorScale ^ (j.val + 1) * μ j /
    ((j.val + 1).factorial : ℝ)) + taylorScale ^ 4 * cubeDerivativeSup F 7 / (4 : ℕ).factorial
  norm_num only [Nat.factorial_succ, Nat.factorial_zero, Nat.reduceMul, Nat.cast_ofNat] at *
  linarith

/-- Lemma 5.3 (L2), obtained from the three estimates and the Taylor inequality. -/
theorem lemma53 (a : LocalPotential) :
    cubeDerivativeSup (localEnergy a) 3 < 2200 * leastEigenvalue (hessian (localEnergy a) tbpCenter) := by
  have h54 := lemma54 a
  have h55 := lemma55 a
  have h56 := lemma56 a
  have h57 := lemma57 (Tasks.G2.Task_G2_1.smooth_localEnergy a)
  rw [Fin.sum_univ_three] at h57
  linarith [h55.1, h55.2 0, h55.2 1, h55.2 2]

private theorem fderiv_positive_of_leastEigenvalue {F : Coordinates → ℝ}
    (hF : ContDiff ℝ ⊤ F) (q : Coordinates) (hpositive : 0 < leastEigenvalue (hessian F q))
    (v : Coordinates) (hv : v ≠ 0) :
    0 < iteratedFDeriv ℝ 2 F q (fun _ => v) := by
  have h := (lt_leastEigenvalue_iff_quadratic (hessian_hermitian hF q) 0).mp hpositive
    (fun i => v i) (fun hv' => hv (by ext i; exact congrFun hv' i))
  have heq : iteratedFDeriv ℝ 2 F q (fun _ => v) =
      ∑ i : Fin 7, ∑ j : Fin 7, v i * hessian F q i j * v j := by
    rw [Tasks.G2.Task_G2_5.Conditional.iteratedFDeriv_expand,
      ← (finTwoArrowEquiv (Fin 7)).symm.sum_comp, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    simp only [hessian, Matrix.of_apply, finTwoArrowEquiv_symm_apply, Fin.prod_univ_two,
      Matrix.cons_val_zero, Matrix.cons_val_one]
    ring
  rw [heq]
  simpa only [zero_mul] using h

/-- Apply Lemma 5.2 to a certified center margin and an upper bound on the third partials. -/
theorem hessianPositive_of_margin {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    {margin M : ℝ} (_hmargin : 0 < margin) (_hM : 0 ≤ M) (hsmall : M < 2200 * margin)
    (hcenter : ∀ v : Coordinates, v ≠ 0 → margin * (∑ i : Fin 7, v i ^ 2) <
      ∑ i : Fin 7, ∑ j : Fin 7, v i * mixedPartial ![i, j] F tbpCenter * v j)
    (hthird : ∀ q ∈ localCube, ∀ I : Fin 3 → Fin 7, |mixedPartial I F q| ≤ M) :
    ∀ q ∈ localCube, ∀ v : Coordinates, v ≠ 0 → 0 < iteratedFDeriv ℝ 2 F q (fun _ => v) := by
  have hcenterSpectrum : margin < leastEigenvalue (hessian F tbpCenter) := by
    apply (lt_leastEigenvalue_iff_quadratic (hessian_hermitian hF tbpCenter) margin).mpr
    intro x hx
    let v : Coordinates := WithLp.toLp 2 x
    have hv : v ≠ 0 := fun h => hx (congrArg (WithLp.ofLp : Coordinates → Fin 7 → ℝ) h)
    exact hcenter v hv
  have hthirdSup := cubeDerivativeSup_le F (fun I q hq => hthird q hq I)
  have hsmall' := hthirdSup.trans_lt (hsmall.trans (mul_lt_mul_of_pos_left hcenterSpectrum (by norm_num)))
  intro q hq
  exact fderiv_positive_of_leastEigenvalue hF q (lemma52 hF hsmall' q hq)

/-- The positive Hessian for the four normalized potentials of §5.2. -/
theorem localHessianPositive (a : LocalPotential) (q : Coordinates) (hq : q ∈ localCube)
    (v : Coordinates) (hv : v ≠ 0) :
    0 < iteratedFDeriv ℝ 2 (localEnergy a) q (fun _ => v) := by
  have hF := Tasks.G2.Task_G2_1.smooth_localEnergy a
  exact fderiv_positive_of_leastEigenvalue hF q (lemma52 hF (lemma53 a) q hq) v hv

end FivePointEnergy.PaperV4.LocalAnalysisExact
