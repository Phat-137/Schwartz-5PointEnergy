module

public import FivePointEnergy.PaperV4.Energy
public import FivePointEnergy.TaskStatements.G6
import FivePointEnergy.PaperV4.BlockMinima
import FivePointEnergy.Tasks.G6.Task_G6_1
import FivePointEnergy.Tasks.G6.Task_G6_2

/-! Geometric and analytic rules of Schwartz v4, §§10.1–10.3. -/

@[expose] public section

namespace FivePointEnergy.PaperV4

open FivePointEnergy.G6 TaskStatements.G6

/-- The two initial domains, the predivision, and the norm bounds on its closed boxes. -/
theorem predivision : PredivisionAndNormBounds := Tasks.G6.Task_G6_1.proof

/-- Ingredient 1. -/
theorem ingredient1 (b : Block) (x : Configuration)
    (hb : boxWithin b omega00) (hx : Contains b x) : parametersOf x ∈ omega0 :=
  Tasks.G6.Task_G6_2.Omega00.omega00_sound b x hb hx

/-- Ingredient 2, covering the ordinary and the extended normalization domains. -/
theorem ingredient2 (b : Block) (x : Configuration)
    (hb : AlmostAcceptable b) (hr : outsideOmega b) (hx : Contains b x) :
    parametersOf x ∉ omegaStar :=
  Tasks.G6.Task_G6_2.OmegaExclusion.omegaExclusion_sound b x hb hr hx

/-- Ingredient 2 for the ordinary domain Ω of §10.2. -/
theorem ingredient2_paper (b : Block) (hb : AlmostAcceptable b) (hr : outsideOmega b) :
    ∀ x, Contains b x → parametersOf x ∉ omega := by
  rintro x hx ⟨he, hn, h12, h23, h2, h0, hbound, hy⟩
  exact ingredient2 b x hb hr hx ⟨he, hn, h12, h23, h2, h0,
    hbound.trans (by norm_num), hy⟩

/-- Ingredient 3 for the sharp potential, with the starred box intersected with Ω. -/
theorem ingredient3_sharp (b : Block) (x : Configuration)
    (hb : inUpsilon b = true) (hx : Contains b x) (hOmega : parametersOf x ∈ omega) :
    parametersOf x ∈ FivePointEnergy.upsilon :=
  Tasks.G6.Task_G6_2.Upsilon.upsilonInclusion_sound b x hb hx hOmega

/-- Ingredient 3 for the doubly sharp potential. -/
theorem ingredient3_doublySharp (b : Block) (x : Configuration)
    (hb : outsideSpecialBox b) (hx : Contains b x) :
    parametersOf x ∉ FivePointEnergy.upsilon :=
  Tasks.G6.Task_G6_2.Upsilon.upsilonExclusion_sound b x hb hx

/-- Ingredient 4. The mathematical inequality in equation (158) yields
the same margin at every point of the closed box. -/
theorem ingredient4 (p : PotentialId) (b : Block) (hMargin : EnergyLeafMargin p b)
    (x : Configuration) (hx : Contains b x) :
    energy p.potential tbp + (1 / 2^50 : ℝ) ≤
      Contracts.avatarEnergy p.potential (parametersOf x) := by
  have hb := theorem81_pointwise (contractBlock b) 10 p.coeff (parametersOf x)
    hMargin.1 ((contract_contains_iff b x).2 hx)
  rw [p.mixedPotential_eq] at hb
  have h := hMargin.2.trans hb
  simpa [cushion, Contracts.avatarEnergy] using h

/-- Ingredient 4 for every energy hybrid of (109), in the minimum-value form of §10.2. -/
theorem ingredient4_paper (B : Contracts.Block) (m : ℕ) (c : ℕ → ℕ) (hB : B.admissible)
    (hMargin : energy (Contracts.mixedPotential m c) tbp + (1 / 2^50 : ℝ) ≤
      B.minVertexEnergy (Contracts.mixedPotential m c) - B.energyError m c) :
    ∃ v, IsLeast {e : ℝ | ∃ p, B.contains p ∧
      energy (Contracts.mixedPotential m c) (avatar p) = e} v ∧
      energy (Contracts.mixedPotential m c) tbp + (1 / 2^50 : ℝ) ≤ v := by
  obtain ⟨v, hLeast, hBound⟩ := theorem81_minimum B m c hB
  exact ⟨v, hLeast, hMargin.trans hBound⟩

end FivePointEnergy.PaperV4
