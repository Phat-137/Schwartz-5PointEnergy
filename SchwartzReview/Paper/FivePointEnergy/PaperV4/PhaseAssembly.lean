module

public import FivePointEnergy.PaperV4.AssemblyExact
import FivePointEnergy.Tasks.G0.Task_G0_1
import FivePointEnergy.Tasks.G0.Task_G0_2
import FivePointEnergy.Tasks.G0.Task_G0_4.Auxiliary
import FivePointEnergy.Tasks.G0.Task_G0_N_A.Assembly
import FivePointEnergy.Contracts.EndgameBridge
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity

@[expose] public section

namespace FivePointEnergy.PaperV4

open Contracts Set
open Tasks.G0.Task_G0_4.Auxiliary (ne_center)
open Tasks.G0.Task_G0_N_A.Assembly (minimizes_iff_of_globalStrict)

private theorem cong_refl (X : Config 5) : Congruent X X :=
  ⟨LinearIsometryEquiv.refl ℝ E3, Equiv.refl _, fun _ => rfl⟩

private theorem strict_of_uniqueTBPAmong {region : Set Parameters} {F : ℝ → ℝ}
    (h : UniqueTBPAmong region F) {X : Config 5} (hX : Valid X)
    (hrep : HasAvatarIn region X) (hne : ¬ Congruent X tbp) :
    energy F tbp < energy F X := by
  have htbp := (h tbp).mpr (cong_refl tbp)
  apply lt_of_not_ge
  intro hle
  exact hne ((h X).mp ⟨hX, hrep, fun Y hY hp => hle.trans (htbp.2.2 Y hY hp)⟩)

/-- Both parts of (23), in the order (avatar, exponent). The two parts share
the exponent 13, with each part retaining its own region of avatars. -/
theorem equation23 (hI : Interpolation) (hA : Corollary313Regions)
    {p : Parameters} {s : ℝ}
    (hp : (p, s) ∈ ((omega \ omega0) ×ˢ Ioc (0 : ℝ) 13) ∪
      (((omega \ omega0) \ upsilon) ×ˢ Icc (13 : ℝ) sPlus))
    (hvalid : Valid (avatar p)) (hne : ¬ Congruent (avatar p) tbp) :
    energy (riesz s) tbp < avatarEnergy (riesz s) p := by
  rcases hp with hlo | hhi
  · have hrep : HasAvatarIn omega (avatar p) := ⟨p, hlo.1.1, cong_refl _⟩
    exact Tasks.PaperAssembly.interpolation_low hI s hlo.2 _ hvalid
      (strict_of_uniqueTBPAmong hA.quartic hvalid hrep hne)
      (strict_of_uniqueTBPAmong hA.quintic hvalid hrep hne)
      (strict_of_uniqueTBPAmong hA.sextic hvalid hrep hne)
      (strict_of_uniqueTBPAmong hA.doublySharpDecic hvalid hrep hne)
  · have hrep : HasAvatarIn omega (avatar p) := ⟨p, hhi.1.1.1, cong_refl _⟩
    have hrep' : HasAvatarIn (omega \ upsilon) (avatar p) := ⟨p, ⟨hhi.1.1.1, hhi.1.2⟩, cong_refl _⟩
    exact Tasks.PaperAssembly.interpolation_high hI s hhi.2 _ hvalid
      (strict_of_uniqueTBPAmong hA.shiftedQuintic hvalid hrep hne)
      (strict_of_uniqueTBPAmong hA.sharpDecic hvalid hrep' hne)

private theorem strict_or_competes (hI : Interpolation) (hA : Corollary313Regions)
    {X : Config 5} (hX : Valid X) (hne : ¬ Congruent X tbp)
    {s : ℝ} (hs : s ∈ Ioc (0 : ℝ) sPlus) :
    energy (riesz s) tbp < energy (riesz s) X ∨ 13 < s ∧ HasAvatarIn upsilon X := by
  by_cases h : HasAvatarIn omega X
  · obtain ⟨p, hp, hcong⟩ := h
    have hv := (valid_congruent hcong).mp hX
    have hn : ¬ Congruent (avatar p) tbp :=
      fun he => hne (Tasks.G0.Task_G0_2.congruent_trans hcong he)
    by_cases hlocal : p ∈ omega0
    · left
      rw [energy_congruent _ hcong]
      exact Tasks.PaperAssembly.local_riesz corollary35 hI hlocal (ne_center hne hcong) hv hs
    by_cases hlo : s ≤ 13
    · left
      rw [energy_congruent _ hcong]
      exact equation23 hI hA (Or.inl ⟨⟨hp, hlocal⟩, ⟨hs.1, hlo⟩⟩) hv hn
    · by_cases hcomp : p ∈ upsilon
      · exact Or.inr ⟨lt_of_not_ge hlo, p, hcomp, hcong⟩
      · left
        rw [energy_congruent _ hcong]
        exact equation23 hI hA (Or.inr ⟨⟨⟨hp, hlocal⟩, hcomp⟩, ⟨le_of_not_ge hlo, hs.2⟩⟩) hv hn
  · exact Or.inl (Tasks.PaperAssembly.outside_omega theorem32 hI hX h hs)

/-- The energy of a fixed valid configuration is continuous in the positive
Riesz exponent, with the distances bounded away from zero by distinctness. -/
theorem rieszEnergy_continuousInExponent {X : Config 5} (hX : Valid X) :
    ContinuousOn (fun s => energy (riesz s) X) (Ioi (0 : ℝ)) := by
  unfold energy
  refine continuousOn_finsetSum _ fun i _ => continuousOn_finsetSum _ fun j _ => ?_
  split_ifs with hij
  · have hd := (chordSq_pos (hX.ne (ne_of_lt hij))).ne'
    have hc : Continuous (fun s : ℝ => chordSq (X i) (X j) ^ (-s / 2)) :=
      continuous_const.rpow (continuous_id.neg.div_const 2) (fun _ => Or.inl hd)
    apply hc.continuousOn.congr
    intro s hs
    simp [riesz, show 0 < s from hs]
  · exact continuousOn_const

/-- The inequality defining TBP minimality extends to the transition by
continuity in the exponent for each individual comparison configuration. -/
theorem tbp_minimum_from_left {sStar : ℝ} (hstar : 0 < sStar)
    (hbelow : ∀ s ∈ Ioo (0 : ℝ) sStar, Minimizes (riesz s) tbp) :
    Minimizes (riesz sStar) tbp := by
  refine ⟨tbp_valid, fun X hX => ?_⟩
  have hcl : sStar ∈ closure (Ioo (0 : ℝ) sStar) := by
    rw [closure_Ioo hstar.ne]
    exact ⟨hstar.le, le_rfl⟩
  have sub : Ioo (0 : ℝ) sStar ⊆ Ioi 0 := fun _ h => h.1
  exact ContinuousWithinAt.closure_le hcl
    ((rieszEnergy_continuousInExponent tbp_valid sStar hstar).mono sub)
    ((rieszEnergy_continuousInExponent hX sStar hstar).mono sub)
    (fun s hs => (hbelow s hs).2 X hX)

private theorem energy_profile
    (hI : Interpolation) (hA : Corollary313Regions)
    {s t : ℝ} (hs : s ∈ Ioc (0 : ℝ) sPlus)
    (htbp : diagonalEnergy s t ≤ energy (riesz s) tbp)
    (hregion : ∀ p ∈ upsilon, diagonalEnergy s t ≤ avatarEnergy (riesz s) p ∧
      (diagonalEnergy s t = avatarEnergy (riesz s) p ↔ p = axisParameters t t))
    {X : Config 5} (hX : Valid X) :
    diagonalEnergy s t ≤ energy (riesz s) X ∧
      (diagonalEnergy s t = energy (riesz s) X ↔
        Congruent X (pyramid t) ∨
          Congruent X tbp ∧ diagonalEnergy s t = energy (riesz s) tbp) := by
  have hforward : diagonalEnergy s t ≤ energy (riesz s) X ∧
      (diagonalEnergy s t = energy (riesz s) X →
        Congruent X (pyramid t) ∨
          Congruent X tbp ∧ diagonalEnergy s t = energy (riesz s) tbp) := by
    by_cases h : Congruent X tbp
    · rw [energy_congruent _ h]
      exact ⟨htbp, fun he => Or.inr ⟨h, he⟩⟩
    rcases strict_or_competes hI hA hX h hs with hlt | ⟨_, p, hp, hc⟩
    · have hh := htbp.trans_lt hlt
      exact ⟨hh.le, fun he => (hh.ne he).elim⟩
    · rw [energy_congruent _ hc]
      obtain ⟨hle, heq⟩ := hregion p hp
      refine ⟨hle, fun he => Or.inl ?_⟩
      change Congruent X (avatar (axisParameters t t))
      rw [← heq.mp he]
      exact hc
  refine ⟨hforward.1, ⟨hforward.2, ?_⟩⟩
  rintro (h | ⟨h, he⟩)
  · exact (energy_congruent _ h).symm
  · rwa [energy_congruent _ h]

private theorem pyramid_pos {t : ℝ} (ht : t ∈ criticalInterval) : 0 < t :=
  (by norm_num : (0 : ℝ) < 55 / 64).trans_le ht.1

private theorem pyramid_isPyramid {t : ℝ} (ht : t ∈ criticalInterval) : isPyramid (pyramid t) :=
  ⟨t, pyramid_pos ht, cong_refl _⟩

private theorem is_minimum_iff_energy_eq {F : ℝ → ℝ} {X P : Config 5}
    (hP : Minimizes F P) (hX : Valid X) : Minimizes F X ↔ energy F P = energy F X := by
  constructor
  · intro h
    exact (hP.2 _ hX).antisymm (h.2 _ hP.1)
  · intro h
    exact ⟨hX, fun Y hY => h.symm.trans_le (hP.2 Y hY)⟩

/-- Assemble the phase transition from the local, competing and exterior
comparisons, retaining the diagonal tie at the same parameter. -/
theorem phaseTransition_and_tie_from_regions (hI : Interpolation)
    (hA : Corollary313Regions) (hU : CompetingPhase) :
    ∃ s, PhaseTransitionAt s ∧ ∃ t ∈ criticalInterval, difference s t = 0 := by
  obtain ⟨sStar, hstar, tMin, hbefore, hat, hafter⟩ := hU
  have hsStarPos : 0 < sStar := (by norm_num : (0 : ℝ) < 15).trans hstar.1
  have hbelow (s : ℝ) (hs : s ∈ Ioo 0 sStar) :
      ∀ X, Minimizes (riesz s) X ↔ Congruent X tbp := by
    apply minimizes_iff_of_globalStrict
    intro X hX hne
    rcases strict_or_competes hI hA hX hne ⟨hs.1, (hs.2.trans hstar.2).le⟩ with
      hlt | ⟨hs13, p, hp, hcong⟩
    · exact hlt
    · rw [energy_congruent _ hcong]
      exact hbefore s ⟨hs13.le, hs.2⟩ p hp
  obtain ⟨ht, _, htie, hcomp⟩ := hat
  have htbp := tbp_minimum_from_left hsStarPos (fun s hs => (hbelow s hs tbp).mpr (cong_refl _))
  have hp_valid := pyramid_valid_of_pos (pyramid_pos ht)
  have hp_min : Minimizes (riesz sStar) (pyramid (tMin sStar)) :=
    ⟨hp_valid, fun Y hY => htie.trans_le (htbp.2 Y hY)⟩
  refine ⟨sStar, ⟨hstar, fun s X hs hlt => hbelow s ⟨hs, hlt⟩ X, ?_, ?_⟩,
    tMin sStar, ht, sub_eq_zero.mpr htie⟩
  · refine ⟨pyramid (tMin sStar), hp_valid, pyramid_isPyramid ht,
      Tasks.G0.Task_G0_1.proof.pyramidNotTBP _ ht, fun X => ?_⟩
    by_cases hX : Valid X
    · have h := (energy_profile hI hA ⟨hsStarPos, hstar.2.le⟩ htie.le hcomp hX).2
      rw [is_minimum_iff_energy_eq hp_min hX]
      constructor
      · intro he
        rcases h.mp he with hP | ⟨hT, _⟩
        · exact Or.inr hP
        · exact Or.inl hT
      · rintro (hT | hP)
        · exact h.mpr (Or.inr ⟨hT, htie⟩)
        · exact h.mpr (Or.inl hP)
    · refine ⟨fun h => (hX h.1).elim, ?_⟩
      rintro (h | h)
      · exact (hX ((valid_congruent h).mpr tbp_valid)).elim
      · exact (hX ((valid_congruent h).mpr hp_valid)).elim
  · intro s hs
    obtain ⟨ht', _, hlt, hc⟩ := hafter s ⟨hs.1, hs.2.le⟩
    have hs' : s ∈ Ioc (0 : ℝ) sPlus := ⟨hsStarPos.trans hs.1, hs.2.le⟩
    have hP := pyramid_valid_of_pos (pyramid_pos ht')
    have hPmin : Minimizes (riesz s) (pyramid (tMin s)) :=
      ⟨hP, fun X hX => (energy_profile hI hA hs' hlt.le hc hX).1⟩
    refine ⟨pyramid (tMin s), hP, pyramid_isPyramid ht', fun X => ?_⟩
    by_cases hX : Valid X
    · have h := (energy_profile hI hA hs' hlt.le hc hX).2
      rw [is_minimum_iff_energy_eq hPmin hX]
      constructor
      · intro he
        rcases h.mp he with hp | ⟨_, heq⟩
        · exact hp
        · exact (hlt.ne heq).elim
      · intro hp
        exact h.mpr (Or.inl hp)
    · exact ⟨fun h => (hX h.1).elim, fun h => (hX ((valid_congruent h).mpr hP)).elim⟩

/-- The phase transition of §§3.3–3.6 without retaining its auxiliary witness. -/
theorem phaseTransition_from_regions (hI : Interpolation)
    (hA : Corollary313Regions) (hU : CompetingPhase) : ∃ s, PhaseTransitionAt s := by
  obtain ⟨s, h, _⟩ := phaseTransition_and_tie_from_regions hI hA hU
  exact ⟨s, h⟩

end FivePointEnergy.PaperV4
