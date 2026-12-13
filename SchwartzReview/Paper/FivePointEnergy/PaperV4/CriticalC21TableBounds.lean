module

public import FivePointEnergy.PaperV4.CriticalWPD
public import Mathlib.Algebra.MvPolynomial.Degrees
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Data.Fin.VecNotation
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

/-! The integer coefficient table for Lemma C21 as a bivariate polynomial. -/

@[expose] public section
noncomputable section

namespace FivePointEnergy.PaperV4

open CriticalWPD
open MvPolynomial (degreeOf)

def c21RowPolynomial (row : Row) : MvPolynomial (Fin 2) ℤ :=
  evalCoeffs MvPolynomial.C (MvPolynomial.X 1) row.coeffs

/-- Interpret the table in increasing powers of both variables. -/
def c21TablePolynomial (rows : Poly) : MvPolynomial (Fin 2) ℤ :=
  evalCoeffs c21RowPolynomial (MvPolynomial.X 0) rows

def c21TableDegreeCheck (rows : Poly) : Bool :=
  decide (rows.length ≤ 79) && rows.all (fun row => decide (row.coeffs.length ≤ 79))

def c21TableMass (rows : Poly) : ℕ :=
  (rows.map fun row => (row.coeffs.map Int.natAbs).sum).sum

/-- Polynomial evaluation agrees with both layers of integer-coefficient Horner evaluation. -/
theorem c21Table_eval₂Hom {R : Type*} [CommRing R] (f : ℤ →+* R)
    (point : Fin 2 → R) (rows : Poly) :
    MvPolynomial.eval₂Hom f point (c21TablePolynomial rows) =
      evalCoeffs (fun row : Row => evalCoeffs f (point 1) row.coeffs) (point 0) rows := by
  have rowEval_eq (r : Row) :
      MvPolynomial.eval₂Hom f point (c21RowPolynomial r) = evalCoeffs f (point 1) r.coeffs := by
    unfold c21RowPolynomial
    induction r.coeffs with
    | nil => simp [evalCoeffs]
    | cons c cs ih =>
        simp only [evalCoeffs, map_add, map_mul, MvPolynomial.eval₂Hom_C,
          MvPolynomial.eval₂Hom_X', ih]
  unfold c21TablePolynomial
  change MvPolynomial.eval₂Hom f point (evalCoeffs c21RowPolynomial _ (rows : List Row)) = _
  induction (rows : List Row) with
  | nil => simp [evalCoeffs]
  | cons r rs ih =>
      simp only [evalCoeffs, map_add, map_mul, MvPolynomial.eval₂Hom_X', rowEval_eq, ih]

theorem c21Table_eval_real (rows : Poly) (x y : ℝ) :
    MvPolynomial.eval₂Hom (Int.castRingHom ℝ) ![x, y] (c21TablePolynomial rows) =
      CriticalWPD.eval rows x y := by
  rw [c21Table_eval₂Hom]
  rfl

theorem c21Table_eval_int (rows : Poly) (x y : ℤ) :
    MvPolynomial.eval₂Hom (RingHom.id ℤ) ![x, y] (c21TablePolynomial rows) =
      evalCoeffs (fun row : Row => evalCoeffs id y row.coeffs) x rows := by
  simpa using c21Table_eval₂Hom (RingHom.id ℤ) ![x, y] rows

private theorem degree_evalCoeffs_le {A : Type*} (axis : Fin 2)
    (f : A → MvPolynomial (Fin 2) ℤ) (x : MvPolynomial (Fin 2) ℤ) (terms : List A)
    (d : ℕ) (h : ∀ a ∈ terms, degreeOf axis (f a) ≤ d) :
    degreeOf axis (evalCoeffs f x terms) ≤ d + (terms.length - 1) * degreeOf axis x := by
  induction terms with
  | nil => simp [evalCoeffs, MvPolynomial.degreeOf_zero]
  | cons a as ih =>
      have ha := h a (by simp)
      cases as with
      | nil => simpa [evalCoeffs] using ha
      | cons b bs =>
          have ht := ih (fun v hv => h v (List.mem_cons_of_mem _ hv))
          simp only [List.length_cons, Nat.add_sub_cancel] at ht
          rw [evalCoeffs]
          refine (MvPolynomial.degreeOf_add_le _ _ _).trans (max_le ?_ ?_)
          · exact ha.trans (Nat.le_add_right _ _)
          · refine (MvPolynomial.degreeOf_mul_le _ _ _).trans ?_
            have hm := Nat.add_le_add_left ht (degreeOf axis x)
            simpa [List.length_cons, Nat.add_sub_cancel, Nat.add_mul,
              Nat.add_assoc, Nat.add_left_comm, Nat.add_comm] using hm

private theorem c21Row_degree_le (axis : Fin 2) (r : Row) :
    degreeOf axis (c21RowPolynomial r) ≤
      (r.coeffs.length - 1) * degreeOf axis (MvPolynomial.X 1 : MvPolynomial (Fin 2) ℤ) := by
  simpa [c21RowPolynomial] using degree_evalCoeffs_le axis MvPolynomial.C
    (MvPolynomial.X 1) r.coeffs 0 (fun a _ => by
      rw [MvPolynomial.degreeOf_C])

/-- Every term of the checked table has each exponent at most 78. -/
theorem c21Table_degree_le (rows : Poly) (h : c21TableDegreeCheck rows = true)
    (axis : Fin 2) : degreeOf axis (c21TablePolynomial rows) ≤ 78 := by
  simp only [c21TableDegreeCheck, Bool.and_eq_true, decide_eq_true_eq] at h
  have hr₀ (r : Row) : degreeOf 0 (c21RowPolynomial r) ≤ 0 := by
    simpa [MvPolynomial.degreeOf_X] using c21Row_degree_le 0 r
  have hr₁ (r : Row) (hr : List.Mem r rows) : degreeOf 1 (c21RowPolynomial r) ≤ 78 := by
    have hd := c21Row_degree_le 1 r
    simp only [MvPolynomial.degreeOf_X_self, mul_one] at hd
    have hl : r.coeffs.length ≤ 79 := of_decide_eq_true (List.all_eq_true.mp h.2 r hr)
    omega
  fin_cases axis
  · have hd := degree_evalCoeffs_le 0 c21RowPolynomial (MvPolynomial.X 0) rows 0
      (fun r _ => hr₀ r)
    simp only [MvPolynomial.degreeOf_X_self, mul_one, zero_add] at hd
    exact (show degreeOf 0 (c21TablePolynomial rows) ≤ rows.length - 1 from hd).trans (by
      have hs := h.1
      omega)
  · simpa [c21TablePolynomial, MvPolynomial.degreeOf_X] using
      degree_evalCoeffs_le 1 c21RowPolynomial (MvPolynomial.X 0) rows 78 hr₁

end FivePointEnergy.PaperV4
