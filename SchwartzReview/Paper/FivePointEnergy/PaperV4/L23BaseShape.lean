module

public import FivePointEnergy.Tasks.G2.Task_G2_6.SlackWeights

/-! Denominator powers and numerator degrees in the pair-power certificate. -/

@[expose] public section

namespace FivePointEnergy.PaperV4.L23

open TaskStatements.G2 Tasks.G2.Task_G2_6.SlackWeights

private def pairShape (k : ℕ) (T : DerivativeTerm) : Prop :=
  T.leftPower = k ∧ T.rightPower = k ∧ T.degreeOK

private theorem pairShape_combine {k : ℕ} {T : DerivativeTerm} (U : DerivativeTerm)
    (hT : pairShape k T) : pairShape k (combineTerms T U) :=
  hT

private theorem pairShape_mul {k l : ℕ} {T U : DerivativeTerm}
    (hT : pairShape k T) (hU : pairShape l U) : pairShape (k + l) (termMul T U) := by
  obtain ⟨hTL, hTR, hTdegL, hTdegR⟩ := hT
  obtain ⟨hUL, hUR, hUdegL, hUdegR⟩ := hU
  refine ⟨by simp [termMul, hTL, hUL], by simp [termMul, hTR, hUR], ?_⟩
  simp only [DerivativeTerm.degreeOK, termMul, Pi.add_apply]
  omega

private theorem pairShape_mergeFuel (n : ℕ) {k : ℕ} {s t : List DerivativeTerm}
    (hs : ∀ T ∈ s, pairShape k T) (ht : ∀ T ∈ t, pairShape k T) :
    ∀ T ∈ mergeFuel n s t, pairShape k T := by
  induction n generalizing s t with
  | zero =>
      intro T hT
      rcases List.mem_append.mp hT with hT | hT
      · exact hs T hT
      · exact ht T hT
  | succ n ih =>
      cases s with
      | nil => exact ht
      | cons A s =>
          cases t with
          | nil => exact hs
          | cons B t =>
              have hs' : ∀ T ∈ s, pairShape k T := fun T hT => hs T (List.mem_cons_of_mem A hT)
              have ht' : ∀ T ∈ t, pairShape k T := fun T hT => ht T (List.mem_cons_of_mem B hT)
              have hA := hs A List.mem_cons_self
              have hB := ht B List.mem_cons_self
              simp only [mergeFuel]
              split_ifs
              · intro T hT
                rcases List.mem_cons.mp hT with rfl | hT
                · exact pairShape_combine B hA
                · exact ih hs' ht' T hT
              · intro T hT
                rcases List.mem_cons.mp hT with rfl | hT
                · exact hA
                · exact ih hs' ht T hT
              · intro T hT
                rcases List.mem_cons.mp hT with rfl | hT
                · exact hB
                · exact ih hs ht' T hT

private theorem pairShape_mulPoly {k l : ℕ} {s t : List DerivativeTerm}
    (hs : ∀ T ∈ s, pairShape k T) (ht : ∀ T ∈ t, pairShape l T) :
    ∀ T ∈ mulPoly s t, pairShape (k + l) T := by
  induction t with
  | nil => simp [mulPoly]
  | cons A t ih =>
      simp only [mulPoly, mergeTerms]
      refine pairShape_mergeFuel _ ?_ (ih fun T hT => ht T (List.mem_cons_of_mem A hT))
      intro T hT
      obtain ⟨B, hB, rfl⟩ := List.mem_map.mp hT
      exact pairShape_mul (hs B hB) (ht A List.mem_cons_self)

private theorem pairShape_base : ∀ T ∈ pairTerms, pairShape 1 T := by
  intro T hT
  simp only [pairTerms, List.mem_cons, List.not_mem_nil, or_false] at hT
  rcases hT with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;>
    unfold pairShape DerivativeTerm.degreeOK <;> decide

/-- Every term has denominator powers `k` on both sides and numerator
degree at most `2*k` in each pair of coordinates. -/
theorem pairTerms_power_shape (k : ℕ) (T : DerivativeTerm) (hT : T ∈ polyPow pairTerms k) :
    T.leftPower = k ∧ T.rightPower = k ∧
      T.exp 0 + T.exp 1 ≤ 2*k ∧ T.exp 2 + T.exp 3 ≤ 2*k := by
  have hs (n : ℕ) : ∀ U ∈ polyPow pairTerms n, pairShape n U := by
    induction n with
    | zero =>
        intro U hU
        simp only [polyPow, List.mem_singleton] at hU
        subst U
        simp [pairShape, oneTerm, DerivativeTerm.degreeOK]
    | succ n ih => exact pairShape_mulPoly ih pairShape_base
  obtain ⟨hL, hR, hdeg⟩ := hs k T hT
  exact ⟨hL, hR, by simpa [DerivativeTerm.degreeOK, hL, hR] using hdeg⟩

end FivePointEnergy.PaperV4.L23
