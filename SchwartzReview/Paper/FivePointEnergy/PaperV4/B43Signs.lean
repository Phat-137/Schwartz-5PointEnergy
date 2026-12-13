module

public import FivePointEnergy.PaperV4.PolynomialRounding
public import FivePointEnergy.PaperV4.SymmetrizationNumerators
import Mathlib.Tactic.Ring

@[expose] public section
noncomputable section

namespace FivePointEnergy.PaperV4

open scoped BigOperators

def monomial4 (a b c d : ℝ) (i : Fin 4 → ℕ) : ℝ :=
  a ^ (i 0) * b ^ (i 1) * c ^ (i 2) * d ^ (i 3)

private theorem monomial4_le_quadratic {a b c d : ℝ}
    (ha : a ∈ Set.Icc (0:ℝ) 1) (hb : b ∈ Set.Icc (0:ℝ) 1)
    (hc : c ∈ Set.Icc (0:ℝ) 1) (hd : d ∈ Set.Icc (0:ℝ) 1)
    (i : Fin 4 → ℕ) (hi : 2 ≤ i 2 + i 3) :
    monomial4 a b c d i ≤ c^2 ∨ monomial4 a b c d i ≤ d^2 ∨ monomial4 a b c d i ≤ c*d := by
  have ha' : a ^ i 0 ≤ 1 := pow_le_one₀ ha.1 ha.2
  have hb' : b ^ i 1 ≤ 1 := pow_le_one₀ hb.1 hb.2
  have hc' : c ^ i 2 ≤ 1 := pow_le_one₀ hc.1 hc.2
  have hd' : d ^ i 3 ≤ 1 := pow_le_one₀ hd.1 hd.2
  have hp {n m : ℕ} {x : ℝ} (hx : x ∈ Set.Icc (0:ℝ) 1) (h : n ≤ m) :
      x^m ≤ x^n := by
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le h
    rw [pow_add]
    exact mul_le_of_le_one_right (pow_nonneg hx.1 _) (pow_le_one₀ hx.1 hx.2)
  have hb₀ := pow_nonneg hb.1 (i 1)
  have hc₀ := pow_nonneg hc.1 (i 2)
  have hd₀ := pow_nonneg hd.1 (i 3)
  have h₁ : monomial4 a b c d i ≤ c ^ (i 2) * d ^ (i 3) := by
    unfold monomial4
    calc
      _ ≤ 1 * 1 * c ^ (i 2) * d ^ (i 3) := by gcongr
      _ = _ := by simp
  by_cases h₂ : 2 ≤ i 2
  · left
    exact h₁.trans ((mul_le_of_le_one_right (pow_nonneg hc.1 _) hd').trans (hp hc h₂))
  by_cases h₃ : 2 ≤ i 3
  · right; left
    exact h₁.trans ((mul_le_of_le_one_left (pow_nonneg hd.1 _) hc').trans (hp hd h₃))
  · right; right
    have hc₁ : c ^ (i 2) ≤ c := by simpa only [pow_one] using hp hc (show 1 ≤ i 2 by omega)
    have hd₁ : d ^ (i 3) ≤ d := by simpa only [pow_one] using hp hd (show 1 ≤ i 3 by omega)
    exact h₁.trans (mul_le_mul hc₁ hd₁ (pow_nonneg hd.1 _) hc.1)

/-- Rounding and deleting the unit terms gives the compensated B43 polynomial.
The positive normalization of the numerator and the exact table checks are inputs. -/
theorem B43_numerator_from_compensation (a b c d : ℝ)
    (ha : a ∈ Set.Icc (0:ℝ) 1) (hb : b ∈ Set.Icc (0:ℝ) 1)
    (hc : c ∈ Set.Icc (0:ℝ) 1) (hd : d ∈ Set.Icc (0:ℝ) 1)
    (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℝ)
    (scale normalization : ℝ) (hscale : 0 < scale) (hn : 0 < normalization)
    (hidentity : normalization * B4Numerator 6 false a b c d =
      ∑ i ∈ terms, coeff i * monomial4 a b c d i)
    (hdegree : ∀ i ∈ terms, ⌊scale * coeff i⌋ = -1 → 2 ≤ i 2 + i 3)
    (hcount : (terms.filter (fun i => ⌊scale * coeff i⌋ = -1)).card = 37760)
    (hcomp : 0 ≤
      (∑ i ∈ terms, (if ⌊scale * coeff i⌋ = -1 then (0:ℝ) else (⌊scale * coeff i⌋ : ℝ))
        * monomial4 a b c d i) - 37760 * (c^2+d^2+c*d)) :
    0 ≤ B4Numerator 6 false a b c d := by
  classical
  let removed := terms.filter (fun i => ⌊scale * coeff i⌋ = -1)
  let remainder := ∑ i ∈ terms,
    (if ⌊scale * coeff i⌋ = -1 then (0:ℝ) else (⌊scale * coeff i⌋ : ℝ)) * monomial4 a b c d i
  have hsplit :
      (∑ i ∈ terms, (⌊scale * coeff i⌋ : ℝ) * monomial4 a b c d i) =
        remainder - ∑ i ∈ removed, monomial4 a b c d i := by
    dsimp only [remainder, removed]
    rw [Finset.sum_filter, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    split_ifs with hi <;> simp [hi]
  apply nonneg_of_mul_nonneg_left _ hn
  rw [mul_comm, hidentity]
  refine B43_of_rounded_polynomial terms removed coeff (monomial4 a b c d)
    remainder c d hscale (fun i _ => ?_) hc.1 hd.1 (fun i hi => ?_) hsplit ?_
  · unfold monomial4
    have ha' := ha.1
    have hb' := hb.1
    have hc' := hc.1
    have hd' := hd.1
    positivity
  · obtain ⟨hit,hist⟩ := Finset.mem_filter.mp hi
    exact monomial4_le_quadratic ha hb hc hd i (hdegree i hit hist)
  · rw [show removed.card = 37760 from hcount]
    exact hcomp

/-- The scaling in Lemma 6.12 when the cleared integer numerator is primitive. -/
def B43RoundingScale : ℝ :=
  10^10 / 649355722242084913386635678849871208107070434207731033498264363924250849107739908938482951020418909735160129781760000000000000000

/-- The inverse scale of the primitive integer numerator in the affine chart. -/
def B43NumeratorNormalization : ℝ := 512^48 / (16^6 * 65536)

open FivePointEnergy.Tasks.G3.PaperCube

/-- The three factors in the cleared numerator, using integer affine coordinates. -/
def b43IntegerFactors {R : Type*} [CommRing R] (a b c d : R) : R × R × R :=
  let x := 416 + 82*b
  let y := 348 + 117*a
  let s := -59*c
  let h := 16*d
  let scale : R := 512^2
  let E := x^2+y^2
  let L := x^2+(h-s+y)^2
  let R' := x^2+(h-s-y)^2
  ((scale+x^2+h^2)*(scale+(s-y)^2)*E*R',
    (scale+x^2+h^2)*(scale+(s+y)^2)*E*L,
    (scale+x^2)*(scale+y^2)*L*R')

def b43IntegerNumerator {R : Type*} [CommRing R] (a b c d : R) : R :=
  let (p,q,r) := b43IntegerFactors a b c d
  p^6 + q^6 - 2*r^6

private theorem b43_chordNumerator_factored (i p m E P M : ℝ) :
    chordNumerator 6 i p m E P M = (p*E*M)^6+(m*E*P)^6-2*(i*P*M)^6 := by
  simp only [chordNumerator, mul_pow]
  ring

private theorem b43_factor_rescale (p q r : ℝ) :
    B43NumeratorNormalization *
      (((16/512^8)*p)^6 + ((16/512^8)*q)^6 - 2*((16/512^8)*r)^6) =
        (p^6+q^6-2*r^6)/65536 := by
  simp only [mul_pow, B43NumeratorNormalization]
  ring

/-- Clearing the chart denominators gives the exact normalization used by the
coefficient checker. No expansion of the sixth powers is needed. -/
theorem b43_factored_normalization (a b c d : ℝ) :
    B43NumeratorNormalization * B4Numerator 6 false a b c d =
      b43IntegerNumerator a b c d / 65536 := by
  let x := (416 + 82*b)/512
  let y := (348 + 117*a)/512
  let h := 16*d/512
  let s := -(59*c/512)
  let i := (1+x^2)*(1+y^2)
  let p := (1+x^2+h^2)*(1+(s-y)^2)
  let q := (1+x^2+h^2)*(1+(s+y)^2)
  let e := 4*(x^2+y^2)
  let l := 4*(x^2+(h-(s-y))^2)
  let r := 4*(x^2+(h-(s+y))^2)
  have hnum : B4Numerator 6 false a b c d = chordNumerator 6 i p q e l r := by
    rfl
  let u := (b43IntegerFactors a b c d).1
  let v := (b43IntegerFactors a b c d).2.1
  let w := (b43IntegerFactors a b c d).2.2
  have hp : p*e*r = (16/512^8)*u := by
    dsimp [p,e,r,u,x,y,h,s,b43IntegerFactors]
    ring
  have hq : q*e*l = (16/512^8)*v := by
    dsimp [q,e,l,v,x,y,h,s,b43IntegerFactors]
    ring
  have hi : i*l*r = (16/512^8)*w := by
    dsimp [i,l,r,w,x,y,h,s,b43IntegerFactors]
    ring
  rw [hnum, b43_chordNumerator_factored, hp, hq, hi]
  exact b43_factor_rescale u v w

/-- The B43 conclusion with the table obligations expressed in the exact
normalization of the independently reconstructed integer coefficients. -/
theorem B43_from_exact_table (a b c d : ℝ)
    (ha : a ∈ Set.Icc (0:ℝ) 1) (hb : b ∈ Set.Icc (0:ℝ) 1)
    (hc : c ∈ Set.Icc (0:ℝ) 1) (hd : d ∈ Set.Icc (0:ℝ) 1)
    (terms : Finset (Fin 4 → ℕ)) (coeff : (Fin 4 → ℕ) → ℤ)
    (hidentity : B43NumeratorNormalization * B4Numerator 6 false a b c d =
      ∑ i ∈ terms, (coeff i : ℝ) * monomial4 a b c d i)
    (hdegree : ∀ i ∈ terms, ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1 → 2 ≤ i 2 + i 3)
    (hcount : (terms.filter (fun i => ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1)).card = 37760)
    (hcomp : 0 ≤
      (∑ i ∈ terms, (if ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1 then (0:ℝ)
        else (⌊B43RoundingScale * (coeff i : ℝ)⌋ : ℝ)) * monomial4 a b c d i) -
        37760 * (c^2+d^2+c*d)) :
    0 ≤ B4Numerator 6 false a b c d :=
  B43_numerator_from_compensation a b c d ha hb hc hd terms (fun i => (coeff i : ℝ))
    B43RoundingScale B43NumeratorNormalization (by unfold B43RoundingScale; positivity)
    (by unfold B43NumeratorNormalization; positivity) hidentity hdegree hcount hcomp

end FivePointEnergy.PaperV4
