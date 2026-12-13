module

public import FivePointEnergy.Tasks.G6.FrameDeterminantBounds
public import FivePointEnergy.Tasks.G6.LocalNormalForm.ShapeBox
import all FivePointEnergy.Tasks.G6.LocalNormalForm
import all FivePointEnergy.Tasks.G6.LocalNormalForm.Reference
import all FivePointEnergy.Tasks.G6.LocalNormalForm.ShapeBox
public import FivePointEnergy.Tasks.G6.GroupedOppositeBound
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
public import FivePointEnergy.Tasks.G6.TightFlatFrame
public import FivePointEnergy.Tasks.G6.TightFrameReplay
import all FivePointEnergy.Tasks.G6.TightFrameReplay
public import FivePointEnergy.Tasks.G6.DiskClip
public import FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay
public import FivePointEnergy.Tasks.G6.RectangularExclusion
public import FivePointEnergy.Tasks.G6.Regional
public import FivePointEnergy.Tasks.G6.Task_G6_2.Upsilon
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! Cross-potential closed-box replay combining grouped moments, disk clipping,
competing-region exclusion, local analytic cubes, perturbed TBP frames, and
projected frame-determinant bounds. -/

open scoped InnerProductSpace

@[expose] public section

namespace FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023020.ShapeReplay

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.Tasks.G6
open FivePointEnergy.Tasks.G6.LocalNormalForm
open FivePointEnergy.Tasks.G6.PairBatches

def ratTangentCofactor : ℕ → ℚ → ℚ → ℚ
  | 0, _, _ => 1
  | n + 1, t, u => u * ratTangentCofactor n t u + ((n : ℚ) + 2) * t ^ (n + 1)

private theorem ratTangentCofactor_cast (n : ℕ) (t u : ℚ) :
    (ratTangentCofactor n t u : ℝ) = tangentCofactor n t u := by
  induction n with
  | zero => simp [ratTangentCofactor, tangentCofactor]
  | succ n ih =>
    simp [ratTangentCofactor, tangentCofactor, ih]

def ratPotentialCofactor (p : PotentialId) (t u : ℚ) : ℚ :=
  match p with
  | .g3 => ratTangentCofactor 1 t u
  | .g4 => ratTangentCofactor 2 t u
  | .g5Flat => ratTangentCofactor 3 t u
  | .g6 => ratTangentCofactor 4 t u
  | .g10Sharp => ratTangentCofactor 8 t u + 13 * ratTangentCofactor 3 t u + 68
  | .g10SharpSharp => ratTangentCofactor 8 t u + 28 * ratTangentCofactor 3 t u + 102

private theorem ratPotentialCofactor_cast (p : PotentialId) (t u : ℚ) :
    (ratPotentialCofactor p t u : ℝ) = potentialCofactor p t u := by
  cases p <;> simp [ratPotentialCofactor, potentialCofactor, ratTangentCofactor_cast]

def ratSlope (p : PotentialId) (b : ℚ) : ℚ :=
  match p with
  | .g3 => 3 * b ^ 2
  | .g4 => 4 * b ^ 3
  | .g5Flat => 5 * b ^ 4 - 25
  | .g6 => 6 * b ^ 5
  | .g10Sharp => 10 * b ^ 9 + 65 * b ^ 4 + 136 * b
  | .g10SharpSharp => 10 * b ^ 9 + 140 * b ^ 4 + 204 * b

private theorem ratSlope_cast (p : PotentialId) (b : ℚ) :
    (ratSlope p b : ℝ) = PairTangent.slope p b := by
  cases p <;> simp [ratSlope, PairTangent.slope]

def quadCoeffs (p : PotentialId) (b : Block) (F η : ℚ) : ℚ × ℚ × ℚ :=
  let r := ringLower b
  let c := crossLower b
  let k₁ := ratPotentialCofactor p 1 r
  let k₂ := ratPotentialCofactor p 2 c
  let Q := ringCentroidUpper b
  let Z := axialUpper b
  let s₀ := ratSlope p 0
  let s₁ := ratSlope p 1
  (4 * s₀ + 8 * k₂ * F,
   s₁ + k₁ * (4 * (1 - η) * F - Q),
   8 * k₂ * (halfLengthSqBounds b).1 - 3 * max 0 (k₁ * (4 * (η⁻¹ - 1) * Z + Q) - s₁))

private theorem quadCoeffs_cast (p : PotentialId) (b : Block) (F η : ℚ) :
    let c := quadCoeffs p b F η
    (c.1 : ℝ) = shapeA p (crossLower b) F ∧
    (c.2.1 : ℝ) = shapeC p (ringLower b) F (ringCentroidUpper b) η ∧
    (c.2.2 : ℝ) = shapeD p (ringLower b) (crossLower b) (halfLengthSqBounds b).1
      (axialUpper b) (ringCentroidUpper b) η := by
  dsimp only [quadCoeffs]
  refine ⟨?_, ?_, ?_⟩
  · simp [shapeA, ratPotentialCofactor_cast, ratSlope_cast]
  · simp [shapeC, ratPotentialCofactor_cast, ratSlope_cast]
  · simp [shapeD, ratPotentialCofactor_cast, ratSlope_cast]

private theorem no_zero_shape_all (p : PotentialId) {b : Block} {x : Configuration}
    (hx : Contains b x) (hd : parametersOf x ∈ p.domain)
    (hs₀ : 0 < (b 0).xlo) (hs₁ : (b 1).yhi < 0) (hs₃ : 0 < (b 3).ylo)
    {s : PoleAxis (point x 0) (point x 2)} {w : E3} {d : ℝ}
    (hc : point x 1 + point x 3 + point x 4 = w + d • s.direction) :
    ‖s.midpoint‖ ≠ 0 ∨ ‖w‖ ≠ 0 ∨ dotSquareSum (point x 1) (point x 3) (point x 4) s.direction ≠ 0 := by
  have hdΩ := Task_G6_4.domain_subset_omegaStar p hd
  obtain ⟨_, _, _, _, _, _, _, hz⟩ := hdΩ
  have hpar := from_cubeCoordinates (show (x 0).2 = 0 from hz)
  have hsigns : 0 < cubeCoordinates x 0 ∧ cubeCoordinates x 2 < 0 ∧ 0 < cubeCoordinates x 6 :=
    ⟨(Rat.cast_pos.mpr hs₀).trans_le (hx 0).1,
      (hx 1).2.2.2.trans_lt (Rat.cast_lt_zero.mpr hs₁),
      (Rat.cast_pos.mpr hs₃).trans_le (hx 3).2.2.1⟩
  have hc₀ := @eq_center_of_zero_shape (cubeCoordinates x) hsigns
  rw [hpar] at hc₀
  by_contra! he
  have hp := hc₀ hc he.1 he.2.1 he.2.2
  exact outside_local_of_domain p hd ⟨tbpCenter, fun _ => by simp, by simpa only [hp] using hpar⟩

def checkShapeAll (p : PotentialId) (b : Block) (φ η : ℚ) : Bool :=
  let F := boxFrame b φ
  let c := quadCoeffs p b F η
  let s₂ := ratSlope p 2
  decide (0 < (b 0).xlo ∧ (b 1).yhi < 0 ∧ 0 < (b 3).ylo ∧
    0 < (halfLengthSqBounds b).1 ∧ 0 < referenceAxisGap b ∧
    0 < φ ∧ φ ≤ 1 ∧ 0 < η ∧ η ≤ 1 ∧ 0 ≤ ringLower b ∧ 0 ≤ crossLower b ∧
    0 < c.1 ∧ 0 < c.2.2 ∧ (2 * s₂) ^ 2 < c.1 * c.2.1)

theorem checkShapeAll_sound {p : PotentialId} {b : Block} {φ η : ℚ}
    (h : checkShapeAll p b φ η = true) : StrictOnBlock p b := by
  obtain ⟨h₀,h₁,h₃,hR,hgap,hφ,hφ₁,hη,hη₁,hr,hc,hA,hD,hAC⟩ := of_decide_eq_true h
  intro x hx hd
  have ha := point_unit x 0
  have hb := point_unit x 2
  have hne : point x 0 ≠ point x 2 := by
    intro heq
    have hp := (base_mem hx 0 2).2
    have hbase : base (point x 0) (point x 2) = 4 := by
      rw [← heq, base, real_inner_self_eq_norm_sq, ha]; norm_num
    rw [hbase] at hp
    have hh : (0 : ℝ) < (halfLengthSqBounds b).1 := Rat.cast_pos.mpr hR
    simp only [halfLengthSqBounds, Rat.cast_sub, Rat.cast_div, Rat.cast_ofNat] at hh
    linarith only [hp, hh]
  let s := PoleAxis.ofUnit ha hb hne
  let v := point x 1 + point x 3 + point x 4
  let d := ⟪v, s.direction⟫_ℝ
  let w := v - d • s.direction
  have hcen := centroid_decomposition v s.direction s.direction_unit
  have hE := referenceAxisError_sound (s := s) hx hgap.le (halfLengthSq_mem hx s).2
  have hM := referenceRingError_sound hx
  have hnorth : point x 4 = (northPole : E3) := rfl
  have hframe (u : E3) (hu : ⟪u, s.direction⟫_ℝ = 0) :
      (boxFrame b φ : ℝ) * ‖u‖ ^ 2 ≤ dotSquareSum (point x 1) (point x 3) (point x 4) u := by
    rw [hnorth]
    have hzero : ‖(northPole : E3) - northPole‖ ^ 2 = 0 := by rw [sub_self, norm_zero, zero_pow (by decide)]
    have hm : ‖point x 1 - (tbp 1 : E3)‖ ^ 2 + ‖point x 3 - (tbp 3 : E3)‖ ^ 2 +
        ‖(northPole : E3) - northPole‖ ^ 2 ≤ (referenceRingError b : ℝ) := by
      rw [hzero, add_zero]; exact hM
    have hu' : ⟪s.direction, u⟫_ℝ = 0 := by simpa only [real_inner_comm s.direction u] using hu
    have hf := ring_frame_of_perturbation tbp_reference.frame (η := (φ : ℝ))
      (Rat.cast_pos.mpr hφ) (by exact_mod_cast hφ₁) hE hm u hu'
    simpa only [boxFrame, Rat.cast_sub, Rat.cast_one, Rat.cast_mul, Rat.cast_div,
      Rat.cast_ofNat, Rat.cast_inv] using hf
  have hsh : ShapeBounds s (point x 1) (point x 3) (point x 4) w d
      (ringLower b) (crossLower b) (boxFrame b φ) (halfLengthSqBounds b).1 (axialUpper b)
      (ringCentroidUpper b) η :=
    ⟨⟨point_unit _ _,point_unit _ _,point_unit _ _⟩, hcen.1, hcen.2, hframe,
      (halfLengthSq_mem hx s).1, axial_le hx s hR, ringCentroid_le hx,
      Rat.cast_nonneg.mpr hr, ringLower_sound hx, Rat.cast_nonneg.mpr hc,
      crossLower_sound hx, Rat.cast_pos.mpr hη, by exact_mod_cast hη₁⟩
  obtain ⟨hA', hC', hD'⟩ := quadCoeffs_cast p b (boxFrame b φ) η
  have hlA : 0 < shapeA p (crossLower b) (boxFrame b φ) := hA' ▸ Rat.cast_pos.mpr hA
  have hlD : 0 < shapeD p (ringLower b) (crossLower b) (halfLengthSqBounds b).1
      (axialUpper b) (ringCentroidUpper b) η := hD' ▸ Rat.cast_pos.mpr hD
  have hs2 : ((ratSlope p 2 : ℚ) : ℝ) = PairTangent.slope p 2 := by simpa using ratSlope_cast p 2
  have hlAC : (2 * PairTangent.slope p 2) ^ 2 <
      shapeA p (crossLower b) (boxFrame b φ) *
        shapeC p (ringLower b) (boxFrame b φ) (ringCentroidUpper b) η := by
    rw [← hA', ← hC', ← hs2]
    exact_mod_cast hAC
  have hlt := groupedEnergy_gt p hsh hlA hlD hlAC (no_zero_shape_all p hx hd h₀ h₁ h₃ hcen.1)
  change energy p.potential tbp < energy p.potential (avatar (parametersOf x))
  rw [energy_eq_groupedEnergy p (avatar (parametersOf x))]
  exact hlt

def checkDetAll (p : PotentialId) (b : Block) (f η : ℚ) : Bool :=
  let c := quadCoeffs p b f η
  let s₂ := ratSlope p 2
  decide (0 < (b 0).xlo ∧ (b 1).yhi < 0 ∧ 0 < (b 3).ylo ∧
    0 < (halfLengthSqBounds b).1 ∧ 0 < η ∧ η ≤ 1 ∧ 0 ≤ ringLower b ∧ 0 ≤ crossLower b ∧
    f ≤ 3/2 ∧ f * (3 - f) ≤ FrameDeterminantBounds.lower b ∧
    0 < c.1 ∧ 0 < c.2.2 ∧ (2 * s₂) ^ 2 < c.1 * c.2.1)

theorem checkDetAll_sound {p : PotentialId} {b : Block} {f η : ℚ}
    (h : checkDetAll p b f η = true) : StrictOnBlock p b := by
  obtain ⟨h₀,h₁,h₃,hR,hη,hη₁,hr,hc,hf,hdet,hA,hD,hAC⟩ := of_decide_eq_true h
  intro x hx hd
  have ha := point_unit x 0
  have hb := point_unit x 2
  have hne : point x 0 ≠ point x 2 := by
    intro heq
    have hp := (base_mem hx 0 2).2
    have hbase : base (point x 0) (point x 2) = 4 := by
      rw [← heq, base, real_inner_self_eq_norm_sq, ha]; norm_num
    rw [hbase] at hp
    have hR' := Rat.cast_pos (K := ℝ).mpr hR
    simp only [halfLengthSqBounds, Rat.cast_sub, Rat.cast_div, Rat.cast_ofNat] at hR'
    linarith only [hp, hR']
  let s := PoleAxis.ofUnit ha hb hne
  let v := point x 1 + point x 3 + point x 4
  let d := ⟪v, s.direction⟫_ℝ
  let w := v - d • s.direction
  have hcen := centroid_decomposition v s.direction s.direction_unit
  have hsh : ShapeBounds s (point x 1) (point x 3) (point x 4) w d
      (ringLower b) (crossLower b) f (halfLengthSqBounds b).1 (axialUpper b)
      (ringCentroidUpper b) η :=
    ⟨⟨point_unit _ _,point_unit _ _,point_unit _ _⟩, hcen.1, hcen.2,
      FrameDeterminantBounds.frame_le hx s hR f hf hdet, (halfLengthSq_mem hx s).1,
      axial_le hx s hR, ringCentroid_le hx, Rat.cast_nonneg.mpr hr, ringLower_sound hx,
      Rat.cast_nonneg.mpr hc, crossLower_sound hx, Rat.cast_pos.mpr hη, by exact_mod_cast hη₁⟩
  obtain ⟨hA', hC', hD'⟩ := quadCoeffs_cast p b f η
  have hlA : 0 < shapeA p (crossLower b) f := hA' ▸ Rat.cast_pos.mpr hA
  have hlD : 0 < shapeD p (ringLower b) (crossLower b) (halfLengthSqBounds b).1
      (axialUpper b) (ringCentroidUpper b) η := hD' ▸ Rat.cast_pos.mpr hD
  have hs2 : ((ratSlope p 2 : ℚ) : ℝ) = PairTangent.slope p 2 := by simpa using ratSlope_cast p 2
  have hlAC : (2 * PairTangent.slope p 2) ^ 2 <
      shapeA p (crossLower b) f * shapeC p (ringLower b) f (ringCentroidUpper b) η := by
    rw [← hA', ← hC', ← hs2]
    exact_mod_cast hAC
  have hlt := groupedEnergy_gt p hsh hlA hlD hlAC (no_zero_shape_all p hx hd h₀ h₁ h₃ hcen.1)
  change energy p.potential tbp < energy p.potential (avatar (parametersOf x))
  rw [energy_eq_groupedEnergy p (avatar (parametersOf x))]
  exact hlt


section CoupledGrouped

open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
  (Interval mulBounds mulBounds_mem chord_base_eq_dot residualQ residual_le
    slopeQ slope_cast value_cast tbpQ tbp_cast sumPairs sumPairs_eq)

def coupledHorizSq (b : Block) (i j : Fin 4) : Interval :=
  let sx := FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval.square (GroupedOppositeBound.opposite b i j 0).1 (GroupedOppositeBound.opposite b i j 0).2
  let sy := FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval.square (GroupedOppositeBound.opposite b i j 1).1 (GroupedOppositeBound.opposite b i j 1).2
  (sx.1 + sy.1, sx.2 + sy.2)

def coupledTangent (tp tq ta t13 t02 : ℚ) (i j : Fin 5) : ℚ :=
  if j = 4 then (if i = 0 ∨ i = 2 then tp else tq)
  else if i = 0 ∧ j = 2 then t02
  else if i = 1 ∧ j = 3 then t13
  else ta

def coupledModel {R : Type*} [CommRing R] (c lp lq sa d p q : R) : R :=
  c + lp * p + lq * q + 2 * sa * (p * q + d)

def checkCoupledGrouped (p : PotentialId) (b : Block) (tp tq ta t13 t02 : ℚ) : Bool :=
  let sp := slopeQ p tp
  let sq := slopeQ p tq
  let sa := slopeQ p ta
  let s13 := slopeQ p t13
  let s02 := slopeQ p t02
  let pv := GroupedOppositeBound.opposite b 0 2 2
  let qv := GroupedOppositeBound.opposite b 1 3 2
  let horiz := GroupedOppositeBound.horizontal b
  let d := if 0 ≤ sa then horiz.1 else horiz.2
  let pxy := coupledHorizSq b 0 2
  let qxy := coupledHorizSq b 1 3
  let res := sumPairs (fun i j =>
    let t := coupledTangent tp tq ta t13 t02 i j
    residualQ p t (slopeQ p t) (TightPairBounds.pairBounds b i j))
  let pm := (pv.1 + pv.2) / 2
  let qm := (qv.1 + qv.2) / 2
  let cp := if 0 ≤ s02 then s02 * (pxy.1 - pm ^ 2) else s02 * (pxy.2 - pv.1 * pv.2)
  let lp := if 0 ≤ s02 then 2 * sp + 2 * s02 * pm else 2 * sp + s02 * (pv.1 + pv.2)
  let cq := if 0 ≤ s13 then s13 * (qxy.1 - qm ^ 2) else s13 * (qxy.2 - qv.1 * qv.2)
  let lq := if 0 ≤ s13 then 2 * sq + 2 * s13 * qm else 2 * sq + s13 * (qv.1 + qv.2)
  let c := res + 4 * (sp + sq + 2 * sa) + cp + cq
  let f := coupledModel c lp lq sa d
  decide (0 ≤ tp ∧ 0 ≤ tq ∧ 0 ≤ ta ∧ 0 ≤ t13 ∧ 0 ≤ t02 ∧
    tbpQ p < f pv.1 qv.1 ∧ tbpQ p < f pv.1 qv.2 ∧
    tbpQ p < f pv.2 qv.1 ∧ tbpQ p < f pv.2 qv.2)

private theorem coupled_linear_bound {l u t c s k : ℝ} (hl : l ≤ t) (hu : t ≤ u)
    (ha : k < c + s * l) (hb : k < c + s * u) : k < c + s * t := by
  by_cases hs : 0 ≤ s
  · linarith only [ha, mul_le_mul_of_nonneg_left hl hs]
  · linarith only [hb, mul_le_mul_of_nonpos_left hu (le_of_not_ge hs)]

private theorem coupled_corners {a b c d p q k r lp lq sa v : ℝ}
    (ha : a ≤ p) (hb : p ≤ b) (hc : c ≤ q) (hd : q ≤ d)
    (h₀ : k < coupledModel r lp lq sa v a c) (h₁ : k < coupledModel r lp lq sa v a d)
    (h₂ : k < coupledModel r lp lq sa v b c) (h₃ : k < coupledModel r lp lq sa v b d) :
    k < coupledModel r lp lq sa v p q := by
  have hp (s t : ℝ) : coupledModel r lp lq sa v s t =
      coupledModel r lp lq sa v 0 t + (lp + 2 * sa * t) * s := by simp only [coupledModel]; ring
  have hq (s t : ℝ) : coupledModel r lp lq sa v s t =
      coupledModel r lp lq sa v s 0 + (lq + 2 * sa * s) * t := by simp only [coupledModel]; ring
  have h₄ : k < coupledModel r lp lq sa v p c := by
    rw [hp a c] at h₀; rw [hp b c] at h₂; rw [hp p c]
    exact coupled_linear_bound ha hb h₀ h₂
  have h₅ : k < coupledModel r lp lq sa v p d := by
    rw [hp a d] at h₁; rw [hp b d] at h₃; rw [hp p d]
    exact coupled_linear_bound ha hb h₁ h₃
  rw [hq p c] at h₄; rw [hq p d] at h₅; rw [hq p q]
  exact coupled_linear_bound hc hd h₄ h₅

private theorem coupled_opposite_mem {b : Block} {x : Configuration} (hx : Contains b x)
    (i j : Fin 4) (k : Fin 3) :
    let X := avatar (parametersOf x)
    ((GroupedOppositeBound.opposite b i j k).1 : ℝ) ≤ (X i.castSucc : E3) k + (X j.castSucc : E3) k ∧
    (X i.castSucc : E3) k + (X j.castSucc : E3) k ≤ ((GroupedOppositeBound.opposite b i j k).2 : ℝ) := by
  have hi := TightPairBounds.stereo_mem (hx i) k
  have hj := TightPairBounds.stereo_mem (hx j) k
  simp only [GroupedOppositeBound.opposite, avatar_castSucc, parametersOf, Rat.cast_add]
  exact ⟨add_le_add hi.1 hj.1, add_le_add hi.2 hj.2⟩

private theorem unit_sum_sq_eq (a b : UnitSphere) :
    4 - chordSq a b =
      ((a : E3) 0 + (b : E3) 0) ^ 2 + ((a : E3) 1 + (b : E3) 1) ^ 2 + ((a : E3) 2 + (b : E3) 2) ^ 2 := by
  rw [chord_base_eq_dot]
  have ha := SphericalGeometry.sphere_norm a
  have hb := SphericalGeometry.sphere_norm b
  have ha2 : ((a : E3) 0) ^ 2 + ((a : E3) 1) ^ 2 + ((a : E3) 2) ^ 2 = 1 := by
    have := congrArg (· ^ 2) ha
    rw [EuclideanSpace.norm_sq_eq] at this
    simpa [Fin.sum_univ_three, Real.norm_eq_abs, sq_abs] using this
  have hb2 : ((b : E3) 0) ^ 2 + ((b : E3) 1) ^ 2 + ((b : E3) 2) ^ 2 = 1 := by
    have := congrArg (· ^ 2) hb
    rw [EuclideanSpace.norm_sq_eq] at this
    simpa [Fin.sum_univ_three, Real.norm_eq_abs, sq_abs] using this
  linarith [ha2, hb2]

private theorem coupled_north_base (a : UnitSphere) :
    4 - chordSq a northPole = 2 + 2 * (a : E3) 2 := by
  rw [chord_base_eq_dot, northPole_val]
  norm_num [SphericalGeometry.vec3]

private theorem coupled_pair_bound (p : PotentialId) {b : Block}
    {x : Configuration} (hx : Contains b x) (i j : Fin 5) {t : ℚ} (ht : 0 ≤ t) :
    let X := avatar (parametersOf x)
    let u := 4 - chordSq (X i) (X j)
    (residualQ p t (slopeQ p t) (TightPairBounds.pairBounds b i j) : ℝ) ≤
      p.potential (chordSq (X i) (X j)) - PairTangent.slope p (t : ℝ) * u := by
  intro X u
  have h := TightPairBounds.pairBounds_mem hx i j
  have hu : 0 ≤ u := sub_nonneg.mpr (chordSq_le_four _ _)
  have h' := residual_le p (Rat.cast_nonneg.mpr ht) hu h.1 h.2
  simpa only [residualQ, Rat.cast_sub, Rat.cast_mul, Rat.cast_max, Rat.cast_min,
    value_cast, slope_cast, u, sub_sub_cancel] using h'

private theorem coupled_sq_lin {s a b z : ℝ} (ha : a ≤ z) (hb : z ≤ b) :
    (if 0 ≤ s then s * (-((a + b) / 2) ^ 2) + (2 * s * ((a + b) / 2)) * z
     else s * (-(a * b)) + (s * (a + b)) * z) ≤ s * z ^ 2 := by
  split_ifs with hs
  · have hsq : 0 ≤ (z - (a + b) / 2) ^ 2 := sq_nonneg _
    nlinarith
  · have hsec : 0 ≤ (z - a) * (b - z) := mul_nonneg (sub_nonneg.mpr ha) (sub_nonneg.mpr hb)
    have hsn : s ≤ 0 := le_of_not_ge hs
    nlinarith

theorem checkCoupledGrouped_sound {p : PotentialId} {b : Block} {tp tq ta t13 t02 : ℚ}
    (h : checkCoupledGrouped p b tp tq ta t13 t02 = true) : StrictOnBlock p b := by
  let sp := slopeQ p tp
  let sq := slopeQ p tq
  let sa := slopeQ p ta
  let s13 := slopeQ p t13
  let s02 := slopeQ p t02
  let pv := GroupedOppositeBound.opposite b 0 2 2
  let qv := GroupedOppositeBound.opposite b 1 3 2
  let horiz := GroupedOppositeBound.horizontal b
  let d := if 0 ≤ sa then horiz.1 else horiz.2
  let pxy := coupledHorizSq b 0 2
  let qxy := coupledHorizSq b 1 3
  let res := sumPairs (fun i j =>
    let t := coupledTangent tp tq ta t13 t02 i j
    residualQ p t (slopeQ p t) (TightPairBounds.pairBounds b i j))
  let pm := (pv.1 + pv.2) / 2
  let qm := (qv.1 + qv.2) / 2
  let cp := if 0 ≤ s02 then s02 * (pxy.1 - pm ^ 2) else s02 * (pxy.2 - pv.1 * pv.2)
  let lp := if 0 ≤ s02 then 2 * sp + 2 * s02 * pm else 2 * sp + s02 * (pv.1 + pv.2)
  let cq := if 0 ≤ s13 then s13 * (qxy.1 - qm ^ 2) else s13 * (qxy.2 - qv.1 * qv.2)
  let lq := if 0 ≤ s13 then 2 * sq + 2 * s13 * qm else 2 * sq + s13 * (qv.1 + qv.2)
  let c := res + 4 * (sp + sq + 2 * sa) + cp + cq
  let f := coupledModel c lp lq sa d
  change decide (0 ≤ tp ∧ 0 ≤ tq ∧ 0 ≤ ta ∧ 0 ≤ t13 ∧ 0 ≤ t02 ∧
    tbpQ p < f pv.1 qv.1 ∧ tbpQ p < f pv.1 qv.2 ∧
    tbpQ p < f pv.2 qv.1 ∧ tbpQ p < f pv.2 qv.2) = true at h
  obtain ⟨hp0, hq0, ha0, h13_0, h02_0, h₀, h₁, h₂, h₃⟩ := of_decide_eq_true h
  intro x hx _
  let X := avatar (parametersOf x)
  let P (k : Fin 3) := (X 0 : E3) k + (X 2 : E3) k
  let Q (k : Fin 3) := (X 1 : E3) k + (X 3 : E3) k
  have hbP (k : Fin 3) : ((GroupedOppositeBound.opposite b 0 2 k).1 : ℝ) ≤ P k ∧ P k ≤ ((GroupedOppositeBound.opposite b 0 2 k).2 : ℝ) := coupled_opposite_mem hx 0 2 k
  have hbQ (k : Fin 3) : ((GroupedOppositeBound.opposite b 1 3 k).1 : ℝ) ≤ Q k ∧ Q k ≤ ((GroupedOppositeBound.opposite b 1 3 k).2 : ℝ) := coupled_opposite_mem hx 1 3 k
  have hh : ((horiz.1 : ℚ) : ℝ) ≤ P 0 * Q 0 + P 1 * Q 1 ∧
      P 0 * Q 0 + P 1 * Q 1 ≤ ((horiz.2 : ℚ) : ℝ) := by
    simp only [horiz, GroupedOppositeBound.horizontal, Rat.cast_add]
    exact ⟨add_le_add (mulBounds_mem (hbP 0) (hbQ 0)).1 (mulBounds_mem (hbP 1) (hbQ 1)).1,
      add_le_add (mulBounds_mem (hbP 0) (hbQ 0)).2 (mulBounds_mem (hbP 1) (hbQ 1)).2⟩
  have hpxy : ((pxy.1 : ℚ) : ℝ) ≤ P 0 ^ 2 + P 1 ^ 2 ∧ P 0 ^ 2 + P 1 ^ 2 ≤ ((pxy.2 : ℚ) : ℝ) := by
    simp only [pxy, coupledHorizSq, Rat.cast_add]
    exact ⟨add_le_add (FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval.square_mem (hbP 0).1 (hbP 0).2).1 (FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval.square_mem (hbP 1).1 (hbP 1).2).1,
      add_le_add (FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval.square_mem (hbP 0).1 (hbP 0).2).2 (FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval.square_mem (hbP 1).1 (hbP 1).2).2⟩
  have hqxy : ((qxy.1 : ℚ) : ℝ) ≤ Q 0 ^ 2 + Q 1 ^ 2 ∧ Q 0 ^ 2 + Q 1 ^ 2 ≤ ((qxy.2 : ℚ) : ℝ) := by
    simp only [qxy, coupledHorizSq, Rat.cast_add]
    exact ⟨add_le_add (FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval.square_mem (hbQ 0).1 (hbQ 0).2).1 (FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval.square_mem (hbQ 1).1 (hbQ 1).2).1,
      add_le_add (FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval.square_mem (hbQ 0).1 (hbQ 0).2).2 (FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval.square_mem (hbQ 1).1 (hbQ 1).2).2⟩
  let g := coupledModel (c : ℝ) (lp : ℝ) (lq : ℝ) (sa : ℝ) (d : ℝ)
  have hcast (s t : ℚ) : (f s t : ℝ) = g s t := by
    simp only [f, g, coupledModel, Rat.cast_add, Rat.cast_mul, Rat.cast_ofNat]
  have hstep (s t : ℚ) (ht : tbpQ p < f s t) : (tbpQ p : ℝ) < g s t := by
    rw [← hcast]; exact_mod_cast ht
  have hcor := coupled_corners (hbP 2).1 (hbP 2).2 (hbQ 2).1 (hbQ 2).2
    (hstep _ _ h₀) (hstep _ _ h₁) (hstep _ _ h₂) (hstep _ _ h₃)
  have hts (i j : Fin 5) : 0 ≤ coupledTangent tp tq ta t13 t02 i j := by
    unfold coupledTangent; split_ifs <;> assumption
  have hpb (i j : Fin 5) := coupled_pair_bound p hx i j (hts i j)
  have hsum := add_le_add (add_le_add (add_le_add (add_le_add (add_le_add
    (add_le_add (add_le_add (add_le_add (add_le_add (hpb 0 1) (hpb 0 2)) (hpb 0 3))
    (hpb 0 4)) (hpb 1 2)) (hpb 1 3)) (hpb 1 4)) (hpb 2 3)) (hpb 2 4)) (hpb 3 4)
  let u (i j : Fin 5) := 4 - chordSq (X i) (X j)
  have hP : u 0 4 + u 2 4 = 4 + 2 * P 2 := by
    change 4 - chordSq (X 0) northPole + (4 - chordSq (X 2) northPole) = _
    rw [coupled_north_base, coupled_north_base]; dsimp [P]; ring
  have hQ : u 1 4 + u 3 4 = 4 + 2 * Q 2 := by
    change 4 - chordSq (X 1) northPole + (4 - chordSq (X 3) northPole) = _
    rw [coupled_north_base, coupled_north_base]; dsimp [Q]; ring
  have hA : u 0 1 + u 0 3 + u 1 2 + u 2 3 =
      8 + 2 * (P 2 * Q 2 + (P 0 * Q 0 + P 1 * Q 1)) := by
    dsimp only [u, P, Q]
    rw [chord_base_eq_dot, chord_base_eq_dot, chord_base_eq_dot, chord_base_eq_dot]; ring
  have h02 : u 0 2 = P 0 ^ 2 + P 1 ^ 2 + P 2 ^ 2 := unit_sum_sq_eq (X 0) (X 2)
  have h13 : u 1 3 = Q 0 ^ 2 + Q 1 ^ 2 + Q 2 ^ 2 := unit_sum_sq_eq (X 1) (X 3)
  have hE : energy p.potential X = sumPairs (fun i j => p.potential (chordSq (X i) (X j))) := by
    rw [sumPairs_eq]; rfl
  have hd_le : (sa : ℝ) * (d : ℝ) ≤ (sa : ℝ) * (P 0 * Q 0 + P 1 * Q 1) := by
    by_cases hs : 0 ≤ sa
    · simpa only [d, ite_eq_left hs] using mul_le_mul_of_nonneg_left hh.1 (Rat.cast_nonneg.mpr hs)
    · simpa only [d, ite_eq_right hs] using mul_le_mul_of_nonpos_left hh.2 (Rat.cast_nonpos.mpr (le_of_not_ge hs))
  have hp_le : (cp : ℝ) + ((lp : ℝ) - 2 * (sp : ℝ)) * P 2 ≤ (s02 : ℝ) * (P 0 ^ 2 + P 1 ^ 2 + P 2 ^ 2) := by
    by_cases hs : 0 ≤ s02
    · have hs' : (0 : ℝ) ≤ (s02 : ℝ) := Rat.cast_nonneg.mpr hs
      have h1 := mul_le_mul_of_nonneg_left hpxy.1 hs'
      have h2 := coupled_sq_lin (s := (s02 : ℝ)) (hbP 2).1 (hbP 2).2
      rw [ite_eq_left hs'] at h2
      simp only [cp, lp, pm, ite_eq_left hs, Rat.cast_add, Rat.cast_sub, Rat.cast_mul, Rat.cast_div,
        Rat.cast_pow, Rat.cast_ofNat]
      dsimp only [P, pv, X] at h1 h2 ⊢
      linear_combination h1 + h2
    · have hs' : (s02 : ℝ) ≤ 0 := Rat.cast_nonpos.mpr (le_of_not_ge hs)
      have h1 := mul_le_mul_of_nonpos_left hpxy.2 hs'
      have h2 := coupled_sq_lin (s := (s02 : ℝ)) (hbP 2).1 (hbP 2).2
      rw [ite_eq_right (show ¬ (0 : ℝ) ≤ (s02 : ℝ) by exact_mod_cast hs)] at h2
      simp only [cp, lp, ite_eq_right hs, Rat.cast_add, Rat.cast_sub, Rat.cast_mul, Rat.cast_ofNat]
      dsimp only [P, pv, X] at h1 h2 ⊢
      linear_combination h1 + h2
  have hq_le : (cq : ℝ) + ((lq : ℝ) - 2 * (sq : ℝ)) * Q 2 ≤ (s13 : ℝ) * (Q 0 ^ 2 + Q 1 ^ 2 + Q 2 ^ 2) := by
    by_cases hs : 0 ≤ s13
    · have hs' : (0 : ℝ) ≤ (s13 : ℝ) := Rat.cast_nonneg.mpr hs
      have h1 := mul_le_mul_of_nonneg_left hqxy.1 hs'
      have h2 := coupled_sq_lin (s := (s13 : ℝ)) (hbQ 2).1 (hbQ 2).2
      rw [ite_eq_left hs'] at h2
      simp only [cq, lq, qm, ite_eq_left hs, Rat.cast_add, Rat.cast_sub, Rat.cast_mul, Rat.cast_div,
        Rat.cast_pow, Rat.cast_ofNat]
      dsimp only [Q, qv, X] at h1 h2 ⊢
      linear_combination h1 + h2
    · have hs' : (s13 : ℝ) ≤ 0 := Rat.cast_nonpos.mpr (le_of_not_ge hs)
      have h1 := mul_le_mul_of_nonpos_left hqxy.2 hs'
      have h2 := coupled_sq_lin (s := (s13 : ℝ)) (hbQ 2).1 (hbQ 2).2
      rw [ite_eq_right (show ¬ (0 : ℝ) ≤ (s13 : ℝ) by exact_mod_cast hs)] at h2
      simp only [cq, lq, ite_eq_right hs, Rat.cast_add, Rat.cast_sub, Rat.cast_mul, Rat.cast_ofNat]
      dsimp only [Q, qv, X] at h1 h2 ⊢
      linear_combination h1 + h2
  have hge : g (P 2) (Q 2) ≤ energy p.potential X := by
    rw [hE]
    dsimp only [g, c, coupledModel]
    simp only [res, sumPairs, Rat.cast_add, Rat.cast_mul, Rat.cast_ofNat]
    have hE' := hsum
    norm_num [coupledTangent] at hE' ⊢
    have hsp : (sp : ℝ) = PairTangent.slope p (tp : ℝ) := slope_cast p tp
    have hsq : (sq : ℝ) = PairTangent.slope p (tq : ℝ) := slope_cast p tq
    have hsa : (sa : ℝ) = PairTangent.slope p (ta : ℝ) := slope_cast p ta
    have hs13 : (s13 : ℝ) = PairTangent.slope p (t13 : ℝ) := slope_cast p t13
    have hs02 : (s02 : ℝ) = PairTangent.slope p (t02 : ℝ) := slope_cast p t02
    dsimp only [P, Q, u, X] at hP hQ hA h02 h13 hd_le hp_le hq_le ⊢
    rw [← hsp, ← hsq, ← hsa, ← hs13, ← hs02] at hE'
    linear_combination hE' + 2 * hd_le + hp_le + hq_le - (sp : ℝ) * hP - (sq : ℝ) * hQ -
      (sa : ℝ) * hA - (s02 : ℝ) * h02 - (s13 : ℝ) * h13
  change energy p.potential tbp < energy p.potential X
  rw [← tbp_cast]
  exact hcor.trans_le hge

end CoupledGrouped

inductive Bound
  | exclude (code : ℕ)
  | upsilon
  | empty
  | cube
  | regional
  | firstMoment (contact : ℚ)
  | secondMoment (contact : ℚ)
  | grouped (p q adjacent : ℚ)
  | shape (φ η : ℚ)
  | determinant (f η : ℚ)
  | coupled (tp tq ta t13 t02 : ℚ)

def Bound.check (p : PotentialId) (b : Block) : Bound → Bool
  | .exclude k => RectangularExclusion.check k b
  | .upsilon => match p with
    | .g10Sharp => inUpsilon b
    | _ => false
  | .empty => TightFrameReplay.empty b
  | .cube => LocalNormalForm.checkAnalyticCube p b
  | .regional => Regional.check p b
  | .firstMoment t => TightPairMoments.checkAt .first p b t
  | .secondMoment t => match p with
    | .g5Flat => TightFlatFrame.check b t
    | _ => TightFrameReplay.checkAt p b t
  | .grouped n₁ n₂ adj => GroupedOppositeBound.check p b n₁ n₂ adj
  | .shape φ η => checkShapeAll p b φ η
  | .determinant f η => checkDetAll p b f η
  | .coupled tp tq ta t13 t02 => checkCoupledGrouped p b tp tq ta t13 t02

private theorem bound_sound {p : PotentialId} (b : Block) (c : Bound) (h : c.check p b = true) :
    StrictOnBlock p b := by
  cases c with
  | exclude => exact RectangularExclusion.sound h
  | upsilon =>
    cases p
    case g10Sharp =>
      intro x hx hdom
      exact (hdom.2 (.inr (Task_G6_2.Upsilon.upsilonInclusion_sound b x h hx hdom.1))).elim
    all_goals exact absurd h Bool.false_ne_true
  | empty => exact TightFrameReplay.empty_sound h
  | cube => exact LocalNormalForm.checkAnalyticCube_sound h
  | regional => exact Regional.sound p h
  | firstMoment => exact TightPairMoments.soundAt .first p h
  | secondMoment =>
    cases p
    case g5Flat => exact TightFlatFrame.sound h
    all_goals exact TightFrameReplay.soundAt _ h
  | grouped => exact GroupedOppositeBound.sound p h
  | shape => exact checkShapeAll_sound h
  | determinant => exact checkDetAll_sound h
  | coupled => exact checkCoupledGrouped_sound h

inductive Certificate
  | split (axis : Fin 7) (lower upper : Certificate)
  | leaf (disk : Bool) (bound : Bound)

def check (p : PotentialId) (b : Block) : Certificate → Bool
  | .split a l r => check p (BinaryMomentReplay.child b a false) l &&
      check p (BinaryMomentReplay.child b a true) r
  | .leaf disk c => c.check p (OmegaClip.clip (if disk then DiskClip.clip b else b))

theorem sound {p : PotentialId} (b : Block) (c : Certificate) (h : check p b c = true) :
    StrictOnBlock p b := by
  induction c generalizing b with
  | split a l r ihl ihr =>
    simp only [check, Bool.and_eq_true] at h
    exact BinaryMomentReplay.strictOnBlock_of_split a (ihl _ h.1) (ihr _ h.2)
  | leaf disk c =>
    cases disk
    · exact OmegaClip.strictOnBlock (bound_sound _ _ h)
    · exact DiskClip.strictOnBlock (OmegaClip.strictOnBlock (bound_sound _ _ h))

end FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023020.ShapeReplay
