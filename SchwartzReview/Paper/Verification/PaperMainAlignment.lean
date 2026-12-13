import FivePointEnergy.PaperV4.MainResults
import FivePointEnergy.PaperV4.ReflectionSymmetry
import FivePointEnergy.PaperV4.AuxiliaryGeometry
import Verification.AxiomAudit

open FivePointEnergy FivePointEnergy.Contracts FivePointEnergy.PaperV4 Set

#audit_axioms axisReflections_iff_axisSymmetric theorem37_reflections
#audit_axioms rieszEnergy_continuousInExponent tbp_minimum_from_left diagonal_tie_from_continuity
#audit_axioms corollary311_region corollary311_region_from_symmetrization corollary313_regions
#audit_axioms equation23 phaseTransition_from_regions theorem11 theorem11_from_B43_coefficients
#audit_axioms theorem13 theorem12_from_theorem13 theorem12 theorem12_and_theorem13
#audit_axioms tetrahedron_inner tetrahedron_valid tetrahedron_cubic_minimum minimizes_G1_iff_zero_centroid

example : Theorem39 → Theorem312 → ∃ s, PhaseTransitionAt s := theorem11

example : Theorem312 → Theorem315 → Theorem13 := theorem13

example : Theorem13 → Theorem12 := theorem12_from_theorem13

example (hi : Interpolation) (ha : Corollary313Regions) (p : Parameters)
    (hp : p ∈ omega \ omega0) (hv : Valid (avatar p)) (hn : ¬ Congruent (avatar p) tbp) :
    energy (riesz 13) tbp < avatarEnergy (riesz 13) p :=
  equation23 hi ha (Or.inl ⟨hp, by norm_num⟩) hv hn
