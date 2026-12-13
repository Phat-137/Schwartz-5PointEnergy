module

public import FivePointEnergy.G6.Checker

@[expose] public section
namespace FivePointEnergy.G6.GeometryDual

/-- Compare the exact rational endpoints of two closed rectangles. -/
def rectEq (left right : Rect) : Bool :=
  decide (left.xlo = right.xlo) && decide (left.xhi = right.xhi) &&
    decide (left.ylo = right.ylo) && decide (left.yhi = right.yhi)

private theorem rectEq_sound {left right : Rect} (h : rectEq left right = true) : left = right := by
  simp only [rectEq, Bool.and_eq_true, decide_eq_true_eq] at h
  cases left
  cases right
  simp_all

/-- Compare the endpoints of all four rectangles in the given blocks. -/
def blockEq (left right : Block) : Bool :=
  (List.ofFn fun i => rectEq (left i) (right i)).all id

theorem blockEq_sound {left right : Block} (h : blockEq left right = true) : left = right := by
  funext i
  have hi : rectEq (left i) (right i) ∈ List.ofFn (fun j => rectEq (left j) (right j)) :=
    List.mem_ofFn.mpr ⟨i, rfl⟩
  exact rectEq_sound (List.all_eq_true.mp h _ hi)

end FivePointEnergy.G6.GeometryDual
