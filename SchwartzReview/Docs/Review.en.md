# A Lean review of Schwartz’s five-point energy proof

[Proposed errata](Errata.en.md) · [Theorems 1.1–1.3 in Lean](Main-Statements.en.md) · [Full verification log](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513)

Lean 4.36.0 verified Theorems 1.1–1.3 of [Schwartz’s *Divide and Conquer*, v4](https://arxiv.org/abs/2301.05090v4), including the three numerical comparisons required for the proof.

## Proposed corrections

The [errata](Errata.en.md) quote each passage, propose a minimal edit and give the mathematical evidence. Items 1–9 concern the text. Items 10–11 compare the formulas with the accompanying Java and Mathematica code.

Two changes affect how to read the estimates. In Lemma 7.9 the corrected first derivative bound requires a tighter second derivative bound on the diagonal. In the remark after Theorem 8.1 the circle argument gives $4/\sqrt{13}$ at radius $3/2$. The [appendix](Errata.en.md#appendix) gives a separate proof that $16/13$ can be used in the error estimate.

## What Lean checked

The [statement guide](Main-Statements.en.md) places the Lean definitions alongside [the three theorems on page 3](https://arxiv.org/pdf/2301.05090v4#page=3). It explains the quantifiers, the meaning of uniqueness and the endpoints of the transition intervals. The [concordance](Concordance.en.md) links all 67 numbered results and four computational tests to their Lean sources.

The [analytical proof](../Paper/FivePointEnergy/PaperV4/MainResults.lean) uses [three numerical comparisons](../Paper/FivePointEnergy/PaperV4/Calculation.lean). The [assembly](../Numerics/FivePointEnergy/PaperV4/RepositoryBridge.lean) supplies all three proofs. The [numerical report](Numerical-Certificates.en.md) explains where analytical estimates replace subdivision and how Lean verifies the remaining regions independently of the Java program.

The [final audit](../Numerics/Verification/SchwartzV4Complete.lean) checks the types and transitive axioms of the three comparisons and two unconditional results.

| Declaration in `RepositoryBridge` | Verified conclusion |
|---|---|
| `mainTheorems` | `Theorem11 ∧ Theorem12 ∧ Theorem13` |
| `phaseTransitionNarrow` | The transition lies strictly between $15+24/512$ and $15+25/512$. |

The only permitted axioms are `propext`, `Classical.choice` and `Quot.sound`.

## Independent verification

All **194 jobs passed** in the [source build of a64c91f](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513). The build took 8 h 38 min 17 s with up to 20 runners. The [last job](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513/job/152831628557) assembled the proofs and ran the audit.

The [verification guide](Independent-Verification.en.md) gives commands for a [complete local build](Independent-Verification.en.md#complete-proof-on-one-machine), a [distributed build on a fork](Independent-Verification.en.md#complete-proof-on-a-github-fork) and a [shorter analytical check](Independent-Verification.en.md#analytical-proof-only) that leaves the three comparisons as hypotheses.
