module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import FivePointEnergy.Shared.PowerLogBounds
import Mathlib.Topology.Order.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

@[expose] public section

namespace FivePointEnergy.PaperV4

open Set
open scoped BigOperators

private theorem min_mul_endpoints_le {a b x : ℝ} (hx : x ∈ Icc a b) (c : ℝ) :
    min (c * a) (c * b) ≤ c * x := by
  rcases le_total 0 c with h | h
  · exact (min_le_left _ _).trans (mul_le_mul_of_nonneg_left hx.1 h)
  · exact (min_le_right _ _).trans (mul_le_mul_of_nonpos_left hx.2 h)

private theorem rectangle_min_le {a b l u x y : ℝ} (hx : x ∈ Icc a b) (hy : y ∈ Icc l u)
    (c : ℝ) : min (min (c * a * l) (c * a * u)) (min (c * b * l) (c * b * u)) ≤ c * x * y := by
  have h := min_mul_endpoints_le hx (c * y)
  rw [mul_right_comm c y a, mul_right_comm c y b, mul_right_comm c y x] at h
  exact (min_le_min (min_mul_endpoints_le hy (c * a)) (min_mul_endpoints_le hy (c * b))).trans h

/-- The eight endpoint products of equation (32), grouped by the two bounds
for the integer power and the four rationals for the exponential. -/
def interpolationTermLower (c q₀ q₁ l₀ u₀ l₁ u₁ : ℝ) : ℝ :=
  min (min (min (c * q₀ * l₀) (c * q₀ * u₀)) (min (c * q₀ * l₁) (c * q₀ * u₁)))
      (min (min (c * q₁ * l₀) (c * q₁ * u₀)) (min (c * q₁ * l₁) (c * q₁ * u₁)))

/-- Equation (32) applies to signed coefficients. The rational bounds at each
endpoint can be verified by the existing exact rational-power comparison. -/
theorem interpolationTermLower_le {s₀ s₁ s b l₀ u₀ l₁ u₁ : ℝ} (c : ℝ) (n : ℕ)
    (h₀ : 0 ≤ s₀) (hs : s ∈ Icc s₀ s₁) (hb : 0 < b)
    (hleft : b ^ (s₀ / 2) ∈ Icc l₀ u₀) (hright : b ^ (s₁ / 2) ∈ Icc l₁ u₁) :
    interpolationTermLower c (s₀ ^ n) (s₁ ^ n) l₀ u₀ l₁ u₁ ≤ c * s ^ n * b ^ (s / 2) := by
  have hp : s ^ n ∈ Icc (s₀ ^ n) (s₁ ^ n) :=
    ⟨pow_le_pow_left₀ h₀ hs.1 n, pow_le_pow_left₀ (h₀.trans hs.1) hs.2 n⟩
  rcases le_total 1 b with h | h
  · have he : b ^ (s / 2) ∈ Icc l₀ u₁ :=
      ⟨hleft.1.trans (Real.rpow_le_rpow_of_exponent_le h (by linarith [hs.1])),
        (Real.rpow_le_rpow_of_exponent_le h (by linarith [hs.2])).trans hright.2⟩
    unfold interpolationTermLower
    exact (min_le_min
      (le_min ((min_le_left _ _).trans (min_le_left _ _)) ((min_le_right _ _).trans (min_le_right _ _)))
      (le_min ((min_le_left _ _).trans (min_le_left _ _)) ((min_le_right _ _).trans (min_le_right _ _)))).trans
      (rectangle_min_le hp he c)
  · have he : b ^ (s / 2) ∈ Icc l₁ u₀ :=
      ⟨hright.1.trans (Real.rpow_le_rpow_of_exponent_ge hb h (by linarith [hs.2])),
        (Real.rpow_le_rpow_of_exponent_ge hb h (by linarith [hs.1])).trans hleft.2⟩
    unfold interpolationTermLower
    exact (min_le_min
      (le_min ((min_le_right _ _).trans (min_le_left _ _)) ((min_le_left _ _).trans (min_le_right _ _)))
      (le_min ((min_le_right _ _).trans (min_le_left _ _)) ((min_le_left _ _).trans (min_le_right _ _)))).trans
      (rectangle_min_le hp he c)

/-- The integer power comparison of equation (31) feeds the signed product
bound directly. The endpoint exponents are represented as rational pairs. -/
theorem interpolationTermLower_le_of_rpowPointCheck {b l₀ u₀ l₁ u₁ : ℚ}
    {p₀ p₁ : ℤ} {q₀ q₁ n : ℕ} {c s₀ s₁ s : ℝ}
    (hb : 0 < b) (hs₀ : 0 ≤ s₀) (hs : s ∈ Icc s₀ s₁)
    (he₀ : s₀ / 2 = (p₀ : ℝ) / q₀) (he₁ : s₁ / 2 = (p₁ : ℝ) / q₁)
    (h₀ : rpowPointCheck b p₀ q₀ l₀ u₀ = true) (h₁ : rpowPointCheck b p₁ q₁ l₁ u₁ = true) :
    interpolationTermLower c (s₀ ^ n) (s₁ ^ n) l₀ u₀ l₁ u₁ ≤ c * s ^ n * (b : ℝ) ^ (s / 2) := by
  apply interpolationTermLower_le c n hs₀ hs (Rat.cast_pos.mpr hb)
  · rw [he₀]
    exact rpowPointCheck_sound h₀
  · rw [he₁]
    exact rpowPointCheck_sound h₁

/-- Apply (32) to the constant lower bound of a grouped coefficient. For a
decreasing power, the right endpoint supplies the lower rational bound and
the left endpoint supplies the upper bound for both ends of the cell. -/
theorem interpolationGroupedLower_le {s₀ s₁ s b low high lower q scale : ℝ}
    (hs₀ : 0 ≤ s₀) (hs : s ∈ Icc s₀ s₁) (hb : 0 < b) (hb₁ : b ≤ 1)
    (hscale : 0 < scale) (hl : low / scale ≤ b ^ (s₁ / 2))
    (hu : b ^ (s₀ / 2) ≤ high / scale) (hq : lower ≤ q) :
    min (lower * low) (lower * high) ≤ q * (scale * b ^ (s / 2)) := by
  have horder : b ^ (s₁ / 2) ≤ b ^ (s₀ / 2) :=
    Real.rpow_le_rpow_of_exponent_ge hb hb₁
      (div_le_div_of_nonneg_right (hs.1.trans hs.2) (by norm_num))
  have hend₀ : b ^ (s₀ / 2) ∈ Icc (low / scale) (high / scale) := ⟨hl.trans horder, hu⟩
  have hend₁ : b ^ (s₁ / 2) ∈ Icc (low / scale) (high / scale) := ⟨hl, horder.trans hu⟩
  have h := interpolationTermLower_le lower 0 hs₀ hs hb hend₀ hend₁
  simp only [interpolationTermLower, pow_zero, mul_one, min_self] at h
  have hmul (z : ℝ) : scale * (lower * (z / scale)) = lower * z := by
    calc
      _ = lower * (z / scale * scale) := by ring
      _ = _ := by rw [div_mul_cancel₀ _ hscale.ne']
  have hscaled := mul_le_mul_of_nonneg_left h hscale.le
  rw [mul_min_of_nonneg _ _ hscale.le, hmul, hmul, mul_left_comm scale lower] at hscaled
  exact hscaled.trans (mul_le_mul_of_nonneg_right hq
    (mul_nonneg hscale.le (Real.rpow_nonneg hb.le _)))

/-- Sum the separate bounds of (32) to certify strict positivity of (30). -/
theorem interpolationSum_pos {ι : Type*} [Fintype ι]
    {s₀ s₁ s : ℝ} (c b l₀ u₀ l₁ u₁ : ι → ℝ) (n : ι → ℕ)
    (h₀ : 0 ≤ s₀) (hs : s ∈ Icc s₀ s₁) (hb : ∀ i, 0 < b i)
    (hleft : ∀ i, b i ^ (s₀ / 2) ∈ Icc (l₀ i) (u₀ i))
    (hright : ∀ i, b i ^ (s₁ / 2) ∈ Icc (l₁ i) (u₁ i))
    (hpos : 0 < ∑ i, interpolationTermLower (c i) (s₀ ^ n i) (s₁ ^ n i)
      (l₀ i) (u₀ i) (l₁ i) (u₁ i)) : 0 < ∑ i, c i * s ^ n i * b i ^ (s / 2) :=
  hpos.trans_le (Finset.sum_le_sum fun i _ =>
    interpolationTermLower_le (c i) (n i) h₀ hs (hb i) (hleft i) (hright i))

/-- A finite subdivision of the starting interval. A leaf is discarded
when it is disjoint from the target, or accepted by the positivity test. -/
inductive InterpolationBisection (target : Set ℝ) (f : ℝ → ℝ) : ℝ → ℝ → Prop
  | discard {a b} (h : Disjoint target (Icc a b)) : InterpolationBisection target f a b
  | accept {a b} (h : ∀ x ∈ Icc a b, 0 < f x) : InterpolationBisection target f a b
  | split {a b} (left : InterpolationBisection target f a ((a + b) / 2))
      (right : InterpolationBisection target f ((a + b) / 2) b) : InterpolationBisection target f a b

/-- The termination certificate for the subdivision following equation (32). -/
theorem InterpolationBisection.sound {target : Set ℝ} {f : ℝ → ℝ} {a b : ℝ}
    (h : InterpolationBisection target f a b) (x : ℝ) (ht : x ∈ target) (hx : x ∈ Icc a b) :
    0 < f x := by
  induction h with
  | discard h => exact (Set.disjoint_left.mp h ht hx).elim
  | accept h => exact h x hx
  | @split a b left right hl hr =>
    rcases le_total x ((a + b) / 2) with h | h
    · exact hl ⟨hx.1, h⟩
    · exact hr ⟨h, hx.2⟩

end FivePointEnergy.PaperV4
