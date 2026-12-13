import FivePointEnergy.Tasks.G1.Paper45
import FivePointEnergy.PaperV4.Interpolation
import FivePointEnergy.Tasks.G1.Task_G1_4
import FivePointEnergy.Tasks.G1.Task_G1_2.PaperTaylor
import Verification.AxiomAudit

open FivePointEnergy.TaskStatements.G1 FivePointEnergy.Tasks.G1.Paper45

#check (sample_extrema .low : ExtremumPattern 3 (interpolant .low 3))
#check (sample_extrema .middle : ExtremumPattern 10 (interpolant .middle 10))
#check (sample_extrema .high : ExtremumPattern 14 (interpolant .high 14))

#check (continued_extrema : ∀ (c : Case) (s : ℝ), s ∈ c.interval →
  ExtremumPattern s (interpolant c s))
#check (pointwise_lower : ∀ (c : Case) (s : ℝ), s ∈ c.interval →
  PointwiseLower s (interpolant c s))

#check error_eq
#audit_axioms sample_extrema continued_extrema pointwise_lower error_eq

open FivePointEnergy.Tasks.G1

#check (Task_G1_4.closedProof : G1_4)
#audit_axioms Task_G1_4.closedProof

#check (Task_G1_2.PaperTaylor.positive : FivePointEnergy.Contracts.SmallExponentPositivity)
#audit_axioms Task_G1_2.PaperTaylor.equation39 Task_G1_2.PaperTaylor.lower_bound Task_G1_2.PaperTaylor.positive

#check FivePointEnergy.PaperV4.lemma45
#check FivePointEnergy.PaperV4.lemma46
#audit_axioms FivePointEnergy.PaperV4.lemma45 FivePointEnergy.PaperV4.lemma46
