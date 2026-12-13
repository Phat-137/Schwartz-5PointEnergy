module

public import FivePointEnergy.PaperV4.CriticalC21Packed
public import FivePointEnergy.PaperV4.CriticalC21TableBounds
public import FivePointEnergy.PaperV4.CriticalC21Table14
public import FivePointEnergy.PaperV4.CriticalC21Table16
import FivePointEnergy.PaperV4.PackedPolynomialBounds
import Mathlib.Tactic.Positivity

@[expose] public section

namespace FivePointEnergy.PaperV4

open CriticalWPD
open FivePointEnergy Contracts TaskStatements.G4 Tasks.G4
open _root_.FivePointEnergy.Tasks.G4.Task_G4_7.Common (energyN otherPairEnergy_fourteen otherPairEnergy_sixteen)

private theorem evalCoeffs_map {A R S : Type*} [CommRing R] [CommRing S]
    (g : R →+* S) (f : A → R) (x : R) (xs : List A) :
    g (evalCoeffs f x xs) = evalCoeffs (g ∘ f) (g x) xs := by
  induction xs with
  | nil => simp [evalCoeffs]
  | cons a xs ih => simp only [evalCoeffs, map_add, map_mul, Function.comp_apply, ih]

private theorem majorizedEvalCoeffs {A : Type*} (f : A → Polynomial ℤ)
    (g : A → Polynomial ℕ) (x : Polynomial ℤ) (y : Polynomial ℕ)
    (hf : ∀ a, Majorized (f a) (g a)) (hx : Majorized x y) (xs : List A) :
    Majorized (evalCoeffs f x xs) (evalCoeffs g y xs) := by
  induction xs with
  | nil => simpa only [evalCoeffs,Nat.cast_zero] using majorized_nat 0
  | cons a as ih => exact (hf a).add (hx.mul ih)

private theorem evalAtOne {A : Type*} (f : A → Polynomial ℕ) (k : ℕ) (xs : List A) :
    (evalCoeffs f (Polynomial.X^k) xs).eval 1 = (xs.map fun a => (f a).eval 1).sum := by
  induction xs with
  | nil => simp [evalCoeffs]
  | cons a as ih =>
      simp only [evalCoeffs, Polynomial.eval_add, Polynomial.eval_mul, Polynomial.eval_pow,
        Polynomial.eval_X, one_pow, one_mul, ih, List.map_cons, List.sum_cons]

private theorem c21TableCoeffBound (rows : Poly) (i : ℕ) :
    ((packPolynomial c21PackingWeight (c21TablePolynomial rows)).coeff i).natAbs ≤ c21TableMass rows := by
  let cs : List Row := rows
  let g := packPolynomial c21PackingWeight
  have hx : g (MvPolynomial.X 0) = Polynomial.X^81 := by simp [g,packPolynomial,c21PackingWeight]
  have hy : g (MvPolynomial.X 1) = Polynomial.X^1 := by simp [g,packPolynomial,c21PackingWeight]
  let rowMajorant (row : Row) :=
    evalCoeffs (fun c => Polynomial.C c.natAbs) (Polynomial.X^1) row.coeffs
  have hr (r : Row) : Majorized (g (c21RowPolynomial r)) (rowMajorant r) := by
    rw [c21RowPolynomial,evalCoeffs_map,hy]
    apply majorizedEvalCoeffs _ _ _ _ (fun a => ?_) (majorized_X.pow 1)
    change Majorized (g (MvPolynomial.C a)) (Polynomial.C a.natAbs)
    simpa only [g,packPolynomial,MvPolynomial.eval₂Hom_C] using majorized_int a
  have hp : Majorized (g (c21TablePolynomial rows))
      (evalCoeffs rowMajorant (Polynomial.X^81) cs) := by
    change Majorized (g (evalCoeffs c21RowPolynomial (MvPolynomial.X 0) cs))
      (evalCoeffs rowMajorant (Polynomial.X^81) cs)
    rw [evalCoeffs_map g c21RowPolynomial (MvPolynomial.X 0) cs,hx]
    exact majorizedEvalCoeffs _ _ _ _ hr (majorized_X.pow 81) _
  have hm (r : Row) : (rowMajorant r).eval 1 = (r.coeffs.map Int.natAbs).sum := by
    simp only [rowMajorant,evalAtOne,Polynomial.eval_C]
  have h := hp.le_eval_one i
  rw [evalAtOne rowMajorant 81 cs] at h
  simpa only [hm,c21TableMass,cs] using h

private def packedTableValue (base : ℤ) (rows : Poly) : ℤ :=
  evalCoeffs (fun row : Row => evalCoeffs id base row.coeffs) (base^81) rows

private theorem packedTableValue_eq (base : ℤ) (rows : Poly) :
    (packPolynomial c21PackingWeight (c21TablePolynomial rows)).eval base =
      packedTableValue base rows := by
  let g := (Polynomial.evalRingHom base).comp (packPolynomial c21PackingWeight)
  have hg : g = MvPolynomial.eval₂Hom (RingHom.id ℤ) ![base^81,base] := by
    simp only [g,packPolynomial,MvPolynomial.comp_eval₂Hom]
    congr 1
    · ext a
      simp
    · funext i
      fin_cases i <;> simp [c21PackingWeight]
  change g (c21TablePolynomial rows) = _
  rw [hg,c21Table_eval_int]
  rfl

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem packed14 :
    let base := (2:ℤ)^608
    c21Cleared 7 (base^81) base = (base^81-base)^2*packedTableValue base c21Table14 := by
  decide +kernel

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
private theorem packed16 :
    let base := (2:ℤ)^608
    c21Cleared 8 (base^81) base = (base^81-base)^2*packedTableValue base c21Table16 := by
  decide +kernel

private theorem certifyTable {n : ℕ} (hn : n=7 ∨ n=8) (rows : Poly)
    (hDegree : c21TableDegreeCheck rows = true) (hMass : c21TableMass rows < 2^518)
    (hPack : let base := (2:ℤ)^608
      c21Cleared n (base^81) base = (base^81-base)^2*packedTableValue base rows) :
    c21Original n = c21DiagonalSq*c21TablePolynomial rows := by
  refine c21_table_eq_of_packed hn _ (c21Table_degree_le rows hDegree)
    (fun j => (c21TableCoeffBound rows j).trans_lt hMass) ?_
  simp only [packedTableValue_eq,hPack]

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c21Table14_identity : c21Original 7 = c21DiagonalSq*c21TablePolynomial c21Table14 :=
  certifyTable (Or.inl rfl) c21Table14 (by decide +kernel) (by decide +kernel) packed14

set_option maxRecDepth 100000 in
set_option maxHeartbeats 0 in
theorem c21Table16_identity : c21Original 8 = c21DiagonalSq*c21TablePolynomial c21Table16 :=
  certifyTable (Or.inr rfl) c21Table16 (by decide +kernel) (by decide +kernel) packed16

private theorem realIdentity {n : ℕ} (rows : Poly)
    (h : c21Original n = c21DiagonalSq*c21TablePolynomial rows) (a b : ℝ) :
    c21Cleared n a b = (a-b)^2*eval rows a b := by
  let e := MvPolynomial.eval₂Hom (Int.castRingHom ℝ) ![a,b]
  have he := congrArg e h
  rw [c21Original,c21Cleared_map,map_mul,c21DiagonalSq,map_pow,map_sub] at he
  simpa only [e,MvPolynomial.eval₂Hom_X',Matrix.cons_val_zero,Matrix.cons_val_one,
    c21Table_eval_real] using he

private theorem energyOfWPD {n : ℕ} (rows : Poly)
    (hTable : c21Original n = c21DiagonalSq*c21TablePolynomial rows)
    (hWPD : checkStrict rows = true)
    {x y : ℝ} (hx : x ∈ criticalInterval) (hy : y ∈ criticalInterval) (hne : x ≠ y) :
    energyN n (diagonalMap x y) (diagonalMap x y) < energyN n x y := by
  have hp : ∀ {t : ℝ}, t ∈ criticalInterval → 0 < t := fun ht =>
    (by norm_num : (0:ℝ) < 55/64).trans_le ht.1
  have hz := hp (Task_G4_1.diagonalMap_mem_criticalInterval hx hy)
  have hx0 := hp hx
  have hdiff : 64*x-55 ≠ 64*y-55 := fun h => hne (by linarith)
  have hq := checkStrict_sound rows (critical_unit hx) (critical_unit hy) hWPD
  have h : 0 < c21Cleared n (64*x-55) (64*y-55) := by
    rw [realIdentity rows hTable]
    exact mul_pos (sq_pos_of_ne_zero (sub_ne_zero.mpr hdiff)) hq
  rw [c21Cleared_eq n hx0 hz] at h
  exact sub_pos.mp (pos_of_mul_pos_right h (by positivity))

/-- Lemma C21 uses three strict signs detected by the original
coefficient-prefix test on the closed square. -/
theorem C21_energy_wpd {x y : ℝ} (hx : x ∈ criticalInterval) (hy : y ∈ criticalInterval)
    (hne : x ≠ y) :
    otherPairEnergy 2 x y < otherPairEnergy 2 (diagonalMap x y) (diagonalMap x y) ∧
    otherPairEnergy 14 (diagonalMap x y) (diagonalMap x y) < otherPairEnergy 14 x y ∧
    otherPairEnergy 16 (diagonalMap x y) (diagonalMap x y) < otherPairEnergy 16 x y := by
  rw [otherPairEnergy_fourteen,otherPairEnergy_fourteen,otherPairEnergy_sixteen,otherPairEnergy_sixteen]
  exact ⟨C21_two_wpd hx hy hne,
    energyOfWPD c21Table14 c21Table14_identity c21Table14_wpd hx hy hne,
    energyOfWPD c21Table16 c21Table16_identity c21Table16_wpd hx hy hne⟩

end FivePointEnergy.PaperV4
