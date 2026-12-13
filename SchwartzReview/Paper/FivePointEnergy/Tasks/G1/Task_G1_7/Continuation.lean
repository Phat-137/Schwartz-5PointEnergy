module

public import FivePointEnergy.Tasks.G1.Task_G1_7.Certificate
import FivePointEnergy.Tasks.G1.Task_G1_7.BaseSix
import FivePointEnergy.Tasks.G1.SimpleRootContinuation
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.SpecialFunctions.Pow.Continuity
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.Connected.Clopen

/-! Continuation of the unique derivative root in Schwartz v4, §4.8. -/

noncomputable section

open Set Polynomial

namespace FivePointEnergy.Tasks.G1.Task_G1_7.Continuation

open Certificate

private theorem continuous_eval_derivative :
    Continuous (fun p : ℝ × ℝ => (beta p.1).derivative.eval p.2) := by
  simp only [beta, derivative_sum, derivative_C_mul_X_pow, eval_finsetSum,
    eval_mul, eval_C, eval_pow, eval_X]
  unfold scale Row.eval Row.evalAt Quad.eval u v
  fun_prop (disch := positivity)

private theorem continuous_eval_second :
    Continuous (fun p : ℝ × ℝ => (beta p.1).derivative.derivative.eval p.2) := by
  simp only [beta, derivative_sum, derivative_C_mul_X_pow, eval_finsetSum,
    eval_mul, eval_C, eval_pow, eval_X]
  unfold scale Row.eval Row.evalAt Quad.eval u v
  fun_prop (disch := positivity)

private abbrev Exponents := Icc (6 : ℝ) 16
private abbrev Positions := Icc (0 : ℝ) 4

private theorem root_interior (s : Exponents) (t : Positions)
    (hz : (beta s).derivative.eval (t : ℝ) = 0) : (t : ℝ) ∈ Ioo (0 : ℝ) 4 := by
  obtain ⟨h0, h4⟩ := Certificate.endpoint_signs s s.property
  refine ⟨lt_of_le_of_ne t.property.1 ?_, lt_of_le_of_ne t.property.2 ?_⟩
  · intro he
    rw [← he] at hz
    exact h0.ne hz
  · intro he
    rw [he] at hz
    exact h4.ne' hz

/-- Schwartz §4.8, Cases 2 and 3: every zero is simple and neither endpoint
is a zero, so the count at exponent 6 persists throughout `[6,16]`. -/
public theorem root_count_constant (s : Icc (6 : ℝ) 16) :
    ∃! t : Icc (0 : ℝ) 4, (beta s).derivative.eval (t : ℝ) = 0 := by
  let : PreconnectedSpace Exponents := isPreconnected_iff_preconnectedSpace.mp isPreconnected_Icc
  have hcoords : Continuous (fun p : Exponents × ℝ => ((p.1 : ℝ), p.2)) :=
    (continuous_subtype_val.comp continuous_fst).prodMk continuous_snd
  refine SimpleRootContinuation.unique_on_connected
    (continuous_eval_derivative.comp hcoords) (continuous_eval_second.comp hcoords)
    (fun p x => (beta p).derivative.hasDerivAt x) ?_ ⟨6, by norm_num [Exponents]⟩
    base_root_count s
  intro p t hz
  change (beta p).derivative.eval (t : ℝ) = 0 at hz
  change (t : ℝ) ∈ Ioo 0 4 ∧ (beta p).derivative.derivative.eval (t : ℝ) ≠ 0
  have hgamma := Certificate.gamma_positive p p.property t t.property
  rw [eval_sub, hz, sub_zero] at hgamma
  exact ⟨root_interior p t hz, hgamma.ne'⟩

/-- The root at the left endpoint extends continuously throughout the exponent
interval. It remains interior and simple, and exhausts the derivative roots. -/
public theorem root_continuation :
    ∃ r : Icc (6 : ℝ) 16 → Icc (0 : ℝ) 4, Continuous r ∧
      ∀ s, (r s : ℝ) ∈ Ioo (0 : ℝ) 4 ∧
        0 < (beta s).derivative.derivative.eval (r s : ℝ) ∧
        ∀ t : Icc (0 : ℝ) 4, (beta s).derivative.eval (t : ℝ) = 0 ↔ t = r s := by
  classical
  let r (s : Icc (6 : ℝ) 16) := (root_count_constant s).exists.choose
  have hr (s : Icc (6 : ℝ) 16) : (beta s).derivative.eval (r s : ℝ) = 0 :=
    (root_count_constant s).exists.choose_spec
  have hall (s : Icc (6 : ℝ) 16) (t : Icc (0 : ℝ) 4) :
      (beta s).derivative.eval (t : ℝ) = 0 ↔ t = r s := by
    obtain ⟨x, _, hx⟩ := root_count_constant s
    exact ⟨fun ht => (hx t ht).trans (hx (r s) (hr s)).symm, fun h => h ▸ hr s⟩
  refine ⟨r, ?_, ?_⟩
  · let : CompactSpace (Icc (0 : ℝ) 4) := isCompact_iff_compactSpace.mp isCompact_Icc
    have hgraph : IsClosed {p : Icc (6 : ℝ) 16 × Icc (0 : ℝ) 4 |
        (beta p.1).derivative.eval (p.2 : ℝ) = 0} :=
      isClosed_eq (continuous_eval_derivative.comp
        ((continuous_subtype_val.comp continuous_fst).prodMk
          (continuous_subtype_val.comp continuous_snd))) continuous_const
    apply continuous_iff_isClosed.mpr
    intro C hC
    convert isClosedMap_fst_of_compactSpace _
      (hgraph.inter (hC.preimage continuous_snd)) using 1
    ext s
    constructor
    · intro hs
      exact ⟨(s, r s), ⟨hr s, hs⟩, rfl⟩
    · rintro ⟨⟨s, t⟩, ⟨ht, htC⟩, rfl⟩
      exact (hall s t).mp ht ▸ htC
  · intro s
    have hz := hr s
    have hsimple := Certificate.gamma_positive s s.property _ (r s).property
    rw [eval_sub, hz, sub_zero] at hsimple
    exact ⟨root_interior s (r s) hz, hsimple, hall s⟩

end FivePointEnergy.Tasks.G1.Task_G1_7.Continuation
