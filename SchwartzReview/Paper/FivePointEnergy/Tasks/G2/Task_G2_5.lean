module

public import FivePointEnergy.TaskStatements.G2
import FivePointEnergy.Tasks.G0.Task_G0_4.Auxiliary
import FivePointEnergy.Tasks.G1.Task_G1_10
import FivePointEnergy.Tasks.G2.Task_G2_1
import FivePointEnergy.PaperV4.LocalAnalysisExact
import FivePointEnergy.Tasks.G2.Task_G2_5.Conditional
import FivePointEnergy.Tasks.G2.Task_G2_5.HessianPerturbation
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace FivePointEnergy.Tasks.G2.Task_G2_5

open FivePointEnergy.Contracts FivePointEnergy.TaskStatements.G2

/-- Schwartz v4 Theorems 3.4 and 5.1 in the four normalizations of §5.2.
The Hessian is evaluated on each nonzero direction twice. -/
public theorem localHessianPositive (a : LocalPotential) (q : Coordinates) (hq : q ∈ localCube)
    (v : Coordinates) (hv : v ≠ 0) :
    0 < iteratedFDeriv ℝ 2 (localEnergy a) q (fun _ => v) :=
  PaperV4.LocalAnalysisExact.localHessianPositive a q hq v hv

/-- The Hessian conclusion for the unscaled sharp tenth potential in Theorem 5.1. -/
public theorem sharpHessianPositive (q : Coordinates) (hq : q ∈ localCube)
    (v : Coordinates) (hv : v ≠ 0) :
    0 < iteratedFDeriv ℝ 2
      (fun x => avatarEnergy Auxiliary.g10Sharp.potential (fromCoordinates x)) q (fun _ => v) := by
  have hEq :
      (fun x => avatarEnergy Auxiliary.g10Sharp.potential (fromCoordinates x)) =
        (32 : ℝ) • localEnergy .scaledG10Sharp := by
    funext x
    simp only [Pi.smul_apply, smul_eq_mul, localEnergy, avatarEnergy, LocalPotential.potential,
      Conditional.energy_div_const]
    ring
  rw [hEq, iteratedFDeriv_const_smul_apply
    (((Task_G2_1.proof.smooth .scaledG10Sharp).of_le le_top).contDiffAt)]
  simp only [smul_apply, smul_eq_mul]
  exact mul_pos (by norm_num) (localHessianPositive .scaledG10Sharp q hq v hv)

private theorem localEnergy_lt (a : LocalPotential) {q : Coordinates}
    (hq : q ∈ localCube) (hne : q ≠ tbpCenter) : localEnergy a tbpCenter < localEnergy a q :=
  HessianPerturbation.center_lt_of_hessian (Task_G2_1.proof.smooth a)
    (Task_G2_1.proof.stationary a) (localHessianPositive a) hq hne

/-- Corollary 3.5 from the whole-cube Hessians and the two weak comparisons. -/
public theorem proof_of_tumanov (hT : TumanovMinimum) : G2_5 := by
  have hFlat : LocalStrict .g5Flat :=
    Conditional.localStrict_of_cube fun _ hq hne => localEnergy_lt .g5Flat hq hne
  have hSharp : LocalStrict .g10Sharp := by
    refine Conditional.localStrict_of_cube fun q hq hne => ?_
    have h := localEnergy_lt .scaledG10Sharp hq hne
    simp only [localEnergy, avatarEnergy, LocalPotential.potential, Conditional.energy_div_const] at h
    simp only [avatarEnergy]
    linarith
  have hQuintic : LocalStrict .g5 := by
    intro p hp hne
    have h := hFlat p hp hne
    have h₁ := energy_G1_tbp_le (avatar p)
    unfold avatarEnergy at h ⊢
    rw [G0.Task_G0_4.Auxiliary.energy_g5, G0.Task_G0_4.Auxiliary.energy_g5]
    linarith
  intro a
  cases a with
  | g4 => exact Conditional.localStrict_of_cube fun _ hq hne => localEnergy_lt .g4 hq hne
  | g5Flat => exact hFlat
  | g5 => exact hQuintic
  | g6 => exact Conditional.localStrict_of_cube fun _ hq hne => localEnergy_lt .g6 hq hne
  | g10Sharp => exact hSharp
  | g10SharpSharp =>
      intro p hp hne
      have h := hSharp p hp hne
      have h₅ := hQuintic p hp hne
      have h₂ := (hT (avatar p)).1
      unfold avatarEnergy at h h₅ ⊢
      rw [G0.Task_G0_4.Auxiliary.energy_g10SharpSharp, G0.Task_G0_4.Auxiliary.energy_g10SharpSharp]
      linarith

/-- Strict local comparison for all six auxiliary potentials on the deleted centre cube. -/
public theorem proof : G2_5 :=
  proof_of_tumanov G1.Task_G1_10.proof

end FivePointEnergy.Tasks.G2.Task_G2_5
