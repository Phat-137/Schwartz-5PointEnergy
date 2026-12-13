module

public import FivePointEnergy.PaperV4.Critical
public import FivePointEnergy.PaperV4.EnergyStrengthened
import FivePointEnergy.Geometry.EnergyFacts
import FivePointEnergy.Geometry.TBP
import FivePointEnergy.Tasks.G4.Task_G4_1
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Topology.Order.Compact
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.FunProp

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open Contracts Set TaskStatements.G4 TaskStatements.G5 TaskStatements.Numerics.G4

private theorem continuous_inverseStereo : Continuous (inverseStereo : Plane → UnitSphere) := by
  apply continuous_induced_rng.2
  change Continuous (fun p : Plane => (inverseStereo p : E3))
  apply continuous_induced_rng.2
  refine continuous_pi fun i => ?_
  have hden : Continuous (fun p : Plane => 1 + ‖p‖ ^ 2) := by fun_prop
  have hn (p : Plane) : 1 + ‖p‖ ^ 2 ≠ (0 : ℝ) := by positivity
  have htwo : Continuous (fun _ : Plane => (2 : ℝ)) := continuous_const
  fin_cases i
  · change Continuous (fun p : Plane => (inverseStereo p : E3) 0)
    simp_rw [inverseStereo_coord_zero]
    exact (htwo.mul (PiLp.continuous_apply 2 _ 0)).div hden hn
  · change Continuous (fun p : Plane => (inverseStereo p : E3) 1)
    simp_rw [inverseStereo_coord_one]
    exact (htwo.mul (PiLp.continuous_apply 2 _ 1)).div hden hn
  · change Continuous (fun p : Plane => (inverseStereo p : E3) 2)
    simp_rw [inverseStereo_coord_two]
    exact continuous_const.sub (continuous_const.div hden hn)

private theorem continuous_avatar : Continuous (avatar : Parameters → Config 5) := by
  refine continuous_pi fun i => Fin.lastCases ?_ (fun j => ?_) i
  · simpa only [avatar_last] using (continuous_const : Continuous (fun _ : Parameters => northPole))
  · simp_rw [avatar_castSucc]
    exact continuous_inverseStereo.comp (continuous_apply j)

private theorem isCompact_block (B : Block) : IsCompact {p : Parameters | B.contains p} := by
  let box (i : Fin 4) : Set (Fin 2 → ℝ) := pi univ fun d => Icc (B.lower i d) (B.upper i d)
  have hc : IsCompact (pi univ box) :=
    isCompact_univ_pi fun _ => isCompact_univ_pi fun _ => isCompact_Icc
  let toPlane (p : Fin 4 → Fin 2 → ℝ) : Parameters := fun i => WithLp.toLp 2 (p i)
  have ht : Continuous toPlane := by
    apply continuous_pi
    intro i
    change Continuous (fun p : Fin 4 → Fin 2 → ℝ => WithLp.toLp 2 (p i))
    exact (PiLp.continuous_toLp (p := 2) (β := fun _ : Fin 2 => ℝ)).comp (continuous_apply i)
  have he : toPlane '' (pi univ box) = {p : Parameters | B.contains p} := by
    ext p
    constructor
    · rintro ⟨q, hq, rfl⟩ i d
      exact hq i (mem_univ i) d (mem_univ d)
    · intro h
      refine ⟨fun i d => p i d, fun i _ d _ => h i d, ?_⟩
      funext i
      rfl
  rw [← he]
  exact hc.image ht

/-- Polynomial energies attain a minimum on an admissible block. -/
theorem blockEnergy_exists_isLeast (B : Block) (hB : B.admissible) {F : ℝ → ℝ}
    (hF : Continuous F) :
    ∃ v, IsLeast {e : ℝ | ∃ p, B.contains p ∧ energy F (avatar p) = e} v := by
  let f (p : Parameters) := energy F (avatar p)
  have hf : Continuous f := (continuous_energy hF).comp continuous_avatar
  have hn : {p : Parameters | B.contains p}.Nonempty := ⟨B.lower, fun i d => ⟨le_rfl, hB.1 i d⟩⟩
  exact ((isCompact_block B).image hf).exists_isLeast (hn.image f)

private theorem continuous_mixedPotential (m : ℕ) (c : ℕ → ℕ) : Continuous (mixedPotential m c) := by
  have hG (k : ℕ) : Continuous (G k) := (continuous_const.sub continuous_id).pow k
  exact (continuous_const.mul (hG 1)).add
    (continuous_finsetSum _ fun k _ => continuous_const.mul (hG k))

/-- The vertex minimum in Theorem 8.1 is attained by a vertex of the block. -/
theorem blockVertexEnergy_isLeast (B : Block) (F : ℝ → ℝ) :
    IsLeast {e : ℝ | ∃ a : Fin 4 → Corner, energy F (avatar (B.vertex a)) = e}
      (B.minVertexEnergy F) := by
  unfold Block.minVertexEnergy
  constructor
  · obtain ⟨a, _, ha⟩ := Finset.exists_mem_eq_inf' Finset.univ_nonempty
      (fun a => energy F (avatar (B.vertex a)))
    exact ⟨a, ha.symm⟩
  · rintro v ⟨a, rfl⟩
    exact Finset.inf'_le _ (Finset.mem_univ a)

/-- Theorem 8.1 with the minimum attained on the admissible block. -/
theorem theorem81_minimum (B : Block) (m : ℕ) (c : ℕ → ℕ) (hB : B.admissible) :
    ∃ v, IsLeast {e : ℝ | ∃ p, B.contains p ∧ energy (mixedPotential m c) (avatar p) = e} v ∧
      B.minVertexEnergy (mixedPotential m c) - B.energyError m c ≤ v := by
  obtain ⟨v, hv⟩ := blockEnergy_exists_isLeast B hB (continuous_mixedPotential m c)
  exact ⟨v, hv, theorem81 B m c hB v hv⟩

/-- The same minimum-value statement with the improved bound of §8.2. -/
theorem theorem81_16_minimum (B : Block) (m : ℕ) (c : ℕ → ℕ) (hB : B.admissible) :
    ∃ v, IsLeast {e : ℝ | ∃ p, B.contains p ∧ energy (mixedPotential m c) (avatar p) = e} v ∧
      B.minVertexEnergy (mixedPotential m c) - energyErrorWith delta16 B m c ≤ v := by
  obtain ⟨v, hv⟩ := blockEnergy_exists_isLeast B hB (continuous_mixedPotential m c)
  exact ⟨v, hv, theorem81_16 B m c hB v hv⟩

private theorem continuousOn_theta_positive :
    ContinuousOn (fun p : ℝ × ℝ × ℝ => theta p.1 p.2.1 p.2.2)
      (Ioi 0 ×ˢ (Ioi 0 ×ˢ Ioi 0)) := by
  let domain : Set (ℝ × ℝ × ℝ) := Ioi 0 ×ˢ (Ioi 0 ×ˢ Ioi 0)
  have hx (p : ℝ × ℝ × ℝ) (hp : p ∈ domain) : 0 < p.2.1 := hp.2.1
  have hy (p : ℝ × ℝ × ℝ) (hp : p ∈ domain) : 0 < p.2.2 := hp.2.2
  have cx : Continuous (fun p : ℝ × ℝ × ℝ => p.2.1) := continuous_fst.comp continuous_snd
  have cy : Continuous (fun p : ℝ × ℝ × ℝ => p.2.2) := continuous_snd.comp continuous_snd
  have cs : Continuous (fun p : ℝ × ℝ × ℝ => p.1 / 2) := continuous_fst.div_const 2
  have opp (z : ℝ × ℝ × ℝ → ℝ) (cz : Continuous z) (hz : ∀ p ∈ domain, 0 < z p) :
      ContinuousOn (fun p => oppositeBase (z p) ^ (p.1 / 2)) domain := by
    unfold oppositeBase
    have den (p : ℝ × ℝ × ℝ) (hp : p ∈ domain) : (16 : ℝ) * z p ^ 2 ≠ 0 :=
      (mul_pos (by norm_num) (sq_pos_of_pos (hz p hp))).ne'
    apply ((((continuous_const.add (cz.pow 2)).pow 2).continuousOn).div
      ((continuous_const.mul (cz.pow 2)).continuousOn) den).rpow cs.continuousOn
    intro p hp
    change ((1 + z p ^ 2) ^ 2 / (16 * z p ^ 2) : ℝ) ≠ 0 ∨ 0 < p.1 / 2
    exact Or.inl (div_pos (by positivity) (mul_pos (by norm_num) (sq_pos_of_pos (hz p hp)))).ne'
  have pole (z : ℝ × ℝ × ℝ → ℝ) (cz : Continuous z) :
      ContinuousOn (fun p => poleBase (z p) ^ (p.1 / 2)) domain := by
    unfold poleBase
    apply ((continuous_const.add (cz.pow 2)).div_const 4).continuousOn.rpow cs.continuousOn
    intro p _
    change ((1 + z p ^ 2) / 4 : ℝ) ≠ 0 ∨ 0 < p.1 / 2
    exact Or.inl (by positivity)
  have cross : ContinuousOn (fun p : ℝ × ℝ × ℝ => crossBase p.2.1 p.2.2 ^ (p.1 / 2)) domain := by
    unfold crossBase
    have den (p : ℝ × ℝ × ℝ) (hp : p ∈ domain) : (0 : ℝ) < 4 * (p.2.1 ^ 2 + p.2.2 ^ 2) :=
      mul_pos (by norm_num) (add_pos_of_pos_of_nonneg (sq_pos_of_pos (hx p hp)) (sq_nonneg _))
    apply (((continuous_const.add (cx.pow 2)).mul (continuous_const.add (cy.pow 2))).continuousOn.div
      ((continuous_const.mul ((cx.pow 2).add (cy.pow 2))).continuousOn) (fun p hp => (den p hp).ne'))
      |>.rpow cs.continuousOn
    intro p hp
    change ((1 + p.2.1 ^ 2) * (1 + p.2.2 ^ 2) / (4 * (p.2.1 ^ 2 + p.2.2 ^ 2)) : ℝ) ≠ 0 ∨ 0 < p.1 / 2
    exact Or.inl (div_pos (by positivity) (den p hp)).ne'
  have base (b : ℝ) (hb : b ≠ 0) : ContinuousOn (fun p : ℝ × ℝ × ℝ => b ^ (-p.1 / 2)) domain :=
    (continuous_const.rpow (continuous_fst.neg.div_const 2) (fun _ => Or.inl hb)).continuousOn
  have cst (r : ℝ) : ContinuousOn (fun _ : ℝ × ℝ × ℝ => r) domain := continuousOn_const
  refine (((opp _ cx hx).add (opp _ cy hy)).add
    (((cst 2).mul (pole _ cx)).add ((cst 2).mul (pole _ cy)) |>.add
      ((cst 4).mul cross))).sub
    (((cst 6).mul (base 2 (by norm_num))).add
      ((cst 3).mul (base 3 (by norm_num))) |>.add (base 4 (by norm_num))) |>.congr ?_
  intro p hp
  have hs : 0 < p.1 := hp.1
  dsimp only [theta, Pi.sub_apply, Pi.add_apply, Pi.mul_apply]
  rw [Tasks.G4.Task_G4_1.proof.axis_formula p.2.1 p.2.2 p.1 (hx p hp) (hy p hp) hs, energy_tbp]
  simp only [otherPairEnergy, riesz, hs, ite_true]

/-- Lemma 7.6 with both minima obtained from the given closed box. -/
theorem lemma76_minima (B : ClosedBox) (hB : B.Admissible) :
    ∃ whole vertices : ℝ,
      IsLeast {v | ∃ s x y, B.Contains s x y ∧ theta s x y = v} whole ∧
      IsLeast {v | ∃ s ∈ ({B.sLower, B.sUpper} : Set ℝ),
        ∃ x ∈ ({B.xLower, B.xLower + B.side} : Set ℝ),
        ∃ y ∈ ({B.yLower, B.yLower + B.side} : Set ℝ), theta s x y = v} vertices ∧
      vertices - ((B.sUpper - B.sLower) ^ 2 / 512 + B.side ^ 2) ≤ whole := by
  let box := Icc B.sLower B.sUpper ×ˢ
    (Icc B.xLower (B.xLower + B.side) ×ˢ Icc B.yLower (B.yLower + B.side))
  let corners := ({B.sLower, B.sUpper} : Set ℝ) ×ˢ
    (({B.xLower, B.xLower + B.side} : Set ℝ) ×ˢ ({B.yLower, B.yLower + B.side} : Set ℝ))
  let f (p : ℝ × ℝ × ℝ) := theta p.1 p.2.1 p.2.2
  have hAdmissible := hB
  obtain ⟨hs, _, hss, hside, hx, _, hy, _⟩ := hAdmissible
  have hbox : box ⊆ (Ioi 0 ×ˢ (Ioi 0 ×ˢ Ioi 0)) := by
    intro p hp
    exact ⟨(by norm_num : (0 : ℝ) < 13).trans_le (hs.1.trans hp.1.1),
      (Tasks.G4.Task_G4_1.broadInterval_pos hx).trans_le hp.2.1.1,
      (Tasks.G4.Task_G4_1.broadInterval_pos hy).trans_le hp.2.2.1⟩
  have hend {a b : ℝ} (h : a ≤ b) : ({a, b} : Set ℝ) ⊆ Icc a b :=
    insert_subset_iff.mpr ⟨left_mem_Icc.mpr h, singleton_subset_iff.mpr (right_mem_Icc.mpr h)⟩
  have hcorners : corners ⊆ box := Set.prod_mono (hend hss)
    (Set.prod_mono (hend (le_add_of_nonneg_right hside)) (hend (le_add_of_nonneg_right hside)))
  have hn : corners.Nonempty := ⟨(B.sLower, B.xLower, B.yLower), by simp [corners]⟩
  have hcomp : IsCompact box := isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)
  have hvcomp : IsCompact corners := (isCompact_singleton.insert _).prod
    ((isCompact_singleton.insert _).prod (isCompact_singleton.insert _))
  obtain ⟨whole, hw⟩ := (hcomp.image_of_continuousOn (continuousOn_theta_positive.mono hbox)).exists_isLeast
    ((hn.mono hcorners).image f)
  obtain ⟨vertices, hv⟩ := (hvcomp.image_of_continuousOn
    (continuousOn_theta_positive.mono (hcorners.trans hbox))).exists_isLeast (hn.image f)
  have hw' : IsLeast {v | ∃ s x y, B.Contains s x y ∧ theta s x y = v} whole := by
    convert hw using 1
    ext v
    simp only [mem_ofPred_eq, mem_image, Prod.exists, mem_prod, box]
    rfl
  have hv' : IsLeast {v | ∃ s ∈ ({B.sLower, B.sUpper} : Set ℝ),
      ∃ x ∈ ({B.xLower, B.xLower + B.side} : Set ℝ),
      ∃ y ∈ ({B.yLower, B.yLower + B.side} : Set ℝ), theta s x y = v} vertices := by
    convert hv using 1
    ext v
    simp only [mem_ofPred_eq, mem_image, Prod.exists, mem_prod, corners]
    constructor
    · rintro ⟨s, hs, x, hx, y, hy, rfl⟩
      exact ⟨s, x, y, ⟨hs, hx, hy⟩, rfl⟩
    · rintro ⟨s, x, y, ⟨hs, hx, hy⟩, rfl⟩
      exact ⟨s, hs, x, hx, y, hy, rfl⟩
  exact ⟨whole, vertices, hw', hv', lemma76 B hB whole vertices hw' hv'⟩

end FivePointEnergy.PaperV4
