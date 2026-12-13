module

public import FivePointEnergy.PaperV4.PolynomialBounds
public import FivePointEnergy.PaperV4.B43Radix

@[expose] public section
noncomputable section

namespace FivePointEnergy.PaperV4

open Set
open scoped BigOperators

open Tasks.G3.PaperCube (UnitInterval)

/-- The twelve inequalities and the derivative identities in Steps 3 and 4 of
Lemma 6.12. Here `f i` is the i-th derivative in a and `g i` is the
directional derivative of the corresponding face at a = 0, multiplied by 4. -/
structure B43DerivativeSigns (f : Fin 4 → ℝ → ℝ → ℝ → ℝ → ℝ)
    (g : Fin 3 → ℝ → ℝ → ℝ → ℝ) (gd : ℝ → ℝ → ℝ → ℝ) : Prop where
  stepA (i : Fin 3) (a b c d : ℝ) :
    HasDerivAt (fun t => f i.castSucc t b c d) (f i.succ a b c d) a
  direction (i : Fin 3) (b c d t : ℝ) :
    HasDerivAt (fun u => f i.castSucc 0 b (c+u) (d+u/4))
      (g i b (c+t) (d+t/4)/4) t
  stepD (b c d : ℝ) : HasDerivAt (g 0 b c) (gd b c d) d
  faceC (i : Fin 3) {b d : ℝ} :
    b ∈ UnitInterval → d ∈ UnitInterval → 0 ≤ f i.castSucc 0 b 0 d
  faceD (i : Fin 3) {b c : ℝ} :
    b ∈ UnitInterval → c ∈ UnitInterval → 0 ≤ f i.castSucc 0 b c 0
  firstDirection {b c d : ℝ} :
    b ∈ UnitInterval → c ∈ UnitInterval → d ∈ UnitInterval → 0 ≤ g 1 b c d
  secondDirection {b c d : ℝ} :
    b ∈ UnitInterval → c ∈ UnitInterval → d ∈ UnitInterval → 0 ≤ g 2 b c d
  thirdA {a b c d : ℝ} :
    a ∈ UnitInterval → b ∈ UnitInterval → c ∈ UnitInterval → d ∈ UnitInterval →
      0 ≤ f 3 a b c d
  directionD {b c d : ℝ} :
    b ∈ UnitInterval → c ∈ UnitInterval → d ∈ UnitInterval → 0 ≤ gd b c d
  halfLow {b c : ℝ} :
    b ∈ Icc 0 (1/2) → c ∈ UnitInterval → 0 ≤ g 0 b c 0
  halfHigh {b c : ℝ} :
    b ∈ Icc (1/2) 1 → c ∈ UnitInterval → 0 ≤ g 0 b c 0

/-- The directional line argument on the three faces followed by three
integrations in a proves the sign of the compensated polynomial. -/
theorem b43_compensated_nonneg_of_derivative_signs
    {f : Fin 4 → ℝ → ℝ → ℝ → ℝ → ℝ} {g : Fin 3 → ℝ → ℝ → ℝ → ℝ}
    {gd : ℝ → ℝ → ℝ → ℝ} (h : B43DerivativeSigns f g gd)
    {a b c d : ℝ} (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval)
    (hc : c ∈ UnitInterval) (hd : d ∈ UnitInterval) : 0 ≤ f 0 a b c d := by
  have hg (i : Fin 3) {c d : ℝ} (hc : c ∈ UnitInterval) (hd : d ∈ UnitInterval) :
      0 ≤ g i b c d := by
    fin_cases i
    · exact B43_direction_from_halves (fun _ hb _ hc => h.halfLow hb hc)
        (fun _ hb _ hc => h.halfHigh hb hc)
        (fun b hb c hc d hd => ⟨h.stepD b c d, h.directionD hb hc hd⟩) b hb c hc d hd
    · exact h.firstDirection hb hc hd
    · exact h.secondDirection hb hc hd
  have hface (i : Fin 3) : 0 ≤ f i.castSucc 0 b c d := by
    apply nonneg_on_square_from_axes (F := f i.castSucc 0 b) (k := 1/4)
      (by norm_num) (fun _ hc => h.faceD i hb hc) (fun _ hd => h.faceC i hb hd) _ c hc d hd
    intro c d t hc hd
    have hd' : d+t/4 ∈ UnitInterval := by simpa only [div_eq_mul_inv, one_mul, mul_comm] using hd
    refine ⟨g i b (c+t) (d+t/4)/4, div_nonneg (hg i hc hd') (by norm_num), ?_⟩
    simpa only [div_eq_mul_inv, one_mul, mul_comm] using h.direction i b c d t
  exact B43_from_derivatives (fun t => f 0 t b c d) (fun t => f 1 t b c d)
    (fun t => f 2 t b c d) (fun t => f 3 t b c d) (hface 0) (hface 1) (hface 2)
    (fun t _ => h.stepA 0 t b c d) (fun t _ => h.stepA 1 t b c d)
    (fun t _ => h.stepA 2 t b c d) (fun t ht => h.thirdA ht hb hc hd) a ha

/-- Join integer coefficient recovery, rounding, the two axis arguments and
the three integrations of Lemma 6.12. -/
theorem B43_from_packing_and_derivative_signs
    (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℤ)
    (hrange : ∀ i ∈ terms, i 0 < 37 ∧ i 1 < 37 ∧ i 2 < 25 ∧ i 3 < 25)
    (htable : (∑ i ∈ terms, (coeff i).natAbs) < 2^494)
    (hencoded :
      let base := (2:ℤ)^512
      b43IntegerNumerator (base^23125) (base^625) (base^25) base =
        65536 * (packPolynomial b43PackingWeight (b43TablePolynomial terms coeff)).eval base)
    (hdegree : ∀ i ∈ terms, ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1 → 2 ≤ i 2 + i 3)
    (hcount : (terms.filter (fun i => ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1)).card = 37760)
    {f : Fin 4 → ℝ → ℝ → ℝ → ℝ → ℝ} {g : Fin 3 → ℝ → ℝ → ℝ → ℝ}
    {gd : ℝ → ℝ → ℝ → ℝ} (hsigns : B43DerivativeSigns f g gd)
    (hcomp : ∀ a b c d : ℝ, f 0 a b c d =
      (∑ i ∈ terms, (if ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1 then (0:ℝ)
        else (⌊B43RoundingScale * (coeff i : ℝ)⌋ : ℝ)) * monomial4 a b c d i) -
        37760 * (c^2+d^2+c*d))
    {a b c d : ℝ} (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval)
    (hc : c ∈ UnitInterval) (hd : d ∈ UnitInterval) : 0 ≤ B4Numerator 6 false a b c d := by
  have heq := b43_table_of_certified_encoding terms coeff hrange htable hencoded
  refine B43_from_packed_table a b c d ha hb hc hd terms coeff heq hdegree hcount ?_
  rw [← hcomp]
  exact b43_compensated_nonneg_of_derivative_signs hsigns ha hb hc hd

end FivePointEnergy.PaperV4
