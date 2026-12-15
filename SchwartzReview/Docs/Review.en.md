# A Lean review of Schwartz’s five-point energy proof

The review follows [Schwartz, version 4](https://arxiv.org/abs/2301.05090v4). The [main results](../Paper/FivePointEnergy/PaperV4/MainResults.lean) separate the analytical arguments from [three numerical statements](../Paper/FivePointEnergy/PaperV4/Calculation.lean). The [assembly module](../Numerics/FivePointEnergy/PaperV4/RepositoryBridge.lean) supplies the proofs of those statements.

## Guide for readers

- [Theorem concordance](Concordance.en.md) links all 67 numbered results and the four computational tests to their Lean declarations.
- [Proposed errata](Errata.en.md) gives the original text, suggested edits, and supporting arguments. The appendix explains the separate convex hull estimate.
- [Reducing the numerical work](Numerical-Certificates.en.md) compares the Java partitions with the analytical reductions and the remaining Lean certificates.
- [Independent verification](Independent-Verification.en.md) gives local and distributed build instructions, resource measurements and the final checks.
- [Proof concordance in Chinese](命题对照.md) links each numbered statement to the corresponding Lean declarations.

## Main results

Place five distinct points on the unit sphere in three-dimensional Euclidean space. For a pair of points let $r$ be the straight-line distance between them. The energy is the sum of a potential over the ten unordered pairs. Two configurations are identified if an isometry of the sphere and a relabeling take one to the other. In the triangular bipyramid (TBP), two points are antipodal and three form an equilateral triangle on the equator between them.

**Theorem 1.1.** For $s>0$ the potential is $r^{-s}$. Write $s_+=15+25/512$. There is a transition exponent $s_*$ with

$$
15+24/512 < s_* < s_+.
$$

- For $0<s<s_*$ the TBP is the unique minimizer.
- At $s=s_*$ exactly two classes minimize the energy, the TBP and one pyramid with a square base.
- For each $s_*<s<s_+$ there is a unique minimizing class, a square pyramid. Its shape may depend on $s$.

The last interval is open at $s_+$, as in the body of the paper. The declaration `theorem11` places $s_*$ in $(15,s_+)$. The separate result `theorem11_narrow` gives the stronger lower bound displayed above. The [pyramid equivalence](../Paper/FivePointEnergy/Geometry/SquarePyramid.lean) relates the planar parameters to the geometric condition on the apex and base.

**Theorem 1.2.** For every $-2<s<0$, the potential is $-r^{-s}$. The TBP is the unique minimizer.

**Theorem 1.3.** Put $G_k(r)=(4-r^2)^k$. The TBP is the unique minimizer for each of the six potentials

$$
G_3,\quad G_4,\quad G_5,\quad G_6,\quad
G_5^\flat=G_5-25G_1,\quad
G_{10}^{\sharp\sharp}=G_{10}+28G_5+102G_2.
$$

The formal statement includes the observation following the theorem that the TBP fails to minimize $G_k$ for every integer $k\ge7$. The proof also uses the distinct potential $G_{10}^\sharp=G_{10}+13G_5+68G_2$. Its exterior comparison in Theorem 3.12 excludes the competition region $\Upsilon$. Inside that region the proof uses the doubly sharp potential.

## How to read the proof

Start with [`PhaseTransitionAt`](../Paper/FivePointEnergy/Contracts/SevenGroups.lean) for the quantifiers and [`MainResults.lean`](../Paper/FivePointEnergy/PaperV4/MainResults.lean) for the three deductions. In the [Lean definitions](../Paper/FivePointEnergy/Geometry/Basic.lean) the argument of a potential is $u=r^2$. Thus $G_k$ takes the form $(4-u)^k$.

The paper’s regional argument separates two questions. Which configurations can compete with the TBP? Among those, when does a square pyramid first tie it? The [concordance](Concordance.en.md) follows the paper’s numbering and records where a proof changes or a statement needs clarification.

| Paper | Role in the proof |
|---|---|
| §§1–2 | State the results, choose a stereographic representative and develop polynomial and exponential sign tests. |
| §3 | Assemble the regional comparisons. Theorem 1.1 uses 3.9 and 3.12. Theorems 1.2 and 1.3 use 3.12 and 3.15. |
| §4 | Interpolate between auxiliary potentials to obtain Riesz energy comparisons. |
| §5 | Bound the Hessian on a closed neighborhood of the TBP and deduce strict local minimality. |
| §6 | Use symmetrization and its equality cases to restrict competitors. |
| §7 | Reduce the critical comparison to the diagonal and follow the energy difference as the exponent varies. |
| §§8–10 | Bound the error between vertex and block minima, establish subdivision tests and specify the comparisons needed from the computations. |

The numerical proofs use analytical exclusions, rational inequalities and their own partitions. They establish the three required comparisons without running the Java program. The [numerical report](Numerical-Certificates.en.md) explains why the two implementations count different kinds of boxes.

## Verification status

The [complete source build](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513) of [a64c91f](https://github.com/Phat-137/Schwartz-5PointEnergy/tree/a64c91ff4c62557972656df4e20f141b5b3ef8ff) passed all 194 jobs in 8 h 38 min 17 s using Lean and Mathlib 4.36.0. The [final audit](../Numerics/Verification/SchwartzV4Complete.lean) checks the three numerical declarations, the conjunction of the main theorems and the narrower transition interval. The only permitted transitive axioms are `propext`, `Classical.choice` and `Quot.sound`. The last two results have no outstanding numerical assumptions.

## Local verification

Run these commands from the project root with the pinned Lean toolchain and Mathlib revision.

~~~sh
lake exe cache get
lake build +Verification.SchwartzV4
~~~

This checks the analytical proof with explicit numerical hypotheses. For the unconditional result, the target is `lake build +Verification.SchwartzV4Complete`. On a clean machine this also builds the large certificates. See the [independent verification guide](Independent-Verification.en.md) for the verification status and resource guidance.
