module

public import FivePointEnergy.Tasks.G1.Task_G1_3
import FivePointEnergy.Tasks.G1.Task_G1_7
import FivePointEnergy.Tasks.G1.SimpleRootContinuation
import FivePointEnergy.PaperV4.CaseOneCore
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Topology.Algebra.Polynomial

/-! The exact sample signs and their continuation in Schwartz v4, §4.5. -/

@[expose] public section

open Set Polynomial FivePointEnergy.TaskStatements.G1

namespace FivePointEnergy.Tasks.G1.Paper45

open Task_G1_3.LowerOfRoots

noncomputable def sample : Case → ℝ
  | .low => 3
  | .middle => 10
  | .high => 14

theorem sample_mem (c : Case) : sample c ∈ c.interval := by
  cases c <;> norm_num [sample, Case.interval, sPlus]

/-- The root theorem used in the proof of the interpolation inequality. -/
theorem roots (c : Case) (s : ℝ) (hs : s ∈ c.interval) :
    FourSimpleRoots (psi s (interpolant c s)) := by
  cases c with
  | low => exact FivePointEnergy.PaperV4.lemma46_caseOne s hs
  | middle =>
      obtain ⟨_, _, _, _, _, h⟩ := Task_G1_7.proof s ⟨hs.1, hs.2.trans (by norm_num)⟩
      exact h
  | high =>
      rw [← Task_G1_1.proof.sameCases s]
      obtain ⟨_, _, _, _, _, h⟩ := Task_G1_7.proof s
        ⟨by linarith [hs.1], hs.2.trans (by norm_num [sPlus])⟩
      exact h

private theorem exponent_pos (c : Case) (s : ℝ) (hs : s ∈ c.interval) : 0 < s := by
  cases c <;> simp only [Case.interval, Set.mem_Ioc, Set.mem_Icc] at hs <;> linarith [hs.1]

private theorem rhs_continuous (i : Fin 5) : Continuous (fun s => rhs s i) := by
  fin_cases i <;> simp [rhs] <;> fun_prop (disch := positivity)

@[fun_prop] private theorem coeff_continuous (c : Case) (i : Fin 5) :
    Continuous (fun s => coeff c s i) := by
  unfold coeff
  exact (continuous_finsetSum _ fun j _ => continuous_const.mul (rhs_continuous j)).div_const _

@[fun_prop] private theorem continuous_eval_polynomial (P : Polynomial ℝ) :
    Continuous (fun x : ℝ => P.eval x) :=
  Polynomial.continuous P

private theorem eval_continuous (c : Case) :
    Continuous (fun p : ℝ × ℝ => (psi p.1 (interpolant c p.1)).eval p.2) := by
  simp only [psi_eval, interpolant, derivative_sum, derivative_mul, derivative_C, zero_mul,
    zero_add, eval_finsetSum, eval_mul, eval_C]
  fun_prop (disch := exact coeff_continuous c _)

private theorem derivative_eval_continuous (c : Case) :
    Continuous (fun p : ℝ × ℝ => (psi p.1 (interpolant c p.1)).derivative.eval p.2) := by
  simp only [psi, interpolant, derivative_sub, derivative_sum, derivative_mul, derivative_C,
    zero_mul, zero_add, eval_finsetSum, eval_add, eval_sub, eval_mul, eval_C]
  fun_prop (disch := exact coeff_continuous c _)

/-- Evaluation on the rightmost root-free interval at the three sample exponents. -/
theorem sample_sign (c : Case) : 0 < (psi (sample c) (interpolant c (sample c))).eval 3 :=
  rightSign_of_matching (exponent_pos c _ (sample_mem c))
    (Task_G1_1.matching_field c _) (roots c _ (sample_mem c))

private theorem interval_ordConnected (c : Case) : c.interval.OrdConnected := by
  cases c <;> unfold Case.interval <;> infer_instance

private theorem unique_root_in (c : Case) (s : c.interval) (i : Bool) :
    ∃! t : Ioo (if i then 1 else 0 : ℝ) (if i then 2 else 1),
      (psi s (interpolant c s)).eval (t : ℝ) = 0 := by
  obtain ⟨u, hu, v, hv, hiff, _⟩ := roots c s s.property
  cases i
  · refine ⟨⟨u, hu⟩, (hiff u ⟨hu.1.le, by linarith [hu.2]⟩).2 (Or.inl rfl), ?_⟩
    intro t ht
    have h : (t : ℝ) ∈ Ioo 0 1 := t.property
    apply Subtype.ext
    rcases (hiff t ⟨h.1.le, by linarith [h.2]⟩).1 ht with he | he | he | he
    · exact he
    all_goals linarith [h.2, hv.1]
  · refine ⟨⟨v, hv⟩, (hiff v ⟨by linarith [hv.1], by linarith [hv.2]⟩).2 (by simp), ?_⟩
    intro t ht
    have h : (t : ℝ) ∈ Ioo 1 2 := t.property
    apply Subtype.ext
    rcases (hiff t ⟨by linarith [h.1], by linarith [h.2]⟩).1 ht with he | he | he | he
    · linarith [h.1, hu.2]
    · linarith [h.1]
    · exact he
    · linarith [h.2]

/-- The two nonconstant roots extend continuously throughout their exponent
interval. The other two branches are the constant roots `1` and `2`. -/
theorem critical_branches (c : Case) (i : Bool) :
    ∃ r : c.interval → ℝ, Continuous r ∧ ∀ s : c.interval,
      r s ∈ Ioo (if i then 1 else 0 : ℝ) (if i then 2 else 1) ∧
      (psi s (interpolant c s)).eval (r s) = 0 ∧
      (psi s (interpolant c s)).derivative.eval (r s) ≠ 0 := by
  let r (s : c.interval) := (unique_root_in c s i).exists.choose
  have hz (s : c.interval) : (psi s (interpolant c s)).eval (r s : ℝ) = 0 :=
    (unique_root_in c s i).exists.choose_spec
  have hr (s : c.interval) : (psi s (interpolant c s)).derivative.eval (r s : ℝ) ≠ 0 := by
    obtain ⟨u, _, v, _, hiff, hsimple⟩ := roots c s s.property
    have hi : (r s : ℝ) ∈ Icc (0 : ℝ) 4 := by
      have h := (r s).property
      cases i <;> simp only [Bool.false_eq_true, ↓reduceIte] at h <;>
        constructor <;> linarith [h.1, h.2]
    have he := (hiff _ hi).1 (hz s)
    exact hsimple _ (by simpa using he)
  have hcoords : Continuous (fun p : c.interval × ℝ => ((p.1 : ℝ), p.2)) :=
    (continuous_subtype_val.comp continuous_fst).prodMk continuous_snd
  refine ⟨fun s => (r s : ℝ), ?_, fun s => ⟨(r s).property, hz s, hr s⟩⟩
  refine SimpleRootContinuation.continuous_branch
    ((eval_continuous c).comp hcoords) ((derivative_eval_continuous c).comp hcoords)
    (fun s t => (psi s (interpolant c s)).hasDerivAt t) _
    (fun s => ⟨(r s).property, hz s, hr s⟩) ?_
  intro s t ht he
  obtain ⟨x, _, hx⟩ := unique_root_in c s i
  exact congrArg Subtype.val ((hx ⟨t, ht⟩ he).trans (hx (r s) (hz s)).symm)

/-- A continuous simple critical point keeps the sign of its derivative from
the sample exponent. -/
theorem derivative_orientation (c : Case) (r : c.interval → ℝ) (hr : Continuous r)
    (hnz : ∀ s : c.interval, (psi s (interpolant c s)).derivative.eval (r s) ≠ 0)
    (s : c.interval) :
    0 < (psi s (interpolant c s)).derivative.eval (r s) ↔
      0 < (psi (sample c) (interpolant c (sample c))).derivative.eval
        (r ⟨sample c, sample_mem c⟩) := by
  let f (p : c.interval) := (psi p (interpolant c p)).derivative.eval (r p)
  have hf : Continuous f := (derivative_eval_continuous c).comp (continuous_subtype_val.prodMk hr)
  have hpre : IsPreconnected (Set.range f) := by
    let : PreconnectedSpace c.interval :=
      isPreconnected_iff_preconnectedSpace.mp (interval_ordConnected c).isPreconnected
    simpa using isPreconnected_univ.image f hf.continuousOn
  have same (p q : c.interval) (hpos : 0 < f p) : 0 < f q := by
    by_contra! hneg
    have hzero : (0 : ℝ) ∈ Set.range f :=
      hpre.ordConnected.out ⟨q, rfl⟩ ⟨p, rfl⟩ ⟨hneg, hpos.le⟩
    obtain ⟨x, hx⟩ := hzero
    exact hnz x hx
  exact ⟨same s _, same _ s⟩

/-- Both moving simple roots preserve their derivative sign from the sample. -/
theorem moving_root_orientation (c : Case) (i : Bool) :
    ∃ r : c.interval → ℝ, Continuous r ∧ ∀ s : c.interval,
      r s ∈ Ioo (if i then 1 else 0 : ℝ) (if i then 2 else 1) ∧
      (psi s (interpolant c s)).eval (r s) = 0 ∧
      (0 < (psi s (interpolant c s)).derivative.eval (r s) ↔
        0 < (psi (sample c) (interpolant c (sample c))).derivative.eval
          (r ⟨sample c, sample_mem c⟩)) := by
  obtain ⟨r, hr, h⟩ := critical_branches c i
  exact ⟨r, hr, fun s => ⟨(h s).1, (h s).2.1,
    derivative_orientation c r hr (fun p => (h p).2.2) s⟩⟩

/-- The two matched roots are constant branches and their derivative signs
also agree with those at the sample exponent. -/
theorem matched_root_orientation (c : Case) {t : ℝ} (ht : t = 1 ∨ t = 2)
    (s : c.interval) :
    0 < (psi s (interpolant c s)).derivative.eval t ↔
      0 < (psi (sample c) (interpolant c (sample c))).derivative.eval t := by
  apply derivative_orientation c (fun _ => t) continuous_const _ s
  intro p
  obtain ⟨_, _, _, _, _, hh⟩ := roots c p p.property
  exact hh t (by rcases ht with rfl | rfl <;> simp)

private theorem positive_derivative_iff_right {P : Polynomial ℝ} {a b z : ℝ}
    (hz : z ∈ Ioo a b) (hr : P.eval a = 0) (hs : P.derivative.eval a ≠ 0)
    (hnz : ∀ t ∈ Ioo a b, P.eval t ≠ 0) :
    0 < P.derivative.eval a ↔ 0 < P.eval z := by
  obtain ⟨Q, hQ⟩ := (dvd_iff_isRoot.mpr hr : X - C a ∣ P)
  have ha : P.derivative.eval a = Q.eval a := by simp [hQ, derivative_mul, derivative_sub]
  have hright (t : ℝ) : P.eval t = (t - a) * Q.eval t := by simp [hQ]
  have hseg : ∀ t ∈ Icc a z, Q.eval t ≠ 0 := by
    intro t ht he
    rcases eq_or_lt_of_le ht.1 with rfl | hlt
    · exact hs (ha.trans he)
    · exact hnz t ⟨hlt, ht.2.trans_lt hz.2⟩ (by rw [hright, he, mul_zero])
  have same : 0 < Q.eval a ↔ 0 < Q.eval z := by
    constructor
    · intro hl
      by_contra! hu
      obtain ⟨t, ht, hh⟩ := intermediate_value_Icc' hz.1.le
        (Polynomial.continuous Q).continuousOn ⟨hu, hl.le⟩
      exact hseg t ht hh
    · intro hu
      by_contra! hl
      obtain ⟨t, ht, hh⟩ := intermediate_value_Icc hz.1.le
        (Polynomial.continuous Q).continuousOn ⟨hl, hu.le⟩
      exact hseg t ht hh
  rw [ha, hright, mul_pos_iff_of_pos_left (sub_pos.mpr hz.1)]
  exact same

/-- Continue the orientation at the fixed root `2` from the exact sample.
The four simple roots then give the signs on all five complementary intervals. -/
theorem continued_sign (c : Case) (s : ℝ) (hs : s ∈ c.interval) :
    0 < (psi s (interpolant c s)).eval 3 := by
  have simple (p : c.interval) : (psi p (interpolant c p)).derivative.eval 2 ≠ 0 := by
    obtain ⟨_, _, _, _, _, hh⟩ := roots c p p.property
    exact hh 2 (by simp)
  have comparison (p : c.interval) :
      0 < (psi p (interpolant c p)).derivative.eval 2 ↔ 0 < (psi p (interpolant c p)).eval 3 := by
    obtain ⟨u, hu, v, hv, hiff, _⟩ := roots c p p.property
    refine positive_derivative_iff_right (b := 4) (by norm_num)
      ((hiff 2 (by norm_num)).mpr (by simp)) (simple p) ?_
    intro t ht he
    rcases (hiff t ⟨by linarith [ht.1], ht.2.le⟩).mp he with h | h | h | h
    all_goals linarith [hu.2, hv.2, ht.1]
  exact (comparison ⟨s, hs⟩).mp
    ((matched_root_orientation c (Or.inr rfl) ⟨s, hs⟩).mpr
      ((comparison ⟨sample c, sample_mem c⟩).mpr (sample_sign c)))

/-- In the coordinate `t = 4 - r²`, the approximation error `H_s = 1 - ratio`
has strict minima at 1 and 2 and strict maxima at the two interlacing roots. -/
def ExtremumPattern (s : ℝ) (P : Polynomial ℝ) : Prop :=
  ∃ u ∈ Ioo (0 : ℝ) 1, ∃ v ∈ Ioo (1 : ℝ) 2,
    StrictAntiOn (ratio s P) (Icc 0 u) ∧
    StrictMonoOn (ratio s P) (Icc u 1) ∧
    StrictAntiOn (ratio s P) (Icc 1 v) ∧
    StrictMonoOn (ratio s P) (Icc v 2) ∧
    StrictAntiOn (ratio s P) (Icc 2 4)

/-- The paper's error function in the chord variable is the complement of the
ratio used in the monotonicity statement. -/
theorem error_eq (s : ℝ) (P : Polynomial ℝ) {t : ℝ} (ht : t ≤ 4) :
    Task_G1_1.H s P (Real.sqrt (4 - t)) = 1 - ratio s P t := by
  have h := sub_nonneg.mpr ht
  unfold Task_G1_1.H ratio
  rw [Real.sq_sqrt h, show 4 - (4 - t) = t by ring, Real.sqrt_eq_rpow, ← Real.rpow_mul h]
  rw [show (1 / 2 : ℝ) * s = s / 2 by ring, mul_comm]

private theorem extrema_of_sign {s : ℝ} {P : Polynomial ℝ} (hs : 0 < s)
    (hroots : FourSimpleRoots (psi s P)) (h3 : 0 < (psi s P).eval 3) :
    ExtremumPattern s P := by
  obtain ⟨u, hu, v, hv, h1, h2, h3', h4, h5⟩ := alternatingSigns hroots h3
  exact ⟨u, hu, v, hv, ratio_strictAntiOn hs (by linarith [hu.2]) h1,
    ratio_strictMonoOn hs (by norm_num) h2, ratio_strictAntiOn hs (by linarith [hv.2]) h3',
    ratio_strictMonoOn hs (by norm_num) h4, ratio_strictAntiOn hs le_rfl h5⟩

theorem sample_extrema (c : Case) : ExtremumPattern (sample c) (interpolant c (sample c)) :=
  extrema_of_sign (exponent_pos c _ (sample_mem c)) (roots c _ (sample_mem c)) (sample_sign c)

theorem continued_extrema (c : Case) (s : ℝ) (hs : s ∈ c.interval) :
    ExtremumPattern s (interpolant c s) :=
  extrema_of_sign (exponent_pos c s hs) (roots c s hs) (continued_sign c s hs)

theorem pointwise_lower (c : Case) (s : ℝ) (hs : s ∈ c.interval) :
    PointwiseLower s (interpolant c s) := by
  obtain ⟨u, hu, v, hv, hsign⟩ := alternatingSigns (roots c s hs) (continued_sign c s hs)
  exact lowerOfSigns (exponent_pos c s hs) (Task_G1_1.matching_field c s) hu hv hsign

end FivePointEnergy.Tasks.G1.Paper45
