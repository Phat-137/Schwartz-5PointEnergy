module

public import FivePointEnergy.PaperV4.B43Pairing
public import FivePointEnergy.PaperV4.B43Assembly
import Mathlib.Tactic

@[expose] public section

namespace FivePointEnergy.PaperV4

open Set
open Tasks.G3.PaperCube (UnitInterval)

def B43Term.derivative (i j k : ℕ) (row : B43Term) : B43Term :=
  let e := row.exponent
  ⟨⟨e.a-i,e.b,e.c-j,e.d-k⟩,
    row.coefficient * (e.a.descFactorial i : ℤ) * (e.c.descFactorial j : ℤ) *
      (e.d.descFactorial k : ℤ)⟩

noncomputable def b43SparseDerivative (rows : List B43Term) (i j k : ℕ) (a b c d : ℝ) : ℝ :=
  (rows.map fun row => (row.coefficient : ℝ) * monomialDerivative row.exponent.a i a *
    b^row.exponent.b * monomialDerivative row.exponent.c j c *
    monomialDerivative row.exponent.d k d).sum

theorem evaluate_derivative (rows : List B43Term) (i j k : ℕ) (a b c d : ℝ) :
    b43Evaluate (rows.map (B43Term.derivative i j k)) a b c d =
      b43SparseDerivative rows i j k a b c d := by
  unfold b43Evaluate b43SparseDerivative
  rw [List.map_map]
  congr 1
  apply List.map_congr_left
  intro row _
  simp only [Function.comp_apply, B43Term.derivative, monomial4, monomialDerivative,
    B43Exponent.coordinates_zero, B43Exponent.coordinates_one, B43Exponent.coordinates_two,
    B43Exponent.coordinates_three, Int.cast_mul, Int.cast_natCast]
  ring

/-- Restrict one variable to zero in an integer coefficient table. -/
def b43Face (axis : Fin 4) (rows : List B43Term) : List B43Term :=
  rows.filter fun row => row.exponent.coordinates axis = 0

theorem evaluate_faceA (rows : List B43Term) (b c d : ℝ) :
    b43Evaluate (b43Face 0 rows) 0 b c d = b43Evaluate rows 0 b c d := by
  induction rows with
  | nil => rfl
  | cons row rows ih =>
    by_cases h : row.exponent.a = 0
    · simp [b43Face, b43Evaluate, h] at ih ⊢
      rw [ih]
    · have hz : (0 : ℝ) ^ row.exponent.a = 0 := zero_pow h
      simp [b43Face, b43Evaluate, monomial4, h, hz] at ih ⊢
      exact ih

theorem evaluate_faceC (rows : List B43Term) (a b d : ℝ) :
    b43Evaluate (b43Face 2 rows) a b 0 d = b43Evaluate rows a b 0 d := by
  induction rows with
  | nil => rfl
  | cons row rows ih =>
    by_cases h : row.exponent.c = 0
    · simp [b43Face, b43Evaluate, h] at ih ⊢
      rw [ih]
    · have hz : (0 : ℝ) ^ row.exponent.c = 0 := zero_pow h
      simp [b43Face, b43Evaluate, monomial4, h, hz] at ih ⊢
      exact ih

theorem evaluate_faceD (rows : List B43Term) (a b c : ℝ) :
    b43Evaluate (b43Face 3 rows) a b c 0 = b43Evaluate rows a b c 0 := by
  induction rows with
  | nil => rfl
  | cons row rows ih =>
    by_cases h : row.exponent.d = 0
    · simp [b43Face, b43Evaluate, h] at ih ⊢
      rw [ih]
    · have hz : (0 : ℝ) ^ row.exponent.d = 0 := zero_pow h
      simp [b43Face, b43Evaluate, monomial4, h, hz] at ih ⊢
      exact ih

def b43Scale (z : ℤ) (rows : List B43Term) : List B43Term :=
  rows.map fun row => {row with coefficient := z * row.coefficient}

theorem evaluate_scale (z : ℤ) (rows : List B43Term) (a b c d : ℝ) :
    b43Evaluate (b43Scale z rows) a b c d = z * b43Evaluate rows a b c d := by
  induction rows with
  | nil => simp [b43Scale, b43Evaluate]
  | cons row rows ih =>
    simp only [b43Scale, List.map_cons, b43Evaluate, List.sum_cons, Int.cast_mul] at ih ⊢
    rw [ih]
    ring

/-- A sparse direction derivative at a = 0. -/
def b43DirectionRows (rows : List B43Term) (i : ℕ) : List B43Term :=
  b43Scale 4 (b43Face 0 (rows.map (B43Term.derivative i 1 0))) ++
    b43Face 0 (rows.map (B43Term.derivative i 0 1))

theorem evaluate_direction (rows : List B43Term) (i : ℕ) (b c d : ℝ) :
    b43Evaluate (b43DirectionRows rows i) 0 b c d =
      4*b43SparseDerivative rows i 1 0 0 b c d + b43SparseDerivative rows i 0 1 0 b c d := by
  simp only [b43DirectionRows, evaluate_append, evaluate_scale, Int.cast_ofNat, evaluate_faceA,
    evaluate_derivative]

/-- The d derivative of the zeroth sparse direction derivative. -/
def b43DirectionDRows (rows : List B43Term) : List B43Term :=
  b43Scale 4 (b43Face 0 (rows.map (B43Term.derivative 0 1 1))) ++
    b43Face 0 (rows.map (B43Term.derivative 0 0 2))

theorem evaluate_directionD (rows : List B43Term) (b c d : ℝ) :
    b43Evaluate (b43DirectionDRows rows) 0 b c d =
      4*b43SparseDerivative rows 0 1 1 0 b c d + b43SparseDerivative rows 0 0 2 0 b c d := by
  simp only [b43DirectionDRows, evaluate_append, evaluate_scale, Int.cast_ofNat, evaluate_faceA,
    evaluate_derivative]

end FivePointEnergy.PaperV4
