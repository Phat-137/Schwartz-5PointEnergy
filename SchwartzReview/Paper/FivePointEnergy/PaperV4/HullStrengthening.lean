module

public import FivePointEnergy.PaperV4.Energy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Analysis.InnerProductSpace.Projection.Minimal

@[expose] public section

namespace FivePointEnergy.PaperV4

open Contracts
open scoped InnerProductSpace

/-- A support-function estimate for all unit normals bounds the distance
to the convex hull of the four spherical vertices. -/
theorem hull_distance_of_support (p : E3) (vertices : Corner → E3) {δ : ℝ} (hδ : 0 ≤ δ)
    (hsupport : ∀ n : E3, ‖n‖ = 1 →
      ∃ i : Corner, ⟪n, p⟫_ℝ - ⟪n, vertices i⟫_ℝ ≤ δ) :
    Metric.infDist p (convexHull ℝ (Set.range vertices)) ≤ δ := by
  let K := convexHull ℝ (Set.range vertices)
  have hcompact : IsCompact K := (Set.finite_range vertices).isCompact_convexHull ℝ
  have hmem (i : Corner) : vertices i ∈ K :=
    subset_convexHull ℝ _ (Set.mem_range_self i)
  obtain ⟨y, hy, hdist⟩ := hcompact.exists_infDist_eq_dist
    ⟨vertices (fun _ => false), hmem _⟩ p
  rw [hdist, dist_eq_norm]
  by_cases hp : p = y
  · simpa [hp] using hδ
  have hr : 0 < ‖p-y‖ := norm_pos_iff.mpr (sub_ne_zero.mpr hp)
  let n := (‖p-y‖)⁻¹ • (p-y)
  have hn : ‖n‖ = 1 := by
    rw [norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.mpr hr), inv_mul_cancel₀ hr.ne']
  have hnorm : ‖p-y‖ = ⨅ z : K, ‖p - (z : E3)‖ := by
    rw [← dist_eq_norm, ← hdist, Metric.infDist_eq_iInf]
    simp_rw [dist_eq_norm]
  have hproj := (norm_eq_iInf_iff_real_inner_le_zero (convex_convexHull ℝ _) hy).mp hnorm
  obtain ⟨i, hi⟩ := hsupport n hn
  have hni : ⟪n, vertices i - y⟫_ℝ ≤ 0 := by
    rw [real_inner_smul_left]
    exact mul_nonpos_of_nonneg_of_nonpos (inv_pos.mpr hr).le (hproj _ (hmem i))
  have hnp : ⟪n, p-y⟫_ℝ = ‖p-y‖ := by
    rw [real_inner_smul_left, real_inner_self_eq_norm_sq, pow_two, ← mul_assoc,
      inv_mul_cancel₀ hr.ne', one_mul]
  rw [inner_sub_right] at hni hnp
  linarith only [hi, hni, hnp]

/-- The edge comparison for the strengthened diameter constant in §8.2. -/
theorem hull16_edge_comparison {x : ℝ} (hx : 0 ≤ x) (hwide : x ≤ 4/5) :
    chiSq (11/10) x ≤ chiSq (16/13) x + chiSq (16/13) ((4/13)*x) := by
  have h := mul_nonneg hx (sub_nonneg.mpr hwide)
  norm_num [chiSq]
  nlinarith only [h, hx]

/-- The squared-chord formula on a side whose stereographic denominator is at
least `5/2`. The conclusion uses the squared length of the spherical chord. -/
theorem hull16_edge_small_chord {A l u : ℝ} (hA : 5/2 ≤ A)
    (hl : 0 ≤ l) (hlu : l ≤ u) (hu : u ≤ 3/2) :
    4*(u-l)^2/((A+l^2)*(A+u^2)) ≤ 4/5 := by
  let t := u-l
  have ht : 0 ≤ t := sub_nonneg.mpr hlu
  have htu : t ≤ u := by dsimp [t]; linarith
  have ht' : t ≤ 3/2 := htu.trans hu
  have hp : (5/2 : ℝ)*(5/2+t^2) ≤ (A+l^2)*(A+u^2) :=
    mul_le_mul (by nlinarith [sq_nonneg l])
      (add_le_add hA (pow_le_pow_left₀ ht htu 2)) (by positivity) (by linarith only [hA, sq_nonneg l])
  have hD : 0 < (A+l^2)*(A+u^2) :=
    mul_pos (by nlinarith [sq_nonneg l]) (by nlinarith [sq_nonneg u])
  have hsq : t^2 ≤ (3/2 : ℝ)^2 := pow_le_pow_left₀ ht ht' 2
  apply (div_le_iff₀ hD).mpr
  change 4*t^2 ≤ _
  nlinarith only [hp, hsq]

/-- The horizontal and vertical maximum chord lengths have squared ratios
at least `4/13` in either order. The common positive factor cancels. -/
theorem hull16_edge_ratios {A B C : ℝ} (hA : 1 ≤ A)
    (hB : B ∈ Set.Icc (0 : ℝ) (9/4)) (hC : C ∈ Set.Icc (0 : ℝ) (9/4)) :
    4/13 * (1/(A+B)) ≤ 1/(A+C) ∧ 4/13 * (1/(A+C)) ≤ 1/(A+B) := by
  have hab : 0 < A+B := by linarith [hB.1]
  have hac : 0 < A+C := by linarith [hC.1]
  constructor
  · rw [← mul_div_assoc, div_le_div_iff₀ hab hac]
    linarith [hB.1, hC.2]
  · rw [← mul_div_assoc, div_le_div_iff₀ hac hab]
    linarith [hC.1, hB.2]

/-- The rational inequality in the interior-maximizer case of the
strengthened constant in §8.2. The variables are the two coordinates in
the unit square and the three increments in the stereographic denominators. -/
theorem hull16_interior_comparison {A B C u v : ℝ}
    (hA : 1 ≤ A) (hB : 0 ≤ B) (hC : 0 ≤ C) (hBC : B+C ≤ 9/2)
    (hu : u ∈ Set.Icc (0 : ℝ) 1) (hv : v ∈ Set.Icc (0 : ℝ) 1) :
    2*(16/13)*(u*(1-u)+v*(1-v)) ≤
      (A+u*B+v*C)*(1/(A+B)+1/(A+C)) := by
  let W := u*(1-u)+v*(1-v)
  let m := min u v
  let V := (32/13 : ℝ)*W
  have hm0 : 0 ≤ m := le_min hu.1 hv.1
  have hW : W ≤ 1/2 := by dsimp [W]; nlinarith only [sq_nonneg (u-1/2), sq_nonneg (v-1/2)]
  have hW' : W ≤ m+1/4 := by
    rcases le_total u v with h | h
    · rw [show m = u from min_eq_left h]
      dsimp [W]
      nlinarith only [sq_nonneg u, sq_nonneg (v-1/2)]
    · rw [show m = v from min_eq_right h]
      dsimp [W]
      nlinarith only [sq_nonneg v, sq_nonneg (u-1/2)]
  have h0 : 2*V ≤ 4 := by dsimp [V]; linarith only [hW]
  have h1 : (13/2)*V ≤ 4+18*m := by dsimp [V]; linarith only [hW', hm0]
  have hT : 0 ≤ B+C := add_nonneg hB hC
  have hT' : B+C ≤ (9/2)*A := by linarith only [hA, hBC]
  have hweighted : V * (2*A+B+C) ≤ 4*(A+m*(B+C)) := by
    have ha := mul_nonneg (sub_nonneg.mpr hT') (sub_nonneg.mpr h0)
    have hb := mul_nonneg hT (sub_nonneg.mpr h1)
    nlinarith only [ha, hb]
  have hAB : 0 < A+B := by linarith only [hA, hB]
  have hAC : 0 < A+C := by linarith only [hA, hC]
  have hsum : 0 < 2*A+B+C := by linarith only [hAB, hAC]
  have hrec : 4/(2*A+B+C) ≤ 1/(A+B)+1/(A+C) := by
    rw [div_le_iff₀ hsum]
    field_simp [hAB.ne', hAC.ne']
    nlinarith only [sq_nonneg (B-C)]
  have hmean : A+m*(B+C) ≤ A+u*B+v*C := by
    have hl := mul_le_mul_of_nonneg_right (min_le_left u v) hB
    have hr := mul_le_mul_of_nonneg_right (min_le_right u v) hC
    nlinarith only [hl, hr]
  have hmean0 : 0 ≤ A+m*(B+C) :=
    add_nonneg (by linarith only [hA]) (mul_nonneg hm0 hT)
  calc
    _ = V := by dsimp [V, W]; ring
    V ≤ 4*(A+m*(B+C))/(2*A+B+C) := (le_div_iff₀ hsum).mpr hweighted
    _ = (A+m*(B+C))*(4/(2*A+B+C)) := by ring
    _ ≤ (A+m*(B+C))*(1/(A+B)+1/(A+C)) :=
      mul_le_mul_of_nonneg_left hrec hmean0
    _ ≤ _ := mul_le_mul_of_nonneg_right hmean (by positivity)

end FivePointEnergy.PaperV4
