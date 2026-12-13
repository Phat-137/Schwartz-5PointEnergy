# Reducing the numerical work in Schwartz’s five-point energy proof

Schwartz’s [v4 paper][paper] uses Java to subdivide regions of configuration space and bound the energy on each block. The Lean formalization proves the same energy comparisons by first ruling out whole regions analytically. Only the remaining regions need numerical certificates.

## The exterior regions · Theorems 3.12 and 3.15

Of **4,564 comparisons between a potential and a root box**, Lean settles **4,245 (93%)** analytically. A root box is a region at which the formal coverage proof starts. The same box counts separately for each potential. The percentage measures comparisons, not volume or running time.

| Potential and region | Java blocks (§10.5) | Lean root comparisons settled analytically | Terminal boxes in Lean certificates |
|---|---:|---:|---:|
| $G_4$ | 19,430,121 | 593 of 656 | 141,301 |
| $G_5^\flat$ | 56,673,218 | 593 of 656 | 236,086 |
| $G_6$ | 47,269,653 | 593 of 656 | 192,267 |
| $G_{10}^\sharp$ | 193,528,137 | 593 of 656 | 165,700 |
| $G_3$, ordinary region | 16,646,301 | 593 of 656 | 219,458 |
| $G_3$, extended region | 1,132,513 | 1,280 of 1,280 | 0 |
| $G_{10}^{\sharp\sharp}$ on $\Upsilon$ | 1,619,236 | All 4 reduced to one planar problem | 58 |
| **Total** | **336,299,179** | **4,245 of 4,564** | **954,870** |

The four boxes reduced to a planar problem still need a certificate, counted once. The two implementations use different partitions and different tests per box, so the counts do not give a speedup factor.

**Eliminating whole regions.** For each pair of points, put $u=4-\|p_i-p_j\|^2$. Bounds on the sums of $u$ and $u^2$ over all ten pairs constrain the total energy. For the cubic potential, [a tangent bound][pair] treats the pair containing the north pole and the first point separately and bounds the other nine terms by a common tangent. As soon as the first planar coordinate satisfies $x_0\ge19/10$, the lower bound exceeds the triangular bipyramid’s energy of $51$. This covers the entire extension $2\le x_0\le4$, including its shared boundary.

**Reducing seven variables to two.** For $G_{10}^{\sharp\sharp}$, the two diagonal contributions are nonnegative. For the other eight pairs, [geometric bounds][pair-compression] control the deviations from a model depending only on two sums of opposite vertex heights. Checking [58 closed rectangles][two] in $[0,5/12]\times[0,3/4]$ proves that the energy throughout $\Upsilon$ exceeds $14{,}363$, against $14{,}361$ for the triangular bipyramid.

## The critical region · Theorem 3.9

Java subdivides two spatial coordinates and the exponent $s$, producing **14,502 three-dimensional blocks**. Lean checks **2,876 planar boxes** directly and obtains another 1,316 by symmetry. At each spatial vertex, the scaled energy difference is a difference of two convex functions of $s/2$. [Secant bounds][secant] at the endpoints and midpoint control the entire exponent interval. Lemma 7.6 then extends the vertex bounds to the whole spatial box.

## What Lean checks

External search supplies partitions and rational weights. Lean verifies that the closed boxes cover the required domain and that each bound is strict. On difficult boxes, [nonnegative combinations of valid inequalities][dual] give a lower bound, with any residual terms bounded by rational intervals. A [shared checker][sparse] accumulates only nonzero terms. When one certificate proves the bound on a parent box, the proof can omit its entire subtree.

The analytical proof uses the resulting theorems as inputs. Its steps can be checked independently of the numerical search. The counts above refer to [revision 36cab2c][repo], including [the shared checker migration][pr383] and [the three revised proof trees][pr384].

[paper]: https://arxiv.org/html/2301.05090v4
[pair]: https://github.com/Phat-137/Schwartz-5PointEnergy/blob/36cab2c2bf4d80048254f0ce8220b9ab4d4fd63a/FivePointEnergy/Tasks/G6/PairTangent.lean
[pair-compression]: https://github.com/Phat-137/Schwartz-5PointEnergy/blob/36cab2c2bf4d80048254f0ce8220b9ab4d4fd63a/FivePointEnergy/Tasks/G6/Batches/g10SharpSharp_root0_0023131/PairCompression.lean
[two]: https://github.com/Phat-137/Schwartz-5PointEnergy/blob/36cab2c2bf4d80048254f0ce8220b9ab4d4fd63a/FivePointEnergy/Tasks/G6/Batches/g10SharpSharp_root0_0023131/TwoVariables.lean
[secant]: https://github.com/Phat-137/Schwartz-5PointEnergy/blob/36cab2c2bf4d80048254f0ce8220b9ab4d4fd63a/FivePointEnergy/Tasks/G4/Task_G4_4/Secant.lean
[dual]: https://github.com/Phat-137/Schwartz-5PointEnergy/blob/36cab2c2bf4d80048254f0ce8220b9ab4d4fd63a/FivePointEnergy/Tasks/G6/GeometryDual/Dual.lean
[sparse]: https://github.com/Phat-137/Schwartz-5PointEnergy/blob/36cab2c2bf4d80048254f0ce8220b9ab4d4fd63a/FivePointEnergy/Tasks/G6/GeometryDual/SparseAccumulator.lean
[repo]: https://github.com/Phat-137/Schwartz-5PointEnergy/tree/36cab2c2bf4d80048254f0ce8220b9ab4d4fd63a
[pr383]: https://github.com/Phat-137/Schwartz-5PointEnergy/pull/383
[pr384]: https://github.com/Phat-137/Schwartz-5PointEnergy/pull/384
