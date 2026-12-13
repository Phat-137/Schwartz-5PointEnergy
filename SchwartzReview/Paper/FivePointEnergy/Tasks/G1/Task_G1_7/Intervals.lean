module

public import FivePointEnergy.Tasks.G1.Task_G1_7.Algebra
public import FivePointEnergy.Shared.PowerLogBounds
import FivePointEnergy.PaperV4.InterpolationBounds
import Mathlib.Algebra.Order.Ring.Int
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Integer interval checks for the parameter rows in G1-7. -/

@[expose] public section

namespace FivePointEnergy.Tasks.G1.Task_G1_7.Certificate

/-- The grid point is `n/256`. Power endpoints have denominator `2^30`. -/
structure Endpoint where
  n : ℕ
  uLo : ℕ
  uHi : ℕ
  vLo : ℕ
  vHi : ℕ

def powerDen : ℕ := 1073741824

noncomputable def Endpoint.s (e : Endpoint) : ℝ := (e.n : ℝ) / 256

def Endpoint.expRat (e : Endpoint) : ℚ := (e.n : ℚ) / 512

def dyadic (n : ℕ) : ℚ := (n : ℚ) / (powerDen : ℚ)

def Endpoint.check (e : Endpoint) : Bool :=
  rpowPointCheck (2 / 3) e.expRat.num e.expRat.den (dyadic e.uLo) (dyadic e.uHi) &&
  rpowPointCheck (1 / 2) e.expRat.num e.expRat.den (dyadic e.vLo) (dyadic e.vHi)

private theorem Endpoint.check_sound {e : Endpoint} (h : e.check = true) :
    u e.s ∈ Set.Icc ((e.uLo : ℝ) / powerDen) ((e.uHi : ℝ) / powerDen) ∧
      v e.s ∈ Set.Icc ((e.vLo : ℝ) / powerDen) ((e.vHi : ℝ) / powerDen) := by
  simp only [Endpoint.check, Bool.and_eq_true] at h
  have hden : (256 : ℝ) * 2 = 512 := by norm_num
  constructor
  · have hu := rpowPointCheck_sound h.1
    rw [← Rat.cast_def] at hu
    simpa [Endpoint.expRat, Endpoint.s, dyadic, u, div_div, hden] using hu
  · have hv := rpowPointCheck_sound h.2
    rw [← Rat.cast_def] at hv
    simpa [Endpoint.expRat, Endpoint.s, dyadic, v, div_div, hden] using hv

/-- A lower bound for `512² * q(s)` on `[lo/256, hi/256]`, computed by writing
`512*s = lo + hi + x` with `|x| ≤ hi - lo` and bounding the two nonconstant terms. -/
def Quad.lower (q : Quad) (lo hi : ℕ) : ℤ :=
  let m : ℤ := (lo : ℤ) + hi
  let d : ℤ := (hi : ℤ) - lo
  q.constant * 512 ^ 2 + q.linear * 512 * m + q.square * m ^ 2 -
    (|q.linear * 512 + 2 * q.square * m| * d + |q.square| * d ^ 2)

private theorem Quad.lower_le (q : Quad) {lo hi : Endpoint} {s : ℝ}
    (hs : s ∈ Set.Icc lo.s hi.s) :
    (q.lower lo.n hi.n : ℝ) ≤ (512 : ℝ) ^ 2 * q.eval s := by
  let m : ℝ := (lo.n : ℝ) + hi.n
  let d : ℝ := (hi.n : ℝ) - lo.n
  let x : ℝ := 512 * s - m
  let a : ℝ := (q.linear : ℝ) * 512 + 2 * q.square * m
  have hsl : (lo.n : ℝ) / 256 ≤ s := hs.1
  have hsh : s ≤ (hi.n : ℝ) / 256 := hs.2
  have hx : |x| ≤ d := by
    rw [abs_le]
    dsimp [x, m, d]
    constructor <;> linarith
  have hxx : x ^ 2 ≤ d ^ 2 := by
    rw [← sq_abs x]
    exact pow_le_pow_left₀ (abs_nonneg x) hx 2
  have hlin : -(|a| * d) ≤ a * x := by
    have hh := mul_le_mul_of_nonneg_left hx (abs_nonneg a)
    rw [← abs_mul] at hh
    exact (abs_le.mp hh).1
  have hquad : -(|(q.square : ℝ)| * d ^ 2) ≤ (q.square : ℝ) * x ^ 2 := by
    have hh := mul_le_mul_of_nonneg_left hxx (abs_nonneg (q.square : ℝ))
    rw [← abs_of_nonneg (sq_nonneg x), ← abs_mul] at hh
    exact (abs_le.mp hh).1
  have he : (512 : ℝ) ^ 2 * q.eval s =
      (q.constant : ℝ) * 512 ^ 2 + (q.linear : ℝ) * 512 * m + (q.square : ℝ) * m ^ 2 +
        (a * x + (q.square : ℝ) * x ^ 2) := by
    dsimp [Quad.eval, a, x]
    ring
  rw [he]
  push_cast [Quad.lower]
  change (q.constant : ℝ) * 262144 + (q.linear : ℝ) * 512 * m + (q.square : ℝ) * m ^ 2 -
      (|a| * d + |(q.square : ℝ)| * d ^ 2) ≤ _
  norm_num1
  linarith only [hlin, hquad]

/-- Integer lower bound in units of `1 / (512² * 2^30)` for the row on the given cell. -/
def rowLower (r : Row) (lo hi : Endpoint) : ℤ :=
  let uBound := r.twoThirds.lower lo.n hi.n
  let vBound := r.half.lower lo.n hi.n
  r.one.lower lo.n hi.n * (powerDen : ℤ) +
    min (uBound * hi.uLo) (uBound * lo.uHi) + min (vBound * hi.vLo) (vBound * lo.vHi)

def rowCheck (r : Row) (lo hi : Endpoint) : Bool := decide (0 < rowLower r lo hi)

/-- A passing row check and passing endpoint enclosures give strict positivity throughout the cell. -/
theorem rowCheck_sound {r : Row} {lo hi : Endpoint} (hlo : lo.check = true)
    (hhi : hi.check = true) (hrow : rowCheck r lo hi = true)
    {s : ℝ} (hs : s ∈ Set.Icc lo.s hi.s) : 0 < r.eval s := by
  have hl := Endpoint.check_sound hlo
  have hh := Endpoint.check_sound hhi
  have hs₀ : 0 ≤ lo.s := by unfold Endpoint.s; positivity
  have hscale : 0 < (powerDen : ℝ) := by norm_num [powerDen]
  have hp0 := mul_le_mul_of_nonneg_right (r.one.lower_le hs) hscale.le
  have hpu := PaperV4.interpolationGroupedLower_le (b := (2 / 3 : ℝ))
    hs₀ hs (by norm_num) (by norm_num) hscale hh.1.1 hl.1.2 (r.twoThirds.lower_le hs)
  have hpv := PaperV4.interpolationGroupedLower_le (b := (1 / 2 : ℝ))
    hs₀ hs (by norm_num) (by norm_num) hscale hh.2.1 hl.2.2 (r.half.lower_le hs)
  have hpos : 0 < rowLower r lo hi := of_decide_eq_true hrow
  have hscaled : 0 < (512 : ℝ) ^ 2 * (powerDen : ℝ) * r.eval s := by
    calc
      0 < (rowLower r lo hi : ℝ) := Int.cast_pos.mpr hpos
      _ ≤ (512 : ℝ) ^ 2 * r.one.eval s * powerDen +
          (512 : ℝ) ^ 2 * r.twoThirds.eval s * (powerDen * u s) +
          (512 : ℝ) ^ 2 * r.half.eval s * (powerDen * v s) := by
        unfold rowLower
        push_cast
        exact add_le_add (add_le_add hp0 hpu) hpv
      _ = (512 : ℝ) ^ 2 * (powerDen : ℝ) * r.eval s := by
        unfold Row.eval Row.evalAt
        ring
  exact pos_of_mul_pos_right hscaled (by norm_num [powerDen])

end FivePointEnergy.Tasks.G1.Task_G1_7.Certificate
