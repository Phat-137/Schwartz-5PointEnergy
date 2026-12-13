import FivePointEnergy.PaperV4.MainResults
import Verification.AxiomAudit

namespace FivePointEnergy.PaperV4.B43Actual

theorem paperSymmetrization : TaskStatements.G3.G3_5 :=
  symmetrization_of_paper_stages

theorem main (critical : Theorem39) (calculation : Theorem312) : Theorem11 :=
  theorem11 critical calculation

#audit_axioms lemma612 proof paperSymmetrization main
#print axioms lemma612
#print axioms proof
#print axioms paperSymmetrization
#print axioms main

end FivePointEnergy.PaperV4.B43Actual
