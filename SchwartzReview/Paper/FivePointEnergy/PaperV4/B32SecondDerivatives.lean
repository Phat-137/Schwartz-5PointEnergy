module

public import FivePointEnergy.PaperV4.B32Direction
import Mathlib.Tactic.Ring

@[expose] public section
noncomputable section

namespace FivePointEnergy.PaperV4

open FivePointEnergy.Tasks.G3.PaperCube

/-- Value and first two derivatives along an affine line. -/
structure B32Jet where
  value : ℝ
  first : ℝ
  second : ℝ

def B32Jet.add (f g : B32Jet) : B32Jet :=
  ⟨f.value + g.value, f.first + g.first, f.second + g.second⟩

def B32Jet.mul (f g : B32Jet) : B32Jet :=
  ⟨f.value * g.value, f.first * g.value + f.value * g.first,
    f.second * g.value + 2 * f.first * g.first + f.value * g.second⟩

def B32Jet.scale (c : ℝ) (f : B32Jet) : B32Jet :=
  ⟨c * f.value, c * f.first, c * f.second⟩

def B32Jet.affineSquare (p v c : ℝ) : B32Jet :=
  ⟨p^2 + c, 2*p*v, 2*v^2⟩

private def B32Jet.Valid (f : ℝ → B32Jet) : Prop :=
  (∀ t, HasDerivAt (fun u => (f u).value) (f t).first t) ∧
    (∀ t, HasDerivAt (fun u => (f u).first) (f t).second t)

private theorem B32Jet.Valid.add {f g : ℝ → B32Jet}
    (hf : B32Jet.Valid f) (hg : B32Jet.Valid g) :
    B32Jet.Valid (fun t => (f t).add (g t)) :=
  ⟨fun t => (hf.1 t).add (hg.1 t), fun t => (hf.2 t).add (hg.2 t)⟩

private theorem B32Jet.Valid.scale {f : ℝ → B32Jet}
    (hf : B32Jet.Valid f) (c : ℝ) :
    B32Jet.Valid (fun t => (f t).scale c) :=
  ⟨fun t => (hf.1 t).const_mul c, fun t => (hf.2 t).const_mul c⟩

private theorem B32Jet.Valid.mul {f g : ℝ → B32Jet}
    (hf : B32Jet.Valid f) (hg : B32Jet.Valid g) :
    B32Jet.Valid (fun t => (f t).mul (g t)) := by
  refine ⟨fun t => (hf.1 t).mul (hg.1 t), fun t => ?_⟩
  convert (((hf.2 t).mul (hg.1 t)).add ((hf.1 t).mul (hg.2 t))) using 1
  · rfl
  · dsimp [B32Jet.mul]
    ring

private theorem validAffineSquare (p v c : ℝ) :
    B32Jet.Valid (fun t => B32Jet.affineSquare (p+v*t) v c) := by
  have h (t : ℝ) : HasDerivAt (fun u => p+v*u) v t := by
    simpa using (((hasDerivAt_id t).const_mul v).const_add p)
  refine ⟨fun t => ?_, fun t => ?_⟩
  · convert ((h t).pow 2).add_const c using 1
    · rfl
    · dsimp [B32Jet.affineSquare]
      ring
  · convert (h t).const_mul (2*v) using 1
    · funext u
      dsimp [B32Jet.affineSquare]
      ring
    · dsimp [B32Jet.affineSquare]
      ring

/-- The common numerator along a line in the two shift coordinates, with its
first two derivatives given by the product rule. -/
def B32NumeratorJet (x y k z u dz du : ℝ) : B32Jet :=
  let n := B32Jet.affineSquare z dz (1+y^2)
  let l := B32Jet.affineSquare (x+u) du (1+k^2)
  let r := B32Jet.affineSquare (-x+u) du (1+k^2)
  let p := B32Jet.affineSquare (x+u-z) (du-dz) ((y-k)^2)
  let m := B32Jet.affineSquare (-x+u-z) (du-dz) ((y-k)^2)
  let E := x^2+(y-k)^2
  let N := (1+y^2)*(1+x^2+k^2)
  ((((n.mul l).mul m).add ((n.mul r).mul p)).scale E |>.add ((p.mul m).scale (-2*N))).scale 16

private theorem validB32NumeratorJet (x y k z u dz du : ℝ) :
    B32Jet.Valid (fun v => B32NumeratorJet x y k (z+dz*v) (u+du*v) dz du) := by
  have hn := validAffineSquare z dz (1+y^2)
  have hl := validAffineSquare (x+u) du (1+k^2)
  have hr := validAffineSquare (-x+u) du (1+k^2)
  have hp := validAffineSquare (x+u-z) (du-dz) ((y-k)^2)
  have hm := validAffineSquare (-x+u-z) (du-dz) ((y-k)^2)
  have hj := ((((hn.mul hl).mul hm).add ((hn.mul hr).mul hp)).scale (x^2+(y-k)^2) |>.add
    ((hp.mul hm).scale (-2*((1+y^2)*(1+x^2+k^2))))).scale 16
  have hL (v : ℝ) : x+(u+du*v) = (x+u)+du*v := by ring
  have hR (v : ℝ) : -x+(u+du*v) = (-x+u)+du*v := by ring
  have hP (v : ℝ) : x+u+du*v-(z+dz*v) = (x+u-z)+(du-dz)*v := by ring
  have hM (v : ℝ) : -x+u+du*v-(z+dz*v) = (-x+u-z)+(du-dz)*v := by ring
  simpa only [B32NumeratorJet, hP, hM, hL, hR] using hj

/-- Pure second derivative in coordinate d, with the other four coordinates fixed. -/
def B32SecondD (a b c d e : ℝ) (s t : Bool) : ℝ :=
  (B32NumeratorJet (width a) (height c) (signed s (16*b/512))
    (signed t (1/16)*d) (49*e/512) (signed t (1/16)) 0).second

/-- Pure second derivative in coordinate e, with the other four coordinates fixed. -/
def B32SecondE (a b c d e : ℝ) (s t : Bool) : ℝ :=
  (B32NumeratorJet (width a) (height c) (signed s (16*b/512))
    (signed t (1/16)*d) (49*e/512) 0 (49/512)).second

set_option maxHeartbeats 1600000 in
private theorem B32NumeratorJet_value (a b c d e dz du : ℝ) (s t : Bool) :
    (B32NumeratorJet (width a) (height c) (signed s (16*b/512))
      (signed t (1/16)*d) (49*e/512) dz du).value =
        B32Numerator a b c d e s t := by
  simp only [B32NumeratorJet, B32Jet.add, B32Jet.mul, B32Jet.scale,
    B32Jet.affineSquare, B32Numerator, chordNumerator, pow_one]
  generalize width a = X
  generalize height c = Y
  generalize signed s (16*b/512) = K
  cases t <;> simp [signed] <;> ring

theorem B32SecondD_eq (a b c d e : ℝ) (s t : Bool) :
    deriv (deriv (fun u => B32Numerator a b c u e s t)) d = B32SecondD a b c d e s t := by
  let j u := B32NumeratorJet (width a) (height c) (signed s (16*b/512))
    (signed t (1/16)*u) (49*e/512) (signed t (1/16)) 0
  have hj : B32Jet.Valid j := by
    simpa [j] using validB32NumeratorJet (width a) (height c) (signed s (16*b/512))
      0 (49*e/512) (signed t (1/16)) 0
  have hv : (fun u => (j u).value) = fun u => B32Numerator a b c u e s t :=
    funext fun u => B32NumeratorJet_value a b c u e _ _ s t
  rw [← hv, show deriv (fun u => (j u).value) = fun u => (j u).first from
    funext fun u => (hj.1 u).deriv]
  exact (hj.2 d).deriv

theorem B32SecondE_eq (a b c d e : ℝ) (s t : Bool) :
    deriv (deriv (fun u => B32Numerator a b c d u s t)) e = B32SecondE a b c d e s t := by
  let j u := B32NumeratorJet (width a) (height c) (signed s (16*b/512))
    (signed t (1/16)*d) ((49/512)*u) 0 (49/512)
  have hj : B32Jet.Valid j := by
    simpa [j] using validB32NumeratorJet (width a) (height c) (signed s (16*b/512))
      (signed t (1/16)*d) 0 0 (49/512)
  have hv : (fun u => (j u).value) = fun u => B32Numerator a b c d u s t := by
    funext u
    have he : (49/512 : ℝ)*u = 49*u/512 := by ring
    simpa only [j, he] using B32NumeratorJet_value a b c d u 0 (49/512) s t
  rw [← hv, show deriv (fun u => (j u).value) = fun u => (j u).first from
    funext fun u => (hj.1 u).deriv]
  have he : (49/512 : ℝ)*e = 49*e/512 := by ring
  simpa [j, B32SecondE, he] using (hj.2 e).deriv

end FivePointEnergy.PaperV4
