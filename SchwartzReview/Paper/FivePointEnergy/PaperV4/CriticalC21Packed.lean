module

public import FivePointEnergy.PaperV4.CriticalC21
public import FivePointEnergy.PaperV4.PackedPolynomial
import FivePointEnergy.PaperV4.PackedPolynomialBounds
import Mathlib.Algebra.MvPolynomial.CommRing
import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

@[expose] public section

namespace FivePointEnergy.PaperV4

noncomputable section

open MvPolynomial

set_option exponentiation.threshold 1024

abbrev C21ZPoly := MvPolynomial (Fin 2) ℤ

/-- Coordinate stride for polynomials of degree at most 80 in each variable. -/
def c21PackingWeight : Fin 2 → ℕ := ![81,1]

def c21Original (n : ℕ) : C21ZPoly := c21Cleared n (X 0) (X 1)
def c21DiagonalSq : C21ZPoly := (X 0-X 1)^2

theorem c21PackedExponent_injOn :
    Set.InjOn (packedExponent c21PackingWeight)
      {e : Fin 2 →₀ ℕ | e 0 < 81 ∧ e 1 < 81} := by
  intro e he f hf h
  have hex (g : Fin 2 →₀ ℕ) :
      packedExponent c21PackingWeight g = 81*g 0+g 1 := by
    unfold packedExponent
    rw [Finsupp.sum_fintype _ _ (by simp)]
    norm_num [Fin.sum_univ_two, c21PackingWeight]
  rw [hex,hex] at h
  change e 0 < 81 ∧ e 1 < 81 at he
  change f 0 < 81 ∧ f 1 < 81 at hf
  have h0 : e 0 = f 0 := by omega
  have h1 : e 1 = f 1 := by omega
  ext i
  fin_cases i
  · exact h0
  · exact h1

private theorem degConstant (i : Fin 2) (n : ℕ) :
    degreeOf i (n : C21ZPoly) ≤ 0 := by
  rw [← map_natCast (C : ℤ →+* C21ZPoly) n, degreeOf_C]

private theorem degVariable (i j : Fin 2) : degreeOf i (X j : C21ZPoly) ≤ 1 := by
  rw [degreeOf_X]
  split <;> omega

private theorem degAdd {i : Fin 2} {f g : C21ZPoly} {a b : ℕ}
    (hf : degreeOf i f ≤ a) (hg : degreeOf i g ≤ b) :
    degreeOf i (f+g) ≤ max a b :=
  (degreeOf_add_le i f g).trans (max_le_max hf hg)

private theorem degSub {i : Fin 2} {f g : C21ZPoly} {a b : ℕ}
    (hf : degreeOf i f ≤ a) (hg : degreeOf i g ≤ b) :
    degreeOf i (f-g) ≤ max a b :=
  (degreeOf_sub_le i f g).trans (max_le_max hf hg)

private theorem degMul {i : Fin 2} {f g : C21ZPoly} {a b : ℕ}
    (hf : degreeOf i f ≤ a) (hg : degreeOf i g ≤ b) :
    degreeOf i (f*g) ≤ a+b :=
  (degreeOf_mul_le i f g).trans (Nat.add_le_add hf hg)

private theorem degPow {i : Fin 2} {f : C21ZPoly} {a : ℕ} (k : ℕ) (hf : degreeOf i f ≤ a) :
    degreeOf i (f^k) ≤ k*a :=
  (degreeOf_pow_le i f k).trans (Nat.mul_le_mul_left k hf)

private theorem originalDegree (i : Fin 2) (n : ℕ) :
    degreeOf i (c21Original n) ≤ 10*n := by
  have hu := degAdd (degConstant i 55) (degVariable i 0)
  have hv := degAdd (degConstant i 55) (degVariable i 1)
  have hw := degAdd (degMul (degConstant i 64) (degAdd hu hv)) (degPow 2 (degSub hu hv))
  have hp := degAdd (degConstant i 4096) (degPow 2 hu)
  have hq := degAdd (degConstant i 4096) (degPow 2 hv)
  have hr := degAdd (degPow 26 (degConstant i 2)) (degPow 2 hw)
  have hs := degAdd (degPow 2 hu) (degPow 2 hv)
  have ha := degMul (degMul (degPow n (degPow 15 (degConstant i 2))) (degPow (2*n) hw))
    (degAdd (degMul (degMul (degConstant i 2) (degAdd (degPow n hp) (degPow n hq)))
      (degPow n hs)) (degMul (degConstant i 4) (degPow n (degMul hp hq))))
  have hb := degMul (degPow n hs)
    (degAdd (degMul (degMul (degMul (degConstant i 4) (degPow n (degConstant i 2)))
      (degPow n hr)) (degPow (2*n) hw)) (degMul (degConstant i 4) (degPow (2*n) hr)))
  have h := degSub ha hb
  change degreeOf i (c21Original n) ≤ _ at h
  exact h.trans (by norm_num; omega)

private theorem originalCoeffBound {n : ℕ} (hn : n = 7 ∨ n = 8) (j : ℕ) :
    ((packPolynomial c21PackingWeight (c21Original n)).coeff j).natAbs < 2^570 := by
  have hX (i : Fin 2) :
      packPolynomial c21PackingWeight (X i) = Polynomial.X ^ c21PackingWeight i := by
    simp [packPolynomial]
  let hVariable (i : Fin 2) := majorized_X.pow (c21PackingWeight i)
  have hu := (majorized_nat 55).add (hVariable 0)
  have hv := (majorized_nat 55).add (hVariable 1)
  have hw := ((majorized_nat 64).mul (hu.add hv)).add ((hu.sub hv).pow 2)
  have hp := (majorized_nat 4096).add (hu.pow 2)
  have hq := (majorized_nat 4096).add (hv.pow 2)
  have hr := ((majorized_nat 2).pow 26).add (hw.pow 2)
  have hs := (hu.pow 2).add (hv.pow 2)
  have ha := (((majorized_nat 2).pow 15).pow n).mul ((hw.pow (2*n)).mul
    ((((majorized_nat 2).mul ((hp.pow n).add (hq.pow n))).mul (hs.pow n)).add
      ((majorized_nat 4).mul ((hp.mul hq).pow n))))
  have hb := (hs.pow n).mul
    (((((majorized_nat 4).mul ((majorized_nat 2).pow n)).mul (hr.pow n)).mul
      (hw.pow (2*n))).add ((majorized_nat 4).mul (hr.pow (2*n))))
  have h := (ha.sub hb).le_eval_one j
  simp only [Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_pow,
    Polynomial.eval_X, one_pow, Polynomial.eval_natCast] at h
  have hsmall : _ < (2:ℕ)^570 := h.trans_lt (by rcases hn with rfl|rfl <;> norm_num)
  simpa only [c21Original, c21Cleared, map_add, map_sub, map_mul, map_pow, map_ofNat,
    hX,Nat.cast_ofNat,mul_assoc] using hsmall

private theorem diagCoeffBound (Q : Polynomial ℤ) (m : ℕ)
    (hq : ∀ j, (Q.coeff j).natAbs ≤ m) (i : ℕ) :
    (((Polynomial.X^81-Polynomial.X)^2*Q).coeff i).natAbs ≤ 4*m := by
  have hshift (k : ℕ) : ((Polynomial.X^k*Q).coeff i).natAbs ≤ m := by
    rw [Polynomial.coeff_X_pow_mul']
    split
    · exact hq _
    · simp
  rw [show (Polynomial.X^81-Polynomial.X)^2*Q =
      Polynomial.X^162*Q - Polynomial.C 2*(Polynomial.X^82*Q) + Polynomial.X^2*Q by
    rw [map_ofNat]
    ring]
  simp only [Polynomial.coeff_add, Polynomial.coeff_sub]
  refine (Int.natAbs_add_le _ _).trans ?_
  refine (Nat.add_le_add_right (Int.natAbs_sub_le _ _) _).trans ?_
  rw [Polynomial.coeff_C_mul, Int.natAbs_mul]
  have h1 := hshift 162
  have h2 := Nat.mul_le_mul_left (2:ℕ) (hshift 82)
  have h3 := hshift 2
  change 2*((Polynomial.X^82*Q).coeff i).natAbs ≤ 2*m at h2
  change ((Polynomial.X^162*Q).coeff i).natAbs +
    2*((Polynomial.X^82*Q).coeff i).natAbs + ((Polynomial.X^2*Q).coeff i).natAbs ≤ 4*m
  omega

private theorem residualSupport {n : ℕ} (hn : n ≤ 8) (Q : C21ZPoly)
    (hQ : ∀ i, degreeOf i Q ≤ 78) :
    (↑(c21Original n-c21DiagonalSq*Q).support : Set (Fin 2 →₀ ℕ)) ⊆
      {e | e 0 < 81 ∧ e 1 < 81} := by
  intro e he
  have hg (i : Fin 2) : degreeOf i (c21DiagonalSq*Q) ≤ 80 :=
    (degMul (degPow 2 (degSub (degVariable i 0) (degVariable i 1))) (hQ i)).trans (by decide)
  have hd (i : Fin 2) := (degSub (originalDegree i n) (hg i)).trans (show max (10*n) 80 ≤ 80 by omega)
  exact ⟨by have h := (monomial_le_degreeOf 0 he).trans (hd 0); omega,
    by have h := (monomial_le_degreeOf 1 he).trans (hd 1); omega⟩

private theorem packedDiagonal :
    packPolynomial c21PackingWeight c21DiagonalSq = (Polynomial.X^81-Polynomial.X)^2 := by
  simp [c21DiagonalSq, packPolynomial, c21PackingWeight]

theorem c21_original_packed_eval (n : ℕ) (base : ℤ) :
    (packPolynomial c21PackingWeight (c21Original n)).eval base =
      c21Cleared n (base^81) base := by
  let f := (Polynomial.evalRingHom base).comp (packPolynomial c21PackingWeight)
  change f (c21Original n) = _
  rw [c21Original,c21Cleared_map]
  simp [f,packPolynomial,c21PackingWeight]

theorem c21_diag_packed_eval (base : ℤ) :
    (packPolynomial c21PackingWeight c21DiagonalSq).eval base = (base^81-base)^2 := by
  simp [packedDiagonal]

/-- The packed integer equality recovers the quotient of the actual numerator
by the square of the difference of its arguments. -/
theorem c21_table_eq_of_packed {n : ℕ} (hn : n=7 ∨ n=8) (Q : C21ZPoly)
    (hDegree : ∀ i, degreeOf i Q ≤ 78)
    (hMass : ∀ i, ((packPolynomial c21PackingWeight Q).coeff i).natAbs < 2^518)
    (hEq : let base := (2:ℤ)^608
      c21Cleared n (base^81) base = (base^81-base)^2*(packPolynomial c21PackingWeight Q).eval base) :
    c21Original n = c21DiagonalSq*Q := by
  apply sub_eq_zero.mp
  refine mvPolynomial_eq_zero_of_packed_eval_eq_zero _ c21PackingWeight (2^608) (by positivity)
    (c21PackedExponent_injOn.mono (residualSupport (by omega) Q hDegree)) ?_ ?_
  · intro i
    rw [map_sub,map_mul,Polynomial.coeff_sub,packedDiagonal]
    refine (Int.natAbs_sub_le _ _).trans_lt ?_
    have h1 := originalCoeffBound hn i
    have h2 := diagCoeffBound (packPolynomial c21PackingWeight Q) (2^518) (fun j => (hMass j).le) i
    exact (Nat.add_le_add h1.le h2).trans_lt (by norm_num)
  · rw [map_sub,map_mul,Polynomial.eval_sub,Polynomial.eval_mul,c21_original_packed_eval,c21_diag_packed_eval]
    exact sub_eq_zero.mpr hEq

end

end FivePointEnergy.PaperV4
