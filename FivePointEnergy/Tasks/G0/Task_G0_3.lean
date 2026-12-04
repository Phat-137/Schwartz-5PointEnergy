module

public import FivePointEnergy.TaskStatements.G0
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Order.OrderClosed
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# G0-3: existence of a global minimizer for every positive exponent (Schwartz v4 §1.2)

Delivery for `FivePointEnergy.Tasks.G0.Task_G0_3.proof`, target path
`FivePointEnergy/Tasks/G0/Task_G0_3.lean`.

`Contracts.PositiveMinimizerExists`: for every real `s > 0` there is a configuration of five
distinct sphere points whose Riesz energy is no larger than that of every valid configuration.

## Method (执行说明 G0-3)

Write `M = energy (riesz s) tbp > 0` and `η = M ^ (-2 / s) > 0`. The set

`K = {X | ∀ i ≠ j, η ≤ chordSq (X i) (X j)}`

is closed in the compact space `Config 5`, hence compact, and it is nonempty: every squared chord
of `tbp` is at least `2`, while `η ≤ 2`. On `K` the potential `riesz s` agrees with the globally
continuous function `u ↦ (max u η) ^ (-s / 2)`, so the energy is continuous on `K` and attains its
minimum there at some `X₀ ∈ K`. Every member of `K` has pairwise distinct labels, since all its
squared chords are at least `η > 0`.

If a valid `Y` lies outside `K`, some squared chord `u` satisfies `0 < u < η`. Its own summand is
`u ^ (-s / 2) > η ^ (-s / 2) = M`, and the remaining nine summands are nonnegative, so
`M < energy (riesz s) Y`. As `tbp ∈ K`, the minimizer satisfies `energy (riesz s) X₀ ≤ M`, hence it
minimizes the energy over all valid configurations.
-/

@[expose] public section

noncomputable section

open scoped BigOperators

namespace FivePointEnergy.Tasks.G0.Task_G0_3

open FivePointEnergy

/-! ### The positive branch of the Riesz potential -/

/-- For a positive exponent the potential is the plain negative power. -/
theorem riesz_of_pos {s u : ℝ} (hs : 0 < s) : riesz s u = u ^ (-s / 2) := by
  unfold riesz
  rw [ite_eq_left hs]

/-! ### The cutoff `η = M ^ (-2 / s)` -/

/-- The Riesz energy of the triangular bipyramid, the comparison value of the compactness
argument. -/
def M (s : ℝ) : ℝ := energy (riesz s) tbp

/-- The cutoff `η = M ^ (-2 / s)` below which a single chord already costs more than `M`. -/
def eta (s : ℝ) : ℝ := M s ^ (-2 / s)

/-- The compact set of configurations whose squared chords are all at least `η`. -/
def K (s : ℝ) : Set (Config 5) :=
  {X | ∀ i j : Fin 5, i ≠ j → eta s ≤ chordSq (X i) (X j)}

/-- The globally continuous extension of `riesz s` that agrees with it on `[η, ∞)`. -/
def ext (s u : ℝ) : ℝ := (max u (eta s)) ^ (-s / 2)

theorem M_pos {s : ℝ} (hs : 0 < s) : 0 < M s := by
  unfold M
  rw [energy_tbp, riesz_of_pos hs, riesz_of_pos hs, riesz_of_pos hs]
  have h2 : (0 : ℝ) < (2 : ℝ) ^ (-s / 2) := Real.rpow_pos_of_pos (by norm_num) _
  have h3 : (0 : ℝ) < (3 : ℝ) ^ (-s / 2) := Real.rpow_pos_of_pos (by norm_num) _
  have h4 : (0 : ℝ) < (4 : ℝ) ^ (-s / 2) := Real.rpow_pos_of_pos (by norm_num) _
  linarith

theorem eta_pos {s : ℝ} (hs : 0 < s) : 0 < eta s := Real.rpow_pos_of_pos (M_pos hs) _

/-- The cutoff is exactly the level whose energy equals `M`. -/
theorem eta_rpow {s : ℝ} (hs : 0 < s) : eta s ^ (-s / 2) = M s := by
  unfold eta
  rw [← Real.rpow_mul (le_of_lt (M_pos hs)) (-2 / s) (-s / 2)]
  have h1 : -2 / s * (-s / 2) = 1 := by
    have hs0 : s ≠ 0 := ne_of_gt hs
    field_simp [hs0]
  rw [h1, Real.rpow_one]

/-- The cutoff never exceeds the smallest squared chord of the bipyramid. -/
theorem eta_le_two {s : ℝ} (hs : 0 < s) : eta s ≤ 2 := by
  unfold eta
  have hM2 : (2 : ℝ) ^ (-s / 2) ≤ M s := by
    unfold M
    rw [energy_tbp, riesz_of_pos hs, riesz_of_pos hs, riesz_of_pos hs]
    have h2 : (0 : ℝ) < (2 : ℝ) ^ (-s / 2) := Real.rpow_pos_of_pos (by norm_num) _
    have h3 : (0 : ℝ) < (3 : ℝ) ^ (-s / 2) := Real.rpow_pos_of_pos (by norm_num) _
    have h4 : (0 : ℝ) < (4 : ℝ) ^ (-s / 2) := Real.rpow_pos_of_pos (by norm_num) _
    linarith
  have hz : -2 / s ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by norm_num) (le_of_lt hs)
  have hle : M s ^ (-2 / s) ≤ ((2 : ℝ) ^ (-s / 2)) ^ (-2 / s) :=
    Real.rpow_le_rpow_of_nonpos (Real.rpow_pos_of_pos (by norm_num) (-s / 2)) hM2 hz
  refine le_trans hle ?_
  rw [← Real.rpow_mul (by norm_num : (0 : ℝ) ≤ 2) (-s / 2) (-2 / s)]
  have h1 : -s / 2 * (-2 / s) = 1 := by
    have hs0 : s ≠ 0 := ne_of_gt hs
    field_simp [hs0]
  rw [h1, Real.rpow_one]

/-! ### The cutoff set is nonempty and compact -/

theorem chordSq_continuous (i j : Fin 5) :
    Continuous (fun X : Config 5 => chordSq (X i) (X j)) := by
  unfold chordSq
  have hi : Continuous (fun X : Config 5 => (X i : E3)) :=
    continuous_subtype_val.comp (continuous_apply i)
  have hj : Continuous (fun X : Config 5 => (X j : E3)) :=
    continuous_subtype_val.comp (continuous_apply j)
  exact (hi.dist hj).pow 2

theorem K_closed (s : ℝ) : IsClosed (K s) := by
  have hset : K s = ⋂ (i : Fin 5), ⋂ (j : Fin 5),
      {X : Config 5 | i ≠ j → eta s ≤ chordSq (X i) (X j)} := by
    ext X
    simp [K]
  rw [hset]
  refine isClosed_iInter fun i => isClosed_iInter fun j => ?_
  by_cases hij : i = j
  · subst hij
    have huniv : {X : Config 5 | i ≠ i → eta s ≤ chordSq (X i) (X i)} = Set.univ := by
      ext X
      simp
    rw [huniv]
    exact isClosed_univ
  · have hset' : {X : Config 5 | i ≠ j → eta s ≤ chordSq (X i) (X j)} =
        {X : Config 5 | eta s ≤ chordSq (X i) (X j)} := by
      ext X
      simp [hij]
    rw [hset']
    exact isClosed_le continuous_const (chordSq_continuous i j)

theorem K_compact (s : ℝ) : IsCompact (K s) := (K_closed s).isCompact

/-- Every off-diagonal squared chord of the bipyramid is at least two. -/
theorem tbp_chords_ge_two (i j : Fin 5) (hij : i ≠ j) : (2 : ℝ) ≤ tbpChords i j := by
  fin_cases i <;> fin_cases j <;> norm_num [tbpChords] at *

theorem tbp_mem_K {s : ℝ} (hs : 0 < s) : tbp ∈ K s := by
  intro i j hij
  rw [tbp_chord_table]
  exact le_trans (eta_le_two hs) (tbp_chords_ge_two i j hij)

/-- Members of the cutoff set have pairwise distinct labels. -/
theorem valid_of_mem_K {s : ℝ} (hs : 0 < s) {X : Config 5} (hX : X ∈ K s) : Valid X := by
  intro i j hij
  by_contra hne
  have hc : eta s ≤ chordSq (X i) (X j) := hX i j hne
  rw [hij, chordSq_self] at hc
  linarith [eta_pos hs]

/-! ### Continuity of the energy on the cutoff set -/

theorem ext_continuous {s : ℝ} (hs : 0 < s) : Continuous (ext s) := by
  unfold ext
  refine continuous_iff_continuousAt.2 fun u => ?_
  have hpos : 0 < max u (eta s) := lt_of_lt_of_le (eta_pos hs) (le_max_right u (eta s))
  have hcont : Continuous (fun v : ℝ => max v (eta s)) := continuous_id.max continuous_const
  exact ContinuousAt.comp (f := fun v : ℝ => max v (eta s)) (g := fun z : ℝ => z ^ (-s / 2))
    (x := u) (Real.continuousAt_rpow_const (max u (eta s)) (-s / 2) (Or.inl (ne_of_gt hpos)))
    hcont.continuousAt

/-- On the cutoff set the extended potential coincides with the Riesz potential. -/
theorem energy_eq_ext_of_mem {s : ℝ} (hs : 0 < s) {X : Config 5} (hX : X ∈ K s) :
    energy (riesz s) X = energy (ext s) X := by
  unfold energy
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  by_cases hij : i < j
  · simp only [hij, ↓reduceIte]
    have h1 : eta s ≤ chordSq (X i) (X j) := hX i j (ne_of_lt hij)
    rw [riesz_of_pos hs]
    unfold ext
    rw [max_eq_left h1]
  · simp [hij]

/-- The Riesz energy attains its minimum on the cutoff set. -/
theorem exists_min_on_K {s : ℝ} (hs : 0 < s) :
    ∃ X ∈ K s, ∀ Y ∈ K s, energy (riesz s) X ≤ energy (riesz s) Y := by
  obtain ⟨X, hXK, hXmin⟩ := (K_compact s).exists_isMinOn ⟨tbp, tbp_mem_K hs⟩
    ((continuous_energy (ext_continuous hs)).continuousOn)
  refine ⟨X, hXK, fun Y hY => ?_⟩
  rw [energy_eq_ext_of_mem hs hXK, energy_eq_ext_of_mem hs hY]
  exact hXmin hY

/-! ### Configurations outside the cutoff set cost more than `M` -/

/-- A single ordered pair contributes at most the whole energy, for a nonnegative potential. -/
theorem term_le_energy {n : ℕ} {F : ℝ → ℝ} (hF : ∀ u, 0 ≤ u → 0 ≤ F u) (X : Config n)
    {i j : Fin n} (hij : i < j) : F (chordSq (X i) (X j)) ≤ energy F X := by
  unfold energy
  have hnn : ∀ a b : Fin n, 0 ≤ (if a < b then F (chordSq (X a) (X b)) else 0) := by
    intro a b
    by_cases h : a < b
    · simp only [h, ↓reduceIte]
      exact hF _ (chordSq_nonneg _ _)
    · simp [h]
  have h1 : (if i < j then F (chordSq (X i) (X j)) else 0) ≤
      ∑ b : Fin n, if i < b then F (chordSq (X i) (X b)) else 0 :=
    Finset.single_le_sum (fun b _ => hnn i b) (Finset.mem_univ j)
  have h2 : (∑ b : Fin n, if i < b then F (chordSq (X i) (X b)) else 0) ≤
      ∑ a : Fin n, ∑ b : Fin n, if a < b then F (chordSq (X a) (X b)) else 0 :=
    Finset.single_le_sum (fun a _ => Finset.sum_nonneg fun b _ => hnn a b) (Finset.mem_univ i)
  simp only [hij, ↓reduceIte] at h1
  exact le_trans h1 h2

/-- A squared chord below the cutoff already costs more than the bipyramid energy. -/
theorem M_lt_riesz_of_lt_eta {s : ℝ} (hs : 0 < s) {Y : Config 5} (hY : Valid Y)
    {a b : Fin 5} (hab : a ≠ b) (hlt : chordSq (Y a) (Y b) < eta s) :
    M s < riesz s (chordSq (Y a) (Y b)) := by
  have hpos : 0 < chordSq (Y a) (Y b) := chordSq_pos (fun h => hab (hY h))
  rw [riesz_of_pos hs]
  have h1 : eta s ^ (-s / 2) < chordSq (Y a) (Y b) ^ (-s / 2) :=
    Real.rpow_lt_rpow_of_neg hpos hlt (by linarith)
  rwa [eta_rpow hs] at h1

/-- A valid configuration outside the cutoff set has energy strictly above `M`. -/
theorem M_lt_energy_of_not_mem {s : ℝ} (hs : 0 < s) {Y : Config 5} (hY : Valid Y)
    (hYK : Y ∉ K s) : M s < energy (riesz s) Y := by
  have hex : ∃ i j : Fin 5, i ≠ j ∧ chordSq (Y i) (Y j) < eta s := by
    by_contra hno
    apply hYK
    intro i j hij
    exact le_of_not_gt fun hlt => hno ⟨i, j, hij, hlt⟩
  obtain ⟨i, j, hij, hlt⟩ := hex
  have hnn : ∀ u, 0 ≤ u → 0 ≤ riesz s u := fun u hu => by
    rw [riesz_of_pos hs]
    exact Real.rpow_nonneg hu _
  rcases lt_or_gt_of_ne hij with h | h
  · exact lt_of_lt_of_le (M_lt_riesz_of_lt_eta hs hY hij hlt) (term_le_energy hnn Y h)
  · exact lt_of_lt_of_le (M_lt_riesz_of_lt_eta hs hY hij.symm (by rwa [chordSq_comm]))
      (term_le_energy hnn Y h)

/-! ### The global minimizer -/

theorem proof : FivePointEnergy.TaskStatements.G0.G0_3 := by
  intro s hs
  obtain ⟨X, hXK, hXmin⟩ := exists_min_on_K hs
  exact ⟨X, And.intro (valid_of_mem_K hs hXK) fun Y hY => by
    by_cases hYK : Y ∈ K s
    · exact hXmin Y hYK
    · have hgt : M s < energy (riesz s) Y := M_lt_energy_of_not_mem hs hY hYK
      have hle : energy (riesz s) X ≤ M s := hXmin tbp (tbp_mem_K hs)
      linarith⟩

end FivePointEnergy.Tasks.G0.Task_G0_3

-- Local axiom audit (the project's `verify_task.py` repeats this on the delivered module).
#print axioms FivePointEnergy.Tasks.G0.Task_G0_3.proof
