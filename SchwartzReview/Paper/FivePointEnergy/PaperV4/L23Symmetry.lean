module

public import FivePointEnergy.TaskStatements.G2
import FivePointEnergy.Tasks.G2.Task_G2_6.Energy
import FivePointEnergy.Tasks.G2.Task_G2_3.Reduction
import Mathlib.Data.Fintype.Lattice
import Mathlib.Data.Fin.Tuple.Sort
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

open scoped BigOperators

@[expose] public section

namespace FivePointEnergy.PaperV4.L23

open TaskStatements.G2

/-- Simultaneously exchange the two planar coordinates of each point. -/
def swapAxes : Equiv.Perm (Fin 4) where
  toFun i := ![1,0,3,2] i
  invFun i := ![1,0,3,2] i
  left_inv := by intro i; fin_cases i <;> decide
  right_inv := by intro i; fin_cases i <;> decide

/-- Exchange the two planar points. -/
def swapPoints : Equiv.Perm (Fin 4) where
  toFun i := ![2,3,0,1] i
  invFun i := ![2,3,0,1] i
  left_inv := by intro i; fin_cases i <;> decide
  right_inv := by intro i; fin_cases i <;> decide

/-- The two coordinate permutations act by linear isometries. -/
noncomputable def reindex (σ : Equiv.Perm (Fin 4)) : Coord 4 ≃ₗᵢ[ℝ] Coord 4 :=
  LinearIsometryEquiv.piLpCongrLeft 2 ℝ ℝ σ

theorem reindex_apply (σ : Equiv.Perm (Fin 4)) (q : Coord 4) (i : Fin 4) :
    reindex σ q i = q (σ.symm i) := rfl

theorem reindex_direction (σ : Equiv.Perm (Fin 4)) (i : Fin 4) :
    reindex σ (coordDirection i) = coordDirection (σ i) :=
  LinearIsometryEquiv.piLpCongrLeft_single σ i (1 : ℝ)

private theorem pairPower_axes (k : ℕ) (q : Coord 4) :
    pairPower k (reindex swapAxes q) = pairPower k q := by
  simp only [pairPower, reindex_apply, show swapAxes.symm 0 = 1 by decide,
    show swapAxes.symm 1 = 0 by decide, show swapAxes.symm 2 = 3 by decide,
    show swapAxes.symm 3 = 2 by decide]
  congr 1
  unfold pairBase
  congr 1 <;> ring

private theorem pairPower_points (k : ℕ) (q : Coord 4) :
    pairPower k (reindex swapPoints q) = pairPower k q := by
  simp only [pairPower, reindex_apply, show swapPoints.symm 0 = 2 by decide,
    show swapPoints.symm 1 = 3 by decide, show swapPoints.symm 2 = 0 by decide,
    show swapPoints.symm 3 = 1 by decide]
  congr 1
  unfold pairBase
  congr 1 <;> ring

theorem mixedPartial_reindex {n k : ℕ} (I : Fin n → Fin 4) (q : Coord 4)
    (σ : Equiv.Perm (Fin 4)) (hσ : ∀ u, pairPower k (reindex σ u) = pairPower k u) :
    mixedPartial (σ ∘ I) (pairPower k) (reindex σ q) = mixedPartial I (pairPower k) q := by
  let g := (reindex σ).toContinuousLinearEquiv.toContinuousLinearMap
  have hcomp : pairPower k ∘ g = pairPower k := funext hσ
  have hd := g.iteratedFDeriv_comp_right (Tasks.G2.Task_G2_6.Energy.contDiff_pairPower k) q
    (show (n : WithTop ℕ∞) ≤ ⊤ by simp)
  rw [hcomp] at hd
  have h := congrArg (fun f => f (fun j => coordDirection (I j))) hd
  simpa only [mixedPartial, ContinuousMultilinearMap.compContinuousLinearMap_apply,
    g, LinearIsometryEquiv.coe_toContinuousLinearEquiv, ContinuousLinearEquiv.coe_coe,
    Function.comp_apply, reindex_direction] using h.symm

theorem mixedPartial_swapAxes {n k : ℕ} (I : Fin n → Fin 4) (q : Coord 4) :
    mixedPartial (swapAxes ∘ I) (pairPower k) (reindex swapAxes q) =
      mixedPartial I (pairPower k) q :=
  mixedPartial_reindex I q swapAxes (pairPower_axes k)

theorem mixedPartial_swapPoints {n k : ℕ} (I : Fin n → Fin 4) (q : Coord 4) :
    mixedPartial (swapPoints ∘ I) (pairPower k) (reindex swapPoints q) =
      mixedPartial I (pairPower k) q :=
  mixedPartial_reindex I q swapPoints (pairPower_points k)

private theorem reindex_trans (a b : Equiv.Perm (Fin 4)) (q : Coord 4) :
    reindex (a.trans b) q = reindex b (reindex a q) := by
  ext i
  rfl

/-- Two independent interchanges generate the four symmetries of the coordinate expression. -/
def coordinatePerm (a : Fin 4) : Equiv.Perm (Fin 4) :=
  ![Equiv.refl _, swapAxes, swapPoints, swapAxes.trans swapPoints] a

private theorem coordinatePerm_closed (a b : Fin 4) :
    ∃ c : Fin 4, (coordinatePerm a).trans (coordinatePerm b) = coordinatePerm c := by
  let compose : Fin 4 → Fin 4 → Fin 4 :=
    ![![0,1,2,3], ![1,0,3,2], ![2,3,0,1], ![3,2,1,0]]
  refine ⟨compose a b, ?_⟩
  ext i
  fin_cases a <;> fin_cases b <;> fin_cases i <;> rfl

private theorem pairPower_coordinatePerm (k : ℕ) (a : Fin 4) (q : Coord 4) :
    pairPower k (reindex (coordinatePerm a) q) = pairPower k q := by
  fin_cases a
  · rfl
  · exact pairPower_axes k q
  · exact pairPower_points k q
  · change pairPower k (reindex (swapAxes.trans swapPoints) q) = pairPower k q
    rw [reindex_trans, pairPower_points, pairPower_axes]

/-- Base-eight encoding of the multiplicities of a seventh derivative. -/
def wordCode (I : Fin 7 → Fin 4) : ℕ := ∑ i, 8 ^ (I i).val

private theorem wordCode_perm (I : Fin 7 → Fin 4) (ρ : Equiv.Perm (Fin 7)) :
    wordCode (I ∘ ρ) = wordCode I :=
  Equiv.sum_comp ρ (fun i => 8 ^ (I i).val)

/-- A coordinate-multiplicity word is representative if its code is minimal
under the two geometric interchanges and their composition. -/
def IsRepresentative (I : Fin 7 → Fin 4) : Prop :=
  ∀ a : Fin 4, wordCode I ≤ wordCode (coordinatePerm a ∘ I)

instance (I : Fin 7 → Fin 4) : Decidable (IsRepresentative I) :=
  inferInstanceAs (Decidable (∀ a : Fin 4, wordCode I ≤ wordCode (coordinatePerm a ∘ I)))

/-- Every seventh derivative equals a sorted derivative with representative
coordinate multiplicities, at the correspondingly permuted point. -/
theorem representative_mixedPartial (k : ℕ) (I : Fin 7 → Fin 4) (q : Coord 4) :
    ∃ J : Fin 7 → Fin 4, ∃ q' : Coord 4, Monotone J ∧ IsRepresentative J ∧
      mixedPartial I (pairPower k) q = mixedPartial J (pairPower k) q' := by
  obtain ⟨a, _, ha⟩ := Finset.exists_min_image (Finset.univ : Finset (Fin 4))
    (fun b => wordCode (coordinatePerm b ∘ I)) Finset.univ_nonempty
  let J₀ := coordinatePerm a ∘ I
  let ρ := Tuple.sort J₀
  let J := J₀ ∘ ρ
  let q' := reindex (coordinatePerm a) q
  refine ⟨J, q', Tuple.monotone_sort J₀, ?_, ?_⟩
  · intro b
    have hcode : wordCode J = wordCode J₀ := wordCode_perm J₀ ρ
    have hcode' : wordCode (coordinatePerm b ∘ J) =
        wordCode (coordinatePerm b ∘ J₀) := wordCode_perm (coordinatePerm b ∘ J₀) ρ
    rw [hcode, hcode']
    obtain ⟨c, hc⟩ := coordinatePerm_closed a b
    have he : coordinatePerm b ∘ J₀ = coordinatePerm c ∘ I := by
      funext i
      change (coordinatePerm a).trans (coordinatePerm b) (I i) = coordinatePerm c (I i)
      rw [hc]
    exact he ▸ ha c (Finset.mem_univ c)
  · calc
      _ = mixedPartial J₀ (pairPower k) q' :=
        (mixedPartial_reindex I q (coordinatePerm a) (pairPower_coordinatePerm k a)).symm
      _ = _ := Tasks.G2.Task_G2_3.mixedPartial_perm
        (Tasks.G2.Task_G2_6.Energy.contDiff_pairPower k) (ρ.ofFn_comp_perm J₀).symm q'

end FivePointEnergy.PaperV4.L23
