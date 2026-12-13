module

public import FivePointEnergy.Shared.PositiveDominance
public import Mathlib.RingTheory.Polynomial.UniqueFactorization
public import Mathlib.Topology.Algebra.MvPolynomial
import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.Order.IntermediateValue

@[expose] public section

namespace FivePointEnergy.PaperV4

open MvPolynomial Set
open PositiveDominance (InUnitCube)

variable {n : ℕ}

/-- Equality of fractions and relative primality determine an actual common
polynomial factor for the original numerator and denominator. -/
theorem common_factor_of_reduced {A B P Q : MvPolynomial (Fin n) ℝ} (hQ : Q ≠ 0)
    (hrel : IsRelPrime P Q) (hfrac : A * Q = P * B) :
    ∃ F : MvPolynomial (Fin n) ℝ, A = P * F ∧ B = Q * F := by
  have hdvd : Q ∣ P * B := ⟨A, by rw [← hfrac, mul_comm]⟩
  obtain ⟨F, hF⟩ := hrel.symm.dvd_of_dvd_mul_left hdvd
  refine ⟨F, mul_right_cancel₀ hQ ?_, hF⟩
  rw [hfrac, hF]
  ac_rfl

/-- Any fraction with a denominator positive at the all-ones point has a reduced
representation with its denominator positive at that point. -/
theorem exists_normalized_reduced_fraction (A B : MvPolynomial (Fin n) ℝ)
    (hB : 0 < eval (fun _ => 1) B) :
    ∃ P Q : MvPolynomial (Fin n) ℝ, IsRelPrime P Q ∧ 0 < eval (fun _ => 1) Q ∧ A * Q = P * B := by
  have hne : B ≠ 0 := by
    intro hzero
    simp [hzero] at hB
  obtain ⟨P, Q, F, hrel, hA, hDen⟩ := UniqueFactorizationMonoid.exists_reduced_factors' A B hne
  have hfact : A * Q = P * B := by
    rw [← hA, ← hDen]
    ac_rfl
  have hQ : eval (fun _ => 1) Q ≠ 0 := by
    intro hzero
    rw [← hDen, map_mul, hzero, mul_zero] at hB
    exact (lt_irrefl 0) hB
  rcases lt_or_gt_of_ne hQ with hneg | hpos
  · refine ⟨-P, -Q, hrel.neg_neg, ?_, ?_⟩
    · simpa only [map_neg] using neg_pos.mpr hneg
    · simpa only [mul_neg, neg_mul] using congrArg Neg.neg hfact
  · exact ⟨P, Q, hrel, hpos, hfact⟩

/-- With a strictly positive common denominator on the cube, the denominator
of any normalized reduced fraction is strictly positive throughout the cube.
The removed common factor is positive too, so the numerator keeps its sign. -/
theorem normalized_reduced_fraction_nonneg {A B P Q : MvPolynomial (Fin n) ℝ}
    (hA : ∀ x, InUnitCube x → 0 ≤ eval x A)
    (hB : ∀ x, InUnitCube x → 0 < eval x B)
    (hrel : IsRelPrime P Q) (hQ : 0 < eval (fun _ => 1) Q) (hfrac : A * Q = P * B) :
    ∃ F : MvPolynomial (Fin n) ℝ, A = P * F ∧ B = Q * F ∧
      ∀ x, InUnitCube x → 0 ≤ eval x P ∧ 0 < eval x Q ∧ 0 < eval x F := by
  have hQne : Q ≠ 0 := by
    intro hzero
    simp [hzero] at hQ
  obtain ⟨F, hFnum, hFden⟩ := common_factor_of_reduced hQne hrel hfrac
  have hnozero (x : Fin n → ℝ) (hx : InUnitCube x) : eval x Q ≠ 0 := by
    intro hzero
    have hpos := hB x hx
    rw [hFden, map_mul, hzero, zero_mul] at hpos
    exact (lt_irrefl 0) hpos
  refine ⟨F, hFnum, hFden, fun x hx => ?_⟩
  have hQpos : 0 < eval x Q := by
    by_contra! hnonpos
    let path (t : ℝ) (i : Fin n) := 1 - t + t * x i
    have hc : Continuous path := continuous_pi fun i =>
      (continuous_const.sub continuous_id).add (continuous_id.mul continuous_const)
    have hmem (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : InUnitCube (path t) := by
      intro i
      have hi := hx i
      change 0 ≤ 1 - t + t * x i ∧ 1 - t + t * x i ≤ 1
      exact ⟨add_nonneg (sub_nonneg.mpr ht.2) (mul_nonneg ht.1 hi.1),
        by nlinarith only [mul_nonneg ht.1 (sub_nonneg.mpr hi.2)]⟩
    have hg : Continuous (fun t => eval (path t) Q) := (continuous_eval Q).comp hc
    have hbetween : (0 : ℝ) ∈ Icc (eval (path 1) Q) (eval (path 0) Q) :=
      ⟨by simpa [path] using hnonpos, by simpa [path] using hQ.le⟩
    obtain ⟨t, ht, hz⟩ :=
      intermediate_value_Icc' (by norm_num : (0 : ℝ) ≤ 1) hg.continuousOn hbetween
    exact hnozero (path t) (hmem t ht) hz
  have hFpos : 0 < eval x F := by
    have hpos := hB x hx
    rw [hFden, map_mul] at hpos
    exact pos_of_mul_pos_right hpos hQpos.le
  refine ⟨?_, hQpos, hFpos⟩
  have hnum := hA x hx
  rw [hFnum, map_mul] at hnum
  exact nonneg_of_mul_nonneg_left hnum hFpos

end FivePointEnergy.PaperV4
