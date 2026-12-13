module

public import FivePointEnergy.Tasks.G6.GeometryDual.SparseAccumulator
public import FivePointEnergy.Tasks.G6.GeometryDual.PowerIntervals
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases

@[expose] public section
namespace FivePointEnergy.G6.GeometryDual.Rules

open FivePointEnergy.TaskStatements.G6 FivePointEnergy.Tasks.G6
open Cubic Sharp
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)

noncomputable section

inductive Mode where
  | cubic | quartic | flat | sextic | sharp

def pairs : Fin 10 → Fin 5 × Fin 5 :=
  ![(0,1),(0,2),(0,3),(0,4),(1,2),(1,3),(1,4),(2,3),(2,4),(3,4)]

def inner : Fin 6 → Fin 4 × Fin 4 := ![(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
def edge : Fin 6 → Fin 10 := ![0,1,2,4,5,7]
def pole : Fin 4 → Fin 10 := ![3,6,8,9]
def chordIndex (i : Fin 10) : Fin 50 := ⟨i.val, by omega⟩
def energyIndex (i : Fin 10) : Fin 50 := ⟨10 + i.val, by omega⟩
def coordIndex (i : Fin 4) (k : Fin 3) : Fin 50 := ⟨20 + 3 * i.val + k.val, by omega⟩
def productIndex (i : Fin 6) (k : Fin 3) : Fin 50 := ⟨32 + 3 * i.val + k.val, by omega⟩

noncomputable def values (m : Mode) (x : Configuration) : Fin 50 → ℝ :=
  match m with
  | .cubic => CubicIntervals.values x
  | .quartic => PowerIntervals.values 4 x
  | .flat => FlatIntervals.values x
  | .sextic => PowerIntervals.values 6 x
  | .sharp => SharpIntervals.values x

noncomputable def energyAt (m : Mode) (t : ℝ) : ℝ :=
  match m with
  | .cubic => t ^ 3
  | .quartic => t ^ 4
  | .flat => Flat.flatEnergy t
  | .sextic => t ^ 6
  | .sharp => sharpEnergy t

private theorem valChord (m : Mode) (x : Configuration) (i : Fin 10) :
    values m x (chordIndex i) = chordBase x (pairs i).1 (pairs i).2 := by
  cases m <;> fin_cases i <;> rfl

private theorem valEnergy (m : Mode) (x : Configuration) (i : Fin 10) :
    values m x (energyIndex i) = energyAt m (chordBase x (pairs i).1 (pairs i).2) := by
  cases m <;> fin_cases i <;> rfl

private theorem valCoord (m : Mode) (x : Configuration) (i : Fin 4) (k : Fin 3) :
    values m x (coordIndex i k) = coord x i k := by
  cases m <;> fin_cases i <;> fin_cases k <;> rfl

private theorem valProduct (m : Mode) (x : Configuration) (i : Fin 6) (k : Fin 3) :
    values m x (productIndex i k) = product x (inner i).1 (inner i).2 k := by
  cases m <;> fin_cases i <;> fin_cases k <;> rfl

private theorem pairEdge (i : Fin 6) :
    pairs (edge i) = ((inner i).1.castSucc, (inner i).2.castSucc) := by
  fin_cases i <;> rfl

private theorem pairPole (i : Fin 4) :
    pairs (pole i) = (i.castSucc, Fin.last 4) := by
  fin_cases i <;> rfl

inductive Rule where
  | tangent (pair : Fin 10) (contact : ℚ)
  | pair (pair : Fin 6) (sign : Bool)
  | north (point : Fin 4) (sign : Bool)
  | product (pair : Fin 6) (axis : Fin 3) (side : Fin 4)
  | supportLower (point : Fin 4) (radiusLower : ℚ)
  | supportUpper (point : Fin 4)
  | pairSquare (pair : Fin 6) (t₀ t₁ t₂ : ℚ)
  | firstMoment (lower : ℚ)

def slope (m : Mode) (t : ℚ) : ℚ :=
  match m with
  | .cubic => 3 * t ^ 2
  | .quartic => 4 * t ^ 3
  | .flat => 5 * t ^ 4 - 25
  | .sextic => 6 * t ^ 5
  | .sharp => 10 * t ^ 9 + 65 * t ^ 4 + 136 * t

def intercept (m : Mode) (t : ℚ) : ℚ :=
  match m with
  | .cubic => -(2 * t ^ 3)
  | .quartic => -(3 * t ^ 4)
  | .flat => -(4 * t ^ 5)
  | .sextic => -(5 * t ^ 6)
  | .sharp => -(9 * t ^ 10 + 52 * t ^ 5 + 68 * t ^ 2)

def midpointX (r : Rect) : ℚ := (r.xlo + r.xhi) / 2
def midpointY (r : Rect) : ℚ := (r.ylo + r.yhi) / 2
def normalizer (r : Rect) : ℚ := 1 + midpointX r ^ 2 + midpointY r ^ 2
def halfDiag (r : Rect) : ℚ := ((r.xhi - r.xlo) / 2)^2 + ((r.yhi - r.ylo) / 2)^2

def centerCoeff (r : Rect) (k : Fin 3) : ℚ :=
  ![2 * midpointX r / normalizer r, 2 * midpointY r / normalizer r,
    1 - 2 / normalizer r] k

private theorem cast_centerCoeff (r : Rect) (k : Fin 3) :
    (centerCoeff r k : ℝ) = centerCoord r k := by
  fin_cases k
  · simp [centerCoeff, centerCoord_zero, center_norm_sq, normalizer, midpointX, midpointY, add_assoc]
  · simp [centerCoeff, centerCoord_one, center_norm_sq, normalizer, midpointX, midpointY, add_assoc]
  · simp [centerCoeff, centerCoord_two, center_norm_sq, normalizer, midpointX, midpointY, add_assoc]

def Rule.guard (b : Block) : Rule → Bool
  | .tangent _ t => decide (0 ≤ t)
  | .supportLower i q => decide (0 ≤ q) && decide (q ≤ (normBounds (b i)).1)
  | .firstMoment lower => decide (lower ≤ TightPairBounds.firstMoment b)
  | _ => true

def Rule.row (m : Mode) (b : Block) (lo hi : Fin 50 → ℚ) (multiplier : ℚ) :
    Rule → SparseWitness 50
  | .tangent i t =>
    ⟨[(energyIndex i, 1), (chordIndex i, -slope m t)], intercept m t, multiplier⟩
  | .pair i sign =>
    let s : ℚ := if sign then 1 else -1
    ⟨[(chordIndex (edge i), s), (productIndex i 0, -2 * s),
      (productIndex i 1, -2 * s), (productIndex i 2, -2 * s)], 2 * s, multiplier⟩
  | .north i sign =>
    let s : ℚ := if sign then 1 else -1
    ⟨[(chordIndex (pole i), s), (coordIndex i 2, -2 * s)], 2 * s, multiplier⟩
  | .product i k side =>
    let j := coordIndex (inner i).1 k
    let l := coordIndex (inner i).2 k
    let (u, v, s) : ℚ × ℚ × ℚ :=
      ![(lo j, lo l, 1), (hi j, hi l, 1), (hi j, lo l, -1), (lo j, hi l, -1)] side
    ⟨[(productIndex i k, s), (j, -s * v), (l, -s * u)], -s * u * v, multiplier⟩
  | .supportLower i q =>
    let r := b i
    ⟨[(coordIndex i 0, centerCoeff r 0), (coordIndex i 1, centerCoeff r 1),
      (coordIndex i 2, centerCoeff r 2)], 1 - 2 * halfDiag r / (normalizer r * (1 + q)),
      multiplier⟩
  | .supportUpper i =>
    ⟨[(coordIndex i 0, -centerCoeff (b i) 0), (coordIndex i 1, -centerCoeff (b i) 1),
      (coordIndex i 2, -centerCoeff (b i) 2)], -1, multiplier⟩
  | .pairSquare i t₀ t₁ t₂ =>
    let (j, k) := inner i
    ⟨[(chordIndex (edge i), 1), (coordIndex j 0, -2 * t₀), (coordIndex k 0, -2 * t₀),
      (coordIndex j 1, -2 * t₁), (coordIndex k 1, -2 * t₁),
      (coordIndex j 2, -2 * t₂), (coordIndex k 2, -2 * t₂)],
      -(t₀ ^ 2 + t₁ ^ 2 + t₂ ^ 2), multiplier⟩
  | .firstMoment lower =>
    ⟨[(0,1),(1,1),(2,1),(3,1),(4,1),(5,1),(6,1),(7,1),(8,1),(9,1)], lower, multiplier⟩

private theorem firstMoment_valid (m : Mode) {x : Configuration} {b : Block}
    (hx : Contains b x) (lower : ℚ) (h : lower ≤ TightPairBounds.firstMoment b) :
    ((Rule.firstMoment lower).row m b 0 0 0).Valid (values m x) := by
  have hb := (Rat.cast_le.mpr h).trans (TightPairBounds.firstMoment_le hx)
  simp [SparseWitness.Valid, Rule.row, FivePointEnergy.energy, G,
    Fin.sum_univ_succ] at hb ⊢
  cases m <;>
    simp [values, CubicIntervals.values, SharpIntervals.values, SharpIntervals.value,
      CubicIntervals.slots, CubicIntervals.Slot.value, PowerIntervals.values,
      PowerIntervals.value, FlatIntervals.values, FlatIntervals.Slot.value,
      FlatIntervals.slots, chordBase] <;>
    linarith only [hb]

theorem Rule.row_valid {m : Mode} {lo hi : Fin 50 → ℚ} {x : Configuration} {b : Block}
    (hx : Contains b x) (bounds : ∀ i, (lo i : ℝ) ≤ values m x i ∧ values m x i ≤ (hi i : ℝ))
    (r : Rule) (multiplier : ℚ) (h : r.guard b = true) :
    (r.row m b lo hi multiplier).Valid (values m x) := by
  cases r with
  | tangent i t =>
    have ht : 0 ≤ (t : ℝ) := Rat.cast_nonneg.mpr (of_decide_eq_true h)
    cases m <;>
      simp [SparseWitness.Valid, Rule.row, valChord, valEnergy, energyAt, slope, intercept]
    · linarith only [Cubic.tangent x (pairs i).1 (pairs i).2 ht]
    · linarith only [Power.quartic_tangent x (pairs i).1 (pairs i).2 ht]
    · linarith only [Flat.flat_tangent x (pairs i).1 (pairs i).2 ht]
    · linarith only [Power.sextic_tangent x (pairs i).1 (pairs i).2 ht]
    · linarith only [sharp_tangent x (pairs i).1 (pairs i).2 ht]
  | pair i sign =>
    have a := pair_eq x (inner i).1 (inner i).2
    cases sign <;>
      simp [SparseWitness.Valid, Rule.row, valChord, valProduct, pairEdge] <;>
      linarith only [a]
  | north i sign =>
    have a : chordBase x i.castSucc 4 = 2 + 2 * coord x i 2 := north_eq x i
    cases sign <;>
      simp [SparseWitness.Valid, Rule.row, valChord, valCoord, pairPole] <;>
      linarith only [a]
  | product i k side =>
    have a := bounds (coordIndex (inner i).1 k)
    have c := bounds (coordIndex (inner i).2 k)
    rw [valCoord] at a c
    have hp := productRows a c
    fin_cases side <;>
      simp [SparseWitness.Valid, Rule.row, valCoord, valProduct, Cubic.product] <;>
      linarith only [hp.1, hp.2.1, hp.2.2.1, hp.2.2.2]
  | supportLower i q =>
    obtain ⟨h₀, h₁⟩ := Bool.and_eq_true_iff.mp h
    have a := support_lower hx i (Rat.cast_nonneg.mpr (of_decide_eq_true h₀))
      (Rat.cast_le.mpr (of_decide_eq_true h₁))
    simpa [SparseWitness.Valid, Rule.row, valCoord, cast_centerCoeff, centerDot, halfDiag,
      halfDiagSq, normalizer, midpointX, midpointY, center_norm_sq, add_assoc] using a
  | supportUpper i =>
    have a := (support hx i).2
    simp [SparseWitness.Valid, Rule.row, valCoord, cast_centerCoeff]
    unfold centerDot at a
    linarith only [a]
  | pairSquare i t₀ t₁ t₂ =>
    have a := PairSquare.tangent x (inner i).1 (inner i).2 (t₀ : ℝ) t₁ t₂
    simp [SparseWitness.Valid, Rule.row, valChord, valCoord, pairEdge]
    linarith only [a]
  | firstMoment lower =>
    exact firstMoment_valid m hx lower (of_decide_eq_true h)

abbrev Witness := List (Rule × ℚ)

def Witness.rows (w : Witness) (m : Mode) (b : Block) (lo hi : Fin 50 → ℚ) :
    List (SparseWitness 50) :=
  w.map fun (rule, multiplier) => rule.row m b lo hi multiplier

def check (w : Witness) (m : Mode) (b : Block) (lo hi objective : Fin 50 → ℚ)
    (threshold : ℚ) : Bool :=
  w.all (fun (rule, _) => rule.guard b) &&
    sparseAccumulateCheck lo hi objective (Witness.rows w m b lo hi) threshold

theorem sound {w : Witness} {m : Mode} {b : Block} {x : Configuration}
    {lo hi objective : Fin 50 → ℚ} {threshold : ℚ} (hx : Contains b x)
    (bounds : ∀ i, (lo i : ℝ) ≤ values m x i ∧ values m x i ≤ (hi i : ℝ))
    (h : check w m b lo hi objective threshold = true) :
    (threshold : ℝ) < dot (fun i => (objective i : ℝ)) (values m x) := by
  obtain ⟨hguard, harith⟩ := Bool.and_eq_true_iff.mp h
  rw [sparseAccumulateCheck_eq] at harith
  apply sparseWitness_sound lo hi objective (values m x) _ threshold bounds ?_ harith
  intro r hr
  obtain ⟨⟨rule, m⟩, hw, rfl⟩ := List.mem_map.mp hr
  exact rule.row_valid hx bounds m (List.all_eq_true.mp hguard (rule, m) hw)

end
end FivePointEnergy.G6.GeometryDual.Rules
