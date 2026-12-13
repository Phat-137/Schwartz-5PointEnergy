module

public import FivePointEnergy.Tasks.G3.PaperCube
import FivePointEnergy.Tasks.G3.Task_G3_1

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open TaskStatements.G3
open Tasks.G3.PaperCube (UnitInterval width height signed)

/-- B41 in scalar coordinates, shared by B42 and B43. -/
theorem lemma610_from_bounds {positive : Bool} {x h l u : ℝ}
    (hx : 416 / 512 ≤ x) (hx' : x ≤ 498 / 512) (hh : 0 ≤ h) (hh' : h ≤ 16 / 512)
    (hl : -465 / 512 ≤ l) (hl' : l ≤ -348 / 512) (hu : 348 / 512 ≤ u) (hu' : u ≤ 465 / 512)
    (hoff : 0 ≤ signed positive (l+u)) :
    ∃ a b c d : ℝ, a ∈ UnitInterval ∧ b ∈ UnitInterval ∧ c ∈ UnitInterval ∧ d ∈ UnitInterval ∧
      height a = (u-l)/2 ∧ width b = x ∧ signed positive (59*c/512) = (u+l)/2 ∧ 16*d/512 = h := by
  let p : Parameters := ![plane x h, plane 0 l, plane (-x) h, plane 0 u]
  let σ : ℝ := if positive then 1 else -1
  have hp : p ∈ horizontalBox :=
    ⟨x, h, l, u, ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩,
      ⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, rfl⟩
  have hsign : σ = 1 ∨ σ = -1 := by cases positive <;> simp [σ]
  have hsgn : 0 ≤ σ * (p 1 1 + p 3 1) := by
    cases positive <;> simpa [σ, signed, p, plane] using hoff
  obtain ⟨a, ha, b, hb, c, hc, d, hd, hchart⟩ := Tasks.G3.Task_G3_1.vertical_parameterization
    hp (by simpa [p, plane] using hh) σ hsign hsgn
  have e₀ := congrArg (fun q : Parameters => q 0 0) hchart
  have e₁ := congrArg (fun q : Parameters => q 1 1) hchart
  have e₂ := congrArg (fun q : Parameters => q 3 1) hchart
  have e₃ := congrArg (fun q : Parameters => q 0 1) hchart
  simp [p, verticalCoordinates, lerp512, plane] at e₀ e₁ e₂ e₃
  refine ⟨a,b,c,d,ha,hb,hc,hd, ?_, ?_, ?_, ?_⟩
  · unfold height
    linarith
  · unfold width
    linarith
  · cases positive <;> simp [σ, signed] at e₁ e₂ ⊢ <;> linarith
  · linarith

end FivePointEnergy.PaperV4
