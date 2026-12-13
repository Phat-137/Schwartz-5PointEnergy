import FivePointEnergy.Tasks.G5.Task_G5_1
import Verification.AxiomAudit

open FivePointEnergy.Contracts (chiSq)
open FivePointEnergy.Tasks.G5.Task_G5_1

#check (sliceChi_eq : ∀ {A s : ℝ}, 0 < A →
  chiSq 2 (A * s) / Real.sqrt A = chiSq (2 / Real.sqrt A) s)
#check square_hull_at_radius

example : 2 / Real.sqrt (1 + (3 / 2 : ℝ) ^ 2) = 4 / Real.sqrt 13 := by
  rw [show 1 + (3 / 2 : ℝ) ^ 2 = 13 / 4 by norm_num, Real.sqrt_div (by norm_num)]
  rw [show Real.sqrt 4 = 2 by rw [show (4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]]
  ring

example : (1 : ℝ) < 4 / Real.sqrt 13 := by
  apply (lt_div_iff₀ (by positivity)).mpr
  simpa using Real.sqrt_lt_sqrt (by norm_num : (0 : ℝ) ≤ 13) (by norm_num : (13 : ℝ) < 4 ^ 2)

#audit_axioms sliceChi_eq square_hull_at_radius proof
#audit_axioms smallSquare_distance_lower smallSquare_edges smallSquare_edge_error
#check smallSquare_refutes_paper_bound
#audit_axioms smallSquare_refutes_paper_bound
