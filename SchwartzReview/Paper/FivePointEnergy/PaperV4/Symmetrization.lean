module

import FivePointEnergy.PaperV4.VerticalParameterization
public import FivePointEnergy.TaskStatements.G3
public import FivePointEnergy.Tasks.G3.PaperCube
import FivePointEnergy.PaperV4.B32Full
import FivePointEnergy.PaperV4.B42Sign
public import FivePointEnergy.PaperV4.B43Original
import FivePointEnergy.PaperV4.SymmetrizationB21
import FivePointEnergy.PaperV4.SymmetrizationB22
public import FivePointEnergy.Tasks.G3.SchwartzB22
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import FivePointEnergy.Tasks.G3.Task_G3_2
import FivePointEnergy.Tasks.G3.Task_G3_5
import FivePointEnergy.Tasks.G3.PaperRotation
import Mathlib.Tactic.FinCases

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open TaskStatements.G3
open Tasks.G3.PaperCube (UnitInterval width height signed)
open Tasks.G3.Task_G3_5 (reflect reflect_mem verticalStep_reflect chordSq_reflect
  avatar_zero avatar_one avatar_two avatar_three)

/-- Lemma 6.1. The trigonometric angle gives exactly the rotation used in B1. -/
theorem lemma61 {p : Parameters} (hp : p ∈ upsilon) :
    let θ := Real.arctan ((p 2 1 - p 0 1) / (p 0 0 - p 2 0))
    (0 ≤ θ ∧ θ < 1/34) ∧ ∀ i,
      rotateAvatar p i =
        plane (Real.cos θ * p i 0 - Real.sin θ * p i 1)
          (Real.sin θ * p i 0 + Real.cos θ * p i 1) := by
  simp only [upsilon, Set.mem_ofPred_eq] at hp
  rcases hp with ⟨_, hx0, _, hy0, _, _, _, _, _, hx2, hy2, hy2', _⟩
  let dx := p 0 0 - p 2 0
  let dy := p 2 1 - p 0 1
  let len := Real.sqrt (dx ^ 2 + dy ^ 2)
  have hx : 833 / 512 ≤ dx := by dsimp [dx]; linarith
  have hy : 0 ≤ dy := by dsimp [dy]; linarith
  have hy' : dy ≤ 24 / 512 := by dsimp [dy]; linarith
  have hxpos : 0 < dx := by linarith
  have hlen : 0 < len := Real.sqrt_pos.mpr (by positivity)
  have hsq : len ^ 2 = dx ^ 2 + dy ^ 2 := Real.sq_sqrt (by positivity)
  obtain ⟨hθ, hc, hs⟩ := Tasks.PaperRotation.rotation_angle hx hy hy' hlen hsq
  refine ⟨hθ, fun i => ?_⟩
  change plane ((dx * p i 0 - dy * p i 1) / len) ((dy * p i 0 + dx * p i 1) / len) =
    plane (Real.cos (Real.arctan (dy / dx)) * p i 0 - Real.sin (Real.arctan (dy / dx)) * p i 1)
      (Real.sin (Real.arctan (dy / dx)) * p i 0 + Real.cos (Real.arctan (dy / dx)) * p i 1)
  rw [hc, hs]
  congr 1 <;> ring

/-- Lemma 6.2 (B1). -/
theorem lemma62 {p : Parameters} (hp : p ∈ upsilon) : rotateAvatar p ∈ rotatedBox :=
  Tasks.G3.Task_G3_1.rotation_mem hp

private theorem common_radius_energy (u r : ℝ) :
    Tasks.G3.Task_G3_2.triR u r = Tasks.G3.SchwartzB22.triple u r r := by
  unfold Tasks.G3.Task_G3_2.triR Tasks.G3.Task_G3_2.tri Tasks.G3.SchwartzB22.triple
    Tasks.G3.SchwartzB22.opposite Tasks.G3.SchwartzB22.north
  rw [show (r+r)^2 = 4*r^2 by ring]

/-- The two triple-energy comparisons assembled from B21 and B22. -/
theorem B2_via_B21_B22 : G3_2 := by
  apply Tasks.G3.Task_G3_2.proof_of_pair_comparisons center_via_B21
  intro s hs r₁ r₂ hr hlt h₂
  have hpos : 0 ≤ r₁ := by linarith
  have hthreshold : 1 / Real.sqrt 3 < r₁ := by
    apply (sq_lt_sq₀ (by positivity : 0 ≤ 1 / Real.sqrt 3) hpos).mp
    rw [div_pow, Real.sq_sqrt (by norm_num : 0 ≤ (3 : ℝ))]
    have hsq := pow_le_pow_left₀ (by norm_num : 0 ≤ (348/512 : ℝ)) hr 2
    nlinarith
  obtain ⟨henergy, heq⟩ := B22_exponential_route hs hthreshold hthreshold hlt.le hlt.le h₂ h₂
  rw [common_radius_energy, common_radius_energy]
  exact lt_of_le_of_ne henergy (fun h => hlt.ne (heq.mp h).1)

/-- Lemma 6.3 (B2). The two triples decrease jointly and equality fixes the avatar. -/
theorem lemma63 {p : Parameters} (hp : p ∈ upsilon) (s : ℝ) (hs : 2 ≤ s) :
    let q := Contracts.symmetrize p
    tripleEnergy s q 0 2 ≤ tripleEnergy s p 0 2 ∧
    tripleEnergy s q 1 3 ≤ tripleEnergy s p 1 3 ∧
    ((tripleEnergy s q 0 2 = tripleEnergy s p 0 2 ∧
      tripleEnergy s q 1 3 = tripleEnergy s p 1 3) ↔ q = p) :=
  B2_via_B21_B22 p hp s hs

/-- Lemma 6.7 (B22) in the paper's positive radial offsets. -/
theorem lemma67 {s a₁ a₂ b₁ b₂ : ℝ} (hs : 2 ≤ s)
    (hb₁ : 0 < b₁) (hb₂ : 0 < b₂) (h₁ : b₁ ≤ a₁) (h₂ : b₂ ≤ a₂) :
    let c : ℝ := 1 / Real.sqrt 3
    let F := Tasks.G3.SchwartzB22.triple (s/2)
    F (c+b₁) (c+b₂) ≤ F (c+a₁) (c+a₂) ∧
      (F (c+b₁) (c+b₂) = F (c+a₁) (c+a₂) ↔ b₁ = a₁ ∧ b₂ = a₂) :=
  Tasks.G3.SchwartzB22.lemma6_7_offsets hs hb₁ hb₂ h₁ h₂

/-- Lemma 6.10 (B41), on one signed half of the horizontal box. -/
theorem lemma610 {p : Parameters} (hp : p ∈ horizontalBox) (hh : 0 ≤ p 0 1)
    (sign : ℝ) (hsign : sign = 1 ∨ sign = -1) (hs : 0 ≤ sign*(p 1 1 + p 3 1)) :
    ∃ a ∈ UnitInterval, ∃ b ∈ UnitInterval, ∃ c ∈ UnitInterval, ∃ d ∈ UnitInterval,
      p = verticalCoordinates sign a b c d :=
  Tasks.G3.Task_G3_1.vertical_parameterization hp hh sign hsign hs

def horizontalCoordinates (σ₁ σ₂ : Bool) (a b c d e : ℝ) : Fin 3 → Plane :=
  let x := lerp512 416 498 a
  let t := lerp512 0 49 e
  let k := lerp512 0 (if σ₁ then 16 else -16) b
  let z := lerp512 0 (if σ₂ then 32 else -32) d
  ![plane (x + t) k, plane z (lerp512 348 465 c), plane (-x + t) k]

private theorem signedPreimage {m z : ℝ} (hm : 0 < m) (hz : 512 * z ∈ Set.Icc (-m) m) :
    ∃ σ : Bool, ∃ v ∈ UnitInterval, lerp512 0 (if σ then m else -m) v = z := by
  by_cases hp : 0 ≤ z
  · refine ⟨true, 512 * z / m, ⟨by positivity, (div_le_iff₀ hm).2 ?_⟩, ?_⟩
    · simpa using hz.2
    · simp [lerp512]; field_simp
  · have hnonneg : 0 ≤ -(512 * z) := by linarith
    refine ⟨false, -(512 * z) / m, ⟨div_nonneg hnonneg hm.le, (div_le_iff₀ hm).2 ?_⟩, ?_⟩
    · linarith [hz.1]
    · simp [lerp512]; field_simp

/-- Lemma 6.8 (B31), over the projection of the rotated domain to points 0, 3, 2. -/
theorem lemma68_from_bounds {X0 X2 k z y : ℝ}
    (hx0 : 432 / 512 ≤ X0) (hx0' : X0 ≤ 498 / 512)
    (hx2 : -498 / 512 ≤ X2) (hx2' : X2 ≤ -400 / 512) (hmid : 0 ≤ X0 + X2)
    (hk : -16 / 512 ≤ k) (hk' : k ≤ 16 / 512) (hz : -32 / 512 ≤ z) (hz' : z ≤ 32 / 512)
    (hy : 348 / 512 ≤ y) (hy' : y ≤ 465 / 512) :
    ∃ (sk sz : Bool) (a b c d e : ℝ),
      a ∈ UnitInterval ∧ b ∈ UnitInterval ∧ c ∈ UnitInterval ∧
      d ∈ UnitInterval ∧ e ∈ UnitInterval ∧
      width a = (X0-X2)/2 ∧ height c = y ∧ 49*e/512 = (X0+X2)/2 ∧
      signed sk (16*b/512) = k ∧ signed sz (32*d/512) = z := by
  let a := (512*((X0-X2)/2)-416)/82
  let c := (512*y-348)/117
  let e := 512*((X0+X2)/2)/49
  have ha : a ∈ UnitInterval := by
    constructor <;> dsimp [a] <;> linarith
  have hc : c ∈ UnitInterval := by
    constructor <;> dsimp [c] <;> linarith
  have he : e ∈ UnitInterval := by
    constructor <;> dsimp [e] <;> linarith
  obtain ⟨sk,b,hb,eb⟩ := signedPreimage (m := 16) (z := k) (by norm_num)
    ⟨by linarith, by linarith⟩
  obtain ⟨sz,d,hd,ed⟩ := signedPreimage (m := 32) (z := z) (by norm_num)
    ⟨by linarith, by linarith⟩
  have eqk : signed sk (16*b/512) = k := by
    cases sk <;> simp [signed, lerp512] at eb ⊢ <;> linarith
  have eqz : signed sz (32*d/512) = z := by
    cases sz <;> simp [signed, lerp512] at ed ⊢ <;> linarith
  exact ⟨sk, sz, a, b, c, d, e, ha, hb, hc, hd, he,
    by unfold width; dsimp [a]; ring, by unfold height; dsimp [c]; ring,
    by dsimp [e]; ring, eqk, eqz⟩

/-- Lemma 6.8 stated as inclusion in the image of the four charts. -/
theorem lemma68 {p : Parameters} (hp : p ∈ rotatedBox) :
    ∃ (σ₁ σ₂ : Bool) (a b c d e : ℝ),
      a ∈ UnitInterval ∧ b ∈ UnitInterval ∧ c ∈ UnitInterval ∧
      d ∈ UnitInterval ∧ e ∈ UnitInterval ∧
      horizontalCoordinates σ₁ σ₂ a b c d e = ![p 0, p 3, p 2] := by
  obtain ⟨hNorm, h0, hk, _, _, h2, _, hz, hy, hh⟩ := hp
  have hsq : ‖p 2‖ ^ 2 ≤ ‖p 0‖ ^ 2 :=
    pow_le_pow_left₀ (norm_nonneg _) (hNorm (1 : Fin 3)) 2
  rw [plane_norm_sq, plane_norm_sq, hh] at hsq
  have hxpos : 0 < p 0 0 := by linarith [h0.1]
  have hyneg : p 2 0 < 0 := by linarith [h2.2]
  have habs : -(p 2 0) ≤ p 0 0 := by
    have hs : (-(p 2 0)) ^ 2 ≤ (p 0 0) ^ 2 := by nlinarith only [hsq]
    exact (sq_le_sq₀ (neg_nonneg.mpr hyneg.le) hxpos.le).mp hs
  obtain ⟨sk, sz, a, b, c, d, e, ha, hb, hc, hd, he, eqx, eqy, eqm, eqk, eqz⟩ :=
    lemma68_from_bounds (X0 := p 0 0) (X2 := p 2 0) (k := p 0 1) (z := p 3 0) (y := p 3 1)
      (by linarith [h0.1]) (by linarith [h0.2]) (by linarith [h2.1]) (by linarith [h2.2])
      (by linarith) (by linarith [hk.1]) (by linarith [hk.2]) (by linarith [hz.1])
      (by linarith [hz.2]) (by linarith [hy.1]) (by linarith [hy.2])
  have eb : lerp512 0 (if sk then 16 else -16) b = p 0 1 := by
    cases sk <;> simp [signed, lerp512] at eqk ⊢ <;> linarith
  have ed : lerp512 0 (if sz then 32 else -32) d = p 3 0 := by
    cases sz <;> simp [signed, lerp512] at eqz ⊢ <;> linarith
  have ea : lerp512 416 498 a = (p 0 0 - p 2 0) / 2 := by
    unfold width at eqx
    unfold lerp512
    linarith
  have ec : lerp512 348 465 c = p 3 1 := by
    unfold height at eqy
    unfold lerp512
    linarith
  have ee : lerp512 0 49 e = (p 0 0 + p 2 0) / 2 := by
    unfold lerp512
    linarith
  refine ⟨sk, sz, a, b, c, d, e, ha, hb, hc, hd, he, ?_⟩
  simp only [horizontalCoordinates, ea, eb, ec, ed, ee]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [plane, hh] <;> ring

private theorem base_of_numerator {i p m E P M : ℝ}
    (hE : 0 < E) (hP : 0 < P) (hM : 0 < M)
    (h : 0 ≤ chordNumerator 1 i p m E P M) :
    2 * (i / E) ≤ p / P + m / M := by
  rw [chordNumerator_eq 1 i p m E P M hE hP hM] at h
  simp only [pow_one] at h
  exact sub_nonneg.mp ((mul_nonneg_iff_of_pos_right (by positivity)).mp h)

/-- B3 using the B31 parameters and the checked coefficients of Lemma 6.9. -/
theorem B32_via_coefficients : G3_3 := by
  apply Tasks.G3.Task_G3_3.proof_of_base
  intro X0 X2 k z y hx0 hx0' hx2 hx2' hmid hk hk' hz hz' hy hy'
  let x := (X0-X2)/2
  let m := (X0+X2)/2
  obtain ⟨sk, sz, a, b, c, d, e, ha, hb, hc, hd, he, eqx, eqy, eqm, eqk, eqz⟩ :=
    lemma68_from_bounds hx0 hx0' hx2 hx2' hmid hk hk' hz hz' hy hy'
  change width a = x at eqx
  change 49*e/512 = m at eqm
  have hn := lemma69_via_full_coefficients a b c d e sk sz ha hb hc hd he
  unfold B32Numerator at hn
  dsimp only at hn
  rw [eqk, eqz, eqx, eqy, eqm] at hn
  have hgap : 0 < y-k := by linarith
  have hb := base_of_numerator (by positivity) (by positivity) (by positivity) hn
  have ep : x+m = X0 := by dsimp [x,m]; ring
  have en : -x+m = X2 := by dsimp [x,m]; ring
  rw [ep, en] at hb
  exact hb

/-- The positive-offset B4 group using the checked coefficients of Lemma 6.11. -/
theorem B42_via_coefficients : G3_4 := by
  apply Tasks.G3.Task_G3_4.proof_of_base
  intro x h l u hx hx' hh hh' hl hl' hu hu' hs
  let H := (u-l)/2
  let S := (u+l)/2
  obtain ⟨a, b, c, d, ha, hb, hc, hd, eqH, eqx, eqS, eqh⟩ :=
    lemma610_from_bounds (positive := true) hx hx' hh hh' hl hl' hu hu' (by simpa [signed] using hs)
  change height a = H at eqH
  change signed true (59*c/512) = S at eqS
  have hn := B42Sign.numerator_nonneg a b c d ha hb hc hd
  unfold B4Numerator at hn
  dsimp only at hn
  rw [eqH, eqx, eqS, eqh, show S-H=l by dsimp [S,H]; ring,
    show S+H=u by dsimp [S,H]; ring] at hn
  have hxpos : 0 < x := by linarith
  exact base_of_numerator (by positivity) (by positivity) (by positivity) hn

/-- Lemma 6.4 (B3). -/
theorem lemma64 {p : Parameters} (hp : p ∈ rotatedBox) (s : ℝ) (hs : 2 ≤ s) :
    crossEnergy s (horizontalStep p) 1 0 2 ≤ crossEnergy s p 1 0 2 ∧
    crossEnergy s (horizontalStep p) 3 0 2 ≤ crossEnergy s p 3 0 2 :=
  B32_via_coefficients p hp s hs

/-- Lemma 6.5 (B4), with the two original groups kept separate across the reflection. -/
theorem lemma65_of_B43 (B43 : G3_6) {p : Parameters} (hp : p ∈ horizontalBox) (s : ℝ) (hs : 12 ≤ s) :
    crossEnergy s (verticalStep p) 0 1 3 ≤ crossEnergy s p 0 1 3 ∧
    crossEnergy s (verticalStep p) 2 1 3 ≤ crossEnergy s p 2 1 3 := by
  have h {q : Parameters} (hq : q ∈ horizontalBox) (hy : 0 ≤ q 0 1) :
      crossEnergy s (verticalStep q) 0 1 3 ≤ crossEnergy s q 0 1 3 ∧
      crossEnergy s (verticalStep q) 2 1 3 ≤ crossEnergy s q 2 1 3 := by
    rcases le_total 0 (q 1 1 + q 3 1) with hpos | hneg
    · exact B42_via_coefficients q hq hy hpos s (by linarith)
    · exact B43 q hq hy hneg s hs
  rcases le_total 0 (p 0 1) with hp' | hp'
  · exact h hp hp'
  · have hr : 0 ≤ reflect p 0 1 := by
      simp only [reflect, Matrix.cons_val, plane_one]
      linarith
    have ha := h (reflect_mem hp) hr
    rw [verticalStep_reflect] at ha
    have h0 : crossEnergy s (reflect p) 0 1 3 = crossEnergy s p 0 1 3 := by
      simp only [crossEnergy, pairEnergy, avatar_zero, avatar_one, avatar_three,
        reflect, Matrix.cons_val]
      rw [chordSq_reflect, chordSq_reflect, add_comm]
    have h2 : crossEnergy s (reflect p) 2 1 3 = crossEnergy s p 2 1 3 := by
      simp only [crossEnergy, pairEnergy, avatar_two, avatar_one, avatar_three,
        reflect, Matrix.cons_val]
      rw [chordSq_reflect, chordSq_reflect, add_comm]
    rwa [h0, h2] at ha

/-- The two B4 groups, with the original coefficient proof in the negative-offset branch. -/
theorem lemma65 {p : Parameters} (hp : p ∈ horizontalBox) (s : ℝ) (hs : 12 ≤ s) :
    crossEnergy s (verticalStep p) 0 1 3 ≤ crossEnergy s p 0 1 3 ∧
    crossEnergy s (verticalStep p) 2 1 3 ≤ crossEnergy s p 2 1 3 :=
  lemma65_of_B43 B43Actual.proof hp s hs

/-- Symmetrization assembled with a supplied proof of the B43 group. -/
theorem symmetrization_of_B43 (B43 : G3_6) : G3_5 :=
  Tasks.G3.Task_G3_5.proof_of_stages Tasks.G3.Task_G3_1.proof B2_via_B21_B22
    B32_via_coefficients B42_via_coefficients B43

/-- Symmetrization assembled from the horizontal and vertical groups of §6. -/
theorem symmetrization_of_paper_stages : G3_5 :=
  symmetrization_of_B43 B43Actual.proof

/-- Symmetrization through all the original coefficient and calculus steps. -/
theorem symmetrization_of_paper_coefficients (data : B43CoefficientData)
    (signs : B43CoefficientSigns data) : G3_5 :=
  symmetrization_of_B43 (B43_via_coefficients data signs)

end FivePointEnergy.PaperV4
