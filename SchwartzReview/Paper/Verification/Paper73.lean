import FivePointEnergy.PaperV4.CriticalMixedPartials
import Verification.AxiomAudit

open FivePointEnergy FivePointEnergy.Contracts FivePointEnergy.TaskStatements.G4
open FivePointEnergy.Tasks.G4.Paper73 FivePointEnergy.PaperV4

#check (lemma7_8 : ∀ {t : ℝ}, t ∈ criticalInterval →
  deriv (deriv (fun x => deriv (fun s => difference s x) 15)) t < 0)
#check (lemma7_9 : G4_5)

#check (difference_mixedPartials_comm : ∀ {s t : ℝ}, 0 < s → 0 < t →
  deriv (deriv (ds s)) t = deriv (fun r => deriv (deriv (difference r)) t) s)
#check (lemma78_tts : ∀ {t : ℝ}, t ∈ criticalInterval →
  deriv (fun s => deriv (deriv (difference s)) t) 15 < 0)

#audit_axioms lemma7_8 lemma7_9 difference_mixedPartials_comm lemma78_tts
