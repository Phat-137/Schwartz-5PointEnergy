module

public import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
public import FivePointEnergy.Tasks.G6.GeometryDual.CubicIntervals
public import FivePointEnergy.Tasks.G6.GeometryDual.PairSquare
public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
import Mathlib.Tactic.NormNum

@[expose] public section
namespace FivePointEnergy.G6.GeometryDual

open FivePointEnergy.TaskStatements.G6 FivePointEnergy.Tasks.G6
open Cubic Sharp

/-- One exact sparse inequality and its nonnegative multiplier. -/
structure SparseWitness (n : ℕ) where
  entries : List (Fin n × ℚ)
  rhs : ℚ
  multiplier : ℚ

def SparseWitness.term {n : ℕ} (w : SparseWitness n) : Term ℚ n :=
  ⟨⟨sparseFast w.entries, w.rhs⟩, w.multiplier⟩

def SparseWitness.Valid {n : ℕ} (z : Fin n → ℝ) (w : SparseWitness n) : Prop :=
  (w.rhs : ℝ) ≤ (w.entries.map fun entry => (entry.2 : ℝ) * z entry.1).sum

def RowsValid {n : ℕ} (z : Fin n → ℝ) (rows : List (SparseWitness n)) : Prop :=
  ∀ row ∈ rows, row.Valid z

theorem rowsValid_nil {n : ℕ} (z : Fin n → ℝ) : RowsValid z [] := by
  simp [RowsValid]

theorem rowsValid_cons {n : ℕ} {z : Fin n → ℝ} {row : SparseWitness n}
    {rows : List (SparseWitness n)} (first : row.Valid z) (rest : RowsValid z rows) :
    RowsValid z (row :: rows) := by
  intro w hw
  rcases List.mem_cons.mp hw with eq | h
  · simpa only [eq] using first
  · exact rest w h

theorem sparseWitness_sound {n : ℕ} (lo hi objective : Fin n → ℚ) (z : Fin n → ℝ)
    (rows : List (SparseWitness n)) (threshold : ℚ)
    (bounds : ∀ i, (lo i : ℝ) ≤ z i ∧ z i ≤ (hi i : ℝ))
    (valid : RowsValid z rows)
    (checked : sparseCheck lo hi objective (rows.map SparseWitness.term) threshold = true) :
    (threshold : ℝ) < dot (fun i => (objective i : ℝ)) z := by
  apply check_sound lo hi objective z (rows.map SparseWitness.term) threshold bounds ?_ ?_
  · intro t ht
    obtain ⟨w, hw, rfl⟩ := List.mem_map.mp ht
    change (w.rhs : ℝ) ≤ dot (fun i => (sparseFast w.entries i : ℝ)) z
    rw [dot_sparseFast]
    exact valid w hw
  · simpa only [← sparseCheck_eq_check] using checked

namespace SharpIntervals

open CubicIntervals (Slot slots)

noncomputable def value (x : Configuration) : Slot → ℝ
  | .energy i j => sharpEnergy (chordBase x i j)
  | s => s.value x

def bounds (b : Block) : Slot → ℚ × ℚ
  | .energy _ _ => (0, 1062976)
  | s => s.bounds b

noncomputable def values (x : Configuration) (i : Fin 50) : ℝ := value x (slots i)

def check (b : Block) (lo hi : Fin 50 → ℚ) : Bool :=
  (List.ofFn fun i =>
    let interval := bounds b (slots i)
    decide (lo i ≤ interval.1) && decide (interval.2 ≤ hi i)).all id

private theorem bounds_mem {b : Block} {x : Configuration} (hx : Contains b x)
    (s : Slot) : ((bounds b s).1 : ℝ) ≤ value x s ∧ value x s ≤ ((bounds b s).2 : ℝ) := by
  cases s with
  | chord i j => exact base_mem hx i j
  | energy i j =>
    have h := sharp_mem x i j
    norm_num [bounds, value, sharpEnergy] at h ⊢
    exact h
  | coord i k => exact coord_mem hx i k
  | product i j k => exact product_mem hx i j k

theorem check_sound {b : Block} {lo hi : Fin 50 → ℚ} {x : Configuration}
    (hx : Contains b x) (hc : check b lo hi = true) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) := by
  let test := fun j => decide (lo j ≤ (bounds b (slots j)).1) &&
    decide ((bounds b (slots j)).2 ≤ hi j)
  have hmem : test i ∈ List.ofFn test := List.mem_ofFn.mpr ⟨i, rfl⟩
  have htest : test i = true := List.all_eq_true.mp hc _ hmem
  obtain ⟨hlo, hhi⟩ := Bool.and_eq_true_iff.mp htest
  exact ⟨(Rat.cast_le.mpr (of_decide_eq_true hlo)).trans (bounds_mem hx (slots i)).1,
    (bounds_mem hx (slots i)).2.trans (Rat.cast_le.mpr (of_decide_eq_true hhi))⟩

end SharpIntervals

/-- Check one semantic inequality per entry, in the same order as the stored rows. -/
macro "check_sparse_rows " "[" proofs:tactic,* "]" : tactic => do
  let mut result ← `(tactic| exact rowsValid_nil _)
  for proof in proofs.getElems.reverse do
    result ← `(tactic| (
      apply rowsValid_cons
      · $proof:tactic
      · $result:tactic))
  return result

/-- Normalize the exact stored coefficients against the supplied geometric inequality. -/
syntax "check_sparse_row " "(" term ")" " unfolding " "[" Lean.Parser.Tactic.simpArg,* "]" : tactic

macro_rules
  | `(tactic| check_sparse_row ($bound) unfolding [$defs,*]) =>
    `(tactic| (
      have relation := $bound
      simp only [SparseWitness.Valid, List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
      norm_num [$defs,*] at relation ⊢
      all_goals linarith only [relation]))

end FivePointEnergy.G6.GeometryDual
