import FivePointEnergy.PaperV4.LocalAnalysisExact
import Verification.AxiomAudit

open FivePointEnergy FivePointEnergy.TaskStatements.G2
open FivePointEnergy.PaperV4.LocalAnalysisExact

#check (lemma52 : ∀ {F : Coordinates → ℝ}, ContDiff ℝ ⊤ F →
  cubeDerivativeSup F 3 < 2200 * leastEigenvalue (hessian F tbpCenter) →
  ∀ q ∈ localCube, 0 < leastEigenvalue (hessian F q))

#check (lemma53 : ∀ a : LocalPotential,
  cubeDerivativeSup (localEnergy a) 3 < 2200 * leastEigenvalue (hessian (localEnergy a) tbpCenter))

#check (lemma54 : ∀ a : LocalPotential, 39 < leastEigenvalue (hessian (localEnergy a) tbpCenter))
#check lemma55
#check lemma56
#check lemma57

#check (localHessianPositive : ∀ (a : LocalPotential) (q : Coordinates), q ∈ localCube →
  ∀ v : Coordinates, v ≠ 0 → 0 < iteratedFDeriv ℝ 2 (localEnergy a) q (fun _ => v))
#check hessianPositive_of_margin

#audit_axioms lt_leastEigenvalue_iff frobenius_hessian_difference_le
#audit_axioms lemma52 lemma53 lemma54 lemma55 lemma56 lemma57 localHessianPositive hessianPositive_of_margin
