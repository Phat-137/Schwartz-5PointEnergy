module

public import FivePointEnergy.TaskStatements.G6
import FivePointEnergy.Tasks.G6.Task_G6_6
import FivePointEnergy.Tasks.G6.Task_G6_7
import FivePointEnergy.Tasks.G6.Task_G6_8
import FivePointEnergy.Tasks.G6.Task_G6_9
import FivePointEnergy.Tasks.G6.Task_G6_10
import FivePointEnergy.Tasks.G6.Task_G6_N

/-!
Each comparison has an independent build target in the imported G6 task.
Analytical assembly takes these statement types as explicit arguments.
-/

namespace FivePointEnergy.Tasks.G6.NumericalTheorems

open FivePointEnergy.TaskStatements.G6

/-- The quartic energy is strictly above the TBP energy on its comparison domain. -/
public theorem quartic : FullDomainComparison .g4 :=
  Task_G6_6.proof

/-- The shifted quintic energy is strictly above the TBP energy on its comparison domain. -/
public theorem shiftedQuintic : FullDomainComparison .g5Flat :=
  Task_G6_7.proof

/-- The sextic energy is strictly above the TBP energy on its comparison domain. -/
public theorem sextic : FullDomainComparison .g6 :=
  Task_G6_8.proof

/-- The sharp decic energy is strictly above the TBP energy outside the competition region. -/
public theorem sharpDecic : FullDomainComparison .g10Sharp :=
  Task_G6_9.proof

/-- The doubly sharp decic energy is strictly above the TBP energy on the competition region. -/
public theorem doublySharpDecic : FullDomainComparison .g10SharpSharp :=
  Task_G6_10.proof

/-- The cubic energy is strictly above the TBP energy on its extended comparison domain. -/
public theorem cubic : FullDomainComparison .g3 :=
  Task_G6_N.proof

end FivePointEnergy.Tasks.G6.NumericalTheorems
