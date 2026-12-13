module

public import FivePointEnergy.TaskStatements.G5
public import FivePointEnergy.Tasks.G5.Task_G5_2.JensenGap
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-! The one-sided energy replacement estimate, conditional on the two geometric inputs. -/

@[expose] public section

noncomputable section

open scoped BigOperators InnerProductSpace

namespace FivePointEnergy.Tasks.G5.Task_G5_2.DirectedReplacement

open FivePointEnergy FivePointEnergy.Contracts FivePointEnergy.TaskStatements.G5

theorem corner_mem (B : Block) (hB : B.admissible) (i : Fin 5) (a : Corner) :
    InComponent B i (B.sphereCorner i a) := by
  induction i using Fin.lastCases with
  | last => simp only [InComponent, Block.sphereCorner, Fin.lastCases_last]
  | cast j =>
    simp only [InComponent, Block.sphereCorner, Fin.lastCases_castSucc]
    refine ⟨B.corner j a, ?_, rfl⟩
    intro d
    change B.lower j d ≤ (if a d then B.upper j d else B.lower j d) ∧
      (if a d then B.upper j d else B.lower j d) ≤ B.upper j d
    cases a d <;> simp [hB.1 j d]

private theorem pointmass {δ : Block → Fin 5 → ℝ} (B : Block) (i : Fin 5) (a : Corner) (hn : 0 ≤ δ B i) :
    HullWeightsWith δ B i (B.sphereCorner i a) (fun b => if b = a then 1 else 0) := by
  classical
  have hpoint : weightedCorner B i (fun b => if b = a then 1 else 0) =
      (B.sphereCorner i a : E3) := by
    simp [weightedCorner]
  refine ⟨⟨fun b => ?_, by simp⟩, ?_⟩
  · change 0 ≤ (if b = a then (1 : ℝ) else 0)
    split <;> norm_num
  · simpa [hpoint]

def base (x : E3) (z : UnitSphere) : ℝ := 2 + 2 * ⟪x, (z : E3)⟫_ℝ

private theorem base_eq (v z : UnitSphere) :
    base (v : E3) z = 4 - chordSq v z := by
  simp only [base, chordSq, dist_eq_norm, norm_sub_sq_real, SphericalGeometry.sphere_norm]
  ring

private theorem base_nonneg (v z : UnitSphere) : 0 ≤ base (v : E3) z := by
  rw [base_eq]
  exact sub_nonneg.mpr (chordSq_le_four v z)

private theorem abs_base_sub_le (x y : E3) (z : UnitSphere) :
    |base x z - base y z| ≤ 2 * ‖x - y‖ := by
  have e : base x z - base y z = 2 * ⟪x - y, (z : E3)⟫_ℝ := by
    simp only [base, inner_sub_left]
    ring
  rw [e, abs_mul, abs_of_nonneg (by norm_num : (0:ℝ) ≤ 2)]
  gcongr
  simpa only [SphericalGeometry.sphere_norm, mul_one] using
    abs_real_inner_le_norm (x - y) (z : E3)

private theorem chord_le_diameter (B : Block) (i : Fin 5) (a b : Corner) :
    chordSq (B.sphereCorner i a) (B.sphereCorner i b) ≤ B.diameterSq i := by
  unfold Block.diameterSq maxOver
  exact Finset.le_sup' (fun p : Corner × Corner =>
    chordSq (B.sphereCorner i p.1) (B.sphereCorner i p.2)) (Finset.mem_univ (a, b))

/-- The derivative estimate along the segment in §9.7. The affine chord base
has slope at most two in absolute value in the arc-length parameter. -/
theorem replacementSegmentPowers (k : ℕ) (u y T L δ : ℝ)
    (hu : u ∈ Set.Icc (0 : ℝ) T) (hy : y ∈ Set.Icc (0 : ℝ) T)
    (hL : 0 ≤ L) (hLδ : L ≤ δ) (hmove : |u - y| ≤ 2 * L) :
    u ^ k - y ^ k ≤ 2 * (k : ℝ) * T ^ (k - 1) * δ := by
  have hT : 0 ≤ T := hu.1.trans hu.2
  by_cases hL0 : L = 0
  · rw [hL0, mul_zero, abs_nonpos_iff] at hmove
    rw [sub_eq_zero.mp hmove, sub_self]
    have hδ : 0 ≤ δ := hL.trans hLδ
    positivity
  have hLpos : 0 < L := lt_of_le_of_ne hL (Ne.symm hL0)
  let a := (y - u) / L
  let g (t : ℝ) := u + t * a
  have hzero : g 0 = u := by simp [g]
  have hend : g L = y := by
    dsimp only [g, a]
    field_simp
    ring
  have hslope : |a| ≤ 2 := by
    rw [show a = (y - u) / L from rfl, abs_div, abs_sub_comm,
      abs_of_pos hLpos, div_le_iff₀ hLpos]
    exact hmove
  have hrange {t : ℝ} (ht : t ∈ Set.Icc (0 : ℝ) L) : g t ∈ Set.Icc (0 : ℝ) T := by
    have hfrac : t / L ∈ Set.Icc (0 : ℝ) 1 :=
      ⟨div_nonneg ht.1 hL, (div_le_one hLpos).2 ht.2⟩
    have hg : g t = (1 - t / L) * u + (t / L) * y := by
      dsimp only [g, a]
      ring
    rw [hg]
    refine ⟨add_nonneg (mul_nonneg (sub_nonneg.mpr hfrac.2) hu.1)
      (mul_nonneg hfrac.1 hy.1), ?_⟩
    calc
      _ ≤ (1 - t / L) * T + (t / L) * T := add_le_add
        (mul_le_mul_of_nonneg_left hu.2 (sub_nonneg.mpr hfrac.2))
        (mul_le_mul_of_nonneg_left hy.2 hfrac.1)
      _ = T := by ring
  have hderiv (t : ℝ) : HasDerivAt (fun s => g s ^ k)
      ((k : ℝ) * g t ^ (k - 1) * a) t := by
    have h := ((hasDerivAt_id t).mul_const a).const_add u
    simpa only [g, id_eq, one_mul] using h.fun_pow k
  have hbound (t : ℝ) (ht : t ∈ Set.Icc (0 : ℝ) L) :
      ‖(k : ℝ) * g t ^ (k - 1) * a‖ ≤ 2 * (k : ℝ) * T ^ (k - 1) := by
    rw [Real.norm_eq_abs, abs_mul, abs_of_nonneg (mul_nonneg (Nat.cast_nonneg _) (pow_nonneg (hrange ht).1 _))]
    calc
      _ ≤ (k : ℝ) * T ^ (k - 1) * 2 := by
        exact mul_le_mul
          (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (hrange ht).1 (hrange ht).2 _)
            (Nat.cast_nonneg _)) hslope (abs_nonneg _) (by positivity)
      _ = _ := by ring
  let g' (t : ℝ) := (k : ℝ) * g t ^ (k - 1) * a
  have hg : Continuous g := continuous_const.add (continuous_id.mul continuous_const)
  have hg' : Continuous g' := (continuous_const.mul (hg.pow _)).mul continuous_const
  have hi := intervalIntegral.integral_eq_sub_of_hasDerivAt (a := 0) (b := L)
    (fun t _ => hderiv t) (hg'.intervalIntegrable _ _)
  have h := intervalIntegral.norm_integral_le_of_norm_le_const (a := 0) (b := L) (f := g')
    (fun t ht => hbound t ⟨(Set.uIoc_of_le hL ▸ ht).1.le, (Set.uIoc_of_le hL ▸ ht).2⟩)
  rw [hi, hend, hzero, Real.norm_eq_abs, abs_sub_comm, sub_zero, abs_of_nonneg hL] at h
  exact (le_abs_self _).trans (h.trans (mul_le_mul_of_nonneg_left hLδ (by positivity)))

/-- The displacement and Jensen terms in (138), for the given geometry. -/
def replacementError (k : ℕ) (T diameterSq δ : ℝ) : ℝ :=
  if k = 1 then 2 * δ else
    (k : ℝ) * (k - 1 : ℕ) / 2 * T ^ (k - 2) * diameterSq + 2 * k * T ^ (k - 1) * δ

/-- The one-sided estimate of Lemma 9.3, independent of the block size. -/
theorem replacement_of_geometry (vertex : Corner → UnitSphere) (v z : UnitSphere)
    (w : Corner → ℝ) (hw : ConvexWeights w) (T diameterSq δ : ℝ) (k : ℕ) (hk : 1 ≤ k)
    (hwδ : ‖(v : E3) - ∑ a, w a • (vertex a : E3)‖ ≤ δ)
    (hvertex : ∀ a, base (vertex a : E3) z ≤ T) (hpoint : base (v : E3) z ≤ T)
    (hdiameter : ∀ a b, chordSq (vertex a) (vertex b) ≤ diameterSq)
    (jensen : ∀ (w x : Corner → ℝ) (m M : ℝ) (n : ℕ),
      0 ≤ m → m ≤ M → ConvexWeights w → (∀ i, x i ∈ Set.Icc m M) →
      (∑ i, w i * x i ^ (n + 2)) - (∑ i, w i * x i) ^ (n + 2) ≤
        ((n + 2 : ℝ) * (n + 1) / 8) * M ^ n * (M - m) ^ 2) :
    (∑ a, w a * directedPotential k (chordSq (vertex a) z)) -
      directedPotential k (chordSq v z) ≤ replacementError k T diameterSq δ := by
  classical
  rcases hw with ⟨hw0, hw1⟩
  let x : Corner → ℝ := fun a => base (vertex a : E3) z
  let u : ℝ := ∑ a, w a * x a
  let y : ℝ := base (v : E3) z
  let X : E3 := ∑ a, w a • (vertex a : E3)
  have hmean : base X z = u := by
    dsimp only [u, x, base, X]
    rw [sum_inner]
    simp only [real_inner_smul_left]
    calc
      2 + 2 * (∑ a, w a * ⟪(vertex a : E3), (z : E3)⟫_ℝ) =
          (∑ a, w a * 2) + 2 * (∑ a, w a * ⟪(vertex a : E3), (z : E3)⟫_ℝ) := by
        rw [← Finset.sum_mul, hw1, one_mul]
      _ = _ := by
        rw [Finset.mul_sum, ← Finset.sum_add_distrib]
        apply Finset.sum_congr rfl
        intro a _
        ring
  let L := ‖(v : E3) - X‖
  have hmove : |u - y| ≤ 2 * L := by
    rw [← hmean]
    have h := abs_base_sub_le X (v : E3) z
    rw [norm_sub_rev] at h
    exact h
  have hx0 : ∀ a, 0 ≤ x a := fun a => base_nonneg _ _
  have hy0 : 0 ≤ y := base_nonneg _ _
  have hxT : ∀ a, x a ≤ T := hvertex
  have hyT : y ≤ T := hpoint
  have hu0 : 0 ≤ u := Finset.sum_nonneg fun a _ => mul_nonneg (hw0 a) (hx0 a)
  have huT : u ≤ T := calc
    _ ≤ ∑ a, w a * T := Finset.sum_le_sum fun a _ => mul_le_mul_of_nonneg_left (hxT a) (hw0 a)
    _ = T := by rw [← Finset.sum_mul, hw1, one_mul]
  have hT0 : 0 ≤ T := hy0.trans hyT
  by_cases hk1 : k = 1
  · subst k
    simp only [replacementError, ite_true, directedPotential, G, pow_one, ← base_eq]
    change (∑ a, w a * -x a) - -y ≤ 2 * δ
    simp only [mul_neg, Finset.sum_neg_distrib]
    change -u - -y ≤ 2 * δ
    calc
      -u - -y = -(u - y) := by ring
      _ ≤ _ := ((neg_le_abs (u - y)).trans hmove).trans
        (mul_le_mul_of_nonneg_left hwδ (by norm_num))
  obtain ⟨n, rfl⟩ : ∃ n : ℕ, k = n + 2 := ⟨k - 2, by omega⟩
  have hk' : n + 2 ≠ 1 := by omega
  obtain ⟨a, _, ha⟩ := Finset.exists_min_image Finset.univ x Finset.univ_nonempty
  obtain ⟨b, _, hb⟩ := Finset.exists_max_image Finset.univ x Finset.univ_nonempty
  have hl (c : Corner) : x a ≤ x c := ha c (Finset.mem_univ _)
  have hh (c : Corner) : x c ≤ x b := hb c (Finset.mem_univ _)
  have hspan : (x b - x a) ^ 2 ≤ 4 * diameterSq := by
    have h := abs_base_sub_le (vertex b : E3) (vertex a : E3) z
    change |x b - x a| ≤ 2 * ‖(vertex b : E3) - (vertex a : E3)‖ at h
    rw [abs_of_nonneg (sub_nonneg.mpr (hl b))] at h
    have hsq := pow_le_pow_left₀ (sub_nonneg.mpr (hl b)) h 2
    have hd := hdiameter b a
    rw [chordSq, dist_eq_norm] at hd
    nlinarith only [hsq, hd]
  have hgap := jensen w x (x a) (x b) n (hx0 a) (hl b) ⟨hw0, hw1⟩ (fun c => ⟨hl c, hh c⟩)
  change (∑ a, w a * x a ^ (n + 2)) - u ^ (n + 2) ≤
    ((n + 2 : ℝ) * (n + 1) / 8) * x b ^ n * (x b - x a) ^ 2 at hgap
  have hgap' : (∑ a, w a * x a ^ (n + 2)) - u ^ (n + 2) ≤
      ((n + 2 : ℝ) * (n + 1) / 2) * T ^ n * diameterSq := by
    refine hgap.trans ?_
    calc
      _ ≤ ((n + 2 : ℝ) * (n + 1) / 8) * T ^ n * (4 * diameterSq) := by
        have hb0 := hx0 b
        have hbT := hxT b
        gcongr
      _ = _ := by ring
  have hdispl : u ^ (n + 2) - y ^ (n + 2) ≤ 2 * (n + 2 : ℝ) * T ^ (n + 1) * δ := by
    simpa only [show n + 2 - 1 = n + 1 by omega, Nat.cast_add, Nat.cast_ofNat] using
      replacementSegmentPowers (n + 2) u y T L δ ⟨hu0, huT⟩ ⟨hy0, hyT⟩
        (norm_nonneg _) hwδ hmove
  simp only [replacementError, ite_false, hk', directedPotential,
    G, ← base_eq, show n + 2 - 2 = n by omega, show n + 2 - 1 = n + 1 by omega, Nat.cast_add,
    Nat.cast_one, Nat.cast_ofNat]
  change (∑ a, w a * x a ^ (n + 2)) - y ^ (n + 2) ≤
    ((n + 2 : ℝ) * (n + 1) / 2) * T ^ n * diameterSq +
      2 * (n + 2 : ℝ) * T ^ (n + 1) * δ
  linarith only [hgap', hdispl]

/-- The one-sided estimate for the directed pairs of an admissible block. -/
theorem proof_of_jensen_with {δ : Block → Fin 5 → ℝ} (h1 : G5_1With δ)
    (hdotBound : ∀ (B : Block), B.admissible → ∀ (i j : Fin 5) (v z : UnitSphere) (w₁ w₂ : Corner → ℝ),
      InComponent B i v → InComponent B j z →
      HullWeightsWith δ B i v w₁ → HullWeightsWith δ B j z w₂ →
      ⟪(v : E3), (z : E3)⟫_ℝ ≤ dotBoundWith δ B i j)
    (jensen : ∀ (w x : Corner → ℝ) (m M : ℝ) (n : ℕ),
      0 ≤ m → m ≤ M → ConvexWeights w → (∀ i, x i ∈ Set.Icc m M) →
      (∑ i, w i * x i ^ (n + 2)) - (∑ i, w i * x i) ^ (n + 2) ≤
        ((n + 2 : ℝ) * (n + 1) / 8) * M ^ n * (M - m) ^ 2) : G5_2With δ := by
  classical
  intro B hB i v hv w hw j z hij hz k hk
  by_cases hi : i = Fin.last 4
  · subst i
    have hv' : v = northPole := by simpa only [InComponent, Fin.lastCases_last] using hv
    subst v
    simp only [directedErrorWith, true_or, ite_true, Block.sphereCorner,
      Fin.lastCases_last, ← Finset.sum_mul, hw.1.2, one_mul, sub_self, le_refl]
  let T : ℝ := 2 + 2 * dotBoundWith δ B i j
  obtain ⟨wz, hwz⟩ := h1 B hB j z hz
  have hdot (p : UnitSphere) (hp : InComponent B i p) (wp : Corner → ℝ)
      (hwp : HullWeightsWith δ B i p wp) : base (p : E3) z ≤ T := by
    have h := hdotBound B hB i j p z wp wz hp hz hwp hwz
    unfold T base
    linarith
  have hvertex (a : Corner) : base (B.sphereCorner i a : E3) z ≤ T :=
    hdot _ (corner_mem B hB i a) _ (pointmass B i a ((norm_nonneg _).trans hw.2))
  simpa only [directedErrorWith, hi, hij, or_self, ite_false, replacementError, T] using
    replacement_of_geometry (B.sphereCorner i) v z w hw.1 T (B.diameterSq i) (δ B i) k hk hw.2
      hvertex (hdot v hv w hw) (chord_le_diameter B i) jensen

theorem proof_of_jensen (h1 : G5_1) (h4 : G5_4)
    (jensen : ∀ (w x : Corner → ℝ) (m M : ℝ) (n : ℕ),
      0 ≤ m → m ≤ M → ConvexWeights w → (∀ i, x i ∈ Set.Icc m M) →
      (∑ i, w i * x i ^ (n + 2)) - (∑ i, w i * x i) ^ (n + 2) ≤
        ((n + 2 : ℝ) * (n + 1) / 8) * M ^ n * (M - m) ^ 2) : G5_2 :=
  proof_of_jensen_with h1 (fun B hB i j v z w₁ w₂ hv hz hw₁ hw₂ => by
    have h := h4.dot_le B hB i j v z w₁ w₂ hv hz hw₁ hw₂ 1 1 (by norm_num) (by norm_num)
    simpa only [one_smul, add_sub_cancel, Block.dotBound, dotBoundWith] using h) jensen

theorem proof (h1 : G5_1) (h4 : G5_4) : G5_2 :=
  proof_of_jensen h1 h4 fun w x m M n hm hmM hw hx =>
    (JensenGap.jensenGap_bounds w x m M n hm hmM hw.1 hw.2 hx).2

end FivePointEnergy.Tasks.G5.Task_G5_2.DirectedReplacement
