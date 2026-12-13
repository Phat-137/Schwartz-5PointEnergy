module

public import FivePointEnergy.PaperV4.CriticalWPD
public import FivePointEnergy.Tasks.G4.Task_G4_3.C31
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

@[expose] public section

namespace FivePointEnergy.PaperV4

open Contracts TaskStatements.G4 Tasks.G4
open Task_G4_3.C31 (rpowSecond oppositeD crossDx crossDxx thetaXX_eq)
open CriticalWPD

/-- `LemmaC3.m` multiplies `4 - Θₓₓ(12,(43+21a)/64,(43+21b)/64)` by
`2^82 * (43+21a)^14 * ((43+21a)^2+(43+21b)^2)^8`. -/
def c3Numerator : Poly :=
  let u := 43+21*X
  let v := 43+21*Y
  let U := 4096+u^2
  let V := 4096+v^2
  let S := u^2+v^2
  u^14*S^8*(4*2^82 - 2^12*(60*U^4*u^2+6*U^5)) -
    S^8*(30*U^8*(u^4-2^24)^2+3*U^10*(3*2^24+u^4)) -
    2^12*u^14*(120*(U*V)^4*u^2*(v^4-2^24)^2+12*(U*V)^5*(2^24-v^4)*(3*u^2-v^2))

set_option maxRecDepth 100000 in
theorem c3Numerator_wpd : checkStrict c3Numerator = true := by decide +kernel

private theorem thetaXX_cleared_terms {u v : ℝ} (hu : 0 < u) (hv : 0 < v) :
    let U := 4096+u^2
    let V := 4096+v^2
    let S := u^2+v^2
    thetaXX 12 (u/64) (v/64) =
      (30*U^8*(u^4-2^24)^2+3*U^10*(3*2^24+u^4))/(2^82*u^14) +
      (60*U^4*u^2+6*U^5)/2^70 +
      (120*(U*V)^4*u^2*(v^4-2^24)^2+12*(U*V)^5*(2^24-v^4)*(3*u^2-v^2))/(2^70*S^8) := by
  have hx : 0 < u/64 := by positivity
  have hu0 : u ≠ 0 := hu.ne'
  have hS : u^2 + v^2 ≠ 0 := (add_pos_of_pos_of_nonneg (sq_pos_of_pos hu) (sq_nonneg _)).ne'
  have ho : oppositeBase (u/64) = (4096+u^2)^2/(2^16*u^2) := by
    unfold oppositeBase; field_simp; ring
  have hd : oppositeD (u/64) = (u^4-2^24)/(2^9*u^3) := by
    unfold oppositeD; field_simp; ring
  have hdd : (3+(u/64)^4)/(8*(u/64)^4) = (3*2^24+u^4)/(8*u^4) := by
    field_simp; ring
  have hp : poleBase (u/64) = (4096+u^2)/2^14 := by unfold poleBase; ring
  have hc : crossBase (u/64) (v/64) = (4096+u^2)*(4096+v^2)/(2^14*(u^2+v^2)) := by
    have h : (u/64)^2+(v/64)^2 = (u^2+v^2)/4096 := by ring
    unfold crossBase
    rw [h]; field_simp; ring
  have hcd : crossDx (u/64) (v/64) = u*(v^4-2^24)/(2^7*(u^2+v^2)^2) := by
    have h : (u/64)^2+(v/64)^2 = (u^2+v^2)/4096 := by ring
    unfold crossDx
    rw [h]; field_simp; ring
  have hcdd : crossDxx (u/64) (v/64) = (2^24-v^4)*(3*u^2-v^2)/(2*(u^2+v^2)^3) := by
    have h : (u/64)^2+(v/64)^2 = (u^2+v^2)/4096 := by ring
    unfold crossDxx
    rw [h]; field_simp; ring
  intro U V S
  have ho' : rpowSecond 6 (oppositeBase (u/64)) (oppositeD (u/64)) ((3+(u/64)^4)/(8*(u/64)^4)) =
      (30*U^8*(u^4-2^24)^2+3*U^10*(3*2^24+u^4))/(2^82*u^14) := by
    unfold rpowSecond
    rw [ho, hd, hdd, show (6:ℝ)-2 = (4:ℕ) by norm_num,
      show (6:ℝ)-1 = (5:ℕ) by norm_num, Real.rpow_natCast, Real.rpow_natCast]
    change 6*5*(U^2/(2^16*u^2))^4*((u^4-2^24)/(2^9*u^3))^2 +
      6*(U^2/(2^16*u^2))^5*((3*2^24+u^4)/(8*u^4)) = _
    field_simp; ring
  have hp' : 2 * rpowSecond 6 (poleBase (u/64)) (u/64/2) (1/2) =
      (60*U^4*u^2+6*U^5)/2^70 := by
    unfold rpowSecond
    rw [hp, show (6:ℝ)-2 = (4:ℕ) by norm_num,
      show (6:ℝ)-1 = (5:ℕ) by norm_num, Real.rpow_natCast, Real.rpow_natCast]
    change 2*(6*5*(U/2^14)^4*(u/64/2)^2+6*(U/2^14)^5*(1/2)) = _
    ring
  have hc' : 4 * rpowSecond 6 (crossBase (u/64) (v/64)) (crossDx (u/64) (v/64))
      (crossDxx (u/64) (v/64)) =
      (120*(U*V)^4*u^2*(v^4-2^24)^2+12*(U*V)^5*(2^24-v^4)*(3*u^2-v^2))/(2^70*S^8) := by
    unfold rpowSecond
    rw [hc, hcd, hcdd, show (6:ℝ)-2 = (4:ℕ) by norm_num,
      show (6:ℝ)-1 = (5:ℕ) by norm_num, Real.rpow_natCast, Real.rpow_natCast]
    change 4*(6*5*(U*V/(2^14*S))^4*(u*(v^4-2^24)/(2^7*S^2))^2 +
      6*(U*V/(2^14*S))^5*((2^24-v^4)*(3*u^2-v^2)/(2*S^3))) = _
    have hS' : S ≠ 0 := hS
    field_simp; ring
  rw [thetaXX_eq (by norm_num : (0:ℝ)<12) hx (by positivity), show (12:ℝ)/2 = 6 by norm_num,
    ho', hp', hc']

theorem C3_thetaXX_twelve_wpd {x y : ℝ} (hx : x ∈ broadInterval) (hy : y ∈ broadInterval) :
    thetaXX 12 x y ≤ 4 := by
  let a := (64*x-43)/21
  let b := (64*y-43)/21
  have ha : a ∈ Set.Icc (0:ℝ) 1 := by
    change x ∈ Set.Icc (43/64) 1 at hx
    exact ⟨by dsimp [a]; linarith [hx.1], by dsimp [a]; linarith [hx.2]⟩
  have hb : b ∈ Set.Icc (0:ℝ) 1 := by
    change y ∈ Set.Icc (43/64) 1 at hy
    exact ⟨by dsimp [b]; linarith [hy.1], by dsimp [b]; linarith [hy.2]⟩
  have h := checkStrict_sound c3Numerator ha hb c3Numerator_wpd
  let u := 43+21*a
  let v := 43+21*b
  have hx' : u/64 = x := by dsimp [u,a]; ring
  have hy' : v/64 = y := by dsimp [v,b]; ring
  have hu : 0 < u := by dsimp [u,a]; linarith [Task_G4_1.broadInterval_pos hx]
  have hv : 0 < v := by dsimp [v,b]; linarith [Task_G4_1.broadInterval_pos hy]
  have hu0 : u ≠ 0 := hu.ne'
  have ht := thetaXX_cleared_terms hu hv
  dsimp only at ht
  rw [hx',hy'] at ht
  have f : eval c3Numerator a b = (2^82*u^14*(u^2+v^2)^8)*(4-thetaXX 12 x y) := by
    simp only [c3Numerator, eval_X, eval_Y, eval_add, eval_mul, eval_sub, eval_pow, eval_ofNat]
    change u^14*(u^2+v^2)^8*(4*2^82 - 2^12*(60*(4096+u^2)^4*u^2+6*(4096+u^2)^5)) -
      (u^2+v^2)^8*(30*(4096+u^2)^8*(u^4-2^24)^2+3*(4096+u^2)^10*(3*2^24+u^4)) -
      2^12*u^14*(120*((4096+u^2)*(4096+v^2))^4*u^2*(v^4-2^24)^2+
        12*((4096+u^2)*(4096+v^2))^5*(2^24-v^4)*(3*u^2-v^2)) = _
    rw [ht]
    generalize 4096+u^2 = U
    generalize 4096+v^2 = V
    generalize hS : u^2+v^2 = S
    have hS0 : S ≠ 0 := (hS ▸ (by positivity : 0 < u^2+v^2)).ne'
    field_simp; ring
  rw [f] at h
  exact (sub_pos.mp (pos_of_mul_pos_right h (by positivity))).le

end FivePointEnergy.PaperV4
