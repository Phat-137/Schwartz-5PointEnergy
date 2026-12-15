# A Lean review of Schwartz’s five-point energy proof

This repository formalizes Theorems 1.1–1.3 of [Richard Evan Schwartz’s *Divide and Conquer*, version 4](https://arxiv.org/abs/2301.05090v4) in Lean 4.36.0. The proof identifies the first transition from a triangular bipyramid to a square pyramid as the Riesz exponent increases. It also proves uniqueness for negative exponents and six polynomial potentials.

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

## How the proof reaches the transition

The [formal statement](../Paper/FivePointEnergy/Contracts/SevenGroups.lean) uses squared chord length $u=r^2$, so the [definition of $G_k$](../Paper/FivePointEnergy/Geometry/Basic.lean) reads $(4-u)^k$.

The proof first restricts the search to a bounded set of planar representatives. On a small cube around the TBP, a positive definite Hessian gives strict local minimality for four auxiliary energies. Interpolation transfers the resulting comparisons to Riesz energy. Outside the cube, Theorem 3.12 supplies the global polynomial inequalities. For the sharp decic it leaves a region $\Upsilon$ where a competing minimum can occur.

In that region, symmetrization reduces the comparison to two coordinates. Theorem 3.9 excludes competitors away from a small square near the transition. Within that square, moving to the diagonal strictly lowers the energy of any off-diagonal competitor. The diagonal represents square pyramids. Strict convexity gives a unique minimizing depth, and the sign of the exponent derivative shows that once a pyramid ties the TBP it beats the TBP at every higher exponent up to $s_+$.

The [analytical proof](../Paper/FivePointEnergy/PaperV4/MainResults.lean) of 1.1 uses 3.9 and 3.12. For 1.3 the cubic requires a larger exterior region, covered by 3.15. The cubic and quintic cases then give 1.2 by interpolation. The [assembly module](../Numerics/FivePointEnergy/PaperV4/RepositoryBridge.lean) supplies [all three comparisons](../Paper/FivePointEnergy/PaperV4/Calculation.lean) from Lean proofs. These use analytical exclusions and exact inequalities on subdivisions that can differ from those of Schwartz’s Java program.

## Verification status

The [complete source build](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513) of [a64c91f](https://github.com/Phat-137/Schwartz-5PointEnergy/tree/a64c91ff4c62557972656df4e20f141b5b3ef8ff) passed all 194 jobs in 8 h 38 min 17 s using Lean and Mathlib 4.36.0. The [final audit](../Numerics/Verification/SchwartzV4Complete.lean) checks the three numerical declarations, the conjunction of the main theorems and the narrower transition interval. The only permitted transitive axioms are `propext`, `Classical.choice` and `Quot.sound`. The last two results have no outstanding numerical assumptions.

## Guide for readers

- [Theorem concordance](Concordance.en.md) links all 67 numbered results and the four computational tests to their Lean declarations.
- [Proposed errata](Errata.en.md) gives the original text, suggested edits, and supporting arguments. The appendix explains the separate convex hull estimate.
- [Reducing the numerical work](Numerical-Certificates.en.md) compares the Java partitions with the analytical reductions and the remaining Lean certificates.
- [Independent verification](Independent-Verification.en.md) gives local and distributed build instructions, resource measurements and the final checks.
- [Proof concordance in Chinese](命题对照.md) links each numbered statement to the corresponding Lean declarations.
