module

public import FivePointEnergy.Tasks.G4.Paper73
import Mathlib.Analysis.Calculus.FDeriv.Symmetric
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-! Equality of the two orders of differentiation in Schwartz v4, Lemma 7.8. -/

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open FivePointEnergy.Contracts FivePointEnergy.TaskStatements.G4
open FivePointEnergy.Tasks.G4.Task_G4_5
open FivePointEnergy.Tasks.G4.Paper73
open Filter Set
open scoped Topology

private theorem hasDerivAt_varyFst {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {f : ℝ × ℝ → F} {s t : ℝ} (hf : DifferentiableAt ℝ f (s, t)) :
    HasDerivAt (fun a => f (a, t)) (fderiv ℝ f (s, t) (1, 0)) s :=
  hf.hasFDerivAt.comp_hasDerivAt s
    ((hasDerivAt_id s).prodMk (hasDerivAt_const s t))

private theorem hasDerivAt_varySnd {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F]
    {f : ℝ × ℝ → F} {s t : ℝ} (hf : DifferentiableAt ℝ f (s, t)) :
    HasDerivAt (fun b => f (s, b)) (fderiv ℝ f (s, t) (0, 1)) t :=
  hf.hasFDerivAt.comp_hasDerivAt t
    ((hasDerivAt_const t s).prodMk (hasDerivAt_id t))

private theorem mixedPartials {f : ℝ × ℝ → ℝ} {s t : ℝ}
    (hf : ContDiffAt ℝ 2 f (s, t)) :
    deriv (fun b => deriv (fun a => f (a, b)) s) t =
      deriv (fun a => deriv (fun b => f (a, b)) t) s := by
  have hdiff : ∀ᶠ p in 𝓝 (s, t), DifferentiableAt ℝ f p :=
    (hf.eventually (by simp)).mono fun _ hp => hp.differentiableAt (by simp)
  have hS : ContinuousAt (fun a : ℝ => (a, t)) s :=
    continuous_id.continuousAt.prodMk continuous_const.continuousAt
  have hT : ContinuousAt (fun b : ℝ => (s, b)) t :=
    continuous_const.continuousAt.prodMk continuous_id.continuousAt
  have hleft : (fun b => deriv (fun a => f (a, b)) s) =ᶠ[𝓝 t]
      (fun b => fderiv ℝ f (s, b) (1, 0)) :=
    (hT.eventually hdiff).mono fun _ h => (hasDerivAt_varyFst h).deriv
  have hright : (fun a => deriv (fun b => f (a, b)) t) =ᶠ[𝓝 s]
      (fun a => fderiv ℝ f (a, t) (0, 1)) :=
    (hS.eventually hdiff).mono fun _ h => (hasDerivAt_varySnd h).deriv
  have hf' : DifferentiableAt ℝ (fderiv ℝ f) (s, t) :=
    (hf.fderiv_right (m := 1) (by norm_num)).differentiableAt one_ne_zero
  rw [hleft.deriv_eq, hright.deriv_eq,
    ((hasDerivAt_varySnd hf').clm_apply (hasDerivAt_const t (1, 0))).deriv,
    ((hasDerivAt_varyFst hf').clm_apply (hasDerivAt_const s (0, 1))).deriv]
  simpa only [ContinuousLinearMap.map_zero, add_zero] using
    (hf.isSymmSndFDerivAt (by simp) (0, 1) (1, 0))

private theorem difference_contDiffAt {s t : ℝ} (hs : 0 < s) (ht : 0 < t) :
    ContDiffAt ℝ 3 (fun p : ℝ × ℝ => difference p.1 p.2) (s, t) := by
  have hOpp : ContDiffAt ℝ 3 oppositeBase t := by
    unfold oppositeBase
    fun_prop (disch := positivity)
  have hPole : ContDiffAt ℝ 3 poleBase t := by
    unfold poleBase
    fun_prop
  have hBase (k : Fin 6) : ContDiffAt ℝ 3 (base k) t := by
    fin_cases k
    · exact hOpp
    · exact hPole
    · exact contDiffAt_const.mul hOpp
    · exact contDiffAt_const
    · exact contDiffAt_const
    · exact contDiffAt_const
  have hTerm (k : Fin 6) :
      ContDiffAt ℝ 3 (fun p : ℝ × ℝ => coeff k * base k p.2 ^ (p.1 / 2)) (s, t) := by
    have hExp : ContDiffAt ℝ 3 (fun p : ℝ × ℝ => p.1 / 2) (s, t) := by fun_prop
    have hb : ContDiffAt ℝ 3 (fun p : ℝ × ℝ => base k p.2) (s, t) :=
      (hBase k).comp (s, t) contDiffAt_snd
    exact contDiffAt_const.mul (hb.rpow hExp (base_pos k ht).ne')
  refine (ContDiffAt.sum (s := Finset.univ) fun k _ => hTerm k).congr_of_eventuallyEq ?_
  have hS : ∀ᶠ p : ℝ × ℝ in 𝓝 (s, t), 0 < p.1 := by
    exact continuous_fst.continuousAt.eventually (Ioi_mem_nhds hs)
  have hT : ∀ᶠ p : ℝ × ℝ in 𝓝 (s, t), 0 < p.2 := by
    exact continuous_snd.continuousAt.eventually (Ioi_mem_nhds ht)
  filter_upwards [hS, hT] with p hpS hpT
  exact difference_eq_base p.1 p.2 hpS hpT

/-- On the positive parameter domain, the two orders in the statement and proof
of Lemma 7.8 agree for the diagonal restriction of the energy difference. -/
theorem difference_mixedPartials_comm {s t : ℝ} (hs : 0 < s) (ht : 0 < t) :
    deriv (deriv (ds s)) t =
      deriv (fun a => deriv (deriv (difference a)) t) s := by
  let f : ℝ × ℝ → ℝ := fun p => difference p.1 p.2
  let g : ℝ × ℝ → ℝ := fun p => deriv (difference p.1) p.2
  have hf : ContDiffAt ℝ 3 f (s, t) := difference_contDiffAt hs ht
  have hfNear : ∀ᶠ p in 𝓝 (s, t), ContDiffAt ℝ 3 f p :=
    hf.eventually (by simp)
  have hg : ContDiffAt ℝ 2 g (s, t) := by
    have h : ContDiffAt ℝ 2 (fun p => fderiv ℝ f p (0, 1)) (s, t) :=
      (hf.fderiv_right (m := 2) (by norm_num)).clm_apply contDiffAt_const
    apply h.congr_of_eventuallyEq
    filter_upwards [hfNear] with p hp
    obtain ⟨a, b⟩ := p
    exact (hasDerivAt_varySnd (s := a) (t := b)
      (hp.differentiableAt (by simp))).deriv
  have hSlope : (fun b => deriv (ds s) b) =ᶠ[𝓝 t]
      (fun b => deriv (fun a => g (a, b)) s) := by
    have hT : ContinuousAt (fun b : ℝ => (s, b)) t :=
      continuous_const.continuousAt.prodMk continuous_id.continuousAt
    filter_upwards [hT.eventually hfNear] with b hb
    exact mixedPartials (hb.of_le (by norm_num))
  exact hSlope.deriv_eq.trans (mixedPartials hg)

/-- Lemma 7.8 in the derivative order written in the numbered statement. -/
theorem lemma78_tts {t : ℝ} (ht : t ∈ criticalInterval) :
    deriv (fun s => deriv (deriv (difference s)) t) 15 < 0 := by
  have ht0 : 0 < t := by linarith [ht.1]
  rw [← difference_mixedPartials_comm (by norm_num) ht0]
  exact lemma7_8 ht

end FivePointEnergy.PaperV4
