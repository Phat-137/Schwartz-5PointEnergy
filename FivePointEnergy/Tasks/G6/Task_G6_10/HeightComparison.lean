module

public import FivePointEnergy.TaskStatements.G6
import FivePointEnergy.Tasks.G6.Task_G6_10.HeightComparison.PairCompression
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Strict energy comparison on the competition domain via opposite-pair height sums. -/

namespace FivePointEnergy.Tasks.G6.Task_G6_10.HeightComparison

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.Tasks.G6.Batches.g10SharpSharp_root0_0023131 (pairPolynomial)
open scoped BigOperators

private noncomputable def coord (q : Parameters) (i : Fin 4) (j : Fin 3) : ℝ :=
  (inverseStereo (q i) : E3) j

private noncomputable def points (q : Parameters) : Points :=
  ⟨coord q 0 0, -coord q 1 0, -coord q 2 0, -coord q 3 0,
    -coord q 1 1, coord q 2 1, coord q 3 1, coord q 0 2, coord q 1 2, coord q 2 2, coord q 3 2⟩

private theorem unit_coords (v : UnitSphere) :
    (v : E3) 0 ^ 2 + (v : E3) 1 ^ 2 + (v : E3) 2 ^ 2 = 1 := by
  rw [← SphericalGeometry.norm_sq_coordinates, SphericalGeometry.sphere_norm, one_pow]

private theorem unit (q : Parameters) (i : Fin 4) :
    coord q i 0 ^ 2 + coord q i 1 ^ 2 + coord q i 2 ^ 2 = 1 := unit_coords (inverseStereo (q i))

private theorem sq_mono {x y : ℝ} (hx : 0 ≤ x) (hxy : x ≤ y) : x ^ 2 ≤ y ^ 2 := by
  nlinarith only [mul_nonneg (sub_nonneg.mpr hxy) (add_nonneg hx (hx.trans hxy))]

private theorem height_ge {p : Plane} {z : ℝ} (h : 2 ≤ (1 - z) * (1 + ‖p‖ ^ 2)) :
    z ≤ (inverseStereo p : E3) 2 := by
  rw [inverseStereo_coord_two]
  have hd : 0 < 1 + ‖p‖ ^ 2 := by positivity
  have h' : 2 / (1 + ‖p‖ ^ 2) ≤ 1 - z := (div_le_iff₀ hd).mpr h
  linarith only [h']

private theorem height_le_zero {p : Plane} (h : ‖p‖ ≤ 1) : (inverseStereo p : E3) 2 ≤ 0 := by
  rw [inverseStereo_coord_two]
  have hd : 0 < 1 + ‖p‖ ^ 2 := by positivity
  have h' : 1 ≤ 2 / (1 + ‖p‖ ^ 2) := (le_div_iff₀ hd).mpr (by
    nlinarith only [sq_mono (norm_nonneg _) h])
  linarith only [h']

private theorem height_mono {p q : Plane} (h : ‖p‖ ≤ ‖q‖) :
    (inverseStereo p : E3) 2 ≤ (inverseStereo q : E3) 2 := by
  rw [inverseStereo_coord_two, inverseStereo_coord_two]
  exact sub_le_sub_left (div_le_div_of_nonneg_left (show (0 : ℝ) ≤ 2 by norm_num)
    (show (0 : ℝ) < 1 + ‖p‖ ^ 2 by positivity)
    (add_le_add_right (sq_mono (norm_nonneg _) h) 1)) 1

private theorem near_axis (x y : ℝ) (hx : 3 / 4 ≤ x) (hx' : x ≤ 1) (hy : y ^ 2 ≤ 1 / 256) :
    19 / 20 ≤ 2 * x / (1 + (x ^ 2 + y ^ 2)) := by
  apply (le_div_iff₀ (by positivity : 0 < 1 + (x ^ 2 + y ^ 2))).mpr
  have hsq := sq_mono (sub_nonneg.mpr hx') (show 1 - x ≤ 1 / 4 by linarith only [hx])
  nlinarith only [hsq, hy, hx]

private theorem side_axis (x y : ℝ) (hx : 2 / 3 ≤ x) (hx' : x ≤ 1) (hy : y ^ 2 ≤ 1 / 1024) :
    9 / 10 ≤ 2 * x / (1 + (x ^ 2 + y ^ 2)) := by
  apply (le_div_iff₀ (by positivity : 0 < 1 + (x ^ 2 + y ^ 2))).mpr
  have hsq := sq_mono (sub_nonneg.mpr hx') (show 1 - x ≤ 1 / 3 by linarith only [hx])
  nlinarith only [hsq, hy, hx]

private theorem lateral_small (x y : ℝ) (hx : |x| ≤ 1 / 32) (hy : 5 / 11 ≤ y ^ 2) :
    |2 * x / (1 + (x ^ 2 + y ^ 2))| ≤ 1 / 23 := by
  have hd : 0 < 1 + (x ^ 2 + y ^ 2) := by positivity
  rw [abs_div, abs_mul, abs_of_pos hd, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 2)]
  apply (div_le_iff₀ hd).mpr
  nlinarith only [hx, hy, sq_nonneg x]

private theorem bounds {q : Parameters} (hq : q ∈ upsilon) : Bounds (points q) := by
  rcases hq with ⟨hn, h0l, h0u, h0y, h1xl, h1xu, h1yl, h1yu, h2xl, h2xu, h2yl, h2yu,
    h3xl, h3xu, h3yl, h3yu⟩
  have hn₀ : ‖q 0‖ = q 0 0 := by
    apply (sq_eq_sq₀ (norm_nonneg _) (show 0 ≤ q 0 0 by linarith only [h0l])).mp
    rw [plane_norm_sq, h0y]
    ring
  have hn' : ‖q 0‖ ≤ 1 := by rw [hn₀]; linarith only [h0u]
  have hn₁ : ‖q 1‖ ≤ 1 := (hn 0).trans hn'
  have hn₂ : ‖q 2‖ ≤ 1 := (hn 1).trans hn'
  have hn₃ : ‖q 3‖ ≤ 1 := (hn 2).trans hn'
  have hx₀sq : (5 / 7 : ℝ) ≤ ‖q 0‖ ^ 2 := by
    rw [hn₀]
    have hs := sq_mono (show 0 ≤ (433 / 512 : ℝ) by norm_num)
      (show 433 / 512 ≤ q 0 0 by linarith only [h0l])
    linarith only [hs]
  have hy₁bound : (5 / 11 : ℝ) ≤ q 1 1 ^ 2 := by
    have hs := sq_mono (show 0 ≤ (349 / 512 : ℝ) by norm_num)
      (show 349 / 512 ≤ -(q 1 1) by linarith only [h1yu])
    nlinarith only [hs]
  have hy₁sq : (5 / 11 : ℝ) ≤ ‖q 1‖ ^ 2 := by
    rw [plane_norm_sq]
    linarith only [hy₁bound, sq_nonneg (q 1 0)]
  have hx₂sq : (3 / 5 : ℝ) ≤ ‖q 2‖ ^ 2 := by
    rw [plane_norm_sq]
    have hs := sq_mono (show 0 ≤ (25 / 32 : ℝ) by norm_num)
      (show 25 / 32 ≤ -(q 2 0) by linarith only [h2xu])
    nlinarith only [hs, sq_nonneg (q 2 1)]
  have hy₃bound : (5 / 11 : ℝ) ≤ q 3 1 ^ 2 := by
    have hs := sq_mono (show 0 ≤ (349 / 512 : ℝ) by norm_num)
      (show 349 / 512 ≤ q 3 1 by linarith only [h3yl])
    nlinarith only [hs]
  have hy₃sq : (5 / 11 : ℝ) ≤ ‖q 3‖ ^ 2 := by
    rw [plane_norm_sq]
    linarith only [hy₃bound, sq_nonneg (q 3 0)]
  have hx₁ : |q 1 0| ≤ 1 / 32 := abs_le.mpr ⟨by linarith only [h1xl], by linarith only [h1xu]⟩
  have hx₃ : |q 3 0| ≤ 1 / 32 := abs_le.mpr ⟨by linarith only [h3xl], by linarith only [h3xu]⟩
  have hx₁sq : q 1 0 ^ 2 ≤ (1 / 1024 : ℝ) := by
    rw [← sq_abs]
    calc
      _ ≤ (1 / 32 : ℝ) ^ 2 := sq_mono (abs_nonneg _) hx₁
      _ = _ := by norm_num
  have hy₂sq : q 2 1 ^ 2 ≤ (1 / 256 : ℝ) := by
    have hs := sq_mono (show 0 ≤ q 2 1 by linarith only [h2yl])
      (show q 2 1 ≤ 3 / 64 by linarith only [h2yu])
    linarith only [hs]
  have hx₃sq : q 3 0 ^ 2 ≤ (1 / 1024 : ℝ) := by
    rw [← sq_abs]
    calc
      _ ≤ (1 / 32 : ℝ) ^ 2 := sq_mono (abs_nonneg _) hx₃
      _ = _ := by norm_num
  have hy : coord q 0 1 = 0 := by simp [coord, inverseStereo_coord_one, h0y]
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · change 19 / 20 ≤ (inverseStereo (q 0) : E3) 0
    rw [inverseStereo_coord_zero, plane_norm_sq]
    exact near_axis (q 0 0) (q 0 1) (by linarith only [h0l]) (by linarith only [h0u]) (by rw [h0y]; norm_num)
  · change 19 / 20 ≤ -(inverseStereo (q 2) : E3) 0
    rw [inverseStereo_coord_zero, plane_norm_sq, ← neg_div, ← mul_neg, ← neg_sq (q 2 0)]
    exact near_axis (-(q 2 0)) (q 2 1) (by linarith only [h2xu]) (by linarith only [h2xl]) hy₂sq
  · change |-(inverseStereo (q 1) : E3) 0| ≤ 1 / 23
    rw [abs_neg, inverseStereo_coord_zero, plane_norm_sq]
    exact lateral_small (q 1 0) (q 1 1) hx₁ hy₁bound
  · change |-(inverseStereo (q 3) : E3) 0| ≤ 1 / 23
    rw [abs_neg, inverseStereo_coord_zero, plane_norm_sq]
    exact lateral_small (q 3 0) (q 3 1) hx₃ hy₃bound
  · change 9 / 10 ≤ -(inverseStereo (q 1) : E3) 1
    rw [inverseStereo_coord_one, plane_norm_sq, add_comm (q 1 0 ^ 2),
      ← neg_div, ← mul_neg, ← neg_sq (q 1 1)]
    exact side_axis (-(q 1 1)) (q 1 0) (by linarith only [h1yu]) (by linarith only [h1yl]) hx₁sq
  · change 0 ≤ (inverseStereo (q 2) : E3) 1 ∧ (inverseStereo (q 2) : E3) 1 ≤ 1 / 16
    rw [inverseStereo_coord_one]
    have hy₂ : 0 ≤ q 2 1 := by linarith only [h2yl]
    refine ⟨by positivity, (div_le_iff₀ (by positivity)).mpr ?_⟩
    linarith only [hx₂sq, h2yu]
  · change 9 / 10 ≤ (inverseStereo (q 3) : E3) 1
    rw [inverseStereo_coord_one, plane_norm_sq, add_comm (q 3 0 ^ 2)]
    exact side_axis (q 3 1) (q 3 0) (by linarith only [h3yl]) (by linarith only [h3yu]) hx₃sq
  · exact ⟨height_ge (by linarith only [hx₀sq]), height_le_zero hn'⟩
  · exact ⟨height_ge (by linarith only [hy₁sq]), height_le_zero hn₁⟩
  · exact ⟨height_ge (by linarith only [hx₂sq]), height_mono (hn 1)⟩
  · exact ⟨height_ge (by linarith only [hy₃sq]), height_le_zero hn₃⟩
  · simpa only [points, hy, zero_pow (by decide : 2 ≠ 0), add_zero] using unit q 0
  · simpa only [points, neg_sq] using unit q 1
  · simpa only [points, neg_sq] using unit q 2
  · simpa only [points, neg_sq] using unit q 3

private theorem base_eq (v w : UnitSphere) :
    4 - chordSq v w = 2 + 2 *
      ((v : E3) 0 * (w : E3) 0 + (v : E3) 1 * (w : E3) 1 + (v : E3) 2 * (w : E3) 2) := by
  rw [chordSq, dist_eq_norm, SphericalGeometry.norm_sq_coordinates]
  simp only [PiLp.sub_apply]
  nlinarith only [unit_coords v, unit_coords w]

private theorem chart_base (q : Parameters) (i j : Fin 4) :
    4 - chordSq (avatar q i.castSucc) (avatar q j.castSucc) = 2 + 2 *
      (coord q i 0 * coord q j 0 + coord q i 1 * coord q j 1 + coord q i 2 * coord q j 2) := by
  rw [avatar_castSucc, avatar_castSucc]
  exact base_eq _ _

private theorem north_base (q : Parameters) (i : Fin 4) :
    4 - chordSq (avatar q i.castSucc) (avatar q (Fin.last 4)) = 2 + 2 * coord q i 2 := by
  rw [avatar_castSucc, avatar_last, chordSq_inverseStereo_northPole]
  simp only [coord, inverseStereo_coord_two]
  ring

private theorem energy_as_ten (f : Fin 5 → Fin 5 → ℝ) :
    (∑ i : Fin 5, ∑ j : Fin 5, if i < j then f i j else 0) =
      f 0 1 + f 0 3 + f 1 2 + f 2 3 + f 0 4 + f 2 4 + f 1 4 + f 3 4 + (f 0 2 + f 1 3) := by
  have sum_five (g : Fin 5 → ℝ) : ∑ i, g i = g 0 + (g 1 + (g 2 + (g 3 + g 4))) := by
    have h : (Finset.univ : Finset (Fin 5)) = {0, 1, 2, 3, 4} := by decide
    rw [h, Finset.sum_insert (by decide), Finset.sum_insert (by decide),
      Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_singleton]
  simp_rw [sum_five]
  norm_num [Fin.lt_def]
  ring

private theorem compares {q : Parameters} (hq : q ∈ upsilon) :
    (14361 : ℝ) < Contracts.avatarEnergy PotentialId.g10SharpSharp.potential q := by
  have hy₀ : q 0 1 = 0 := hq.2.2.2.1
  have hy : coord q 0 1 = 0 := by simp [coord, inverseStereo_coord_one, hy₀]
  let f (i j : Fin 5) := pairPolynomial (4 - chordSq (avatar q i) (avatar q j))
  change 14361 < ∑ i : Fin 5, ∑ j : Fin 5, if i < j then f i j else 0
  rw [energy_as_ten f]
  have h₀₁ : f 0 1 = pairPolynomial (2 + 2 * (points q).dot01) := by
    change f (0 : Fin 4).castSucc (1 : Fin 4).castSucc = _
    dsimp only [f]
    rw [chart_base q 0 1]
    simp [points, Points.dot01, hy]
  have h₀₃ : f 0 3 = pairPolynomial (2 + 2 * (points q).dot03) := by
    change f (0 : Fin 4).castSucc (3 : Fin 4).castSucc = _
    dsimp only [f]
    rw [chart_base q 0 3]
    simp [points, Points.dot03, hy]
  have h₁₂ : f 1 2 = pairPolynomial (2 + 2 * (points q).dot21) := by
    change f (1 : Fin 4).castSucc (2 : Fin 4).castSucc = _
    dsimp only [f]
    rw [chart_base q 1 2]
    congr 1
    simp only [points, Points.dot21, neg_mul, mul_neg, neg_neg]
    ring
  have h₂₃ : f 2 3 = pairPolynomial (2 + 2 * (points q).dot23) := by
    change f (2 : Fin 4).castSucc (3 : Fin 4).castSucc = _
    dsimp only [f]
    rw [chart_base q 2 3]
    simp [points, Points.dot23]
  have hn (i : Fin 4) : f i.castSucc (Fin.last 4) = pairPolynomial (2 + 2 * coord q i 2) := by
    unfold f
    rw [north_base]
  have hnonneg (i j : Fin 5) : 0 ≤ f i j := by
    have h := sub_nonneg.mpr (chordSq_le_four (avatar q i) (avatar q j))
    dsimp [f, pairPolynomial]
    positivity
  have hn₀ : f 0 4 = _ := hn 0
  have hn₁ : f 1 4 = _ := hn 1
  have hn₂ : f 2 4 = _ := hn 2
  have hn₃ : f 3 4 = _ := hn 3
  rw [h₀₁, h₀₃, h₁₂, h₂₃, hn₀, hn₂, hn₁, hn₃]
  exact (partialEnergy_gt (points q) (bounds hq)).trans_le
    (le_add_of_nonneg_right (add_nonneg (hnonneg 0 2) (hnonneg 1 3)))

/-- Supply the strict comparison at any registered competition root. -/
public theorem strictOnBlock (root : Block) : StrictOnBlock .g10SharpSharp root := by
  intro x _ hq
  rw [PotentialId.tbpEnergy_eq]
  exact compares hq

end FivePointEnergy.Tasks.G6.Task_G6_10.HeightComparison
