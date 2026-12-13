module

public import FivePointEnergy.Tasks.G6.GeometryDual.CompactCertificate

@[expose] public section
namespace FivePointEnergy.G6.GeometryDual

open scoped BigOperators

def subtractEntry {n : Nat} (m : ℚ) (v : Vector ℚ n)
    (entry : Fin n × ℚ) : Vector ℚ n :=
  if entry.2 = 0 then v else v.set entry.1 (v[entry.1.val] - m * entry.2)

private theorem subtractRow_get {n : Nat} (m : ℚ) (v : Vector ℚ n)
    (es : List (Fin n × ℚ)) (i : Fin n) :
    (es.foldl (subtractEntry m) v)[i.val] = v[i.val] - m * sparseFast es i := by
  induction es generalizing v with
  | nil => simp [sparseFast]
  | cons e es ih =>
    rw [List.foldl_cons, ih]
    rcases e with ⟨j, a⟩
    by_cases h : i = j
    · subst j
      by_cases ha : a = 0
      · simp [subtractEntry, sparseFast, ha]
      · simp [subtractEntry, sparseFast, ha]
        ring
    · have hij : j.val ≠ i.val := fun eq => h (Fin.ext eq.symm)
      by_cases ha : a = 0 <;> simp [subtractEntry, sparseFast, ha, h, hij]

def accumulate {n : Nat} (objective : Fin n → ℚ) (rows : List (SparseWitness n)) :
    Vector ℚ n :=
  rows.foldl (fun v w => w.entries.foldl (subtractEntry w.multiplier) v) (Vector.ofFn objective)

private theorem accumulate_get {n : Nat} (objective : Fin n → ℚ) (rows : List (SparseWitness n))
    (i : Fin n) :
    (accumulate objective rows)[i.val] = residual objective (rows.map SparseWitness.term) i := by
  have aux (v : Vector ℚ n) (rs : List (SparseWitness n)) :
      (rs.foldl (fun v w => w.entries.foldl (subtractEntry w.multiplier) v) v)[i.val] =
      residual (fun j => v[j.val]) (rs.map SparseWitness.term) i := by
    induction rs generalizing v with
    | nil => rfl
    | cons first rest ih =>
      simp only [List.foldl_cons, List.map_cons, residual]
      rw [ih]
      congr 2
      funext j
      exact subtractRow_get first.multiplier v first.entries j
  simpa [accumulate] using aux (Vector.ofFn objective) rows

/-- Accumulate the residual in one pass over the stored nonzero coefficients. -/
def sparseAccumulateCheck {n : Nat} (lo hi objective : Fin n → ℚ)
    (rows : List (SparseWitness n)) (threshold : ℚ) : Bool :=
  let r := accumulate objective rows
  let bound := (rows.map fun w => w.multiplier * w.rhs).sum +
    ∑ i : Fin n, min (r[i.val] * lo i) (r[i.val] * hi i)
  (List.ofFn fun i => decide (lo i ≤ hi i)).all id &&
    (rows.all (fun w => decide (0 ≤ w.multiplier)) && decide (threshold < bound))

theorem sparseAccumulateCheck_eq {n : Nat} (lo hi objective : Fin n → ℚ)
    (rows : List (SparseWitness n)) (threshold : ℚ) :
    sparseAccumulateCheck lo hi objective rows threshold =
      sparseCheck lo hi objective (rows.map SparseWitness.term) threshold := by
  rw [sparseCheck_eq_check]
  simp [sparseAccumulateCheck, check, lowerBound, accumulate_get, List.map_map,
    List.all_map, Function.comp_def, SparseWitness.term] <;> rfl

end FivePointEnergy.G6.GeometryDual
