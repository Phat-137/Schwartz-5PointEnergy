module

public import FivePointEnergy.PaperV4.ReducedNumerator
public import FivePointEnergy.PaperV4.B32Full
public import FivePointEnergy.PaperV4.B42Sign
public import FivePointEnergy.PaperV4.B43Original

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open MvPolynomial
open PositiveDominance (InUnitCube)
open Tasks.G3.PaperCube (width height signed)

namespace SymmetrizationFraction

def chordFraction {R : Type*} [CommRing R] (k : ℕ) (i p m E P M : R) : R × R :=
  (p ^ k * E ^ k * M ^ k + m ^ k * E ^ k * P ^ k - 2 * i ^ k * P ^ k * M ^ k,
    E ^ k * P ^ k * M ^ k)

def chart32 {R : Type*} [CommRing R] (x y k z u : R) : R × R :=
  chordFraction 1 ((1 + y ^ 2) * (1 + x ^ 2 + k ^ 2))
    ((1 + z ^ 2 + y ^ 2) * (1 + (x + u) ^ 2 + k ^ 2))
    ((1 + z ^ 2 + y ^ 2) * (1 + (-x + u) ^ 2 + k ^ 2))
    (4 * (x ^ 2 + (y - k) ^ 2)) (4 * ((x + u - z) ^ 2 + (y - k) ^ 2))
    (4 * ((-x + u - z) ^ 2 + (y - k) ^ 2))

def chart4 {R : Type*} [CommRing R] (k : ℕ) (x H h S : R) : R × R :=
  chordFraction k ((1 + x ^ 2) * (1 + H ^ 2))
    ((1 + x ^ 2 + h ^ 2) * (1 + (S - H) ^ 2))
    ((1 + x ^ 2 + h ^ 2) * (1 + (S + H) ^ 2))
    (4 * (x ^ 2 + H ^ 2)) (4 * (x ^ 2 + (h - (S - H)) ^ 2))
    (4 * (x ^ 2 + (h - (S + H)) ^ 2))

def chartCoord {n : ℕ} (base step : ℝ) (i : Fin n) : MvPolynomial (Fin n) ℝ :=
  C (base / 512) + C (step / 512) * X i

end SymmetrizationFraction

open SymmetrizationFraction

private theorem eval_chartCoord {n : ℕ} (x : Fin n → ℝ) (base step : ℝ) (i : Fin n) :
    eval x (chartCoord base step i) = (base + step * x i) / 512 := by
  simp [chartCoord]
  ring

/-- The polynomial pair for (81), prior to removing common factors. -/
def B32CommonFraction (s t : Bool) : MvPolynomial (Fin 5) ℝ × MvPolynomial (Fin 5) ℝ :=
  chart32 (chartCoord 416 82 0) (chartCoord 348 117 2)
    (chartCoord 0 (if s then 16 else -16) 1) (chartCoord 0 (if t then 32 else -32) 3)
    (chartCoord 0 49 4)

/-- The polynomial pair for (87), with exponent `2*k`, prior to removing common factors. -/
def B4CommonFraction (k : ℕ) (positive : Bool) : MvPolynomial (Fin 4) ℝ × MvPolynomial (Fin 4) ℝ :=
  chart4 k (chartCoord 416 82 1) (chartCoord 348 117 0)
    (chartCoord 0 16 3) (chartCoord 0 (if positive then 59 else -59) 2)

private theorem eval_B32CommonFraction (s t : Bool) (v : Fin 5 → ℝ) :
    (eval v (B32CommonFraction s t).1, eval v (B32CommonFraction s t).2) =
      chart32 (width (v 0)) (height (v 2)) (signed s (16 * v 1 / 512))
        (signed t (32 * v 3 / 512)) (49 * v 4 / 512) := by
  cases s <;> cases t <;> ext <;>
    simp [B32CommonFraction, chart32, chordFraction, eval_chartCoord, width, height,
      signed, neg_mul, neg_div]

private theorem eval_B4CommonFraction (k : ℕ) (positive : Bool) (v : Fin 4 → ℝ) :
    (eval v (B4CommonFraction k positive).1, eval v (B4CommonFraction k positive).2) =
      chart4 k (width (v 1)) (height (v 0)) (16 * v 3 / 512) (signed positive (59 * v 2 / 512)) := by
  cases positive <;> ext <;>
    simp [B4CommonFraction, chart4, chordFraction, eval_chartCoord, width, height,
      signed, neg_mul, neg_div]

theorem eval_B32_common_numerator (s t : Bool) (v : Fin 5 → ℝ) :
    eval v (B32CommonFraction s t).1 = B32Numerator (v 0) (v 1) (v 2) (v 3) (v 4) s t :=
  congrArg Prod.fst (eval_B32CommonFraction s t v)

theorem eval_B4_common_numerator (k : ℕ) (positive : Bool) (v : Fin 4 → ℝ) :
    eval v (B4CommonFraction k positive).1 = B4Numerator k positive (v 0) (v 1) (v 2) (v 3) :=
  congrArg Prod.fst (eval_B4CommonFraction k positive v)

theorem B32_common_denominator_pos (s t : Bool) (v : Fin 5 → ℝ) (hv : InUnitCube v) :
    0 < eval v (B32CommonFraction s t).2 := by
  rw [show eval v (B32CommonFraction s t).2 = _ from congrArg Prod.snd (eval_B32CommonFraction s t v)]
  have hgap : 0 < height (v 2) - signed s (16 * v 1 / 512) := by
    cases s <;> simp [height, signed] <;> linarith [(hv 2).1, (hv 1).1, (hv 1).2]
  unfold chart32 chordFraction
  positivity

theorem B4_common_denominator_pos (k : ℕ) (positive : Bool) (v : Fin 4 → ℝ) (hv : InUnitCube v) :
    0 < eval v (B4CommonFraction k positive).2 := by
  rw [show eval v (B4CommonFraction k positive).2 = _ from
    congrArg Prod.snd (eval_B4CommonFraction k positive v)]
  have hx : 0 < width (v 1) := by unfold width; linarith [(hv 1).1]
  unfold chart4 chordFraction
  positivity

/-- The four instances of (81) admit reduced fractions with the sign
normalization required in §2.6.3. -/
theorem B32_exists_numPlus (s t : Bool) :
    ∃ P Q : MvPolynomial (Fin 5) ℝ,
      IsRelPrime P Q ∧ 0 < eval (fun _ => 1) Q ∧
        (B32CommonFraction s t).1 * Q = P * (B32CommonFraction s t).2 :=
  exists_normalized_reduced_fraction _ _ (B32_common_denominator_pos s t _ (fun _ => by norm_num))

/-- The instances of (87) admit reduced fractions with the sign normalization
required in §2.6.3. For B42 use `1,true`, and for B43 use `6,false`. -/
theorem B4_exists_numPlus (k : ℕ) (positive : Bool) :
    ∃ P Q : MvPolynomial (Fin 4) ℝ,
      IsRelPrime P Q ∧ 0 < eval (fun _ => 1) Q ∧
        (B4CommonFraction k positive).1 * Q = P * (B4CommonFraction k positive).2 :=
  exists_normalized_reduced_fraction _ _ (B4_common_denominator_pos k positive _ (fun _ => by norm_num))

/-- Lemma 6.9 for any normalized reduced numerator and denominator of (81). -/
theorem lemma69_numPlus (s t : Bool) (P Q : MvPolynomial (Fin 5) ℝ)
    (hrel : IsRelPrime P Q) (hQ : 0 < eval (fun _ => 1) Q)
    (hfrac : (B32CommonFraction s t).1 * Q = P * (B32CommonFraction s t).2) :
    ∃ F, (B32CommonFraction s t).1 = P * F ∧ (B32CommonFraction s t).2 = Q * F ∧
      ∀ v, InUnitCube v → 0 ≤ eval v P ∧ 0 < eval v Q ∧ 0 < eval v F := by
  refine normalized_reduced_fraction_nonneg ?_ (B32_common_denominator_pos s t) hrel hQ hfrac
  intro v hv
  rw [eval_B32_common_numerator]
  exact lemma69_via_full_coefficients _ _ _ _ _ s t (hv 0) (hv 1) (hv 2) (hv 3) (hv 4)

/-- Lemma 6.11 for any normalized reduced numerator and denominator of the positive branch of (87). -/
theorem lemma611_numPlus (P Q : MvPolynomial (Fin 4) ℝ)
    (hrel : IsRelPrime P Q) (hQ : 0 < eval (fun _ => 1) Q)
    (hfrac : (B4CommonFraction 1 true).1 * Q = P * (B4CommonFraction 1 true).2) :
    ∃ F, (B4CommonFraction 1 true).1 = P * F ∧ (B4CommonFraction 1 true).2 = Q * F ∧
      ∀ v, InUnitCube v → 0 ≤ eval v P ∧ 0 < eval v Q ∧ 0 < eval v F := by
  refine normalized_reduced_fraction_nonneg ?_ (B4_common_denominator_pos 1 true) hrel hQ hfrac
  intro v hv
  rw [eval_B4_common_numerator]
  exact B42Sign.numerator_nonneg _ _ _ _ (hv 0) (hv 1) (hv 2) (hv 3)

/-- Lemma 6.12 for any normalized reduced numerator and denominator of the negative branch of (87). -/
theorem lemma612_numPlus (P Q : MvPolynomial (Fin 4) ℝ)
    (hrel : IsRelPrime P Q) (hQ : 0 < eval (fun _ => 1) Q)
    (hfrac : (B4CommonFraction 6 false).1 * Q = P * (B4CommonFraction 6 false).2) :
    ∃ F, (B4CommonFraction 6 false).1 = P * F ∧ (B4CommonFraction 6 false).2 = Q * F ∧
      ∀ v, InUnitCube v → 0 ≤ eval v P ∧ 0 < eval v Q ∧ 0 < eval v F := by
  refine normalized_reduced_fraction_nonneg ?_ (B4_common_denominator_pos 6 false) hrel hQ hfrac
  intro v hv
  rw [eval_B4_common_numerator]
  exact B43Actual.lemma612 _ _ _ _ (hv 0) (hv 1) (hv 2) (hv 3)

end FivePointEnergy.PaperV4
