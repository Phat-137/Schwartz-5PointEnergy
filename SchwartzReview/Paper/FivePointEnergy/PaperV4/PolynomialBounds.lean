module

public import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

@[expose] public section

namespace FivePointEnergy.PaperV4

open Set

private theorem nonneg_of_nonneg_deriv {f f' : ℝ → ℝ} (h0 : 0 ≤ f 0)
    (hd : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt f (f' t) t)
    (hpos : ∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ f' t) :
    ∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ f t := by
  have hm := monotoneOn_of_deriv_nonneg (convex_Icc 0 1) (f := f)
    (fun t ht => (hd t ht).continuousAt.continuousWithinAt)
    (fun t ht => (hd t (interior_subset ht)).differentiableAt.differentiableWithinAt)
    (fun t ht => (hd t (interior_subset ht)).deriv ▸ hpos t (interior_subset ht))
  intro t ht
  exact h0.trans (hm (by norm_num) ht ht.1)

/-- The line argument of Lemmas 6.9 and 6.11. Its inputs are the two boundary
estimates and the certified nonnegative directional derivative. -/
theorem nonneg_on_square_from_axes {F : ℝ → ℝ → ℝ} {k : ℝ} (hk : 0 < k)
    (hx : ∀ x ∈ Icc (0 : ℝ) 1, 0 ≤ F x 0)
    (hy : ∀ y ∈ Icc (0 : ℝ) 1, 0 ≤ F 0 y)
    (hd : ∀ a b : ℝ, ∀ t : ℝ, a + t ∈ Icc (0 : ℝ) 1 → b + k*t ∈ Icc (0 : ℝ) 1 →
      ∃ d : ℝ, 0 ≤ d ∧ HasDerivAt (fun u => F (a+u) (b+k*u)) d t) :
    ∀ x ∈ Icc (0 : ℝ) 1, ∀ y ∈ Icc (0 : ℝ) 1, 0 ≤ F x y := by
  intro x hx₁ y hy₁
  let length := min x (y / k)
  let a := x - length
  let b := y - k*length
  have hlen : 0 ≤ length := le_min hx₁.1 (div_nonneg hy₁.1 hk.le)
  have hax : a ∈ Icc (0 : ℝ) 1 := ⟨sub_nonneg.mpr (min_le_left _ _), by dsimp [a]; linarith [hx₁.2]⟩
  have hby : b ∈ Icc (0 : ℝ) 1 := by
    have hle : length*k ≤ y := (le_div_iff₀ hk).mp (min_le_right _ _)
    have hprod := mul_nonneg hk.le hlen
    constructor <;> dsimp [b] <;> linarith [hle, hy₁.2]
  have hleft : 0 ≤ F a b := by
    rcases le_total x (y/k) with h | h
    · have ha : a = 0 := by simp [a, length, min_eq_left h]
      exact ha.symm ▸ hy b hby
    · have hb : b = 0 := by
        dsimp [b, length]
        rw [min_eq_right h, mul_div_cancel₀ _ hk.ne']
        simp
      exact hb.symm ▸ hx a hax
  let path (t : ℝ) := F (a+t) (b+k*t)
  have geometry (t : ℝ) (ht : t ∈ Icc 0 length) :
      a+t ∈ Icc (0 : ℝ) 1 ∧ b+k*t ∈ Icc (0 : ℝ) 1 := by
    have hmul0 := mul_nonneg hk.le ht.1
    have hmul1 := mul_le_mul_of_nonneg_left ht.2 hk.le
    exact ⟨⟨by linarith [hax.1, ht.1], by dsimp [a]; linarith [hx₁.2, ht.2]⟩,
      ⟨by linarith [hby.1], by dsimp [b]; linarith [hy₁.2]⟩⟩
  have diff (t : ℝ) (ht : t ∈ Icc 0 length) := hd a b t (geometry t ht).1 (geometry t ht).2
  have hmono : MonotoneOn path (Icc 0 length) := by
    apply monotoneOn_of_deriv_nonneg (convex_Icc 0 length)
    · exact fun t ht => (diff t ht).choose_spec.2.continuousAt.continuousWithinAt
    · exact fun t ht => (diff t (interior_subset ht)).choose_spec.2.differentiableAt.differentiableWithinAt
    · intro t ht
      obtain ⟨d, hnonneg, he⟩ := diff t (interior_subset ht)
      change 0 ≤ deriv (fun u => F (a+u) (b+k*u)) t
      rwa [he.deriv]
  have h := hmono ⟨le_refl _, hlen⟩ ⟨hlen, le_refl _⟩ hlen
  have hend₁ : a+length = x := by dsimp [a]; ring
  have hend₂ : b+k*length = y := by dsimp [b]; ring
  change F (a+0) (b+k*0) ≤ F (a+length) (b+k*length) at h
  simp only [add_zero, mul_zero, hend₁, hend₂] at h
  exact hleft.trans h

/-- The three integrations in Step 3 of Lemma 6.12, after the other coordinates are fixed. -/
theorem B43_from_derivatives (f f₁ f₂ f₃ : ℝ → ℝ)
    (h0 : 0 ≤ f 0) (h1 : 0 ≤ f₁ 0) (h2 : 0 ≤ f₂ 0)
    (h01 : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt f (f₁ t) t)
    (h12 : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt f₁ (f₂ t) t)
    (h23 : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt f₂ (f₃ t) t)
    (h3 : ∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ f₃ t) :
    ∀ t ∈ Icc (0 : ℝ) 1, 0 ≤ f t :=
  nonneg_of_nonneg_deriv h0 h01
    (nonneg_of_nonneg_deriv h1 h12 (nonneg_of_nonneg_deriv h2 h23 h3))

/-- In B32 the two axis restrictions start at zero with zero first derivative.
Their second derivative bounds give the boundary values for the direction (1,2). -/
theorem B32_from_derivatives (F : ℝ → ℝ → ℝ) (D E DD EE : ℝ → ℝ)
    (h0 : F 0 0 = 0) (hD0 : D 0 = 0) (hE0 : E 0 = 0)
    (hD : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt (fun u => F u 0) (D t) t)
    (hE : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt (F 0) (E t) t)
    (hDD : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt D (DD t) t ∧ 0 ≤ DD t)
    (hEE : ∀ t ∈ Icc (0 : ℝ) 1, HasDerivAt E (EE t) t ∧ 0 ≤ EE t)
    (hdir : ∀ x y t : ℝ, x+t ∈ Icc (0 : ℝ) 1 → y+2*t ∈ Icc (0 : ℝ) 1 →
      ∃ r : ℝ, 0 ≤ r ∧ HasDerivAt (fun u => F (x+u) (y+2*u)) r t) :
    ∀ x ∈ Icc (0 : ℝ) 1, ∀ y ∈ Icc (0 : ℝ) 1, 0 ≤ F x y := by
  apply nonneg_on_square_from_axes (k := 2) (by norm_num) _ _ hdir
  · exact nonneg_of_nonneg_deriv h0.ge hD
      (nonneg_of_nonneg_deriv hD0.ge (fun t ht => (hDD t ht).1) (fun t ht => (hDD t ht).2))
  · exact nonneg_of_nonneg_deriv h0.ge hE
      (nonneg_of_nonneg_deriv hE0.ge (fun t ht => (hEE t ht).1) (fun t ht => (hEE t ht).2))

/-- Step 4 of B43. Holding the remaining parameters fixed, the two
subdivisions prove the starting value on `d=0`. Then `∂g/∂d ≥ 0` gives the
directional sign in (88). -/
theorem B43_direction_from_halves {g gd : ℝ → ℝ → ℝ → ℝ}
    (hleft : ∀ b ∈ Icc (0 : ℝ) (1/2), ∀ c ∈ Icc (0 : ℝ) 1, 0 ≤ g b c 0)
    (hright : ∀ b ∈ Icc (1/2 : ℝ) 1, ∀ c ∈ Icc (0 : ℝ) 1, 0 ≤ g b c 0)
    (hgd : ∀ b ∈ Icc (0 : ℝ) 1, ∀ c ∈ Icc (0 : ℝ) 1, ∀ d ∈ Icc (0 : ℝ) 1,
      HasDerivAt (g b c) (gd b c d) d ∧ 0 ≤ gd b c d) :
    ∀ b ∈ Icc (0 : ℝ) 1, ∀ c ∈ Icc (0 : ℝ) 1, ∀ d ∈ Icc (0 : ℝ) 1, 0 ≤ g b c d := by
  intro b hb c hc
  have h0 : 0 ≤ g b c 0 := by
    rcases le_total b (1/2 : ℝ) with h | h
    · exact hleft b ⟨hb.1, h⟩ c hc
    · exact hright b ⟨h, hb.2⟩ c hc
  exact nonneg_of_nonneg_deriv h0
    (fun d hd => (hgd b hb c hc d hd).1) (fun d hd => (hgd b hb c hc d hd).2)

end FivePointEnergy.PaperV4
