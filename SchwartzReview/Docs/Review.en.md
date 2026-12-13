# A Lean review of Schwartz’s five-point energy proof

The review follows [Schwartz, version 4](https://arxiv.org/abs/2301.05090v4). The [main results](../Paper/FivePointEnergy/PaperV4/MainResults.lean) separate the analytical arguments from [three numerical statements](../Paper/FivePointEnergy/PaperV4/Calculation.lean). The [assembly module](../Numerics/FivePointEnergy/PaperV4/RepositoryBridge.lean) supplies the proofs of those statements.

- [Proposed errata](Errata.en.md) gives the original text, suggested edits, and supporting arguments. The appendix explains the separate convex hull estimate.
- [Reducing the numerical work](Numerical-Certificates.en.md) compares the Java partitions with the analytical reductions and the remaining Lean certificates.
- [Proof concordance in Chinese](命题对照.md) links each numbered statement to the corresponding Lean declarations.

## Local verification

Run these commands from the project root with the pinned Lean toolchain and Mathlib revision.

~~~sh
lake exe cache get
lake build +Verification.SchwartzV4
~~~

This checks the analytical proof with explicit numerical hypotheses. For the unconditional result, the target is `lake build +Verification.SchwartzV4Complete`. On a clean machine this also builds the large certificates. See the [README](../README.md) for the verification status and resource guidance.
