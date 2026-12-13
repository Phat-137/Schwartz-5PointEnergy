module

public import FivePointEnergy.TaskStatements.Numerics.G2
import FivePointEnergy.PaperV4.CenterCharacteristic
import FivePointEnergy.PaperV4.L23Replay
import FivePointEnergy.Tasks.G2.Task_G2_3
import FivePointEnergy.Tasks.G2.Task_G2_5.HessianPerturbation
import FivePointEnergy.Tasks.G2.Task_G2_5.ThirdDerivativeBound
import FivePointEnergy.Tasks.G2.Task_G2_6.Energy
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Tactic.FieldSimp

/-! The north-pole term in Schwartz v4, §5.5, equation (64). -/

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open TaskStatements.G2
open scoped BigOperators Topology

/-- Lemma 5.2 (L1), with the smallest-eigenvalue hypothesis stated as a
quadratic form bound and the mixed partials bounded throughout the cube. -/
theorem lemma52 {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    {margin M : ℝ} (hmargin : 0 < margin) (hM : 0 ≤ M) (hsmall : M < 2200 * margin)
    (hcenter : ∀ v : Coordinates, v ≠ 0 → margin * (∑ i : Fin 7, v i ^ 2) <
      ∑ i : Fin 7, ∑ j : Fin 7, v i * mixedPartial ![i, j] F tbpCenter * v j)
    (hthird : ∀ q ∈ localCube, ∀ I : Fin 3 → Fin 7, |mixedPartial I F q| ≤ M) :
    ∀ q ∈ localCube, ∀ v : Coordinates, v ≠ 0 →
      0 < iteratedFDeriv ℝ 2 F q (fun _ => v) :=
  Tasks.G2.Task_G2_5.HessianPerturbation.positive_of_third_bound
    hF hmargin hM hsmall.le hcenter hthird

/-- Lemma 5.4 (L21) for the four scaled energies in §5.2. -/
theorem lemma54 (a : LocalPotential) (v : Coordinates) (hv : v ≠ 0) :
    39 * (∑ i : Fin 7, v i ^ 2) <
      ∑ i : Fin 7, ∑ j : Fin 7, v i * centerHessian a i j * v j :=
  lemma54_via_charpoly a v hv

/-- Lemma 5.5 (L22), stated for each coordinate derivative of the given order. -/
theorem lemma55 : G2_3 := Tasks.G2.Task_G2_3.proof

/-- Lemma 5.7 (L24), with the bounds for the fourth, fifth and sixth partials
indexed by `j + 1` and the exact Taylor remainder of order four. -/
theorem lemma57 {F : Coordinates → ℝ} (hF : ContDiff ℝ ⊤ F)
    (μ : Fin 3 → ℝ) {M : ℝ} (hμ : ∀ j, 0 ≤ μ j) (hM : 0 ≤ M)
    (hcenter : ∀ (j : Fin 3) (J : Fin (j.val + 4) → Fin 7),
      |mixedPartial J F tbpCenter| ≤ μ j)
    (hglobal : ∀ (J : Fin 7 → Fin 7) (x : Coordinates), x ∈ localCube →
      |mixedPartial J F x| ≤ M)
    (q : Coordinates) (hq : q ∈ localCube) (I : Fin 3 → Fin 7) :
    |mixedPartial I F q| ≤ |mixedPartial I F tbpCenter| +
      (∑ j : Fin 3, taylorScale ^ (j.val + 1) * μ j / ((j.val + 1).factorial : ℝ)) +
      taylorScale ^ 4 * M / 24 :=
  Tasks.G2.Task_G2_5.ThirdDerivativeBound.thirdPartialTaylor hF μ hμ hM hcenter hglobal q hq I

/-- The chord polynomial after setting the second representative to `(1/u,0)`
and canceling the inverse powers of `u`. -/
def northLimitFamily (p : (ℝ × ℝ) × ℝ) : ℝ :=
  4 * (p.1.1 ^ 2 + p.1.2 ^ 2 + 2 * p.1.1 * p.2 + p.2 ^ 2) /
    ((1 + p.1.1 ^ 2 + p.1.2 ^ 2) * (1 + p.2 ^ 2))

theorem northLimitFamily_pair (a b u : ℝ) (hu : u ≠ 0) :
    northLimitFamily ((a,b),u) = pairBase a b (1/u) 0 := by
  simp only [northLimitFamily, pairBase, mul_zero, add_zero]
  have h1 : 0 < 1 + a^2 + b^2 := by positivity
  have h2 : 0 < 1 + u^2 := by positivity
  have h3 : 0 < 1 + (1/u)^2 := by positivity
  field_simp [hu, h1.ne', h2.ne', h3.ne']
  ring

theorem northLimitFamily_zero (p : ℝ × ℝ) :
    northLimitFamily (p,0) = northBase p.1 p.2 := by
  simp [northLimitFamily, northBase]

private theorem northLimitFamily_smooth : ContDiff ℝ ⊤ northLimitFamily := by
  unfold northLimitFamily
  exact ContDiff.div (by fun_prop) (by fun_prop) (fun _ => by positivity)

private def northDirections (x : ℝ × ℝ) : (ℝ × ℝ) × ℝ := (x,0)

private theorem sliceDerivatives (u : ℝ) (k m : ℕ) (p : ℝ × ℝ) (v : Fin m → ℝ × ℝ) :
    iteratedFDeriv ℝ m (fun x => northLimitFamily (x,u)^k) p v =
      iteratedFDeriv ℝ m (fun x => northLimitFamily x^k) (p,u) (northDirections ∘ v) := by
  let F : (ℝ × ℝ) × ℝ → ℝ := fun z => northLimitFamily z^k
  let g := ContinuousLinearMap.inl ℝ (ℝ × ℝ) ℝ
  let G : (ℝ × ℝ) × ℝ → ℝ := fun z => F (z + (0,u))
  have hg : ContDiff ℝ ⊤ G := (northLimitFamily_smooth.pow k).comp (by fun_prop)
  have he : (fun x : ℝ × ℝ => northLimitFamily (x,u)^k) = G ∘ g := by
    funext x
    simp [G, F, g]
  rw [he, g.iteratedFDeriv_comp_right hg p (by simp : (m : WithTop ℕ∞) ≤ ⊤)]
  change iteratedFDeriv ℝ m G (g p) (fun i => g (v i)) = _
  rw [show iteratedFDeriv ℝ m G (g p) = iteratedFDeriv ℝ m F (g p + (0,u)) by
    exact iteratedFDeriv_comp_add_right m (0,u) (g p)]
  simp [g, northDirections, F, Function.comp_def]

/-- All mixed derivatives in the first representative converge to the corresponding
north-pole derivative. The direction map `v` may select any ordered list of coordinate directions. -/
theorem northPole_derivative_limit (k m : ℕ) (p : ℝ × ℝ) (v : Fin m → ℝ × ℝ) :
    Filter.Tendsto
      (fun u : ℝ => iteratedFDeriv ℝ m (fun x => northLimitFamily (x,u)^k) p v)
      (nhds 0) (nhds (iteratedFDeriv ℝ m (fun x : ℝ × ℝ => northBase x.1 x.2^k) p v)) := by
  let F : (ℝ × ℝ) × ℝ → ℝ := fun z => northLimitFamily z^k
  have hc : Continuous (fun u : ℝ => iteratedFDeriv ℝ m F (p,u) (northDirections ∘ v)) :=
    (continuous_eval_const _).comp
      (((northLimitFamily_smooth.pow k).continuous_iteratedFDeriv (by simp)).comp
        (continuous_const.prodMk continuous_id))
  have he : (fun x : ℝ × ℝ => northLimitFamily (x,0)^k) =
      fun x : ℝ × ℝ => northBase x.1 x.2^k := by
    funext x
    rw [northLimitFamily_zero]
  simp_rw [sliceDerivatives]
  rw [← he, sliceDerivatives]
  exact hc.continuousAt

private def pairCoordinates : Coord 2 →L[ℝ] ℝ × ℝ :=
  (EuclideanSpace.proj 0).prod (EuclideanSpace.proj 1)

private theorem pairCoordinates_apply (q : Coord 2) : pairCoordinates q = (q 0, q 1) := rfl

private def finitePoleOffset (u : ℝ) : Coord 4 := WithLp.toLp 2 ![0, 0, 1/u, 0]

private theorem partial_pair_with_finite_pole (k : ℕ) {m : ℕ} (I : Fin m → Fin 2) (q : Coord 2)
    {u : ℝ} (hu : u ≠ 0) :
    mixedPartial I (fun x => northLimitFamily ((x 0, x 1), u)^k) q =
      mixedPartial (fun i => Fin.castLE (by norm_num) (I i)) (pairPower k)
        (Tasks.G2.Task_G2_6.SlackWeights.embed q + finitePoleOffset u) := by
  let G (x : Coord 4) := pairPower k (x + finitePoleOffset u)
  open Tasks.G2.Task_G2_6.SlackWeights in
  have heq : (fun x : Coord 2 => northLimitFamily ((x 0, x 1),u)^k) = G ∘ embed := by
    funext x
    simp [G, pairPower, embed_apply, finitePoleOffset, northLimitFamily_pair, hu]
  open Tasks.G2.Task_G2_6.SlackWeights in
  have hG : ContDiff ℝ ⊤ G := (Tasks.G2.Task_G2_6.Energy.contDiff_pairPower k).comp (by fun_prop)
  open Tasks.G2.Task_G2_6.SlackWeights in
  rw [heq, mixedPartial, ContinuousLinearMap.iteratedFDeriv_comp_right embed hG q le_top,
    ContinuousMultilinearMap.compContinuousLinearMap_apply]
  change iteratedFDeriv ℝ m G (embed q) (fun j => embed (coordDirection (I j))) = _
  rw [show iteratedFDeriv ℝ m G (embed q) =
    iteratedFDeriv ℝ m (pairPower k) (embed q + finitePoleOffset u) by
      exact iteratedFDeriv_comp_add_right m (finitePoleOffset u) (embed q)]
  simp only [embed_coordDirection, mixedPartial]

/-- Equation (64) transfers the finite-pair bound to all north-pole derivatives. -/
theorem northPower_bound_of_pairPower {k m : ℕ} {M : ℝ}
    (hPair : ∀ (I : Fin m → Fin 4) q, |mixedPartial I (pairPower k) q| ≤ M)
    (I : Fin m → Fin 2) (q : Coord 2) :
    |mixedPartial I (northPower k) q| ≤ M := by
  let F (u : ℝ) (x : ℝ × ℝ) := northLimitFamily (x,u)^k
  have hF (u : ℝ) : ContDiff ℝ ⊤ (F u) :=
    (northLimitFamily_smooth.pow k).comp (by fun_prop)
  have heq (u : ℝ) :
      mixedPartial I (fun x => northLimitFamily ((x 0, x 1),u)^k) q =
        iteratedFDeriv ℝ m (F u) (pairCoordinates q)
          (fun i => pairCoordinates (coordDirection (I i))) := by
    change mixedPartial I (F u ∘ pairCoordinates) q = _
    rw [mixedPartial, ContinuousLinearMap.iteratedFDeriv_comp_right pairCoordinates (hF u) q le_top,
      ContinuousMultilinearMap.compContinuousLinearMap_apply]
  have hlim := northPole_derivative_limit k m (pairCoordinates q)
    (fun i => pairCoordinates (coordDirection (I i)))
  change Filter.Tendsto (fun u => iteratedFDeriv ℝ m (F u) (pairCoordinates q)
    (fun i => pairCoordinates (coordDirection (I i)))) _ _ at hlim
  rw [show (fun u => iteratedFDeriv ℝ m (F u) (pairCoordinates q)
      (fun i => pairCoordinates (coordDirection (I i)))) =
      (fun u => mixedPartial I (fun x => northLimitFamily ((x 0, x 1),u)^k) q) from
    funext fun u => (heq u).symm] at hlim
  have hN : (fun x : Coord 2 => northLimitFamily ((x 0, x 1), (0 : ℝ)) ^ k) = northPower k := by
    funext x
    rw [northPower, northLimitFamily_zero]
  have h0 := heq 0
  rw [hN] at h0
  have hp := northLimitFamily_zero
  simp_rw [show (fun x : ℝ × ℝ => northBase x.1 x.2 ^ k) = F 0 by
    funext x
    simp [F, hp], ← h0] at hlim
  have habs := (continuous_abs.continuousAt (x := mixedPartial I (northPower k) q)).tendsto.comp hlim
  apply le_of_tendsto (f := fun u => |mixedPartial I
    (fun x => northLimitFamily ((x 0, x 1),u)^k) q|) (x := 𝓝[≠] (0 : ℝ))
  · exact habs.mono_left nhdsWithin_le_nhds
  · filter_upwards [self_mem_nhdsWithin] with u hu
    rw [partial_pair_with_finite_pole k I q hu]
    exact hPair _ _

theorem powerBound_of_pairBound (k : ℕ) {M : ℝ} (hM : 0 ≤ M)
    (hPair : ∀ (I : Fin 7 → Fin 4) (q : Coord 4), |mixedPartial I (pairPower k) q| ≤ M)
    (hScale : if k = 10 then taylorScale ^ 4 * (4 * M) / 24 / 32 ≤ 37643
      else taylorScale ^ 4 * (4 * M) / 24 ≤ 1 / 2) :
    TaskStatements.Numerics.G2.PowerBound k :=
  ⟨M, hM, hPair, northPower_bound_of_pairPower hPair, hScale⟩

private theorem l23_scale (k : ℕ) (hk : k ∈ usedExponents) :
    (if k = 10 then taylorScale ^ 4 * (4 * (L23.maxWeight k : ℝ)) / 24 / 32 ≤ 37643
      else taylorScale ^ 4 * (4 * (L23.maxWeight k : ℝ)) / 24 ≤ 1 / 2) := by
  simp only [usedExponents, Finset.mem_insert, Finset.mem_singleton] at hk
  rcases hk with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> norm_num [L23.maxWeight, taylorScale]

theorem lemma56_pair_bound (k : ℕ) (hk : k ∈ usedExponents) :
    TaskStatements.Numerics.G2.PowerBound k :=
  powerBound_of_pairBound k (by positivity : 0 ≤ (L23.maxWeight k : ℝ))
    (L23.pairBound k hk) (l23_scale k hk)

/-- Lemma 5.6 (L23), deriving the north-pole contribution through the finite-pair limit. -/
theorem lemma56 (a : LocalPotential) :
    ∃ M : ℝ, 0 ≤ M ∧ taylorScale ^ 4 * M / 24 < 37664 ∧
      ∀ (I : Fin 7 → Fin 7) (q : Coordinates), q ∈ localCube →
        |mixedPartial I (localEnergy a) q| ≤ M := by
  exact Tasks.G2.Task_G2_6.Energy.energy_of_pairs lemma56_pair_bound a

/-- Lemma 5.3 (L2), using the common third-derivative bound and the center margin. -/
theorem lemma53 (a : LocalPotential) :
    ∃ M : ℝ, 0 ≤ M ∧ M < 2200 * 39 ∧
      ∀ q ∈ localCube, ∀ I : Fin 3 → Fin 7, |mixedPartial I (localEnergy a) q| ≤ M := by
  refine ⟨83782, by norm_num, by norm_num, ?_⟩
  intro q hq I
  exact (Tasks.G2.Task_G2_5.ThirdDerivativeBound.thirdPartial_lt
    lemma55 ⟨lemma56_pair_bound, lemma56⟩ a q hq I).le

end FivePointEnergy.PaperV4
