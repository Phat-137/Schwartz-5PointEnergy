module

public import FivePointEnergy.Tasks.G6.GeometryDual.Dual

@[expose] public section
namespace FivePointEnergy.G6.GeometryDual

open scoped BigOperators

/-- Accumulate only the entries belonging to the requested column. -/
def sparseFast {n : ℕ} (entries : List (Fin n × ℚ)) (i : Fin n) : ℚ :=
  entries.foldr (fun entry total => if i = entry.1 then entry.2 + total else total) 0

theorem sparseFast_eq_sparse {n : ℕ} (entries : List (Fin n × ℚ)) (i : Fin n) :
    sparseFast entries i = sparse entries i := by
  induction entries with
  | nil => rfl
  | cons entry rest ih =>
    simp only [sparseFast, sparse, List.foldr_cons] at ih ⊢
    rw [ih]
    by_cases h : i = entry.1 <;> simp [h]

theorem dot_sparseFast {n : ℕ} (entries : List (Fin n × ℚ)) (z : Fin n → ℝ) :
    dot (fun i => (sparseFast entries i : ℝ)) z =
      (entries.map fun entry => (entry.2 : ℝ) * z entry.1).sum := by
  simpa only [sparseFast_eq_sparse] using dot_sparse entries z

/-- Omit the multiplication and subtraction when a sparse row has no entry in the column. -/
def sparseResidual {n : ℕ} (objective : Fin n → ℚ) (terms : List (Term ℚ n)) : Fin n → ℚ :=
  terms.foldl (fun current t i =>
    let weight := t.row.weights i
    if weight = 0 then current i else current i - t.multiplier * weight) objective

theorem sparseResidual_eq_residual {n : ℕ} (objective : Fin n → ℚ) (terms : List (Term ℚ n)) :
    sparseResidual objective terms = residual objective terms := by
  induction terms generalizing objective with
  | nil => rfl
  | cons t ts ih =>
    change sparseResidual _ ts = residual _ ts
    rw [ih]
    congr
    funext i
    by_cases hi : t.row.weights i = 0 <;> simp [hi]

/-- The dual arithmetic check with sparse row evaluation. -/
def sparseCheck {n : ℕ} (lo hi objective : Fin n → ℚ) (terms : List (Term ℚ n))
    (threshold : ℚ) : Bool :=
  let r := sparseResidual objective terms
  let bound := (terms.map fun t => t.multiplier * t.row.rhs).sum +
    ∑ i, min (r i * lo i) (r i * hi i)
  (List.ofFn fun i => decide (lo i ≤ hi i)).all id &&
    (terms.all (fun t => decide (0 ≤ t.multiplier)) && decide (threshold < bound))

theorem sparseCheck_eq_check {n : ℕ} (lo hi objective : Fin n → ℚ) (terms : List (Term ℚ n))
    (threshold : ℚ) : sparseCheck lo hi objective terms threshold = check lo hi objective terms threshold := by
  simp only [sparseCheck, check, lowerBound, sparseResidual_eq_residual]
  rfl

end FivePointEnergy.G6.GeometryDual
