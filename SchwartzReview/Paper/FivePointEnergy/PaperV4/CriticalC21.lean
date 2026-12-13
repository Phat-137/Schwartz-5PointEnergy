module

public import FivePointEnergy.PaperV4.CriticalC1C22
public import FivePointEnergy.Tasks.G4.Task_G4_7.Common

@[expose] public section

namespace FivePointEnergy.PaperV4

open FivePointEnergy Contracts TaskStatements.G4 Tasks.G4 CriticalWPD
open _root_.FivePointEnergy.Tasks.G4.Task_G4_7.Common (energyN otherPairEnergy_two)

/-- Numerator of the difference in `LemmaC21.m`, written as a polynomial in the
two unit-box variables before dividing by the square of their difference. -/
def c21Numerator (n : ℕ) : Poly :=
  let u := criticalX
  let v := criticalY
  let w := criticalZ
  let p := 4096+u^2
  let q := 4096+v^2
  let r := 2^26+w^2
  let s := u^2+v^2
  (2^15)^n * w^(2*n) * (2*(p^n+q^n)*s^n+4*(p*q)^n) -
    s^n * (4*2^n*r^n*w^(2*n)+4*r^(2*n))

def c21Cleared {R : Type*} [CommRing R] (n : ℕ) (a b : R) : R :=
  let u := 55+a
  let v := 55+b
  let w := 64*(u+v)+(u-v)^2
  let p := 4096+u^2
  let q := 4096+v^2
  let r := 2^26+w^2
  let s := u^2+v^2
  (2^15)^n * w^(2*n) * (2*(p^n+q^n)*s^n+4*(p*q)^n) -
    s^n * (4*2^n*r^n*w^(2*n)+4*r^(2*n))

theorem c21_eval_numerator (n : ℕ) (a b : ℝ) :
    eval (c21Numerator n) a b = c21Cleared n a b := by
  simp only [c21Numerator, c21Cleared, criticalX, criticalY, criticalZ,
    eval_add, eval_sub, eval_mul, eval_pow, eval_ofNat, eval_X, eval_Y]
  push_cast
  rfl

theorem c21Cleared_map {R S : Type*} [CommRing R] [CommRing S]
    (f : R →+* S) (n : ℕ) (a b : R) :
    f (c21Cleared n a b) = c21Cleared n (f a) (f b) := by
  simp only [c21Cleared, map_add, map_sub, map_mul, map_pow, map_ofNat]

set_option maxRecDepth 100000 in
theorem c21Numerator_two_wpd : checkDiagonal (0-c21Numerator 1) = true := by decide +kernel

theorem c21Cleared_eq (n : ℕ) {x y : ℝ} (hx : 0 < x)
    (hz : 0 < diagonalMap x y) :
    c21Cleared n (64*x-55) (64*y-55) =
      ((2:ℝ)^29 * ((64*x)^2+(64*y)^2) * (8192*diagonalMap x y)^2)^n *
        (energyN n x y - energyN n (diagonalMap x y) (diagonalMap x y)) := by
  have hu : 55+(64*x-55) = 64*x := by ring
  have hv : 55+(64*y-55) = 64*y := by ring
  have hw : 64*(64*x+64*y)+(64*x-64*y)^2 = 8192*diagonalMap x y := by
    unfold diagonalMap
    ring
  simp only [c21Cleared, hu,hv,hw]
  generalize hz' : diagonalMap x y = z
  have hz0 : 0 < z := hz' ▸ hz
  let w : ℝ := (8192*z)^2
  let s : ℝ := (64*x)^2+(64*y)^2
  let p : ℝ := 4096+(64*x)^2
  let q : ℝ := 4096+(64*y)^2
  let r : ℝ := 2^26+w
  rw [pow_mul, pow_mul]
  change (2^15:ℝ)^n*w^n*(2*(p^n+q^n)*s^n+4*(p*q)^n) -
    s^n*(4*2^n*r^n*w^n+4*(r^2)^n) =
    ((2:ℝ)^29*s*w)^n*(energyN n x y-energyN n z z)
  have hp : p = 2^14*poleBase x := by simp [p,poleBase]; ring
  have hq : q = 2^14*poleBase y := by simp [q,poleBase]; ring
  have hr : r = 2^28*poleBase z := by simp [r,w,poleBase]; ring
  have hxy : p*q = 2^14*s*crossBase x y := by
    have hsum : 0 < x^2+y^2 := add_pos_of_pos_of_nonneg (sq_pos_of_pos hx) (sq_nonneg _)
    simp only [p,q,s,crossBase]
    field_simp
    ring
  have hzz : r^2 = 2^29*w*crossBase z z := by
    simp only [r,w,crossBase]
    rw [show z^2+z^2 = 2*z^2 by ring]
    field_simp
    ring
  have h29 : ((2:ℝ)^15)^n * ((2:ℝ)^14)^n = ((2:ℝ)^29)^n := by
    rw [← mul_pow]
    norm_num
  have h28 : (2:ℝ)^n * ((2:ℝ)^28)^n = ((2:ℝ)^29)^n := by
    rw [← mul_pow]
    norm_num
  rw [hxy,hzz,hp,hq,hr]
  simp only [mul_pow,energyN]
  calc
    _ = (((2:ℝ)^15)^n*((2:ℝ)^14)^n)*s^n*w^n*
          (2*poleBase x^n+2*poleBase y^n+4*crossBase x y^n) -
        ((2:ℝ)^n*((2:ℝ)^28)^n)*s^n*w^n*(4*poleBase z^n) -
        ((2:ℝ)^29)^n*s^n*w^n*(4*crossBase z z^n) := by ring
    _ = _ := by rw [h29,h28]; ring

/-- The strict sign at the first exponent in the proof of C21. -/
theorem C21_two_wpd {x y : ℝ} (hx : x ∈ criticalInterval) (hy : y ∈ criticalInterval)
    (hne : x ≠ y) :
    otherPairEnergy 2 x y < otherPairEnergy 2 (diagonalMap x y) (diagonalMap x y) := by
  simp only [otherPairEnergy_two]
  have hp : ∀ {t : ℝ}, t ∈ criticalInterval → 0 < t := fun ht =>
    (by norm_num : (0:ℝ) < 55/64).trans_le ht.1
  have hz := hp (Task_G4_1.diagonalMap_mem_criticalInterval hx hy)
  have hx0 := hp hx
  have hdiff : 64*x-55 ≠ 64*y-55 := fun h => hne (by linarith)
  have hh := (checkDiagonal_sound (critical_unit hx) (critical_unit hy) c21Numerator_two_wpd).2.mpr hdiff
  rw [eval_sub, eval_ofNat, Nat.cast_zero, c21_eval_numerator, c21Cleared_eq 1 hx0 hz,
    zero_sub, ← mul_neg, neg_sub] at hh
  exact sub_pos.mp (pos_of_mul_pos_right hh (by positivity))

end FivePointEnergy.PaperV4
