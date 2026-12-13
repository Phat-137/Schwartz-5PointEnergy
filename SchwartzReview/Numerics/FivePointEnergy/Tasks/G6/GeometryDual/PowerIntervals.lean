module

public import FivePointEnergy.Tasks.G6.GeometryDual.Power
public import FivePointEnergy.Tasks.G6.GeometryDual.FlatIntervals

@[expose] public section

namespace FivePointEnergy.G6.GeometryDual.PowerIntervals

open FivePointEnergy.TaskStatements.G6 FivePointEnergy.Tasks.G6
open FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Power
open FivePointEnergy.G6.GeometryDual.FlatIntervals (Slot slots)

noncomputable section

noncomputable def value (n : ℕ) (x : Configuration) : Slot → ℝ
  | .energy i j => chordBase x i j ^ n
  | other => other.value x

def bounds (n : ℕ) (b : Block) : Slot → ℚ × ℚ
  | .energy _ _ => (0, 4 ^ n)
  | other => other.bounds b

private theorem bounds_mem (n : ℕ) {b : Block} {x : Configuration}
    (hx : Contains b x) (s : Slot) :
    ((bounds n b s).1 : ℝ) ≤ value n x s ∧ value n x s ≤ ((bounds n b s).2 : ℝ) := by
  cases s with
  | chord i j => exact base_mem hx i j
  | energy i j => simpa [bounds, value] using power_mem n x i j
  | coord i k => exact coord_mem hx i k
  | product i j k => exact product_mem hx i j k

/-- Use the same geometric slots for the power potentials, with their own pair energies. -/
noncomputable def values (n : ℕ) (x : Configuration) (i : Fin 50) : ℝ :=
  value n x (slots i)

/-- Check that each rational interval encloses its corresponding proved interval. -/
def check (n : ℕ) (b : Block) (lo hi : Fin 50 → ℚ) : Bool :=
  (List.ofFn fun i =>
    let interval := bounds n b (slots i)
    decide (lo i ≤ interval.1) && decide (interval.2 ≤ hi i)).all id

theorem check_sound {n : ℕ} {b : Block} {lo hi : Fin 50 → ℚ} {x : Configuration}
    (hx : Contains b x) (hc : check n b lo hi = true) (i : Fin 50) :
    (lo i : ℝ) ≤ values n x i ∧ values n x i ≤ (hi i : ℝ) := by
  let test := fun j => decide (lo j ≤ (bounds n b (slots j)).1) &&
    decide ((bounds n b (slots j)).2 ≤ hi j)
  have hmem : test i ∈ List.ofFn test := List.mem_ofFn.mpr ⟨i, rfl⟩
  have htest : test i = true := List.all_eq_true.mp hc _ hmem
  obtain ⟨hlo, hhi⟩ := Bool.and_eq_true_iff.mp htest
  have hbound := bounds_mem n hx (slots i)
  exact ⟨(Rat.cast_le.mpr (of_decide_eq_true hlo)).trans hbound.1,
    hbound.2.trans (Rat.cast_le.mpr (of_decide_eq_true hhi))⟩

end
end FivePointEnergy.G6.GeometryDual.PowerIntervals
