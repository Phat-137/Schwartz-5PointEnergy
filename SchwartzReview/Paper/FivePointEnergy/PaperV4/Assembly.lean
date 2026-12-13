module

public import FivePointEnergy.Tasks.G0.PaperAssembly
public import FivePointEnergy.TaskStatements.G0
public import FivePointEnergy.TaskStatements.G2
public import FivePointEnergy.PaperV4.Calculation
import FivePointEnergy.Contracts.EndgameBridge
import FivePointEnergy.Tasks.G0.Task_G0_2
import FivePointEnergy.Tasks.G0.Task_G0_N
import FivePointEnergy.Tasks.G2.Task_G2_5
import FivePointEnergy.Tasks.G4.Task_G4_2
import FivePointEnergy.PaperV4.CriticalDiagonal
import FivePointEnergy.PaperV4.Symmetrization

@[expose] public section

namespace FivePointEnergy.PaperV4

open Contracts TaskStatements.G2

/-- Theorem 3.2, with the six potentials enumerated by `Auxiliary`. -/
theorem theorem32 : Containment := Tasks.G0.Task_G0_2.proof.containment

/-- The parallel cubic containment in §3.7. -/
theorem cubicContainment : TaskStatements.G0.G0_N := Tasks.G0.Task_G0_N.proof

/-- Theorem 3.4 and Theorem 5.1 in the paper's unscaled potentials. -/
theorem theorem51 (q : Coordinates) (hq : q ∈ localCube) (v : Coordinates) (hv : v ≠ 0) :
    (0 < iteratedFDeriv ℝ 2 (localEnergy .g4) q (fun _ => v)) ∧
    (0 < iteratedFDeriv ℝ 2 (localEnergy .g6) q (fun _ => v)) ∧
    (0 < iteratedFDeriv ℝ 2 (localEnergy .g5Flat) q (fun _ => v)) ∧
    (0 < iteratedFDeriv ℝ 2
      (fun x => avatarEnergy Auxiliary.g10Sharp.potential (fromCoordinates x)) q (fun _ => v)) :=
  ⟨Tasks.G2.Task_G2_5.localHessianPositive .g4 q hq v hv,
    Tasks.G2.Task_G2_5.localHessianPositive .g6 q hq v hv,
    Tasks.G2.Task_G2_5.localHessianPositive .g5Flat q hq v hv,
    Tasks.G2.Task_G2_5.sharpHessianPositive q hq v hv⟩

/-- Corollary 3.5, with the local TBP representative as the reference point. -/
theorem corollary35 : LocalAnalysis := Tasks.G2.Task_G2_5.proof

/-- Theorem 3.7 on the complement of the axis-symmetric configurations. -/
theorem theorem37 (p : Parameters) (hp : p ∈ upsilon) (hn : p ∉ axisSymmetric)
    (s : ℝ) (hs : 12 ≤ s) :
    avatarEnergy (riesz s) (symmetrize p) < avatarEnergy (riesz s) p := by
  obtain ⟨_, ⟨x, hx, y, hy, heq⟩, _, hcompare⟩ := symmetrization_of_paper_stages p hp
  have h := hcompare s hs
  refine lt_of_le_of_ne h.1 fun he => hn ?_
  exact ⟨x, y, by linarith [hx.1], by linarith [hy.1], (h.2.mp he).symm.trans heq⟩

/-- Corollary 3.11. In the competing region, any global minimizer is the
unique diagonal candidate. The diagonal minimum ties the TBP at the transition
and beats the TBP on the interval to its right. -/
theorem corollary311 (critical : Theorem39) :
    ∃ sStar ∈ Set.Ioo 15 sPlus, ∃ tMin : ℝ → ℝ,
      (∀ s ∈ Set.Icc 13 sPlus, ∀ p ∈ upsilon, Minimizes (riesz s) (avatar p) →
        sStar ≤ s ∧ p = axisParameters (tMin s) (tMin s)) ∧
      difference sStar (tMin sStar) = 0 ∧
      (∀ s ∈ Set.Ioc sStar sPlus, tMin s ∈ criticalInterval ∧
        difference s (tMin s) < 0) := by
  have cII := criticalII_iff.mpr critical
  obtain ⟨sStar, hsStar, tMin, hminimum, _, _, htie, hbelow, habove⟩ :=
    criticalIII_from_C31 cII
  refine ⟨sStar, hsStar, tMin, ?_, htie, ?_⟩
  · intro s hs p hp hmin
    obtain ⟨h15, t, ht, rfl⟩ := diagonal_region_of_minimizes_on_upsilon
      symmetrization_of_paper_stages Tasks.G4.Task_G4_2.proof cII hs hp hmin
    have hle : difference s t ≤ 0 := sub_nonpos.mpr (hmin.2 _ tbp_valid)
    have hsGe : sStar ≤ s := le_of_not_gt fun hsLt =>
      (not_lt_of_ge hle) (hbelow s ⟨h15.le, hsLt⟩ t ht)
    obtain ⟨hmem, hcompare⟩ := hminimum s ⟨h15.le, hs.2⟩
    have htMin : 0 < tMin s := lt_of_lt_of_le (by norm_num : (0 : ℝ) < 55/64) hmem.1
    have hreverse : difference s t ≤ difference s (tMin s) :=
      sub_le_sub_right (hmin.2 _ (pyramid_valid_of_pos htMin)) _
    have heq := (hcompare t ht).2.mp ((hcompare t ht).1.antisymm hreverse)
    exact ⟨hsGe, by rw [heq]⟩
  · intro s hs
    obtain ⟨hmem, hcompare⟩ := hminimum s ⟨hsStar.1.le.trans hs.1.le, hs.2⟩
    have hmemStar := (hminimum sStar ⟨hsStar.1.le, hsStar.2.le⟩).1
    exact ⟨hmem, (hcompare _ hmemStar).1.trans_lt (habove s hs)⟩

end FivePointEnergy.PaperV4
