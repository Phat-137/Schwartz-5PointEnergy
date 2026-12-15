# Reading Theorems 1.1–1.3 in Lean

[Review](Review.en.md) · [Schwartz v4, page 3](https://arxiv.org/pdf/2301.05090v4#page=3) · [Lean statements](../Paper/FivePointEnergy/PaperV4/MainResults.lean#L28) · [Assembled proof](../Numerics/FivePointEnergy/PaperV4/RepositoryBridge.lean)

The final declaration `RepositoryBridge.mainTheorems` has type `Theorem11 ∧ Theorem12 ∧ Theorem13`. The symbol `∧` requires all three propositions. In the excerpts below, `def` names an expression, `Prop` means a proposition, and `:=` introduces its definition. The lowercase names `theorem11`, `theorem12` and `theorem13` denote proofs that take numerical inputs. The assembled proof supplies those inputs.

## What counts as a minimizer?

[Definition of `Minimizes`](../Paper/FivePointEnergy/Contracts/SevenGroups.lean#L30)

```lean
def Minimizes (F : ℝ → ℝ) (X : Config 5) : Prop :=
  Valid X ∧ ∀ Y : Config 5, Valid Y → energy F X ≤ energy F Y
```

| Lean expression | Mathematical meaning |
|---|---|
| `F : ℝ → ℝ` | A real-valued function of the squared chord length $u=r^2$. Here the arrow denotes a function type. |
| [`X : Config 5`](../Paper/FivePointEnergy/Geometry/Basic.lean#L23) | A map from the five labels in `Fin 5` to the [unit sphere](../Paper/SphericalGeometry/Foundation/Model.lean#L22) in three-dimensional Euclidean space. |
| [`Valid X`](../Paper/FivePointEnergy/Geometry/Basic.lean#L33) | The map is injective. All five points are distinct. |
| `∀ Y : Config 5, Valid Y →` | For every five-point tuple $Y$, if its points are distinct, the following inequality must hold. Here the arrow means implication. |
| [`energy F X ≤ energy F Y`](../Paper/FivePointEnergy/Geometry/Basic.lean#L62) | The energy of $X$ is at most that of every admissible competitor. Each sum uses $i<j$, so it counts each of the ten pairs once. |

[`Congruent X Y`](../Paper/FivePointEnergy/Geometry/Basic.lean#L36) allows an orthogonal transformation, including a reflection, and a permutation of the labels. Thus `∀ X, Minimizes F X ↔ Congruent X tbp` says both that every minimizer is congruent to the [triangular bipyramid](../Paper/FivePointEnergy/Geometry/Stereographic.lean#L230) and that every such copy minimizes. This is uniqueness up to congruence.

## Theorem 1.1 · Phase transition

[The theorem](../Paper/FivePointEnergy/PaperV4/MainResults.lean#L28) and [the predicate it uses](../Paper/FivePointEnergy/Contracts/SevenGroups.lean#L44)

```lean
def Theorem11 : Prop := ∃ s, PhaseTransitionAt s
```

```lean
def PhaseTransitionAt (sStar : ℝ) : Prop :=
  sStar ∈ Set.Ioo 15 sPlus ∧
  (∀ (s : ℝ) (X : Config 5), 0 < s → s < sStar →
    (Minimizes (riesz s) X ↔ Congruent X tbp)) ∧
  (∃ P : Config 5, Valid P ∧ isPyramid P ∧ ¬ Congruent P tbp ∧
    ∀ X : Config 5, Minimizes (riesz sStar) X ↔ Congruent X tbp ∨ Congruent X P) ∧
  (∀ s ∈ Set.Ioo sStar sPlus, ∃ P : Config 5, Valid P ∧ isPyramid P ∧
    ∀ X : Config 5, Minimizes (riesz s) X ↔ Congruent X P)
```

| Lean expression | Reading in Theorem 1.1 |
|---|---|
| `∃ s, PhaseTransitionAt s` | There exists a transition exponent. The argument is called `sStar` inside the predicate. The separate definition `PhaseTransition` uses `∃!` for unique existence. Theorem 1.1 uses `∃`, as in the paper. |
| `sStar ∈ Set.Ioo 15 sPlus` | Membership in an open interval gives $15<s_*<15_+$, with [`sPlus`](../Paper/FivePointEnergy/Geometry/Regions.lean#L66) equal to $15+25/512$. |
| `∀ (s : ℝ) (X : Config 5), 0 < s → s < sStar →` | Part 1 ranges over every exponent below the transition and above zero, and every configuration. The equivalence that follows singles out exactly the TBP class. |
| `∃ P : Config 5, Valid P ∧ isPyramid P` | Part 2 chooses a single valid square pyramid at the transition. |
| `¬ Congruent P tbp` | Negation excludes the possibility that the two named configurations represent the same class. |
| `∀ X … ↔ Congruent X tbp ∨ Congruent X P` | The disjunction lists both classes. The reverse implication makes both minimizers. The forward implication excludes a third class. |
| `∀ s ∈ Set.Ioo sStar sPlus, ∃ P …` | In part 3 the pyramid is chosen after the exponent, so its shape may vary with $s$. The open interval excludes the upper endpoint. |
| `∀ X … ↔ Congruent X P` | At each such exponent exactly one congruence class minimizes. |

The paper’s FP is a square pyramid. [`isPyramid`](../Paper/FivePointEnergy/Geometry/Regions.lean#L64) uses a positive stereographic parameter. A [proved equivalence](../Paper/FivePointEnergy/Geometry/SquarePyramid.lean#L121) identifies this family with an apex at a pole and a nondegenerate square on a latitude circle about that axis, up to relabeling.

The separate result `phaseTransitionNarrow` places the same transition in $(15+24/512,15+25/512)$. It strengthens the lower bound while retaining all three clauses. See [erratum 1](Errata.en.md) for the abstract.

## Theorem 1.2 · Negative exponents

[Lean source](../Paper/FivePointEnergy/PaperV4/MainResults.lean#L31)

```lean
def Theorem12 : Prop :=
  ∀ s ∈ Set.Ioo (-2 : ℝ) 0, ∀ X : Config 5,
    Minimizes (riesz s) X ↔ Congruent X tbp
```

`∀ s ∈ Set.Ioo (-2 : ℝ) 0` means every real exponent strictly between $-2$ and $0$. In [`riesz s`](../Paper/FivePointEnergy/Geometry/Basic.lean#L69), the negative branch gives $-u^{-s/2}=-r^{-s}$. The positive branch used in 1.1 gives $u^{-s/2}=r^{-s}$. The minus sign in 1.2 turns maximization of the sum of positive powers of distances into minimization. The final equivalence again gives exactly the TBP class.

## Theorem 1.3 · Polynomial potentials

[Lean source](../Paper/FivePointEnergy/PaperV4/MainResults.lean#L35)

```lean
def UniqueTBP (F : ℝ → ℝ) : Prop :=
  ∀ X : Config 5, Minimizes F X ↔ Congruent X tbp
```

```lean
structure Theorem13 : Prop where
  cubic : UniqueTBP (G 3)
  quartic : UniqueTBP (G 4)
  quintic : UniqueTBP (G 5)
  sextic : UniqueTBP (G 6)
  shiftedQuintic : UniqueTBP Auxiliary.g5Flat.potential
  doublySharpDecic : UniqueTBP Auxiliary.g10SharpSharp.potential
  higher : ∀ k : ℕ, 7 ≤ k → ¬ Minimizes (G k) tbp
```

`structure Theorem13 : Prop where` collects the claims into a single proposition. A proof must supply every field. The first four use [`G k`](../Paper/FivePointEnergy/Geometry/Basic.lean#L66), which evaluates to $(4-u)^k=(4-r^2)^k$. The next two use the [auxiliary potentials](../Paper/FivePointEnergy/Contracts/SevenGroups.lean#L19).

| Field | Potential uniquely minimized by TBP |
|---|---|
| `cubic`, `quartic`, `quintic`, `sextic` | $G_3,G_4,G_5,G_6$, respectively |
| `shiftedQuintic` | $G_5^\flat=G_5-25G_1$ |
| `doublySharpDecic` | $G_{10}^{\sharp\sharp}=G_{10}+28G_5+102G_2$ |

The first six fields correspond to the numbered theorem. The seventh, `higher`, includes the sentence immediately following it. Here `∀ k : ℕ, 7 ≤ k →` ranges over integers at least seven, and `¬ Minimizes (G k) tbp` says that TBP fails to minimize that energy.
