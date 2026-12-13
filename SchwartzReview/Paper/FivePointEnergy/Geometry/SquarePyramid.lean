module

public import FivePointEnergy.Geometry.Regions
public import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

@[expose] public section

noncomputable section

namespace FivePointEnergy

open Set
open scoped InnerProductSpace

/-- In an orthonormal frame, the pole is the third basis vector. The four
base vertices at height `h` lie on the two perpendicular diameters of a circle. -/
def squarePyramidInFrame (b : OrthonormalBasis (Fin 3) ℝ E3) (h : ℝ) : Fin 5 → E3 :=
  let r := Real.sqrt (1 - h ^ 2)
  ![h • b 2 + r • b 0, h • b 2 - r • b 1,
    h • b 2 - r • b 0, h • b 2 + r • b 1, b 2]

/-- A pole and a nondegenerate square base on a latitude circle centred on
the polar axis. The permutation permits any labelling of the five points. -/
def HasSquareBaseAtLatitude (X : Config 5) : Prop :=
  ∃ (σ : Equiv.Perm (Fin 5)) (h : ℝ), h ∈ Ioo (-1 : ℝ) 1 ∧
    ∃ b : OrthonormalBasis (Fin 3) ℝ E3,
      ∀ i, (X (σ i) : E3) = squarePyramidInFrame b h i

private abbrev standardFrame : OrthonormalBasis (Fin 3) ℝ E3 := EuclideanSpace.basisFun _ _

private theorem standard_two : standardFrame 2 = SphericalGeometry.vec3 0 0 1 := by
  ext i
  fin_cases i <;> simp [standardFrame, EuclideanSpace.basisFun_apply, EuclideanSpace.single]

/-- The height of a base vertex in terms of its positive stereographic radius. -/
def pyramidHeight (t : ℝ) : ℝ := (t ^ 2 - 1) / (1 + t ^ 2)

private theorem pyramidHeight_mem {t : ℝ} (ht : 0 < t) :
    pyramidHeight t ∈ Ioo (-1 : ℝ) 1 := by
  have hd : 0 < 1 + t ^ 2 := by positivity
  unfold pyramidHeight
  exact ⟨(lt_div_iff₀ hd).mpr (by nlinarith), (div_lt_iff₀ hd).mpr (by linarith)⟩

private theorem radius_at_pyramidHeight {t : ℝ} (ht : 0 < t) :
    Real.sqrt (1 - pyramidHeight t ^ 2) = 2 * t / (1 + t ^ 2) := by
  have hd : 0 < 1 + t ^ 2 := by positivity
  have hh := pyramidHeight_mem ht
  have hr : 0 ≤ 1 - pyramidHeight t ^ 2 := by
    have hleft : 0 ≤ 1 + pyramidHeight t := by linarith [hh.1]
    nlinarith [mul_nonneg hleft (sub_nonneg.mpr hh.2.le)]
  apply (sq_eq_sq₀ (Real.sqrt_nonneg _) (by positivity)).mp
  rw [Real.sq_sqrt hr]
  unfold pyramidHeight
  field_simp
  ring

private theorem exists_pyramidHeight {h : ℝ} (hh : h ∈ Ioo (-1 : ℝ) 1) :
    ∃ t > 0, pyramidHeight t = h := by
  have hd : 0 < 1 - h := sub_pos.mpr hh.2
  have hq : 0 < (1 + h) / (1 - h) := div_pos (by linarith [hh.1]) hd
  refine ⟨Real.sqrt ((1 + h) / (1 - h)), Real.sqrt_pos.mpr hq, ?_⟩
  unfold pyramidHeight
  rw [Real.sq_sqrt hq.le]
  have hden : 0 < 1 + (1 + h) / (1 - h) := by positivity
  exact (div_eq_iff hden.ne').2 (by field_simp; ring)

/-- The inverse stereographic image has the expected square base at a
latitude, with the north pole as the apex. -/
theorem pyramid_eq_squarePyramidInFrame {t : ℝ} (ht : 0 < t) (i : Fin 5) :
    (pyramid t i : E3) = squarePyramidInFrame (EuclideanSpace.basisFun _ _) (pyramidHeight t) i := by
  change _ = squarePyramidInFrame standardFrame _ i
  refine Fin.lastCases ?_ (fun j => ?_) i
  · rw [pyramid, avatar_last, northPole_val]
    simpa [squarePyramidInFrame, Fin.last] using standard_two.symm
  · rw [pyramid, avatar_castSucc]
    simp only [squarePyramidInFrame, radius_at_pyramidHeight ht]
    fin_cases j <;> ext k <;> fin_cases k <;>
      simp [pyramidHeight, axisParameters,
        inverseStereo_coord_zero, inverseStereo_coord_one, inverseStereo_coord_two, plane_norm_sq,
        PiLp.add_apply, PiLp.sub_apply, PiLp.smul_apply, smul_eq_mul] <;>
      field_simp <;> ring

private theorem map_squarePyramidInFrame (Q : E3 ≃ₗᵢ[ℝ] E3)
    (a b : OrthonormalBasis (Fin 3) ℝ E3) (hQ : ∀ i, Q (a i) = b i)
    (h : ℝ) (i : Fin 5) : Q (squarePyramidInFrame a h i) = squarePyramidInFrame b h i := by
  fin_cases i <;> simp [squarePyramidInFrame, hQ]

private theorem frame_chordSq (b : OrthonormalBasis (Fin 3) ℝ E3) (h : ℝ) (i j : Fin 5) :
    ‖squarePyramidInFrame b h i - squarePyramidInFrame b h j‖ ^ 2 =
      ‖squarePyramidInFrame standardFrame h i - squarePyramidInFrame standardFrame h j‖ ^ 2 := by
  let Q := b.equiv standardFrame (Equiv.refl _)
  have hQ (k : Fin 3) : Q (b k) = standardFrame k := by simp [Q, OrthonormalBasis.equiv_apply_basis]
  rw [← Q.norm_map (squarePyramidInFrame b h i - squarePyramidInFrame b h j), map_sub,
    map_squarePyramidInFrame _ _ _ hQ, map_squarePyramidInFrame _ _ _ hQ]

/-- Pole-to-base chords all have the same length. The cyclic base chords
have a common length, and their squares are half those of the base diagonals. -/
theorem HasSquareBaseAtLatitude.chord_lengths {X : Config 5} (hX : HasSquareBaseAtLatitude X) :
    ∃ (σ : Equiv.Perm (Fin 5)) (h : ℝ), h ∈ Ioo (-1 : ℝ) 1 ∧ ∀ i : Fin 4,
      chordSq (X (σ i.castSucc)) (X (σ 4)) = 2 * (1 - h) ∧
      chordSq (X (σ i.castSucc)) (X (σ (i + 1).castSucc)) = 2 * (1 - h ^ 2) ∧
      chordSq (X (σ i.castSucc)) (X (σ (i + 2).castSucc)) = 4 * (1 - h ^ 2) := by
  obtain ⟨σ, h, hh, b, hb⟩ := hX
  refine ⟨σ, h, hh, fun i => ?_⟩
  have hrad : 0 ≤ 1 - h ^ 2 := by
    have hleft : 0 ≤ 1 + h := by linarith [hh.1]
    nlinarith [mul_nonneg hleft (sub_nonneg.mpr hh.2.le)]
  simp only [chordSq, dist_eq_norm, hb]
  simp only [frame_chordSq b]
  fin_cases i <;>
    simp [squarePyramidInFrame, SphericalGeometry.norm_sq_coordinates, PiLp.sub_apply,
      PiLp.add_apply, PiLp.smul_apply, smul_eq_mul] <;>
    (repeat' apply And.intro) <;> nlinarith [Real.sq_sqrt hrad]

/-- The phase-transition predicate for positive stereographic radii is exactly
the geometric condition of a pole with a square base on a latitude circle. -/
theorem isPyramid_iff_hasSquareBaseAtLatitude (X : Config 5) :
    isPyramid X ↔ HasSquareBaseAtLatitude X := by
  constructor
  · rintro ⟨t, ht, Q, σ, hQ⟩
    let b : OrthonormalBasis (Fin 3) ℝ E3 := standardFrame.map Q.symm
    have hb (i : Fin 3) : Q.symm (standardFrame i) = b i := by simp [b]
    refine ⟨σ.symm, pyramidHeight t, pyramidHeight_mem ht, b, fun i => ?_⟩
    have h := hQ (σ.symm i)
    rw [σ.apply_symm_apply] at h
    calc
      (X (σ.symm i) : E3) = Q.symm (pyramid t i : E3) := ((Q.symm_apply_eq).2 h.symm).symm
      _ = squarePyramidInFrame b (pyramidHeight t) i := by
        rw [pyramid_eq_squarePyramidInFrame ht, map_squarePyramidInFrame _ _ _ hb]
  · rintro ⟨σ, h, hh, b, hb⟩
    obtain ⟨t, ht, hth⟩ := exists_pyramidHeight hh
    let Q := b.equiv standardFrame (Equiv.refl _)
    have hQ (i : Fin 3) : Q (b i) = standardFrame i := by simp [Q, OrthonormalBasis.equiv_apply_basis]
    refine ⟨t, ht, Q, σ.symm, fun i => ?_⟩
    have he := hb (σ.symm i)
    rw [σ.apply_symm_apply] at he
    rw [he, map_squarePyramidInFrame _ _ _ hQ, pyramid_eq_squarePyramidInFrame ht, hth]

end FivePointEnergy
