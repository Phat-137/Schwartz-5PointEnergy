module

public import FivePointEnergy.PaperV4.Assembly
import Mathlib.Tactic.FinCases

@[expose] public section

namespace FivePointEnergy.PaperV4

open Contracts

/-- The four-point avatar is invariant, as a set, under reflections across
the two coordinate axes. -/
def InvariantUnderAxisReflections (p : Parameters) : Prop :=
  (∀ i, ∃ j, p j = plane (p i 0) (-p i 1)) ∧
  (∀ i, ∃ j, p j = plane (-p i 0) (p i 1))

private theorem plane_eq_of_coordinates {v w : Plane}
    (hx : v 0 = w 0) (hy : v 1 = w 1) : v = w := by
  ext i
  fin_cases i
  · exact hx
  · exact hy

/-- In Υ the reflection-invariant set K₄ has the labelled coordinates of (21). -/
theorem axisReflections_iff_axisSymmetric {p : Parameters} (hp : p ∈ upsilon) :
    InvariantUnderAxisReflections p ↔ p ∈ axisSymmetric := by
  constructor
  · rintro ⟨hHorizontal, hVertical⟩
    rcases hp with ⟨_, h0xl, h0xu, h0y, h1xl, h1xu, h1yl, h1yu,
      h2xl, h2xu, h2yl, h2yu, h3xl, h3xu, h3yl, h3yu⟩
    obtain ⟨j, hj⟩ := hVertical 0
    have hj0 : p j 0 = -p 0 0 := congrArg (fun q : Plane => q 0) hj
    have h2 : p 2 = plane (-p 0 0) 0 := by
      rw [h0y] at hj
      fin_cases j
      · change p 0 0 = -p 0 0 at hj0
        exfalso; linarith only [h0xl, hj0]
      · change p 1 0 = -p 0 0 at hj0
        exfalso; linarith only [h0xl, h1xl, hj0]
      · exact hj
      · change p 3 0 = -p 0 0 at hj0
        exfalso; linarith only [h0xl, h3xl, hj0]
    obtain ⟨j, hj⟩ := hVertical 1
    have hj1 : p j 1 = p 1 1 := by
      simpa only [plane_one] using congrArg (fun q : Plane => q 1) hj
    have h1x : p 1 0 = 0 := by
      fin_cases j
      · change p 0 1 = p 1 1 at hj1
        exfalso; linarith only [h0y, h1yu, hj1]
      · have hh : p 1 0 = -p 1 0 := congrArg (fun q : Plane => q 0) hj
        linarith
      · change p 2 1 = p 1 1 at hj1
        exfalso; linarith only [h1yu, h2yl, hj1]
      · change p 3 1 = p 1 1 at hj1
        exfalso; linarith only [h1yu, h3yl, hj1]
    obtain ⟨j, hj⟩ := hHorizontal 1
    have hj1 : p j 1 = -p 1 1 := congrArg (fun q : Plane => q 1) hj
    have h3 : p 3 = plane 0 (-p 1 1) := by
      rw [h1x] at hj
      fin_cases j
      · change p 0 1 = -p 1 1 at hj1
        exfalso; linarith only [h0y, h1yu, hj1]
      · change p 1 1 = -p 1 1 at hj1
        exfalso; linarith only [h1yu, hj1]
      · change p 2 1 = -p 1 1 at hj1
        exfalso; linarith only [h1yu, h2yu, hj1]
      · exact hj
    refine ⟨p 0 0, -p 1 1, by linarith, by linarith, ?_⟩
    funext i
    fin_cases i
    · exact plane_eq_of_coordinates rfl h0y
    · apply plane_eq_of_coordinates h1x
      change p 1 1 = -(-p 1 1)
      simp
    · exact h2
    · exact h3
  · rintro ⟨x, y, _, _, rfl⟩
    constructor
    · intro i
      fin_cases i
      · exact ⟨0, by simp [axisParameters]⟩
      · exact ⟨3, by simp [axisParameters]⟩
      · exact ⟨2, by simp [axisParameters]⟩
      · exact ⟨1, by simp [axisParameters]⟩
    · intro i
      fin_cases i
      · exact ⟨2, by simp [axisParameters]⟩
      · exact ⟨1, by simp [axisParameters]⟩
      · exact ⟨0, by simp [axisParameters]⟩
      · exact ⟨3, by simp [axisParameters]⟩

/-- Theorem 3.7 written using the reflection definition of K₄. -/
theorem theorem37_reflections (p : Parameters) (hp : p ∈ upsilon)
    (hn : ¬ InvariantUnderAxisReflections p) (s : ℝ) (hs : 12 ≤ s) :
    avatarEnergy (riesz s) (symmetrize p) < avatarEnergy (riesz s) p :=
  theorem37 p hp (fun h => hn ((axisReflections_iff_axisSymmetric hp).mpr h)) s hs

end FivePointEnergy.PaperV4
