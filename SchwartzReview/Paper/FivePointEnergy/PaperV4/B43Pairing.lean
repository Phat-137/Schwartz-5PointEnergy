module

public import FivePointEnergy.PaperV4.B43Derivatives
import Mathlib.Tactic

@[expose] public section

namespace FivePointEnergy.PaperV4

/-- Exponents in an integer coefficient record. -/
structure B43Exponent where
  a : ℕ
  b : ℕ
  c : ℕ
  d : ℕ
  deriving DecidableEq

def B43Exponent.coordinates (e : B43Exponent) : Fin 4 → ℕ :=
  ![e.a, e.b, e.c, e.d]

@[simp] theorem B43Exponent.coordinates_zero (e : B43Exponent) : e.coordinates 0 = e.a := rfl
@[simp] theorem B43Exponent.coordinates_one (e : B43Exponent) : e.coordinates 1 = e.b := rfl
@[simp] theorem B43Exponent.coordinates_two (e : B43Exponent) : e.coordinates 2 = e.c := rfl
@[simp] theorem B43Exponent.coordinates_three (e : B43Exponent) : e.coordinates 3 = e.d := rfl

/-- A nonzero coefficient and its four exponents. -/
structure B43Term where
  exponent : B43Exponent
  coefficient : ℤ
  deriving DecidableEq

noncomputable def b43Evaluate (rows : List B43Term) (a b c d : ℝ) : ℝ :=
  (rows.map fun row => (row.coefficient : ℝ) * monomial4 a b c d row.exponent.coordinates).sum

/-- Combine adjacent coefficients for equal exponents after sorting. -/
def combineB43Terms : List B43Term → List B43Term
  | [] => []
  | row :: rows => match combineB43Terms rows with
    | [] => [row]
    | head :: tail =>
        if row.exponent = head.exponent then
          ⟨row.exponent, row.coefficient + head.coefficient⟩ :: tail
        else row :: head :: tail

private theorem evaluate_combine (rows : List B43Term) (a b c d : ℝ) :
    b43Evaluate (combineB43Terms rows) a b c d = b43Evaluate rows a b c d := by
  induction rows with
  | nil => rfl
  | cons row tail ih =>
    rw [combineB43Terms]
    cases h : combineB43Terms tail with
    | nil =>
      rw [h] at ih
      simp [b43Evaluate] at ih ⊢
      rw [← ih]
    | cons head rest =>
      rw [h] at ih
      by_cases he : row.exponent = head.exponent
      · simp only [he, ite_true, b43Evaluate, List.map_cons, List.sum_cons, Int.cast_add] at ih ⊢
        rw [← ih]
        ring
      · simp only [he, ite_false, b43Evaluate, List.map_cons, List.sum_cons] at ih ⊢
        rw [ih]

def B43Exponent.key (e : B43Exponent) : ℕ :=
  e.a * 23125 + e.b * 625 + e.c * 25 + e.d

def mergeB43Terms : ℕ → List B43Term → List B43Term → List B43Term
  | 0, xs, ys => xs ++ ys
  | _+1, [], ys => ys
  | _+1, x :: xs, [] => x :: xs
  | fuel+1, x :: xs, y :: ys =>
      if x.exponent.key ≤ y.exponent.key then x :: mergeB43Terms fuel xs (y :: ys)
      else y :: mergeB43Terms fuel (x :: xs) ys

theorem mergeB43Terms_perm (fuel : ℕ) (xs ys : List B43Term) :
    (mergeB43Terms fuel xs ys).Perm (xs ++ ys) := by
  induction fuel generalizing xs ys with
  | zero => exact List.Perm.refl _
  | succ fuel ih =>
    cases xs with
    | nil => exact List.Perm.refl _
    | cons x xs =>
      cases ys with
      | nil => simp [mergeB43Terms]
      | cons y ys =>
        rw [mergeB43Terms]
        split
        · exact List.Perm.cons x (ih xs (y::ys))
        · exact (List.Perm.cons y (ih (x::xs) ys)).trans List.perm_middle.symm

/-- Structurally recursive merge sort, to let the kernel evaluate the
result without reducing proofs of well-founded recursion. -/
def sortB43Terms : ℕ → List B43Term → List B43Term
  | 0, rows => rows
  | _+1, [] => []
  | _+1, [row] => [row]
  | fuel+1, a :: b :: tail =>
      let rows := a :: b :: tail
      let half := rows.length / 2
      mergeB43Terms rows.length (sortB43Terms fuel (rows.take half))
        (sortB43Terms fuel (rows.drop half))

theorem sortB43Terms_perm (fuel : ℕ) (rows : List B43Term) :
    (sortB43Terms fuel rows).Perm rows := by
  induction fuel generalizing rows with
  | zero => exact List.Perm.refl _
  | succ fuel ih =>
    cases rows with
    | nil => exact List.Perm.refl _
    | cons a rows =>
      cases rows with
      | nil => exact List.Perm.refl _
      | cons b tail =>
        rw [sortB43Terms]
        let rows := a :: b :: tail
        let half := rows.length / 2
        have h := (mergeB43Terms_perm rows.length (sortB43Terms fuel (rows.take half))
          (sortB43Terms fuel (rows.drop half))).trans
          ((ih (rows.take half)).append (ih (rows.drop half)))
        simpa only [List.take_append_drop] using h

/-- Canonical integer coefficient list for comparison of two sparse tables. -/
def normalizeB43Terms (rows : List B43Term) : List B43Term :=
  let nonzero := rows.filter (fun r => r.coefficient ≠ 0)
  (combineB43Terms (sortB43Terms nonzero.length nonzero)).filter (fun r => r.coefficient ≠ 0)

theorem evaluate_filter (rows : List B43Term) (a b c d : ℝ) :
    b43Evaluate (rows.filter (fun r => r.coefficient ≠ 0)) a b c d = b43Evaluate rows a b c d := by
  induction rows with
  | nil => rfl
  | cons row rows ih =>
    by_cases h : row.coefficient = 0
    · simpa [h, b43Evaluate] using ih
    · simpa [h, b43Evaluate] using congrArg
        ((row.coefficient : ℝ) * monomial4 a b c d row.exponent.coordinates + ·) ih

theorem evaluate_normalize (rows : List B43Term) (a b c d : ℝ) :
    b43Evaluate (normalizeB43Terms rows) a b c d = b43Evaluate rows a b c d := by
  unfold normalizeB43Terms
  dsimp only
  rw [evaluate_filter, evaluate_combine]
  trans b43Evaluate (rows.filter (fun r => r.coefficient ≠ 0)) a b c d
  · apply List.Perm.sum_eq
    exact (sortB43Terms_perm _ _).map _
  · exact evaluate_filter rows a b c d

/-- Positive mass moved from a larger to a smaller monomial index. -/
structure B43MonomialPair where
  low : B43Exponent
  high : B43Exponent
  mass : ℕ
  deriving DecidableEq

def B43MonomialPair.ordered (p : B43MonomialPair) : Bool :=
  decide (∀ i, p.low.coordinates i ≤ p.high.coordinates i)

def B43MonomialPair.terms (p : B43MonomialPair) : List B43Term :=
  [⟨p.low, (p.mass : ℤ)⟩, ⟨p.high, -(p.mass : ℤ)⟩]

private theorem monomial4_antitone_exponents {a b c d : ℝ}
    (ha : a ∈ Set.Icc (0:ℝ) 1) (hb : b ∈ Set.Icc (0:ℝ) 1)
    (hc : c ∈ Set.Icc (0:ℝ) 1) (hd : d ∈ Set.Icc (0:ℝ) 1)
    {lo hi : Fin 4 → ℕ} (h : ∀ i, lo i ≤ hi i) :
    monomial4 a b c d hi ≤ monomial4 a b c d lo := by
  have powBound {x : ℝ} (hx : x ∈ Set.Icc 0 1) {i j : ℕ} (hij : i ≤ j) : x^j ≤ x^i := by
    obtain ⟨k,rfl⟩ := Nat.exists_eq_add_of_le hij
    rw [pow_add]
    exact mul_le_of_le_one_right (pow_nonneg hx.1 _) (pow_le_one₀ hx.1 hx.2)
  unfold monomial4
  refine mul_le_mul (mul_le_mul (mul_le_mul (powBound ha (h 0)) (powBound hb (h 1))
    (pow_nonneg hb.1 _) (pow_nonneg ha.1 _)) (powBound hc (h 2)) (pow_nonneg hc.1 _)
    (mul_nonneg (pow_nonneg ha.1 _) (pow_nonneg hb.1 _))) (powBound hd (h 3))
    (pow_nonneg hd.1 _) (mul_nonneg (mul_nonneg (pow_nonneg ha.1 _) (pow_nonneg hb.1 _))
      (pow_nonneg hc.1 _))

private theorem evaluate_pair_nonneg (p : B43MonomialPair) (hp : p.ordered = true)
    {a b c d : ℝ} (ha : a ∈ Set.Icc (0:ℝ) 1) (hb : b ∈ Set.Icc (0:ℝ) 1)
    (hc : c ∈ Set.Icc (0:ℝ) 1) (hd : d ∈ Set.Icc (0:ℝ) 1) :
    0 ≤ b43Evaluate p.terms a b c d := by
  have h := monomial4_antitone_exponents ha hb hc hd (of_decide_eq_true hp)
  have hp' : 0 ≤ (p.mass : ℝ) := Nat.cast_nonneg _
  simp only [B43MonomialPair.terms, b43Evaluate, List.map_cons, List.map_nil,
    List.sum_cons, List.sum_nil, add_zero, Int.cast_neg, Int.cast_natCast, neg_mul]
  exact sub_nonneg.mpr (mul_le_mul_of_nonneg_left h hp')

theorem evaluate_append (u v : List B43Term) (a b c d : ℝ) :
    b43Evaluate (u ++ v) a b c d = b43Evaluate u a b c d + b43Evaluate v a b c d := by
  simp [b43Evaluate]

/-- Verify a weak-positive-dominance certificate by comparing ordered
monomial pairs and checking their exact integer coefficient sum. -/
theorem b43_nonneg_of_pairing (rows : List B43Term) (pairs : List B43MonomialPair)
    (positive : List B43Term)
    (hpp : pairs.all B43MonomialPair.ordered = true)
    (hpos : positive.all (fun row => 0 ≤ row.coefficient) = true)
    (htable : normalizeB43Terms rows =
      normalizeB43Terms (positive ++ pairs.flatMap B43MonomialPair.terms))
    {a b c d : ℝ} (ha : a ∈ Set.Icc (0:ℝ) 1) (hb : b ∈ Set.Icc (0:ℝ) 1)
    (hc : c ∈ Set.Icc (0:ℝ) 1) (hd : d ∈ Set.Icc (0:ℝ) 1) :
    0 ≤ b43Evaluate rows a b c d := by
  rw [← evaluate_normalize rows a b c d, htable, evaluate_normalize, evaluate_append]
  apply add_nonneg
  · have a₀ := ha.1
    have b₀ := hb.1
    have c₀ := hc.1
    have d₀ := hd.1
    apply List.sum_nonneg
    intro term ht
    obtain ⟨row, hr, rfl⟩ := List.mem_map.mp ht
    have hr' : 0 ≤ row.coefficient := of_decide_eq_true (List.all_eq_true.mp hpos row hr)
    unfold monomial4
    positivity
  · clear htable
    induction pairs with
    | nil => exact le_rfl
    | cons p rest ih =>
      simp only [List.flatMap_cons, evaluate_append]
      apply add_nonneg
      · exact evaluate_pair_nonneg p (List.all_eq_true.mp hpp p (by simp)) ha hb hc hd
      · exact ih (List.all_eq_true.mpr (fun x hx => List.all_eq_true.mp hpp x (by simp [hx])))

/-- Independently checked coefficient pairing for a particular derivative table. -/
structure B43PairingCertificate (rows : List B43Term) where
  pairs : List B43MonomialPair
  leftover : List B43Term
  ordered : pairs.all B43MonomialPair.ordered = true
  nonnegative : leftover.all (fun row => 0 ≤ row.coefficient) = true
  identity : normalizeB43Terms rows =
    normalizeB43Terms (leftover ++ pairs.flatMap B43MonomialPair.terms)

theorem B43PairingCertificate.nonneg {rows : List B43Term} (certificate : B43PairingCertificate rows)
    {a b c d : ℝ} (ha : a ∈ Set.Icc (0:ℝ) 1) (hb : b ∈ Set.Icc (0:ℝ) 1)
    (hc : c ∈ Set.Icc (0:ℝ) 1) (hd : d ∈ Set.Icc (0:ℝ) 1) : 0 ≤ b43Evaluate rows a b c d :=
  b43_nonneg_of_pairing rows certificate.pairs certificate.leftover certificate.ordered
    certificate.nonnegative certificate.identity ha hb hc hd

end FivePointEnergy.PaperV4
