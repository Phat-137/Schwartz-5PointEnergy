module

public import FivePointEnergy.Tasks.G6.Batch
import FivePointEnergy.Tasks.G6.PairTangent
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! The A root whose four finite sphere points lie in a common closed octant. -/

open scoped BigOperators

namespace FivePointEnergy.Tasks.G6.FirstOctant

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6

private theorem norm_sum_sq_lower (X : Config 4)
    (hx : ∀ i, 0 ≤ (X i : E3) 0) (hy : ∀ i, 0 ≤ (X i : E3) 1)
    (hz : ∀ i, (X i : E3) 2 ≤ 0) :
    (16 / 3 : ℝ) ≤ ‖∑ i, (X i : E3)‖ ^ 2 := by
  let a (i : Fin 4) := (X i : E3) 0
  let b (i : Fin 4) := (X i : E3) 1
  let c (i : Fin 4) := -(X i : E3) 2
  have hunit (i : Fin 4) : a i ^ 2 + b i ^ 2 + c i ^ 2 = 1 := by
    have h := SphericalGeometry.norm_sq_coordinates (X i : E3)
    rw [SphericalGeometry.sphere_norm (X i)] at h
    dsimp [a, b, c]
    nlinarith only [h]
  have hone (i : Fin 4) : 1 ≤ a i + b i + c i := by
    have ha : 0 ≤ a i := hx i
    have hb : 0 ≤ b i := hy i
    have hc : 0 ≤ c i := neg_nonneg.mpr (hz i)
    have hs : 0 ≤ a i + b i + c i := by positivity
    have hsq : (1 : ℝ) ^ 2 ≤ (a i + b i + c i) ^ 2 := by
      nlinarith only [hunit i, mul_nonneg ha hb, mul_nonneg ha hc, mul_nonneg hb hc]
    exact (pow_le_pow_iff_left₀ (by norm_num : (0 : ℝ) ≤ 1) hs (by decide : 2 ≠ 0)).mp hsq
  let A := ∑ i, a i
  let B := ∑ i, b i
  let C := ∑ i, c i
  have hsum : 4 ≤ A + B + C := by
    simpa [A, B, C, Finset.sum_add_distrib] using
      (Finset.sum_le_sum fun i (_ : i ∈ (Finset.univ : Finset (Fin 4))) => hone i)
  have hsq : (4 : ℝ) ^ 2 ≤ (A + B + C) ^ 2 := pow_le_pow_left₀ (by norm_num) hsum 2
  have hlower : (16 / 3 : ℝ) ≤ A ^ 2 + B ^ 2 + C ^ 2 := by
    nlinarith only [hsq, sq_nonneg (A - B), sq_nonneg (A - C), sq_nonneg (B - C)]
  rw [SphericalGeometry.norm_sq_coordinates]
  convert hlower using 1
  simp [A, B, C, a, b, c, Fin.sum_univ_four, PiLp.add_apply]
  ring

private theorem energy_north_split (F : ℝ → ℝ) (q : Parameters) :
    energy F (avatar q) = energy F (fun i : Fin 4 => inverseStereo (q i)) +
      ∑ i : Fin 4, F (chordSq (inverseStereo (q i)) northPole) := by
  have hlast (j : Fin 5) : ¬ Fin.last 4 < j := not_lt_of_ge (Fin.le_last j)
  have hcast (i j : Fin 4) : i.castSucc < j.castSucc ↔ i < j := Iff.rfl
  unfold energy
  rw [Fin.sum_univ_castSucc]
  simp only [hlast, ite_false, Finset.sum_const_zero, add_zero]
  rw [← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Fin.sum_univ_castSucc]
  simp only [hcast, Fin.castSucc_lt_last, ite_true, avatar_castSucc, avatar_last]

private theorem six_lower (p : PotentialId) (X : Config 4) (h : (40 / 3 : ℝ) ≤ energy (G 1) X) :
    PairTangent.slope p (20 / 9) * (40 / 3) - 6 * PairTangent.offset p (20 / 9) ≤ energy p.potential X := by
  have hs : 0 ≤ PairTangent.slope p (20 / 9) := by cases p <;> norm_num [PairTangent.slope]
  have hsum :
      (∑ i : Fin 4, ∑ j : Fin 4, if i < j then
        PairTangent.slope p (20 / 9) * G 1 (chordSq (X i) (X j)) - PairTangent.offset p (20 / 9) else 0) ≤
        energy p.potential X := by
    unfold energy
    refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
    by_cases hij : i < j
    · simp only [hij, ite_true, G, pow_one]
      have ht := PairTangent.tangent p (by norm_num : (0 : ℝ) ≤ 20 / 9)
        (sub_nonneg.mpr (chordSq_le_four (X i) (X j)))
      simpa only [sub_sub_cancel] using ht
    · simp [hij]
  have hsplits (i j : Fin 4) :
      (if i < j then PairTangent.slope p (20 / 9) * G 1 (chordSq (X i) (X j)) - PairTangent.offset p (20 / 9) else 0) =
        PairTangent.slope p (20 / 9) * (if i < j then G 1 (chordSq (X i) (X j)) else 0) -
          (if i < j then PairTangent.offset p (20 / 9) else 0) := by split <;> simp
  have hcount (r : ℝ) : (∑ i : Fin 4, ∑ j : Fin 4, if i < j then r else 0) = 6 * r := by
    have count : (∑ i : Fin 4, ∑ j : Fin 4, if i < j then (1 : ℕ) else 0) = 6 := by
      decide +kernel
    have countR : (∑ i : Fin 4, ∑ j : Fin 4, if i < j then (1 : ℝ) else 0) = 6 := by
      exact_mod_cast count
    calc
      _ = r * (∑ i : Fin 4, ∑ j : Fin 4, if i < j then (1 : ℝ) else 0) := by
        simp only [Finset.mul_sum]
        refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
        by_cases hij : i < j <;> simp [hij]
      _ = _ := by rw [countR, mul_comm]
  have heq :
      PairTangent.slope p (20 / 9) * energy (G 1) X - 6 * PairTangent.offset p (20 / 9) =
        ∑ i : Fin 4, ∑ j : Fin 4, if i < j then
          PairTangent.slope p (20 / 9) * G 1 (chordSq (X i) (X j)) -
          PairTangent.offset p (20 / 9) else 0 := by
    rw [← hcount (PairTangent.offset p (20 / 9))]
    unfold energy
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.mul_sum, ← Finset.sum_sub_distrib]
    exact Finset.sum_congr rfl fun j _ => (hsplits i j).symm
  rw [← heq] at hsum
  linarith only [hsum, mul_le_mul_of_nonneg_left h hs]

private noncomputable def poleAt : PotentialId → ℝ
  | .g5Flat => 3 / 2
  | _ => 0

private theorem pole_lower (p : PotentialId) (x : UnitSphere) :
    -PairTangent.offset p (poleAt p) ≤ p.potential (chordSq x northPole) := by
  have hb : 0 ≤ poleAt p := by cases p <;> norm_num [poleAt]
  have hs : 0 ≤ PairTangent.slope p (poleAt p) := by cases p <;> norm_num [poleAt, PairTangent.slope]
  have hu := sub_nonneg.mpr (chordSq_le_four x northPole)
  have ht := PairTangent.tangent p hb hu
  rw [sub_sub_cancel] at ht
  linarith only [ht, mul_nonneg hs hu]

/-- Four finite points in the same lower octant give strict energy comparison. -/
theorem energy_gt (p : PotentialId) (q : Parameters)
    (hx : ∀ i, 0 ≤ q i 0) (hy : ∀ i, 0 ≤ q i 1) (hn : ∀ i, ‖q i‖ ≤ 1) :
    energy p.potential tbp < Contracts.avatarEnergy p.potential q := by
  let X : Config 4 := fun i => inverseStereo (q i)
  have hlo : (16 / 3 : ℝ) ≤ ‖∑ i, (X i : E3)‖ ^ 2 := by
    apply norm_sum_sq_lower
    · intro i
      dsimp [X]
      rw [inverseStereo_coord_zero]
      exact div_nonneg (by linarith only [hx i]) (by positivity)
    · intro i
      dsimp [X]
      rw [inverseStereo_coord_one]
      exact div_nonneg (by linarith only [hy i]) (by positivity)
    · intro i
      dsimp [X]
      rw [inverseStereo_coord_two, sub_nonpos, le_div_iff₀ (by positivity)]
      have hsq := pow_le_pow_left₀ (norm_nonneg (q i)) (hn i) 2
      linarith only [hsq]
  have hlin : (40 / 3 : ℝ) ≤ energy (G 1) X := by
    rw [energy_G1_eq]
    norm_num
    linarith only [hlo]
  have hsix := six_lower p X hlin
  have hpole : (∑ _ : Fin 4, -PairTangent.offset p (poleAt p)) ≤
      ∑ i : Fin 4, p.potential (chordSq (X i) northPole) :=
    Finset.sum_le_sum fun i _ => pole_lower p (X i)
  norm_num [Finset.sum_const] at hpole
  have hnum : energy p.potential tbp <
      PairTangent.slope p (20 / 9) * (40 / 3) - 6 * PairTangent.offset p (20 / 9) - 4 * PairTangent.offset p (poleAt p) := by
    cases p <;> norm_num [PotentialId.tbpEnergy_eq, PairTangent.slope, PairTangent.offset, poleAt]
  unfold Contracts.avatarEnergy
  rw [energy_north_split]
  change _ < energy p.potential X + ∑ i : Fin 4, p.potential (chordSq (X i) northPole)
  linarith only [hnum, hsix, hpole]

private def paths : List (List (Fin 4)) := [[0, 2, 0, 2, 0, 2, 0]]

private def check (b : Block) : Bool := decide ((b 0).xhi ≤ 1 ∧
    ∀ i : Fin 4, 0 ≤ (b i).xlo ∧ 0 ≤ (b i).ylo)

private theorem check_sound (p : PotentialId) (b : Block) (hc : check b = true) :
    StrictOnBlock p b := by
  unfold check at hc
  obtain ⟨hu, hs⟩ := of_decide_eq_true hc
  intro x hbox hdom
  let q := parametersOf x
  have hΩ := Task_G6_4.domain_subset_omegaStar p hdom
  have hx (i : Fin 4) : 0 ≤ q i 0 := (show (0 : ℝ) ≤ (b i).xlo by exact_mod_cast (hs i).1).trans (hbox i).1
  have hy (i : Fin 4) : 0 ≤ q i 1 := (show (0 : ℝ) ≤ (b i).ylo by exact_mod_cast (hs i).2).trans (hbox i).2.2.1
  have h0 : ‖q 0‖ ≤ 1 := by
    have hb : q 0 0 ≤ 1 := (hbox 0).2.1.trans (by exact_mod_cast hu)
    have hflat : q 0 1 = 0 := hΩ.2.2.2.2.2.2.2
    have hsquare : ‖q 0‖ ^ 2 = (q 0 0) ^ 2 := by rw [plane_norm_sq, hflat]; ring
    have hsq := pow_le_pow_left₀ (hx 0) hb 2
    rw [← hsquare] at hsq
    exact (pow_le_pow_iff_left₀ (norm_nonneg _) (by norm_num : (0 : ℝ) ≤ 1) (by decide : 2 ≠ 0)).mp hsq
  have hn (i : Fin 4) : ‖q i‖ ≤ 1 := Fin.cases h0 (fun j => (hΩ.2.1 j).1.trans h0) i
  exact energy_gt p q hx hy hn

/-- Analytic energy proof on the complete registered root of the ordinary mother tree. -/
public theorem comparison (p : PotentialId) : BatchComparison p initial [[0, 2, 0, 2, 0, 2, 0]] := by
  have h : checkBatch (fun (_ : Unit) b => check b) initial
      (paths.map fun path => (path, ())) = true := by decide +kernel
  simpa only [List.map_map, Function.comp_def, List.map_id', paths] using
    (batchComparison_of_check (fun _ b hc => check_sound p b hc) h)

end FivePointEnergy.Tasks.G6.FirstOctant
