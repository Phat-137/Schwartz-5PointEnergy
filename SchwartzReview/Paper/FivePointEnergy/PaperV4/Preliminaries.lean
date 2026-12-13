module

public import FivePointEnergy.Tasks.G0.PaperConvexity
public import FivePointEnergy.Shared.PositiveDominance
public import FivePointEnergy.Shared.ExponentialSignChanges
public import Mathlib.Topology.Algebra.MvPolynomial
public import Mathlib.Algebra.Polynomial.Eval.Degree
import Mathlib.Topology.Order.IntermediateValue

@[expose] public section

namespace FivePointEnergy.PaperV4

open Set
open PositiveDominance (Index InUnitCube prefixSum evaluate)
open scoped BigOperators

/-- The part of the unit cube with all coordinates positive. -/
def positiveCube {n : ℕ} : Set (Fin n → ℝ) := {x | ∀ i, x i ∈ Ioc (0 : ℝ) 1}

private theorem sum_grid_head {n d : ℕ} (f : Index (n+1) d → ℝ) :
    (∑ a, f a) = ∑ j : Fin (d+1), ∑ a : Index n d, f (Fin.cons j a) := by
  rw [← (Fin.consEquiv (fun _ : Fin (n+1) => Fin (d+1))).sum_comp f,
    Fintype.sum_prod_type]
  rfl

private theorem dense_positive_by_dimension {n d : ℕ} (c : Index n d → ℝ)
    (h : ∀ b, 0 < prefixSum Finset.univ c b) (x : Fin n → ℝ) (hx : InUnitCube x) :
    0 < evaluate Finset.univ c x := by
  classical
  induction n with
  | zero =>
    simpa [prefixSum, evaluate] using h (fun i => Fin.elim0 i)
  | succ n ih =>
    let x' := Fin.tail x
    let layer (j : Fin (d+1)) (a : Index n d) := c (Fin.cons j a)
    let coefficients (j : Fin (d+1)) (a : Index n d) :=
      ∑ k, if k ≤ j then layer k a else 0
    let value (j : Fin (d+1)) := evaluate Finset.univ (layer j) x'
    have hp (j : Fin (d+1)) (b : Index n d) :
        prefixSum Finset.univ (coefficients j) b =
          prefixSum Finset.univ c (Fin.cons j b) := by
      unfold prefixSum
      rw [sum_grid_head (n := n) (f := fun a =>
        if ∀ i, a i ≤ (Fin.cons j b : Index (n+1) d) i then c a else 0), Finset.sum_comm]
      apply Finset.sum_congr rfl
      intro a _
      by_cases ha : ∀ i, a i ≤ b i
      · simp [coefficients, layer, Fin.forall_fin_succ, ha]
      · simp [coefficients, Fin.forall_fin_succ, ha]
    have hvalue (j : Fin (d+1)) :
        0 < ∑ k, if k ≤ j then value k else 0 := by
      have hs := ih (coefficients j) (fun b => hp j b ▸ h (Fin.cons j b)) x'
        (fun i => hx i.succ)
      unfold evaluate coefficients at hs
      simp_rw [Finset.sum_mul, ite_mul, zero_mul] at hs
      rw [Finset.sum_comm] at hs
      convert hs using 2
      rename_i k _
      by_cases hk : k ≤ j <;> simp [hk, value, evaluate]
    let value₁ (a : Index 1 d) := value (a 0)
    let y (_ : Fin 1) := x 0
    have h1 (b : Index 1 d) : 0 < prefixSum Finset.univ value₁ b := by
      unfold prefixSum
      rw [sum_grid_head]
      simpa [Fin.forall_fin_succ, value₁] using hvalue (b 0)
    have hy : 0 < evaluate Finset.univ value₁ y :=
      PositiveDominance.pos_of_prefix (fun _ => hx 0) h1
    unfold evaluate at hy ⊢
    rw [sum_grid_head] at hy ⊢
    simp only [Finset.univ_unique, Finset.sum_singleton, Finset.prod_singleton,
      show (default : Fin 1) = 0 from rfl, Fin.cons_zero, y, value₁, value, evaluate] at hy
    convert hy using 2
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro a _
    rw [Fin.prod_univ_succ]
    simp only [Fin.cons_zero, Fin.cons_succ, layer, x', Fin.tail]
    ring

/-- Lemma 2.2. The one-dimensional Abel identity gives the induction step
after taking coefficient prefixes in the first coordinate. -/
theorem lemma22 {n d : ℕ} (S : Finset (Index n d)) (c : Index n d → ℝ)
    (h : ∀ b, 0 < prefixSum S c b) (x : Fin n → ℝ) (hx : InUnitCube x) :
    0 < evaluate S c x := by
  classical
  let padded (a : Index n d) : ℝ := if a ∈ S then c a else 0
  have hp (b : Index n d) : prefixSum Finset.univ padded b = prefixSum S c b := by
    unfold prefixSum
    calc
      _ = ∑ a : Index n d, if a ∈ S then (if ∀ i, a i ≤ b i then c a else 0) else 0 := by
        apply Finset.sum_congr rfl
        intro a _
        by_cases ha : a ∈ S <;> by_cases hb : ∀ i, a i ≤ b i <;> simp [padded, ha, hb]
      _ = _ := by simp [← Finset.sum_filter]
  have hv : evaluate Finset.univ padded x = evaluate S c x := by
    simp [evaluate, padded, ite_mul]
  rw [← hv]
  exact dense_positive_by_dimension padded (fun b => hp b ▸ h b) x hx

/-- Lemma 4.4. Strictly positive coefficient partial sums imply that a real
polynomial is strictly positive on the entire closed unit interval. -/
theorem lemma44 (P : Polynomial ℝ)
    (h : ∀ i ≤ P.natDegree, 0 < ∑ j ∈ Finset.range (i + 1), P.coeff j)
    {x : ℝ} (hx : x ∈ Icc (0 : ℝ) 1) : 0 < P.eval x := by
  let d := P.natDegree
  let e : Index 1 d ≃ Fin (d + 1) := Equiv.funUnique (Fin 1) (Fin (d + 1))
  have he (a : Index 1 d) : e a = a 0 := rfl
  let c : Index 1 d → ℝ := fun a => P.coeff (a 0 : ℕ)
  have hp (b : Index 1 d) : 0 < prefixSum Finset.univ c b := by
    have hcut : (Finset.range (d + 1)).filter (fun j => j ≤ (b 0 : ℕ)) =
        Finset.range ((b 0 : ℕ) + 1) := by
      ext j
      have hb := (b 0).isLt
      simp only [Finset.mem_filter, Finset.mem_range]
      omega
    unfold prefixSum
    calc
      0 < ∑ j ∈ Finset.range ((b 0 : ℕ) + 1), P.coeff j :=
        h _ (Nat.le_of_lt_succ (b 0).isLt)
      _ = ∑ j ∈ Finset.range (d + 1), if j ≤ (b 0 : ℕ) then P.coeff j else 0 := by
        rw [← Finset.sum_filter, hcut]
      _ = ∑ j : Fin (d + 1), if j ≤ b 0 then P.coeff (j : ℕ) else 0 := by
        rw [← Fin.sum_univ_eq_sum_range]
        rfl
      _ = ∑ a : Index 1 d, if ∀ i, a i ≤ b i then c a else 0 := by
        symm
        refine Fintype.sum_equiv e _ _ fun a => ?_
        simp only [c, Fin.forall_fin_one, he]
  have hv : evaluate Finset.univ c (fun _ => x) = P.eval x := by
    unfold evaluate
    rw [Polynomial.eval_eq_sum_range, ← Fin.sum_univ_eq_sum_range]
    refine Fintype.sum_equiv e _ _ fun a => ?_
    simp [c, he]
  rw [← hv]
  exact lemma22 Finset.univ c hp (fun _ => x) (fun _ => hx)

private theorem positive_of_top_perturbation {n d : ℕ}
    (S : Finset (Index n d)) (c : Index n d → ℝ)
    (h : ∀ b, 0 ≤ prefixSum S c b) {ε : ℝ} (hε : 0 < ε) (hεlt : ε < ∑ a ∈ S, c a) :
    ∀ x ∈ positiveCube, 0 < evaluate S c x := by
  classical
  intro x hx
  let top : Index n d := fun _ => Fin.last d
  let padded (a : Index n d) : ℝ := if a ∈ S then c a else 0
  let subtracted (a : Index n d) : ℝ := padded a - if a = top then ε else 0
  have hprefix (b : Index n d) : prefixSum Finset.univ padded b = prefixSum S c b := by
    unfold prefixSum
    calc
      _ = ∑ a : Index n d, if a ∈ S then (if ∀ i, a i ≤ b i then c a else 0) else 0 := by
        apply Finset.sum_congr rfl
        intro a _
        by_cases ha : a ∈ S <;> by_cases hb : ∀ i, a i ≤ b i <;> simp [padded, ha, hb]
      _ = _ := by simp [← Finset.sum_filter]
  have hperturbed (b : Index n d) : 0 ≤ prefixSum Finset.univ subtracted b := by
    have hsplit (a : Index n d) :
        (if ∀ i, a i ≤ b i then subtracted a else 0) =
          (if ∀ i, a i ≤ b i then padded a else 0) -
            (if a = top ∧ (∀ i, top i ≤ b i) then ε else 0) := by
      by_cases ha : a = top
      · subst a
        by_cases hb : ∀ i, top i ≤ b i <;> simp [subtracted, hb]
      · by_cases hb : ∀ i, a i ≤ b i <;> simp [subtracted, ha, hb]
    change 0 ≤ ∑ a : Index n d, if ∀ i, a i ≤ b i then subtracted a else 0
    simp_rw [hsplit, Finset.sum_sub_distrib]
    change 0 ≤ prefixSum Finset.univ padded b - _
    rw [hprefix]
    by_cases hb : ∀ i, top i ≤ b i
    · have he : b = top := funext fun i => le_antisymm (Fin.le_last _) (hb i)
      subst b
      simpa [prefixSum, top, Fin.le_last] using sub_nonneg.mpr hεlt.le
    · simpa [hb] using h b
  have hnonneg := PositiveDominance.nonneg_of_prefix
    (fun i => ⟨(hx i).1.le, (hx i).2⟩) hperturbed
  have hrestore : evaluate Finset.univ subtracted x =
      evaluate S c x - ε * ∏ i, x i ^ (top i : ℕ) := by
    unfold evaluate
    simp_rw [subtracted, sub_mul, Finset.sum_sub_distrib, ite_mul, zero_mul, Finset.sum_ite_eq',
      Finset.mem_univ, ite_true]
    congr 1
    simp [padded, ite_mul]
  rw [hrestore] at hnonneg
  exact (mul_pos hε (Finset.prod_pos fun i _ => pow_pos (hx i).1 _)).trans_le
    (sub_nonneg.mp hnonneg)

/-- Lemma 2.3. Enlarge the exponent grid to `N` and subtract the monomial
with all exponents `N` and coefficient `1 / N`, as in the paper. -/
theorem lemma23 {n d : ℕ} (S : Finset (Index n d)) (c : Index n d → ℝ)
    (h : ∀ b, 0 ≤ prefixSum S c b) (ht : 0 < ∑ a ∈ S, c a) :
    ∀ x ∈ positiveCube, 0 < evaluate S c x := by
  classical
  obtain ⟨N, hN⟩ := exists_nat_gt (max (d : ℝ) (1 / ∑ a ∈ S, c a))
  have hdN : d < N := by
    exact_mod_cast (lt_of_le_of_lt (le_max_left (d : ℝ) (1 / ∑ a ∈ S, c a)) hN)
  have hNpos : (0 : ℝ) < N := by exact_mod_cast (Nat.zero_le d |>.trans_lt hdN)
  have hinv : 1 / (N : ℝ) < ∑ a ∈ S, c a := by
    rw [div_lt_iff₀ hNpos, mul_comm]
    exact (div_lt_iff₀ ht).mp ((le_max_right _ _).trans_lt hN)
  let extend : Index n d ↪ Index n N :=
    ⟨fun a i => Fin.castLE (Nat.succ_le_succ hdN.le) (a i),
      fun _ _ hab => funext fun i => Fin.ext (congrArg (fun b : Index n N => (b i).val) hab)⟩
  let clip (b : Index n N) : Index n d :=
    fun i => ⟨min (b i).val d, Nat.lt_succ_of_le (min_le_right _ _)⟩
  have hclip (a : Index n d) : clip (extend a) = a := by
    funext i
    apply Fin.ext
    exact min_eq_left (Nat.le_of_lt_succ (a i).isLt)
  have hcompare (a : Index n d) (b : Index n N) (i : Fin n) :
      extend a i ≤ b i ↔ a i ≤ clip b i := by
    change (a i).val ≤ (b i).val ↔ (a i).val ≤ min (b i).val d
    exact ⟨fun hi => le_min hi (Nat.le_of_lt_succ (a i).isLt),
      fun hi => hi.trans (min_le_left _ _)⟩
  have hprefix (b : Index n N) : 0 ≤ prefixSum (S.map extend) (c ∘ clip) b := by
    have heq : prefixSum (S.map extend) (c ∘ clip) b = prefixSum S c (clip b) := by
      unfold prefixSum
      rw [Finset.sum_map]
      exact Finset.sum_congr rfl fun a _ => by simp only [Function.comp_apply, hclip, hcompare]
    rw [heq]
    exact h (clip b)
  have hpositive := positive_of_top_perturbation (S.map extend) (c ∘ clip) hprefix
    (one_div_pos.mpr hNpos) (by simpa only [Finset.sum_map, Function.comp_apply, hclip] using hinv)
  intro x hx
  have heval : evaluate (S.map extend) (c ∘ clip) x = evaluate S c x := by
    unfold evaluate
    rw [Finset.sum_map]
    exact Finset.sum_congr rfl fun a _ => by simp only [Function.comp_apply, hclip]; rfl
  exact heval ▸ hpositive x hx

/-- The substitution in equation (17), evaluated at a point. -/
noncomputable def polynomialHalf {n : ℕ} (P : MvPolynomial (Fin n) ℝ) (j : Fin n)
    (k : Fin 2) (x : Fin n → ℝ) : ℝ :=
  MvPolynomial.eval (Function.update x j (((k : ℕ) + x j) / 2)) P

/-- The positive half-cubes of §2.6.2 cover the positive cube of the original polynomial. -/
theorem polynomialSubdivision {n : ℕ} (P : MvPolynomial (Fin n) ℝ) (j : Fin n)
    (h : ∀ k x, x ∈ positiveCube → 0 < polynomialHalf P j k x) :
    ∀ x ∈ positiveCube, 0 < MvPolynomial.eval x P := by
  intro x hx
  have hcover (k : Fin 2) (hy : 2 * x j - (k : ℕ) ∈ Ioc (0 : ℝ) 1) :
      0 < MvPolynomial.eval x P := by
    let y := Function.update x j (2 * x j - (k : ℕ))
    have hymem : y ∈ positiveCube := by
      intro i
      by_cases hi : i = j
      · subst i
        simpa [y] using hy
      · simpa [y, hi] using hx i
    have hback : Function.update y j (((k : ℕ) + y j) / 2) = x := by
      funext i
      by_cases hi : i = j
      · subst i
        simp [y]
      · simp [y, hi]
    simpa only [polynomialHalf, hback] using h k y hymem
  by_cases hlow : x j ≤ 1 / 2
  · apply hcover 0
    norm_num
    exact ⟨by linarith [(hx j).1], by linarith⟩
  · apply hcover 1
    norm_num
    exact ⟨by linarith [lt_of_not_ge hlow], by linarith [(hx j).2]⟩

/-- Section 2.6.3. Boundedness is tested where the quotient is defined. The connected
line segment from the all-ones point to the proposed point suffices. -/
theorem numeratorSelection {n : ℕ} (P Q : MvPolynomial (Fin n) ℝ) (M : ℝ)
    (hQ : 0 < MvPolynomial.eval (fun _ => 1) Q)
    (hP : ∀ x ∈ positiveCube, 0 < MvPolynomial.eval x P)
    (hbound : ∀ x ∈ positiveCube, MvPolynomial.eval x Q ≠ 0 →
      |MvPolynomial.eval x P / MvPolynomial.eval x Q| ≤ M) :
    ∀ x ∈ positiveCube, 0 < MvPolynomial.eval x Q ∧
      0 < MvPolynomial.eval x P / MvPolynomial.eval x Q := by
  intro x hx
  suffices h : 0 < MvPolynomial.eval x Q from ⟨h, div_pos (hP _ hx) h⟩
  by_contra! h
  let path (t : ℝ) (i : Fin n) := (1 - t) + t * x i
  have hc : Continuous path := continuous_pi fun i =>
    (continuous_const.sub continuous_id).add (continuous_id.mul continuous_const)
  have hmem (t : ℝ) (ht : t ∈ Icc (0 : ℝ) 1) : path t ∈ positiveCube := by
    intro i
    have hi := hx i
    change 0 < path t i ∧ path t i ≤ 1
    have hprod := mul_nonneg ht.1 (sub_nonneg.mpr hi.2)
    constructor
    · by_cases heq : t = 0
      · simp [path, heq]
      · exact add_pos_of_nonneg_of_pos (sub_nonneg.mpr ht.2)
          (mul_pos (lt_of_le_of_ne ht.1 (Ne.symm heq)) hi.1)
    · dsimp [path]
      nlinarith only [hprod]
  have hf : Continuous (fun t => MvPolynomial.eval (path t) P) :=
    (MvPolynomial.continuous_eval P).comp hc
  have hg : Continuous (fun t => MvPolynomial.eval (path t) Q) :=
    (MvPolynomial.continuous_eval Q).comp hc
  obtain ⟨t₀, ht₀, hmin⟩ := isCompact_Icc.exists_isMinOn
    (nonempty_Icc.mpr (by norm_num : (0 : ℝ) ≤ 1)) hf.continuousOn
  let m := MvPolynomial.eval (path t₀) P
  have hm : 0 < m := hP _ (hmem _ ht₀)
  let δ := min (MvPolynomial.eval (fun _ => 1) Q) (m / (2 * (|M| + 1)))
  have habs : 0 < |M| + 1 := by positivity
  have hδ : 0 < δ := lt_min hQ (div_pos hm (by positivity))
  have hδ₀ : δ ≤ MvPolynomial.eval (path 0) Q := by
    simp [path, δ]
  have h₁ : MvPolynomial.eval (path 1) Q ≤ δ := by
    simpa [path] using h.trans hδ.le
  obtain ⟨t, ht, htδ⟩ := intermediate_value_Icc' (by norm_num : (0 : ℝ) ≤ 1)
    hg.continuousOn ⟨h₁, hδ₀⟩
  change MvPolynomial.eval (path t) Q = δ at htδ
  have htpos : 0 < MvPolynomial.eval (path t) Q := by rw [htδ]; exact hδ
  have hb := hbound _ (hmem t ht) htpos.ne'
  rw [abs_of_pos (div_pos (hP _ (hmem t ht)) htpos)] at hb
  have hmul := (div_le_iff₀ htpos).mp hb
  have hδm : δ * (2 * (|M| + 1)) ≤ m :=
    (le_div_iff₀ (by positivity)).mp (min_le_right _ _)
  have hlt : δ * M < δ * (2 * (|M| + 1)) := by
    apply mul_lt_mul_of_pos_left _ hδ
    linarith [le_abs_self M]
  rw [htδ] at hmul
  have hpmin : m ≤ MvPolynomial.eval (path t) P := hmin ht
  linarith

/-- The setting described in §2.6.3, with a reduced fraction bounded on the closed cube. -/
theorem numeratorSelection_paper {n : ℕ} (P Q : MvPolynomial (Fin n) ℝ)
    (_hReduced : IsRelPrime P Q) (hQ : 0 < MvPolynomial.eval (fun _ => 1) Q)
    (hP : ∀ x ∈ positiveCube, 0 < MvPolynomial.eval x P)
    (hbounded : ∃ M : ℝ, ∀ x, InUnitCube x → MvPolynomial.eval x Q ≠ 0 →
      |MvPolynomial.eval x P / MvPolynomial.eval x Q| ≤ M) :
    ∀ x ∈ positiveCube, 0 < MvPolynomial.eval x Q ∧
      0 < MvPolynomial.eval x P / MvPolynomial.eval x Q := by
  obtain ⟨M, hM⟩ := hbounded
  exact numeratorSelection P Q M hQ hP fun x hx =>
    hM x fun i => ⟨(hx i).1.le, (hx i).2⟩

end FivePointEnergy.PaperV4
