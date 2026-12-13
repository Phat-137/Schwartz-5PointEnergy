module

public import FivePointEnergy.PaperV4.B43Sparse
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Tactic

@[expose] public section

namespace FivePointEnergy.PaperV4

open scoped BigOperators

def B43Term.halfB (r : B43Term) (degree : ℕ) (upper : Bool) : List B43Term :=
  let n := r.exponent.b
  let k := r.coefficient * (2:ℤ)^(degree-n)
  if upper then
    (List.range (n+1)).map fun j =>
      ⟨{r.exponent with b := j}, k * (Nat.fast_choose n j : ℤ)⟩
  else [⟨r.exponent,k⟩]

def b43HalfB (rows : List B43Term) (degree : ℕ) (upper : Bool) : List B43Term :=
  (rows.filter (fun r => r.coefficient ≠ 0)).flatMap (fun r => r.halfB degree upper)

private theorem sum_map_range (n : ℕ) (f : ℕ → ℝ) :
    ((List.range n).map f).sum = ∑ i ∈ Finset.range n, f i := by
  induction n with
  | zero => simp
  | succ n ih => rw [List.range_succ, List.map_append, List.sum_append, ih, Finset.sum_range_succ]; simp

private theorem evaluate_half_term (r : B43Term) {degree : ℕ} (hd : r.exponent.b ≤ degree)
    (upper : Bool) (a b c d : ℝ) :
    b43Evaluate (r.halfB degree upper) a b c d =
      (2:ℝ)^degree * b43Evaluate [r] a ((b+if upper then 1 else 0)/2) c d := by
  let e := r.exponent
  have hdegree : (2:ℝ)^degree = (2:ℝ)^(degree-e.b) * (2:ℝ)^e.b := by
    rw [← pow_add, Nat.sub_add_cancel hd]
  have hcancel (t : ℝ) : (2:ℝ)^e.b * (t/2)^e.b = t^e.b := by
    rw [← mul_pow]
    congr 1
    ring
  cases upper
  · simp only [B43Term.halfB, Bool.false_eq_true, ite_false, add_zero, b43Evaluate, List.map_cons,
      List.map_nil, List.sum_cons, List.sum_nil, Int.cast_mul, Int.cast_pow, Int.cast_ofNat,
      monomial4, B43Exponent.coordinates_zero, B43Exponent.coordinates_one,
      B43Exponent.coordinates_two, B43Exponent.coordinates_three]
    change ((r.coefficient:ℝ) * (2:ℝ)^(degree-e.b)) * (a^e.a*b^e.b*c^e.c*d^e.d) =
      (2:ℝ)^degree * ((r.coefficient:ℝ) * (a^e.a*(b/2)^e.b*c^e.c*d^e.d))
    rw [hdegree, ← hcancel b]
    ring
  · simp only [B43Term.halfB, ← Nat.choose_eq_fast_choose, ite_true, b43Evaluate, List.map_map,
      List.map_cons, List.map_nil, List.sum_cons, List.sum_nil, add_zero, monomial4, B43Exponent.coordinates_zero,
      B43Exponent.coordinates_one, B43Exponent.coordinates_two, B43Exponent.coordinates_three]
    rw [sum_map_range, hdegree]
    have hscaled :
        (2:ℝ)^(degree-e.b) * (2:ℝ)^e.b *
            ((r.coefficient:ℝ) * (a^e.a*((b+1)/2)^e.b*c^e.c*d^e.d)) =
          ((r.coefficient:ℝ) * (2:ℝ)^(degree-e.b)*a^e.a*c^e.c*d^e.d) * (b+1)^e.b := by
      rw [← hcancel (b+1)]
      ring
    rw [hscaled, add_pow, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    simp only [Function.comp_apply, one_pow, mul_one, Int.cast_mul, Int.cast_pow,
      Int.cast_ofNat, Int.cast_natCast]
    dsimp [e]
    ring

private theorem evaluate_halfB_unfiltered (rows : List B43Term) {degree : ℕ}
    (hdegree : ∀ r ∈ rows, r.exponent.b ≤ degree)
    (upper : Bool) (a b c d : ℝ) :
    b43Evaluate (rows.flatMap (fun r => r.halfB degree upper)) a b c d =
      (2:ℝ)^degree * b43Evaluate rows a ((b+if upper then 1 else 0)/2) c d := by
  induction rows with
  | nil => simp [b43Evaluate]
  | cons r rows ih =>
    have hr := hdegree r (by simp)
    have hrows (r : B43Term) (h : r ∈ rows) := hdegree r (by simp [h])
    rw [List.flatMap_cons]
    rw [evaluate_append, evaluate_half_term r hr, ih hrows]
    change (2:ℝ)^degree * _ + (2:ℝ)^degree * _ =
      (2:ℝ)^degree * b43Evaluate ([r] ++ rows) a ((b+if upper then 1 else 0)/2) c d
    rw [evaluate_append, mul_add]

/-- The two affine half-interval substitutions used in the original B43 proof. -/
theorem evaluate_halfB (rows : List B43Term) {degree : ℕ}
    (hdegree : ∀ r ∈ rows, r.exponent.b ≤ degree)
    (upper : Bool) (a b c d : ℝ) :
    b43Evaluate (b43HalfB rows degree upper) a b c d =
      (2:ℝ)^degree * b43Evaluate rows a ((b+if upper then 1 else 0)/2) c d := by
  unfold b43HalfB
  rw [evaluate_halfB_unfiltered _ (fun r hr => hdegree r (List.mem_filter.mp hr).1),
    evaluate_filter]

/-- Remove the positive scale after mapping from the reference cube to
either half interval. -/
theorem b43_half_nonneg (rows : List B43Term) {degree : ℕ}
    (hdegree : ∀ r ∈ rows, r.exponent.b ≤ degree)
    (upper : Bool) {a b c d : ℝ}
    (h : if upper then b ∈ Set.Icc (1/2 : ℝ) 1 else b ∈ Set.Icc (0:ℝ) (1/2))
    (hp : ∀ t ∈ Set.Icc (0:ℝ) 1, 0 ≤ b43Evaluate (b43HalfB rows degree upper) a t c d) :
    0 ≤ b43Evaluate rows a b c d := by
  let t := 2*b - if upper then 1 else 0
  have ht : t ∈ Set.Icc (0:ℝ) 1 := by
    cases upper
    · change b ∈ Set.Icc (0:ℝ) (1/2) at h
      change 0 ≤ 2*b-0 ∧ 2*b-0 ≤ 1
      exact ⟨by linarith [h.1], by linarith [h.2]⟩
    · change b ∈ Set.Icc (1/2:ℝ) 1 at h
      change 0 ≤ 2*b-1 ∧ 2*b-1 ≤ 1
      exact ⟨by linarith [h.1], by linarith [h.2]⟩
  have eq : (t+if upper then 1 else 0)/2 = b := by dsimp [t]; ring
  have s := hp t ht
  rw [evaluate_halfB rows hdegree upper, eq] at s
  exact nonneg_of_mul_nonneg_right s (by positivity)

end FivePointEnergy.PaperV4
