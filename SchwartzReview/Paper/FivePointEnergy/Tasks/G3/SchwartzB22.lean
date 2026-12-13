module

public import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Lemma 6.7 (B22) of Schwartz v4: the three-chord energy is strictly increasing
in each of the two independent radii. -/

@[expose] public section

noncomputable section

namespace FivePointEnergy.Tasks.G3.SchwartzB22

open Set Real

/-- The inverse squared chord length between the sphere points of two
oppositely directed planar representatives of radii a and b. -/
def opposite (a b : ℝ) : ℝ := (1 + a ^ 2) * (1 + b ^ 2) / (4 * (a + b) ^ 2)

/-- The inverse squared chord length to the north pole. -/
def north (a : ℝ) : ℝ := (1 + a ^ 2) / 4

/-- Three-chord energy, with exponent u equal to s/2 in the paper. -/
def triple (u a b : ℝ) : ℝ := opposite a b ^ u + north a ^ u + north b ^ u

private theorem threshold_pos : 0 < (1 / Real.sqrt 3 : ℝ) := by positivity

private theorem threshold_sq : (1 / Real.sqrt 3 : ℝ) ^ 2 = 1 / 3 := by
  rw [div_pow, one_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)]

private theorem opposite_lt_north {a b : ℝ} (ha : 1 / Real.sqrt 3 < a)
    (hb : 1 / Real.sqrt 3 < b) : opposite a b < north a := by
  let c : ℝ := 1 / Real.sqrt 3
  have hc : 0 < c := threshold_pos
  have ha0 : 0 < a := hc.trans ha
  have hb0 : 0 < b := hc.trans hb
  have haa : c ^ 2 < a ^ 2 := by gcongr
  have hab : c ^ 2 < a * b := by
    rw [pow_two]
    gcongr
  have hnum : 1 + b ^ 2 < (a + b) ^ 2 := by nlinarith [threshold_sq]
  unfold opposite north
  rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
  nlinarith [mul_pos (show 0 < 1 + a ^ 2 by positivity) (sub_pos.mpr hnum)]

private theorem derivative_numerator_pos {a b : ℝ} (ha : 1 / Real.sqrt 3 < a)
    (hb : 1 / Real.sqrt 3 < b) : 0 < a * (a + b) ^ 3 - (1 + b ^ 2) * (1 - a * b) := by
  let c : ℝ := 1 / Real.sqrt 3
  let x := a - c
  let y := b - c
  have hc : 0 < c := threshold_pos
  have hcs : c ^ 2 = 1 / 3 := threshold_sq
  have hx : 0 < x := sub_pos.mpr ha
  have hy : 0 < y := sub_pos.mpr hb
  have h₀ : 9 * c ^ 4 - 1 = 0 := by nlinarith [congrArg (fun z : ℝ => z ^ 2) hcs]
  have h₁ : 9 * c ^ 2 - 1 = 2 := by linarith
  have h₂ : 15 * c ^ 3 - c = 4 * c := by
    linear_combination 15 * c * hcs
  have ha' : a = c + x := by dsimp [x]; ring
  have hb' : b = c + y := by dsimp [y]; ring
  rw [ha', hb']
  calc
    0 < x ^ 4 + 3 * x ^ 3 * y + 7 * c * x ^ 3 + 3 * x ^ 2 * y ^ 2 +
        15 * c * x ^ 2 * y + 18 * c ^ 2 * x ^ 2 + 2 * x * y ^ 3 +
        12 * c * x * y ^ 2 + (27 * c ^ 2 + 1) * x * y +
        (21 * c ^ 3 + c) * x + 2 * c * y ^ 3 + 2 * y ^ 2 + (4 * c) * y := by positivity
    _ = (c + x) * (c + x + (c + y)) ^ 3 - (1 + (c + y) ^ 2) * (1 - (c + x) * (c + y)) := by
      linear_combination -h₀ - y ^ 2 * h₁ - y * h₂

private theorem north_derivative (a : ℝ) : HasDerivAt north (a / 2) a := by
  convert (((hasDerivAt_id a).pow 2).const_add 1).div_const 4 using 1
  · funext x
    simp only [north, Pi.pow_apply, id_eq]
  · norm_num [id] <;> ring

private theorem opposite_derivative {a b : ℝ} (hab : 0 < a + b) :
    HasDerivAt (fun x => opposite x b) ((1 + b ^ 2) * (a * b - 1) / (2 * (a + b) ^ 3)) a := by
  have hnum := (((hasDerivAt_id a).pow 2).const_add 1).mul_const (1 + b ^ 2)
  have hden := (((hasDerivAt_id a).add_const b).pow 2).const_mul 4
  have hden0 : 4 * (a + b) ^ 2 ≠ 0 := by positivity
  convert hnum.div hden hden0 using 1
  · funext x
    simp [opposite]
  · norm_num [id]
    field_simp [hab.ne']
    ring

/-- Strict radial monotonicity holding for each exponent s ≥ 2. -/
theorem strictMono_left {u b : ℝ} (hu : 1 ≤ u) (hb : 1 / Real.sqrt 3 < b) :
    StrictMonoOn (fun a => triple u a b) (Ioi (1 / Real.sqrt 3)) := by
  have main (a : ℝ) (ha : 1 / Real.sqrt 3 < a) : ∃ d, 0 < d ∧
      HasDerivAt (fun x => triple u x b) d a := by
    have ha0 : 0 < a := threshold_pos.trans ha
    have hb0 : 0 < b := threshold_pos.trans hb
    have hab : 0 < a + b := add_pos ha0 hb0
    have hO : 0 < opposite a b := by unfold opposite; positivity
    have hN : 0 < north a := by unfold north; positivity
    let A := (1 + b ^ 2) * (a * b - 1) / (2 * (a + b) ^ 3)
    let B := a / 2
    have hsum : 0 < A + B := by
      have he : A + B = (a * (a + b) ^ 3 - (1 + b ^ 2) * (1 - a * b)) / (2 * (a + b) ^ 3) := by
        dsimp [A, B]
        field_simp
        ring
      rw [he]
      exact div_pos (derivative_numerator_pos ha hb) (by positivity)
    have hB : 0 < B := by dsimp [B]; positivity
    have hu0 : 0 < u := by linarith
    have hOw := rpow_pos_of_pos hO (u - 1)
    have hcomp : opposite a b ^ (u - 1) ≤ north a ^ (u - 1) :=
      rpow_le_rpow hO.le (opposite_lt_north ha hb).le (by linarith)
    refine ⟨A * u * opposite a b ^ (u - 1) + B * u * north a ^ (u - 1), ?_, ?_⟩
    · have hp : 0 < u * (opposite a b ^ (u - 1) * (A + B)) := by positivity
      have hn : 0 ≤ u * (B * (north a ^ (u - 1) - opposite a b ^ (u - 1))) :=
        mul_nonneg hu0.le (mul_nonneg hB.le (sub_nonneg.mpr hcomp))
      nlinarith only [hp, hn]
    · exact (((opposite_derivative hab).rpow_const (Or.inl hO.ne')).add
        ((north_derivative a).rpow_const (Or.inl hN.ne'))).add_const _
  apply strictMonoOn_of_deriv_pos (convex_Ioi _)
  · exact fun a ha => (main a ha).choose_spec.2.continuousAt.continuousWithinAt
  · intro a ha
    have hmem : a ∈ Ioi (1 / Real.sqrt 3) := interior_subset ha
    obtain ⟨d, hd, hdiff⟩ := main a hmem
    rwa [hdiff.deriv]

private theorem triple_comm (u a b : ℝ) : triple u a b = triple u b a := by
  have h : opposite a b = opposite b a := by unfold opposite; rw [mul_comm (1 + a ^ 2), add_comm a b]
  unfold triple
  rw [h]
  ring

/-- Lemma B22, including its equality criterion for simultaneous decreases. -/
theorem lemma6_7 {u a₁ a₂ b₁ b₂ : ℝ} (hu : 1 ≤ u)
    (hb₁ : 1 / Real.sqrt 3 < b₁) (hb₂ : 1 / Real.sqrt 3 < b₂)
    (h₁ : b₁ ≤ a₁) (h₂ : b₂ ≤ a₂) :
    triple u b₁ b₂ ≤ triple u a₁ a₂ ∧
      (triple u b₁ b₂ = triple u a₁ a₂ ↔ b₁ = a₁ ∧ b₂ = a₂) := by
  have ha₁ := hb₁.trans_le h₁
  have ha₂ := hb₂.trans_le h₂
  have hleft := strictMono_left hu hb₂
  have hright : StrictMonoOn (triple u a₁) (Ioi (1 / Real.sqrt 3)) := by
    intro x hx y hy hxy
    rw [triple_comm u a₁ x, triple_comm u a₁ y]
    exact strictMono_left hu ha₁ hx hy hxy
  have hl := hleft.monotoneOn hb₁ ha₁ h₁
  have hr := hright.monotoneOn hb₂ ha₂ h₂
  refine ⟨hl.trans hr, ⟨fun he => ⟨?_, ?_⟩, ?_⟩⟩
  · exact h₁.eq_of_not_lt fun h => (ne_of_lt ((hleft hb₁ ha₁ h).trans_le hr)) he
  · exact h₂.eq_of_not_lt fun h => (ne_of_lt (hl.trans_lt (hright hb₂ ha₂ h))) he
  · rintro ⟨rfl, rfl⟩
    rfl

/-- The paper's parameterization uses s ≥ 2 and positive offsets from 1/√3. -/
theorem lemma6_7_offsets {s a₁ a₂ b₁ b₂ : ℝ} (hs : 2 ≤ s)
    (hb₁ : 0 < b₁) (hb₂ : 0 < b₂) (h₁ : b₁ ≤ a₁) (h₂ : b₂ ≤ a₂) :
    let c : ℝ := 1 / Real.sqrt 3
    triple (s / 2) (c + b₁) (c + b₂) ≤ triple (s / 2) (c + a₁) (c + a₂) ∧
      (triple (s / 2) (c + b₁) (c + b₂) = triple (s / 2) (c + a₁) (c + a₂) ↔
        b₁ = a₁ ∧ b₂ = a₂) := by
  dsimp only
  have h := lemma6_7 (u := s / 2) (by linarith) (lt_add_of_pos_right _ hb₁)
    (lt_add_of_pos_right _ hb₂) (add_le_add_right h₁ _) (add_le_add_right h₂ _)
  simpa using h

end FivePointEnergy.Tasks.G3.SchwartzB22
