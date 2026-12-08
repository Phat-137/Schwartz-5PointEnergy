module

public import FivePointEnergy.TaskStatements.G0
public import FivePointEnergy.TaskStatements.G1
public import FivePointEnergy.TaskStatements.G2
public import FivePointEnergy.TaskStatements.G6
import FivePointEnergy.Tasks.G0.Task_G0_1
import FivePointEnergy.Tasks.G0.Task_G0_2
import FivePointEnergy.Tasks.G0.Task_G0_3
import FivePointEnergy.Tasks.G0.Task_G0_4
import FivePointEnergy.Tasks.G0.Task_G0_N
import FivePointEnergy.Tasks.G0.Task_G0_N_A.Assembly
import FivePointEnergy.Tasks.G1.Task_G1_10
import FivePointEnergy.Tasks.G3.Task_G3_5

/-! Phase theorem assembly from mathematical inputs at the numerical boundary. -/

namespace FivePointEnergy.Tasks.AnalyticalTheorems

open FivePointEnergy.Contracts
open FivePointEnergy.TaskStatements.G0
open FivePointEnergy.TaskStatements.G1 (G1_N)
open FivePointEnergy.TaskStatements.G2 (G2_N)
open FivePointEnergy.TaskStatements.G6 (FullDomainComparison calculation_of_comparisons)

/-- The phase transition and closed right endpoint from the interpolation, local and global
    comparisons, and three critical-region results. -/
public theorem positive_from_comparisons
    (interpolation : Interpolation) (localAnalysis : LocalAnalysis)
    (criticalI : CriticalI) (criticalII : CriticalII) (criticalIII : CriticalIII)
    (quartic : FullDomainComparison .g4) (shiftedQuintic : FullDomainComparison .g5Flat)
    (sextic : FullDomainComparison .g6) (sharpDecic : FullDomainComparison .g10Sharp)
    (doublySharpDecic : FullDomainComparison .g10SharpSharp) :
    AuxiliaryComparisons ∧ PhaseTransition ∧ UpperEndpoint :=
  G0.Task_G0_4.proof G0.Task_G0_1.proof {
    containment := G0.Task_G0_2.proof.containment
    existence := G0.Task_G0_3.proof
    tumanov := G1.Task_G1_10.proof
    interpolation := interpolation
    localAnalysis := localAnalysis
    symmetrization := G3.Task_G3_5.proof
    criticalI := criticalI
    criticalII := criticalII
    criticalIII := criticalIII
    calculation := calculation_of_comparisons quartic shiftedQuintic sextic sharpDecic doublySharpDecic }

/-- The negative-exponent classification and integer-potential minima from the cubic comparisons,
    the negative-exponent interpolation, and the positive part's auxiliary comparisons. -/
public theorem negative_and_auxiliary_from_comparisons
    (localCubic : G2_N) (negativeInterpolation : G1_N)
    (auxiliary : AuxiliaryComparisons) (cubic : FullDomainComparison .g3) : G0_N_A :=
  G0.Task_G0_N_A.Assembly.assemble G0.Task_G0_N.proof localCubic cubic
    negativeInterpolation G1.Task_G1_10.proof auxiliary

end FivePointEnergy.Tasks.AnalyticalTheorems
