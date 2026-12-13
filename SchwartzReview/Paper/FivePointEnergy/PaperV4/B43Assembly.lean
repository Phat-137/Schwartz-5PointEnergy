module

import FivePointEnergy.PaperV4.VerticalParameterization
public import FivePointEnergy.PaperV4.B43Derivatives
import Mathlib.Tactic

@[expose] public section
noncomputable section

namespace FivePointEnergy.PaperV4

open Set
open Tasks.G3.PaperCube (UnitInterval width height signed)
open scoped BigOperators

/-- Checked coefficient data for the proof of Lemma 6.12 in the paper. -/
structure B43CoefficientData where
  terms : Finset (Fin 4 → ℕ)
  coeff : (Fin 4 → ℕ) → ℤ
  range : ∀ i ∈ terms, i 0 < 37 ∧ i 1 < 37 ∧ i 2 < 25 ∧ i 3 < 25
  normBound : (∑ i ∈ terms, (coeff i).natAbs) < 2^494
  packedIdentity :
    let base := (2:ℤ)^512
    b43IntegerNumerator (base^23125) (base^625) (base^25) base =
      65536 * (packPolynomial b43PackingWeight (b43TablePolynomial terms coeff)).eval base
  removedDegree : ∀ i ∈ terms, ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1 → 2 ≤ i 2 + i 3
  removedCount : (terms.filter (fun i => ⌊B43RoundingScale * (coeff i : ℝ)⌋ = -1)).card = 37760

/-- The support of the polynomial after the three quadratic corrections. -/
def B43CoefficientData.support (data : B43CoefficientData) : Finset (Fin 4 → ℕ) :=
  data.terms ∪ b43CompensationTerms

/-- Evaluate the signed coefficients after rounding and quadratic compensation. -/
def B43CoefficientData.rounded (data : B43CoefficientData) : (Fin 4 → ℕ) → ℝ :=
  b43CompensatedCoeff data.terms data.coeff

/-- The twelve exact sign obligations in the independent check of the paper's table. -/
structure B43CoefficientSigns (data : B43CoefficientData) : Prop where
  faceC (i : Fin 3) {b d : ℝ} : b ∈ UnitInterval → d ∈ UnitInterval →
    0 ≤ b43Derivative data.support data.rounded i.val 0 0 0 b 0 d
  faceD (i : Fin 3) {b c : ℝ} : b ∈ UnitInterval → c ∈ UnitInterval →
    0 ≤ b43Derivative data.support data.rounded i.val 0 0 0 b c 0
  firstDirection {b c d : ℝ} : b ∈ UnitInterval → c ∈ UnitInterval → d ∈ UnitInterval →
    0 ≤ b43FaceDirection data.support data.rounded 1 b c d
  secondDirection {b c d : ℝ} : b ∈ UnitInterval → c ∈ UnitInterval → d ∈ UnitInterval →
    0 ≤ b43FaceDirection data.support data.rounded 2 b c d
  thirdA {a b c d : ℝ} : a ∈ UnitInterval → b ∈ UnitInterval → c ∈ UnitInterval →
    d ∈ UnitInterval → 0 ≤ b43Derivative data.support data.rounded 3 0 0 a b c d
  directionD {b c d : ℝ} : b ∈ UnitInterval → c ∈ UnitInterval → d ∈ UnitInterval →
    0 ≤ b43FaceDirectionD data.support data.rounded b c d
  halfLow {b c : ℝ} : b ∈ Icc 0 (1/2) → c ∈ UnitInterval →
    0 ≤ b43FaceDirection data.support data.rounded 0 b c 0
  halfHigh {b c : ℝ} : b ∈ Icc (1/2) 1 → c ∈ UnitInterval →
    0 ≤ b43FaceDirection data.support data.rounded 0 b c 0

/-- Lemma 6.12 from the integer table and the paper's twelve sign checks. -/
theorem lemma612_from_paper_coefficients (data : B43CoefficientData)
    (signs : B43CoefficientSigns data) (a b c d : ℝ)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (hd : d ∈ UnitInterval) : 0 ≤ B4Numerator 6 false a b c d := by
  refine B43_from_compensated_coefficients data.terms data.coeff data.range data.normBound
    data.packedIdentity data.removedDegree data.removedCount ha hb hc hd ?_
  exact b43_nonneg_of_coefficient_derivative_signs data.support data.rounded
    (fun i {b d} hb hd => signs.faceC i hb hd)
    (fun i {b c} hb hc => signs.faceD i hb hc)
    (fun {b c d} hb hc hd => signs.firstDirection hb hc hd)
    (fun {b c d} hb hc hd => signs.secondDirection hb hc hd)
    (fun {a b c d} ha hb hc hd => signs.thirdA ha hb hc hd)
    (fun {b c d} hb hc hd => signs.directionD hb hc hd)
    (fun {b c} hb hc => signs.halfLow hb hc)
    (fun {b c} hb hc => signs.halfHigh hb hc)
    ha hb hc hd

open Tasks.G3.Task_G3_6 (BaseComparison chI chA chB)

private theorem comparison_of_chordNumerator {i p m E P M : ℝ} (hE : 0 < E)
    (hP : 0 < P) (hM : 0 < M) (h : 0 ≤ chordNumerator 6 i p m E P M) :
    2 * (i/E)^6 ≤ (p/P)^6 + (m/M)^6 := by
  rw [chordNumerator_eq 6 i p m E P M hE hP hM] at h
  exact sub_nonneg.mp (nonneg_of_mul_nonneg_left h (by positivity))

/-- Translate the unit-cube inequality to the original B4 coordinates. -/
theorem B43_base_of_numerator
    (nonneg : ∀ a b c d : ℝ, a ∈ UnitInterval → b ∈ UnitInterval → c ∈ UnitInterval →
      d ∈ UnitInterval → 0 ≤ B4Numerator 6 false a b c d) : BaseComparison := by
  intro x h l u hx hx' hh hh' hl hl' hu hu' hoff
  let H := (u-l)/2
  let S := (u+l)/2
  obtain ⟨a, b, c, d, ha, hb, hc, hd, eqH, eqx, eqS, eqh⟩ :=
    lemma610_from_bounds (positive := false) hx hx' hh hh' hl hl' hu hu' (by simp [signed]; linarith)
  change height a = H at eqH
  change signed false (59*c/512) = S at eqS
  have hn := nonneg a b c d ha hb hc hd
  unfold B4Numerator at hn
  dsimp only at hn
  rw [eqH, eqx, eqS, eqh] at hn
  have hxpos : 0 < x := by linarith
  have hgeom := comparison_of_chordNumerator (by positivity) (by positivity) (by positivity) hn
  unfold chI chA chB
  rw [show (l+u)/2 = S by dsimp [S]; ring]
  change
    2 * ((1 + x^2) * (1 + H^2) / (4*(x^2+H^2)))^6 ≤
      ((1+x^2+h^2)*(1+(h-(h-S)-H)^2)/(4*(x^2+(H+(h-S))^2)))^6 +
      ((1+x^2+h^2)*(1+(h-(h-S)+H)^2)/(4*(x^2+(H-(h-S))^2)))^6
  convert hgeom using 4 <;> ring

/-- The negative-offset B4 step through the paper's checked table. -/
theorem B43_via_coefficients (data : B43CoefficientData) (signs : B43CoefficientSigns data) :
    TaskStatements.G3.G3_6 :=
  Tasks.G3.Task_G3_6.proof_of_base (B43_base_of_numerator (lemma612_from_paper_coefficients data signs))

end FivePointEnergy.PaperV4
