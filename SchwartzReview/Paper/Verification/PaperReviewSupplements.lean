import FivePointEnergy.PaperV4.MainResults
import FivePointEnergy.PaperV4.CriticalAbstractBound
import FivePointEnergy.PaperV4.EnergyAveragingGeometry
import FivePointEnergy.Geometry.SquarePyramid
import Verification.AxiomAudit

open FivePointEnergy FivePointEnergy.Contracts FivePointEnergy.PaperV4

#check (theorem11_narrow : Theorem39 → Theorem312 →
  ∃ s ∈ Set.Ioo (15 + 24 / 512 : ℝ) sPlus, PhaseTransitionAt s)
#check (abstract_lower_difference : ∀ {t}, t ∈ criticalInterval →
  0 < difference (15 + 24 / 512) t)
#audit_axioms phaseTransition_and_tie_from_regions theorem11_narrow
  abstract_lower_difference abstract_lower_bound criticalIII_abstract_interval

#check (isPyramid_iff_hasSquareBaseAtLatitude : ∀ X : Config 5,
  isPyramid X ↔ HasSquareBaseAtLatitude X)
#check HasSquareBaseAtLatitude.chord_lengths
#check pyramid_eq_squarePyramidInFrame
#audit_axioms isPyramid_iff_hasSquareBaseAtLatitude HasSquareBaseAtLatitude.chord_lengths
  pyramid_eq_squarePyramidInFrame

#check componentHybridAverage
#check lemma98_setDistance
#check lemma99_nearestSegments
#audit_axioms componentHybridAverage blockVertexHull lemma98_setDistance lemma99_nearestSegments
