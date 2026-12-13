module

public import FivePointEnergy.PaperV4.B43Table
import Mathlib.Tactic

@[expose] public section

namespace FivePointEnergy.PaperV4

set_option maxRecDepth 10000

def b43BlockRadix : ℤ := (2 : ℤ)^512

def b43BlockPack (rows : List B43Term) (offset : ℕ) : ℤ :=
  (rows.map fun r => r.coefficient * b43BlockRadix^(r.key-offset)).sum

def b43BlockNorm (rows : List B43Term) : ℕ := (rows.map fun r => r.coefficient.natAbs).sum
def b43BlockRemoved (rows : List B43Term) : ℕ :=
  (rows.map fun r => b43RemovedIndicator r.coefficient).sum

def b43BlockOrder : List B43Term → Bool
  | [] => true
  | [_] => true
  | row :: next :: rest => decide (row.key < next.key) && b43BlockOrder (next :: rest)

theorem b43_blockOrder_sound (rows : List B43Term) (h : b43BlockOrder rows = true) :
    rows.Pairwise (fun i j => i.key < j.key) := by
  rw [← List.isChain_iff_pairwise]
  induction rows with
  | nil => simp
  | cons row rows ih =>
    cases rows with
    | nil => simp
    | cons next rest =>
      rw [b43BlockOrder, Bool.and_eq_true, decide_eq_true_eq] at h
      exact List.isChain_cons_cons.mpr ⟨h.1, ih h.2⟩

/-- Evidence reusable when the integer table is grouped into bounded-size blocks. -/
structure B43BlockChecked (rows : List B43Term) (lo hi norm removed : ℕ) (packed : ℤ) : Prop where
  bounds : ∀ r ∈ rows, lo ≤ r.key ∧ r.key ≤ hi
  order : rows.Pairwise (fun i j => i.key < j.key)
  range : rows.all B43Term.inRange = true
  degree : rows.all B43Term.removedDegreeValid = true
  normEq : b43BlockNorm rows = norm
  removedEq : b43BlockRemoved rows = removed
  packEq : b43BlockPack rows lo = packed

/-- Lift the computed integer block summary into the logical evidence. -/
theorem b43_make_block (rows : List B43Term) (lo hi norm removed : ℕ) (packed : ℤ)
    (hbound : rows.all (fun r => lo ≤ r.key && r.key ≤ hi) = true)
    (horder : b43BlockOrder rows = true) (hrange : rows.all B43Term.inRange = true)
    (hdeg : rows.all B43Term.removedDegreeValid = true)
    (hnorm : b43BlockNorm rows = norm) (hrem : b43BlockRemoved rows = removed)
    (hpack : b43BlockPack rows lo = packed) :
    B43BlockChecked rows lo hi norm removed packed := by
  refine ⟨?_, b43_blockOrder_sound rows horder, hrange, hdeg, hnorm, hrem, hpack⟩
  intro r hr
  simpa [Bool.and_eq_true] using List.all_eq_true.mp hbound r hr

theorem b43_shift_pack (rows : List B43Term) {lo lo' : ℕ} (hle : lo ≤ lo')
    (hbound : ∀ r ∈ rows, lo' ≤ r.key) :
    b43BlockPack rows lo = b43BlockRadix ^ (lo'-lo) * b43BlockPack rows lo' := by
  induction rows with
  | nil => simp [b43BlockPack]
  | cons r rows ih =>
    have hr : lo' ≤ r.key := hbound r (by simp)
    have hend : ∀ u ∈ rows, lo' ≤ u.key := fun u hu => hbound u (by simp [hu])
    have expEq : r.key - lo = (lo' - lo) + (r.key - lo') := by omega
    simp only [b43BlockPack, List.map_cons, List.sum_cons] at ih ⊢
    rw [expEq, pow_add, ih hend]
    ring

/-- Horner evaluation at successive gaps in an ordered coefficient block. -/
def b43BlockHorner : List B43Term → ℕ → ℤ
  | [], _ => 0
  | row :: rows, start =>
      b43BlockRadix^(row.key-start) * (row.coefficient + b43BlockHorner rows row.key)

theorem b43_horner_eq_pack (rows : List B43Term) (start : ℕ)
    (hs : ∀ r ∈ rows, start ≤ r.key)
    (horder : rows.Pairwise (fun i j => i.key < j.key)) :
    b43BlockHorner rows start = b43BlockPack rows start := by
  induction rows generalizing start with
  | nil => rfl
  | cons r rows ih =>
    have hr := hs r (by simp)
    have horder' := List.pairwise_cons.mp horder
    have hlow (u : B43Term) (h : u ∈ rows) : r.key ≤ u.key := (horder'.1 u h).le
    have shift := b43_shift_pack rows hr hlow
    rw [b43BlockHorner, ih r.key hlow horder'.2]
    change _ = r.coefficient * b43BlockRadix ^ (r.key - start) + b43BlockPack rows start
    rw [shift]
    ring

theorem b43_make_horner_block (rows : List B43Term) (lo hi norm removed : ℕ) (packed : ℤ)
    (hbound : rows.all (fun r => lo ≤ r.key && r.key ≤ hi) = true)
    (horder : b43BlockOrder rows = true) (hrange : rows.all B43Term.inRange = true)
    (hdeg : rows.all B43Term.removedDegreeValid = true)
    (hnorm : b43BlockNorm rows = norm) (hrem : b43BlockRemoved rows = removed)
    (hpack : b43BlockHorner rows lo = packed) :
    B43BlockChecked rows lo hi norm removed packed := by
  apply b43_make_block rows lo hi norm removed packed hbound horder hrange hdeg hnorm hrem
  rw [← b43_horner_eq_pack rows lo _ (b43_blockOrder_sound rows horder)]
  · exact hpack
  · intro r hr
    have h := List.all_eq_true.mp hbound r hr
    exact (show lo ≤ r.key ∧ r.key ≤ hi from by simpa [Bool.and_eq_true] using h).1

/-- Merge adjacent independently checked groups without evaluating their rows again. -/
theorem b43_merge_blocks {left right : List B43Term} {lo₁ hi₁ n₁ r₁ lo₂ hi₂ n₂ r₂ : ℕ}
    {p₁ p₂ : ℤ} (hlo : lo₁ ≤ lo₂) (hsep : hi₁ < lo₂) (hhi : hi₁ ≤ hi₂)
    (h₁ : B43BlockChecked left lo₁ hi₁ n₁ r₁ p₁)
    (h₂ : B43BlockChecked right lo₂ hi₂ n₂ r₂ p₂) :
    B43BlockChecked (left ++ right) lo₁ hi₂ (n₁+n₂) (r₁+r₂)
      (p₁ + b43BlockRadix^(lo₂-lo₁)*p₂) := by
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro t ht
    rcases List.mem_append.mp ht with h | h
    · exact ⟨(h₁.bounds t h).1, (h₁.bounds t h).2.trans hhi⟩
    · exact ⟨hlo.trans (h₂.bounds t h).1, (h₂.bounds t h).2⟩
  · rw [List.pairwise_append]
    exact ⟨h₁.order, h₂.order, fun u hu v hv =>
      (h₁.bounds u hu).2.trans_lt (hsep.trans_le (h₂.bounds v hv).1)⟩
  · simp [h₁.range, h₂.range]
  · simp [h₁.degree, h₂.degree]
  · simpa [b43BlockNorm] using congrArg₂ Nat.add h₁.normEq h₂.normEq
  · simpa [b43BlockRemoved] using congrArg₂ Nat.add h₁.removedEq h₂.removedEq
  · have happend : b43BlockPack (left ++ right) lo₁ =
        b43BlockPack left lo₁ + b43BlockPack right lo₁ := by simp [b43BlockPack]
    rw [happend, h₁.packEq, b43_shift_pack right hlo (fun r hr => (h₂.bounds r hr).1), h₂.packEq]

theorem b43_merge_checked (left right : List B43Term) (lo₁ hi₁ n₁ r₁ lo₂ hi₂ n₂ r₂ : ℕ)
    (p₁ p₂ : ℤ)
    (hlo : decide (lo₁ ≤ lo₂) = true) (hsep : decide (hi₁ < lo₂) = true)
    (hhi : decide (hi₁ ≤ hi₂) = true)
    (h₁ : B43BlockChecked left lo₁ hi₁ n₁ r₁ p₁)
    (h₂ : B43BlockChecked right lo₂ hi₂ n₂ r₂ p₂) :
    B43BlockChecked (left ++ right) lo₁ hi₂ (n₁+n₂) (r₁+r₂)
      (p₁ + b43BlockRadix^(lo₂-lo₁)*p₂) :=
  b43_merge_blocks (of_decide_eq_true hlo) (of_decide_eq_true hsep) (of_decide_eq_true hhi) h₁ h₂

theorem b43_block_nodup {rows : List B43Term} {lo hi n r : ℕ} {enc : ℤ}
    (checks : B43BlockChecked rows lo hi n r enc) : (rows.map fun r => r.exponent.coordinates).Nodup := by
    rw [List.Nodup, List.pairwise_map]
    apply checks.order.imp
    intro x y h hxy
    have hkey : x.key = y.key := by
      have hA := congrFun hxy 0
      have hB := congrFun hxy 1
      have hC := congrFun hxy 2
      have hD := congrFun hxy 3
      simp_all [B43Term.key]
    exact h.ne hkey
/-- Use certified bounds, rounding and packed reconstruction for the same ordered rows. -/
def b43_data_of_checked_block {rows : List B43Term} {lo hi n r : ℕ} {enc : ℤ}
    (checks : B43BlockChecked rows lo hi n r enc)
    (hn : n < 2^494) (hr : r = 37760)
    (henc : b43IntegerNumerator (b43BlockRadix^23125) (b43BlockRadix^625)
        (b43BlockRadix^25) b43BlockRadix = 65536 * (b43BlockRadix^lo*enc)) :
    B43CoefficientData := by
  have hnd := b43_block_nodup checks
  apply b43CoefficientDataOfRows rows hnd checks.range
  · change b43BlockNorm rows < _
    rw [checks.normEq]
    exact hn
  · have hshift := b43_shift_pack rows (Nat.zero_le lo) (fun r hr => (checks.bounds r hr).1)
    change _ = 65536 * b43BlockPack rows 0
    have heq : b43BlockPack rows 0 = b43BlockRadix^lo * enc := by
      rw [hshift, checks.packEq, Nat.sub_zero]
    exact henc.trans (congrArg (65536 * ·) heq.symm)
  · exact checks.degree
  · change b43BlockRemoved rows = _
    rw [checks.removedEq]
    exact hr

def b43_data_of_checked_block_decide (rows : List B43Term) (lo hi n r : ℕ) (enc : ℤ)
    (checks : B43BlockChecked rows lo hi n r enc)
    (hn : decide (n < 2^494) = true) (hr : r = 37760)
    (henc : b43IntegerNumerator (b43BlockRadix^23125) (b43BlockRadix^625)
        (b43BlockRadix^25) b43BlockRadix = 65536 * (b43BlockRadix^lo*enc)) :
    B43CoefficientData :=
  b43_data_of_checked_block checks (of_decide_eq_true hn) hr henc

end FivePointEnergy.PaperV4
