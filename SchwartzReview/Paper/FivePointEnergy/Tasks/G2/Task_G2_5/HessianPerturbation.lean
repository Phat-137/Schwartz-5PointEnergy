module

public import FivePointEnergy.TaskStatements.G2
import FivePointEnergy.Tasks.G2.Task_G2_5.Conditional
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Convex.Deriv

/-! Schwartz v4, Lemma 5.2 and Corollary 3.5, in the seven free avatar coordinates. -/

public section

noncomputable section

open scoped BigOperators

namespace FivePointEnergy.Tasks.G2.Task_G2_5.HessianPerturbation

open FivePointEnergy FivePointEnergy.TaskStatements.G2

private theorem segment_mem {q : Coordinates} (hq : q ∈ localCube)
    {s : ℝ} (hs : s ∈ Set.Icc (0 : ℝ) 1) :
    tbpCenter + s • (q - tbpCenter) ∈ localCube := by
  intro i
  have he : (tbpCenter + s • (q - tbpCenter)) i - tbpCenter i =
      s * (q - tbpCenter) i := by simp
  rw [he, abs_mul, abs_of_nonneg hs.1]
  exact (mul_le_of_le_one_left (abs_nonneg _) hs.2).trans (hq i)

private theorem sum_abs_le_scale {q : Coordinates} (hq : q ∈ localCube) :
    (∑ i : Fin 7, |(q - tbpCenter) i|) ≤ taylorScale := by
  rw [Conditional.taylorScale_eq]
  calc
    (∑ i : Fin 7, |(q - tbpCenter) i|) ≤ ∑ _i : Fin 7, (1 / 2 ^ 17 : ℝ) :=
      Finset.sum_le_sum fun i _ => hq i
    _ = 7 / 131072 := by norm_num

private theorem hessian_entry_difference {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    {M : ℝ} (hM : 0 ≤ M)
    (hthird : ∀ q ∈ localCube, ∀ I : Fin 3 → Fin 7, |mixedPartial I F q| ≤ M)
    {q : Coordinates} (hq : q ∈ localCube) (i j : Fin 7) :
    |mixedPartial ![i, j] F q - mixedPartial ![i, j] F tbpCenter| ≤ taylorScale * M := by
  let w := q - tbpCenter
  let H := mixedPartial ![i, j] F
  let path := fun s : ℝ => tbpCenter + s • w
  let f := H ∘ path
  have hsmooth := hF.differentiable_iteratedFDeriv (m := 2) (WithTop.coe_lt_top _)
  have hH : Differentiable ℝ H := hsmooth.continuousMultilinear_apply_const _
  have hpath (t : ℝ) : HasDerivAt path w t := by
    have hfun : (fun _ : ℝ => tbpCenter) + (fun s => id s • w) = path := by
      funext s
      simp [path]
    rw [← hfun]
    simpa only [one_smul, zero_add] using
      (hasDerivAt_const t tbpCenter).add ((hasDerivAt_id t).smul_const w)
  have hf : Differentiable ℝ f :=
    hH.comp fun t => (hpath t).differentiableAt
  obtain ⟨t, ht, htDeriv⟩ := exists_deriv_eq_slope f
    (show (0 : ℝ) < 1 from zero_lt_one) hf.continuous.continuousOn hf.differentiableOn
  have htpoint : path t ∈ localCube := segment_mem hq ⟨ht.1.le, ht.2.le⟩
  have hEnd : tbpCenter + w = q := by dsimp [w]; abel
  have hfDiff : deriv f t = H q - H tbpCenter := by
    simpa [f, path, hEnd] using htDeriv
  have hd : deriv f t = fderiv ℝ H (path t) w :=
    ((hH (path t)).hasFDerivAt.comp_hasDerivAt t (hpath t)).deriv
  have hcoordinate (k : Fin 7) :
      fderiv ℝ H (path t) (coordDirection k) =
        mixedPartial (Fin.cons k ![i, j]) F (path t) := by
    let word : Fin 3 → Fin 7 := Fin.cons k ![i, j]
    have he := (hsmooth (path t)).iteratedFDeriv_succ_apply_left'
      (m := fun l => coordDirection (word l))
    have hHexpand : H = fun y => iteratedFDeriv ℝ 2 F y (fun l => coordDirection (![i, j] l)) := by
      funext y
      rfl
    rw [hHexpand]
    simpa only [word, mixedPartial, Fin.tail_def, Fin.cons_zero, Fin.cons_succ] using he.symm
  have hsum : fderiv ℝ H (path t) w =
      ∑ k : Fin 7, w k * mixedPartial (Fin.cons k ![i, j]) F (path t) := by
    calc
      _ = fderiv ℝ H (path t) (∑ k : Fin 7, w k • coordDirection k) :=
        congrArg (fun x => fderiv ℝ H (path t) x) (Conditional.coord_expand w)
      _ = _ := by simp only [map_sum, map_smul, hcoordinate, smul_eq_mul]
  change |H q - H tbpCenter| ≤ taylorScale * M
  rw [← hfDiff, hd, hsum]
  calc
    _ ≤ ∑ k : Fin 7, |w k * mixedPartial (Fin.cons k ![i, j]) F (path t)| :=
      Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ k : Fin 7, |w k| * M := by
      refine Finset.sum_le_sum fun k _ => ?_
      rw [abs_mul]
      exact mul_le_mul_of_nonneg_left (hthird _ htpoint _) (abs_nonneg _)
    _ = (∑ k : Fin 7, |w k|) * M := by rw [Finset.sum_mul]
    _ ≤ _ := mul_le_mul_of_nonneg_right (sum_abs_le_scale hq) hM

/-- The squared Frobenius-norm perturbation estimate in equation (54). -/
theorem hessian_difference_frobenius_sq_le {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    {M : ℝ} (hM : 0 ≤ M)
    (hthird : ∀ q ∈ localCube, ∀ I : Fin 3 → Fin 7, |mixedPartial I F q| ≤ M)
    {q : Coordinates} (hq : q ∈ localCube) :
    (∑ i : Fin 7, ∑ j : Fin 7,
      (mixedPartial ![i, j] F q - mixedPartial ![i, j] F tbpCenter) ^ 2) ≤
      (7 * (taylorScale * M)) ^ 2 := by
  calc
    _ ≤ ∑ _i : Fin 7, ∑ _j : Fin 7, (taylorScale * M) ^ 2 := by
      refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
      rw [← sq_abs (mixedPartial ![i, j] F q - mixedPartial ![i, j] F tbpCenter)]
      exact pow_le_pow_left₀ (abs_nonneg _) (hessian_entry_difference hF hM hthird hq i j) 2
    _ = _ := by norm_num [Finset.sum_const]; ring

private theorem hessian_quadratic (F : Coordinates → ℝ) (q v : Coordinates) :
    iteratedFDeriv ℝ 2 F q (fun _ => v) =
      ∑ i : Fin 7, ∑ j : Fin 7, v i * mixedPartial ![i, j] F q * v j := by
  rw [Conditional.iteratedFDeriv_expand, ← (finTwoArrowEquiv (Fin 7)).symm.sum_comp,
    Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  simp only [finTwoArrowEquiv_symm_apply, Fin.prod_univ_two, Matrix.cons_val_zero,
    Matrix.cons_val_one]
  ring

/-- Lemma 5.2. The Hessian perturbation costs at most 49 times the cube's half-side
times the uniform bound on third partial derivatives, as a quadratic-form bound. -/
theorem positive_of_third_bound {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    {margin M : ℝ} (hmargin : 0 < margin) (hM0 : 0 ≤ M) (hM : M ≤ 2200 * margin)
    (hcenter : ∀ v : Coordinates, v ≠ 0 → margin * (∑ i : Fin 7, v i ^ 2) <
      ∑ i : Fin 7, ∑ j : Fin 7, v i * mixedPartial ![i, j] F tbpCenter * v j)
    (hthird : ∀ q ∈ localCube, ∀ I : Fin 3 → Fin 7, |mixedPartial I F q| ≤ M) :
    ∀ q ∈ localCube, ∀ v : Coordinates, v ≠ 0 →
      0 < iteratedFDeriv ℝ 2 F q (fun _ => v) := by
  intro q hq v hv
  let T : ℝ := ∑ i : Fin 7, v i ^ 2
  let E : ℝ := taylorScale * M
  let D (i j : Fin 7) := mixedPartial ![i, j] F q - mixedPartial ![i, j] F tbpCenter
  have hscale : 0 ≤ taylorScale := by rw [Conditional.taylorScale_eq]; norm_num
  have hE : 0 ≤ E := mul_nonneg hscale hM0
  have hT : 0 ≤ T := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hfactor : 7 * E ≤ margin := by
    calc
      _ ≤ 7 * taylorScale * (2200 * margin) := by
        rw [show 7 * E = (7 * taylorScale) * M by dsimp [E]; ring]
        exact mul_le_mul_of_nonneg_left hM (mul_nonneg (by norm_num) hscale)
      _ ≤ _ := by rw [Conditional.taylorScale_eq]; linarith
  have hD : (∑ i : Fin 7, ∑ j : Fin 7, (D i j) ^ 2) ≤ (7 * E) ^ 2 :=
    hessian_difference_frobenius_sq_le hF hM0 hthird hq
  have hvnorm : (∑ i : Fin 7, ∑ j : Fin 7, (v i * v j) ^ 2) = T ^ 2 := by
    calc
      _ = ∑ i : Fin 7, ∑ j : Fin 7, v i ^ 2 * v j ^ 2 := by simp_rw [mul_pow]
      _ = T * T := by simp_rw [← Finset.mul_sum, ← Finset.sum_mul, T]
      _ = T ^ 2 := by rw [pow_two]
  have hprod : (∑ i : Fin 7, ∑ j : Fin 7, D i j * (v i * v j)) =
      ∑ i : Fin 7, ∑ j : Fin 7, v i * D i j * v j := by
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    ring
  have hcs := Finset.sum_mul_sq_le_sq_mul_sq (Finset.univ : Finset (Fin 7 × Fin 7))
    (fun ij => D ij.1 ij.2) (fun ij => v ij.1 * v ij.2)
  simp only [Fintype.sum_prod_type] at hcs
  rw [hprod, hvnorm] at hcs
  have habs : |∑ i : Fin 7, ∑ j : Fin 7, v i * D i j * v j| ≤ (7 * E) * T := by
    apply (sq_le_sq₀ (abs_nonneg _) (by positivity)).mp
    simpa only [sq_abs, mul_pow] using hcs.trans (mul_le_mul_of_nonneg_right hD (sq_nonneg T))
  have hperturb : (7 * E) * T ≤ margin * T := mul_le_mul_of_nonneg_right hfactor hT
  have hdiff : (∑ i : Fin 7, ∑ j : Fin 7, v i * mixedPartial ![i, j] F q * v j) -
      (∑ i : Fin 7, ∑ j : Fin 7, v i * mixedPartial ![i, j] F tbpCenter * v j) =
        ∑ i : Fin 7, ∑ j : Fin 7, v i * D i j * v j := by
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun j _ => ?_
    dsimp [D]
    ring
  have hlow := (abs_le.mp (habs.trans hperturb)).1
  rw [← hdiff] at hlow
  rw [hessian_quadratic]
  linarith [hcenter v hv]

/-- The Hessian is positive definite with the certified margins in Lemmas 5.4–5.7. -/
theorem positive {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    (hcenter : ∀ v : Coordinates, v ≠ 0 → 39 * (∑ i : Fin 7, v i ^ 2) <
      ∑ i : Fin 7, ∑ j : Fin 7, v i * mixedPartial ![i, j] F tbpCenter * v j)
    (hthird : ∀ q ∈ localCube, ∀ I : Fin 3 → Fin 7, |mixedPartial I F q| < 83782) :
    ∀ q ∈ localCube, ∀ v : Coordinates, v ≠ 0 →
      0 < iteratedFDeriv ℝ 2 F q (fun _ => v) :=
  positive_of_third_bound hF (M := 83782) (by norm_num) (by norm_num) (by norm_num) hcenter
    fun q hq I => (hthird q hq I).le

/-- Corollary 3.5 for a single smooth energy. The line segment from the
stationary center is strictly convex because its second derivative is positive. -/
theorem center_lt_of_hessian {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    (hstat : ∀ i : Fin 7, mixedPartial (fun _ : Fin 1 => i) F tbpCenter = 0)
    (hpos : ∀ q ∈ localCube, ∀ v : Coordinates, v ≠ 0 →
      0 < iteratedFDeriv ℝ 2 F q (fun _ => v))
    {q : Coordinates} (hq : q ∈ localCube) (hne : q ≠ tbpCenter) :
    F tbpCenter < F q := by
  let v := q - tbpCenter
  have hv : v ≠ 0 := sub_ne_zero.mpr hne
  let g : ℝ → ℝ := fun s => F (tbpCenter + s • v)
  have hg : ContDiff ℝ ⊤ g := hF.comp (contDiff_const.add (contDiff_id.smul contDiff_const))
  have hstationary : deriv g 0 = 0 := by
    rw [← iteratedDeriv_one, Conditional.iteratedDeriv_line hF tbpCenter v,
      zero_smul, add_zero, Conditional.iteratedFDeriv_expand]
    refine Finset.sum_eq_zero fun r _ => ?_
    have hr : r = fun _ => r 0 := funext fun j => by fin_cases j; rfl
    rw [hr, hstat, mul_zero]
  have hconvex : StrictConvexOn ℝ (Set.Icc (0 : ℝ) 1) g := by
    refine strictConvexOn_of_deriv2_pos' (convex_Icc _ _) hg.continuous.continuousOn ?_
    intro t ht
    change 0 < deriv (deriv g) t
    have hsecond : iteratedDeriv 2 g t = deriv (deriv g) t := by
      rw [show (2 : ℕ) = 1 + 1 from rfl, iteratedDeriv_succ, iteratedDeriv_one]
    rw [← hsecond, Conditional.iteratedDeriv_line hF tbpCenter v]
    exact hpos _ (segment_mem hq ht) v hv
  have h := hconvex.lt_slope_of_hasDerivAt (Set.left_mem_Icc.mpr zero_le_one)
    (Set.right_mem_Icc.mpr zero_le_one) zero_lt_one
    ((hg.differentiable (by simp) 0).hasDerivAt)
  rw [hstationary] at h
  have hEnd : tbpCenter + v = q := by dsimp [v]; abel
  simpa [slope_def_field, g, hEnd, sub_pos] using h

end FivePointEnergy.Tasks.G2.Task_G2_5.HessianPerturbation
