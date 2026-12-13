module

public import FivePointEnergy.TaskStatements.G2
import FivePointEnergy.Tasks.G2.Task_G2_1
import FivePointEnergy.Tasks.G2.Task_G2_5.Conditional
import FivePointEnergy.Tasks.G2.Task_G2_4
import Mathlib.Analysis.Calculus.Taylor

/-! Taylor's bound for the third mixed partials in Schwartz v4, Lemmas 5.3 and 5.7. -/

noncomputable section

namespace FivePointEnergy.Tasks.G2.Task_G2_5.ThirdDerivativeBound

open FivePointEnergy FivePointEnergy.TaskStatements.G2

private def directional (F : Coordinates → ℝ) (i : Fin 7) (q : Coordinates) : ℝ :=
  fderiv ℝ F q (coordDirection i)

private theorem directional_smooth {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    (i : Fin 7) : ContDiff ℝ ⊤ (directional F i) :=
  (hF.fderiv_right le_top).clm_apply contDiff_const

private def thirdFunction (F : Coordinates → ℝ) (I : Fin 3 → Fin 7) : Coordinates → ℝ :=
  directional (directional (directional F (I 0)) (I 1)) (I 2)

private theorem thirdFunction_smooth {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    (I : Fin 3 → Fin 7) : ContDiff ℝ ⊤ (thirdFunction F I) :=
  directional_smooth (directional_smooth (directional_smooth hF _) _) _

private theorem thirdFunction_mixed {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    (I : Fin 3 → Fin 7) {k : ℕ} (J : Fin k → Fin 7) (q : Coordinates) :
    mixedPartial J (thirdFunction F I) q =
      mixedPartial (Fin.cons (I 0) (Fin.cons (I 1) (Fin.cons (I 2) J))) F q := by
  unfold mixedPartial thirdFunction
  change _ = iteratedFDeriv ℝ (k + 3) F q
    (coordDirection ∘ Fin.cons (I 0) (Fin.cons (I 1) (Fin.cons (I 2) J)))
  simp only [Fin.comp_cons]
  rw [Task_G2_4.iteratedFDeriv_succ_apply_cons _ F hF]
  change _ = iteratedFDeriv ℝ (k + 2) (directional F (I 0)) q _
  rw [Task_G2_4.iteratedFDeriv_succ_apply_cons _ _ (directional_smooth hF (I 0))]
  change _ = iteratedFDeriv ℝ (k + 1) (directional (directional F (I 0)) (I 1)) q _
  rw [Task_G2_4.iteratedFDeriv_succ_apply_cons _ _
    (directional_smooth (directional_smooth hF (I 0)) (I 1))]
  rfl

private theorem thirdFunction_eq {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    (I : Fin 3 → Fin 7) (q : Coordinates) :
    thirdFunction F I q = mixedPartial I F q := by
  have h := thirdFunction_mixed hF I (fun j : Fin 0 => j.elim0) q
  have hword : Fin.cons (I 0) (Fin.cons (I 1) (Fin.cons (I 2) (fun j : Fin 0 => j.elim0))) = I := by
    funext j
    fin_cases j <;> rfl
  rw [hword] at h
  simpa only [mixedPartial, iteratedFDeriv_zero_apply] using h

private theorem taylor_four {g : ℝ → ℝ} (hg : ContDiff ℝ ⊤ g) :
    ∃ τ ∈ Set.Ioo (0 : ℝ) 1, g 1 =
      g 0 + iteratedDeriv 1 g 0 + iteratedDeriv 2 g 0 / 2 +
        iteratedDeriv 3 g 0 / 6 + iteratedDeriv 4 g τ / 24 := by
  obtain ⟨τ, hτ, h⟩ := taylor_mean_remainder_lagrange_iteratedDeriv (f := g) (x₀ := 0) (x := 1)
    (n := 3) (by norm_num) (hg.of_le le_top).contDiffOn
  rw [Set.uIoo_of_le zero_le_one] at hτ
  refine ⟨τ, hτ, ?_⟩
  rw [taylor_within_apply, Set.uIcc_of_le zero_le_one] at h
  have hw (k : ℕ) : iteratedDerivWithin k g (Set.Icc 0 1) 0 = iteratedDeriv k g 0 :=
    iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_Icc zero_lt_one)
      (hg.of_le le_top).contDiffAt (Set.left_mem_Icc.mpr zero_le_one)
  simp only [hw, sub_zero, one_pow, mul_one, smul_eq_mul, Finset.sum_range_succ,
    Finset.sum_range_zero, zero_add, iteratedDeriv_zero] at h
  norm_num [Nat.factorial] at h
  rw [iteratedDeriv_one]
  linarith

private theorem abs_along_le {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    {v : Coordinates} (hv : ∑ i, |v i| ≤ taylorScale) {k : ℕ} {t M : ℝ} (hM : 0 ≤ M)
    (h : ∀ J : Fin k → Fin 7, |mixedPartial J F (tbpCenter + t • v)| ≤ M) :
    |iteratedDeriv k (fun u : ℝ => F (tbpCenter + u • v)) t| ≤ M * taylorScale ^ k := by
  rw [Conditional.iteratedDeriv_line hF]
  exact (Conditional.abs_iteratedFDeriv_le h v).trans
    (mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (Finset.sum_nonneg fun i _ => abs_nonneg (v i)) hv k) hM)

/-- Lemma 5.7, formula (57), for uniform bounds on each order of derivative. -/
public theorem thirdPartialTaylor {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    (μ : Fin 3 → ℝ) {M : ℝ} (hμ : ∀ j, 0 ≤ μ j) (hM : 0 ≤ M)
    (hcenter : ∀ (j : Fin 3) (J : Fin (j.val + 4) → Fin 7),
      |mixedPartial J F tbpCenter| ≤ μ j)
    (hglobal : ∀ (J : Fin 7 → Fin 7) (x : Coordinates), x ∈ localCube →
      |mixedPartial J F x| ≤ M)
    (q : Coordinates) (hq : q ∈ localCube) (I : Fin 3 → Fin 7) :
    |mixedPartial I F q| ≤ |mixedPartial I F tbpCenter| +
      (∑ j : Fin 3, taylorScale ^ (j.val + 1) * μ j / ((j.val + 1).factorial : ℝ)) +
      taylorScale ^ 4 * M / 24 := by
  let v := q - tbpCenter
  have hv (i : Fin 7) : |v i| ≤ 1 / 2 ^ (17 : ℕ) := by simpa [v] using hq i
  have hline (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 1) : tbpCenter + t • v ∈ localCube := by
    intro i
    simpa only [localCube, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, add_sub_cancel_left,
      abs_mul, abs_of_nonneg ht.1] using
      (mul_le_of_le_one_left (abs_nonneg (v i)) ht.2).trans (hv i)
  have hsum : ∑ i, |v i| ≤ taylorScale := by
    rw [Conditional.taylorScale_eq]
    calc
      ∑ i, |v i| ≤ ∑ _ : Fin 7, (1 / 2 ^ (17 : ℕ) : ℝ) :=
        Finset.sum_le_sum fun i _ => hv i
      _ = 7 / 131072 := by norm_num
  let f := thirdFunction F I
  let g : ℝ → ℝ := fun t => f (tbpCenter + t • v)
  have hf : ContDiff ℝ ⊤ f := thirdFunction_smooth hF I
  have hg : ContDiff ℝ ⊤ g := hf.comp (contDiff_const.add (contDiff_id.smul contDiff_const))
  obtain ⟨τ, hτ, hTaylor⟩ := taylor_four hg
  have h0 : g 0 = mixedPartial I F tbpCenter := by simp [g, f, thirdFunction_eq hF I]
  have hcoeff (j : Fin 3) :
      |iteratedDeriv (j.val + 1) g 0| / ((j.val + 1).factorial : ℝ) ≤
        taylorScale ^ (j.val + 1) * μ j / ((j.val + 1).factorial : ℝ) := by
    have hscaled := abs_along_le hf hsum (k := j.val + 1) (t := 0) (hμ j) (by
        intro J
        simp only [zero_smul, add_zero, f]
        rw [thirdFunction_mixed hF I]
        exact hcenter j _)
    rw [mul_comm (taylorScale ^ (j.val + 1)) (μ j)]
    exact div_le_div_of_nonneg_right hscaled (by positivity)
  have hrem : |iteratedDeriv 4 g τ| / 24 ≤ taylorScale ^ 4 * M / 24 := by
    have hscaled := abs_along_le hf hsum (k := 4) (t := τ) hM (fun J => by
      change |mixedPartial J (thirdFunction F I) _| ≤ M
      rw [thirdFunction_mixed hF I]
      exact hglobal _ _ (hline τ ⟨hτ.1.le, hτ.2.le⟩))
    rw [mul_comm (taylorScale ^ 4) M]
    exact div_le_div_of_nonneg_right hscaled (by norm_num)
  have h1 : |iteratedDeriv 1 g 0| ≤ taylorScale * μ 0 := by simpa using hcoeff 0
  have h2 : |iteratedDeriv 2 g 0 / 2| ≤ taylorScale ^ 2 * μ 1 / 2 := by
    simpa [abs_div, Nat.factorial] using hcoeff 1
  have h3 : |iteratedDeriv 3 g 0 / 6| ≤ taylorScale ^ 3 * μ 2 / 6 := by
    simpa [abs_div, Nat.factorial] using hcoeff 2
  have h4 : |iteratedDeriv 4 g τ / 24| ≤ taylorScale ^ 4 * M / 24 := by
    simpa [abs_div] using hrem
  have hq' : tbpCenter + v = q := by dsimp [v]; abel
  have hg1 : g 1 = mixedPartial I F q := by simp [g, f, hq', thirdFunction_eq hF I]
  rw [← hg1, ← h0, hTaylor, Fin.sum_univ_three]
  norm_num [Nat.factorial]
  rw [iteratedDeriv_one] at h1
  exact abs_le.mpr
    ⟨by linarith [neg_abs_le (g 0), (abs_le.mp h1).1, (abs_le.mp h2).1,
        (abs_le.mp h3).1, (abs_le.mp h4).1],
      by linarith [le_abs_self (g 0), (abs_le.mp h1).2, (abs_le.mp h2).2,
        (abs_le.mp h3).2, (abs_le.mp h4).2]⟩

/-- Lemma 5.3. Substitution of the verified coefficients into Lemma 5.7. -/
public theorem thirdPartial_lt (h₃ : G2_3) (h₇ : G2_6) (a : LocalPotential)
    (q : Coordinates) (hq : q ∈ localCube) (I : Fin 3 → Fin 7) :
    |mixedPartial I (localEnergy a) q| < 83782 := by
  obtain ⟨M, hM, hrem, hglobal⟩ := h₇.energy a
  have hscale : 0 < taylorScale := by rw [Conditional.taylorScale_eq]; norm_num
  let μ (j : Fin 3) := 75 * ((j.val + 1).factorial : ℝ) / taylorScale ^ (j.val + 1)
  have hμ (j : Fin 3) : 0 ≤ μ j := by dsimp [μ]; positivity
  have hcoeff (j : Fin 3) (J : Fin (j.val + 4) → Fin 7) :
      |mixedPartial J (localEnergy a) tbpCenter| ≤ μ j := by
    dsimp [μ]
    rw [le_div_iff₀ (pow_pos hscale _), mul_comm]
    exact le_of_lt ((div_lt_iff₀ (by positivity)).mp (h₃.higher a j J))
  have h := thirdPartialTaylor (Task_G2_1.proof.smooth a) μ hμ hM hcoeff hglobal q hq I
  have hterm (j : Fin 3) :
      taylorScale ^ (j.val + 1) * μ j / ((j.val + 1).factorial : ℝ) = 75 := by
    dsimp [μ]
    field_simp [hscale.ne', Nat.cast_ne_zero.mpr (Nat.factorial_ne_zero _)]
  simp_rw [hterm, Finset.sum_const] at h
  norm_num at h
  linarith [h₃.third a I]


/-- First-order Taylor bound for a third mixed partial on the closed cube. -/
public theorem thirdPartial_le_of_fifth {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    {A B C : ℝ} (hB : 0 ≤ B) (hC : 0 ≤ C)
    (hthird : ∀ I : Fin 3 → Fin 7, |mixedPartial I F tbpCenter| ≤ A)
    (hfourth : ∀ I : Fin 4 → Fin 7, |mixedPartial I F tbpCenter| ≤ B)
    (hfifth : ∀ (I : Fin 5 → Fin 7) (q : Coordinates), q ∈ localCube →
      |mixedPartial I F q| ≤ C)
    (q : Coordinates) (hq : q ∈ localCube) (I : Fin 3 → Fin 7) :
    |mixedPartial I F q| ≤ A + B * taylorScale + C * taylorScale ^ 2 / 2 := by
  let v := q - tbpCenter
  have hv (i : Fin 7) : |v i| ≤ 1 / 2 ^ (17 : ℕ) := by simpa [v] using hq i
  have hline (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 1) : tbpCenter + t • v ∈ localCube := by
    intro i
    simpa only [localCube, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul, add_sub_cancel_left,
      abs_mul, abs_of_nonneg ht.1] using
      (mul_le_of_le_one_left (abs_nonneg (v i)) ht.2).trans (hv i)
  have hsum : ∑ i, |v i| ≤ taylorScale := by
    rw [Conditional.taylorScale_eq]
    calc
      ∑ i, |v i| ≤ ∑ _ : Fin 7, (1 / 2 ^ (17 : ℕ) : ℝ) :=
        Finset.sum_le_sum fun i _ => hv i
      _ = 7 / 131072 := by norm_num
  let f := thirdFunction F I
  let g : ℝ → ℝ := fun t => f (tbpCenter + t • v)
  have hf : ContDiff ℝ ⊤ f := thirdFunction_smooth hF I
  have hg : ContDiff ℝ ⊤ g := hf.comp (contDiff_const.add (contDiff_id.smul contDiff_const))
  obtain ⟨τ, hτ, hTaylor⟩ :=
    taylor_mean_remainder_lagrange_iteratedDeriv (f := g) (x₀ := 0) (x := 1)
      (n := 1) (by norm_num) (hg.of_le le_top).contDiffOn
  rw [Set.uIoo_of_le zero_le_one] at hτ
  rw [taylor_within_apply, Set.uIcc_of_le zero_le_one] at hTaylor
  have hw (k : ℕ) : iteratedDerivWithin k g (Set.Icc 0 1) 0 = iteratedDeriv k g 0 :=
    iteratedDerivWithin_eq_iteratedDeriv (uniqueDiffOn_Icc zero_lt_one)
      (hg.of_le le_top).contDiffAt (Set.left_mem_Icc.mpr zero_le_one)
  simp only [hw, sub_zero, one_pow, mul_one, smul_eq_mul, Finset.sum_range_succ,
    Finset.sum_range_zero, zero_add, iteratedDeriv_zero] at hTaylor
  norm_num [Nat.factorial] at hTaylor
  have hg1 : g 1 = g 0 + iteratedDeriv 1 g 0 + iteratedDeriv 2 g τ / 2 := by
    rw [iteratedDeriv_one]
    linarith
  have h0 : |g 0| ≤ A := by
    simpa [g, f, thirdFunction_eq hF I] using hthird I
  have h1 : |iteratedDeriv 1 g 0| ≤ B * taylorScale := by
    simpa only [pow_one] using abs_along_le hf hsum (k := 1) (t := 0) hB (fun J => by
      simp only [zero_smul, add_zero, f]
      rw [thirdFunction_mixed hF I]
      exact hfourth _)
  have h2 : |iteratedDeriv 2 g τ / 2| ≤ C * taylorScale ^ 2 / 2 := by
    rw [abs_div, abs_of_pos (by norm_num : (0 : ℝ) < 2)]
    apply div_le_div_of_nonneg_right _ (by norm_num)
    exact abs_along_le hf hsum (k := 2) (t := τ) hC (fun J => by
      change |mixedPartial J (thirdFunction F I) _| ≤ C
      rw [thirdFunction_mixed hF I]
      exact hfifth _ _ (hline τ ⟨hτ.1.le, hτ.2.le⟩))
  have hq' : tbpCenter + v = q := by dsimp [v]; abel
  have hb : |g 1| ≤ A + B * taylorScale + C * taylorScale ^ 2 / 2 := by
    rw [hg1]
    exact abs_le.mpr
      ⟨by linarith [(abs_le.mp h0).1, (abs_le.mp h1).1, (abs_le.mp h2).1],
        by linarith [(abs_le.mp h0).2, (abs_le.mp h1).2, (abs_le.mp h2).2]⟩
  simpa [g, f, hq', thirdFunction_eq hF I] using hb

end FivePointEnergy.Tasks.G2.Task_G2_5.ThirdDerivativeBound
