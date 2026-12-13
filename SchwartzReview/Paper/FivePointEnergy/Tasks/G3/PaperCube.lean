module

public import FivePointEnergy.Tasks.G3.Task_G3_3
public import FivePointEnergy.Tasks.G3.Task_G3_4

/-! Closed-cube forms of Schwartz v4, Lemmas 6.9 and 6.11. -/

@[expose] public section

namespace FivePointEnergy.Tasks.G3.PaperCube

noncomputable section

abbrev UnitInterval := Set.Icc (0 : ℝ) 1
def width (a : ℝ) := (416 + 82 * a) / 512
def height (a : ℝ) := (348 + 117 * a) / 512
def signed (positive : Bool) (x : ℝ) := if positive then x else -x

private theorem algebraB32 {x m z y k : ℝ} (hy : 0 < y - k) :
    let E := x ^ 2 + (y - k) ^ 2
    let P := (x + m - z) ^ 2 + (y - k) ^ 2
    let M := (-x + m - z) ^ 2 + (y - k) ^ 2
    ((1 + z ^ 2 + y ^ 2) * (1 + (x + m) ^ 2 + k ^ 2) / (4 * P) +
      (1 + z ^ 2 + y ^ 2) * (1 + (-x + m) ^ 2 + k ^ 2) / (4 * M) -
      2 * ((1 + y ^ 2) * (1 + x ^ 2 + k ^ 2) / (4 * E))) * (4 * E * P * M) =
        Task_G3_3.numer3 x (m - z) z y (y - k) k := by
  dsimp
  have hE : x ^ 2 + (y - k) ^ 2 ≠ 0 := (by positivity : 0 < x ^ 2 + (y - k) ^ 2).ne'
  have hP : (x + m - z) ^ 2 + (y - k) ^ 2 ≠ 0 :=
    (by positivity : 0 < (x + m - z) ^ 2 + (y - k) ^ 2).ne'
  have hM : (-x + m - z) ^ 2 + (y - k) ^ 2 ≠ 0 :=
    (by positivity : 0 < (-x + m - z) ^ 2 + (y - k) ^ 2).ne'
  unfold Task_G3_3.numer3
  field_simp
  ring

/-- The two-chord inverse-square comparison on each of the author's four closed five-cubes. -/
theorem B32_energy (a b c d e : ℝ) (s₁ s₂ : Bool)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval) (hd : d ∈ UnitInterval) (he : e ∈ UnitInterval) :
    let x := width a
    let m := 49 * e / 512
    let z := signed s₂ (32 * d / 512)
    let y := height c
    let k := signed s₁ (16 * b / 512)
    2 * ((1 + y ^ 2) * (1 + x ^ 2 + k ^ 2) / (4 * (x ^ 2 + (y - k) ^ 2))) ≤
      (1 + z ^ 2 + y ^ 2) * (1 + (x + m) ^ 2 + k ^ 2) /
        (4 * ((x + m - z) ^ 2 + (y - k) ^ 2)) +
      (1 + z ^ 2 + y ^ 2) * (1 + (-x + m) ^ 2 + k ^ 2) /
        (4 * ((-x + m - z) ^ 2 + (y - k) ^ 2)) := by
  dsimp only
  have hz : signed s₂ (32 * d / 512) ∈ Set.Icc (-(32 / 512 : ℝ)) (32 / 512) := by
    cases s₂ <;> simp only [signed, Bool.false_eq_true, ↓reduceIte, Set.mem_Icc] <;>
      constructor <;> linarith [hd.1, hd.2]
  have hk : signed s₁ (16 * b / 512) ∈ Set.Icc (-(16 / 512 : ℝ)) (16 / 512) := by
    cases s₁ <;> simp only [signed, Bool.false_eq_true, ↓reduceIte, Set.mem_Icc] <;>
      constructor <;> linarith [hb.1, hb.2]
  generalize hz' : signed s₂ (32 * d / 512) = z at hz ⊢
  generalize hk' : signed s₁ (16 * b / 512) = k at hk ⊢
  generalize hx' : width a = x
  generalize hy' : height c = y
  have hx₁ : 416 / 512 ≤ x := by rw [← hx']; unfold width; linarith [ha.1]
  have hx₂ : x ≤ 498 / 512 := by rw [← hx']; unfold width; linarith [ha.2]
  have hy₁ : 348 / 512 ≤ y := by rw [← hy']; unfold height; linarith [hc.1]
  have hy₂ : y ≤ 465 / 512 := by rw [← hy']; unfold height; linarith [hc.2]
  have hyk : 0 < y - k := by linarith [hk.2]
  have hn := Task_G3_3.numer3_nonneg (e := 49 * e / 512 - z) (a := z) (b := y)
    (K := y - k) (k := k) hx₁ hx₂ (by linarith [he.1, hz.2]) (by linarith [he.2, hz.1])
    (by linarith [hk.2]) (by linarith [hk.1]) (by linarith [hz.1]) hz.2 hy₁ hy₂
  rw [← algebraB32 (m := 49 * e / 512) (z := z) hyk] at hn
  have hp : 0 < 4 * (x ^ 2 + (y - k) ^ 2) * ((x + 49 * e / 512 - z) ^ 2 + (y - k) ^ 2) *
      ((-x + 49 * e / 512 - z) ^ 2 + (y - k) ^ 2) := by positivity
  exact sub_nonneg.mp ((mul_nonneg_iff_of_pos_right hp).1 hn)

/-- The two-chord inverse-square comparison on the author's entire positive-offset four-cube. -/
theorem B42_energy (a b c d : ℝ) (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval) (hd : d ∈ UnitInterval) :
    let x := width b
    let H := height a
    let S := 59 * c / 512
    let h := 16 * d / 512
    2 * ((1 + x ^ 2) * (1 + H ^ 2) / (4 * (x ^ 2 + H ^ 2))) ≤
      (1 + x ^ 2 + h ^ 2) * (1 + (S - H) ^ 2) / (4 * (x ^ 2 + (h - (S - H)) ^ 2)) +
      (1 + x ^ 2 + h ^ 2) * (1 + (S + H) ^ 2) / (4 * (x ^ 2 + (h - (S + H)) ^ 2)) := by
  dsimp only
  apply Task_G3_4.core <;> (try simp only [width, height]) <;> linarith [ha.1, ha.2, hb.1, hb.2, hc.1, hc.2, hd.1, hd.2]



end

end FivePointEnergy.Tasks.G3.PaperCube
