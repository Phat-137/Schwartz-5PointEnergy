module

public import FivePointEnergy.Tasks.G3.PaperB43

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open FivePointEnergy.Tasks.G3.PaperCube

/-- Common numerator for two inverse chords minus twice their reference value.
For powers the numerators and denominators are raised before taking the difference. -/
def chordNumerator (k : ℕ) (i p m E P M : ℝ) : ℝ :=
  p ^ k * E ^ k * M ^ k + m ^ k * E ^ k * P ^ k - 2 * i ^ k * P ^ k * M ^ k

theorem chordNumerator_eq (k : ℕ) (i p m E P M : ℝ)
    (hE : 0 < E) (hP : 0 < P) (hM : 0 < M) :
    chordNumerator k i p m E P M =
      ((p / P) ^ k + (m / M) ^ k - 2 * (i / E) ^ k) * (E ^ k * P ^ k * M ^ k) := by
  simp only [chordNumerator, div_pow]
  field_simp [(pow_pos hE k).ne', (pow_pos hP k).ne', (pow_pos hM k).ne']

private theorem chordNumerator_nonneg (k : ℕ) (i p m E P M : ℝ)
    (hE : 0 < E) (hP : 0 < P) (hM : 0 < M)
    (h : 2 * (i / E) ^ k ≤ (p / P) ^ k + (m / M) ^ k) :
    0 ≤ chordNumerator k i p m E P M := by
  rw [chordNumerator_eq k i p m E P M hE hP hM]
  exact mul_nonneg (sub_nonneg.mpr h) (by positivity)

/-- The four cleared numerators of Lemma 6.9 on the signed affine cubes. -/
def B32Numerator (a b c d e : ℝ) (s₁ s₂ : Bool) : ℝ :=
  let x := width a
  let y := height c
  let k := signed s₁ (16 * b / 512)
  let z := signed s₂ (32 * d / 512)
  let u := 49 * e / 512
  chordNumerator 1 ((1 + y ^ 2) * (1 + x ^ 2 + k ^ 2))
    ((1 + z ^ 2 + y ^ 2) * (1 + (x + u) ^ 2 + k ^ 2))
    ((1 + z ^ 2 + y ^ 2) * (1 + (-x + u) ^ 2 + k ^ 2))
    (4 * (x ^ 2 + (y - k) ^ 2)) (4 * ((x + u - z) ^ 2 + (y - k) ^ 2))
    (4 * ((-x + u - z) ^ 2 + (y - k) ^ 2))

theorem lemma69 (a b c d e : ℝ) (s₁ s₂ : Bool)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (hd : d ∈ UnitInterval) (he : e ∈ UnitInterval) :
    0 ≤ B32Numerator a b c d e s₁ s₂ := by
  have hgap : 0 < height c - signed s₁ (16 * b / 512) := by
    cases s₁ <;> simp [height, signed] <;> linarith [hc.1, hb.1, hb.2]
  unfold B32Numerator
  refine chordNumerator_nonneg _ _ _ _ _ _ _ (by positivity) (by positivity)
    (by positivity) ?_
  simpa only [pow_one] using B32_energy a b c d e s₁ s₂ ha hb hc hd he

/-- Cleared numerator in (87), with either sign of the offset and exponent `2*k`. -/
def B4Numerator (k : ℕ) (positive : Bool) (a b c d : ℝ) : ℝ :=
  let x := width b
  let H := height a
  let h := 16 * d / 512
  let S := signed positive (59 * c / 512)
  chordNumerator k ((1 + x ^ 2) * (1 + H ^ 2))
    ((1 + x ^ 2 + h ^ 2) * (1 + (S - H) ^ 2))
    ((1 + x ^ 2 + h ^ 2) * (1 + (S + H) ^ 2))
    (4 * (x ^ 2 + H ^ 2)) (4 * (x ^ 2 + (h - (S - H)) ^ 2))
    (4 * (x ^ 2 + (h - (S + H)) ^ 2))

theorem lemma611 (a b c d : ℝ)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (hd : d ∈ UnitInterval) : 0 ≤ B4Numerator 1 true a b c d := by
  have hx : 0 < width b := by unfold width; linarith [hb.1]
  unfold B4Numerator
  refine chordNumerator_nonneg _ _ _ _ _ _ _ (by positivity) (by positivity)
    (by positivity) ?_
  simpa [signed] using B42_energy a b c d ha hb hc hd

theorem lemma612 (a b c d : ℝ)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (hd : d ∈ UnitInterval) : 0 ≤ B4Numerator 6 false a b c d := by
  have hx : 0 < width b := by unfold width; linarith [hb.1]
  unfold B4Numerator
  refine chordNumerator_nonneg _ _ _ _ _ _ _ (by positivity) (by positivity)
    (by positivity) ?_
  have h := FivePointEnergy.Tasks.G3.PaperB43.B43_energy a b c d ha hb hc hd
  dsimp only at h
  simp only [signed, Bool.false_eq_true, ↓reduceIte]
  unfold FivePointEnergy.Tasks.G3.Task_G3_6.chI
    FivePointEnergy.Tasks.G3.Task_G3_6.chA FivePointEnergy.Tasks.G3.Task_G3_6.chB at h
  convert h using 4 <;> ring

end FivePointEnergy.PaperV4
