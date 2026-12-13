module
public import FivePointEnergy.PaperV4.B32Signs
import Mathlib.Tactic.Ring

@[expose] public section
noncomputable section
namespace FivePointEnergy.PaperV4

open FivePointEnergy.Tasks.G3.PaperCube

/-- Directional derivative in (1,2) of the actual numerator in Lemma 6.9.
The factors are the original chord terms and their directional derivatives. -/
def B32Direction (a b c d e : ℝ) (s t : Bool) : ℝ :=
  let x := width a
  let y := height c
  let k := signed s (16*b/512)
  let dz := signed t (1/16)
  let du : ℝ := 49/256
  let z := dz*d
  let u := 49*e/512
  let n := 1+z^2+y^2
  let dn := 2*z*dz
  let L := 1+(x+u)^2+k^2
  let R := 1+(-x+u)^2+k^2
  let dL := 2*(x+u)*du
  let dR := 2*(-x+u)*du
  let P := (x+u-z)^2+(y-k)^2
  let M := (-x+u-z)^2+(y-k)^2
  let dP := 2*(x+u-z)*(du-dz)
  let dM := 2*(-x+u-z)*(du-dz)
  let E := x^2+(y-k)^2
  let N := (1+y^2)*(1+x^2+k^2)
  16 * (((dn*L+n*dL)*M+n*L*dM)*E +
    ((dn*R+n*dR)*P+n*R*dP)*E - 2*N*(dP*M+P*dM))

set_option maxRecDepth 4096 in
set_option maxHeartbeats 1200000 in
theorem B32Direction_hasDerivAt (a b c d e v : ℝ) (s t : Bool) :
    HasDerivAt (fun u => B32Numerator a b c (d+u) (e+2*u) s t)
      (B32Direction a b c (d+v) (e+2*v) s t) v := by
  let x := width a
  let y := height c
  let k := signed s (16*b/512)
  let dz := signed t (1/16)
  let z (u : ℝ) := dz*(d+u)
  let w (u : ℝ) := (49/512:ℝ)*(e+2*u)
  let du : ℝ := 49/256
  have hz : HasDerivAt z dz v := by
    simpa [z] using ((hasDerivAt_id v).const_add d).const_mul dz
  have hw : HasDerivAt w du v := by
    convert (((hasDerivAt_id v).const_mul (2:ℝ)).const_add e).const_mul (49/512:ℝ) using 1
    · rfl
    · norm_num [du]
  let E := x^2+(y-k)^2
  let N := (1+y^2)*(1+x^2+k^2)
  have hN := (hz.pow 2).const_add (1+y^2)
  have hL := (((hw.const_add x).pow 2).const_add (1+k^2))
  have hR := (((hw.const_add (-x)).pow 2).const_add (1+k^2))
  have hP := ((((hw.const_add x).sub hz).pow 2).const_add ((y-k)^2))
  have hM := ((((hw.const_add (-x)).sub hz).pow 2).const_add ((y-k)^2))
  have h := (((((hN.mul hL).mul hM).mul_const E).add
    (((hN.mul hR).mul hP).mul_const E)).sub
    ((hP.mul hM).const_mul (2*N))).const_mul 16
  convert h using 1
  · funext u
    unfold B32Numerator chordNumerator
    simp only [Pi.mul_apply, Pi.add_apply, Pi.sub_apply, Pi.pow_apply, x,y,z,w,dz,k,E,N]
    generalize width a = X
    generalize height c = Y
    generalize signed s (16*b/512) = K
    generalize d+u = D
    generalize e+2*u = F
    cases t <;> simp only [signed, Bool.false_eq_true, ↓reduceIte, pow_one] <;> ring
  · unfold B32Direction
    simp only [Pi.mul_apply, Pi.sub_apply, Pi.pow_apply, x,y,z,w,dz,du,k,E,N]
    generalize width a = X
    generalize height c = Y
    generalize signed s (16*b/512) = K
    generalize signed t (1/16) = Z
    generalize d+v = D
    generalize e+2*v = F
    ring
/-- The direction polynomial is the remaining sign input after the two axis estimates. -/
theorem B32_numerator_from_direction_polynomial (a b c : ℝ) (s t : Bool)
    (ha : a ∈ UnitInterval) (hb : b ∈ UnitInterval) (hc : c ∈ UnitInterval)
    (hsign : ∀ d ∈ UnitInterval, ∀ e ∈ UnitInterval, 0 ≤ B32Direction a b c d e s t) :
    ∀ d ∈ UnitInterval, ∀ e ∈ UnitInterval, 0 ≤ B32Numerator a b c d e s t := by
  refine B32_numerator_from_direction a b c s t ha hb hc ?_
  intro x y v hx hy
  rw [(B32Direction_hasDerivAt a b c x y v s t).deriv]
  exact hsign (x+v) hx (y+2*v) hy

end FivePointEnergy.PaperV4
