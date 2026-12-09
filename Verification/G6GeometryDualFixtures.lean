import FivePointEnergy.Tasks.G6.GeometryDual.Dual

namespace FivePointEnergy.G6.GeometryDual

private def scalar (v : ℚ) : Fin 1 → ℚ := fun _ => v

private def positiveRow (v : ℚ) : Term ℚ 1 := ⟨⟨scalar 1, v⟩, 1⟩
private def negativeRow : Term ℚ 1 := ⟨⟨scalar (-1), -2⟩, 1⟩
private def signedRow : Term ℚ 1 := ⟨⟨scalar (-2), -1⟩, 1 / 4⟩
private def negativeMultiplier : Term ℚ 1 := ⟨⟨scalar 1, 0⟩, -1⟩

example : check (scalar 0) (scalar 10) (scalar 1) [positiveRow 3] 2 = true := by
  decide +kernel

example : check (scalar 0) (scalar 10) (scalar 1) [positiveRow 3] 3 = false := by
  decide +kernel

example : check (scalar (-5)) (scalar 10) (scalar (-1)) [negativeRow] (-3) = true := by
  decide +kernel

example : check (scalar (-1)) (scalar 1) (scalar (-1)) [signedRow] (-1) = true := by
  decide +kernel

example : check (scalar 0) (scalar 0) (scalar 1) [] (-1) = true := by
  decide +kernel

example : check (scalar 1) (scalar 1) (scalar 1) [] 0 = true := by
  decide +kernel

example : check (scalar 0) (scalar 10) (scalar 1) [positiveRow (1 / 2^80)] 0 = true := by
  decide +kernel

example : check (scalar 0) (scalar 10) (scalar 1) [negativeMultiplier] (-1) = false := by
  decide +kernel

example : check (scalar 0) (scalar 10) (scalar 1) [positiveRow 3, negativeMultiplier] 2 =
    false := by
  decide +kernel

example : check (scalar 2) (scalar 1) (scalar 1) [] 0 = false := by
  decide +kernel

private def pair (x y : ℚ) (i : Fin 2) : ℚ := if i = 0 then x else y

example : check (pair 0 0) (pair 10 10) (pair 2 (-3))
    [⟨⟨pair 1 1, 9⟩, 1⟩, ⟨⟨pair 0 (-1), -1⟩, 2⟩] (-15) = true := by
  decide +kernel

example (z : Fin 1 → ℝ) (hz : ∀ i, 0 ≤ z i ∧ z i ≤ 10)
    (hrow : (3 : ℝ) ≤ dot (fun _ : Fin 1 => 1) z) :
    (2 : ℝ) < dot (fun _ : Fin 1 => 1) z := by
  simpa [scalar] using check_sound (scalar 0) (scalar 10) (scalar 1) z [positiveRow 3] 2
    (by simpa [scalar] using hz)
    (by
      intro t ht
      simp only [List.mem_singleton] at ht
      subst t
      simpa [positiveRow, scalar] using hrow)
    (by decide +kernel)

#print axioms lowerBound_le
#print axioms check_sound
#print axioms roundedRow_sound
#print axioms productRows
#print axioms pairRow
#print axioms radialRows

end FivePointEnergy.G6.GeometryDual
