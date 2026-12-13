module

import FivePointEnergy.PaperV4.RepositoryBridge
meta import Lean.Elab.Command
meta import Lean.Util.CollectAxioms

open FivePointEnergy FivePointEnergy.Contracts FivePointEnergy.PaperV4

#check (RepositoryBridge.theorem39 : Theorem39)
#check (RepositoryBridge.theorem312 : Theorem312)
#check (RepositoryBridge.theorem315 : Theorem315)
#check (RepositoryBridge.mainTheorems : Theorem11 ∧ Theorem12 ∧ Theorem13)
#check (RepositoryBridge.phaseTransitionNarrow :
  ∃ s ∈ Set.Ioo (15 + 24 / 512 : ℝ) sPlus, PhaseTransitionAt s)

open Lean in
run_cmd do
  for decl in [``RepositoryBridge.theorem39, ``RepositoryBridge.theorem312,
      ``RepositoryBridge.theorem315, ``RepositoryBridge.mainTheorems,
      ``RepositoryBridge.phaseTransitionNarrow] do
    let axioms ← collectAxioms decl
    let unexpected := axioms.filter fun name => name ∉ [``propext, ``Classical.choice, ``Quot.sound]
    unless unexpected.isEmpty do
      throwError "Unexpected axioms in {decl}: {unexpected.toList}"
  logInfo "Verified the axiom allowlist for the three numerical inputs and the two unconditional results."
