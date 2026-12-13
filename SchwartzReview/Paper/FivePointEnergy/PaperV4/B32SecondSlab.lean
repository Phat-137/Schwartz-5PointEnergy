module

public import FivePointEnergy.PaperV4.B32PrefixCertificate
import Mathlib.Tactic.FinCases

@[expose] public section

namespace FivePointEnergy.PaperV4

/-- Terms with zero a-exponent in the negative-negative second e derivative.
The remaining coordinates have degrees at most 4, 6, 4, and 2. -/
structure B32SlabTerm where
  b : Fin 5
  c : Fin 7
  d : Fin 5
  e : Fin 3
  coefficient : ℤ

def B32SlabTerm.asTerm (row : B32SlabTerm) : B32Term :=
  (![0, row.b.castLE (by decide), row.c.castLE (by decide), row.d.castLE (by decide),
    row.e.castLE (by decide)], row.coefficient)

def B32SlabTerm.prefix (b c d e : Nat) : List B32SlabTerm → ℤ
  | [] => 0
  | row :: rows =>
    (if row.b.val ≤ b ∧ row.c.val ≤ c ∧ row.d.val ≤ d ∧ row.e.val ≤ e
      then row.coefficient else 0) + B32SlabTerm.prefix b c d e rows

def B32SlabTerm.check (rows : List B32SlabTerm) : Bool :=
  (List.range 5).all fun b => (List.range 7).all fun c => (List.range 5).all fun d =>
    (List.range 3).all fun e => decide (0 ≤ B32SlabTerm.prefix b c d e rows)

private theorem B32SlabTerm.inPrefix (row : B32SlabTerm) (cut : B32Exponent) :
    (∀ i, row.asTerm.1 i ≤ cut i) ↔
      row.b.val ≤ min (cut 1).val 4 ∧ row.c.val ≤ min (cut 2).val 6 ∧
      row.d.val ≤ min (cut 3).val 4 ∧ row.e.val ≤ min (cut 4).val 2 := by
  constructor
  · intro h
    have hb := h 1
    have hc := h 2
    have hd := h 3
    have he := h 4
    change row.b.val ≤ (cut 1).val at hb
    change row.c.val ≤ (cut 2).val at hc
    change row.d.val ≤ (cut 3).val at hd
    change row.e.val ≤ (cut 4).val at he
    exact ⟨by omega, by omega, by omega, by omega⟩
  · intro h i
    fin_cases i <;> simp [B32SlabTerm.asTerm, Fin.le_iff_val_le_val] <;> omega

private theorem B32SlabTerm.prefix_eq (rows : List B32SlabTerm) (cut : B32Exponent) :
    sparsePrefix (rows.map B32SlabTerm.asTerm) cut =
      B32SlabTerm.prefix (min (cut 1).val 4) (min (cut 2).val 6)
        (min (cut 3).val 4) (min (cut 4).val 2) rows := by
  induction rows with
  | nil => rfl
  | cons row rows ih =>
    by_cases h : ∀ i, row.asTerm.1 i ≤ cut i
    · have hr := (row.inPrefix cut).mp h
      simp only [asTerm] at h
      simp only [List.map_cons, asTerm, sparsePrefix, ite_eq_left h, ih,
        B32SlabTerm.prefix, ite_eq_left hr]
    · have hr := mt (row.inPrefix cut).mpr h
      simp only [asTerm] at h
      simp only [List.map_cons, asTerm, sparsePrefix, ite_eq_right h, ih,
        B32SlabTerm.prefix, ite_eq_right hr]

theorem B32SlabTerm.prefix_nonneg (rows : List B32SlabTerm)
    (h : B32SlabTerm.check rows = true) (cut : B32Exponent) :
    0 ≤ sparsePrefix (rows.map B32SlabTerm.asTerm) cut := by
  rw [B32SlabTerm.prefix_eq]
  have hb := List.all_eq_true.mp h (min (cut 1).val 4) (by simp)
  have hc := List.all_eq_true.mp hb (min (cut 2).val 6) (by simp)
  have hd := List.all_eq_true.mp hc (min (cut 3).val 4) (by simp)
  exact of_decide_eq_true
    (List.all_eq_true.mp hd (min (cut 4).val 2) (by simp))

end FivePointEnergy.PaperV4
