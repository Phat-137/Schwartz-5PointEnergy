module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

@[expose] public section
namespace FivePointEnergy.G6.GeometryDual

open scoped BigOperators

/-- The minimum of a linear function on an ordered interval. -/
def residualEndpoint (r lo hi : ℚ) : ℚ :=
  if r = 0 then 0 else if 0 ≤ r then r * lo else r * hi

private theorem residualEndpoint_eq (r lo hi : ℚ) (h : lo ≤ hi) :
    residualEndpoint r lo hi = min (r * lo) (r * hi) := by
  by_cases hz : r = 0
  · simp [residualEndpoint, hz]
  · by_cases hr : 0 ≤ r
    · simp [residualEndpoint, hz, hr, min_eq_left (mul_le_mul_of_nonneg_left h hr)]
    · have hr' : r ≤ 0 := le_of_lt (lt_of_not_ge hr)
      simp [residualEndpoint, hz, hr, min_eq_right (mul_le_mul_of_nonpos_left h hr')]

def sparseEndpointCheck {n : Nat} (lo hi objective : Fin n → ℚ)
    (rows : List (SparseWitness n)) (threshold : ℚ) : Bool :=
  let r := accumulate objective rows
  let bound := (rows.map fun w => w.multiplier * w.rhs).sum +
    ∑ i : Fin n, residualEndpoint r[i.val] (lo i) (hi i)
  (List.ofFn fun i => decide (lo i ≤ hi i)).all id &&
    (rows.all (fun w => decide (0 ≤ w.multiplier)) && decide (threshold < bound))

theorem sparseEndpointCheck_eq {n : Nat} (lo hi objective : Fin n → ℚ)
    (rows : List (SparseWitness n)) (threshold : ℚ) :
    sparseEndpointCheck lo hi objective rows threshold =
      sparseAccumulateCheck lo hi objective rows threshold := by
  let valid := (List.ofFn fun i => decide (lo i ≤ hi i)).all id
  change (valid && _) = (valid && _)
  by_cases hv : valid = true
  · have hbox (i : Fin n) : lo i ≤ hi i := by
      have hm : decide (lo i ≤ hi i) ∈ (List.ofFn fun j => decide (lo j ≤ hi j)) :=
        List.mem_ofFn.mpr ⟨i, rfl⟩
      exact of_decide_eq_true (List.all_eq_true.mp hv _ hm)
    have hsum : (∑ i : Fin n, residualEndpoint (accumulate objective rows)[i.val] (lo i) (hi i)) =
        ∑ i : Fin n, min ((accumulate objective rows)[i.val] * lo i)
          ((accumulate objective rows)[i.val] * hi i) :=
      Finset.sum_congr rfl fun i _ => residualEndpoint_eq _ _ _ (hbox i)
    rw [hsum]
  · simp [Bool.eq_false_iff.mpr hv]

namespace Rules

open FivePointEnergy.G6

def checkEndpoint (w : Witness) (m : Mode) (b : Block) (lo hi objective : Fin 50 → ℚ)
    (threshold : ℚ) : Bool :=
  w.all (fun (rule, _) => rule.guard b) &&
    sparseEndpointCheck lo hi objective (Witness.rows w m b lo hi) threshold

theorem checkEndpoint_eq (w : Witness) (m : Mode) (b : Block) (lo hi objective : Fin 50 → ℚ)
    (threshold : ℚ) :
    checkEndpoint w m b lo hi objective threshold = check w m b lo hi objective threshold := by
  simp only [checkEndpoint, check, sparseEndpointCheck_eq]

theorem soundEndpoint {w : Witness} {m : Mode} {b : Block} {x : Configuration}
    {lo hi objective : Fin 50 → ℚ} {threshold : ℚ} (hx : Contains b x)
    (bounds : ∀ i, (lo i : ℝ) ≤ values m x i ∧ values m x i ≤ (hi i : ℝ))
    (h : checkEndpoint w m b lo hi objective threshold = true) :
    (threshold : ℝ) < dot (fun i => (objective i : ℝ)) (values m x) := by
  exact sound hx bounds (by simpa only [checkEndpoint_eq] using h)

end Rules
end FivePointEnergy.G6.GeometryDual
