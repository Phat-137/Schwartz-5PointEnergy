module

public import FivePointEnergy.PaperV4.SymmetrizationNumerators
public import FivePointEnergy.PaperV4.PolynomialBounds
import Mathlib.Analysis.Calculus.ContDiff.Deriv
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Ring

@[expose] public section
noncomputable section

namespace FivePointEnergy.PaperV4

open FivePointEnergy.Tasks.G3.PaperCube Set

private theorem b32_origin (a b c : ℝ) (s t : Bool) :
    B32Numerator a b c 0 0 s t = 0 := by
  unfold B32Numerator chordNumerator
  cases s <;> cases t <;> simp [signed] <;> ring

private theorem b32_even (a b c d e : ℝ) (s t : Bool) :
    B32Numerator a b c (-d) (-e) s t = B32Numerator a b c d e s t := by
  unfold B32Numerator chordNumerator
  cases s <;> cases t <;> simp only [signed, Bool.false_eq_true, ↓reduceIte, pow_one]
  all_goals
    generalize width a = x
    generalize height c = y
    ring

private theorem deriv_zero_of_even {f : ℝ → ℝ} (hf : ∀ x, f (-x) = f x)
    (hd : DifferentiableAt ℝ f 0) : deriv f 0 = 0 := by
  have h := hd.hasDerivAt
  have he : (fun x => f (-x)) = f := funext hf
  have hn : HasDerivAt (fun x => f (-x)) (deriv f 0 * -1) 0 :=
    (by simpa only [neg_zero] using h : HasDerivAt f (deriv f 0) (-(0:ℝ))).comp
      0 (hasDerivAt_neg' (0:ℝ))
  rw [he] at hn
  have eq := hn.deriv
  linarith

/-- The three derivative signs on the actual affine cube imply Lemma 6.9.
Only the two axis restrictions of the second derivatives are needed. -/
theorem B32_numerator_from_signs (a b c : ℝ) (s t : Bool)
    (hdd : ∀ d ∈ Icc (0:ℝ) 1, 0 ≤ deriv (deriv (fun u => B32Numerator a b c u 0 s t)) d)
    (hee : ∀ e ∈ Icc (0:ℝ) 1, 0 ≤ deriv (deriv (fun u => B32Numerator a b c 0 u s t)) e)
    (hdir : ∀ x y v : ℝ, x+v ∈ Icc (0:ℝ) 1 → y+2*v ∈ Icc (0:ℝ) 1 →
      0 ≤ deriv (fun u => B32Numerator a b c (x+u) (y+2*u) s t) v) :
    ∀ d ∈ Icc (0:ℝ) 1, ∀ e ∈ Icc (0:ℝ) 1, 0 ≤ B32Numerator a b c d e s t := by
  let F := fun d e => B32Numerator a b c d e s t
  have hD : ContDiff ℝ 2 (fun u => F u 0) := by
    dsimp [F, B32Numerator, chordNumerator]
    cases t <;> simp only [signed, Bool.false_eq_true, ↓reduceIte] <;> fun_prop
  have hE : ContDiff ℝ 2 (F 0) := by
    dsimp [F, B32Numerator, chordNumerator]
    cases t <;> simp only [signed, Bool.false_eq_true, ↓reduceIte] <;> fun_prop
  have hEvenD : ∀ x, F (-x) 0 = F x 0 := fun x => by
    simpa only [neg_zero] using b32_even a b c x 0 s t
  have hEvenE : ∀ x, F 0 (-x) = F 0 x := fun x => by
    simpa only [neg_zero] using b32_even a b c 0 x s t
  have hD' := hD.differentiable (by norm_num)
  have hE' := hE.differentiable (by norm_num)
  refine B32_from_derivatives F _ _ _ _ (b32_origin a b c s t)
    (deriv_zero_of_even hEvenD (hD' 0)) (deriv_zero_of_even hEvenE (hE' 0))
    (fun d _ => (hD' d).hasDerivAt) (fun e _ => (hE' e).hasDerivAt)
    (fun d hd => ⟨(hD.differentiable_deriv_two d).hasDerivAt, hdd d hd⟩)
    (fun e he => ⟨(hE.differentiable_deriv_two e).hasDerivAt, hee e he⟩) ?_
  intro x y v hx hy
  have hd : DifferentiableAt ℝ (fun u => F (x+u) (y+2*u)) v := by
    dsimp [F, B32Numerator, chordNumerator]
    cases t <;> simp only [signed, Bool.false_eq_true, ↓reduceIte] <;> fun_prop
  exact ⟨_,hdir x y v hx hy,hd.hasDerivAt⟩


private theorem second_of_even_quartic (A C x : ℝ) :
    deriv (deriv (fun u : ℝ => A*u^2 + C*u^4)) x = 2*A + 12*C*x^2 := by
  have first (y : ℝ) :
      deriv (fun u : ℝ => A*u^2 + C*u^4) y = 2*A*y + 4*C*y^3 := by
    have h := (((hasDerivAt_id y).pow 2).const_mul A).add
      (((hasDerivAt_id y).pow 4).const_mul C)
    have hh : HasDerivAt (fun u : ℝ => A*u^2 + C*u^4) _ y := h
    rw [hh.deriv]
    simp only [id_eq]
    ring
  have hfirst : deriv (fun u : ℝ => A*u^2 + C*u^4) = fun u => 2*A*u + 4*C*u^3 :=
    funext first
  rw [hfirst]
  have h := ((hasDerivAt_id x).const_mul (2*A)).add
    (((hasDerivAt_id x).pow 3).const_mul (4*C))
  have hh : HasDerivAt (fun u : ℝ => 2*A*u + 4*C*u^3) _ x := h
  rw [hh.deriv]
  simp only [id_eq]
  ring

private theorem b32_chart_bounds (a b c : ℝ) (s : Bool)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval) :
    width a ∈ Icc (4/5 : ℝ) 1 ∧ height c ∈ Icc (0:ℝ) (91/100) ∧
    signed s (16*b/512) ∈ Icc (-1/32 : ℝ) (1/32) := by
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,?_⟩
  · unfold width; linarith [ha.1]
  · unfold width; linarith [ha.2]
  · unfold height; linarith [hc.1]
  · unfold height; linarith [hc.2]
  · cases s <;> constructor <;> simp [signed] <;> linarith [hb.1,hb.2]

private theorem b32_dd_positive (x y k d rate : ℝ)
    (hx : x ∈ Icc (4/5:ℝ) 1) (hy : y ∈ Icc (0:ℝ) (91/100))
    (hk : k ∈ Icc (-1/32:ℝ) (1/32)) (hd : d ∈ UnitInterval)
    (hrate : rate = 1/16 ∨ rate = -(1/16)) :
    0 ≤ 64*(1+x^2+k^2)*rate^2 *
      (((x^2+(y-k)^2) + 6*(rate*d)^2)*(x^2+k^2-2*y*k-1)+4*(1+y^2)*x^2) := by
  have hx₂ : (16/25 : ℝ) ≤ x^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hx.1) (show 0 ≤ x+4/5 by linarith [hx.1])]
  have hx' : x^2 ≤ 1 := by nlinarith [mul_nonneg (sub_nonneg.mpr hx.2) (show 0 ≤ 1+x by linarith [hx.1])]
  have hY : (y-k)^2 ≤ 1 := by
    have h₀ : 0 ≤ 1+(y-k) := by linarith [hy.1,hk.2]
    have h₁ : 0 ≤ 1-(y-k) := by linarith [hy.2,hk.1]
    nlinarith [mul_nonneg h₀ h₁]
  have hZ : (rate*d)^2 ≤ 1/256 := by
    have hz : d^2 ≤ 1 := by nlinarith [mul_nonneg hd.1 (sub_nonneg.mpr hd.2), hd.2]
    rcases hrate with rfl | rfl <;> nlinarith
  have hE : 0 ≤ x^2+(y-k)^2+6*(rate*d)^2 := by positivity
  have hE' : x^2+(y-k)^2+6*(rate*d)^2 ≤ 5/2 := by linarith
  have hky : y*k ≤ (1/32 : ℝ) := by
    have h := mul_le_mul_of_nonneg_left hk.2 hy.1
    linarith [hy.2]
  have hQ : 0 ≤ x^2+k^2-2*y*k-1+(1/2) := by
    nlinarith [sq_nonneg k]
  have hprod := mul_nonneg hE hQ
  have hbase := mul_nonneg (sq_nonneg y) (sq_nonneg x)
  exact mul_nonneg (by positivity) (by nlinarith only [hprod,hbase,hE',hx₂])

private theorem b32_ee_positive (x y k e : ℝ)
    (hx : x ∈ Icc (4/5:ℝ) 1) (hy : y ∈ Icc (0:ℝ) (91/100))
    (hk : k ∈ Icc (-1/32:ℝ) (1/32)) (he : e ∈ UnitInterval) :
    0 ≤ 64*(1+y^2)*(49/512:ℝ)^2 * (1+2*k*y-y^2) *
      (-k^2+2*k*y+3*x^2-y^2-6*((49/512)*e)^2) := by
  have hx₂ : (16/25 : ℝ) ≤ x^2 := by nlinarith [mul_nonneg (sub_nonneg.mpr hx.1) (show 0 ≤ x+4/5 by linarith [hx.1])]
  have hy₂ : y^2 ≤ (91/100:ℝ)^2 := pow_le_pow_left₀ hy.1 hy.2 2
  have hk₂ : k^2 ≤ (1/32:ℝ)^2 := by
    nlinarith [mul_nonneg (show 0 ≤ 1/32-k by linarith [hk.2]) (show 0 ≤ 1/32+k by linarith [hk.1])]
  have hky : -(1/32:ℝ) ≤ k*y := by
    have h := mul_le_mul_of_nonneg_right hk.1 hy.1
    linarith [hy.2]
  have he₂ : e^2 ≤ 1 := by simpa using pow_le_pow_left₀ he.1 he.2 2
  exact mul_nonneg (mul_nonneg (by positivity) (by linarith))
    (by nlinarith only [hx₂,hy₂,hk₂,hky,he₂])

/-- Second derivative of the first-axis quartic in Lemma 6.9. -/
def B32AxisD (a b c d : ℝ) (s t : Bool) : ℝ :=
  let x := width a
  let y := height c
  let k := signed s (16*b/512)
  let rate : ℝ := if t then 1/16 else -(1/16)
  let E := x^2+(y-k)^2
  let Q := x^2+k^2-2*y*k-1
  let A := 32*(1+x^2+k^2)*rate^2*(E*Q+4*(1+y^2)*x^2)
  let C := 32*(1+x^2+k^2)*rate^4*Q
  2*A + 12*C*d^2

theorem B32AxisD_eq (a b c d : ℝ) (s t : Bool) :
    deriv (deriv (fun u => B32Numerator a b c u 0 s t)) d = B32AxisD a b c d s t := by
  let x := width a
  let y := height c
  let k := signed s (16*b/512)
  let rate : ℝ := if t then 1/16 else -(1/16)
  let E := x^2+(y-k)^2
  let Q := x^2+k^2-2*y*k-1
  let A := 32*(1+x^2+k^2)*rate^2*(E*Q+4*(1+y^2)*x^2)
  let C := 32*(1+x^2+k^2)*rate^4*Q
  have h : (fun u => B32Numerator a b c u 0 s t) = fun u => A*u^2+C*u^4 := by
    funext u
    unfold B32Numerator chordNumerator
    dsimp only [A,C,E,Q,rate,x,y,k]
    generalize width a = X
    generalize height c = Y
    generalize signed s (16*b/512) = K
    cases t <;> simp only [signed, Bool.false_eq_true, ↓reduceIte, pow_one] <;> ring
  rw [h, second_of_even_quartic]
  rfl

/-- Exact quartic restriction in the first shift variable in Lemma 6.9. -/
theorem B32_axis_d (a b c : ℝ) (s t : Bool)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (d : ℝ) (hd : d ∈ UnitInterval) :
    0 ≤ deriv (deriv (fun u => B32Numerator a b c u 0 s t)) d := by
  rw [B32AxisD_eq]
  obtain ⟨hx,hy,hk⟩ := b32_chart_bounds a b c s ha hb hc
  let rate : ℝ := if t then 1/16 else -(1/16)
  have hl : rate = 1/16 ∨ rate = -(1/16) := by cases t <;> simp [rate]
  convert b32_dd_positive _ _ _ d rate hx hy hk hd hl using 1
  dsimp [B32AxisD, rate]
  ring

/-- Second derivative of the second-axis quartic in Lemma 6.9. -/
def B32AxisE (a b c e : ℝ) (s : Bool) : ℝ :=
  let x := width a
  let y := height c
  let k := signed s (16*b/512)
  let J := 1+2*k*y-y^2
  let Q := -k^2+2*k*y+3*x^2-y^2
  let A := 32*(1+y^2)*(49/512:ℝ)^2*J*Q
  let C := -32*(1+y^2)*(49/512:ℝ)^4*J
  2*A + 12*C*e^2

theorem B32AxisE_eq (a b c e : ℝ) (s t : Bool) :
    deriv (deriv (fun u => B32Numerator a b c 0 u s t)) e = B32AxisE a b c e s := by
  let x := width a
  let y := height c
  let k := signed s (16*b/512)
  let J := 1+2*k*y-y^2
  let Q := -k^2+2*k*y+3*x^2-y^2
  let A := 32*(1+y^2)*(49/512:ℝ)^2*J*Q
  let C := -32*(1+y^2)*(49/512:ℝ)^4*J
  have h : (fun u => B32Numerator a b c 0 u s t) = fun u => A*u^2+C*u^4 := by
    funext u
    unfold B32Numerator chordNumerator
    dsimp only [A,C,J,Q,x,y,k]
    generalize width a = X
    generalize height c = Y
    generalize signed s (16*b/512) = K
    cases t <;> simp only [signed, Bool.false_eq_true, ↓reduceIte, pow_one] <;> ring
  rw [h, second_of_even_quartic]
  rfl

/-- Exact quartic restriction in the second shift variable in Lemma 6.9. -/
theorem B32_axis_e (a b c : ℝ) (s t : Bool)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (e : ℝ) (he : e ∈ UnitInterval) :
    0 ≤ deriv (deriv (fun u => B32Numerator a b c 0 u s t)) e := by
  rw [B32AxisE_eq]
  obtain ⟨hx,hy,hk⟩ := b32_chart_bounds a b c s ha hb hc
  convert b32_ee_positive _ _ _ e hx hy hk he using 1
  dsimp [B32AxisE]
  ring

/-- The two boundary signs are discharged by the exact quartic restrictions. -/
theorem B32_numerator_from_direction (a b c : ℝ) (s t : Bool)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (hdir : ∀ x y v : ℝ, x+v ∈ Icc (0:ℝ) 1 → y+2*v ∈ Icc (0:ℝ) 1 →
      0 ≤ deriv (fun u => B32Numerator a b c (x+u) (y+2*u) s t) v) :
    ∀ d ∈ Icc (0:ℝ) 1, ∀ e ∈ Icc (0:ℝ) 1, 0 ≤ B32Numerator a b c d e s t :=
  B32_numerator_from_signs a b c s t
    (B32_axis_d a b c s t ha hb hc) (B32_axis_e a b c s t ha hb hc) hdir

end FivePointEnergy.PaperV4
