module

public import FivePointEnergy.Tasks.G1.Task_G1_7.PaperData
import Mathlib.Tactic.Linarith

/-! The certified positive difference of derivatives and the two endpoint signs. -/

public section

open Polynomial

namespace FivePointEnergy.Tasks.G1.Task_G1_7.Certificate

open FivePointEnergy.TaskStatements.G1

theorem gamma_positive (s : ℝ) (hs : s ∈ Set.Icc (6 : ℝ) 16)
    (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) 4) :
    0 < ((beta s).derivative.derivative - (beta s).derivative).eval t :=
  gamma_of_paper_prefixes ht (paper_prefix_positive hs)

/-- The numerical part of Lemma 4.6 for the common interpolant of Cases 2 and 3. -/
theorem endpoint_signs (s : ℝ) (hs : s ∈ Set.Icc (6 : ℝ) 16) :
    (beta s).derivative.eval 0 < 0 ∧ 0 < (beta s).derivative.eval 4 := by
  constructor
  · have h := mul_pos (scale_pos s) (paper_left_positive hs)
    rw [← left_eq] at h
    linarith
  · rw [right_eq]
    exact mul_pos (scale_pos s) (paper_right_positive hs)

theorem proof (s : ℝ) (hs : s ∈ Set.Icc (6 : ℝ) 16) : ∃ b : Polynomial ℝ,
    psi s (interpolant .middle s) = (X - 1) * (X - 2) * b ∧
    (∀ t ∈ Set.Icc (0 : ℝ) 4, 0 < (b.derivative.derivative - b.derivative).eval t) ∧
    b.derivative.eval 0 < 0 ∧ 0 < b.derivative.eval 4 :=
  ⟨beta s, factor s, gamma_positive s hs, endpoint_signs s hs⟩

end FivePointEnergy.Tasks.G1.Task_G1_7.Certificate
