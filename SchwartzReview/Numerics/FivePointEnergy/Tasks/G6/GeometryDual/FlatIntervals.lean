module

public import FivePointEnergy.Tasks.G6.GeometryDual.Flat

@[expose] public section
namespace FivePointEnergy.G6.GeometryDual.FlatIntervals

open FivePointEnergy.TaskStatements.G6 FivePointEnergy.Tasks.G6
open FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Flat

/-- A coordinate of the linear program used by the flat-quintic dual certificate. -/
inductive Slot where
  | chord (i j : Fin 5)
  | energy (i j : Fin 5)
  | coord (i : Fin 4) (k : Fin 3)
  | product (i j : Fin 4) (k : Fin 3)

def slots : Fin 50 → Slot :=
  ![.chord 0 1, .chord 0 2, .chord 0 3, .chord 0 4, .chord 1 2,
    .chord 1 3, .chord 1 4, .chord 2 3, .chord 2 4, .chord 3 4,
    .energy 0 1, .energy 0 2, .energy 0 3, .energy 0 4, .energy 1 2,
    .energy 1 3, .energy 1 4, .energy 2 3, .energy 2 4, .energy 3 4,
    .coord 0 0, .coord 0 1, .coord 0 2, .coord 1 0, .coord 1 1, .coord 1 2,
    .coord 2 0, .coord 2 1, .coord 2 2, .coord 3 0, .coord 3 1, .coord 3 2,
    .product 0 1 0, .product 0 1 1, .product 0 1 2,
    .product 0 2 0, .product 0 2 1, .product 0 2 2,
    .product 0 3 0, .product 0 3 1, .product 0 3 2,
    .product 1 2 0, .product 1 2 1, .product 1 2 2,
    .product 1 3 0, .product 1 3 1, .product 1 3 2,
    .product 2 3 0, .product 2 3 1, .product 2 3 2]

noncomputable def Slot.value (x : Configuration) : Slot → ℝ
  | .chord i j => chordBase x i j
  | .energy i j => flatEnergy (chordBase x i j)
  | .coord i k => Cubic.coord x i k
  | .product i j k => Cubic.product x i j k

def Slot.bounds (b : Block) : Slot → ℚ × ℚ
  | .chord i j => TightPairBounds.pairBounds b i j
  | .energy _ _ => (-100, 1024)
  | .coord i k => TightPairBounds.stereo (b i) k
  | .product i j k => productBounds b i j k

private theorem Slot.bounds_mem {b : Block} {x : Configuration} (hx : Contains b x)
    (s : Slot) : ((s.bounds b).1 : ℝ) ≤ s.value x ∧ s.value x ≤ ((s.bounds b).2 : ℝ) := by
  cases s with
  | chord i j => exact base_mem hx i j
  | energy i j =>
    simp only [Slot.bounds, Slot.value, Rat.cast_neg, Rat.cast_ofNat]
    exact flat_mem x i j
  | coord i k => exact coord_mem hx i k
  | product i j k => exact product_mem hx i j k

/-- Real entries in the flat-quintic dual certificate, including chord bases,
pair energies, coordinates and coordinate products. -/
noncomputable def values (x : Configuration) (i : Fin 50) : ℝ :=
  (slots i).value x

/-- Check that every supplied rational interval contains its proved enclosure. -/
def check (b : Block) (lo hi : Fin 50 → ℚ) : Bool :=
  (List.ofFn fun i =>
    let interval := (slots i).bounds b
    decide (lo i ≤ interval.1) && decide (interval.2 ≤ hi i)).all id

theorem check_sound {b : Block} {lo hi : Fin 50 → ℚ} {x : Configuration}
    (hx : Contains b x) (hc : check b lo hi = true) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) := by
  let test := fun j => decide (lo j ≤ ((slots j).bounds b).1) &&
    decide (((slots j).bounds b).2 ≤ hi j)
  have hmem : test i ∈ List.ofFn test := List.mem_ofFn.mpr ⟨i, rfl⟩
  have htest : test i = true := List.all_eq_true.mp hc _ hmem
  obtain ⟨hlo, hhi⟩ := Bool.and_eq_true_iff.mp htest
  exact ⟨(Rat.cast_le.mpr (of_decide_eq_true hlo)).trans ((slots i).bounds_mem hx).1,
    ((slots i).bounds_mem hx).2.trans (Rat.cast_le.mpr (of_decide_eq_true hhi))⟩

end FivePointEnergy.G6.GeometryDual.FlatIntervals
