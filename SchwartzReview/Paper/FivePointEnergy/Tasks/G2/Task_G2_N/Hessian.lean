module

public import FivePointEnergy.Tasks.G2.Task_G2_N
import FivePointEnergy.PaperV4.CubicMargin
import FivePointEnergy.Tasks.G2.Task_G2_5.Conditional
import FivePointEnergy.Tasks.G2.Task_G2_5.HessianPerturbation
import FivePointEnergy.Tasks.G2.Task_G2_5.ThirdDerivativeBound

/-! Closed-cube Hessian positivity for the cubic potential in Schwartz v4, §3.7. -/

open FivePointEnergy FivePointEnergy.Contracts FivePointEnergy.TaskStatements.G2
open scoped BigOperators

namespace FivePointEnergy.Tasks.G2.Task_G2_N

public theorem cubicThirdPartialBound (q : Coordinates) (hq : q ∈ localCube)
    (I : Fin 3 → Fin 7) : |mixedPartial I cubic q| ≤ 1438 := by
  refine (Task_G2_5.ThirdDerivativeBound.thirdPartial_le_of_fifth
    contDiff_cubic (by norm_num) (by norm_num) third fourth fifth q hq I).trans ?_
  rw [Task_G2_5.Conditional.taylorScale_eq]
  norm_num

public theorem cubicHessianPositive (q : Coordinates) (hq : q ∈ localCube)
    (v : Coordinates) (hv : v ≠ 0) :
    0 < iteratedFDeriv ℝ 2 cubic q (fun _ => v) :=
  PaperV4.cubicHessianPositive_via_paper q hq v hv

/-- The cubic energy in Schwartz's normalization with the factor three. -/
public theorem scaledCubicHessianPositive (q : Coordinates) (hq : q ∈ localCube)
    (v : Coordinates) (hv : v ≠ 0) :
    0 < iteratedFDeriv ℝ 2
      (fun x => 3 * avatarEnergy (G 3) (fromCoordinates x)) q (fun _ => v) := by
  have hEq : (fun x => 3 * avatarEnergy (G 3) (fromCoordinates x)) = (3 : ℝ) • cubic := by
    funext x
    simp [avatarEnergy_G3]
  rw [hEq, iteratedFDeriv_const_smul_apply ((contDiff_cubic.of_le le_top).contDiffAt)]
  simp only [smul_apply, smul_eq_mul]
  exact mul_pos (by norm_num) (cubicHessianPositive q hq v hv)

/-- The cubic energy is strictly larger away from the centre of the closed cube. -/
public theorem cubic_lt_of_hessian {q : Coordinates} (hq : q ∈ localCube)
    (hne : q ≠ tbpCenter) : cubic tbpCenter < cubic q :=
  Task_G2_5.HessianPerturbation.center_lt_of_hessian
    contDiff_cubic stationary cubicHessianPositive hq hne

/-- The local comparison used in the negative-exponent theorem. -/
public theorem localComparison_of_hessian : G2_N :=
  Task_G2_5.Conditional.localStrict_of_cube fun q hq hne => by
    rw [avatarEnergy_G3, avatarEnergy_G3]
    exact cubic_lt_of_hessian hq hne

end FivePointEnergy.Tasks.G2.Task_G2_N
