# From Schwartz’s numbered results to Lean

[Overview](Review.en.md) · [Proposed errata](Errata.en.md) · [Numerical methods](Numerical-Certificates.en.md) · [Independent verification](Independent-Verification.en.md)

Each number links to the corresponding page of [Schwartz v4](https://arxiv.org/abs/2301.05090v4). The links below it open the Lean source. Notes flag changes in scope or proof and refer to the [proposed errata](Errata.en.md).

TBP denotes the triangular bipyramid. Uniqueness is up to an isometry of the sphere and relabeling. Lean uses squared chord length as the argument of a potential, so the paper’s $0<r\le2$ becomes $0<u\le4$. The symbol $s_+$ denotes $15+25/512$. The standard planar representative of TBP is $\xi_0$.

## How the numerical inputs enter the proof

The [three statements](../Paper/FivePointEnergy/PaperV4/Calculation.lean) are hypotheses of the [analytical theorems](../Paper/FivePointEnergy/PaperV4/MainResults.lean). The [bridge](../Numerics/FivePointEnergy/PaperV4/RepositoryBridge.lean) supplies their proofs and yields unconditional results. Lean verifies the three comparisons using its own analytical exclusions and subdivisions. See the [numerical report](Numerical-Certificates.en.md) for the comparison with Java.

| Input | Numerical proof | Used for |
|---|---|---|
| 3.9 | The second conclusion of [G4-9](../Numerics/FivePointEnergy/Tasks/G4/Task_G4_9.lean), converted by `criticalII_iff` | 1.1 and the narrower transition interval |
| 3.12 | [Quartic](../Numerics/FivePointEnergy/Tasks/G6/Task_G6_6.lean), [shifted quintic](../Numerics/FivePointEnergy/Tasks/G6/Task_G6_7.lean), [sextic](../Numerics/FivePointEnergy/Tasks/G6/Task_G6_8.lean), [sharp decic](../Numerics/FivePointEnergy/Tasks/G6/Task_G6_9.lean), [doubly sharp decic](../Numerics/FivePointEnergy/Tasks/G6/Task_G6_10.lean) | 1.1 and 1.3, hence 1.2 |
| 3.15 | [Cubic](../Numerics/FivePointEnergy/Tasks/G6/Task_G6_N.lean) | 1.3, hence 1.2 |

## §1. Main results

| Result and Lean source | Mathematical statement |
|---|---|
| **[Theorem 1.1](https://arxiv.org/pdf/2301.05090v4#page=3) · Phase transition**<br>[`theorem11`](../Paper/FivePointEnergy/PaperV4/MainResults.lean#L55)<br>[`theorem11_narrow`](../Paper/FivePointEnergy/PaperV4/MainResults.lean#L60)<br>[`isPyramid_iff_hasSquareBaseAtLatitude`](../Paper/FivePointEnergy/Geometry/SquarePyramid.lean#L121)<br>[PhaseAssembly](../Paper/FivePointEnergy/PaperV4/PhaseAssembly.lean) | There is an $s_*\in(15,s_+)$ such that TBP alone minimizes for $0<s<s_*$. Exactly two classes minimize at $s_*$, TBP and one square pyramid. For $s_*<s<s_+$ a square pyramid minimizes uniquely.<br><br>*Note.* The separate result `theorem11_narrow` raises the lower bound to $15+24/512$ (erratum 1). |
| **[Theorem 1.2](https://arxiv.org/pdf/2301.05090v4#page=3) · Negative exponents**<br>[`theorem12`](../Paper/FivePointEnergy/PaperV4/MainResults.lean#L100) | For $-2<s<0$, a configuration minimizes the signed Riesz energy if and only if it is congruent to TBP. |
| **[Theorem 1.3](https://arxiv.org/pdf/2301.05090v4#page=3) · Six potentials**<br>[`theorem13`](../Paper/FivePointEnergy/PaperV4/MainResults.lean#L74) | TBP uniquely minimizes $G_3,G_4,G_5,G_6,G_5^\flat,G_{10}^{\sharp\sharp}$.<br><br>*Note.* For the observation following 1.3, Lean exhibits a square pyramid of base height $-1/k$ with lower energy than TBP for every integer $k\ge7$. |

## §2. Preliminaries

| Result and Lean source | Mathematical statement |
|---|---|
| **[Lemma 2.1](https://arxiv.org/pdf/2301.05090v4#page=9) · Stereographic representatives**<br>[`exists_pole_avatar`](../Paper/FivePointEnergy/Tasks/G0/Task_G0_2.lean#L221)<br>[`normalize`](../Paper/FivePointEnergy/Tasks/G0/Task_G0_2.lean#L419) | Every five-point configuration has a planar representative with an even number of points of norm at most $1/2$. |
| **[Lemma 2.2](https://arxiv.org/pdf/2301.05090v4#page=12) · Positive dominance**<br>[`lemma22`](../Paper/FivePointEnergy/PaperV4/Preliminaries.lean#L83) | Strict positivity of every rectangular partial sum of coefficients implies strict positivity throughout the closed unit cube. |
| **[Lemma 2.3](https://arxiv.org/pdf/2301.05090v4#page=12) · Weak positive dominance**<br>[`lemma23`](../Paper/FivePointEnergy/PaperV4/Preliminaries.lean#L188)<br>[WeakPositiveDominance](../Paper/FivePointEnergy/PaperV4/WeakPositiveDominance.lean) | Nonnegative rectangular partial sums and a positive total give strict positivity on $(0,1]^n$. The closed cube admits a weak bound. |
| **[Lemma 2.4](https://arxiv.org/pdf/2301.05090v4#page=13) · Convexity**<br>[`power_comparison`](../Paper/FivePointEnergy/Tasks/G0/PaperConvexity.lean#L10) | For nonnegative $a,b,c$ with $2c\le a+b$ and $s>1$, one has $2c^s\le a^s+b^s$. Equality holds exactly when all three bases coincide. |
| **[Lemma 2.5](https://arxiv.org/pdf/2301.05090v4#page=14) · Exponential sums**<br>[`lemma25`](../Paper/FivePointEnergy/PaperV4/ExponentialSums.lean#L21)<br>[`B22_normalized_root_count`](../Paper/FivePointEnergy/PaperV4/ExponentialMultiplicity.lean#L114) | For nonzero $c_i$ and $0<r_1\le\cdots\le r_n<1$, the number of sign changes of $\sum_i c_i r_i^s$ on $\mathbb R$ is at most the number of sign changes in the coefficient sequence. |

**§§2.6.2–2.6.3.** [`polynomialSubdivision`](../Paper/FivePointEnergy/PaperV4/Preliminaries.lean#L235) · [`numeratorSelection_paper`](../Paper/FivePointEnergy/PaperV4/Preliminaries.lean#L322) · [applications](../Paper/FivePointEnergy/PaperV4/PolynomialBounds.lean)

## §3. Assembly

The planar domain $\Omega$ contains normalized representatives. The cube $\Omega_0$ surrounds $\xi_0$, and $\Upsilon$ contains the competing symmetric family and nearby points. In axis coordinates $\Psi_4=[43/64,1]^2$ and $\Psi_4^\sharp=[55/64,56/64]^2$. Their diagonals are $\Psi_8$ and $\Psi_8^\sharp$.

| Result and Lean source | Mathematical statement |
|---|---|
| **[Theorem 3.1](https://arxiv.org/pdf/2301.05090v4#page=15) · Interpolation**<br>[`interpolation_low`](../Paper/FivePointEnergy/Tasks/G0/PaperAssembly.lean#L12)<br>[`interpolation_high`](../Paper/FivePointEnergy/Tasks/G0/PaperAssembly.lean#L25) | Strict TBP comparisons for $G_4,G_5,G_6,G_{10}^{\sharp\sharp}$ imply the strict Riesz comparison for $0<s\le13$. For $13\le s\le s_+$ the hypotheses are the comparisons for $G_5^\flat,G_{10}^\sharp$. |
| **[Theorem 3.2](https://arxiv.org/pdf/2301.05090v4#page=15) · Containment**<br>[`theorem32`](../Paper/FivePointEnergy/PaperV4/Assembly.lean#L22) | For each of the six potentials $G_4,G_5^\flat,G_5,G_6,G_{10}^\sharp,G_{10}^{\sharp\sharp}$, energy at most the TBP value implies that some congruent representative lies in $\Omega$. |
| **[Corollary 3.3](https://arxiv.org/pdf/2301.05090v4#page=16) · Exclusion outside the domain**<br>[`outside_omega`](../Paper/FivePointEnergy/Tasks/G0/PaperAssembly.lean#L39) | If no congruent representative lies in $\Omega$, a valid configuration has strictly higher energy than TBP throughout $(0,s_+]$. |
| **[Theorem 3.4](https://arxiv.org/pdf/2301.05090v4#page=16) · Local convexity**<br>[`theorem51`](../Paper/FivePointEnergy/PaperV4/Assembly.lean#L28) | For $G_4,G_5^\flat,G_6,G_{10}^\sharp$ the Hessian is positive definite at every point of the closed box $\Omega_0$. |
| **[Corollary 3.5](https://arxiv.org/pdf/2301.05090v4#page=16) · Local minimum**<br>[`corollary35`](../Paper/FivePointEnergy/PaperV4/Assembly.lean#L40) | For each potential in 3.2, $\xi_0$ uniquely minimizes energy on $\Omega_0$. |
| **[Corollary 3.6](https://arxiv.org/pdf/2301.05090v4#page=17) · Local Riesz minimum**<br>[`corollary36`](../Paper/FivePointEnergy/PaperV4/AssemblyExact.lean#L200) | For each $0<s\le s_+$, TBP is the unique minimizing class among configurations admitting a representative in $\Omega_0$. |
| **[Theorem 3.7](https://arxiv.org/pdf/2301.05090v4#page=17) · Symmetrization**<br>[`theorem37_reflections`](../Paper/FivePointEnergy/PaperV4/ReflectionSymmetry.lean#L94) | For $p\in\Upsilon$ outside $K_4$ and $s\ge12$, symmetrization strictly decreases Riesz energy. Here membership in $K_4$ means invariance under both coordinate reflections. |
| **[Theorem 3.8](https://arxiv.org/pdf/2301.05090v4#page=18) · Critical I**<br>[`theorem38`](../Paper/FivePointEnergy/PaperV4/Critical.lean#L32) | For $14\le s\le16$ and unequal coordinates in $\Psi_4^\sharp$, replacing $(x,y)$ by $(z,z)$ with $z=(x+y+(x-y)^2)/2$ strictly lowers the energy. |
| **[Theorem 3.9](https://arxiv.org/pdf/2301.05090v4#page=18) · Critical II**<br>[`Theorem39`](../Paper/FivePointEnergy/PaperV4/Calculation.lean#L31)<br>[`criticalII_iff`](../Paper/FivePointEnergy/PaperV4/Calculation.lean#L38) | TBP has strictly lower energy throughout $\Psi_4\times[13,15]$ and $(\Psi_4\setminus\Psi_4^\sharp)\times[15,s_+]$. |
| **[Theorem 3.10](https://arxiv.org/pdf/2301.05090v4#page=18) · Critical III**<br>[`theorem310`](../Paper/FivePointEnergy/PaperV4/CriticalDiagonal.lean#L168)<br>[test at $445/512$](../Paper/FivePointEnergy/Tasks/G4/Task_G4_10.lean) | For some $s_*\in(15,s_+)$, TBP has lower energy than every point of $\Psi_8^\sharp$ on $[15,s_*)$. One fixed point of that diagonal has lower energy than TBP throughout $(s_*,s_+]$. The diagonal minimum is unique for each $s\in(15,s_+]$. |
| **[Corollary 3.11](https://arxiv.org/pdf/2301.05090v4#page=18) · Competition region**<br>[`corollary311_region`](../Paper/FivePointEnergy/PaperV4/AssemblyExact.lean#L162) | On $\{\xi_0\}\cup\Upsilon$, TBP minimizes uniquely for $13\le s<s_*$. Exactly one diagonal representative ties it at $s_*$. A diagonal representative minimizes uniquely for each $s_*<s\le s_+$. |
| **[Theorem 3.12](https://arxiv.org/pdf/2301.05090v4#page=19) · Calculation**<br>[`Theorem312`](../Paper/FivePointEnergy/PaperV4/Calculation.lean#L16)<br>[`theorem312_of_comparisons`](../Paper/FivePointEnergy/PaperV4/Calculation.lean#L54) | TBP beats every representative in $\Omega\setminus\Omega_0$ for $G_4,G_5^\flat,G_6$, in $(\Omega\setminus\Omega_0)\setminus\Upsilon$ for $G_{10}^\sharp$, and in $\Upsilon$ for $G_{10}^{\sharp\sharp}$.<br><br>*Note.* Lean states parts 1 and 2 as strict comparisons because the exterior regions exclude $\xi_0$ (erratum 3). |
| **[Corollary 3.13](https://arxiv.org/pdf/2301.05090v4#page=19) · Auxiliary minima**<br>[`corollary313_regions`](../Paper/FivePointEnergy/PaperV4/AssemblyExact.lean#L225) | The potentials $G_4,G_5^\flat,G_5,G_6,G_{10}^{\sharp\sharp}$ have TBP as unique minimum among configurations represented in $\Omega$. For the sharp decic the region is $\Omega\setminus\Upsilon$. |
| **[Theorem 3.14](https://arxiv.org/pdf/2301.05090v4#page=20) · Special interpolation**<br>[`theorem314`](../Paper/FivePointEnergy/PaperV4/Interpolation.lean#L132) | For $-2<s<0$ the strict $G_3$ and $G_5$ comparisons imply the strict comparison for the signed Riesz potential.<br><br>*Note.* Schwartz cites Tumanov and omits the proof. Lean constructs the interpolating lower bound and proves the required signs using Taylor bounds and Bernstein coefficients. |
| **[Theorem 3.15](https://arxiv.org/pdf/2301.05090v4#page=20) · Calculation II**<br>[`Theorem315`](../Paper/FivePointEnergy/PaperV4/Calculation.lean#L27) | Every representative in $\Omega^*\setminus\Omega_0$ has strictly greater $G_3$ energy than TBP.<br><br>*Note.* The same exterior convention applies as in 3.12. A tangent bound covers the extension beyond $\Omega$ without subdivision. |

**The quadratic comparison in 3.5 and 3.14.** Lean also proves the [biquadratic minimum cited from Tumanov](../Paper/FivePointEnergy/Tasks/G1/Task_G1_10.lean), including its equality case.

## §4. Interpolation

A pair forces an interval if strict comparisons favoring TBP for both potentials imply the corresponding strict Riesz comparison throughout the interval. Special forcing adds a pointwise interpolation formula. The two other nonconstant terms in that formula are $G_1$ and $G_2$.

| Result and Lean source | Mathematical statement |
|---|---|
| **[Lemma 4.1](https://arxiv.org/pdf/2301.05090v4#page=21) · A**<br>[`lemma41`](../Paper/FivePointEnergy/PaperV4/Interpolation.lean#L126) | The [pairs](../Paper/FivePointEnergy/Tasks/G1/Task_G1_4/Energy.lean) $(G_4,G_6)$, $(G_5,G_{10}^{\sharp\sharp})$ and $(G_5^\flat,G_{10}^\sharp)$ force the Riesz comparison on $(0,6]$, $[6,13]$ and $[13,s_+]$ respectively. |
| **[Lemma 4.2](https://arxiv.org/pdf/2301.05090v4#page=22) · A1**<br>[`lemma42`](../Paper/FivePointEnergy/PaperV4/Interpolation.lean#L51) | If a pair specially forces $I$, then it forces $I$. For each $s\in I$ the minorant in (27) must hold for $0<r\le2$, with equality at $r^2=2,3,4$. |
| **[Lemma 4.3](https://arxiv.org/pdf/2301.05090v4#page=22) · A2**<br>[`lemma43`](../Paper/FivePointEnergy/PaperV4/Interpolation.lean#L94) | Each pair in 4.1 admits the minorant of 4.2 on its stated exponent interval. |
| **[Lemma 4.4](https://arxiv.org/pdf/2301.05090v4#page=24) · One variable**<br>[`lemma44`](../Paper/FivePointEnergy/PaperV4/Preliminaries.lean#L103) | A real polynomial with strictly positive coefficient prefixes through its degree is positive on $[0,1]$. |
| **[Lemma 4.5](https://arxiv.org/pdf/2301.05090v4#page=25) · A21**<br>[`lemma45`](../Paper/FivePointEnergy/PaperV4/Interpolation.lean#L83) | In all three cases $a_1,\ldots,a_4$ are positive. No sign restriction is placed on $a_0$. |
| **[Lemma 4.6](https://arxiv.org/pdf/2301.05090v4#page=25) · A22**<br>[`lemma46`](../Paper/FivePointEnergy/PaperV4/Interpolation.lean#L89)<br>[`lemma46_caseOne`](../Paper/FivePointEnergy/PaperV4/CaseOneCore.lean#L42)<br>[`sample_extrema`](../Paper/FivePointEnergy/Tasks/G1/Paper45.lean#L247)<br>[`continued_extrema`](../Paper/FivePointEnergy/Tasks/G1/Paper45.lean#L250) | In $t=4-r^2$ the auxiliary polynomial has exactly four simple roots on $[0,4]$, at 1 and 2 and one each in $(0,1)$ and $(1,2)$. |

**Equation (32).** [`interpolationTermLower_le`](../Paper/FivePointEnergy/PaperV4/InterpolationBounds.lean#L36) · [`interpolationGroupedLower_le`](../Paper/FivePointEnergy/PaperV4/InterpolationBounds.lean#L77) · [`InterpolationBisection.sound`](../Paper/FivePointEnergy/PaperV4/InterpolationBounds.lean#L118)

## §5. Local analysis

For 5.2–5.7 the sharp decic is scaled by $2^{-5}$. $H_0$ is the center Hessian. The maxima of the absolute order-$j$ partials at the center and over the cube are $\mu_j$ and $M_j$, respectively.

| Result and Lean source | Mathematical statement |
|---|---|
| **[Theorem 5.1](https://arxiv.org/pdf/2301.05090v4#page=32) · Local convexity**<br>[`theorem51`](../Paper/FivePointEnergy/PaperV4/Assembly.lean#L28) | At every point of $\Omega_0$ the Hessian of each energy in 3.4 is positive definite in the seven free coordinates. |
| **[Lemma 5.2](https://arxiv.org/pdf/2301.05090v4#page=33) · L1**<br>[`lemma52`](../Paper/FivePointEnergy/PaperV4/LocalAnalysisExact.lean#L269) | For a smooth energy, $M_3<2200\lambda_{\min}(H_0)$ implies $\lambda_{\min}(H)>0$ throughout $\Omega_0$. |
| **[Lemma 5.3](https://arxiv.org/pdf/2301.05090v4#page=33) · L2**<br>[`lemma53`](../Paper/FivePointEnergy/PaperV4/LocalAnalysisExact.lean#L376) | Each of the four normalized energies satisfies $M_3<2200\lambda_{\min}(H_0)$. |
| **[Lemma 5.4](https://arxiv.org/pdf/2301.05090v4#page=35) · L21**<br>[`lemma54`](../Paper/FivePointEnergy/PaperV4/LocalAnalysisExact.lean#L325)<br>[CenterCharacteristic](../Paper/FivePointEnergy/PaperV4/CenterCharacteristic.lean) | The least eigenvalue of each normalized center Hessian exceeds 39. |
| **[Lemma 5.5](https://arxiv.org/pdf/2301.05090v4#page=35) · L22**<br>[`lemma55`](../Paper/FivePointEnergy/PaperV4/LocalAnalysisExact.lean#L334) | Writing $h=7\cdot2^{-17}$, the center suprema satisfy $\mu_3<45893$ and $h^j\mu_{3+j}/j!<75$ for $j=1,2,3$. |
| **[Lemma 5.6](https://arxiv.org/pdf/2301.05090v4#page=35) · L23**<br>[`lemma56`](../Paper/FivePointEnergy/PaperV4/LocalAnalysisExact.lean#L349)<br>[L23Replay](../Paper/FivePointEnergy/PaperV4/L23Replay.lean) | The whole-box seventh derivative supremum satisfies $h^4 M_7/4!<37664$. |
| **[Lemma 5.7](https://arxiv.org/pdf/2301.05090v4#page=35) · L24**<br>[`lemma57`](../Paper/FivePointEnergy/PaperV4/LocalAnalysisExact.lean#L358) | With $h=7\cdot2^{-17}$, $M_3\le\sum_{j=0}^3 h^j\mu_{3+j}/j!+h^4M_7/4!$. |

## §6. Symmetrization

In 6.9, 6.11 and 6.12, $\Phi$ denotes the reduced numerator with denominator positive at $(1,\ldots,1)$.

| Result and Lean source | Mathematical statement |
|---|---|
| **[Lemma 6.1](https://arxiv.org/pdf/2301.05090v4#page=38) · Rotation angle**<br>[`lemma61`](../Paper/FivePointEnergy/PaperV4/Symmetrization.lean#L30) | For $X\in\Upsilon$, the rotation making points 0 and 2 level has $0\le\theta<1/34$. |
| **[Lemma 6.2](https://arxiv.org/pdf/2301.05090v4#page=39) · B1**<br>[`lemma62`](../Paper/FivePointEnergy/PaperV4/Symmetrization.lean#L56)<br>[PaperRotation](../Paper/FivePointEnergy/Tasks/G3/PaperRotation.lean) | The rotated points lie in the four closed rectangles of $\Upsilon'$, preserve the norm ordering and have equal heights at indices 0 and 2. |
| **[Lemma 6.3](https://arxiv.org/pdf/2301.05090v4#page=41) · B2**<br>[`lemma63`](../Paper/FivePointEnergy/PaperV4/Symmetrization.lean#L80)<br>[`B2_via_B21_B22`](../Paper/FivePointEnergy/PaperV4/Symmetrization.lean#L66) | On $\Upsilon$ for $s\ge2$, symmetrization cannot raise either triple energy, for vertices 024 and 134. Both energies stay unchanged exactly at fixed points. |
| **[Lemma 6.4](https://arxiv.org/pdf/2301.05090v4#page=41) · B3**<br>[`lemma64`](../Paper/FivePointEnergy/PaperV4/Symmetrization.lean#L242)<br>[`B32_via_coefficients`](../Paper/FivePointEnergy/PaperV4/Symmetrization.lean#L203) | On $\Upsilon'$ for $s\ge2$, horizontal symmetrization cannot raise the sum on edges 01 and 12 or the sum on 03 and 32. |
| **[Lemma 6.5](https://arxiv.org/pdf/2301.05090v4#page=41) · B4**<br>[`lemma65`](../Paper/FivePointEnergy/PaperV4/Symmetrization.lean#L275) | On $\Upsilon''$ for $s\ge12$, vertical symmetrization cannot raise the sum on edges 01 and 03 or the sum on 21 and 23. |
| **[Lemma 6.6](https://arxiv.org/pdf/2301.05090v4#page=42) · B21**<br>[`lemma66`](../Paper/FivePointEnergy/PaperV4/SymmetrizationB21.lean#L108) | For $s\ge2$ and points $(h\pm x,y)$ with $0<x<1$, centering cannot increase the pair term or the sum of the two pole terms. Equality in either holds exactly when $h=y=0$. |
| **[Lemma 6.7](https://arxiv.org/pdf/2301.05090v4#page=43) · B22**<br>[`lemma67`](../Paper/FivePointEnergy/PaperV4/Symmetrization.lean#L89)<br>[`B22_exponential_route`](../Paper/FivePointEnergy/PaperV4/SymmetrizationB22.lean#L145) | For $s\ge2$, reducing either positive offset above $1/\sqrt3$ cannot increase triple energy. Equality holds exactly when both offsets stay fixed.<br><br>*Note.* For radii in $(1/\sqrt3,1)$ the symmetrization proof uses the paper’s four exponentials with a separate bound on root multiplicities. The unrestricted offset lemma uses direct monotonicity. |
| **[Lemma 6.8](https://arxiv.org/pdf/2301.05090v4#page=45) · B31**<br>[`lemma68`](../Paper/FivePointEnergy/PaperV4/Symmetrization.lean#L155)<br>[`b31_literal_projection_counterexample`](../Paper/FivePointEnergy/PaperV4/Errata/Counterexamples.lean#L63) | The four charts cover the triples $(p'_0,p'_3,p'_2)$ projected from $\Upsilon'$.<br><br>*Note.* The projection puts the common upper vertex in the middle (erratum 6). |
| **[Lemma 6.9](https://arxiv.org/pdf/2301.05090v4#page=46) · B32**<br>[`lemma69_numPlus`](../Paper/FivePointEnergy/PaperV4/SymmetrizationReduced.lean#L117)<br>[`lemma69_via_full_coefficients`](../Paper/FivePointEnergy/PaperV4/B32Full.lean#L87) | On every B31 chart the reduced numerator $\Phi$ is nonnegative on $[0,1]^5$. |
| **[Lemma 6.10](https://arxiv.org/pdf/2301.05090v4#page=47) · B41**<br>[`lemma610`](../Paper/FivePointEnergy/PaperV4/Symmetrization.lean#L98) | After reflection so that the height of point 0 is nonnegative, the chart of sign $\sigma$ covers every configuration with $\sigma(y_1+y_3)\ge0$. |
| **[Lemma 6.11](https://arxiv.org/pdf/2301.05090v4#page=48) · B42**<br>[`lemma611_numPlus`](../Paper/FivePointEnergy/PaperV4/SymmetrizationReduced.lean#L128)<br>[`numerator_nonneg`](../Paper/FivePointEnergy/PaperV4/B42Sign.lean#L442) | On the positive chart, $\Phi_{2,+}\ge0$ on $[0,1]^4$. |
| **[Lemma 6.12](https://arxiv.org/pdf/2301.05090v4#page=48) · B43**<br>[`lemma612_numPlus`](../Paper/FivePointEnergy/PaperV4/SymmetrizationReduced.lean#L139)<br>[`lemma612`](../Paper/FivePointEnergy/PaperV4/B43Original.lean#L20) | On the negative chart, $\Phi_{12,-}\ge0$ on $[0,1]^4$. |

## §7. The critical region

Write $\Theta(s,x,y)$ for the energy of the axis configuration minus the TBP energy. In C1 and C2, $G_s$ and $H_s$ denote the two parts of the Riesz energy used in §7.1. The map $\sigma$ sends $(x,y)$ to $(z,z)$ as in 3.8.

| Result and Lean source | Mathematical statement |
|---|---|
| **[Lemma 7.1](https://arxiv.org/pdf/2301.05090v4#page=49) · C1**<br>[`lemma71`](../Paper/FivePointEnergy/PaperV4/Critical.lean#L47) | For $s>2$ on $\Psi_4^\sharp$, the opposite-pair contribution $G_s$ cannot increase under $\sigma$. Equality holds exactly when $x=y$. |
| **[Lemma 7.2](https://arxiv.org/pdf/2301.05090v4#page=50) · C2**<br>[`lemma72`](../Paper/FivePointEnergy/PaperV4/Critical.lean#L55)<br>[Task_G4_2](../Paper/FivePointEnergy/Tasks/G4/Task_G4_2.lean) | For $14\le s\le16$ on $\Psi_4^\sharp$, $h(s)=H_s(x,y)-H_s(z,z)\ge0$. |
| **[Lemma 7.3](https://arxiv.org/pdf/2301.05090v4#page=50) · C21**<br>[`lemma73`](../Paper/FivePointEnergy/PaperV4/Critical.lean#L107) | If $h(s_0)<0$ for some $s_0\in[14,16]$, then $h$ has a zero in each of $(2,14),(14,s_0),(s_0,16)$. |
| **[Lemma 7.4](https://arxiv.org/pdf/2301.05090v4#page=50) · C22**<br>[`lemma74_via_C21`](../Paper/FivePointEnergy/PaperV4/Critical.lean#L95)<br>[`lemma74`](../Paper/FivePointEnergy/PaperV4/Critical.lean#L83) | Under the same hypothesis, $r_0,r_1,r'_0<1/\sqrt2<r_{01}<r'_{01}$. A separate lemma proves the ordering for all off-diagonal points of the narrow square. |
| **[Lemma 7.5](https://arxiv.org/pdf/2301.05090v4#page=51) · C3**<br>[`lemma75`](../Paper/FivePointEnergy/PaperV4/Critical.lean#L205)<br>[Task_G4_8](../Paper/FivePointEnergy/Tasks/G4/Task_G4_8.lean) | For $13\le s\le16$ on $\Psi_4$, the absolute values of $\Theta_{xx},\Theta_{yy},\Theta_{ss}$ are at most $4,4,1/64$, respectively. |
| **[Lemma 7.6](https://arxiv.org/pdf/2301.05090v4#page=51) · Block error**<br>[`lemma76_minima`](../Paper/FivePointEnergy/PaperV4/BlockMinima.lean#L159)<br>[`lemma76_pointwise`](../Paper/FivePointEnergy/PaperV4/Critical.lean#L220) | For an admissible block of exponent width $w$ and spatial side $l$, $\min_X\Theta\ge\min_{v(X)}\Theta-w^2/512-l^2$. |
| **[Lemma 7.7](https://arxiv.org/pdf/2301.05090v4#page=54) · C31**<br>[`lemma77`](../Paper/FivePointEnergy/PaperV4/Critical.lean#L242) | The derivatives $\Theta_{xx},\Theta_{yy},\Theta_{xy}$ are strictly positive on the broad closed square for $13\le s\le16$. |
| **[Lemma 7.8](https://arxiv.org/pdf/2301.05090v4#page=56) · C4**<br>[`lemma78_tts`](../Paper/FivePointEnergy/PaperV4/CriticalMixedPartials.lean#L114)<br>[`difference_mixedPartials_comm`](../Paper/FivePointEnergy/PaperV4/CriticalMixedPartials.lean#L89) | For $D(s,t)=\Theta(s,t,t)$ and $55/64\le t\le56/64$, $\partial_s\partial_t^2D(15,t)<0$. |
| **[Lemma 7.9](https://arxiv.org/pdf/2301.05090v4#page=58) · C5**<br>[`lemma7_9`](../Paper/FivePointEnergy/Tasks/G4/Paper73.lean#L378) | For $15\le s\le s_+$ and $55/64\le t\le56/64$, $\Theta_s(s,t,t)<0$.<br><br>*Note.* The proof uses $-2^{-15}$ in (99) and (101) and the diagonal bound $\lvert\Theta_{ss}\rvert\le2^{-11}$ in (102). The broader estimate in 7.5 is unchanged (erratum 8). |

## §8. The energy theorem

Equation (103) allows nonnegative integer combinations of $-G_1,G_2,G_3,\ldots$. The minus sign matters for $G_5^\flat=G_5-25G_1$.

| Result and Lean source | Mathematical statement |
|---|---|
| **[Theorem 8.1](https://arxiv.org/pdf/2301.05090v4#page=62) · Energy theorem**<br>[`theorem81_minimum`](../Paper/FivePointEnergy/PaperV4/BlockMinima.lean#L95)<br>[`theorem81_16_minimum`](../Paper/FivePointEnergy/PaperV4/BlockMinima.lean#L102)<br>[`theorem81_realCoefficients`](../Paper/FivePointEnergy/PaperV4/EnergyRealCoefficients.lean#L94) | For every acceptable block and hybrid (103), $\min_B E_F\ge\min_{v(B)}E_F-\mathrm{ERR}_F(B)$. Lean also proves this for nonnegative real coefficients, as suggested in §8.1. |

**Remark in §8.2.** [`radiusSquareWeights_spec`](../Paper/FivePointEnergy/PaperV4/EnergyRadius.lean#L26) uses the corrected diameter bound $2/\sqrt{1+r^2}$. [`theorem81_components`](../Paper/FivePointEnergy/PaperV4/EnergyRadius.lean#L134) allows a finite family of squares, segments and the north pole. At $r=3/2$ the diameter bound is $4/\sqrt{13}$. The [appendix](Errata.en.md#appendix) explains how a different argument gives the error estimate with $16/13$.

## §9. Proof of the energy theorem

The first component is the one being replaced. Its spherical vertices span a convex hull, and $X_\bullet$ is the value of the potential at a nearest hull point paired with the second spherical point. The quantities $d_1$ and $\delta_1$ control the diameter and the distance to the hull. Equation (111) sets $T=2+2(Q_1\cdot Q_2)$. The two errors in 9.4 and 9.5 add to the directed error in 9.3.

| Result and Lean source | Mathematical statement |
|---|---|
| **[Lemma 9.1](https://arxiv.org/pdf/2301.05090v4#page=64) · E1**<br>[`lemma91_components`](../Paper/FivePointEnergy/PaperV4/Energy.lean#L461)<br>[`lemma91_averaging`](../Paper/FivePointEnergy/PaperV4/Energy.lean#L565)<br>[`diagonalWeights_spec`](../Paper/FivePointEnergy/PaperV4/EnergyDiagonal.lean#L95)<br>[`diagonalWeights_unique`](../Paper/FivePointEnergy/PaperV4/EnergyDiagonal.lean#L140) | For each point in $Q_1$ there are vertex weights such that the weighted average of the vertex pair energies exceeds the original pair energy by at most $\epsilon(Q_1,Q_2)$ for every partner in $Q_2$. |
| **[Lemma 9.2](https://arxiv.org/pdf/2301.05090v4#page=64) · E2**<br>[`componentHybridAverage`](../Paper/FivePointEnergy/PaperV4/EnergyAveragingGeometry.lean#L20)<br>[`componentBasisAverage`](../Paper/FivePointEnergy/PaperV4/EnergyRadius.lean#L99) | Under the product weights, the average vertex energy is at most $E(z)+\sum_{i\ne j}\epsilon(Q_i,Q_j)$ for each $z$ in the block. |
| **[Lemma 9.3](https://arxiv.org/pdf/2301.05090v4#page=68) · Local E1**<br>[`lemma93_components`](../Paper/FivePointEnergy/PaperV4/Energy.lean#L452)<br>[`lemma93_powers`](../Paper/FivePointEnergy/PaperV4/Energy.lean#L638) | For the specific weights of §9.4 the increase in (132) is at most $k(k-1)T^{k-2}d_1^2/2+2kT^{k-1}\delta_1$ for $k\ge2$, and $2\delta_1$ for $k=1$. |
| **[Lemma 9.4](https://arxiv.org/pdf/2301.05090v4#page=68) · E11**<br>[`lemma94_geometric`](../Paper/FivePointEnergy/PaperV4/EnergyReplacementGeometry.lean#L118) | The weighted vertex value minus $X_\bullet$ is at most $k(k-1)T^{k-2}d_1^2/2$ for $k\ge2$ and zero for $k=1$. |
| **[Lemma 9.5](https://arxiv.org/pdf/2301.05090v4#page=68) · E12**<br>[`lemma95_geometric`](../Paper/FivePointEnergy/PaperV4/EnergyReplacementGeometry.lean#L170) | The value $X_\bullet$ in (134) minus the spherical value is at most $2kT^{k-1}\delta_1$ for every $k\ge1$. |
| **[Lemma 9.6](https://arxiv.org/pdf/2301.05090v4#page=69) · A1**<br>[`lemma96_paper_reduction`](../Paper/FivePointEnergy/PaperV4/JensenPaperReduction.lean#L164) | For $k\ge2$ and at least two nonnegative values with probability weights, $0\le\sum_i\lambda_i x_i^k-(\sum_i\lambda_i x_i)^k\le k(k-1)x_+^{k-2}(x_+-x_-)^2/8$, where $x_\pm$ are the extrema. |
| **[Lemma 9.7](https://arxiv.org/pdf/2301.05090v4#page=70) · A2**<br>[`lemma97_via_homogeneity`](../Paper/FivePointEnergy/PaperV4/Sagitta.lean#L63)<br>[`lemma97`](../Paper/FivePointEnergy/PaperV4/Energy.lean#L610) | For $D>0$ and $0\le d\le D$, $(D-\sqrt{D^2-d^2})/2\le d^2/(4D)+d^4/(4D^3)$. |
| **[Lemma 9.8](https://arxiv.org/pdf/2301.05090v4#page=71) · G1**<br>[`lemma98_setDistance`](../Paper/FivePointEnergy/PaperV4/EnergyAveragingGeometry.lean#L78)<br>[`lemma98`](../Paper/FivePointEnergy/PaperV4/Energy.lean#L65) | For every component $Q$ of an acceptable block, each point of $\widehat Q$ has distance at most $\delta(Q)$ from the hull of its spherical vertices. |
| **[Lemma 9.9](https://arxiv.org/pdf/2301.05090v4#page=72) · G2**<br>[`lemma99_nearestSegments`](../Paper/FivePointEnergy/PaperV4/EnergyAveragingGeometry.lean#L97)<br>[`lemma99_components`](../Paper/FivePointEnergy/PaperV4/Energy.lean#L398) | If $\gamma_i$ lies anywhere on the segment from a spherical point to a nearest point of its vertex hull, then $\gamma_1\cdot\gamma_2\le Q_1\cdot Q_2$. |

## §10. Subdivision and the four tests

[Section 10.2](https://arxiv.org/html/2301.05090v4#S10.SS2) describes the tests. The [dyadic construction](../Paper/FivePointEnergy/PaperV4/DyadicSubdivision.lean) and [`predivision`](../Paper/FivePointEnergy/PaperV4/Subdivision.lean#L18) establish coverage of the two starting domains and vertex bounds for the norms.

| Paper test | Implication proved in Lean | Declaration |
|---|---|---|
| [1](https://arxiv.org/pdf/2301.05090v4#page=76) | The 128 vertex checks certify containment in the rational inner box $\Omega_{00}$. Lean proves that every point of a box so contained belongs to $\Omega_0$. | [`ingredient1`](../Paper/FivePointEnergy/PaperV4/Subdivision.lean#L21) |
| [2](https://arxiv.org/pdf/2301.05090v4#page=76) | For an almost acceptable block, a successful exclusion test rules out every point of $\Omega$. The stronger result excludes $\Omega^*$ as well. | [`ingredient2_paper`](../Paper/FivePointEnergy/PaperV4/Subdivision.lean#L32)<br>[`ingredient2`](../Paper/FivePointEnergy/PaperV4/Subdivision.lean#L26) |
| [3](https://arxiv.org/pdf/2301.05090v4#page=77) | The sharp test gives $B\cap\Omega\subseteq\Upsilon$. The doubly sharp test gives $B\cap\Upsilon=\varnothing$ by disjointness in a coordinate factor. | [`ingredient3_sharp`](../Paper/FivePointEnergy/PaperV4/Subdivision.lean#L39)<br>[`ingredient3_doublySharp`](../Paper/FivePointEnergy/PaperV4/Subdivision.lean#L45) |
| [4](https://arxiv.org/pdf/2301.05090v4#page=77) | For an acceptable block and a hybrid (103), the vertex margin in (152) implies $\min_B E_F\ge E_F(\xi_0)+2^{-50}$. | [`ingredient4_paper`](../Paper/FivePointEnergy/PaperV4/Subdivision.lean#L63) |

The [final audit](../Numerics/Verification/SchwartzV4Complete.lean) checks the types and transitive axioms of the three comparisons and the two assembled results.
