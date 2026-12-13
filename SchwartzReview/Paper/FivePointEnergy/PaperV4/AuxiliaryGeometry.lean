module

public import FivePointEnergy.TaskStatements.G0
import FivePointEnergy.Tasks.G0.Task_G0_1
import SphericalGeometry.Foundation.Coordinates
import Mathlib.Tactic.FinCases

@[expose] public section

noncomputable section

open scoped InnerProductSpace BigOperators

namespace FivePointEnergy.PaperV4

open Contracts
open SphericalGeometry (vec3 norm_sq_vec3)

def tetrahedronCoordinates : Fin 4 → E3 :=
  let r := Real.sqrt 3 / 3
  ![vec3 r r r, vec3 r (-r) (-r), vec3 (-r) r (-r), vec3 (-r) (-r) r]

private theorem tetrahedron_scale_sq : (Real.sqrt 3 / 3) ^ 2 = (1 : ℝ) / 3 := by
  nlinarith [Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 3)]

/-- Four explicit unit vectors at the corners of a regular tetrahedron. -/
def regularTetrahedron : Config 4 := fun i =>
  ⟨tetrahedronCoordinates i, by
    rw [Metric.mem_sphere, dist_zero_right]
    have hn : ‖tetrahedronCoordinates i‖ ^ 2 = (1 : ℝ) ^ 2 := by
      fin_cases i <;> dsimp [tetrahedronCoordinates] <;>
        rw [norm_sq_vec3] <;> simp only [neg_sq, tetrahedron_scale_sq] <;> norm_num
    exact (sq_eq_sq₀ (norm_nonneg _) zero_le_one).mp hn⟩

theorem tetrahedron_inner (i j : Fin 4) (h : i ≠ j) :
    ⟪(regularTetrahedron i : E3), (regularTetrahedron j : E3)⟫_ℝ = -1 / 3 := by
  change ⟪tetrahedronCoordinates i, tetrahedronCoordinates j⟫_ℝ = -1 / 3
  rw [PiLp.inner_apply]
  fin_cases i <;> fin_cases j
  all_goals first
    | exact (h rfl).elim
    | norm_num [tetrahedronCoordinates, Fin.sum_univ_succ, RCLike.inner_apply,
        ← pow_two, tetrahedron_scale_sq]

theorem tetrahedron_valid : Valid regularTetrahedron := by
  intro i j heq
  by_contra hne
  have h := tetrahedron_inner i j hne
  rw [heq, real_inner_self_eq_norm_sq, SphericalGeometry.sphere_norm] at h
  norm_num at h

/-- The four-point cubic bound used in §3.7 is attained by the regular tetrahedron. -/
theorem tetrahedron_cubic_minimum :
    energy (G 3) regularTetrahedron = 128 / 9 ∧
      ∀ X : Config 4, energy (G 3) regularTetrahedron ≤ energy (G 3) X := by
  have h := Tasks.G0.Task_G0_1.proof
  have he := (h.fourPointEquality 3 regularTetrahedron (by decide)).mpr tetrahedron_inner
  refine ⟨he.trans (by norm_num), fun X => ?_⟩
  rw [he]
  exact h.fourPointLower 3 X (by decide)

/-- The linear potential has exactly the valid zero-centroid configurations
as its five-point minimizers. -/
theorem minimizes_G1_iff_zero_centroid (X : Config 5) :
    Minimizes (G 1) X ↔ Valid X ∧ ∑ i, (X i : E3) = 0 := by
  have htbp : energy (G 1) tbp = 15 := by
    rw [energy_tbp]
    norm_num [G]
  constructor
  · rintro ⟨hX, hmin⟩
    have h := hmin tbp tbp_valid
    rw [energy_G1_eq, htbp] at h
    norm_num at h
    exact ⟨hX, h⟩
  · rintro ⟨hX, hz⟩
    refine ⟨hX, fun Y _ => ?_⟩
    rw [energy_G1_eq, energy_G1_eq, hz, norm_zero]
    nlinarith [sq_nonneg ‖∑ i, (Y i : E3)‖]

end FivePointEnergy.PaperV4
