import FivePointEnergy.Tasks.G1.Task_G1_4
import FivePointEnergy.Tasks.G1.Paper45
import FivePointEnergy.Tasks.G1.Task_G1_7.Continuation
import FivePointEnergy.Tasks.G1.IntervalRootMultiplicity
import FivePointEnergy.PaperV4.CaseOneCore
import FivePointEnergy.PaperV4.Interpolation
import Verification.AxiomAudit

open Set Polynomial FivePointEnergy.TaskStatements.G1
open FivePointEnergy.Tasks.G1

#check (Paper45.sample_extrema .low : Paper45.ExtremumPattern 3 (interpolant .low 3))
#check (Paper45.sample_extrema .middle : Paper45.ExtremumPattern 10 (interpolant .middle 10))
#check (Paper45.sample_extrema .high : Paper45.ExtremumPattern 14 (interpolant .high 14))
#check Paper45.critical_branches
#check Paper45.derivative_orientation
#check Paper45.moving_root_orientation
#check Paper45.matched_root_orientation
#check (Paper45.continued_extrema : ∀ c s, s ∈ c.interval →
  Paper45.ExtremumPattern s (interpolant c s))

#check (FivePointEnergy.PaperV4.lemma46_caseOne : ∀ s ∈ Case.low.interval,
  FourSimpleRoots (psi s (interpolant .low s)))
#check IntervalRootMultiplicity.even_interior
#check (Task_G1_7.Continuation.root_count_constant : ∀ s : Icc (6 : ℝ) 16,
  ∃! t : Icc (0 : ℝ) 4, (Task_G1_7.Certificate.beta s).derivative.eval (t : ℝ) = 0)
#check (Task_G1_7.proof : G1_7)
#check (Task_G1_4.closedProof : G1_4)
#check (FivePointEnergy.PaperV4.lemma46 : ∀ c s, s ∈ c.interval →
  FourSimpleRoots (psi s (interpolant c s)))

#audit_axioms Paper45.critical_branches Paper45.derivative_orientation Paper45.continued_extrema
#audit_axioms Paper45.moving_root_orientation Paper45.matched_root_orientation
#audit_axioms IntervalRootMultiplicity.even_interior FivePointEnergy.PaperV4.lemma46_caseOne
#audit_axioms Task_G1_7.Continuation.root_count_constant Task_G1_7.proof Task_G1_4.closedProof
#audit_axioms FivePointEnergy.PaperV4.lemma46
