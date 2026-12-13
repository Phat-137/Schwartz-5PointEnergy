module

public import FivePointEnergy.Tasks.G6.GeometryDual.Cubic

@[expose] public section
namespace FivePointEnergy.G6.GeometryDual.PairSquare

open FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual.Cubic

private theorem coord_norm_sq (x : Configuration) (i : Fin 4) :
    coord x i 0 ^ 2 + coord x i 1 ^ 2 + coord x i 2 ^ 2 = 1 := by
  have h := congrArg (· ^ 2) (SphericalGeometry.sphere_norm (avatar (parametersOf x) i.castSucc))
  rw [EuclideanSpace.norm_sq_eq] at h
  simpa [coord, Fin.sum_univ_three, Real.norm_eq_abs, sq_abs] using h

/-- The chord base on two unit vectors is the squared norm of their sum. -/
theorem pair_sum_sq (x : Configuration) (i j : Fin 4) :
    chordBase x i.castSucc j.castSucc =
      (coord x i 0 + coord x j 0) ^ 2 + (coord x i 1 + coord x j 1) ^ 2 +
        (coord x i 2 + coord x j 2) ^ 2 := by
  have h := pair_eq x i j
  unfold product at h
  linarith only [h, coord_norm_sq x i, coord_norm_sq x j]

/-- A supporting affine function for the squared norm of the pair sum. -/
theorem tangent (x : Configuration) (i j : Fin 4) (t₀ t₁ t₂ : ℝ) :
    -(t₀ ^ 2 + t₁ ^ 2 + t₂ ^ 2) ≤
      chordBase x i.castSucc j.castSucc -
        2 * t₀ * (coord x i 0 + coord x j 0) -
        2 * t₁ * (coord x i 1 + coord x j 1) -
        2 * t₂ * (coord x i 2 + coord x j 2) := by
  rw [pair_sum_sq]
  linarith only [sq_nonneg (coord x i 0 + coord x j 0 - t₀),
    sq_nonneg (coord x i 1 + coord x j 1 - t₁),
    sq_nonneg (coord x i 2 + coord x j 2 - t₂)]

end FivePointEnergy.G6.GeometryDual.PairSquare
