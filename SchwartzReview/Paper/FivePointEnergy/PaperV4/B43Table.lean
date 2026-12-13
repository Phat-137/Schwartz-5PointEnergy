module

public import FivePointEnergy.PaperV4.B43Sparse
import Mathlib.Tactic

@[expose] public section

namespace FivePointEnergy.PaperV4

open Set
open scoped BigOperators

/-- Exact integer rounding from the paper's fixed numerator normalization. -/
def b43MaxCoefficient : ℤ :=
  649355722242084913386635678849871208107070434207731033498264363924250849107739908938482951020418909735160129781760000000000000000

def b43RoundCoefficient (c : ℤ) : ℤ := (10^10*c)/b43MaxCoefficient

theorem b43_round_eq_floor (c : ℤ) :
    b43RoundCoefficient c = ⌊B43RoundingScale * (c : ℝ)⌋ := by
  unfold b43RoundCoefficient B43RoundingScale
  rw [div_mul_eq_mul_div]
  have hcoef : (b43MaxCoefficient : ℝ) =
      649355722242084913386635678849871208107070434207731033498264363924250849107739908938482951020418909735160129781760000000000000000 := by
    norm_num [b43MaxCoefficient]
  rw [← hcoef]
  rw [Int.floor_div_cast_of_nonneg (show 0 ≤ b43MaxCoefficient by decide)]
  rw [← Int.cast_ofNat (R := ℝ) (n := 10), ← Int.cast_pow, ← Int.cast_mul, Int.floor_intCast]

def B43Term.inRange (row : B43Term) : Bool :=
  row.exponent.a < 37 && row.exponent.b < 37 && row.exponent.c < 25 && row.exponent.d < 25

def B43Term.removedDegreeValid (row : B43Term) : Bool :=
  b43RoundCoefficient row.coefficient != -1 || decide (2 ≤ row.exponent.c + row.exponent.d)

def B43Term.key (r : B43Term) : ℕ :=
  r.exponent.a*23125+r.exponent.b*625+r.exponent.c*25+r.exponent.d

def b43RowsSupport (rows : List B43Term) : Finset (Fin 4 → ℕ) :=
  (rows.map fun r => r.exponent.coordinates).toFinset

def b43RowCoefficient (rows : List B43Term) (index : Fin 4 → ℕ) : ℤ :=
  ((rows.find? (fun row => row.exponent.coordinates = index)).map B43Term.coefficient).getD 0

private theorem rowCoefficient_of_mem {rows : List B43Term} (row : B43Term) (h : row ∈ rows)
    (hn : (rows.map fun r => r.exponent.coordinates).Nodup) :
    b43RowCoefficient rows row.exponent.coordinates = row.coefficient := by
  induction rows with
  | nil => simp at h
  | cons r rest ih =>
    simp only [List.map_cons, List.nodup_cons] at hn
    rcases List.mem_cons.mp h with rfl | hr
    · simp [b43RowCoefficient, List.find?]
    · have hne : r.exponent.coordinates ≠ row.exponent.coordinates := by
        intro eq
        exact hn.1 (List.mem_map.mpr ⟨row, hr, eq.symm⟩)
      simpa [b43RowCoefficient, List.find?, hne] using ih hr hn.2

private theorem sum_rows_eq {A : Type*} [AddCommMonoid A] (rows : List B43Term)
    (hn : (rows.map fun r => r.exponent.coordinates).Nodup) (f : (Fin 4 → ℕ) → ℤ → A) :
    (∑ i ∈ b43RowsSupport rows, f i (b43RowCoefficient rows i)) =
      (rows.map (fun row => f row.exponent.coordinates row.coefficient)).sum := by
  classical
  induction rows with
  | nil => simp [b43RowsSupport]
  | cons row rows ih =>
    have hnodup : row.exponent.coordinates ∉ rows.map (fun r => r.exponent.coordinates) ∧
        (rows.map (fun r => r.exponent.coordinates)).Nodup := by simpa using hn
    have hs : row.exponent.coordinates ∉ b43RowsSupport rows := by simpa [b43RowsSupport] using hnodup.1
    rw [show b43RowsSupport (row :: rows) = insert row.exponent.coordinates (b43RowsSupport rows) by
        simp [b43RowsSupport], Finset.sum_insert hs, rowCoefficient_of_mem row (by simp) hn,
        List.map_cons, List.sum_cons, ← ih hnodup.2]
    congr 1
    refine Finset.sum_congr rfl fun i hi => ?_
    have hne : row.exponent.coordinates ≠ i := by
      intro eq
      apply hs
      rwa [eq]
    simp [b43RowCoefficient, List.find?, hne]

theorem b43_rows_pack_eq (rows : List B43Term)
    (hn : (rows.map fun r => r.exponent.coordinates).Nodup) (base : ℤ) :
    (packPolynomial b43PackingWeight
      (b43TablePolynomial (b43RowsSupport rows) (b43RowCoefficient rows))).eval base =
        (rows.map (fun r => r.coefficient * base^r.key)).sum := by
  change (Polynomial.evalRingHom base)
    (packPolynomial b43PackingWeight
      (b43TablePolynomial (b43RowsSupport rows) (b43RowCoefficient rows))) = _
  unfold b43TablePolynomial
  simp only [map_sum, packPolynomial_monomial, Polynomial.coe_evalRingHom, Polynomial.eval_monomial]
  rw [sum_rows_eq rows hn (fun i c => c * base^packedExponent b43PackingWeight
      (Finsupp.equivFunOnFinite.symm i))]
  congr 1
  apply List.map_congr_left
  intro r _
  unfold packedExponent
  rw [Finsupp.sum_fintype _ _ (by simp)]
  simp [B43Term.key, b43PackingWeight, Fin.sum_univ_four, Nat.mul_comm, add_assoc]

def b43RemovedIndicator (c : ℤ) : ℕ := if b43RoundCoefficient c = -1 then 1 else 0

/-- Connect kernel-checked integer row evidence directly to the real coefficient table. -/
def b43CoefficientDataOfRows (rows : List B43Term)
    (hn : (rows.map fun r => r.exponent.coordinates).Nodup)
    (hr : rows.all B43Term.inRange = true)
    (hnorm : (rows.map fun r => r.coefficient.natAbs).sum < 2^494)
    (hencoded :
      let base := (2:ℤ)^512
      b43IntegerNumerator (base^23125) (base^625) (base^25) base =
        65536 * (rows.map (fun r => r.coefficient * base^r.key)).sum)
    (hdeg : rows.all B43Term.removedDegreeValid = true)
    (hct : (rows.map fun r => b43RemovedIndicator r.coefficient).sum = 37760) :
    B43CoefficientData where
  terms := b43RowsSupport rows
  coeff := b43RowCoefficient rows
  range := by
    intro i hi
    obtain ⟨r, hm, rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp hi)
    have h := List.all_eq_true.mp hr r hm
    simpa [B43Term.inRange, Bool.and_eq_true, and_assoc] using h
  normBound := by rwa [sum_rows_eq rows hn (fun _ c => c.natAbs)]
  packedIdentity := by
    let base : ℤ := (2:ℤ)^512
    change b43IntegerNumerator (base^23125) (base^625) (base^25) base =
      65536 * (packPolynomial b43PackingWeight
        (b43TablePolynomial (b43RowsSupport rows) (b43RowCoefficient rows))).eval base
    rw [b43_rows_pack_eq rows hn base]
    exact hencoded
  removedDegree := by
    intro i hi hi'
    obtain ⟨r, hm, rfl⟩ := List.mem_map.mp (List.mem_toFinset.mp hi)
    rw [rowCoefficient_of_mem r hm hn, ← b43_round_eq_floor] at hi'
    have h := List.all_eq_true.mp hdeg r hm
    simpa [B43Term.removedDegreeValid, hi', B43Exponent.coordinates] using h
  removedCount := by
    simp_rw [← b43_round_eq_floor]
    rw [Finset.card_eq_sum_ones, Finset.sum_filter]
    change (∑ i ∈ b43RowsSupport rows, b43RemovedIndicator (b43RowCoefficient rows i)) = _
    rwa [sum_rows_eq rows hn (fun _ c => b43RemovedIndicator c)]


def B43Term.rounded (r : B43Term) : B43Term :=
  let rounded := b43RoundCoefficient r.coefficient
  {r with coefficient := if rounded = -1 then 0 else rounded}

def b43CompensationRows : List B43Term :=
  [⟨⟨0,0,2,0⟩,-37760⟩, ⟨⟨0,0,0,2⟩,-37760⟩, ⟨⟨0,0,1,1⟩,-37760⟩]

def b43UncompensatedRows (rows : List B43Term) : List B43Term :=
  (rows.map B43Term.rounded).filter fun r => r.coefficient != 0

theorem b43_rounding_join (xs ys cleanX cleanY : List B43Term)
    (hx : b43UncompensatedRows xs = cleanX) (hy : b43UncompensatedRows ys = cleanY) :
    b43UncompensatedRows (xs ++ ys) = cleanX ++ cleanY := by
  unfold b43UncompensatedRows at *
  rw [List.map_append, List.filter_append, hx, hy]

/-- The nonzero terms after rounding followed by the three quadratic corrections. -/
def b43RoundedRows (rows : List B43Term) : List B43Term :=
  b43UncompensatedRows rows ++ b43CompensationRows

theorem b43_rounding_complete (xs clean : List B43Term)
    (h : b43UncompensatedRows xs = clean) : b43RoundedRows xs = clean ++ b43CompensationRows := by
  unfold b43RoundedRows
  rw [h]

private theorem row_sum_filter_nonzero (rows : List B43Term) (f : (Fin 4 → ℕ) → ℝ) :
    ((rows.filter fun r => r.coefficient != 0).map
      (fun r => (r.coefficient : ℝ) * f r.exponent.coordinates)).sum =
    (rows.map (fun r => (r.coefficient : ℝ) * f r.exponent.coordinates)).sum := by
  induction rows with
  | nil => rfl
  | cons row rows ih =>
    by_cases h : row.coefficient = 0 <;> simp [h, ih]

theorem b43_rounded_rows_weighted_sum (rows : List B43Term)
    (hn : (rows.map fun r => r.exponent.coordinates).Nodup) (f : (Fin 4 → ℕ) → ℝ) :
    ((b43RoundedRows rows).map (fun r => (r.coefficient : ℝ) * f r.exponent.coordinates)).sum =
    ∑ e ∈ b43RowsSupport rows ∪ b43CompensationTerms,
      b43CompensatedCoeff (b43RowsSupport rows) (b43RowCoefficient rows) e * f e := by
  classical
  let terms := b43RowsSupport rows
  let rawCoeff (e : Fin 4 → ℕ) :=
    if b43RoundCoefficient (b43RowCoefficient rows e) = -1 then (0 : ℝ)
    else (b43RoundCoefficient (b43RowCoefficient rows e) : ℝ)
  have hraw : ∑ e ∈ terms ∪ b43CompensationTerms, (if e ∈ terms then rawCoeff e else 0) * f e =
      ∑ e ∈ terms, rawCoeff e * f e := by
    rw [← Finset.sum_subset Finset.subset_union_left (fun e _ he => by simp [he])]
    exact Finset.sum_congr rfl (fun e he => by simp [he])
  have hco : ∑ e ∈ terms ∪ b43CompensationTerms, (if e ∈ b43CompensationTerms then (-37760 : ℝ) else 0) * f e =
      ∑ e ∈ b43CompensationTerms, (-37760 : ℝ) * f e := by
    rw [← Finset.sum_subset Finset.subset_union_right (fun e _ he => by simp [he])]
    exact Finset.sum_congr rfl (fun e he => by simp [he])
  have hcomp :
      (b43CompensationRows.map fun r => (r.coefficient : ℝ) * f r.exponent.coordinates).sum =
        ∑ e ∈ b43CompensationTerms, (-37760 : ℝ) * f e := by
    have h1 : (![0,0,2,0] : Fin 4 → ℕ) ∉
        ({![0,0,0,2], ![0,0,1,1]} : Finset (Fin 4 → ℕ)) := by decide
    have h2 : (![0,0,0,2] : Fin 4 → ℕ) ≠ ![0,0,1,1] := by decide
    simp [b43CompensationRows, B43Exponent.coordinates, b43CompensationTerms, Finset.sum_insert h1,
      Finset.sum_insert (Finset.notMem_singleton.mpr h2)]
  have hsplit (e : Fin 4 → ℕ) :
      b43CompensatedCoeff terms (b43RowCoefficient rows) e * f e =
        (if e ∈ terms then rawCoeff e else 0) * f e +
        (if e ∈ b43CompensationTerms then (-37760 : ℝ) else 0) * f e := by
    simp only [b43CompensatedCoeff, rawCoeff, b43_round_eq_floor]
    by_cases he : e ∈ b43CompensationTerms <;> by_cases he' : e ∈ terms <;>
      by_cases hround : ⌊B43RoundingScale * (b43RowCoefficient rows e : ℝ)⌋ = -1 <;>
      simp [he, he', hround] <;> ring
  change (List.map (fun r => (r.coefficient : ℝ) * f r.exponent.coordinates)
        (b43RoundedRows rows)).sum = ∑ e ∈ terms ∪ b43CompensationTerms, _
  have hsum :
      (∑ e ∈ terms ∪ b43CompensationTerms,
        b43CompensatedCoeff terms (b43RowCoefficient rows) e * f e) =
      (∑ e ∈ terms ∪ b43CompensationTerms, ((if e ∈ terms then rawCoeff e else 0) * f e +
        (if e ∈ b43CompensationTerms then (-37760 : ℝ) else 0) * f e)) :=
    Finset.sum_congr rfl (fun e _ => hsplit e)
  rw [hsum, Finset.sum_add_distrib, hraw, hco]
  dsimp only [b43RoundedRows, b43UncompensatedRows]
  rw [List.map_append, List.sum_append, row_sum_filter_nonzero, List.map_map, hcomp]
  congr 1
  unfold terms rawCoeff
  rw [sum_rows_eq rows hn (fun e c =>
    (if b43RoundCoefficient c = -1 then (0:ℝ) else (b43RoundCoefficient c : ℝ)) * f e)]
  simp [Function.comp_def, B43Term.rounded, apply_ite Int.cast, Int.cast_zero]

theorem b43_rounded_rows_derivative (rows : List B43Term)
    (hn : (rows.map fun r => r.exponent.coordinates).Nodup)
    (i j k : ℕ) (a b c d : ℝ) :
    b43SparseDerivative (b43RoundedRows rows) i j k a b c d =
      b43Derivative (b43RowsSupport rows ∪ b43CompensationTerms)
        (b43CompensatedCoeff (b43RowsSupport rows) (b43RowCoefficient rows)) i j k a b c d := by
  unfold b43SparseDerivative b43Derivative
  simp only [mul_assoc]
  exact b43_rounded_rows_weighted_sum rows hn
    (fun e => monomialDerivative (e 0) i a * (b ^ e 1 * (monomialDerivative (e 2) j c *
      monomialDerivative (e 3) k d)))

end FivePointEnergy.PaperV4
