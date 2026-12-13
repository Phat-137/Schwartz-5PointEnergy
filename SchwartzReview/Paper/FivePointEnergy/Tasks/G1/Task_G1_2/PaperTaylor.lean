module

public import FivePointEnergy.TaskStatements.G1
import FivePointEnergy.Tasks.G1.Task_G1_N.Bernstein
import Mathlib.Analysis.Complex.ExponentialBounds
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! The fifth-order Taylor lower bounds for the six rows of Schwartz v4, §4.7. -/

noncomputable section

open scoped BigOperators
open Set Real
open FivePointEnergy.Contracts

namespace FivePointEnergy.Tasks.G1.Task_G1_2.PaperTaylor

open FivePointEnergy.Tasks.G1.Task_G1_N.Bernstein (Ball)

private def base : Fin 3 → ℚ := ![2, 3, 4]
private def lo : Fin 3 → ℚ := ![693147180/10^9, 1098612288/10^9, 1386294361/10^9]
private def hi : Fin 3 → ℚ := ![693147181/10^9, 1098612289/10^9, 1386294362/10^9]

private def rate (j : Fin 3) : ℝ := (-1/2 : ℝ) * log (base j)
private def rateBall (j : Fin 3) : Ball := Ball.exactQ (-1/2) * Ball.segment (lo j) (hi j)

private theorem log_bounds (j : Fin 3) :
    (lo j : ℝ) ≤ log (base j) ∧ log (base j) ≤ (hi j : ℝ) := by
  apply logCheck_sound (n := 30)
  fin_cases j <;> decide +kernel

private theorem rate_mem (j : Fin 3) : (rateBall j).Holds (rate j) := by
  have h := Ball.mul_mem (Ball.exact_mem (-1/2))
    (Ball.segment_mem (log_bounds j).1 (log_bounds j).2)
  norm_num [rateBall, rate] at h ⊢
  exact h

private theorem rate_abs (j : Fin 3) : |rate j| ≤ 7/10 := by
  obtain ⟨hl, hh⟩ := log_bounds j
  rw [rate, abs_le]
  fin_cases j <;> norm_num [base, lo, hi] at hl hh ⊢ <;> constructor <;> linarith

private theorem exp_rate (j : Fin 3) (t : ℝ) :
    exp (rate j*t) = (base j : ℝ)^(-t/2) := by
  rw [rpow_def_of_pos (by fin_cases j <;> norm_num [base]), rate]
  congr 1
  ring

private theorem negRate_bounds (j : Fin 3) : 0 ≤ -rate j ∧ -rate j ≤ 347/500 := by
  obtain ⟨hl, hh⟩ := log_bounds j
  unfold rate
  fin_cases j <;> norm_num [base, lo, hi] at hl hh ⊢ <;> constructor <;> linarith

private theorem sixth_derivative_bounds {r s : ℝ} (hr : 0 ≤ -r ∧ -r ≤ 347/500)
    (hs : s ∈ Icc (0 : ℝ) 1) :
    |iteratedDeriv 6 (fun t => exp (r*t)) s| < 1 ∧
    |iteratedDeriv 6 (fun t => t * exp (r*t)) s| < 1 := by
  have he : 0 ≤ exp (r*s) := (exp_pos _).le
  have hent : exp (r*s) ≤ 1 :=
    exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonneg.mp hr.1) hs.1)
  constructor
  · rw [iteratedDeriv_exp_const_mul]
    have h₁ : |r^6 * exp (r*s)| ≤ (347/500 : ℝ)^6 := by
      rw [abs_mul, abs_pow, abs_of_nonneg he, abs_of_nonpos (neg_nonneg.mp hr.1)]
      simpa using mul_le_mul (pow_le_pow_left₀ hr.1 hr.2 6) hent he
        (pow_nonneg (by norm_num) 6)
    exact h₁.trans_lt (by norm_num)
  · have hderiv : iteratedDeriv 6 (fun t => t * exp (r*t)) s =
        (-r)^5 * ((-r)*s - 6) * exp (r*s) := by
      have hDiff : ContDiffAt ℝ 6 (fun t => exp (r*t)) s :=
        (Real.contDiff_exp.comp (contDiff_const.mul contDiff_id)).contDiffAt
      have hId : ContDiffAt ℝ 6 (fun t : ℝ => t) s := contDiff_id.contDiffAt
      rw [iteratedDeriv_fun_mul hId hDiff]
      norm_num [Finset.sum_range_succ, iteratedDeriv_fun_id, iteratedDeriv_exp_const_mul]
      ring
    have hrst : (-r)*s ≤ 347/500 := by
      simpa using mul_le_mul hr.2 hs.2 hs.1 (by norm_num)
    have hneg : (-r)*s - 6 ≤ 0 := by linarith
    have habs : |(-r)*s - 6| ≤ 6 := by
      rw [abs_of_nonpos hneg]
      linarith [mul_nonneg hr.1 hs.1]
    rw [hderiv, abs_mul, abs_mul, abs_of_nonneg he, abs_of_nonneg (pow_nonneg hr.1 5)]
    have hb := mul_le_mul (pow_le_pow_left₀ hr.1 hr.2 5) habs (abs_nonneg _)
      (pow_nonneg (by norm_num) 5)
    calc
      (-r)^5 * |(-r)*s-6| * exp (r*s) ≤ (347/500 : ℝ)^5 * 6 * 1 :=
        mul_le_mul hb hent he (by positivity)
      _ < 1 := by norm_num

/-- Equation (39), in absolute value, for the six actual components of `V(s)`. -/
public theorem equation39 (i : Fin 6) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    |iteratedDeriv 6 (fun t => interpolationBasis t i) s| < 1 := by
  have h₀ := sixth_derivative_bounds (negRate_bounds 0) hs
  have h₁ := sixth_derivative_bounds (negRate_bounds 1) hs
  have h₂ := sixth_derivative_bounds (negRate_bounds 2) hs
  simp only [exp_rate] at h₀ h₁ h₂
  norm_num [base] at h₀ h₁ h₂
  fin_cases i <;> norm_num [interpolationBasis]
  exacts [h₀.1, h₁.1, h₂.1, h₀.2, h₁.2, h₂.2]

private def alpha (i : Fin 6) (j : Fin 3) : ℤ := interpolationRows i ⟨j.val, by omega⟩
private def beta (i : Fin 6) (j : Fin 3) : ℤ := interpolationRows i ⟨j.val + 3, by omega⟩

private def eCoeff (r : ℝ) (k : ℕ) : ℝ := r^k / k.factorial
private def linearCoeff (a b r : ℝ) (k : ℕ) : ℝ :=
  a * eCoeff r k + if k = 0 then 0 else b * eCoeff r (k - 1)

private def coeff (i k : Fin 6) : ℝ :=
  ∑ j : Fin 3, linearCoeff (alpha i j) (beta i j) (rate j) k.val

private def powBall (a : Ball) : ℕ → Ball
  | 0 => Ball.exactQ 1
  | k + 1 => powBall a k * a

private theorem pow_mem {a : Ball} {x : ℝ} (h : a.Holds x) (k : ℕ) :
    (powBall a k).Holds (x^k) := by
  induction k with
  | zero => simpa [powBall] using Ball.exact_mem 1
  | succ k ih => simpa only [powBall, pow_succ] using Ball.mul_mem ih h

private def eCoeffBall (r : Ball) (k : ℕ) : Ball :=
  powBall r k * Ball.exactQ (1 / k.factorial)

private theorem eCoeff_mem {a : Ball} {r : ℝ} (h : a.Holds r) (k : ℕ) :
    (eCoeffBall a k).Holds (eCoeff r k) := by
  simpa [eCoeffBall, eCoeff, div_eq_mul_inv] using
    Ball.mul_mem (pow_mem h k) (Ball.exact_mem (1 / k.factorial))

private def linearBall (i : Fin 6) (j : Fin 3) (k : Fin 6) : Ball :=
  Ball.exactQ (alpha i j) * eCoeffBall (rateBall j) k.val +
    if k.val = 0 then Ball.exactQ 0 else
      Ball.exactQ (beta i j) * eCoeffBall (rateBall j) (k.val - 1)

private theorem linear_mem (i : Fin 6) (j : Fin 3) (k : Fin 6) :
    (linearBall i j k).Holds (linearCoeff (alpha i j) (beta i j) (rate j) k.val) := by
  unfold linearBall linearCoeff
  apply Ball.add_mem
  · simpa using Ball.mul_mem (Ball.exact_mem (alpha i j)) (eCoeff_mem (rate_mem j) k.val)
  · split
    · simpa using Ball.exact_mem 0
    · simpa using Ball.mul_mem (Ball.exact_mem (beta i j)) (eCoeff_mem (rate_mem j) (k.val - 1))

private def coeffBall (i k : Fin 6) : Ball :=
  linearBall i 0 k + linearBall i 1 k + linearBall i 2 k

private theorem coeff_mem (i k : Fin 6) : (coeffBall i k).Holds (coeff i k) := by
  simpa only [coeff, coeffBall, Fin.sum_univ_three, add_assoc] using
    Ball.add_mem (Ball.add_mem (linear_mem i 0 k) (linear_mem i 1 k)) (linear_mem i 2 k)

/-- Rounded-down coefficients of the six degree-five Taylor polynomials in §4.7. -/
public def lowerCoeff : Fin 6 → Fin 6 → ℚ :=
  ![![0, 98, -69, 0, -6, 0],
    ![0, 14, -3, -2, 0, -1],
    ![0, 1, 0, -1, 0, 0],
    ![0, 3/100, 0, 0, -1/100, 0],
    ![0, 8/100, 0, -2/100, 0, -1/100],
    ![11, 0, 0, -1, -1, 0]]

set_option maxHeartbeats 3000000 in
private theorem lower_coeff (i k : Fin 6) : (lowerCoeff i k : ℝ) ≤ coeff i k := by
  refine (show (lowerCoeff i k : ℝ) ≤ ((coeffBall i k).mid - (coeffBall i k).rad : ℚ) by
    exact_mod_cast (show lowerCoeff i k ≤ (coeffBall i k).mid - (coeffBall i k).rad by
      fin_cases i <;> fin_cases k <;> decide +kernel)).trans (Ball.lower (coeff_mem i k))

private def series (r s : ℝ) (n : ℕ) : ℝ := ∑ k ∈ Finset.range n, eCoeff r k * s^k

private theorem exp_error {r s : ℝ} (hr : |r| ≤ 7/10) (hs : s ∈ Icc (0 : ℝ) 1)
    (n : ℕ) (hn : 0 < n) :
    |exp (r*s) - series r s n| ≤ (7/10)^n * s^n * (n.succ / (n.factorial * n)) := by
  have habs : |r*s| ≤ 1 := by
    rw [abs_mul, abs_of_nonneg hs.1]
    exact (mul_le_mul hr hs.2 hs.1 (by norm_num)).trans (by norm_num)
  have e := exp_bound habs hn
  simp only [abs_mul, abs_of_nonneg hs.1, mul_pow, div_eq_mul_inv] at e
  have he : (∑ k ∈ Finset.range n, r^k * s^k * (k.factorial : ℝ)⁻¹) = series r s n := by
    unfold series
    congr 1
    ext k
    unfold eCoeff
    ring
  rw [he] at e
  have hp := pow_le_pow_left₀ (abs_nonneg r) hr n
  exact e.trans (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right hp (pow_nonneg hs.1 n)) (by positivity))

private theorem linear_error (a b : ℤ) {r s : ℝ} (hr : |r| ≤ 7/10) (hs : s ∈ Icc (0 : ℝ) 1) :
    ((a : ℝ) * series r s 6 + b * s * series r s 5) -
      (|(a : ℝ)| / 5000 + |(b : ℝ)| / 500) * s^6 ≤
    ((a : ℝ) + b*s) * exp (r*s) := by
  have e6 : |exp (r*s) - series r s 6| ≤ s^6 / 5000 := by
    refine (exp_error hr hs 6 (by decide)).trans ?_
    norm_num
    linarith [pow_nonneg hs.1 6]
  have e5 : |exp (r*s) - series r s 5| ≤ s^5 / 500 := by
    refine (exp_error hr hs 5 (by decide)).trans ?_
    norm_num
    linarith [pow_nonneg hs.1 5]
  have ea := mul_le_mul_of_nonneg_left e6 (abs_nonneg (a : ℝ))
  rw [← abs_mul] at ea
  have eb : |(b : ℝ)*s*(exp (r*s) - series r s 5)| ≤ |(b : ℝ)| * s * (s^5/500) := by
    rw [abs_mul, abs_mul, abs_of_nonneg hs.1]
    exact mul_le_mul_of_nonneg_left e5 (mul_nonneg (abs_nonneg _) hs.1)
  have ez := (abs_le.mp ((abs_add_le _ _).trans (add_le_add ea eb))).1
  ring_nf at ez ⊢
  linarith only [ez]

private theorem series_identity (a b r s : ℝ) :
    a * series r s 6 + b * s * series r s 5 =
      ∑ k : Fin 6, linearCoeff a b r k.val * s^k.val := by
  norm_num [series, linearCoeff, eCoeff, Fin.sum_univ_six, Finset.sum_range_succ]
  ring

private theorem row_identity (i : Fin 6) (s : ℝ) :
    (∑ j : Fin 3, (((alpha i j : ℝ) + beta i j*s) * exp (rate j*s))) =
      ∑ j : Fin 6, (interpolationRows i j : ℝ) * interpolationBasis s j := by
  simp only [exp_rate, Fin.sum_univ_three, Fin.sum_univ_six, interpolationBasis, alpha, beta]
  norm_num [base]
  ring

private theorem error_budget (i : Fin 6) :
    (∑ j : Fin 3, (|(alpha i j : ℝ)| / 5000 + |(beta i j : ℝ)| / 500)) ≤ 7 := by
  fin_cases i <;> norm_num [Fin.sum_univ_three, alpha, beta, interpolationRows]

/-- The actual exponential row is bounded below by the displayed Taylor
polynomial after subtracting the original remainder allowance. -/
public theorem lower_bound (i : Fin 6) {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) :
    (∑ k : Fin 6, (lowerCoeff i k : ℝ) * s^k.val) - 7*s^6 ≤
      ∑ j : Fin 6, (interpolationRows i j : ℝ) * interpolationBasis s j := by
  have h := Finset.sum_le_sum (s := (Finset.univ : Finset (Fin 3))) fun j _ =>
    linear_error (alpha i j) (beta i j) (rate_abs j) hs
  simp only [series_identity, Finset.sum_sub_distrib, ← Finset.sum_mul] at h
  rw [Finset.sum_comm (s := (Finset.univ : Finset (Fin 3)))
    (t := (Finset.univ : Finset (Fin 6))), row_identity] at h
  simp only [← Finset.sum_mul] at h
  change (∑ k : Fin 6, coeff i k * s^k.val) -
      (∑ j : Fin 3, (|(alpha i j : ℝ)| / 5000 + |(beta i j : ℝ)| / 500)) * s^6 ≤ _ at h
  have hp : (∑ k : Fin 6, (lowerCoeff i k : ℝ) * s ^ k.val) ≤
      ∑ k : Fin 6, coeff i k * s ^ k.val :=
    Finset.sum_le_sum fun k _ => mul_le_mul_of_nonneg_right (lower_coeff i k) (pow_nonneg hs.1 _)
  have hb := mul_le_mul_of_nonneg_right (error_budget i) (pow_nonneg hs.1 6)
  exact (sub_le_sub hp hb).trans h

private theorem lower_pos (i : Fin 6) {s : ℝ} (hs : s ∈ Ioc (0 : ℝ) (1/4)) :
    0 < (∑ k : Fin 6, (lowerCoeff i k : ℝ) * s^k.val) - 7*s^6 := by
  have pow_le (n : ℕ) : s ^ (n+1) ≤ s * (1/4)^n := by
    rw [pow_succ']
    exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ hs.1.le hs.2 _) hs.1.le
  have hs0 := hs.1
  have hs1 := hs.2
  fin_cases i <;> norm_num [Fin.sum_univ_six, lowerCoeff] <;>
    linarith [pow_le 1, pow_le 2, pow_le 3, pow_le 4, pow_le 5]

/-- All six original Taylor lower bounds give strict positivity near zero. -/
public theorem positive : SmallExponentPositivity := by
  intro s hs i
  exact (lower_pos i hs).trans_le (lower_bound i ⟨hs.1.le, by linarith [hs.2]⟩)

end FivePointEnergy.Tasks.G1.Task_G1_2.PaperTaylor
