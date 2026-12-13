module

public import Mathlib.Basic.Real.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Data.Rat.Cast.Order
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

@[expose] public section

namespace FivePointEnergy.G6.GeometryDual

open scoped BigOperators

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

structure Row (K : Type*) (n : ℕ) where
  weights : Fin n → K
  rhs : K

structure Term (K : Type*) (n : ℕ) where
  row : Row K n
  multiplier : K

def dot {n : ℕ} (u v : Fin n → K) : K :=
  ∑ i, u i * v i

def sparse {n : ℕ} (entries : List (Fin n × ℚ)) (i : Fin n) : ℚ :=
  entries.foldr (fun entry total => (if i = entry.1 then entry.2 else 0) + total) 0

theorem dot_sparse {n : ℕ} (entries : List (Fin n × ℚ)) (z : Fin n → ℝ) :
    dot (fun i => (sparse entries i : ℝ)) z =
      (entries.map fun entry => (entry.2 : ℝ) * z entry.1).sum := by
  induction entries with
  | nil => simp [dot, sparse]
  | cons e es ih =>
    rcases e with ⟨j, a⟩
    simp only [sparse, List.foldr_cons, Rat.cast_add, add_mul, Finset.sum_add_distrib,
      List.map_cons, List.sum_cons, dot] at ih ⊢
    rw [ih]
    congr 1
    simp [apply_ite]

def Term.valid {n : ℕ} (z : Fin n → K) (t : Term K n) : Prop :=
  0 ≤ t.multiplier ∧ t.row.rhs ≤ dot t.row.weights z

def residual {n : ℕ} (objective : Fin n → K) (terms : List (Term K n)) : Fin n → K :=
  terms.foldl (fun current t i => current i - t.multiplier * t.row.weights i) objective

def lowerBound {n : ℕ} (lo hi objective : Fin n → K) (terms : List (Term K n)) : K :=
  (terms.map fun t => t.multiplier * t.row.rhs).sum
    + ∑ i, min (residual objective terms i * lo i) (residual objective terms i * hi i)

omit [LinearOrder K] [IsStrictOrderedRing K] in
private theorem dot_sub_scaled {n : ℕ} (u v z : Fin n → K) (k : K) :
    dot (fun i => u i - k * v i) z = dot u z - k * dot v z := by
  simp [dot, sub_mul, Finset.sum_sub_distrib, Finset.mul_sum, mul_assoc]

private theorem weighted_le {n : ℕ} (z objective : Fin n → K) (terms : List (Term K n))
    (hterms : ∀ t ∈ terms, Term.valid z t) :
    (terms.map fun t => t.multiplier * t.row.rhs).sum + dot (residual objective terms) z
      ≤ dot objective z := by
  induction terms generalizing objective with
  | nil => simp [residual]
  | cons t ts ih =>
    have ht := hterms t (by simp)
    have hts := ih (fun i => objective i - t.multiplier * t.row.weights i)
      (fun s hs => hterms s (List.mem_cons_of_mem t hs))
    rw [dot_sub_scaled] at hts
    have hscaled := mul_le_mul_of_nonneg_left ht.2 ht.1
    change t.multiplier * t.row.rhs + (ts.map fun s => s.multiplier * s.row.rhs).sum
      + dot (residual (fun i => objective i - t.multiplier * t.row.weights i) ts) z ≤
        dot objective z
    linarith

theorem lowerBound_le {n : ℕ} (lo hi objective z : Fin n → K) (terms : List (Term K n))
    (hz : ∀ i, lo i ≤ z i ∧ z i ≤ hi i)
    (hterms : ∀ t ∈ terms, Term.valid z t) :
    lowerBound lo hi objective terms ≤ dot objective z := by
  unfold lowerBound
  apply le_trans (add_le_add_right ?_ _) (weighted_le z objective terms hterms)
  apply Finset.sum_le_sum
  intro i _
  rcases le_total 0 (residual objective terms i) with h | h
  · exact (min_le_left _ _).trans (mul_le_mul_of_nonneg_left (hz i).1 h)
  · exact (min_le_right _ _).trans (mul_le_mul_of_nonpos_left (hz i).2 h)

theorem strict_of_threshold_lt {n : ℕ} (lo hi objective z : Fin n → K)
    (terms : List (Term K n)) (threshold : K)
    (hz : ∀ i, lo i ≤ z i ∧ z i ≤ hi i)
    (hterms : ∀ t ∈ terms, Term.valid z t)
    (hcheck : threshold < lowerBound lo hi objective terms) :
    threshold < dot objective z :=
  hcheck.trans_le (lowerBound_le lo hi objective z terms hz hterms)

def Term.toReal {n : ℕ} (t : Term ℚ n) : Term ℝ n :=
  ⟨⟨fun i => t.row.weights i, t.row.rhs⟩, t.multiplier⟩

private theorem cast_residual {n : ℕ} (objective : Fin n → ℚ) (terms : List (Term ℚ n)) :
    (fun i => ((residual objective terms i : ℚ) : ℝ)) =
      residual (fun i => (objective i : ℝ)) (terms.map Term.toReal) := by
  induction terms generalizing objective with
  | nil => rfl
  | cons t ts ih =>
    change (fun i => ((residual
      (fun j => objective j - t.multiplier * t.row.weights j) ts i : ℚ) : ℝ)) =
      residual (fun j => (objective j : ℝ) - (t.multiplier : ℝ) * (t.row.weights j : ℝ))
        (ts.map Term.toReal)
    rw [ih]
    simp

private theorem cast_weightedSum {n : ℕ} (terms : List (Term ℚ n)) :
    (((terms.map fun t => t.multiplier * t.row.rhs).sum : ℚ) : ℝ) =
      ((terms.map Term.toReal).map fun t => t.multiplier * t.row.rhs).sum := by
  induction terms with
  | nil => simp
  | cons t ts ih => simp [Term.toReal, ih]

theorem cast_lowerBound {n : ℕ} (lo hi objective : Fin n → ℚ)
    (terms : List (Term ℚ n)) :
    ((lowerBound lo hi objective terms : ℚ) : ℝ) =
      lowerBound (fun i => (lo i : ℝ)) (fun i => (hi i : ℝ))
        (fun i => (objective i : ℝ)) (terms.map Term.toReal) := by
  have castSum (g : Fin n → ℚ) : (((∑ i, g i) : ℚ) : ℝ) = ∑ i, (g i : ℝ) :=
    map_sum (Rat.castHom ℝ) g Finset.univ
  unfold lowerBound
  rw [Rat.cast_add, cast_weightedSum, castSum]
  congr 1
  apply Finset.sum_congr rfl
  intro i _
  simp only [Rat.cast_min, Rat.cast_mul]
  rw [congrFun (cast_residual objective terms) i]

/-- Exact arithmetic test on row coefficients generated by the geometric checker. -/
def check {n : ℕ} (lo hi objective : Fin n → ℚ) (terms : List (Term ℚ n))
    (threshold : ℚ) : Bool :=
  (List.ofFn fun i => decide (lo i ≤ hi i)).all id &&
    (terms.all (fun t => decide (0 ≤ t.multiplier)) &&
      decide (threshold < lowerBound lo hi objective terms))

/-- Geometry must independently justify every row and interval for the same real vector. -/
theorem check_sound {n : ℕ} (lo hi objective : Fin n → ℚ) (z : Fin n → ℝ)
    (terms : List (Term ℚ n)) (threshold : ℚ)
    (hz : ∀ i, (lo i : ℝ) ≤ z i ∧ z i ≤ (hi i : ℝ))
    (hrows : ∀ t ∈ terms, (t.row.rhs : ℝ) ≤ dot (fun i => (t.row.weights i : ℝ)) z)
    (hcheck : check lo hi objective terms threshold = true) :
    (threshold : ℝ) < dot (fun i => (objective i : ℝ)) z := by
  have htests := (Bool.and_eq_true_iff.mp hcheck).2
  obtain ⟨hnonneg, hmargin⟩ := Bool.and_eq_true_iff.mp htests
  apply strict_of_threshold_lt _ _ _ _ (terms.map Term.toReal) _ hz
  · intro t ht
    obtain ⟨r, hr, rfl⟩ := List.mem_map.mp ht
    exact ⟨Rat.cast_nonneg.mpr (of_decide_eq_true (List.all_eq_true.mp hnonneg r hr)),
      hrows r hr⟩
  · rw [← cast_lowerBound]
    exact Rat.cast_lt.mpr (of_decide_eq_true hmargin)

/-- Changing a row's coefficients requires a corresponding correction to its right side. -/
theorem roundedRow_sound {n : ℕ} (lo hi source rounded z : Fin n → ℝ) (rhs : ℝ)
    (hz : ∀ i, lo i ≤ z i ∧ z i ≤ hi i) (hsource : rhs ≤ dot source z) :
    rhs + lowerBound lo hi (fun i => rounded i - source i) [] ≤ dot rounded z := by
  have hcorrection := lowerBound_le lo hi (fun i => rounded i - source i) z [] hz
    (by simp)
  have hdiff : dot (fun i => rounded i - source i) z = dot rounded z - dot source z := by
    simpa using dot_sub_scaled rounded source z 1
  linarith only [hcorrection, hsource, hdiff]

/-- The four McCormick product rows, valid on closed intervals. -/
theorem productRows {x y a b c d : ℝ}
    (hx : a ≤ x ∧ x ≤ b) (hy : c ≤ y ∧ y ≤ d) :
    (-a * c ≤ x * y - a * y - c * x) ∧
    (-b * d ≤ x * y - b * y - d * x) ∧
    (b * c ≤ -(x * y) + b * y + c * x) ∧
    (a * d ≤ -(x * y) + a * y + d * x) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · nlinarith only [mul_nonneg (sub_nonneg.mpr hx.1) (sub_nonneg.mpr hy.1)]
  · nlinarith only [mul_nonneg (sub_nonneg.mpr hx.2) (sub_nonneg.mpr hy.2)]
  · nlinarith only [mul_nonneg (sub_nonneg.mpr hx.2) (sub_nonneg.mpr hy.1)]
  · nlinarith only [mul_nonneg (sub_nonneg.mpr hx.1) (sub_nonneg.mpr hy.2)]

private theorem unit_sqDistance {n : ℕ} (u v : Fin n → ℝ)
    (hu : dot u u = 1) (hv : dot v v = 1) :
    dot (fun i => u i - v i) (fun i => u i - v i) = 2 - 2 * dot u v := by
  calc
    _ = dot u u + dot v v - 2 * dot u v := by
      simp only [dot, Finset.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
      apply Finset.sum_congr rfl
      intro i _
      ring
    _ = _ := by rw [hu, hv]; ring

/-- The shifted chord base equals two plus twice the sum of the products of coordinates. -/
theorem pairRow {n : ℕ} (u v : Fin n → ℝ) (hu : dot u u = 1) (hv : dot v v = 1) :
    4 - dot (fun i => u i - v i) (fun i => u i - v i) - 2 * dot u v = 2 := by
  rw [unit_sqDistance u v hu hv]
  ring

/-- A squared distance bound from a unit center gives both radial supporting rows. -/
theorem radialRows {n : ℕ} (u v : Fin n → ℝ) (hu : dot u u = 1) (hv : dot v v = 1)
    (radiusSq : ℝ) (h : dot (fun i => u i - v i) (fun i => u i - v i) ≤ radiusSq) :
    1 - radiusSq / 2 ≤ dot u v ∧ -1 ≤ -dot u v := by
  have nonneg : 0 ≤ dot (fun i => u i - v i) (fun i => u i - v i) :=
    Finset.sum_nonneg (fun i _ => mul_self_nonneg (u i - v i))
  rw [unit_sqDistance u v hu hv] at h nonneg
  constructor <;> linarith only [h, nonneg]

end FivePointEnergy.G6.GeometryDual
