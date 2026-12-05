module

public import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! The horizontal correction to the opposite-pair height bound, uniformly over both signs. -/

public section

namespace FivePointEnergy.Tasks.G6.Task_G6_10.HeightComparison

/-- Strong convexity in the adjacent and north-pole pairs pays for the horizontal terms
up to a uniform error of 2. -/
theorem horizontal_budget {A C u w v r s p q d e α I J : ℝ}
    (hA : 19 / 10 ≤ A) (hC : 9 / 5 ≤ C)
    (hv₀ : 0 ≤ v) (hv₁ : v ≤ 1 / 16) (hs : -(1 / 8 : ℝ) ≤ s)
    (hrs : -(1 / 529 : ℝ) ≤ r * s)
    (hp₀ : 0 ≤ p) (hp₁ : p ≤ 5 / 12) (hq₀ : 0 ≤ q) (hq₁ : q ≤ 3 / 4)
    (hd : 0 ≤ d) (he₀ : -(3 / 8 : ℝ) ≤ e)
    (hα₀ : 0 ≤ α) (hα₁ : α ≤ 28000)
    (hu : u * A = p * d + v ^ 2) (hw : w * C = q * e + r * s)
    (hI : I = A * r + v * w + d * q) (hJ : J = u * s + v * C - p * e) :
    α * (u * r - v * w) ≤ 4000 * d ^ 2 + 1800 * e ^ 2 + 10000 * (I ^ 2 + J ^ 2) + 2 := by
  let R := max r 0
  let E := max (-e) 0
  let P := max e 0
  have hR : 0 ≤ R := le_max_right _ _
  have hE : 0 ≤ E := le_max_right _ _
  have hP : 0 ≤ P := le_max_right _ _
  have ha : 0 < A := by linarith only [hA]
  have hc : 0 < C := by linarith only [hC]
  have hu₀ : 0 ≤ u := by
    apply nonneg_of_mul_nonneg_left _ ha
    rw [hu]
    positivity
  have hu₁ : u ≤ d / 4 + v / 30 := by
    apply le_of_mul_le_mul_right _ ha
    nlinarith only [hu, mul_nonneg hd (show 0 ≤ A / 4 - p by linarith only [hA, hp₁]),
      mul_nonneg hv₀ (show 0 ≤ A / 30 - v by linarith only [hA, hv₁])]
  have heq : -E ≤ e := by
    exact neg_le.mp (le_max_left _ _)
  have heE : E ≤ 3 / 8 := max_le (by linarith only [he₀]) (by norm_num)
  have hw₀ : -(5 / 12 : ℝ) * E - 5 / (9 * 529) ≤ w := by
    apply le_of_mul_le_mul_right _ hc
    have hmul := mul_le_mul_of_nonneg_left heq hq₀
    have hcoeff : q ≤ 5 / 12 * C := by linarith only [hq₁, hC]
    nlinarith only [hw, hmul, hrs, mul_nonneg hE (sub_nonneg.mpr hcoeff),
      mul_nonneg (show (0 : ℝ) ≤ 5 / (9 * 529) by norm_num)
        (show 0 ≤ C - 9 / 5 by linarith only [hC])]
  have hw₁ : -(1 / 5 : ℝ) ≤ w := by linarith only [hw₀, heE]
  have hIR : (19 / 10) * R ^ 2 - v * R / 5 ≤ I * R := by
    by_cases hr : 0 ≤ r
    · dsimp [R]
      rw [max_eq_left hr]
      have hlo : (19 / 10) * r - v / 5 ≤ I := by
        nlinarith only [hI, mul_nonneg hr (show 0 ≤ A - 19 / 10 by linarith only [hA]),
          mul_nonneg hv₀ (show 0 ≤ w + 1 / 5 by linarith only [hw₁]),
          mul_nonneg hd hq₀]
      nlinarith only [mul_le_mul_of_nonneg_right hlo hr]
    · simp [R, max_eq_right (le_of_not_ge hr)]
  have hJ₀ : (17 / 10) * v - d / 32 - (5 / 12) * P ≤ J := by
    have hpP : p * e ≤ 5 / 12 * P :=
      (mul_le_mul_of_nonneg_left (le_max_left _ _) hp₀).trans (mul_le_mul_of_nonneg_right hp₁ hP)
    nlinarith only [hJ, mul_nonneg hu₀ (show 0 ≤ s + 1 / 8 by linarith only [hs]),
      mul_nonneg hv₀ (show 0 ≤ C - 9 / 5 by linarith only [hC]), hpP, hu₁, hv₀]
  have hdots : (9 / 5) * R ^ 2 + (8 / 5) * v ^ 2 ≤ I * R + J * v + d * v / 32 + 5 / 12 * P * v := by
    nlinarith only [hIR, mul_le_mul_of_nonneg_right hJ₀ hv₀, sq_nonneg (R - v)]
  have hnorm : 31500 * R ^ 2 + 25500 * v ^ 2 - (1875 / 2) * d * v - 12500 * P * v ≤
      10000 * (I ^ 2 + J ^ 2) := by
    nlinarith only [hdots, sq_nonneg (I - 3 / 2 * R), sq_nonneg (J - 3 / 2 * v)]
  have hraw : u * r - v * w ≤ d * R / 4 + v * R / 30 + 5 / 12 * v * E + (5 / (9 * 529)) * v := by
    have h := (mul_le_mul_of_nonneg_left (le_max_left r (0 : ℝ)) hu₀).trans
      (mul_le_mul_of_nonneg_right hu₁ hR)
    nlinarith only [h, mul_le_mul_of_nonneg_left hw₀ hv₀]
  have hcost : α * (u * r - v * w) ≤ 7000 * d * R + 1000 * v * R + (35000 / 3) * v * E + 2 := by
    have hpos : 0 ≤ d * R / 4 + v * R / 30 + 5 / 12 * v * E + (5 / (9 * 529)) * v := by positivity
    have h := (mul_le_mul_of_nonneg_left hraw hα₀).trans (mul_le_mul_of_nonneg_right hα₁ hpos)
    nlinarith only [h, mul_nonneg hv₀ hR, hv₁]
  by_cases he : 0 ≤ e
  · rw [show E = 0 by exact max_eq_right (neg_nonpos.mpr he)] at hcost
    rw [show P = e by exact max_eq_left he] at hnorm
    nlinarith only [hcost, hnorm, sq_nonneg (d - R), sq_nonneg (v - R),
      sq_nonneg (d - v), sq_nonneg (e - (7 / 2) * v), sq_nonneg R, sq_nonneg v,
      mul_nonneg he hv₀, mul_nonneg hd hv₀]
  · have he' : e ≤ 0 := le_of_not_ge he
    rw [show E = -e by exact max_eq_left (neg_nonneg.mpr he')] at hcost
    rw [show P = 0 by exact max_eq_right he'] at hnorm
    nlinarith only [hcost, hnorm, sq_nonneg (d - R), sq_nonneg (v - R),
      sq_nonneg (d - v), sq_nonneg (e + (10 / 3) * v), sq_nonneg R, sq_nonneg v,
      mul_nonpos_of_nonneg_of_nonpos hv₀ he', mul_nonneg hd hv₀]

end FivePointEnergy.Tasks.G6.Task_G6_10.HeightComparison
