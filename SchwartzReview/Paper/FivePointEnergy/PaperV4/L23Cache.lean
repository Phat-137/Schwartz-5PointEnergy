module

public import FivePointEnergy.PaperV4.L23Factorization

/-! A checked table for the two-coordinate weights of Schwartz v4 §5.5. -/

@[expose] public section

namespace FivePointEnergy.PaperV4.L23

open TaskStatements.G2
open Tasks.G2.Task_G2_6.SlackWeights (polyPow pairTerms)

/-- Rows and columns give the two numerator exponents. -/
abbrev SideTable := Array (Array ℕ)

/-- Read the weight for a numerator shape from the table. -/
def tableAt (data : SideTable) (a b : ℕ) : ℕ :=
  (data[a]?.getD #[])[b]?.getD 0

/-- All entries used by monomials with denominator power k are correct. -/
def TableValid (k : ℕ) (word : List Bool) (data : SideTable) : Prop :=
  ∀ a b : Fin (2*k+1), a.val + b.val ≤ 2*k →
    tableAt data a.val b.val = sideWeight (k+7) word ⟨a.val,b.val,k⟩

instance (k : ℕ) (word : List Bool) (data : SideTable) : Decidable (TableValid k word data) :=
  inferInstanceAs (Decidable (∀ a b : Fin (2*k+1), a.val + b.val ≤ 2*k →
    tableAt data a.val b.val = sideWeight (k+7) word ⟨a.val,b.val,k⟩))

theorem tableAt_eq {k : ℕ} {word : List Bool} {data : SideTable} (h : TableValid k word data)
    {a b : ℕ} (hab : a + b ≤ 2*k) :
    tableAt data a b = sideWeight (k+7) word ⟨a,b,k⟩ :=
  h ⟨a, by omega⟩ ⟨b, by omega⟩ hab

/-- Compute an original coefficient bound as an integer dot product. -/
def cachedWeight (k : ℕ) (left right : SideTable) : ℕ :=
  ((polyPow pairTerms k).map fun T =>
    T.coeff.natAbs * (tableAt left (T.exp 0) (T.exp 1) *
      tableAt right (T.exp 2) (T.exp 3))).sum

/-- All nonzero starting monomials have the prescribed denominator powers and degrees. -/
def UniformShape (k : ℕ) : Prop := ∀ T ∈ polyPow pairTerms k, T.coeff = 0 ∨
  T.leftPower = k ∧ T.rightPower = k ∧
    T.exp 0 + T.exp 1 ≤ 2*k ∧ T.exp 2 + T.exp 3 ≤ 2*k

theorem productWeight_eq_cachedWeight {k : ℕ} {word : List (Fin 4)} (hshape : UniformShape k)
    {left right : SideTable} (hl : TableValid k (leftWord word) left)
    (hr : TableValid k (rightWord word) right) :
    productWeight k word = cachedWeight k left right := by
  unfold productWeight cachedWeight
  congr 1
  apply List.map_congr_left
  intro T hT
  rcases hshape T hT with h | ⟨hL,hR,ha,hb⟩
  · simp [h]
  · rw [tableAt_eq hl ha, tableAt_eq hr hb]
    simp [leftTerm, rightTerm, hL, hR]

/-- A two-coordinate weight table paired with its checked entries. -/
structure CheckedSideTable (k : ℕ) where
  word : List Bool
  data : SideTable
  valid : TableValid k word data

/-- Find the checked cache for the two-coordinate derivative word. -/
def lookupTable {k : ℕ} (tables : List (CheckedSideTable k)) (word : List Bool) :
    Option (CheckedSideTable k) :=
  tables.find? fun row => row.word == word

private theorem lookupTable_valid {k : ℕ} {tables : List (CheckedSideTable k)}
    {word : List Bool} {row : CheckedSideTable k}
    (h : lookupTable tables word = some row) : TableValid k word row.data := by
  unfold lookupTable at h
  have hp := List.find?_some (p := fun r : CheckedSideTable k => r.word == word) (a := row) h
  have hword : row.word = word := eq_of_beq hp
  exact hword ▸ row.valid

/-- Use the two checked caches for the selected coordinate multiset. -/
def probe (k : ℕ) (tables : List (CheckedSideTable k)) (word : List (Fin 4)) : Option ℕ := do
  let L ← lookupTable tables (leftWord word)
  let R ← lookupTable tables (rightWord word)
  return cachedWeight k L.data R.data

theorem probe_sound {k : ℕ} (hshape : UniformShape k) {tables : List (CheckedSideTable k)}
    {word : List (Fin 4)} {W : ℕ} (h : probe k tables word = some W) :
    certificateWeight k word = W := by
  unfold probe at h
  cases hl : lookupTable tables (leftWord word) with
  | none => simp [hl] at h
  | some L =>
    cases hr : lookupTable tables (rightWord word) with
    | none => simp [hl, hr] at h
    | some R =>
      simp [hl, hr] at h
      rw [certificateWeight_eq_product, productWeight_eq_cachedWeight hshape
        (lookupTable_valid hl) (lookupTable_valid hr), h]

/-- The cached weight exists and meets the given integer threshold. -/
def checkWeight (k : ℕ) (tables : List (CheckedSideTable k)) (W : ℕ)
    (word : List (Fin 4)) : Bool :=
  match probe k tables word with
  | some N => decide (N ≤ W)
  | none => false

theorem checkWeight_sound {k : ℕ} (hshape : UniformShape k) {tables : List (CheckedSideTable k)}
    {W : ℕ} {word : List (Fin 4)} (h : checkWeight k tables W word = true) :
    certificateWeight k word ≤ W := by
  unfold checkWeight at h
  split at h
  · rename_i N hN
    rw [probe_sound hshape hN]
    exact of_decide_eq_true h
  · contradiction

end FivePointEnergy.PaperV4.L23
