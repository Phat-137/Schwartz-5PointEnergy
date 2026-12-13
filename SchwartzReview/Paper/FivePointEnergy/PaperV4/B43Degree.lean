module

public import FivePointEnergy.PaperV4.B43Packed
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section

namespace FivePointEnergy.PaperV4

open MvPolynomial
open scoped BigOperators

private abbrev ZPoly := MvPolynomial (Fin 4) ℤ

private theorem degConstant (axis : Fin 4) (n : ℕ) :
    degreeOf axis (n : ZPoly) ≤ 0 := by
  have h := map_natCast (C : ℤ →+* ZPoly) n
  rw [← h, degreeOf_C]

private theorem degVariable (axis v : Fin 4) :
    degreeOf axis (X v : ZPoly) ≤ (if axis = v then 1 else 0) :=
  (degreeOf_X axis v).le

private theorem degAdd {axis : Fin 4} {f g : ZPoly} {m n : ℕ}
    (hf : degreeOf axis f ≤ m) (hg : degreeOf axis g ≤ n) :
    degreeOf axis (f+g) ≤ max m n :=
  (degreeOf_add_le axis f g).trans (max_le_max hf hg)

private theorem degSub {axis : Fin 4} {f g : ZPoly} {m n : ℕ}
    (hf : degreeOf axis f ≤ m) (hg : degreeOf axis g ≤ n) :
    degreeOf axis (f-g) ≤ max m n :=
  (degreeOf_sub_le axis f g).trans (max_le_max hf hg)

private theorem degNeg {axis : Fin 4} {f : ZPoly} {m : ℕ}
    (hf : degreeOf axis f ≤ m) : degreeOf axis (-f) ≤ m :=
  (degreeOf_neg axis f).le.trans hf

private theorem degMul {axis : Fin 4} {f g : ZPoly} {m n : ℕ}
    (hf : degreeOf axis f ≤ m) (hg : degreeOf axis g ≤ n) :
    degreeOf axis (f*g) ≤ m+n :=
  (degreeOf_mul_le axis f g).trans (Nat.add_le_add hf hg)

private theorem degPow {axis : Fin 4} {f : ZPoly} {m : ℕ}
    (k : ℕ) (hf : degreeOf axis f ≤ m) : degreeOf axis (f^k) ≤ k*m :=
  (degreeOf_pow_le axis f k).trans (Nat.mul_le_mul_left k hf)

/-- Coordinatewise degree of the original factored B43 numerator, without
expanding any of the sixth powers. -/
theorem b43Original_degree (axis : Fin 4) :
    degreeOf axis b43OriginalPolynomial ≤ if axis ≤ 1 then 36 else 24 := by
  have hx := degAdd (degConstant axis 416) (degMul (degConstant axis 82) (degVariable axis 1))
  have hy := degAdd (degConstant axis 348) (degMul (degConstant axis 117) (degVariable axis 0))
  have hs := degMul (degNeg (degConstant axis 59)) (degVariable axis 2)
  have hh := degMul (degConstant axis 16) (degVariable axis 3)
  have hScale := degPow 2 (degConstant axis 512)
  have hx2 := degPow 2 hx
  have hy2 := degPow 2 hy
  have hE := degAdd hx2 hy2
  have hL := degAdd hx2 (degPow 2 (degAdd (degSub hh hs) hy))
  have hR := degAdd hx2 (degPow 2 (degSub (degSub hh hs) hy))
  have hBase := degAdd (degAdd hScale hx2) (degPow 2 hh)
  have hP := degMul (degMul (degMul hBase (degAdd hScale (degPow 2 (degSub hs hy)))) hE) hR
  have hQ := degMul (degMul (degMul hBase (degAdd hScale (degPow 2 (degAdd hs hy)))) hE) hL
  have hT := degMul (degMul (degMul (degAdd hScale hx2) (degAdd hScale hy2)) hL) hR
  have h := degSub (degAdd (degPow 6 hP) (degPow 6 hQ)) (degMul (degConstant axis 2) (degPow 6 hT))
  change degreeOf axis b43OriginalPolynomial ≤ _ at h
  fin_cases axis <;> exact h

/-- Support bounds for the packed difference follow from the chart polynomials and
from the exponent ranges of the proposed table. -/
theorem b43_packed_residual_support (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℤ)
    (ht : ∀ e ∈ terms, e 0 < 37 ∧ e 1 < 37 ∧ e 2 < 25 ∧ e 3 < 25) :
    (↑(b43OriginalPolynomial - 65536*b43TablePolynomial terms coeff).support :
      Set (Fin 4 →₀ ℕ)) ⊆ {e | e 0 < 37 ∧ e 1 < 37 ∧ e 2 < 25 ∧ e 3 < 25} := by
  have entry (axis : Fin 4) (e : Fin 4 → ℕ) (he : e ∈ terms) :
      e axis ≤ if axis ≤ 1 then 36 else 24 := by
    obtain ⟨h0,h1,h2,h3⟩ := ht e he
    fin_cases axis <;> norm_num <;> omega
  have had (axis : Fin 4) :
      degreeOf axis (b43TablePolynomial terms coeff) ≤ if axis ≤ 1 then 36 else 24 := by
    unfold b43TablePolynomial
    refine (degreeOf_sum_le _ _ _).trans (Finset.sup_le ?_)
    intro e he
    by_cases hz : coeff e = 0
    · simp [hz]
    · rw [degreeOf_monomial_eq _ _ hz]
      exact entry axis e he
  have hd (axis : Fin 4) :
      degreeOf axis (b43OriginalPolynomial - 65536*b43TablePolynomial terms coeff) ≤
        if axis ≤ 1 then 36 else 24 :=
    (degSub (b43Original_degree axis) (degMul (degConstant axis 65536) (had axis)))
      |>.trans (by omega)
  intro e he
  have h (axis : Fin 4) := (monomial_le_degreeOf axis he).trans (hd axis)
  have h0 := h 0
  have h1 := h 1
  have h2 := h 2
  have h3 := h 3
  norm_num at h0 h1 h2 h3
  change e 0 < 37 ∧ e 1 < 37 ∧ e 2 < 25 ∧ e 3 < 25
  exact ⟨by omega, by omega, by omega, by omega⟩

end FivePointEnergy.PaperV4
