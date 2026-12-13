# Proposed Errata for Schwartz v4

Richard Evan Schwartz, [*Divide and Conquer: A Distributed Approach to Five Point Energy Minimization*](https://arxiv.org/pdf/2301.05090v4), arXiv:2301.05090v4. The English passages are quoted under [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/). Equation numbers refer to the PDF of this version. Items 10 and 11 concern the [companion code](https://www.math.brown.edu/reschwar/Papers/TBP.tar).

[Full derivations, version history, and verification records](勘误核验详录.md)

## 1. The right endpoint of the interval in the arXiv abstract

**Original text (relevant clause)**

> some pyramid with square base is the unique minimizer for all s in (S,15+512/25].

**Suggested edit**  
Change the upper endpoint to **$15+25/512$**, as in (3).

**Explanation**  
The numerator and denominator are reversed in the [abstract](https://arxiv.org/abs/2301.05090v4).

## 2. $\Upsilon$ in §1.3

**Original text**

> This part of the proof deals with a small open subset $\Upsilon$ of configurations near $\mathbf{K}_4$, and power law exponents $s\in[12,16]$.

**Suggested edit**  
Change “a small open subset” to “a small **closed** subset.”

**Explanation**  
The coordinate intervals in [§2.5](https://arxiv.org/html/2301.05090v4#S2.SS5) include their endpoints, and the norm comparisons also allow equality.

## 3. The sets over which the comparisons are made in Theorems 3.12 and 3.15

**Original text**

> The TBP is the unique minimizer for $G_4,G_5^\flat,G_6$ amongst $5$-point configurations which have avatars in $\Omega-\Omega_0$.

> The TBP is the unique minimizer for $G_{10}^\sharp$ among $5$-point configurations which have avatars in $\Omega-\Omega_0-\Upsilon$.

> The TBP is the unique minimizer for $G_3$ amongst $5$-point configurations having avatars in $\Omega^*-\Omega_0$.

**Suggested edit**  
Include the TBP itself in each comparison. Keep the wording and change the three sets, respectively, to
$$
\{\xi_0\}\cup(\Omega-\Omega_0),\qquad
\{\xi_0\}\cup(\Omega-\Omega_0-\Upsilon),\qquad
\{\xi_0\}\cup(\Omega^*-\Omega_0).
$$

**Explanation**  
The standard planar avatar $\xi_0$ of the triangular bipyramid is precisely the center of $\Omega_0$ in [§2.4](https://arxiv.org/html/2301.05090v4#S2.SS4). Removing $\Omega_0$ therefore excludes the very configuration described as the “unique minimizer,” namely the triangular bipyramid.

## 4. The range of chord lengths in Equation (27) of §4.2

**Original text**

> We say that a pair of functions $(\Gamma_3,\Gamma_4)$ specially forces $s>0$ if there is some $a_0\in\mathbf{R}$ and $a_1,a_2,a_3,a_4>0$ such that
> $$
> \Lambda(x):=\sum_{i=0}^{4}a_i\Gamma_i(x)\le R_s(x),\qquad \forall x\in[0,2],
> \tag{27}
> $$
> with equality at $x=\sqrt2,\sqrt3,\sqrt4$.

**Suggested edit**  
Use **$(0,2]$** in (27) and in the sentence that follows.

**Explanation**  
For $s>0$, $R_s(x)=1/x^s$ has no real value at zero. The paper compares only distinct points on the sphere, so the chord length is necessarily positive.

## 5. The polynomial preceding Equation (40) in §4.8

**Original text**

> We write $\psi_s(r)=f_s(t)$.

**Suggested edit**  
We write $\psi_s(r)=(s+12)a_4(s)f_s(t)$.

**Explanation**  
Let $t=4-r^2$. Substituting the term $a_4(s)t^6$ into $s\Lambda_s+r\Lambda_s'$ gives $a_4(s)((s+12)t^6-48t^5)$. Equation (40) gives the coefficient of the sixth-degree term as $1$, so the preceding sentence should restore the factor that was divided out. This factor is positive, so the roots and their multiplicities are unchanged. The step is explicit on [page 53 of the 2016 long version](https://arxiv.org/pdf/1610.03303v3#page=53), between Equations (6.5) and (6.6). [Equation (40) in v4](https://arxiv.org/html/2301.05090v4#S4.SS8) can stand as written.

## 6. The projection onto three points preceding Lemma 6.8 in §6.5

**Original text**

> Let $D$ denote the set of triples of points $(q_0,q_1,q_2)\in(\mathbf{R}^2)^3$ such that there is some $q_3$ such that $(q_0,q_1,q_2,q_3)\in\Upsilon'$.

**Suggested edit**  
Let $D$ denote the set of triples of points $(q_0,q_1,q_2)\in(\mathbf{R}^2)^3$ **arising as above from configurations in $\Upsilon'$**.

**Explanation**  
The two edges $(0,3)$ and $(3,2)$ share the upper point $p'_3$, which the author therefore denotes by $q_1$. The quoted sentence, however, places $q_1$ in the position of the lower point $p'_1$, giving its vertical coordinate the opposite sign to that in Equation (76). Using the definition in the preceding sentence gives $(p'_0,p'_3,p'_2)$ and leaves all subsequent formulas unchanged.

[Page 119 of the 2016 long version](https://arxiv.org/pdf/1610.03303v3#page=119) explicitly says to omit $p'_1$. [Page 70 of v1 (2023)](https://arxiv.org/pdf/2301.05090v1#page=70) also gives the order $0,3,2$. All three versions of `LemmaB32.m` place the common point above the horizontal axis. [Lean counterexample](../Paper/FivePointEnergy/PaperV4/Errata/Counterexamples.lean) · [Coverage by the corrected parametrization](../Paper/FivePointEnergy/PaperV4/Symmetrization.lean)

## 7. The stationary point in Lemma C3 in §7.3

**Original text**

> The equation $\psi_{ssb}(13,b)=0$ has its unique solution in $[1,\infty)$ at the value $b=\exp(2/13)<1.3$.

**Suggested edit**  
Use **$(1,\infty)$** here, since $b=1$ is also a solution.

**Explanation**  
Differentiation gives $\psi_{ssb}(13,b)=b^{-14}\log b\,(2-13\log b)$. At $b=1$, the factor $\log b$ vanishes. At $b=e^{2/13}$, the last factor vanishes. Excluding the left endpoint makes the solution unique. The three intervals used later all start at $1.3$ or above, so the calculation of the maxima is unaffected. [§7.3](https://arxiv.org/html/2301.05090v4#S7.SS3)

## 8. The two derivative bounds in Lemma 7.9 in §7.3

**Original text**

> We compute that $\Theta_{st}(15,t_0,t_0)<0$, $\Theta_s(15,t_0,t_0)<-2^{-7}$.

> We also have the bound $|\Theta_{ss}|\le 2^{-6}$ on $[13,16]\times\Psi_4$.

**Suggested edit**  
Use $\Theta_s(15,t_0,t_0)<-2^{-15}$ in (99) and carry this bound through (101). For (102), use $|\Theta_{ss}|\le 2^{-11}$ on $[15,15_+]\times\Psi_8^\sharp$. The change in $\Theta_s$ is then at most
$$
2^{-11}\cdot\frac{25}{512}<2^{-15},
$$
so $\Theta_s$ stays negative.

**Explanation**  
At $t_0=55/64$, the first derivative lies between $-0.000117$ and $-0.000116$. It is greater than the printed value $-2^{-7}=-0.0078125$, but it is indeed less than $-2^{-15}$. [Lemma 7.8](https://arxiv.org/pdf/2301.05090v4#page=58) guarantees that this derivative decreases further as $t$ increases along the diagonal.

The [2016 long version](https://arxiv.org/pdf/1610.03303v3#page=175) only needed to extend the estimate a distance of $1/512$ to the right. In v4 the estimate starts at $15$ and must extend a distance of $25/512$. The original global bound $2^{-6}$ still holds, but it allows a change of up to $25\cdot2^{-15}$, which exceeds the margin guaranteed at the starting point.

Restricting attention to this segment of the diagonal, we add the second derivatives of the six terms in the energy difference with their respective signs. After we factor out $1/(4\cdot2^{s/2})$, the remaining sum lies in $[-0.05828,0.21833]$. Its absolute value is less than $1/4$, and $2^{s/2}\ge128$, so we can use the bound $(1/4)/(4\cdot128)=2^{-11}$. The original global estimate in Lemma C3 can be retained. [Lean verification](../Paper/FivePointEnergy/Tasks/G4/Paper73.lean)

## 9. The diameter formula following Theorem 8.1

**Original text**

> Referring to Equation 109, our proof of the Energy Theorem for $r$-acceptable blocks works with $\chi(f(r),d)$ in place of $\chi(1,d)$ where $f(r)=4/(1+r^2)$. For $r=3/2$ we could have used $16/13$ in place of $1$ but we wanted to keep it simple.

**Suggested edit**  
Take $f(r)=2/\sqrt{1+r^2}$. For $r=3/2$ we could have used $4/\sqrt{13}$ in place of $1$ but we wanted to keep it simple.

**Explanation**  
This correction follows from the author’s own proof. [Lemmas 8.2.1 and 8.2.4 in the 2016 long version](https://arxiv.org/pdf/1610.03303v3#page=72) first establish that the circles containing the boundary arcs have diameter at least $1$ and then use the diameter $D$ of the circle to estimate the sagitta. Both [page 15 of the 2024 *Energy Lemma*](https://www.math.brown.edu/reschwar/Papers/five_point1.pdf#page=15) and [the proof of Lemma 9.8 in §9.6 of v4](https://arxiv.org/pdf/2301.05090v4#page=71) explicitly give the sharper lower bound $4/\sqrt{13}$ for the diameter. To simplify the calculation, the proof actually substitutes $1$.

Choosing points as in Lemma 9.8, we see that the circle obtained by inverse stereographic projection of the horizontal line $y=c$ passes through the north pole and $\Sigma^{-1}(0,c)$. These two points are $2/\sqrt{1+c^2}$ apart. When $|c|\le r$, the diameter of the circle is at least $2/\sqrt{1+r^2}$. The same holds for vertical lines. For a fixed chord length $d$, $\chi(D,d)$ decreases as $D$ increases, so we can substitute this lower bound for the diameter in Equation (109). The expression $4/(1+r^2)$ in the remark is exactly the square of this bound.

Substituting $r=3/2$ gives $f(3/2)=4/\sqrt{13}$, in agreement with the proof of Lemma 9.8. The value $1$ originally used in Theorem 8.1 remains valid. For a different proof that $16/13$ can be used, see the [Appendix](#appendix).

## 10. The Java coefficient for Lemma A21 in §4.7

**Original code**  `Data.java`, line 18

```java
{-2112, 1664, 456, 219, 288, 0}
```

**Suggested edit**  
Change `456` to `459` to match the formula in §4.7.

**Explanation**  
The third column of the [interpolation matrix in §4.6](https://arxiv.org/html/2301.05090v4#S4.SS6) gives the coefficient of $4^{-s/2}$
$$
\frac{792-4\cdot1944+16\cdot1350-256\cdot216+4096\cdot18}{72}=459.
$$
The coefficient in the paper is correct. Java uses $456$, so the computed value is smaller than the original expression by $3\cdot4^{-s/2}$. This smaller value is already strictly positive on the interval $[1/4,6]$ checked by the program, so the original expression is strictly positive as well. [Endpoint identity in Lean](../Paper/FivePointEnergy/Tasks/G1/Task_G1_2.lean)

## 11. The Mathematica calls in §§5.2 and 5.4

**Original code**  `LemmaL21.m`, line 115, and `LemmaL22.m`, line 187

```mathematica
PrintTheWorks[1,5,0,0,0,0,1,39];
PrintBound[kk,1,5,0,0,0,0,1];
```

**Suggested edit**  
Restore the $-25G_1$ term in both calls. Keep the v4 threshold of `39`.

```mathematica
PrintTheWorks[1,5,-25,1,0,0,1,39];
PrintBound[kk,1,5,-25,1,0,0,1];
```

**Explanation**  
Both the [2023 collected version](https://www.math.brown.edu/reschwar/Java/TBP.tar) and the [2024 installment](https://www.math.brown.edu/reschwar/Java/TBP3.tar) use `-25,1` to represent $-25G_1$. In v4 this pair of parameters is written as `0,0`, so both calls actually compute $G_5$. The paper requires $G_5^\flat=G_5-25G_1$.
For the full quintic potential, Lean has proved that [the smallest eigenvalue of the Hessian at the center exceeds $39$](../Paper/FivePointEnergy/Tasks/G2/Task_G2_2.lean) and that [the absolute values of the third-order partial derivatives are less than $45893$, while those of the fourth- through sixth-order partial derivatives are less than $75$ after scaling as in Equation (56)](../Paper/FivePointEnergy/Tasks/G2/Task_G2_3.lean).

## Appendix

**Why can we still use $16/13$ in place of $1$?**

When $r=3/2$, we have $16/13>4/\sqrt{13}$, so $16/13$ cannot serve as a uniform lower bound for the diameters of the circles cut out by the planes above. What Equation (109) ultimately estimates, however, is the distance from a point on the sphere to the convex hull of the four vertices. Estimating this distance directly allows us to retain $16/13$.

Choose any unit vector and project the points of the spherical square onto this direction. By considering separately the cases in which the maximum projection occurs on the boundary and in the interior, one can show that the maximum exceeds the largest projection of the four vertices by at most the error obtained by substituting $16/13$ into Equation (109). If the point $P$ on the sphere lies outside the convex hull, let $A$ be the point of the hull closest to it. In the direction from $A$ to $P$, the projection of $A$ is exactly the largest projection of the four vertices, and the projection of $P$ extends beyond it by precisely $\|P-A\|$. Thus the same error bound controls the distance from $P$ to the convex hull.

Lean has verified this [convex hull distance estimate](../Paper/FivePointEnergy/PaperV4/HullGeometry.lean) and applied it to the [strengthened version of Theorem 8.1](../Paper/FivePointEnergy/PaperV4/BlockMinima.lean).
