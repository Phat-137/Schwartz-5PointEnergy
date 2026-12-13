module

public import FivePointEnergy.TaskStatements.G2
public import FivePointEnergy.Tasks.G2.Task_G2_6.SlackWeights
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Tactic.GCongr

/-! The original coefficient weight in Schwartz v4 §5.5, equations (58)–(59). -/

@[expose] public section

namespace FivePointEnergy.PaperV4.L23

open TaskStatements.G2
open Tasks.G2.Task_G2_6.SlackWeights
open scoped BigOperators

/-- An integer weight of a monomial with a common dyadic denominator. -/
def weightNumerator (shift : ℕ) (T : DerivativeTerm) : ℕ :=
  T.coeff.natAbs *
    (2 ^ (shift - min (T.exp 0) (T.exp 1)) * 2 ^ (shift - min (T.exp 2) (T.exp 3)))

/-- The sum of scaled monomial weights in a rational term list. -/
def weightList (shift : ℕ) (terms : List DerivativeTerm) : ℕ :=
  (terms.map (weightNumerator shift)).sum

private theorem abs_term_le_weight (shift : ℕ) (T : DerivativeTerm)
    (hT : T.coeff = 0 ∨ T.degreeOK) (q : Coord 4) :
    |T.eval q| ≤ (weightNumerator shift T : ℝ) / 2 ^ (2 * shift) := by
  rcases hT with hc | hd
  · simp [hc, DerivativeTerm.eval, weightNumerator]
  have h := (Tasks.G2.Task_G2_4.proof.termBound T q hd)
  refine h.trans ?_
  let a := min (T.exp 0) (T.exp 1)
  let b := min (T.exp 2) (T.exp 3)
  simp only [DerivativeTerm.bound, weightNumerator, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat,
    Nat.cast_natAbs, Int.cast_abs]
  change |(T.coeff : ℝ)| / 2 ^ (a + b) ≤
    |(T.coeff : ℝ)| * (2 ^ (shift - a) * 2 ^ (shift - b)) / 2 ^ (2 * shift)
  have hp : (2 : ℝ) ^ (2 * shift) ≤
      2 ^ (a + b) * (2 ^ (shift - a) * 2 ^ (shift - b)) := by
    simp only [← pow_add]
    exact pow_le_pow_right₀ (by norm_num) (by omega)
  apply (div_le_div_iff₀ (by positivity) (by positivity)).mpr
  calc |(T.coeff : ℝ)| * 2 ^ (2 * shift) ≤
      |(T.coeff : ℝ)| * (2 ^ (a + b) * (2 ^ (shift - a) * 2 ^ (shift - b))) :=
    mul_le_mul_of_nonneg_left hp (abs_nonneg _)
  _ = _ := by ring

private theorem abs_eval_le_weight (shift : ℕ) {P : ℕ} {terms : List DerivativeTerm}
    (h : Good P terms) (q : Coord 4) : |evalTerms terms q| ≤ (weightList shift terms : ℝ) / 2 ^ (2 * shift) := by
  induction terms with
  | nil => simp [weightList]
  | cons T terms ih =>
    have hT := abs_term_le_weight shift T (h T (by simp)).1 q
    have hrest := ih (fun U hU => h U (by simp [hU]))
    simp only [evalTerms_cons, weightList, List.map_cons, List.sum_cons, Nat.cast_add,
      add_div] at hrest ⊢
    exact (abs_add_le _ _).trans (add_le_add hT hrest)

/-- An integer upper bound for the weighted coefficient sum of the mixed partial.
The common denominator is 2^(2(k+7)) for a derivative of order seven. -/
def certificateWeight (k : ℕ) (word : List (Fin 4)) : ℕ :=
  weightList (k + 7) (deriveTerms word (polyPow pairTerms k))

/-- The certificate weight bounds the absolute value of the derivative everywhere. -/
theorem abs_pairPartial_le_coefficientWeight (k : ℕ) {m : ℕ}
    (I : Fin m → Fin 4) (q : Coord 4) :
    |mixedPartial I (pairPower k) q| ≤ (certificateWeight k (List.ofFn I) : ℝ) / 2 ^ (2 * (k + 7)) := by
  have he : pairPower k = evalTerms (polyPow pairTerms k) := by
    funext q
    rw [evalTerms_polyPow, evalTerms_pairTerms]
    rfl
  rw [he, Tasks.G2.Task_G2_4.proof.iteratedCorrect]
  unfold certificateWeight
  exact abs_eval_le_weight _ ((deriveTerms_size _ (good_polyPow good_pairTerms k)).1) _

/-- Evaluate the weight by processing each term tree independently. -/
def weightTree (shift : ℕ) : List (Fin 4) → DerivativeTerm → ℕ
  | [], T => weightNumerator shift T
  | i :: word, T => ((T.step i).map (weightTree shift word)).sum

private theorem weight_map_flatMap (weight : DerivativeTerm → ℕ)
    (step : DerivativeTerm → List DerivativeTerm) (terms : List DerivativeTerm) :
    ((terms.flatMap step).map weight).sum = (terms.map fun T => ((step T).map weight).sum).sum := by
  induction terms with
  | nil => simp
  | cons T terms ih => simp [List.sum_append, ih]

private theorem weightList_from_tree (shift : ℕ) (word : List (Fin 4)) (terms : List DerivativeTerm) :
    weightList shift (deriveTerms word terms) = (terms.map (weightTree shift word)).sum := by
  induction word generalizing terms with
  | nil => rfl
  | cons i word ih =>
    change weightList shift (deriveTerms word (terms.flatMap fun T => T.step i)) = _
    rw [ih, weight_map_flatMap]
    rfl

/-- The coefficient weight evaluated by a sum over the starting monomials. -/
theorem certificateWeight_eq_tree (k : ℕ) (word : List (Fin 4)) :
    certificateWeight k word = ((polyPow pairTerms k).map (weightTree (k + 7) word)).sum :=
  weightList_from_tree _ _ _

end FivePointEnergy.PaperV4.L23
