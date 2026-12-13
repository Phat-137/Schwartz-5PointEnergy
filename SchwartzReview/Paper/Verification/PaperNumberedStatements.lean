import FivePointEnergy.PaperV4.AssemblyExact
import FivePointEnergy.PaperV4.Preliminaries
import FivePointEnergy.PaperV4.EnergyReplacementGeometry
import FivePointEnergy.PaperV4.SymmetrizationReduced
import FivePointEnergy.PaperV4.CriticalMixedPartials
import FivePointEnergy.PaperV4.Errata.Counterexamples
import Verification.AxiomAudit

open FivePointEnergy FivePointEnergy.Contracts FivePointEnergy.PaperV4
open FivePointEnergy.TaskStatements.G5 (InComponent directedPotential)
open FivePointEnergy.Tasks.G4.Paper73 (ds)
open scoped BigOperators
open MvPolynomial

#check (corollary36 : ∀ s ∈ Set.Ioc (0 : ℝ) sPlus,
  ∀ X : Config 5, MinimizesAmong omega0 (riesz s) X ↔ Congruent X tbp)
#check (lemma44 : ∀ (P : Polynomial ℝ),
  (∀ i ≤ P.natDegree, 0 < ∑ j ∈ Finset.range (i + 1), P.coeff j) →
  ∀ {x : ℝ}, x ∈ Set.Icc (0 : ℝ) 1 → 0 < P.eval x)
#audit_axioms corollary36 lemma44

private def ReducedNumeratorSign {n : ℕ}
    (fraction : MvPolynomial (Fin n) ℝ × MvPolynomial (Fin n) ℝ) : Prop :=
  ∀ P Q : MvPolynomial (Fin n) ℝ, IsRelPrime P Q → 0 < eval (fun _ => 1) Q →
    fraction.1 * Q = P * fraction.2 →
      ∃ F, fraction.1 = P * F ∧ fraction.2 = Q * F ∧
        ∀ v, PositiveDominance.InUnitCube v → 0 ≤ eval v P ∧ 0 < eval v Q ∧ 0 < eval v F

#check (lemma69_numPlus : ∀ s t : Bool, ReducedNumeratorSign (B32CommonFraction s t))
#check (lemma611_numPlus : ReducedNumeratorSign (B4CommonFraction 1 true))
#check (lemma612_numPlus : ReducedNumeratorSign (B4CommonFraction 6 false))
#check B32_exists_numPlus
#check (B4_exists_numPlus 1 true)
#check (B4_exists_numPlus 6 false)
#audit_axioms B32_exists_numPlus B4_exists_numPlus lemma69_numPlus lemma611_numPlus lemma612_numPlus

#check (difference_mixedPartials_comm : ∀ {s t : ℝ}, 0 < s → 0 < t →
  deriv (deriv (ds s)) t = deriv (fun r => deriv (deriv (difference r)) t) s)
#check (lemma78_tts : ∀ {t : ℝ}, t ∈ criticalInterval →
  deriv (fun s => deriv (deriv (difference s)) t) 15 < 0)
#audit_axioms difference_mixedPartials_comm lemma78_tts

#check energyXBullet_of_nearest
#check (lemma94_geometric : ∀ (B C : Block) (hB : B.admissible) (hC : C.admissible)
    (i j : Fin 5) (v z : UnitSphere), InComponent B i v → InComponent C j z →
    ∀ (k : ℕ), 1 ≤ k →
    let Q := EnergyComponent.ofBlock B hB i
    let R := EnergyComponent.ofBlock C hC j
    let T := 2 + 2 * Q.dotBound R
    let e := (∑ a, paperBlockWeights B i v a * directedPotential k (chordSq (B.sphereCorner i a) z)) -
      energyXBullet Q v z k
    e ≤ (k : ℝ) * (k - 1 : ℕ) / 2 * T ^ (k - 2) * B.diameterSq i ∧ (k = 1 → e = 0))
#check (lemma95_geometric : ∀ (B C : Block) (hB : B.admissible) (hC : C.admissible)
    (i j : Fin 5) (v z : UnitSphere), InComponent B i v → InComponent C j z →
    ∀ (k : ℕ), 1 ≤ k →
    let Q := EnergyComponent.ofBlock B hB i
    let R := EnergyComponent.ofBlock C hC j
    let T := 2 + 2 * Q.dotBound R
    energyXBullet Q v z k - directedPotential k (chordSq v z) ≤ 2 * (k : ℝ) * T ^ (k - 1) * B.delta i)
#audit_axioms energyXBullet energyXBullet_of_nearest lemma94_geometric lemma95_geometric

#check Errata.b31_literal_projection_counterexample
#audit_axioms Errata.b31_literal_projection_counterexample
