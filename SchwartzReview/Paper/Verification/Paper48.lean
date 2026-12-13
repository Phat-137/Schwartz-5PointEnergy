import FivePointEnergy.Tasks.G1.Task_G1_7
import FivePointEnergy.Tasks.G1.Task_G1_7.Continuation
import FivePointEnergy.Tasks.G1.Task_G1_7.BaseSix
import Verification.AxiomAudit

open Set Polynomial FivePointEnergy.TaskStatements.G1
open FivePointEnergy.Tasks.G1.Task_G1_7
open Certificate (beta)

#check (Continuation.base_root_count :
  ∃! t : Icc (0 : ℝ) 4, (beta 6).derivative.eval (t : ℝ) = 0)

#check (Continuation.root_continuation :
  ∃ r : Icc (6 : ℝ) 16 → Icc (0 : ℝ) 4, Continuous r ∧
    ∀ s, (r s : ℝ) ∈ Ioo (0 : ℝ) 4 ∧
      0 < (beta s).derivative.derivative.eval (r s : ℝ) ∧
      ∀ t : Icc (0 : ℝ) 4, (beta s).derivative.eval (t : ℝ) = 0 ↔ t = r s)

#check (proof : G1_7)

#audit_axioms Certificate.equation42 Continuation.base_root_count Continuation.root_continuation
  Certificate.paper_prefix_positive Certificate.endpoint_signs proof
