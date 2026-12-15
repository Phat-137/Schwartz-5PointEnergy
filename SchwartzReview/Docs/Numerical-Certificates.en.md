# Reducing the numerical work in Schwartz’s five-point energy proof

Schwartz’s [v4 paper][paper] uses Java to subdivide regions of configuration space and bound the energy on each block. In the exterior calculation, a single inequality can exclude all configurations on one side of a coordinate threshold. In the critical region, convexity controls a continuous interval of Riesz exponents at once. Both reductions leave smaller domains on which Lean checks explicit subdivisions.

## The exterior regions · Theorems 3.12 and 3.15

Of **4,564 comparisons between a potential and a root box**, Lean settles **4,245 (93%)** analytically. A root box is a region at which the formal coverage proof starts. The same box counts separately for each potential. The percentage refers to this count of potential–box pairs.

| Potential and region | Java blocks (§10.5) | Lean root comparisons settled analytically | Terminal boxes in Lean certificates |
|---|---:|---:|---:|
| $G_4$ | 19,430,121 | 593 of 656 | 141,301 |
| $G_5^\flat$ | 56,673,218 | 593 of 656 | 236,086 |
| $G_6$ | 47,269,653 | 593 of 656 | 192,267 |
| $G_{10}^\sharp$ | 193,528,137 | 593 of 656 | 165,700 |
| $G_3$, ordinary region | 16,646,301 | 593 of 656 | 219,458 |
| $G_3$, extended region | 1,132,513 | 1,280 of 1,280 | 0 |
| $G_{10}^{\sharp\sharp}$ on $\Upsilon$ | 1,619,236 | 0 of 4 (one shared planar proof) | 58 |
| **Total** | **336,299,179** | **4,245 of 4,564** | **954,870** |

The four boxes reduced to a planar problem still need a certificate, counted once. The two implementations use different partitions and different tests per box, so the counts do not give a speedup factor.

### Which boxes require subdivision?

After stereographic projection and rotation, the first planar point has coordinates $(x_0,0)$. The other three points contribute six coordinates. The fifth point is the north pole. For each of the five ordinary comparisons, the [regional proof][regional] starts from the same 656 boxes in these seven coordinates.

The initial tests use the normalization conditions. For example, the first planar point must have maximal norm. If a second point’s minimum possible norm exceeds the maximum possible value of $x_0$, the entire box is excluded. Equality leaves a possible boundary configuration. The remaining tests bound the energy of every configuration in a box, often using only a few of its coordinates.

The [hemisphere argument][hemisphere-energy] illustrates how much geometry a single test can capture. For unit vectors $p_i$, write

$$
u_{ij}=4-\lVert p_i-p_j\rVert^2=2+2p_i\cdot p_j,\qquad
S=\sum_i p_i,\qquad M=\sum_i p_i p_i^{\mathsf T}.
$$

The first two moments of the ten values $u_{ij}$ satisfy

$$
E_1=\sum_{i<j}u_{ij}=15+\lVert S\rVert^2,\qquad
E_2=\sum_{i<j}u_{ij}^2=10+4\lVert S\rVert^2+2\lVert M\rVert_F^2.
$$

If all points lie in a closed hemisphere, take its inward axis as the vertical and put $v=\sum_i z_i^2$. Since $0\le z_i\le1$, we have $\lVert S\rVert^2\ge(\sum_i z_i)^2\ge v^2$. The other two diagonal entries of $M$ sum to $5-v$, so [the squared Frobenius norm][hemisphere-moment] is at least $v^2+(5-v)^2/2$.

For the cubic, $u^3\ge4u^2-4u$ follows from $u(u-2)^2\ge0$. Summing and inserting the two bounds gives

$$
E_3\ge4E_2-4E_1\ge24v^2-40v+80
=24(v-5/6)^2+190/3>51.
$$

Here 51 is the energy of the triangular bipyramid (TBP). The same argument with a different quadratic minorant for each potential disposes of the entire upper region $B_+$, including its boundary. Together the regional tests settle 593 of the 656 boxes per potential. Of the 63 remaining boxes, 7 lie in $A$ and 56 in $B_-$.

### A single bound for the cubic extension

The pair formed by the first point and the north pole has base $u_0=4-4/(1+x_0^2)$. On $x_0\ge c$ this gives $u_0\ge a=4-4/(1+c^2)$. For a convex potential $P$ in the variable $u$, take a tangent at $b\le a$ with $P'(b)\ge0$. The nine other terms lie above that tangent. For the distinguished pair the excess over the tangent is increasing on $[a,4]$, so we can retain at least its value at $a$. Using $E_1\ge15$ gives

$$
E_P\ge P(a)+9P(b)+P'(b)(15-a-9b).
$$

For $P(u)=u^3$, the [Lean proof][pair] takes $b=4/3$ and $c=19/10$, hence $a=1444/461$. The bound is

$$
\frac{15095608240}{293916543}
=51+\frac{105864547}{293916543}.
$$

Thus all 1,280 boxes of the extension $2\le x_0\le4$ satisfy the strict comparison. When a box straddles the cutoff, the proof uses the same bound on $x_0\ge c$ and a certificate on $x_0\le c$. Both include the shared face.

For the sextic and sharp decic, the [second-moment proof][second] uses $E_2\ge27$ and tangents to $y\mapsto P(\sqrt y)$ at $y=(3/2)^2$. This lowers the respective cutoffs from $23/16$ to $43/32$ and from $5/4$ to $39/32$. The shifted quintic uses the signed slope $5b^4-25$ in the first-moment calculation.

### Certifying a box that survives the regional tests

Independent interval bounds for the ten pair energies may admit combinations that no five points can realize simultaneously. The [shared rules][rules] retain the relations between the pairs. They use 50 quantities, comprising ten chord bases, ten energy terms, twelve spherical coordinates and eighteen coordinate products. For example, if $x\ge l$ and $y\ge m$, expanding $(x-l)(y-m)\ge0$ gives the linear constraint $xy\ge mx+ly-lm$ when $xy$ has its own entry.

Write $z$ for the vector of quantities, $\ell_i\le z_i\le h_i$ for their bounds and $a_j\cdot z\ge b_j$ for the available constraints. An external search chooses tangent points and nonnegative rational weights $\lambda_j$. For the energy $c\cdot z$, the [dual bound][dual] reads

$$
r=c-\sum_j\lambda_j a_j,\qquad
c\cdot z\ge\sum_j\lambda_j b_j+\sum_i\min(r_i\ell_i,r_i h_i).
$$

The last sum accounts for every coefficient that the weighted constraints leave unmatched. A positive residual uses the lower endpoint and a negative one uses the upper endpoint. Lean reconstructs the constraints from the box and the submitted rational data, checks their hypotheses and the weight signs, and compares the resulting rational bound with the TBP value. Any weights that give a strict inequality suffice. The search need not certify optimality.

The two revisions below affect different parts of the calculation.

* [PR 383][pr383] replaced repeated constraint formulas in 58 root boxes with shared rules. The [sparse accumulator][sparse] skips zero coefficients and proves that the result agrees with the full sum.
* [PR 384][pr384] changed the subdivisions for cubic roots `1023120` and `1133120` and sharp decic root `0023131`. A witness valid on an ancestor box replaces every check below that node. The covering proof still has to establish the inequality on the original closed root.

### The doubly sharp decic on the competition region

For $P(u)=u^{10}+28u^5+102u^2$, the two diagonal pairs contribute nonnegative energy. The remaining eight pairs consist of four sides and four chords to the pole. Write $p=-(z_0+z_2)$ and $q=-(z_1+z_3)$ for the negative sums of opposite heights. The [geometric comparison][pair-compression] bounds the eight terms from below by

$$
H(p,q)=4P(2+pq/2)+2P(2-p)+2P(2-q).
$$

The two pole-pair bounds follow by convexity. For the four sides, the proof controls the horizontal displacement and the differences within each pair of heights. This step justifies using the model even when opposite heights differ.

The [planar calculation][two] covers $[0,5/12]\times[0,3/4]$ by 58 closed rectangles. On each rectangle it replaces each occurrence of $P$ by its tangent at the argument corresponding to the rectangle’s center. The resulting expression has the form $A+Bp+Cq+Dpq$. It is affine in each variable separately, so its minimum occurs at a corner. All four corner bounds exceed 14,363 on every rectangle. The [full comparison][g610] therefore gives a margin greater than two over the TBP value of 14,361 throughout $\Upsilon$.

## The critical region · Theorem 3.9

Write $\Theta(s,x,y)$ for the Riesz energy of the axis configuration minus the TBP energy. Java subdivides $(s,x,y)$ into 14,502 blocks and uses the eight vertex values and the second derivative bounds of Lemma 7.6. Lean keeps the spatial part of that estimate and treats the exponent by convexity.

At a fixed spatial vertex put $v=s/2$. Multiplying by $2^v$ gives

$$
2^v\Theta=P(v)-N(v),\qquad
N(v)=6+3(2/3)^v+(1/2)^v.
$$

Here $P$ sums $(2/r_{ij}^2)^v$ over the ten chords of the configuration. Both $P$ and $N$ are convex in $v$. Let $v_0,v_1,v_2$ be the left endpoint, midpoint and right endpoint, and write $P_i=P(v_i)$ and $N_i=N(v_i)$. On the left half, the secant of $N$ through the left endpoint and midpoint lies above $N$. Extending the right secant of $P$ to the left gives a lower bound for $P$. The difference of these lines takes its minimum at an endpoint. Reversing the halves gives the [bound over the whole interval][secant]

$$
2^v\Theta\ge\min\{2P_1-P_2-N_0,\ P_1-N_1,\ 2P_1-P_0-N_2\}.
$$

Lean encloses the powers by [outward-rounded dyadic bounds][dyadic]. For a spatial square of side $h$, each of the four vertex bounds must exceed $2^{v_2}h^2$. Dividing by $2^v$ then gives $\Theta>h^2$ at the vertices for every exponent in the band. At fixed $s$, Lemma 7.6 costs at most $h^2$ across the square, leaving a strict positive margin everywhere.

| Exponent range | Spatial domain | Explicit leaves |
|---|---|---:|
| $[13,15]$, split at $57/4$ and $59/4$ | [Full square][g44] $[43/64,1]^2$ | 1,342 |
| $[15,15+25/512]$ | [Outside the critical square][g49] $[55/64,56/64]^2$ within the full square | 1,534 |

The trees contain 2,876 explicit planar leaves. The identity $\Theta(s,x,y)=\Theta(s,y,x)$ supplies 1,316 further leaf positions by reflection within those trees. The upper band also uses this symmetry to cover the transposed exterior regions.

## Verification record

The analytical proof uses the resulting theorems as inputs. Its steps can be checked independently of the numerical search. The counts above refer to [revision 36cab2c][repo], including [the shared checker migration][pr383] and [the three revised proof trees][pr384].

The [complete source build](https://github.com/Phat-137/Schwartz-5PointEnergy/actions/runs/49533644513) verified the assembled results at [revision a64c91f](https://github.com/Phat-137/Schwartz-5PointEnergy/tree/a64c91ff4c62557972656df4e20f141b5b3ef8ff). The Lean source links in this report point to the corresponding modules in the review edition. See [Independent verification](Independent-Verification.en.md) for the measured time, memory use and instructions for reproducing the run.

[paper]: https://arxiv.org/html/2301.05090v4
[pair]: ../Numerics/FivePointEnergy/Tasks/G6/PairTangent.lean
[pair-compression]: ../Numerics/FivePointEnergy/Tasks/G6/Batches/g10SharpSharp_root0_0023131/PairCompression.lean
[two]: ../Numerics/FivePointEnergy/Tasks/G6/Batches/g10SharpSharp_root0_0023131/TwoVariables.lean
[secant]: ../Numerics/FivePointEnergy/Tasks/G4/Task_G4_4/Secant.lean
[dual]: ../Numerics/FivePointEnergy/Tasks/G6/GeometryDual/Dual.lean
[sparse]: ../Numerics/FivePointEnergy/Tasks/G6/GeometryDual/SparseAccumulator.lean
[repo]: https://github.com/Phat-137/Schwartz-5PointEnergy/tree/36cab2c2bf4d80048254f0ce8220b9ab4d4fd63a
[pr383]: https://github.com/Phat-137/Schwartz-5PointEnergy/pull/383
[pr384]: https://github.com/Phat-137/Schwartz-5PointEnergy/pull/384
[regional]: ../Numerics/FivePointEnergy/Tasks/G6/Regional.lean
[hemisphere-energy]: ../Numerics/FivePointEnergy/Tasks/G6/HemisphereEnergy.lean
[hemisphere-moment]: ../Numerics/FivePointEnergy/Tasks/G6/HemisphereMoment.lean
[second]: ../Numerics/FivePointEnergy/Tasks/G6/SecondMomentTail.lean
[rules]: ../Numerics/FivePointEnergy/Tasks/G6/GeometryDual/RuleCertificate.lean
[dyadic]: ../Numerics/FivePointEnergy/Tasks/G4/Task_G4_4/DyadicPower.lean
[g44]: ../Numerics/FivePointEnergy/Tasks/G4/Task_G4_4.lean
[g49]: ../Numerics/FivePointEnergy/Tasks/G4/Task_G4_9.lean
[g610]: ../Numerics/FivePointEnergy/Tasks/G6/Task_G6_10.lean
