import FivePointEnergy.PaperV4.Symmetrization
import FivePointEnergy.PaperV4.CriticalDiagonal
import FivePointEnergy.PaperV4.VerticalParameterization
import FivePointEnergy.Tasks.G3.PaperRotation
import FivePointEnergy.Tasks.G4.Task_G4_8
import Verification.AxiomAudit

open FivePointEnergy.PaperV4
open FivePointEnergy.Tasks

#check lemma68
#check lemma610
#check G4.Task_G4_2.C2_interior_counterexample
#check G4.Task_G4_2.C2_fourth_root
#check G4.Task_G4_8.chordSecond_deriv_at_one
#check G4.Task_G4_8.chordSecond_stationary_above_one
#check C31_diagonal_unique_minimum
#check criticalIII_from_C31

#audit_axioms PaperRotation.rotated_height_bound G3.Task_G3_1.proof lemma68_from_bounds
  lemma68 B32_via_coefficients lemma610_from_bounds lemma610 B42_via_coefficients B43_base_of_numerator
  symmetrization_of_paper_stages G4.Task_G4_2.C2_interior_counterexample G4.Task_G4_2.C2_fourth_root
  G4.Task_G4_2.proof G4.Task_G4_8.chordSecond_deriv_at_one G4.Task_G4_8.chordSecond_stationary_above_one
  G4.Task_G4_8.proof C31_diagonal_unique_minimum criticalIII_from_C31
