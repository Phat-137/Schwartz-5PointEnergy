module

public import FivePointEnergy.PaperV4.B43Half
public import FivePointEnergy.PaperV4.B43Table
import Mathlib.Tactic.NormNum

@[expose] public section

namespace FivePointEnergy.PaperV4

open Set
open Tasks.G3.PaperCube (UnitInterval)

def b43FaceCRows (rows : List B43Term) (i : ℕ) : List B43Term :=
  b43Face 2 (b43Face 0 (rows.map (B43Term.derivative i 0 0)))

def b43FaceDRows (rows : List B43Term) (i : ℕ) : List B43Term :=
  b43Face 3 (b43Face 0 (rows.map (B43Term.derivative i 0 0)))

def b43BaseDirectionFace (rows : List B43Term) : List B43Term :=
  b43Face 3 (b43DirectionRows rows 0)

/-- The twelve sparse coefficient certificates together with the common
positive scale for the two half-interval substitutions. -/
structure B43AllSignChecks (rows : List B43Term) where
  faceC : ∀ i : Fin 3, B43PairingCertificate (b43FaceCRows rows i)
  faceD : ∀ i : Fin 3, B43PairingCertificate (b43FaceDRows rows i)
  direction : ∀ i : Fin 2, B43PairingCertificate (b43DirectionRows rows ((i : ℕ)+1))
  third : B43PairingCertificate (rows.map (B43Term.derivative 3 0 0))
  directionD : B43PairingCertificate (b43DirectionDRows rows)
  halfDegree : ℕ
  halfDegreeValid : ∀ r ∈ b43BaseDirectionFace rows, r.exponent.b ≤ halfDegree
  half : ∀ upper : Bool, B43PairingCertificate
    (b43HalfB (b43BaseDirectionFace rows) halfDegree upper)

/-- Translate the checked integer coefficient rows into the sign inputs of
the derivative and integration proof for Lemma 6.12. -/
theorem B43CoefficientSigns.of_checked_rows (data : B43CoefficientData)
    (raw rounded : List B43Term)
    (hn : (raw.map fun r => r.exponent.coordinates).Nodup)
    (hr : rounded = b43RoundedRows raw)
    (hs : data.terms = b43RowsSupport raw) (hc : data.coeff = b43RowCoefficient raw)
    (checks : B43AllSignChecks rounded) : B43CoefficientSigns data := by
  have hzero : (0 : ℝ) ∈ UnitInterval := by
    change (0 : ℝ) ∈ Icc 0 1
    exact ⟨le_rfl, zero_le_one⟩
  have bridge (i j k : ℕ) (a b c d : ℝ) :
      b43SparseDerivative rounded i j k a b c d =
        b43Derivative data.support data.rounded i j k a b c d := by
    rw [hr, b43_rounded_rows_derivative raw hn]
    simp only [B43CoefficientData.support, B43CoefficientData.rounded, hs, hc]
  have dir (i : ℕ) (b c d : ℝ) :
      b43Evaluate (b43DirectionRows rounded i) 0 b c d =
        b43FaceDirection data.support data.rounded i b c d := by
    rw [evaluate_direction, bridge, bridge, b43FaceDirection]
  have dirD (b c d : ℝ) :
      b43Evaluate (b43DirectionDRows rounded) 0 b c d =
        b43FaceDirectionD data.support data.rounded b c d := by
    rw [evaluate_directionD, bridge, bridge, b43FaceDirectionD]
  have half (upper : Bool) (b c : ℝ)
      (hb : if upper then b ∈ Icc (1/2 : ℝ) 1 else b ∈ Icc 0 (1/2))
      (hci : c ∈ UnitInterval) :
      0 ≤ b43FaceDirection data.support data.rounded 0 b c 0 := by
    have h := b43_half_nonneg (b43BaseDirectionFace rounded) checks.halfDegreeValid upper
      (a := 0) (c := c) (d := 0) hb
      (fun t ht => (checks.half upper).nonneg hzero ht hci hzero)
    rw [b43BaseDirectionFace, evaluate_faceD, dir] at h
    exact h
  constructor
  · intro i b d hbi hdi
    have h := (checks.faceC i).nonneg hzero hbi hzero hdi
    rw [b43FaceCRows, evaluate_faceC, evaluate_faceA, evaluate_derivative, bridge] at h
    exact h
  · intro i b c hbi hci
    have h := (checks.faceD i).nonneg hzero hbi hci hzero
    rw [b43FaceDRows, evaluate_faceD, evaluate_faceA, evaluate_derivative, bridge] at h
    exact h
  · intro b c d hbi hci hdi
    have h := (checks.direction 0).nonneg hzero hbi hci hdi
    rw [dir] at h
    exact h
  · intro b c d hbi hci hdi
    have h := (checks.direction 1).nonneg hzero hbi hci hdi
    rw [dir] at h
    exact h
  · intro a b c d hai hbi hci hdi
    have h := checks.third.nonneg hai hbi hci hdi
    rw [evaluate_derivative, bridge] at h
    exact h
  · intro b c d hbi hci hdi
    have h := checks.directionD.nonneg hzero hbi hci hdi
    rw [dirD] at h
    exact h
  · intro b c hbi hci
    exact half false b c hbi hci
  · intro b c hbi hci
    exact half true b c hbi hci

end FivePointEnergy.PaperV4
