module

public import FivePointEnergy.Tasks.G2.Task_G2_N
import FivePointEnergy.PaperV4.LocalAnalysisExact
import FivePointEnergy.PaperV4.CenterCharacteristic
import FivePointEnergy.Tasks.G2.Task_G2_5.Conditional
import FivePointEnergy.Tasks.G2.Task_G2_6.SlackWeights
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.GCongr

/-! Schwartz v4, §3.7: the local Hessian argument for the scaled cubic. -/

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open TaskStatements.G2 Tasks.G2.Task_G2_N
open Tasks.G2.Task_G2_6.SlackWeights (slackWeight slackWeightQ)
open scoped BigOperators

/-- The scaled cubic has the same strict centre margin as the four §5.2 energies. -/
theorem scaledCubicCenterMargin (v : Coordinates) (hv : v ≠ 0) :
    39 * (∑ i : Fin 7, v i^2) <
      3 * (∑ i : Fin 7, ∑ j : Fin 7, v i * mixedPartial ![i,j] cubic tbpCenter * v j) :=
  scaledCubicCenterMargin_via_charpoly v hv

/-- The energy of the cubic in the scaling of §3.7. -/
def scaledCubic (q : Coordinates) : ℝ := 3 * cubic q

private theorem smoothScaledCubic : ContDiff ℝ ⊤ scaledCubic :=
  contDiff_const.mul contDiff_cubic

private theorem partialScaled {m : ℕ} (I : Fin m → Fin 7) (q : Coordinates) :
    mixedPartial I scaledCubic q = 3 * mixedPartial I cubic q := by
  unfold mixedPartial
  change iteratedFDeriv ℝ m ((3 : ℝ) • cubic) q _ = _
  rw [iteratedFDeriv_const_smul_apply (contDiff_cubic.contDiffAt.of_le le_top)]
  rfl

private theorem abs_partialScaled {m : ℕ} (I : Fin m → Fin 7) (q : Coordinates) :
    |mixedPartial I scaledCubic q| = 3 * |mixedPartial I cubic q| := by
  rw [partialScaled, abs_mul, abs_of_nonneg (by norm_num : (0 : ℝ) ≤ 3)]

private def growth (m : ℕ) : ℝ := ∏ j ∈ Finset.range m, (3 * (3 + j) : ℝ)

private theorem term_bound (t : TermData) (ht : t ∈ terms) {m : ℕ}
    (I : Fin m → Fin 7) (q : Coordinates) :
    |mixedPartial I t.fn q| ≤ 2379 * growth m := by
  open Tasks.G2.Task_G2_6.SlackWeights in
  have hdata : Good 3 t.L ∧ slackWeightQ t.L ≤ 2379 := by
    have hN : Good 3 N3 ∧ slackWeightQ N3 ≤ 2379 := ⟨good_N3, by decide +kernel⟩
    have hP : Good 3 P3 ∧ slackWeightQ P3 ≤ 2379 := ⟨good_P3, by decide +kernel⟩
    simp only [terms, List.mem_cons, List.not_mem_nil, or_false] at ht
    rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
      first | exact hN | exact hP
  have hW : slackWeight t.L ≤ 2379 := by
    rw [← Tasks.G2.Task_G2_6.SlackWeights.slackWeightQ_cast]
    exact_mod_cast hdata.2
  unfold TermData.fn
  rw [mixedPartial_sel t.L t.sel (terms_ok t ht).inj I q]
  split
  · rename_i w hw
    obtain ⟨J, -, rfl⟩ := wordLoc_ofFn_some I hw
    have hb := Tasks.G2.Task_G2_6.SlackWeights.abs_mixedPartial_le_slack hdata.1 J
      (Tasks.G2.Task_G2_6.Energy.selMap t.sel q)
    rw [Tasks.G2.Task_G2_4.proof.iteratedCorrect] at hb
    exact hb.trans (mul_le_mul_of_nonneg_right hW (by positivity))
  · simp only [abs_zero]
    unfold growth
    positivity

private theorem global_scaled_bound {m : ℕ} (I : Fin m → Fin 7) (q : Coordinates) :
    |mixedPartial I scaledCubic q| ≤ (30 * 2379) * growth m := by
  have hs : ∀ ts : List TermData, (∀ t ∈ ts, t ∈ terms) →
      |(ts.map fun t => mixedPartial I t.fn q).sum| ≤ ts.length * (2379 * growth m) := by
    intro ts h
    induction ts with
    | nil => simp
    | cons t ts ih =>
      have h₁ := term_bound t (h t (by simp)) I q
      have h₂ := ih (fun u hu => h u (by simp [hu]))
      simp only [List.map_cons, List.sum_cons, List.length_cons, Nat.cast_add, Nat.cast_one,
        add_mul, one_mul]
      exact (abs_add_le _ _).trans (by linarith)
  rw [abs_partialScaled]
  unfold cubic
  rw [mixedPartial_sum_fn]
  have hb := hs terms (fun _ h => h)
  have hn : terms.length = 10 := rfl
  rw [hn] at hb
  norm_num at hb
  linarith

private def cubicCenterBounds : Fin 3 → ℝ :=
  ![12000, (30 * 2379) * growth 5, (30 * 2379) * growth 6]

private theorem cubic_eq_termSum : cubic = Tasks.G2.Task_G2_6.Energy.termSum 3 := by
  open FivePointEnergy.Contracts in
  open Tasks.G2.Task_G2_6.Energy in
  funext q
  rw [← avatarEnergy_G3 q, avatarEnergy, Tasks.G2.Task_G2_1.energy_avatar]
  have hN (i : Fin 4) := northPower_sel 3 i q
  have hP (i j : Fin 4) := pairPower_sel 3 i j q
  simp only [Function.comp_apply] at hN hP
  simp [termSum, hN, hP, G]

private theorem scaledCubic_seventh_of_pairs
    (h : TaskStatements.Numerics.G2.PowerBound 3) :
    ∃ M : ℝ, 0 ≤ M ∧ taylorScale ^ 4 * M / 24 ≤ 3 / 2 ∧
      ∀ (I : Fin 7 → Fin 7) (q : Coordinates), |mixedPartial I scaledCubic q| ≤ M := by
  obtain ⟨M, hM, hpair, hnorth, hscale⟩ := h
  simp only [show (3 : ℕ) ≠ 10 by decide, ite_false] at hscale
  refine ⟨3 * (4 * M), by positivity, ?_, ?_⟩
  · calc
      _ = 3 * (taylorScale ^ 4 * (4 * M) / 24) := by ring
      _ ≤ 3 / 2 := by linarith
  · intro I q
    rw [abs_partialScaled, cubic_eq_termSum]
    exact mul_le_mul_of_nonneg_left
      (Tasks.G2.Task_G2_6.Energy.abs_mixedPartial_termSum_le 3 hM hpair hnorth I q) (by norm_num)

private theorem scaledCubicThirdPartialBound_of_seventh
    {M : ℝ} (hM : 0 ≤ M) (hscale : taylorScale ^ 4 * M / 24 ≤ 3 / 2)
    (hglobal : ∀ (J : Fin 7 → Fin 7) (q : Coordinates), |mixedPartial J scaledCubic q| ≤ M)
    (q : Coordinates) (hq : q ∈ localCube) (I : Fin 3 → Fin 7) :
    |mixedPartial I scaledCubic q| ≤ 83782 := by
  have hμ : ∀ j, 0 ≤ cubicCenterBounds j := by
    intro j
    fin_cases j <;> simp [cubicCenterBounds, growth, Finset.prod_range_succ] <;> norm_num
  have hcenter (j : Fin 3) (J : Fin (j.val + 4) → Fin 7) :
      |mixedPartial J scaledCubic tbpCenter| ≤ cubicCenterBounds j := by
    fin_cases j
    · rw [abs_partialScaled]
      have h := fourth J
      simpa [cubicCenterBounds] using (show 3 * |mixedPartial J cubic tbpCenter| ≤ 12000 by linarith)
    · exact global_scaled_bound J tbpCenter
    · exact global_scaled_bound J tbpCenter
  have ht := lemma57 smoothScaledCubic cubicCenterBounds hμ hM hcenter
    (fun J x _ => hglobal J x) q hq I
  have hc : |mixedPartial I scaledCubic tbpCenter| ≤ 1200 := by
    rw [abs_partialScaled]
    linarith [third I]
  rw [Tasks.G2.Task_G2_5.Conditional.taylorScale_eq] at ht hscale
  simp only [Fin.sum_univ_three, cubicCenterBounds, growth, Finset.prod_range_succ] at ht
  norm_num at ht hscale
  linarith

/-- Taylor's estimate (57) applies to the cubic with the same third-derivative threshold. -/
theorem scaledCubicThirdPartialBound (q : Coordinates) (hq : q ∈ localCube)
    (I : Fin 3 → Fin 7) : |mixedPartial I scaledCubic q| ≤ 83782 := by
  obtain ⟨M, hM, hscale, hglobal⟩ := scaledCubic_seventh_of_pairs
    (lemma56_pair_bound 3 (by decide))
  exact scaledCubicThirdPartialBound_of_seventh hM hscale hglobal q hq I

/-- The cubic Hessian is positive throughout the closed cube by the §5 Taylor argument. -/
theorem cubicHessianPositive_via_paper (q : Coordinates) (hq : q ∈ localCube)
    (v : Coordinates) (hv : v ≠ 0) :
    0 < iteratedFDeriv ℝ 2 cubic q (fun _ => v) := by
  have hc (w : Coordinates) (hw : w ≠ 0) :
      39 * (∑ i : Fin 7, w i ^ 2) <
        ∑ i : Fin 7, ∑ j : Fin 7, w i * mixedPartial ![i, j] scaledCubic tbpCenter * w j := by
    convert scaledCubicCenterMargin w hw using 1
    simp only [partialScaled, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
  have h := LocalAnalysisExact.hessianPositive_of_margin smoothScaledCubic (by norm_num : (0 : ℝ) < 39)
    (by norm_num : (0 : ℝ) ≤ 83782) (by norm_num) hc scaledCubicThirdPartialBound q hq v hv
  change 0 < iteratedFDeriv ℝ 2 ((3 : ℝ) • cubic) q (fun _ => v) at h
  rw [iteratedFDeriv_const_smul_apply (contDiff_cubic.contDiffAt.of_le le_top)] at h
  change 0 < (3 : ℝ) * iteratedFDeriv ℝ 2 cubic q (fun _ => v) at h
  linarith

end FivePointEnergy.PaperV4
