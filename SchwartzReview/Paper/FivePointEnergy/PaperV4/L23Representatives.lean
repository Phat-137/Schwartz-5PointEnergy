module

public import FivePointEnergy.PaperV4.L23Symmetry
import Mathlib.Data.List.FinRange
import Mathlib.Algebra.BigOperators.Fin

open scoped BigOperators

@[expose] public section

namespace FivePointEnergy.PaperV4.L23

def sortedWords : ℕ → Fin 4 → List (List (Fin 4))
  | 0, _ => [[]]
  | n+1, b => (List.finRange 4).flatMap fun a =>
      if b ≤ a then (sortedWords n a).map (List.cons a) else []

private theorem ofFn_mem_sortedWords {n : ℕ} (I : Fin n → Fin 4) (b : Fin 4)
    (hm : Monotone I) (hb : ∀ i, b ≤ I i) : List.ofFn I ∈ sortedWords n b := by
  induction n generalizing b with
  | zero => simp [sortedWords]
  | succ n ih =>
    rw [List.ofFn_succ, sortedWords, List.mem_flatMap]
    refine ⟨I 0, by simp, ?_⟩
    rw [ite_eq_left (hb 0), List.mem_map]
    refine ⟨List.ofFn (Fin.tail I), ?_, rfl⟩
    apply ih (Fin.tail I) (I 0)
    · exact fun _ _ hij => hm (Fin.succ_le_succ_iff.mpr hij)
    · exact fun _ => hm (Fin.zero_le _)

def listWordCode (w : List (Fin 4)) : ℕ := (w.map (fun a => 8 ^ a.val)).sum

private theorem sum_ofFn {n : ℕ} (f : Fin n → ℕ) :
    (List.ofFn f).sum = ∑ i, f i := by
  induction n with
  | zero => simp
  | succ n ih => simp [List.ofFn_succ, Fin.sum_univ_succ, ih]

private theorem listWordCode_ofFn (I : Fin 7 → Fin 4) :
    listWordCode (List.ofFn I) = wordCode I := by
  rw [listWordCode, List.map_ofFn, sum_ofFn]
  rfl

def isRepresentativeWord (w : List (Fin 4)) : Bool :=
  (List.finRange 4).all fun a => decide
    (listWordCode w ≤ listWordCode (w.map (coordinatePerm a)))

/-- The sorted coordinate words selected by the two geometric symmetries. -/
def representativeWords : List (List (Fin 4)) :=
  (sortedWords 7 0).filter isRepresentativeWord

theorem representativeWords_length : representativeWords.length = 30 := by decide +kernel

/-- Every nondecreasing representative appears in the finite calculation. -/
theorem ofFn_mem_representativeWords (I : Fin 7 → Fin 4)
    (hm : Monotone I) (hRep : IsRepresentative I) : List.ofFn I ∈ representativeWords := by
  rw [representativeWords, List.mem_filter]
  refine ⟨ofFn_mem_sortedWords I 0 hm (fun _ => Fin.zero_le _), ?_⟩
  rw [isRepresentativeWord, List.all_eq_true]
  intro a _
  rw [decide_eq_true_eq, List.map_ofFn, listWordCode_ofFn, listWordCode_ofFn]
  exact hRep a

end FivePointEnergy.PaperV4.L23
