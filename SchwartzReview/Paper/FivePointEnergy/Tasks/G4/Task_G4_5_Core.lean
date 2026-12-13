module

public import FivePointEnergy.TaskStatements.G4
public import FivePointEnergy.Tasks.G4.Task_G4_1
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# G4-5: the parameter derivative on the closed critical rectangle (Schwartz v4 §7.3)

The six-term parameter derivative and monotonicity of the spatial bases are shared
with other endgame tasks. `Task_G4_5.lean` combines them with the interval witnesses.
-/

@[expose] public section

noncomputable section

open scoped BigOperators

namespace FivePointEnergy.Tasks.G4.Task_G4_5

open FivePointEnergy FivePointEnergy.Contracts FivePointEnergy.TaskStatements.G4
open FivePointEnergy.Tasks.G4.Task_G4_1

/-! ### The six bases and their coefficients -/

/-- The six bases of the diagonal difference, in the order used by the certificate. -/
def base (k : Fin 6) (t : ℝ) : ℝ :=
  match k.val with
  | 0 => oppositeBase t
  | 1 => poleBase t
  | 2 => 2 * oppositeBase t
  | 3 => 1 / 2
  | 4 => 1 / 3
  | _ => 1 / 4

/-- The coefficients of the six bases in `difference`. -/
def coeff (k : Fin 6) : ℝ :=
  match k.val with
  | 0 => 2
  | 1 => 4
  | 2 => 4
  | 3 => -6
  | 4 => -3
  | _ => -1

theorem base_pos (k : Fin 6) {t : ℝ} (ht : 0 < t) : 0 < base k t := by
  fin_cases k
  · exact oppositeBase_pos ht
  · exact poleBase_pos t
  · have h := oppositeBase_pos ht
    simp only [base]
    linarith
  · simp only [base]
    norm_num
  · simp only [base]
    norm_num
  · simp only [base]
    norm_num

/-! ### The derivative of the diagonal difference -/

/-- For a fixed positive base, `q ^ (u / 2)` has derivative `q ^ (s / 2) · ½ log q` at `u = s`. -/
theorem hasDerivAt_rpow_half {q s : ℝ} (hq : 0 < q) :
    HasDerivAt (fun u : ℝ => q ^ (u / 2)) (q ^ (s / 2) * ((1 / 2 : ℝ) * Real.log q)) s := by
  have h : HasStrictDerivAt (fun u : ℝ => (q ^ (1 / 2 : ℝ)) ^ u)
      ((q ^ (1 / 2 : ℝ)) ^ s * Real.log (q ^ (1 / 2 : ℝ))) s :=
    Real.hasStrictDerivAt_const_rpow (Real.rpow_pos_of_pos hq _) s
  have hfun : (fun u : ℝ => (q ^ (1 / 2 : ℝ)) ^ u) = (fun u : ℝ => q ^ (u / 2)) := by
    ext u
    rw [← Real.rpow_mul hq.le]
    congr 1
    ring
  rw [hfun] at h
  refine h.hasDerivAt.congr_deriv ?_
  rw [Real.log_rpow hq]
  have hpow : (q ^ (1 / 2 : ℝ)) ^ s = q ^ (s / 2) := by
    rw [← Real.rpow_mul hq.le]
    congr 1
    ring
  rw [hpow]

/-- The diagonal difference as the six-term sum over the bases. -/
theorem difference_eq_base (s t : ℝ) (hs : 0 < s) (ht : 0 < t) :
    difference s t = ∑ k : Fin 6, coeff k * base k t ^ (s / 2) := by
  rw [difference_formula s t hs ht, Fin.sum_univ_six]
  simp [coeff, base, crossBase_self t]
  ring

/-- The `s`-derivative of the diagonal difference at a positive parameter. -/
theorem deriv_difference {s t : ℝ} (hs : 0 < s) (ht : 0 < t) :
    deriv (fun u => difference u t) s =
      (1 / 2 : ℝ) * ∑ k : Fin 6, coeff k * base k t ^ (s / 2) * Real.log (base k t) := by
  have hterm (k : Fin 6) :
      HasDerivAt (fun u : ℝ => coeff k * base k t ^ (u / 2))
        (coeff k * (base k t ^ (s / 2) * ((1 / 2 : ℝ) * Real.log (base k t)))) s :=
    (hasDerivAt_rpow_half (base_pos k ht)).const_mul (coeff k)
  have hsum : HasDerivAt (fun u : ℝ => ∑ k : Fin 6, coeff k * base k t ^ (u / 2))
      (∑ k : Fin 6, coeff k * (base k t ^ (s / 2) * ((1 / 2 : ℝ) * Real.log (base k t)))) s := by
    exact HasDerivAt.fun_sum fun k _ => hterm k
  have heq : (fun u : ℝ => difference u t) =ᶠ[nhds s]
      (fun u : ℝ => ∑ k : Fin 6, coeff k * base k t ^ (u / 2)) := by
    filter_upwards [Ioi_mem_nhds hs] with u hu
    exact difference_eq_base u t hu ht
  have hderiv : HasDerivAt (fun u : ℝ => difference u t)
      (∑ k : Fin 6, coeff k * (base k t ^ (s / 2) * ((1 / 2 : ℝ) * Real.log (base k t)))) s :=
    hsum.congr_of_eventuallyEq heq
  rw [hderiv.deriv]
  simp [Fin.sum_univ_six, coeff, base]
  ring

/-! ### Monotonicity of the two bases on the critical interval -/

/-- `oppositeBase` is decreasing on `(0, 1]`. -/
theorem oppositeBase_antitone {x y : ℝ} (hx : 0 < x) (hxy : x ≤ y) (hy : y ≤ 1) :
    oppositeBase y ≤ oppositeBase x := by
  have hy0 : 0 < y := lt_of_lt_of_le hx hxy
  have hx2 : 0 < x ^ 2 := sq_pos_of_pos hx
  have hy2 : 0 < y ^ 2 := sq_pos_of_pos hy0
  have hkey : oppositeBase x - oppositeBase y =
      (y ^ 2 - x ^ 2) * (1 - x ^ 2 * y ^ 2) / (16 * x ^ 2 * y ^ 2) := by
    unfold oppositeBase
    field_simp [ne_of_gt hx2, ne_of_gt hy2]
    ring
  have hxy2 : 0 ≤ y ^ 2 - x ^ 2 := by
    have h : x ^ 2 ≤ y ^ 2 := pow_le_pow_left₀ (le_of_lt hx) hxy 2
    linarith
  have hx1 : x ^ 2 ≤ 1 := by
    simpa using pow_le_pow_left₀ (le_of_lt hx) (le_trans hxy hy) 2
  have hy1 : y ^ 2 ≤ 1 := by
    simpa using pow_le_pow_left₀ (le_of_lt hy0) hy 2
  have h1 : 0 ≤ 1 - x ^ 2 * y ^ 2 := by
    have hprod : x ^ 2 * y ^ 2 ≤ 1 := by
      calc x ^ 2 * y ^ 2 ≤ 1 * y ^ 2 := mul_le_mul_of_nonneg_right hx1 (sq_nonneg y)
        _ = y ^ 2 := one_mul _
        _ ≤ 1 := hy1
    linarith
  have hnum : 0 ≤ (y ^ 2 - x ^ 2) * (1 - x ^ 2 * y ^ 2) := mul_nonneg hxy2 h1
  have hden : 0 < 16 * x ^ 2 * y ^ 2 := by positivity
  have hdiff : 0 ≤ oppositeBase x - oppositeBase y := by
    rw [hkey]
    exact div_nonneg hnum hden.le
  linarith

/-- `poleBase` is increasing. -/
theorem poleBase_mono {x y : ℝ} (hx : 0 < x) (hxy : x ≤ y) : poleBase x ≤ poleBase y := by
  unfold poleBase
  have h : x ^ 2 ≤ y ^ 2 := pow_le_pow_left₀ (le_of_lt hx) hxy 2
  linarith

end FivePointEnergy.Tasks.G4.Task_G4_5
