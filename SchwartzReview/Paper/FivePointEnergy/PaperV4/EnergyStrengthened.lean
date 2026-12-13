module

public import FivePointEnergy.PaperV4.Energy
public import FivePointEnergy.PaperV4.HullGeometry
import FivePointEnergy.Tasks.G5.Task_G5_1
import FivePointEnergy.Tasks.G5.Task_G5_2.DirectedReplacement
import FivePointEnergy.Tasks.G5.Task_G5_4
import Mathlib.Tactic.FinCases

@[expose] public section
noncomputable section

namespace FivePointEnergy.PaperV4

open Contracts TaskStatements.G5 Set
open scoped BigOperators InnerProductSpace

/-- The component error in (114)–(115), with diameter 16/13 in (115). -/
def delta16 (B : Block) (i : Fin 5) : ℝ :=
  if i = Fin.last 4 then 0
  else if i = 0 then chiSq 2 (B.diameterSq i)
  else
    let e (p q : Corner) := chordSq (B.sphereCorner i p) (B.sphereCorner i q)
    chiSq (16/13) (max (e ![false,false] ![true,false]) (e ![false,true] ![true,true])) +
    chiSq (16/13) (max (e ![false,false] ![false,true]) (e ![true,false] ![true,true]))

private def coord (l u : ℝ) (i : Bool) : ℝ := if i then u else l
private def reflect (s : Bool) (x : ℝ) : ℝ := if s then x else -x

private theorem axis_reorient {l u x : ℝ}
    (hl : -(3:ℝ)/2 ≤ l) (hu : u ≤ 3/2) (hs : 0 ≤ l*u) (hx : x ∈ Icc l u) :
    ∃ s : Bool, ∃ a y : ℝ, 0 ≤ a ∧ a+(u-l) ≤ 3/2 ∧ y ∈ Icc a (a+(u-l)) ∧
      reflect s y = x ∧ ∀ i, reflect s (coord a (a+(u-l)) i) =
        coord l u (if s then i else !i) := by
  by_cases h : 0 ≤ l
  · refine ⟨true, l, x, h, by linarith, ⟨hx.1, by linarith [hx.2]⟩, rfl, ?_⟩
    intro i
    cases i <;> simp [reflect, coord]
  · have h' : u ≤ 0 := nonpos_of_mul_nonneg_right hs (lt_of_not_ge h)
    refine ⟨false, -u, -x, by linarith, by linarith, ⟨by linarith [hx.2], by linarith [hx.1]⟩, by simp [reflect], ?_⟩
    intro i
    cases i <;> simp [reflect, coord]

private def squareVertex (l u m v : ℝ) (i : Corner) : UnitSphere :=
  inverseStereo (plane (coord l u (i 0)) (coord m v (i 1)))

private theorem squareHull16_ordered {l u m v x y : ℝ}
    (hl : -(3:ℝ)/2 ≤ l) (hu : u ≤ 3/2) (hm : -(3:ℝ)/2 ≤ m) (hv : v ≤ 3/2)
    (hsx : 0 ≤ l*u) (hsy : 0 ≤ m*v) (hsq : u-l = v-m) (hx : x ∈ Icc l u) (hy : y ∈ Icc m v) :
    let S := squareVertex l u m v
    let e := fun p q : Corner => chordSq (S p) (S q)
    Metric.infDist (inverseStereo (plane x y) : E3) (convexHull ℝ (range fun i => (S i : E3))) ≤
      chiSq (16/13) (max (e ![false,false] ![true,false]) (e ![false,true] ![true,true])) +
      chiSq (16/13) (max (e ![false,false] ![false,true]) (e ![true,false] ![true,true])) := by
  obtain ⟨s,a,X,ha,ha',hX,hx',qa⟩ := axis_reorient hl hu hsx hx
  obtain ⟨t,b,Y,hb,hb',hY,hy',qb⟩ := axis_reorient hm hv hsy hy
  rw [← hsq] at hb' hY qb
  have H := square_hull16 s t ha hb (sub_nonneg.mpr (hx.1.trans hx.2)) ha' hb' hX hY
  let flip (i : Corner) (k : Fin 2) : Bool :=
    if (if k = 0 then s else t) then i k else !(i k)
  have hflip : Function.Surjective flip := by
    intro i
    refine ⟨flip i, funext fun k => ?_⟩
    fin_cases k <;> cases s <;> cases t <;> simp [flip]
  let S := squareVertex l u m v
  let e := fun p q : Corner => chordSq (S p) (S q)
  let W (i : Corner) :=
    inverseStereo (plane (reflect s (coord a (a+(u-l)) (i 0)))
      (reflect t (coord b (b+(u-l)) (i 1))))
  let E := fun p q : Corner => chordSq (W p) (W q)
  change Metric.infDist (inverseStereo (plane (reflect s X) (reflect t Y)) : E3)
    (convexHull ℝ (range fun i : Corner => (W i : E3))) ≤
      chiSq (16/13) (max (E ![false,false] ![true,false]) (E ![false,true] ![true,true])) +
      chiSq (16/13) (max (E ![false,false] ![false,true]) (E ![true,false] ![true,true])) at H
  have hw (i : Corner) : W i = S (flip i) := by
    dsimp [W]
    rw [qa,qb]
    rfl
  have hr : (range fun i => (W i : E3)) = range fun i => (S i : E3) := by
    simp only [hw]
    exact hflip.range_comp (fun i => (S i : E3))
  have he (i j : Corner) : E i j = e (flip i) (flip j) := by
    dsimp only [E,e]
    rw [hw,hw]
  simp only [hx',hy',hr,he] at H
  have ecomm (i j : Corner) : e i j = e j i := chordSq_comm _ _
  have fvec (f g : Bool) : flip ![f,g] = ![if s then f else !f, if t then g else !g] := by
    funext k
    fin_cases k <;> rfl
  change _ ≤ chiSq _ (max (e ![false,false] ![true,false]) (e ![false,true] ![true,true])) +
    chiSq _ (max (e ![false,false] ![false,true]) (e ![true,false] ![true,true]))
  simp only [fvec] at H
  cases s <;> cases t <;> simpa only [ite_true, Bool.false_eq_true, ite_false,
    Bool.not_true, Bool.not_false, ecomm, max_comm] using H

private theorem sphereCorner_square (B : Block) (j : Fin 3) (i : Corner) :
    B.sphereCorner j.succ.castSucc i =
      squareVertex (B.lower j.succ 0) (B.upper j.succ 0) (B.lower j.succ 1) (B.upper j.succ 1) i := by
  rw [Block.sphereCorner, Fin.lastCases_castSucc]
  congr 1
  ext k
  fin_cases k <;> rfl

theorem hull16_weights : G5_1With delta16 := by
  intro B hB i z hz
  refine Fin.lastCases ?_ (fun j => ?_) i z hz
  · intro z hz
    simpa [HullWeightsWith, delta16, Block.delta] using Tasks.G5.Task_G5_1.proof B hB (Fin.last 4) z hz
  · refine Fin.cases ?_ (fun j => ?_) j
    · intro z hz
      simpa [HullWeightsWith, delta16, Fin.castSucc_zero, Block.delta, show (0 : Fin 5) ≠ Fin.last 4 by decide]
        using Tasks.G5.Task_G5_1.proof B hB (0 : Fin 5) z hz
    · intro z hz
      rw [InComponent, Fin.lastCases_castSucc] at hz
      obtain ⟨q,hq,rfl⟩ := hz
      have hplane : q = plane (q 0) (q 1) := by ext k; fin_cases k <;> rfl
      let i : Fin 5 := j.succ.castSucc
      let V (a : Corner) : E3 := B.sphereCorner i a
      have hb := hB.2.2.2.2.2 j
      have hbound := squareHull16_ordered (hb 0).1 (hb 0).2.1 (hb 1).1 (hb 1).2.1
        (hb 0).2.2 (hb 1).2.2 (hB.2.2.2.2.1 j) (hq 0) (hq 1)
      have hilast : i ≠ Fin.last 4 := Fin.castSucc_ne_last _
      have hi0 : i ≠ 0 := Fin.succ_ne_zero j.castSucc
      have hdist : Metric.infDist (inverseStereo q : E3) (convexHull ℝ (range V)) ≤ delta16 B i := by
        simp only [delta16, hilast, hi0, ite_false, V, i, sphereCorner_square]
        rw [hplane]
        exact hbound
      obtain ⟨w,hw,hm⟩ := nearestHullWeights (inverseStereo q : E3) V
      obtain ⟨p,hp,he⟩ := ((finite_range V).isCompact_convexHull ℝ).exists_infDist_eq_dist
        ((range_nonempty V).mono (subset_convexHull ℝ _)) (inverseStereo q : E3)
      refine ⟨w,hw,?_⟩
      apply (hm p hp).trans
      rw [← dist_eq_norm, ← he]
      exact hdist

private theorem delta16_nonneg (B : Block) (hB : B.admissible) (i : Fin 5) :
    0 ≤ delta16 B i := by
  let a : Corner := fun _ => false
  obtain ⟨w,hw⟩ := hull16_weights B hB i _ (sphereCorner_inComponent B hB i a)
  exact (norm_nonneg _).trans hw.2

theorem delta16_le (B : Block) (i : Fin 5) : delta16 B i ≤ B.delta i := by
  unfold delta16 Block.delta
  split_ifs
  · rfl
  · rfl
  · have mono {x : ℝ} (hx : 0 ≤ x) : chiSq (16/13) x ≤ chiSq 1 x := by
      unfold chiSq
      apply add_le_add
      · exact div_le_div_of_nonneg_left hx (by norm_num) (by norm_num)
      · exact div_le_div_of_nonneg_left (sq_nonneg x) (by norm_num) (by norm_num)
    have edge {v₁ v₂ v₃ v₄ : UnitSphere} :
        chiSq (16/13) (max (chordSq v₁ v₂) (chordSq v₃ v₄)) ≤
          max (chiSq 1 (chordSq v₁ v₂)) (chiSq 1 (chordSq v₃ v₄)) := by
      rcases le_total (chordSq v₁ v₂) (chordSq v₃ v₄) with h | h
      · rw [max_eq_right h]
        exact (mono (Tasks.G5.Task_G5_4.chordSq_nonneg _ _)).trans (le_max_right _ _)
      · rw [max_eq_left h]
        exact (mono (Tasks.G5.Task_G5_4.chordSq_nonneg _ _)).trans (le_max_left _ _)
    exact add_le_add edge edge

private theorem dotBound16_le (B : Block) (hB : B.admissible) (i j : Fin 5) :
    dotBoundWith delta16 B i j ≤ B.dotBound i j := by
  unfold dotBoundWith Block.dotBound
  split_ifs
  · rfl
  · have hi := delta16_le B i
    have hj := delta16_le B j
    have hδi := delta16_nonneg B hB i
    have hδj := delta16_nonneg B hB j
    have hi₀ := hδi.trans hi
    gcongr

theorem directedError16_le (B : Block) (hB : B.admissible) (k : ℕ) (i j : Fin 5) :
    directedErrorWith delta16 B k i j ≤ B.directedError k i j := by
  unfold directedErrorWith Block.directedError
  split_ifs
  · rfl
  · exact mul_le_mul_of_nonneg_left (delta16_le B i) (by norm_num)
  · dsimp only
    have hd := delta16_le B i
    have hd₀ := delta16_nonneg B hB i
    have hbase : 2 + 2 * dotBoundWith delta16 B i j ≤ 2 + 2 * B.dotBound i j := by
      linarith [dotBound16_le B hB i j]
    let c : Corner := fun _ => false
    let p := B.sphereCorner i c
    let q := B.sphereCorner j c
    have hp := sphereCorner_inComponent B hB i c
    have hq := sphereCorner_inComponent B hB j c
    obtain ⟨wp,hwp⟩ := hull16_weights B hB i p hp
    obtain ⟨wq,hwq⟩ := hull16_weights B hB j q hq
    have h := Tasks.G5.Task_G5_4.inner_segments_le_with B i j hp hq hwp hwq
      (t := 1) (u := 1) (by norm_num) (by norm_num)
    simp only [one_smul, add_sub_cancel] at h
    have hinner : -1 ≤ ⟪(p : E3), (q : E3)⟫_ℝ := by
      simpa only [SphericalGeometry.sphere_norm, mul_one] using
        neg_le_of_abs_le (abs_real_inner_le_norm (p : E3) (q : E3))
    have hbase₀ : 0 ≤ 2 + 2 * dotBoundWith delta16 B i j := by linarith
    have hbaseold₀ := hbase₀.trans hbase
    have hdiam : 0 ≤ B.diameterSq i := by
      obtain ⟨v,w,he⟩ := Tasks.G5.Task_G5_4.proof.diameterSq_attained B hB i
      rw [← he]
      exact Tasks.G5.Task_G5_4.chordSq_nonneg _ _
    gcongr

theorem energyError16_le (B : Block) (hB : B.admissible) (m : ℕ) (c : ℕ → ℕ) :
    energyErrorWith delta16 B m c ≤ B.energyError m c := by
  unfold energyErrorWith Block.energyError
  dsimp only
  have h (k : ℕ) : (∑ i : Fin 5, ∑ j : Fin 5, directedErrorWith delta16 B k i j) ≤
      ∑ i : Fin 5, ∑ j : Fin 5, B.directedError k i j :=
    Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => directedError16_le B hB k i j
  exact add_le_add (mul_le_mul_of_nonneg_left (h 1) (Nat.cast_nonneg _))
    (Finset.sum_le_sum fun k _ => mul_le_mul_of_nonneg_left (h k) (Nat.cast_nonneg _))

/-- Lemma 9.3 using the strengthened square error. -/
theorem directed_replacement16 : G5_2With delta16 :=
  Tasks.G5.Task_G5_2.DirectedReplacement.proof_of_jensen_with hull16_weights
    (fun B _ i j v z w₁ w₂ hv hz hw₁ hw₂ => by
      have h := Tasks.G5.Task_G5_4.inner_segments_le_with B i j hv hz hw₁ hw₂
        (t := 1) (u := 1) (by norm_num) (by norm_num)
      simpa only [one_smul, add_sub_cancel] using h)
    (fun w x m M n hm hmM hw hx => (lemma96_via_support w x m M n hm hmM hw.1 hw.2 hx).2)

/-- Pointwise Theorem 8.1 with 16/13 in equation (115). -/
theorem theorem81_16_pointwise (B : Block) (m : ℕ) (c : ℕ → ℕ) (p : Parameters)
    (hB : B.admissible) (hp : B.contains p) :
    B.minVertexEnergy (mixedPotential m c) - energyErrorWith delta16 B m c ≤
      energy (mixedPotential m c) (avatar p) :=
  energyBlockLowerBound_with hull16_weights directed_replacement16 B m c p hB hp

/-- The attained minimum version of the strengthened Theorem 8.1. -/
theorem theorem81_16 (B : Block) (m : ℕ) (c : ℕ → ℕ) (hB : B.admissible) (v : ℝ)
    (hv : IsLeast {e : ℝ | ∃ p, B.contains p ∧ energy (mixedPotential m c) (avatar p) = e} v) :
    B.minVertexEnergy (mixedPotential m c) - energyErrorWith delta16 B m c ≤ v := by
  obtain ⟨p,hp,rfl⟩ := hv.1
  exact theorem81_16_pointwise B m c p hB hp

end FivePointEnergy.PaperV4
