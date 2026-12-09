module

public import FivePointEnergy.Tasks.G1.Task_G1_7.Data
import Mathlib.Algebra.Order.Floor.Semiring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-! The certified positive difference of derivatives and the two endpoint signs. -/

public section

open Polynomial

namespace FivePointEnergy.Tasks.G1.Task_G1_7.Certificate

open FivePointEnergy.TaskStatements.G1

private theorem gamma_positive (s : ℝ) (hs : s ∈ Set.Icc (6 : ℝ) 16)
    (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 4) :
    0 < ((beta s).derivative.derivative - (beta s).derivative).eval t := by
  have cell (k : Fin 4) {w : ℝ} (hw : w ∈ Set.Icc (0 : ℝ) 1) :=
    gamma_cell_positive (s := s) k hw (fun j => controls_positive hs k j)
  obtain ⟨ht0, ht4⟩ := ht
  by_cases h₁ : t ≤ 1/2
  · convert cell 0 (w := 2*t) ⟨by linarith, by linarith⟩ using 2
    norm_num [cellStart, cellWidth]
    ring
  by_cases h₂ : t ≤ 1
  · convert cell 1 (w := 2*t-1) ⟨by linarith, by linarith⟩ using 2
    norm_num [cellStart, cellWidth]
    ring
  by_cases h₃ : t ≤ 2
  · convert cell 2 (w := t-1) ⟨by linarith, by linarith⟩ using 2
    norm_num [cellStart, cellWidth]
    ring
  · convert cell 3 (w := t/2-1) ⟨by linarith, by linarith⟩ using 2
    norm_num [cellStart, cellWidth]
    ring

/-- The numerical part of Lemma 4.6 for the common interpolant of Cases 2 and 3. -/
theorem proof (s : ℝ) (hs : s ∈ Set.Icc (6 : ℝ) 16) : ∃ b : Polynomial ℝ,
    psi s (interpolant .middle s) = (X - 1) * (X - 2) * b ∧
    (∀ t ∈ Set.Icc (0 : ℝ) 4, 0 < (b.derivative.derivative - b.derivative).eval t) ∧
    b.derivative.eval 0 < 0 ∧ 0 < b.derivative.eval 4 := by
  refine ⟨beta s, factor s, gamma_positive s hs, ?_, ?_⟩
  · have h := mul_pos (scale_pos s) (left_positive hs)
    rw [← left_eq] at h
    linarith
  · rw [right_eq]
    exact mul_pos (scale_pos s) (right_positive hs)

end FivePointEnergy.Tasks.G1.Task_G1_7.Certificate
