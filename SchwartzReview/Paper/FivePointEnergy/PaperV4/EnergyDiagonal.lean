module

public import FivePointEnergy.TaskStatements.G5

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open Contracts TaskStatements.G5
open scoped BigOperators

private theorem corner_sum {M : Type*} [AddCommMonoid M] (f : Corner → M) :
    ∑ a, f a = f ![false, false] + f ![false, true] + f ![true, false] + f ![true, true] := by
  have hcanon : ∀ a : Corner, (![a 0, a 1] : Corner) = a := by
    intro a
    ext i
    fin_cases i <;> rfl
  rw [Fintype.sum_equiv
      { toFun := fun a => (a 0, a 1)
        invFun := fun p => ![p.1, p.2]
        left_inv := fun a => hcanon a
        right_inv := by intro p; cases p; rfl }
      f (fun p => f ![p.1, p.2]) (fun a => (congrArg f (hcanon a)).symm)]
  rw [Fintype.sum_prod_type, Fintype.sum_bool, Fintype.sum_bool, Fintype.sum_bool]
  abel

/-- Inverse stereographic images of the four corners of a planar rectangle. -/
def rectangleVertex (lo hi : Plane) (a : Corner) : UnitSphere :=
  inverseStereo (plane (if a 0 then hi 0 else lo 0) (if a 1 then hi 1 else lo 1))

def cornerDen (lo hi : Plane) (a : Corner) : ℝ :=
  1 + (if a 0 then hi 0 else lo 0) ^ 2 + (if a 1 then hi 1 else lo 1) ^ 2

private theorem cornerDen_pos (lo hi : Plane) (a : Corner) : 0 < cornerDen lo hi a := by
  unfold cornerDen
  positivity

theorem cornerDen_stereo (lo hi : Plane) (a : Corner) :
    cornerDen lo hi a • (rectangleVertex lo hi a : E3) =
      SphericalGeometry.vec3 (2 * (if a 0 then hi 0 else lo 0))
        (2 * (if a 1 then hi 1 else lo 1)) (cornerDen lo hi a - 2) := by
  have hne := (cornerDen_pos lo hi a).ne'
  have hd : 1 + ‖plane (if a 0 then hi 0 else lo 0) (if a 1 then hi 1 else lo 1)‖ ^ 2 =
      cornerDen lo hi a := by simp only [plane_norm_sq, plane_zero, plane_one, cornerDen]; ring
  let x := if a 0 then hi 0 else lo 0
  let y := if a 1 then hi 1 else lo 1
  let D := cornerDen lo hi a
  have hdne : D ≠ 0 := hne
  change D • (inverseStereo (plane x y) : E3) = SphericalGeometry.vec3 (2*x) (2*y) (D-2)
  apply PiLp.ext
  intro i
  fin_cases i
  · change D * (inverseStereo (plane x y) : E3) 0 =
      (SphericalGeometry.vec3 (2*x) (2*y) (D-2)) 0
    rw [inverseStereo_coord_zero, SphericalGeometry.vec3_zero, plane_zero, show
      1 + ‖plane x y‖ ^ 2 = D from hd]
    field_simp [hdne]
  · change D * (inverseStereo (plane x y) : E3) 1 =
      (SphericalGeometry.vec3 (2*x) (2*y) (D-2)) 1
    rw [inverseStereo_coord_one, SphericalGeometry.vec3_one, plane_one, show
      1 + ‖plane x y‖ ^ 2 = D from hd]
    field_simp [hdne]
  · change D * (inverseStereo (plane x y) : E3) 2 =
      (SphericalGeometry.vec3 (2*x) (2*y) (D-2)) 2
    rw [inverseStereo_coord_two, SphericalGeometry.vec3_two, show
      1 + ‖plane x y‖ ^ 2 = D from hd]
    field_simp [hdne]

def diagonalRelation (lo hi : Plane) (a : Corner) : ℝ :=
  if a 0 = a 1 then cornerDen lo hi a else -cornerDen lo hi a

private theorem diagonalRelation_sum (lo hi : Plane) :
    ∑ a, diagonalRelation lo hi a = 0 := by
  rw [corner_sum]
  simp [diagonalRelation, cornerDen]
  ring

private theorem diagonalRelation_smul (lo hi : Plane) :
    ∑ a, diagonalRelation lo hi a • (rectangleVertex lo hi a : E3) = 0 := by
  rw [corner_sum]
  simp only [diagonalRelation, Matrix.cons_val_zero, Matrix.cons_val_one,
    Bool.false_eq_true, Bool.true_eq_false, ite_true, ite_false, neg_smul, cornerDen_stereo]
  ext i
  fin_cases i <;> simp [cornerDen, PiLp.add_apply, PiLp.neg_apply]; ring

/-- Replace a convex combination by its weights in one of the two triangles
with common diagonal between the corners `(false,false)` and `(true,true)`. -/
def diagonalWeights (lo hi : Plane) (w : Corner → ℝ) (a : Corner) : ℝ :=
  let t := min (w ![false, true] / cornerDen lo hi ![false, true])
    (w ![true, false] / cornerDen lo hi ![true, false])
  w a + t * diagonalRelation lo hi a

theorem diagonalWeights_spec (lo hi : Plane) (w : Corner → ℝ) (hw : ConvexWeights w) :
    ConvexWeights (diagonalWeights lo hi w) ∧
    (∑ a, diagonalWeights lo hi w a • (rectangleVertex lo hi a : E3)) =
      ∑ a, w a • (rectangleVertex lo hi a : E3) ∧
    (diagonalWeights lo hi w ![false, true] = 0 ∨
      diagonalWeights lo hi w ![true, false] = 0) := by
  let p : Corner := ![false, true]
  let q : Corner := ![true, false]
  let t : ℝ := min (w p / cornerDen lo hi p) (w q / cornerDen lo hi q)
  have hdp := cornerDen_pos lo hi p
  have hdq := cornerDen_pos lo hi q
  have ht : 0 ≤ t := le_min (div_nonneg (hw.1 p) hdp.le) (div_nonneg (hw.1 q) hdq.le)
  have hp : t * cornerDen lo hi p ≤ w p := (le_div_iff₀ hdp).mp (min_le_left _ _)
  have hq : t * cornerDen lo hi q ≤ w q := (le_div_iff₀ hdq).mp (min_le_right _ _)
  have hdiag (a : Corner) : diagonalWeights lo hi w a = w a + t * diagonalRelation lo hi a := rfl
  refine ⟨⟨fun a => ?_, ?_⟩, ?_, ?_⟩
  · rw [hdiag, diagonalRelation]
    by_cases h : a 0 = a 1
    · rw [ite_eq_left h]
      exact add_nonneg (hw.1 a) (mul_nonneg ht (cornerDen_pos lo hi a).le)
    · rw [ite_eq_right h, mul_neg, ← sub_eq_add_neg]
      have ha : (![a 0, a 1] : Corner) = a := by
        ext i
        fin_cases i <;> rfl
      cases h0 : a 0 <;> cases h1 : a 1
      · exact (h (h0.trans h1.symm)).elim
      · rw [← ha, h0, h1]
        exact sub_nonneg.mpr hp
      · rw [← ha, h0, h1]
        exact sub_nonneg.mpr hq
      · exact (h (h0.trans h1.symm)).elim
  · simp_rw [hdiag, Finset.sum_add_distrib, ← Finset.mul_sum, diagonalRelation_sum, mul_zero,
      add_zero, hw.2]
  · simp_rw [hdiag, add_smul, Finset.sum_add_distrib, mul_smul, ← Finset.smul_sum,
      diagonalRelation_smul, smul_zero, add_zero]
  · change w p + t * (-cornerDen lo hi p) = 0 ∨ w q + t * (-cornerDen lo hi q) = 0
    obtain hpq | hqp := le_total (w p / cornerDen lo hi p) (w q / cornerDen lo hi q)
    · left
      rw [show t = w p / cornerDen lo hi p from min_eq_left hpq, mul_neg,
        div_mul_cancel₀ _ hdp.ne', add_neg_cancel]
    · right
      rw [show t = w q / cornerDen lo hi q from min_eq_right hqp, mul_neg,
        div_mul_cancel₀ _ hdq.ne', add_neg_cancel]

/-- Barycentric weights in the two triangles agree at every point of their overlap. -/
theorem diagonalWeights_unique (lo hi : Plane) (hx : lo 0 ≠ hi 0) (hy : lo 1 ≠ hi 1)
    (w u : Corner → ℝ) (hw : ConvexWeights w) (hu : ConvexWeights u)
    (hws : w ![false, true] = 0 ∨ w ![true, false] = 0)
    (hus : u ![false, true] = 0 ∨ u ![true, false] = 0)
    (heq : (∑ a, w a • (rectangleVertex lo hi a : E3)) =
      ∑ a, u a • (rectangleVertex lo hi a : E3)) : w = u := by
  let e : Corner → ℝ := fun a => (w a - u a) / cornerDen lo hi a
  let p : Corner := ![false, false]
  let q : Corner := ![false, true]
  let r : Corner := ![true, false]
  let s : Corner := ![true, true]
  have hsum : w p + w q + w r + w s - (u p + u q + u r + u s) = 0 := by
    have h₁ := hw.2
    have h₂ := hu.2
    rw [corner_sum] at h₁ h₂
    linarith only [h₁, h₂]
  rw [corner_sum, corner_sum] at heq
  have hcoord (i : Fin 3) := congrArg (fun Y : E3 => Y i) heq
  simp only [PiLp.add_apply, PiLp.smul_apply, smul_eq_mul] at hcoord
  have coord_zero (a : Corner) : (rectangleVertex lo hi a : E3) 0 =
      2 * (if a 0 then hi 0 else lo 0) / cornerDen lo hi a := by
    simp only [rectangleVertex, inverseStereo_coord_zero, plane_norm_sq, plane_zero, plane_one,
      cornerDen]
    congr 1
    ring
  have coord_one (a : Corner) : (rectangleVertex lo hi a : E3) 1 =
      2 * (if a 1 then hi 1 else lo 1) / cornerDen lo hi a := by
    simp only [rectangleVertex, inverseStereo_coord_one, plane_norm_sq, plane_zero, plane_one,
      cornerDen]
    congr 1
    ring
  have coord_two (a : Corner) : (rectangleVertex lo hi a : E3) 2 = 1 - 2 / cornerDen lo hi a := by
    simp only [rectangleVertex, inverseStereo_coord_two, plane_norm_sq, plane_zero, plane_one,
      cornerDen]
    congr 2
    ring
  have h₀ : e p * lo 0 + e q * lo 0 + e r * hi 0 + e s * hi 0 = 0 := by
    have h := hcoord 0
    simp [coord_zero] at h
    dsimp only [e, p, q, r, s]
    linear_combination (1 / 2 : ℝ) * h
  have h₁ : e p * lo 1 + e q * hi 1 + e r * lo 1 + e s * hi 1 = 0 := by
    have h := hcoord 1
    simp [coord_one] at h
    dsimp only [e, p, q, r, s]
    linear_combination (1 / 2 : ℝ) * h
  have h₂ : e p + e q + e r + e s = 0 := by
    have h := hcoord 2
    simp only [coord_two] at h
    dsimp only [e, p, q, r, s] at hsum ⊢
    linear_combination (1 / 2 : ℝ) * hsum - (1 / 2 : ℝ) * h
  have hfirst : e p + e q = 0 := by
    have he : (lo 0 - hi 0) * (e p + e q) = 0 := by linear_combination h₀ - hi 0 * h₂
    exact (mul_eq_zero.mp he).resolve_left (sub_ne_zero.mpr hx)
  have hsecond : e p + e r = 0 := by
    have he : (lo 1 - hi 1) * (e p + e r) = 0 := by linear_combination h₁ - hi 1 * h₂
    exact (mul_eq_zero.mp he).resolve_left (sub_ne_zero.mpr hy)
  have hqr : e q = e r := by linarith only [hfirst, hsecond]
  have hqzero : e q = 0 := by
    have hdp := (cornerDen_pos lo hi q)
    have hdr := (cornerDen_pos lo hi r)
    rcases hws with hwa | hwb <;> rcases hus with hua | hub
    · change w q = 0 at hwa
      change u q = 0 at hua
      simp [e, hwa, hua]
    · change w q = 0 at hwa
      change u r = 0 at hub
      have hl : e q ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by rw [hwa]; linarith [hu.1 q]) hdp.le
      have hh : 0 ≤ e r := div_nonneg (by rw [hub, sub_zero]; exact hw.1 r) hdr.le
      linarith only [hl, hh, hqr]
    · change w r = 0 at hwb
      change u q = 0 at hua
      have hh : 0 ≤ e q := div_nonneg (by rw [hua, sub_zero]; exact hw.1 q) hdp.le
      have hl : e r ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by rw [hwb]; linarith [hu.1 r]) hdr.le
      linarith only [hl, hh, hqr]
    · change w r = 0 at hwb
      change u r = 0 at hub
      rw [hqr]
      simp [e, hwb, hub]
  have hrzero : e r = 0 := hqr.symm.trans hqzero
  have hpzero : e p = 0 := by linarith only [hfirst, hqzero]
  have hszero : e s = 0 := by linarith only [h₂, hpzero, hqzero, hrzero]
  have key (a : Corner) (h : e a = 0) : w a = u a :=
    sub_eq_zero.mp ((div_eq_zero_iff.mp h).resolve_right (cornerDen_pos lo hi a).ne')
  funext a
  have ha : (![a 0, a 1] : Corner) = a := by
    ext i
    fin_cases i <;> rfl
  rw [← ha]
  cases a 0 <;> cases a 1
  · exact key p hpzero
  · exact key q hqzero
  · exact key r hrzero
  · exact key s hszero

theorem rectangleVertex_eq_sphereCorner (B : Block) (i : Fin 4) (a : Corner) :
    rectangleVertex (B.lower i) (B.upper i) a = B.sphereCorner (Fin.castSucc i) a := by
  rw [rectangleVertex, Block.sphereCorner, Fin.lastCases_castSucc]
  congr 1
  ext d
  fin_cases d <;> rfl

end FivePointEnergy.PaperV4
