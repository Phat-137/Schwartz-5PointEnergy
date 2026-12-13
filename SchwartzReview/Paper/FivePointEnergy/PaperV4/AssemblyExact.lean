module

public import FivePointEnergy.PaperV4.Assembly
import FivePointEnergy.PaperV4.CriticalDiagonal
import FivePointEnergy.PaperV4.Symmetrization
import FivePointEnergy.Tasks.G0.Task_G0_2
import FivePointEnergy.Tasks.G0.Task_G0_4.Auxiliary
import FivePointEnergy.Tasks.G1.Task_G1_4
import FivePointEnergy.Tasks.G1.Task_G1_10
import FivePointEnergy.Tasks.G4.Task_G4_2
import Mathlib.Tactic.FinCases
import Mathlib.Topology.Order.Basic

@[expose] public section

namespace FivePointEnergy.PaperV4

open Contracts Set
open Tasks.G0.Task_G0_4.Auxiliary

/-- The candidate pyramids in Critical III have representatives in the competing region. -/
theorem criticalPyramid_mem_upsilon {t : ℝ} (ht : t ∈ criticalInterval) :
    axisParameters t t ∈ upsilon := by
  have htlo := ht.1
  have hthi := ht.2
  refine ⟨fun j => ?_, ?_⟩
  · apply (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
    rw [plane_norm_sq, plane_norm_sq]
    fin_cases j <;> norm_num [axisParameters, plane_zero, plane_one]
  · simp only [axisParameters, Matrix.cons_val, Fin.isValue, plane_zero, plane_one,
      mul_zero, true_and]
    repeat' first | linarith | constructor

/-- Symmetrization and Critical I–II reduce a competitor to the TBP comparison or to
a point on the critical diagonal. Equality in the latter reduction fixes the avatar. -/
private theorem compare_on_upsilon (symmetrization : Symmetrization)
    (critical : Theorem39) {s : ℝ}
    (hs : s ∈ Icc (13 : ℝ) sPlus) {p : Parameters} (hp : p ∈ upsilon) :
    energy (riesz s) tbp < avatarEnergy (riesz s) p ∨
      15 < s ∧ ∃ t ∈ criticalInterval, diagonalEnergy s t ≤ avatarEnergy (riesz s) p ∧
        (diagonalEnergy s t = avatarEnergy (riesz s) p → p = axisParameters t t) := by
  obtain ⟨_, ⟨x, hx, y, hy, hparam⟩, _, hsym⟩ := symmetrization p hp
  have hs12 : 12 ≤ s := (by norm_num : (12 : ℝ) ≤ 13).trans hs.1
  obtain ⟨hle, heq⟩ := hsym s hs12
  rw [hparam] at hle heq
  by_cases h15 : s ≤ 15
  · exact Or.inl (lt_of_lt_of_le (critical.lower s ⟨hs.1, h15⟩ x hx y hy) hle)
  have hs15 : 15 < s := lt_of_not_ge h15
  by_cases hx' : x ∈ criticalInterval
  · by_cases hy' : y ∈ criticalInterval
    · by_cases hxy : x = y
      · subst y
        exact Or.inr ⟨hs15, x, hx', hle, fun h => (heq.mp h).symm⟩
      · have h14 : 14 ≤ s := (by norm_num : (14 : ℝ) ≤ 15).trans hs15.le
        have h16 : s ≤ 16 := hs.2.trans (by norm_num [sPlus])
        obtain ⟨ht, hlt⟩ := Tasks.G4.Task_G4_2.proof s ⟨h14, h16⟩ x hx' y hy'
        have hstrict := (hlt hxy).trans_le hle
        exact Or.inr ⟨hs15, diagonalMap x y, ht, hstrict.le, fun h => (hstrict.ne h).elim⟩
    · exact Or.inl ((critical.upper s ⟨hs15.le, hs.2⟩ x hx y hy
        (Or.inr hy')).trans_le hle)
  · exact Or.inl ((critical.upper s ⟨hs15.le, hs.2⟩ x hx y hy
      (Or.inl hx')).trans_le hle)

/-- The diagonal minimum at the transition, recovered from both one-sided signs
by continuity. The first sign is pointwise and the second uses a fixed competitor. -/
theorem diagonal_tie_from_continuity {sStar : ℝ} (hs : sStar ∈ Ioo 15 sPlus)
    (tMin : ℝ → ℝ)
    (hmin : ∀ s ∈ Icc 15 sPlus, tMin s ∈ criticalInterval ∧
      ∀ t ∈ criticalInterval, difference s (tMin s) ≤ difference s t)
    (hcont : ContinuousOn (fun s => difference s (tMin s)) (Icc 15 sPlus))
    (hbelow : ∀ s ∈ Ico 15 sStar, ∀ t ∈ criticalInterval, 0 < difference s t)
    (habove : ∀ s ∈ Ioc sStar sPlus, difference s (tMin sStar) < 0) :
    difference sStar (tMin sStar) = 0 := by
  have hleft : sStar ∈ closure (Ioo (15 : ℝ) sStar) := by
    rw [closure_Ioo hs.1.ne]
    exact ⟨hs.1.le, le_rfl⟩
  have hright : sStar ∈ closure (Ioo sStar sPlus) := by
    rw [closure_Ioo hs.2.ne]
    exact ⟨le_rfl, hs.2.le⟩
  have hcontStar := hcont sStar ⟨hs.1.le, hs.2.le⟩
  have hlo : 0 ≤ difference sStar (tMin sStar) := by
    apply ContinuousWithinAt.closure_le hleft continuousWithinAt_const
      (hcontStar.mono (fun _ h => ⟨h.1.le, (h.2.trans hs.2).le⟩))
    intro s h
    have hs' : s ∈ Icc (15 : ℝ) sPlus := ⟨h.1.le, (h.2.trans hs.2).le⟩
    exact (hbelow s ⟨h.1.le, h.2⟩ _ (hmin s hs').1).le
  have hhi : difference sStar (tMin sStar) ≤ 0 := by
    apply ContinuousWithinAt.closure_le hright
      (hcontStar.mono (fun _ h => ⟨(hs.1.trans h.1).le, h.2.le⟩))
      continuousWithinAt_const
    intro s h
    have hs' : s ∈ Icc (15 : ℝ) sPlus := ⟨(hs.1.trans h.1).le, h.2.le⟩
    exact ((hmin s hs').2 _ (hmin sStar ⟨hs.1.le, hs.2.le⟩).1).trans (habove s ⟨h.1, h.2.le⟩).le
  exact hhi.antisymm hlo

/-- The three comparisons on the competing region in Corollary 3.11. -/
def CompetingPhase : Prop :=
    ∃ sStar ∈ Ioo (15 : ℝ) sPlus, ∃ tMin : ℝ → ℝ,
      (∀ s ∈ Ico (13 : ℝ) sStar, ∀ p ∈ upsilon,
        energy (riesz s) tbp < avatarEnergy (riesz s) p) ∧
      (tMin sStar ∈ criticalInterval ∧ axisParameters (tMin sStar) (tMin sStar) ∈ upsilon ∧
        diagonalEnergy sStar (tMin sStar) = energy (riesz sStar) tbp ∧
        ∀ p ∈ upsilon, diagonalEnergy sStar (tMin sStar) ≤ avatarEnergy (riesz sStar) p ∧
          (diagonalEnergy sStar (tMin sStar) = avatarEnergy (riesz sStar) p ↔
            p = axisParameters (tMin sStar) (tMin sStar))) ∧
      (∀ s ∈ Ioc sStar sPlus, tMin s ∈ criticalInterval ∧
        axisParameters (tMin s) (tMin s) ∈ upsilon ∧ diagonalEnergy s (tMin s) < energy (riesz s) tbp ∧
        ∀ p ∈ upsilon, diagonalEnergy s (tMin s) ≤ avatarEnergy (riesz s) p ∧
          (diagonalEnergy s (tMin s) = avatarEnergy (riesz s) p ↔
            p = axisParameters (tMin s) (tMin s)))

/-- Corollary 3.11 with the symmetrization proof supplied as an interface. -/
theorem corollary311_region_from_symmetrization (symmetrization : Symmetrization)
    (critical : Theorem39) : CompetingPhase := by
  obtain ⟨sStar, hsStar, tMin, hminimum, hcont, _, _, hbelow, habove⟩ :=
    criticalIII_from_C31 (criticalII_iff.mpr critical)
  have htie := diagonal_tie_from_continuity hsStar tMin
    (fun s hs => ⟨(hminimum s hs).1, fun t ht => ((hminimum s hs).2 t ht).1⟩)
    hcont hbelow habove
  have hminimum_region {s : ℝ} (hs : s ∈ Icc (15 : ℝ) sPlus)
      (hTBP : diagonalEnergy s (tMin s) ≤ energy (riesz s) tbp) :
      ∀ p ∈ upsilon, diagonalEnergy s (tMin s) ≤ avatarEnergy (riesz s) p ∧
        (diagonalEnergy s (tMin s) = avatarEnergy (riesz s) p ↔
          p = axisParameters (tMin s) (tMin s)) := by
    intro p hp
    have hregion := compare_on_upsilon symmetrization critical
      ⟨(by norm_num : (13 : ℝ) ≤ 15).trans hs.1, hs.2⟩ hp
    rcases hregion with hlt | ⟨_, t, ht, hle, hfixed⟩
    · have hstrict := hTBP.trans_lt hlt
      exact ⟨hstrict.le, fun h => (hstrict.ne h).elim, fun h => h ▸ rfl⟩
    · have hdiag := (hminimum s hs).2 t ht
      have h1 : diagonalEnergy s (tMin s) ≤ diagonalEnergy s t :=
        (sub_le_sub_iff_right _).mp hdiag.1
      refine ⟨h1.trans hle, ?_⟩
      constructor
      · intro he
        have h2 := h1.antisymm (hle.trans_eq he.symm)
        have ht' : t = tMin s := hdiag.2.mp (congrArg (fun u : ℝ => u - energy (riesz s) tbp) h2)
        rw [← ht']
        exact hfixed (hle.antisymm (he.symm.le.trans h1))
      · rintro rfl
        rfl
  have hsStar' : sStar ∈ Icc (15 : ℝ) sPlus := ⟨hsStar.1.le, hsStar.2.le⟩
  have htie' : diagonalEnergy sStar (tMin sStar) = energy (riesz sStar) tbp :=
    sub_eq_zero.mp htie
  have htStar := (hminimum sStar hsStar').1
  refine ⟨sStar, hsStar, tMin, ?_,
    ⟨htStar, criticalPyramid_mem_upsilon htStar, htie', hminimum_region hsStar' htie'.le⟩, ?_⟩
  · intro s hs p hp
    rcases compare_on_upsilon symmetrization critical ⟨hs.1, hs.2.le.trans hsStar.2.le⟩ hp with
      hlt | ⟨h15, t, ht, hle, _⟩
    · exact hlt
    · exact (sub_pos.mp (hbelow s ⟨h15.le, hs.2⟩ t ht)).trans_le hle
  · intro s hs
    have hs' : s ∈ Icc (15 : ℝ) sPlus := ⟨hsStar.1.le.trans hs.1.le, hs.2⟩
    have hlt := sub_neg.mp
      (((hminimum s hs').2 _ (hminimum sStar hsStar').1).1.trans_lt (habove s hs))
    have ht := (hminimum s hs').1
    exact ⟨ht, criticalPyramid_mem_upsilon ht, hlt, hminimum_region hs' hlt.le⟩

/-- Corollary 3.11, with the reference TBP and the competing configurations in Υ. -/
theorem corollary311_region (critical : Theorem39) : CompetingPhase :=
  corollary311_region_from_symmetrization symmetrization_of_paper_stages critical

/-- A configuration has a representative in the prescribed set of planar avatars. -/
def HasAvatarIn (region : Set Parameters) (X : Config 5) : Prop :=
  ∃ p ∈ region, Congruent X (avatar p)

/-- A minimum among the valid configurations with a representative in the same region. -/
def MinimizesAmong (region : Set Parameters) (F : ℝ → ℝ) (X : Config 5) : Prop :=
  Valid X ∧ HasAvatarIn region X ∧
    ∀ Y : Config 5, Valid Y → HasAvatarIn region Y → energy F X ≤ energy F Y

/-- The TBP is the unique minimizing class in a region. -/
def UniqueTBPAmong (region : Set Parameters) (F : ℝ → ℝ) : Prop :=
  ∀ X : Config 5, MinimizesAmong region F X ↔ Congruent X tbp

private theorem uniqueTBPAmong_of_strict {region : Set Parameters} {F : ℝ → ℝ}
    (htbp : HasAvatarIn region tbp)
    (hstrict : ∀ X : Config 5, Valid X → HasAvatarIn region X → ¬ Congruent X tbp →
      energy F tbp < energy F X) :
    UniqueTBPAmong region F := by
  intro X
  constructor
  · rintro ⟨hX, hrep, hmin⟩
    by_contra h
    exact ((hstrict X hX hrep h).not_ge (hmin tbp tbp_valid htbp))
  · intro hX
    obtain ⟨p, hp, h⟩ := htbp
    refine ⟨(valid_congruent hX).mpr tbp_valid,
      ⟨p, hp, Tasks.G0.Task_G0_2.congruent_trans hX h⟩, ?_⟩
    intro Y hY hrep
    rw [energy_congruent F hX]
    by_cases hYtbp : Congruent Y tbp
    · exact (energy_congruent F hYtbp).symm.le
    · exact (hstrict Y hY hrep hYtbp).le

/-- Corollary 3.6. For the whole positive exponent interval ending at `sPlus`,
the TBP is the unique minimizer among valid configurations represented in `omega0`. -/
theorem corollary36 (s : ℝ) (hs : s ∈ Ioc (0 : ℝ) sPlus) :
    UniqueTBPAmong omega0 (riesz s) := by
  have hc : tbpCenter ∈ localCube := by
    intro i
    simp
  have hT : HasAvatarIn omega0 tbp := by
    refine ⟨fromCoordinates tbpCenter, ⟨tbpCenter, hc, rfl⟩, ?_⟩
    rw [avatar_tbpCenter]
    exact ⟨LinearIsometryEquiv.refl ℝ E3, Equiv.refl _, fun _ => rfl⟩
  apply uniqueTBPAmong_of_strict hT
  rintro X hX ⟨p, hp, hxp⟩ hne
  rw [energy_congruent _ hxp]
  exact Tasks.PaperAssembly.local_riesz corollary35 Tasks.G1.Task_G1_4.closedProof
    hp (ne_center hne hxp) ((valid_congruent hxp).mp hX) hs

/-- Corollary 3.13 with the paper's two sets of allowed representatives. -/
structure Corollary313Regions : Prop where
  quartic : UniqueTBPAmong omega (G 4)
  shiftedQuintic : UniqueTBPAmong omega Auxiliary.g5Flat.potential
  quintic : UniqueTBPAmong omega (G 5)
  sextic : UniqueTBPAmong omega (G 6)
  doublySharpDecic : UniqueTBPAmong omega Auxiliary.g10SharpSharp.potential
  sharpDecic : UniqueTBPAmong (omega \ upsilon) Auxiliary.g10Sharp.potential

/-- The regional auxiliary comparisons use Corollary 3.5 and the five bounds of 3.12. -/
theorem corollary313_regions (calculation : Theorem312) : Corollary313Regions := by
  let K := TaskStatements.G6.calculation_of_comparisons
    calculation.quartic calculation.shiftedQuintic calculation.sextic
    calculation.sharpComparison calculation.doublySharpDecic
  have hlocal (a : Auxiliary) (ha : CalculationDomain a = omega \ omega0)
      (X : Config 5) (hrep : HasAvatarIn omega X) (hne : ¬ Congruent X tbp) :
      energy a.potential tbp < energy a.potential X := by
    obtain ⟨p, hp, hxp⟩ := hrep
    exact lt_of_rep hxp (reps_of_domain a ha corollary35 K p hp (ne_center hne hxp))
  obtain ⟨p, hp, h⟩ := theorem32 .g4 tbp tbp_valid le_rfl
  have ht_out : p ∉ upsilon := by
    intro hpU
    apply (lt_irrefl (energy Auxiliary.g10SharpSharp.potential tbp))
    simpa only [avatarEnergy, ← energy_congruent _ h] using calculation.doublySharpDecic p hpU
  have hT : HasAvatarIn omega tbp := ⟨p, hp, h⟩
  have hTout : HasAvatarIn (omega \ upsilon) tbp := ⟨p, ⟨hp, ht_out⟩, h⟩
  have h5 (X : Config 5) (hrep : HasAvatarIn omega X) (hne : ¬ Congruent X tbp) :
      energy Auxiliary.g5.potential tbp < energy Auxiliary.g5.potential X := by
    rw [energy_g5, energy_g5]
    linarith [hlocal .g5Flat rfl X hrep hne, energy_G1_tbp_le X]
  have hsharp (X : Config 5) (hrep : HasAvatarIn (omega \ upsilon) X)
      (hne : ¬ Congruent X tbp) :
      energy Auxiliary.g10Sharp.potential tbp < energy Auxiliary.g10Sharp.potential X := by
    obtain ⟨q, ⟨hq, hqu⟩, hxq⟩ := hrep
    exact lt_of_rep hxq (sharp_rep corollary35 K hq hqu (ne_center hne hxq))
  have hsharpSharp (X : Config 5) (hrep : HasAvatarIn omega X) (hne : ¬ Congruent X tbp) :
      energy Auxiliary.g10SharpSharp.potential tbp < energy Auxiliary.g10SharpSharp.potential X := by
    obtain ⟨q, hq, hxq⟩ := hrep
    by_cases hqu : q ∈ upsilon
    · exact lt_of_rep hxq (calculation.doublySharpDecic q hqu)
    · rw [energy_g10SharpSharp, energy_g10SharpSharp]
      linarith [hsharp X ⟨q, ⟨hq, hqu⟩, hxq⟩ hne, h5 X ⟨q, hq, hxq⟩ hne,
        (Tasks.G1.Task_G1_10.proof X).1]
  exact ⟨uniqueTBPAmong_of_strict hT (fun X _ => hlocal .g4 rfl X),
    uniqueTBPAmong_of_strict hT (fun X _ => hlocal .g5Flat rfl X),
    uniqueTBPAmong_of_strict hT (fun X _ => h5 X),
    uniqueTBPAmong_of_strict hT (fun X _ => hlocal .g6 rfl X),
    uniqueTBPAmong_of_strict hT (fun X _ => hsharpSharp X),
    uniqueTBPAmong_of_strict hTout (fun X _ => hsharp X)⟩

end FivePointEnergy.PaperV4
