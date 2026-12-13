module

public import FivePointEnergy.Tasks.G3.Task_G3_2
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

@[expose] public section
noncomputable section

namespace FivePointEnergy.PaperV4

open Real

def b21Factor (u v : ℝ) : ℝ := 1 + u^2 + v^2

/-- Lemma 6.6 (B21) in the paper's rotated coordinates.
The two differences at exponent 2 are compared separately. -/
theorem lemma66_normalized (s x h y : ℝ) (hs : 2 ≤ s) (hx : 0 < x) (hx₁ : x < 1) :
    let a := b21Factor (-x+h) y
    let b := b21Factor (x+h) y
    let m := b21Factor x 0
    let A := (a*b/(16*x^2))^(s/2) - (m*m/(16*x^2))^(s/2)
    let B := (a/4)^(s/2) + (b/4)^(s/2) - 2*(m/4)^(s/2)
    0 ≤ A ∧ 0 ≤ B ∧ (A = 0 ↔ h = 0 ∧ y = 0) ∧ (B = 0 ↔ h = 0 ∧ y = 0) := by
  intro a b m A B
  have hm : 0 < m := by dsimp [m, b21Factor]; positivity
  have ha : 0 < a := by dsimp [a, b21Factor]; positivity
  have hb : 0 < b := by dsimp [b, b21Factor]; positivity
  have hu : 1 ≤ s/2 := by linarith
  have hu' : 0 < s/2 := by linarith
  have hA₂ : a*b/(16*x^2) - m*m/(16*x^2) =
      (h^4 + y^2*(2+2*x^2+y^2) + 2*h^2*(1-x^2+y^2))/(16*x^2) := by
    dsimp [a, b, m, b21Factor]
    rw [← sub_div]
    congr 1
    ring
  have hB₂ : a/4+b/4-2*(m/4) = (y^2+h^2)/2 := by
    dsimp [a, b, m, b21Factor]
    ring
  have hz : h = 0 ∧ y = 0 → A = 0 ∧ B = 0 := by
    rintro ⟨rfl,rfl⟩
    simp [A, B, a, b, m, b21Factor]
    ring
  by_cases hzero : h = 0 ∧ y = 0
  · obtain ⟨ha0,hb0⟩ := hz hzero
    simp [ha0, hb0, hzero]
  have hsq : 0 < 1-x^2+y^2 := by
    nlinarith [mul_pos (show 0 < 1-x by linarith) (show 0 < 1+x by linarith),
      sq_nonneg y]
  have hsum : 0 < y^2+h^2 := by
    rcases eq_or_ne h 0 with he | he
    · have hy : y ≠ 0 := fun hy => hzero ⟨he,hy⟩
      exact add_pos_of_pos_of_nonneg (sq_pos_of_ne_zero hy) (sq_nonneg _)
    · exact add_pos_of_nonneg_of_pos (sq_nonneg _) (sq_pos_of_ne_zero he)
  have hp : 0 < A := by
    apply sub_pos.mpr
    apply rpow_lt_rpow (by positivity) _ hu'
    apply sub_pos.mp
    rw [hA₂]
    apply div_pos _ (by positivity)
    have hh := mul_nonneg (sq_nonneg y) (show 0 ≤ 2+2*x^2+y^2 by positivity)
    have hy := mul_nonneg (sq_nonneg h) hsq.le
    rcases eq_or_ne h 0 with he | he
    · have hy' : 0 < y^2 := by rw [he] at hsum; simpa using hsum
      have hp' := mul_pos hy' (show 0 < 2+2*x^2+y^2 by positivity)
      nlinarith only [hp', hy, sq_nonneg (h^2)]
    · have hp' := mul_pos (sq_pos_of_ne_zero he) hsq
      nlinarith only [hp', hh, sq_nonneg (h^2)]
  have hq : 0 < B := by
    let mid := (a+b)/8
    have hmid : 0 < mid := by dsimp [mid]; positivity
    have hmMid : m/4 < mid := by dsimp [mid]; linarith [hB₂, hsum]
    have hlt : (m/4)^(s/2) < mid^(s/2) := rpow_lt_rpow (by positivity) hmMid hu'
    have ta := Tasks.G3.Task_G3_2.rpow_tangent hu hmid (show 0 ≤ a/4 by positivity)
    have tb := Tasks.G3.Task_G3_2.rpow_tangent hu hmid (show 0 ≤ b/4 by positivity)
    have hcancel : s/2*mid^(s/2-1)*(a/4-mid) + s/2*mid^(s/2-1)*(b/4-mid) = 0 := by
      dsimp [mid]
      ring
    dsimp [B]
    linarith
  simp [hp.le, hq.le, hp.ne', hq.ne', hzero]

open FivePointEnergy.Contracts

private theorem b21ChartPair (s x h y : ℝ) (hs : 2 ≤ s) (hx : 0 < x) :
    riesz s (chordSq (inverseStereo (plane (-x+h) y)) (inverseStereo (plane (x+h) y))) =
      (b21Factor (-x+h) y*b21Factor (x+h) y/(16*x^2))^(s/2) := by
  rw [chordSq_inverseStereo, dist_eq_norm, plane_sub_norm_sq, plane_norm_sq, plane_norm_sq]
  simp only [plane_zero, plane_one, sub_self, zero_pow (by decide : (2:ℕ) ≠ 0), add_zero]
  have hdiff : -x + h - (x + h) = -2*x := by ring
  rw [hdiff, Tasks.G3.Task_G3_2.riesz_eq (by linarith : 0 < s) (by positivity), inv_div]
  congr 1
  simp only [b21Factor]
  ring

private theorem b21North (s u v : ℝ) (hs : 2 ≤ s) :
    riesz s (chordSq (inverseStereo (plane u v)) northPole) = (b21Factor u v/4)^(s/2) := by
  rw [chordSq_inverseStereo_northPole, plane_norm_sq, plane_zero, plane_one]
  rw [Tasks.G3.Task_G3_2.riesz_eq (by linarith : 0 < s) (by positivity), inv_div]
  congr 1
  unfold b21Factor
  ring

/-- The two Riesz energy differences of Lemma 6.6, for the four points in
the rotated coordinates of the paper. The equality condition says the original midpoint is zero. -/
theorem lemma66 (s x h y : ℝ) (hs : 2 ≤ s) (hx : 0 < x) (hx₁ : x < 1) :
    let pu := inverseStereo (plane (-x+h) y)
    let pv := inverseStereo (plane (x+h) y)
    let qu := inverseStereo (plane (-x) 0)
    let qv := inverseStereo (plane x 0)
    let A := riesz s (chordSq pu pv) - riesz s (chordSq qu qv)
    let B := riesz s (chordSq pu northPole) + riesz s (chordSq pv northPole) -
      (riesz s (chordSq qu northPole) + riesz s (chordSq qv northPole))
    0 ≤ A ∧ 0 ≤ B ∧ (A = 0 ↔ h = 0 ∧ y = 0) ∧ (B = 0 ↔ h = 0 ∧ y = 0) := by
  dsimp only
  have hp := b21ChartPair s x h y hs hx
  have hq := b21ChartPair s x 0 0 hs hx
  simp only [add_zero] at hq
  rw [hp, hq, b21North s (-x+h) y hs, b21North s (x+h) y hs,
    b21North s (-x) 0 hs, b21North s x 0 hs]
  have hsame : b21Factor (-x) 0 = b21Factor x 0 := by simp [b21Factor]
  rw [hsame, ← two_mul ((b21Factor x 0/4)^(s/2))]
  exact lemma66_normalized s x h y hs hx hx₁

open Tasks.G3.Task_G3_2 (tri triR)

/-- Rotate an arbitrary pair to the B21 coordinates. The two energy
differences control the centered triple and identify its equality case. -/
theorem center_via_B21 (s : ℝ) (hs : 2 ≤ s) {a b : Plane}
    (hab : 0 < dist a b) (hshort : dist a b < 2) :
    triR (s/2) (dist a b/2) ≤ tri (s/2) (1+‖a‖^2) (1+‖b‖^2) (dist a b^2) ∧
      (triR (s/2) (dist a b/2) = tri (s/2) (1+‖a‖^2) (1+‖b‖^2) (dist a b^2) →
        a 0+b 0=0 ∧ a 1+b 1=0) := by
  let D := dist a b
  let dx := b 0 - a 0
  let dy := b 1 - a 1
  let R (p : Plane) := (dx*p 0+dy*p 1)/D
  let T (p : Plane) := (-dy*p 0+dx*p 1)/D
  have hDsq : D^2 = dx^2+dy^2 := by
    dsimp [D,dx,dy]
    rw [dist_eq_norm, plane_sub_norm_sq]
    ring
  have hD : D ≠ 0 := hab.ne'
  have hdist : R b - R a = D := by
    dsimp [R]
    field_simp [hD]
    dsimp [dx,dy] at hDsq ⊢
    nlinarith only [hDsq]
  have hheight : T b = T a := by
    dsimp [T]
    congr 1
    dsimp [dx,dy]
    ring
  have hnorm (v : Plane) : R v ^ 2 + T v ^ 2 = ‖v‖ ^ 2 := by
    rw [plane_norm_sq]
    dsimp [R,T]
    field_simp [hD]
    linear_combination -(v 0 ^ 2+v 1 ^ 2) * hDsq
  let x := D/2
  let h := (R a + R b)/2
  let y := T a
  have heA : b21Factor (-x+h) y = 1+‖a‖^2 := by
    have hr : -x+h = R a := by dsimp [x,h]; linarith
    rw [hr, ← hnorm a]
    simp [b21Factor, y, add_assoc]
  have heB : b21Factor (x+h) y = 1+‖b‖^2 := by
    have hr : x+h = R b := by dsimp [x,h]; linarith
    rw [hr, ← hnorm b, hheight]
    simp [b21Factor, y, add_assoc]
  have hB21 := lemma66_normalized s x h y hs (by dsimp [x,D]; linarith) (by dsimp [x,D]; linarith)
  dsimp only at hB21
  rw [heA,heB, show b21Factor x 0 = 1+x^2 by simp [b21Factor]] at hB21
  obtain ⟨hA,hB,heq,_⟩ := hB21
  have hscale : 16*x^2 = 4*D^2 := by dsimp [x]; ring
  rw [hscale] at hA heq
  change triR (s/2) x ≤ _ ∧ _
  unfold triR tri
  rw [show 4*x^2 = D^2 by dsimp [x]; ring]
  constructor
  · linarith only [hA,hB]
  · intro eq
    have hzero := heq.mp (by linarith only [hA,hB,eq])
    have hR : R (a+b) = 0 := by
      have hadd : R (a+b) = R a + R b := by
        simp only [R, PiLp.add_apply]
        rw [← add_div]
        congr 1
        ring
      rw [hadd]
      have hh := hzero.1
      dsimp [h] at hh
      linarith
    have hT : T (a+b) = 0 := by
      have hadd : T (a+b) = T a + T b := by
        simp only [T, PiLp.add_apply]
        rw [← add_div]
        congr 1
        ring
      rw [hadd, hheight]
      have hy : T a = 0 := hzero.2
      simp [hy]
    have hsquares := hnorm (a+b)
    rw [hR,hT, plane_norm_sq] at hsquares
    simp only [zero_pow (by decide : (2:ℕ) ≠ 0), zero_add, PiLp.add_apply] at hsquares
    exact ⟨by nlinarith [sq_nonneg (a 0+b 0), sq_nonneg (a 1+b 1)],
      by nlinarith [sq_nonneg (a 0+b 0), sq_nonneg (a 1+b 1)]⟩

end FivePointEnergy.PaperV4
