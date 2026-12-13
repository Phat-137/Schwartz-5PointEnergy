module

public import FivePointEnergy.PaperV4.CriticalDiagonal
import FivePointEnergy.Shared.PowerLogBounds
import FivePointEnergy.Tasks.G4.Task_G4_10.Geometry
import Mathlib.Analysis.Convex.Deriv
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open Contracts TaskStatements.G4 Set Filter
open Tasks.G4.Task_G4_10 (crossBase_self pyramid_energy tbp_energy_riesz)
open scoped Topology

private abbrev lower : ℝ := 15 + 24 / 512
private abbrev p : ℝ := 963 / 128
private abbrev t₀ : ℝ := 869347 / 1000000

private theorem lower_half : lower / 2 = p := by norm_num

private theorem difference_formula {s t : ℝ} (hs : 0 < s) (ht : 0 < t) :
    difference s t =
      2 * oppositeBase t ^ (s / 2) + 4 * poleBase t ^ (s / 2) +
        4 * (2 * oppositeBase t) ^ (s / 2) -
          (6 * (1 / 2 : ℝ) ^ (s / 2) + 3 * (1 / 3 : ℝ) ^ (s / 2) +
            (1 / 4 : ℝ) ^ (s / 2)) := by
  change energy (riesz s) (pyramid t) - energy (riesz s) tbp = _
  rw [pyramid_energy s t hs ht, tbp_energy_riesz s hs, crossBase_self]

private theorem difference_hasDerivAt {s t : ℝ} (hs : 0 < s) (ht : 0 < t) :
    HasDerivAt (difference s)
      ((2 * (s / 2) * ((t - t⁻¹ ^ 3) / 8) / oppositeBase t) *
          oppositeBase t ^ (s / 2) +
        (4 * (s / 2) * (t / 2) / poleBase t) * poleBase t ^ (s / 2) +
        (4 * (s / 2) * ((t - t⁻¹ ^ 3) / 8) / oppositeBase t) *
          (2 * oppositeBase t) ^ (s / 2)) t := by
  have ht_ne : t ≠ 0 := ht.ne'
  have ha : HasDerivAt oppositeBase ((t - t⁻¹ ^ 3) / 8) t := by
    have h := (hasDerivAt_pow 2 t).const_add (1 : ℝ)
    have hd := (hasDerivAt_pow 2 t).const_mul (16 : ℝ)
    have hd0 : 16 * t ^ 2 ≠ 0 := ne_of_gt (by positivity)
    convert (h.pow 2).div hd hd0 using 1
    · funext x
      simp only [Pi.div_apply, Pi.pow_apply, oppositeBase, mul_comm (16 : ℝ)]
    · norm_num [Pi.pow_apply]
      field_simp [ht_ne]
      ring
  have hb : HasDerivAt poleBase (t / 2) t := by
    convert ((hasDerivAt_pow 2 t).const_add (1 : ℝ)).div_const 4 using 1
    · funext x
      unfold poleBase
      ring
    · norm_num
      ring
  have ha0 := (Tasks.G4.Task_G4_1.oppositeBase_pos ht).ne'
  have hb0 := (Tasks.G4.Task_G4_1.poleBase_pos t).ne'
  have hc0 : 2 * oppositeBase t ≠ 0 := mul_ne_zero two_ne_zero ha0
  have da := (ha.rpow_const (p := s / 2) (Or.inl ha0)).const_mul (2 : ℝ)
  have db := (hb.rpow_const (p := s / 2) (Or.inl hb0)).const_mul (4 : ℝ)
  have dc := ((ha.const_mul (2 : ℝ)).rpow_const (p := s / 2) (Or.inl hc0)).const_mul (4 : ℝ)
  have hd := ((da.add db).add dc).sub_const
    (6 * (1 / 2 : ℝ) ^ (s / 2) + 3 * (1 / 3 : ℝ) ^ (s / 2) + (1 / 4 : ℝ) ^ (s / 2))
  have he := hd.congr_of_eventuallyEq ((lt_mem_nhds ht).mono (fun _ hu => difference_formula hs hu))
  convert he using 1
  rw [Real.rpow_sub_one ha0, Real.rpow_sub_one hb0, Real.rpow_sub_one hc0]
  field_simp

private theorem bound_of_check (q lo hi : ℚ) (h : rpowPointCheck q 963 128 lo hi = true) :
    lo ≤ (q : ℝ) ^ p ∧ (q : ℝ) ^ p ≤ hi :=
  ⟨(rpowPointCheck_sound h).1, (rpowPointCheck_sound h).2⟩

private abbrev qa : ℚ := 3082707948507025556675281 / 12092227302544000000000000
private abbrev qb : ℚ := 1755764206409 / 4000000000000
private abbrev qc : ℚ := 3082707948507025556675281 / 6046113651272000000000000

private theorem base_a : oppositeBase t₀ = (qa : ℝ) := by norm_num [oppositeBase]
private theorem base_b : poleBase t₀ = (qb : ℝ) := by norm_num [poleBase]
private theorem base_c : 2 * oppositeBase t₀ = (qc : ℝ) := by norm_num [base_a]

-- Each interval endpoint has denominator 10^12. The checker compares integer powers.
private theorem check_a : rpowPointCheck qa 963 128
    (34220292 / 1000000000000) (34220293 / 1000000000000) = true := by decide +kernel
private theorem check_b : rpowPointCheck qb 963 128
    (2040165473 / 1000000000000) (2040165474 / 1000000000000) = true := by decide +kernel
private theorem check_c : rpowPointCheck qc 963 128
    (6295990577 / 1000000000000) (6295990578 / 1000000000000) = true := by decide +kernel
private theorem check_half : rpowPointCheck (1 / 2) 963 128
    (5435251467 / 1000000000000) (5435251468 / 1000000000000) = true := by decide +kernel
private theorem check_third : rpowPointCheck (1 / 3) 963 128
    (257281204 / 1000000000000) (257281205 / 1000000000000) = true := by decide +kernel
private theorem check_quarter : rpowPointCheck (1 / 4) 963 128
    (29541958 / 1000000000000) (29541959 / 1000000000000) = true := by decide +kernel

private theorem value_bound : 1 / 6250000 < difference lower t₀ := by
  have ha := (bound_of_check _ _ _ check_a).1
  have hb := (bound_of_check _ _ _ check_b).1
  have hc := (bound_of_check _ _ _ check_c).1
  have hh := (bound_of_check _ _ _ check_half).2
  have ht := (bound_of_check _ _ _ check_third).2
  have hq := (bound_of_check _ _ _ check_quarter).2
  rw [difference_formula (by norm_num) (by norm_num), lower_half, base_c, base_a, base_b]
  norm_num at *
  linarith only [ha, hb, hc, hh, ht, hq]

private theorem slope_bound : |deriv (difference lower) t₀| < 1 / 1000000 := by
  obtain ⟨ha₁, ha₂⟩ := bound_of_check _ _ _ check_a
  obtain ⟨hb₁, hb₂⟩ := bound_of_check _ _ _ check_b
  obtain ⟨hc₁, hc₂⟩ := bound_of_check _ _ _ check_c
  rw [(difference_hasDerivAt (s := lower) (t := t₀) (by norm_num) (by norm_num)).deriv,
    lower_half, base_b, base_c, base_a, abs_lt]
  norm_num at *
  constructor <;> linarith only [ha₁, ha₂, hb₁, hb₂, hc₁, hc₂]

/-- At the lower endpoint stated in the abstract, the TBP beats every critical pyramid. -/
theorem abstract_lower_difference {t : ℝ} (ht : t ∈ criticalInterval) :
    0 < difference (15 + 24 / 512) t := by
  change 0 < difference lower t
  have h₀ : t₀ ∈ criticalInterval := by norm_num [criticalInterval]
  have hconv := (C31_diagonal_strictConvex (s := lower) (by norm_num)).convexOn
  have hd := (difference_hasDerivAt (s := lower) (t := t₀) (by norm_num) (by norm_num))
  have hline : difference lower t₀ + deriv (difference lower) t₀ * (t - t₀) ≤
      difference lower t := by
    rcases lt_trichotomy t₀ t with hlt | rfl | hgt
    · have h := hconv.deriv_le_slope h₀ ht hlt hd.differentiableAt
      rw [slope_def_field, le_div_iff₀ (sub_pos.mpr hlt)] at h
      linarith only [h]
    · simp
    · have h := hconv.slope_le_deriv ht h₀ hgt hd.differentiableAt
      rw [slope_def_field, div_le_iff₀ (sub_pos.mpr hgt)] at h
      linarith only [h]
  have hdist : |t - t₀| < 1 / 100 := by
    have hmin := ht.1
    have hmax := ht.2
    change 55 / 64 ≤ t at hmin
    change t ≤ 56 / 64 at hmax
    rw [abs_lt]
    constructor
    all_goals
      norm_num at *
      linarith only [hmin, hmax]
  have hprod : |deriv (difference lower) t₀ * (t - t₀)| < 1 / 100000000 := by
    rw [abs_mul]
    convert mul_lt_mul' slope_bound.le hdist (abs_nonneg _) (by norm_num : (0 : ℝ) < 1/1000000)
      using 1
    norm_num
  have hsmall := (abs_lt.mp hprod).1
  exact (by norm_num : 0 < 1 / (6250000 : ℝ) + -(1 / 100000000)).trans_le
    ((add_le_add value_bound.le hsmall.le).trans hline)

/-- Every critical diagonal configuration tied with the TBP in the transition interval
occurs strictly above the lower endpoint in the abstract. -/
theorem abstract_lower_bound (h : CriticalIII) {s t : ℝ}
    (hs : s ∈ Icc (15 : ℝ) sPlus) (ht : t ∈ criticalInterval)
    (heq : difference s t = 0) : 15 + 24 / 512 < s := by
  obtain ⟨_, _, tMin, hmin, _, hdec, _, _, _⟩ := h
  have hlower : lower ∈ Icc 15 sPlus := by norm_num [sPlus]
  have hpos := abstract_lower_difference (hmin lower hlower).1
  have hz := ((hmin s hs).2 t ht).1
  rw [heq] at hz
  by_contra! hle
  exact (not_lt_of_ge (hdec.antitoneOn hs hlower hle |>.trans hz)) hpos

/-- The transition of Critical III lies in the narrower interval stated in the abstract,
with the upper endpoint as in Theorem 1.1. -/
theorem criticalIII_abstract_interval (h : CriticalIII) :
    ∃ s ∈ Ioo (15 + 24 / 512 : ℝ) sPlus, ∃ t ∈ criticalInterval, difference s t = 0 := by
  have ⟨s, hs, tMin, hmin, _, _, heq, _, _⟩ := h
  have hs' : s ∈ Icc 15 sPlus := ⟨hs.1.le, hs.2.le⟩
  have ht := (hmin s hs').1
  exact ⟨s, ⟨abstract_lower_bound h hs' ht heq, hs.2⟩, tMin s, ht, heq⟩

end FivePointEnergy.PaperV4
