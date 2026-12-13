module

public import FivePointEnergy.PaperV4.L23Weights

/-! The weight calculation factors over the two pairs of stereographic coordinates. -/

@[expose] public section

namespace FivePointEnergy.PaperV4.L23

open TaskStatements.G2
open Tasks.G2.Task_G2_6.SlackWeights (polyPow pairTerms)

/-- The shape of a monomial on one pair of coordinates. -/
structure SideTerm where
  a : ℕ
  b : ℕ
  power : ℕ

/-- The scaled absolute coefficient weight on a single side.
The input word refers to the first coordinate by false and the second by true. -/
def sideWeight (shift : ℕ) : List Bool → SideTerm → ℕ
  | [], T => 2 ^ (shift - min T.a T.b)
  | false :: word, ⟨a,b,p⟩ =>
      a * sideWeight shift word ⟨a-1,b,p⟩ + 2*p * sideWeight shift word ⟨a+1,b,p+1⟩
  | true :: word, ⟨a,b,p⟩ =>
      b * sideWeight shift word ⟨a,b-1,p⟩ + 2*p * sideWeight shift word ⟨a,b+1,p+1⟩

/-- Select the derivatives belonging to the first pair. -/
def leftWord : List (Fin 4) → List Bool
  | [] => []
  | i :: tail => if i = 0 then false :: leftWord tail else
      if i = 1 then true :: leftWord tail else leftWord tail

/-- Select the derivatives belonging to the second pair. -/
def rightWord : List (Fin 4) → List Bool
  | [] => []
  | i :: tail => if i = 2 then false :: rightWord tail else
      if i = 3 then true :: rightWord tail else rightWord tail

/-- The first pair of exponents and the first denominator power. -/
def leftTerm (T : DerivativeTerm) : SideTerm := ⟨T.exp 0, T.exp 1, T.leftPower⟩

/-- The second pair of exponents and the second denominator power. -/
def rightTerm (T : DerivativeTerm) : SideTerm := ⟨T.exp 2, T.exp 3, T.rightPower⟩

private theorem weightTree_eq_product (shift : ℕ) (word : List (Fin 4)) (T : DerivativeTerm) :
    weightTree shift word T =
      T.coeff.natAbs * (sideWeight shift (leftWord word) (leftTerm T) *
        sideWeight shift (rightWord word) (rightTerm T)) := by
  induction word generalizing T with
  | nil => rfl
  | cons i word ih =>
    fin_cases i <;>
      simp only [weightTree, DerivativeTerm.step, Fin.isValue, List.map_cons, List.map_nil,
        List.sum_cons, List.sum_nil, add_zero, ih, leftTerm, rightTerm, leftWord, rightWord,
        Fin.reduceEq, ite_true, ite_false, Fin.reduceFinMk,
        Nat.reduceLT, Function.update, dif_pos, dif_neg,
        Int.natAbs_mul, Int.natAbs_neg, Int.natAbs_natCast,
        sideWeight] <;> norm_num <;> ring

/-- Weight sum computed by two independent two-coordinate recursions. -/
def productWeight (k : ℕ) (word : List (Fin 4)) : ℕ :=
  ((polyPow pairTerms k).map fun T =>
    T.coeff.natAbs * (sideWeight (k + 7) (leftWord word) (leftTerm T) *
      sideWeight (k + 7) (rightWord word) (rightTerm T))).sum

/-- The factored checker calculates the same coefficient weight. -/
theorem certificateWeight_eq_product (k : ℕ) (word : List (Fin 4)) :
    certificateWeight k word = productWeight k word := by
  simp only [certificateWeight_eq_tree, productWeight, ← weightTree_eq_product]

end FivePointEnergy.PaperV4.L23
