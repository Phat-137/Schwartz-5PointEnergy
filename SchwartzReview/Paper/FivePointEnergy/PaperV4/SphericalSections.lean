module

public import FivePointEnergy.PaperV4.EnergyDiagonal
public import FivePointEnergy.Geometry.EnergyEstimateInput
import Mathlib.Tactic

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open Contracts SphericalGeometry
open scoped InnerProductSpace

/-- The spherical section cut out by the inverse stereographic image of a finite planar circle. -/
def finiteCircleNormal (c : Plane) (r : ℝ) : E3 :=
  vec3 (2 * c 0) (2 * c 1) (‖c‖ ^ 2 - r ^ 2 - 1)

def finiteCircleOffset (c : Plane) (r : ℝ) : ℝ :=
  ‖c‖ ^ 2 - r ^ 2 + 1

private theorem inner_circleNormal (x : E3) (c : Plane) (r : ℝ) :
    ⟪x, finiteCircleNormal c r⟫_ℝ =
      2 * c 0 * x 0 + 2 * c 1 * x 1 + (‖c‖ ^ 2 - r ^ 2 - 1) * x 2 := by
  simp only [finiteCircleNormal, PiLp.inner_apply, Real.inner_apply, Fin.sum_univ_three,
    vec3_zero, vec3_one, vec3_two]
  ring

theorem finiteCircleSection_nontangent (c : Plane) (r : ℝ) (hr : 0 < r) :
    finiteCircleOffset c r ^ 2 < ‖finiteCircleNormal c r‖ ^ 2 := by
  rw [finiteCircleNormal, norm_sq_vec3, finiteCircleOffset, plane_norm_sq]
  nlinarith [sq_pos_of_pos hr]

/-- The circle cut by the plane has its Euclidean center on the plane normal. -/
theorem finiteCircleSection_radiusSq (c : Plane) (r : ℝ) (hr : 0 < r) (x : UnitSphere)
    (hx : ⟪(x : E3), finiteCircleNormal c r⟫_ℝ = finiteCircleOffset c r) :
    let n := finiteCircleNormal c r
    let h := finiteCircleOffset c r
    ‖(x : E3) - (h / ‖n‖ ^ 2) • n‖ ^ 2 = (4 * r ^ 2) / ‖n‖ ^ 2 := by
  let n := finiteCircleNormal c r
  let h := finiteCircleOffset c r
  have hn : ‖n‖ ^ 2 ≠ 0 :=
    (lt_of_le_of_lt (sq_nonneg h) (finiteCircleSection_nontangent c r hr)).ne'
  have hn' : ‖n‖ ≠ 0 := fun he' => hn (by simp [he'])
  have he : ‖n‖ ^ 2 = h ^ 2 + 4 * r ^ 2 := by
    dsimp only [n, h]
    rw [finiteCircleNormal, norm_sq_vec3, finiteCircleOffset, plane_norm_sq]
    ring
  change ‖(x : E3) - (h / ‖n‖ ^ 2) • n‖ ^ 2 = _
  rw [norm_sub_sq_real, sphere_norm, real_inner_smul_right, show ⟪(x : E3), n⟫_ℝ = h from hx,
    norm_smul, mul_pow, Real.norm_eq_abs, sq_abs]
  calc
    _ = (‖n‖ ^ 2 - h ^ 2) / ‖n‖ ^ 2 := by
      field_simp [hn, hn']
      ring
    _ = _ := by rw [show ‖n‖ ^ 2 - h ^ 2 = 4 * r ^ 2 by linarith]

theorem inverseStereo_finiteCircle_plane_iff (c p : Plane) (r : ℝ) :
    ⟪(inverseStereo p : E3), finiteCircleNormal c r⟫_ℝ = finiteCircleOffset c r ↔
      ‖p - c‖ ^ 2 = r ^ 2 := by
  have hden : (1 + ‖p‖ ^ 2 : ℝ) ≠ 0 := by positivity
  have he :
      ⟪(inverseStereo p : E3), finiteCircleNormal c r⟫_ℝ - finiteCircleOffset c r =
        (-2 / (1 + ‖p‖ ^ 2)) * (‖p - c‖ ^ 2 - r ^ 2) := by
    rw [inner_circleNormal, finiteCircleOffset, inverseStereo_coord_zero, inverseStereo_coord_one,
      inverseStereo_coord_two, plane_sub_norm_sq]
    field_simp [hden]
    simp only [plane_norm_sq]
    ring
  rw [← sub_eq_zero, he, mul_eq_zero, or_iff_right (div_ne_zero (by norm_num) hden), sub_eq_zero]

/-- Every point of the finite-circle section has a finite stereographic coordinate. -/
theorem inverseStereo_finiteCircle_image (c : Plane) (r : ℝ) :
    inverseStereo '' {p : Plane | ‖p - c‖ ^ 2 = r ^ 2} =
      {x : UnitSphere | ⟪(x : E3), finiteCircleNormal c r⟫_ℝ = finiteCircleOffset c r} := by
  ext x
  constructor
  · rintro ⟨p, hp, rfl⟩
    exact (inverseStereo_finiteCircle_plane_iff c p r).2 hp
  · intro hx
    change ⟪(x : E3), finiteCircleNormal c r⟫_ℝ = finiteCircleOffset c r at hx
    have hne : x ≠ northPole := by
      intro he
      subst x
      rw [inner_circleNormal, finiteCircleOffset, northPole_val, vec3_zero, vec3_one, vec3_two] at hx
      linarith
    obtain ⟨p, rfl⟩ := exists_inverseStereo hne
    exact ⟨p, (inverseStereo_finiteCircle_plane_iff c p r).1 hx, rfl⟩

private theorem inner_axisSliceNormal_formula (x : E3) (i : Fin 2) (c : ℝ) :
    ⟪x, axisSliceNormal i c⟫_ℝ = x i.castSucc + c * x 2 := by
  fin_cases i <;> simp [axisSliceNormal, PiLp.inner_apply, Fin.sum_univ_three]

theorem inverseStereo_axisSlice_plane_iff (i : Fin 2) (c : ℝ) (p : Plane) :
    ⟪(inverseStereo p : E3), axisSliceNormal i c⟫_ℝ = c ↔ p i = c := by
  refine ⟨?_, inverseStereo_mem_axisSlicePlane i c p⟩
  rw [inner_axisSliceNormal_formula]
  have hden : (1 + ‖p‖ ^ 2 : ℝ) ≠ 0 := by positivity
  fin_cases i
  · change ((inverseStereo p : E3) 0 + c * (inverseStereo p : E3) 2 = c) → p 0 = c
    intro h
    rw [inverseStereo_coord_zero, inverseStereo_coord_two] at h
    field_simp [hden] at h
    linarith
  · change ((inverseStereo p : E3) 1 + c * (inverseStereo p : E3) 2 = c) → p 1 = c
    intro h
    rw [inverseStereo_coord_one, inverseStereo_coord_two] at h
    field_simp [hden] at h
    linarith

/-- The line section consists of the finite image and the north pole. -/
theorem inverseStereo_axisSlice_image (i : Fin 2) (c : ℝ) :
    insert northPole (inverseStereo '' {p : Plane | p i = c}) =
      {x : UnitSphere | ⟪(x : E3), axisSliceNormal i c⟫_ℝ = c} := by
  ext x
  rw [Set.mem_insert_iff, Set.mem_ofPred_eq]
  have hpole : ⟪(northPole : E3), axisSliceNormal i c⟫_ℝ = c := by
    rw [inner_axisSliceNormal_formula, northPole_val, vec3_two]
    fin_cases i
    · change vec3 0 0 1 0 + c * 1 = c
      simp
    · change vec3 0 0 1 1 + c * 1 = c
      simp
  constructor
  · rintro (rfl | ⟨p, hp, rfl⟩)
    · exact hpole
    · exact inverseStereo_mem_axisSlicePlane i c p hp
  · intro hx
    by_cases hn : x = northPole
    · exact Or.inl hn
    · obtain ⟨p, rfl⟩ := exists_inverseStereo hn
      exact Or.inr ⟨p, (inverseStereo_axisSlice_plane_iff i c p).1 hx, rfl⟩

/-- Every vertex of a planar rectangle, including any square, belongs to its circumcircle. -/
theorem rectangleVertex_finiteCircle (lo hi : Plane) (a : Corner) :
    let c := plane ((lo 0 + hi 0) / 2) ((lo 1 + hi 1) / 2)
    let r := ‖lo - c‖
    ⟪(rectangleVertex lo hi a : E3), finiteCircleNormal c r⟫_ℝ = finiteCircleOffset c r := by
  dsimp only
  unfold rectangleVertex
  rw [inverseStereo_finiteCircle_plane_iff]
  simp only [plane_sub_norm_sq, plane_zero, plane_one]
  cases a 0 <;> cases a 1 <;> simp <;> ring

private theorem rectangleVertex_injective {lo hi : Plane} (hx : lo 0 < hi 0) (hy : lo 1 < hi 1) :
    Function.Injective (rectangleVertex lo hi) := by
  have endpoint_injective {lo hi : ℝ} (hlt : lo < hi) :
      Function.Injective (fun b : Bool => if b then hi else lo) := by
    intro a b h
    cases a <;> cases b
    · rfl
    · exact (hlt.ne h).elim
    · exact (hlt.ne' h).elim
    · rfl
  intro a b hab
  have h := inverseStereo_injective hab
  funext i
  fin_cases i
  · have h0 := congrArg (fun p : Plane => p 0) h
    simp only [plane_zero] at h0
    exact endpoint_injective hx h0
  · have h1 := congrArg (fun p : Plane => p 1) h
    simp only [plane_one] at h1
    exact endpoint_injective hy h1

/-- The two diagonals join alternating corners and meet in their interiors. -/
theorem rectangleVertex_diagonals_cross (lo hi : Plane) :
    let v (a : Corner) := (rectangleVertex lo hi a : E3)
    (openSegment ℝ (v ![false, false]) (v ![true, true]) ∩
      openSegment ℝ (v ![true, false]) (v ![false, true])).Nonempty := by
  let v (a : Corner) := (rectangleVertex lo hi a : E3)
  let d := cornerDen lo hi
  let p : Corner := ![false, false]
  let q : Corner := ![true, true]
  let r : Corner := ![true, false]
  let s : Corner := ![false, true]
  let M := d p + d q
  have hd (a : Corner) : 0 < d a := by unfold d cornerDen; positivity
  have hm : 0 < M := add_pos (hd p) (hd q)
  have hD : d r + d s = M := by
    simp [d, p, q, r, s, M, cornerDen]
    ring
  have hdiag : d r • v r + d s • v s = d p • v p + d q • v q := by
    simp only [d, v, cornerDen_stereo]
    apply PiLp.ext
    intro i
    fin_cases i <;>
      simp [p, q, r, s, PiLp.add_apply, cornerDen] <;> ring
  refine ⟨(d p / M) • v p + (d q / M) • v q, ?_, ?_⟩
  · refine ⟨d p / M, d q / M, div_pos (hd p) hm, div_pos (hd q) hm, ?_, rfl⟩
    rw [← add_div, show d p + d q = M from rfl, div_self hm.ne']
  · refine ⟨d r / M, d s / M, div_pos (hd r) hm, div_pos (hd s) hm, ?_, ?_⟩
    · rw [← add_div, hD, div_self hm.ne']
    · change (d r / M) • v r + (d s / M) • v s = (d p / M) • v p + (d q / M) • v q
      simp only [div_eq_inv_mul, mul_smul, ← smul_add, hdiag]

/-- In boundary order the four distinct corners of a nondegenerate square form
a cyclic convex quadrilateral. The crossing condition specifies its two diagonals. -/
theorem squareVertices_cyclicQuadrilateral {lo hi : Plane}
    (hside : 0 < hi 0 - lo 0) (hsquare : hi 0 - lo 0 = hi 1 - lo 1) :
    let c := plane ((lo 0 + hi 0) / 2) ((lo 1 + hi 1) / 2)
    let r := ‖lo - c‖
    let v (a : Corner) := (rectangleVertex lo hi a : E3)
    r > 0 ∧ Function.Injective v ∧ (∀ a, ⟪v a, finiteCircleNormal c r⟫_ℝ = finiteCircleOffset c r) ∧
      (openSegment ℝ (v ![false, false]) (v ![true, true]) ∩
        openSegment ℝ (v ![true, false]) (v ![false, true])).Nonempty := by
  have hx : lo 0 < hi 0 := by linarith
  have hy : lo 1 < hi 1 := by linarith
  dsimp only
  refine ⟨?_, ?_, rectangleVertex_finiteCircle lo hi, rectangleVertex_diagonals_cross lo hi⟩
  · apply norm_pos_iff.mpr
    intro h
    have h0 := congrArg (fun p : Plane => p 0) (sub_eq_zero.mp h)
    rw [plane_zero] at h0
    linarith
  · intro a b h
    exact rectangleVertex_injective hx hy (Subtype.ext h)

end FivePointEnergy.PaperV4
