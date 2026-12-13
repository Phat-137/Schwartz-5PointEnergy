import FivePointEnergy.Tasks.G4.Task_G4_6
import Verification.AxiomAudit

open FivePointEnergy.TaskStatements.G4
open FivePointEnergy.Tasks.G4

#check (Task_G4_6.proof : G4_6Conditional)
#check (Task_G4_6.closedProof : G4_6)

#audit_axioms Task_G4_6.proof Task_G4_6.closedProof
