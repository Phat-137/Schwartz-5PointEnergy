module

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023131.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
public import FivePointEnergy.Tasks.G6.GeometryDual.PairSquare
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023131 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023131.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -34359738368/68719476736, -30064771072/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 38654705664/68719476736, 42949672960/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(15019691313 / 8589934592 : ℚ), (0 / 1 : ℚ), (122146323125 / 68719476736 : ℚ), (2 / 1 : ℚ), (30551711729 / 17179869184 : ℚ), (37056220029 / 34359738368 : ℚ), (22080356459 / 34359738368 : ℚ), (136885694739 / 68719476736 : ℚ), (128581141501 / 68719476736 : ℚ), (66068577039 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (66866109311 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-7186350509 / 68719476736 : ℚ), (-54975581389 / 68719476736 : ℚ), (-46639120277 / 68719476736 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-2214452993 / 34359738368 : ℚ), (-1626496491 / 17179869184 : ℚ), (14638468417 / 17179869184 : ℚ), (-35685188217 / 68719476736 : ℚ), (-1890010183867 / 17592186044416 : ℚ), (0 / 1 : ℚ), (-86439426252048776725 / 4722366482869645213696 : ℚ), (-263 / 256 : ℚ), (0 / 1 : ℚ), (-4104195041419953025 / 2361183241434822606848 : ℚ), (-427768577133 / 4398046511104 : ℚ), (0 / 1 : ℚ), (-66137765396381631225 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (-498526111221756943293 / 4722366482869645213696 : ℚ), (-12422542406806533397 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-424482380489768324669 / 590295810358705651712 : ℚ), (304994152815997305103 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-9504912641741407737 / 2361183241434822606848 : ℚ)]
private def hi : Fin 50 → ℚ := ![(2 / 1 : ℚ), (639268987 / 8589934592 : ℚ), (2 / 1 : ℚ), (70572844161 / 34359738368 : ℚ), (157823349829 / 68719476736 : ℚ), (101512005355 / 68719476736 : ℚ), (55660635363 / 68719476736 : ℚ), (171352948403 / 68719476736 : ℚ), (34626092929 / 17179869184 : ℚ), (19441644679 / 17179869184 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (263 / 256 : ℚ), (0 / 1 : ℚ), (1853367425 / 68719476736 : ℚ), (0 / 1 : ℚ), (-25152226779 / 34359738368 : ℚ), (-20444579527 / 34359738368 : ℚ), (-34005514261 / 34359738368 : ℚ), (9068137137 / 68719476736 : ℚ), (266354561 / 34359738368 : ℚ), (0 / 1 : ℚ), (7721289521 / 8589934592 : ℚ), (-14918093689 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-2273816433752795384171 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (493652866857575425 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (7186350509 / 68719476736 : ℚ), (0 / 1 : ℚ), (103280139488289639061 / 2361183241434822606848 : ℚ), (11688573885984563919 / 1180591620717411303424 : ℚ), (-368190077321613138843 / 590295810358705651712 : ℚ), (1664325785360046176109 / 4722366482869645213696 : ℚ), (1626496491 / 17179869184 : ℚ), (70017712250909041377 / 590295810358705651712 : ℚ), (79023171852903983481 / 2361183241434822606848 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private def values (x : Configuration) : Fin 50 → ℝ := ![chordBase x 0 1,
  chordBase x 0 2,
  chordBase x 0 3,
  chordBase x 0 4,
  chordBase x 1 2,
  chordBase x 1 3,
  chordBase x 1 4,
  chordBase x 2 3,
  chordBase x 2 4,
  chordBase x 3 4,
  sharpEnergy (chordBase x 0 1),
  sharpEnergy (chordBase x 0 2),
  sharpEnergy (chordBase x 0 3),
  sharpEnergy (chordBase x 0 4),
  sharpEnergy (chordBase x 1 2),
  sharpEnergy (chordBase x 1 3),
  sharpEnergy (chordBase x 1 4),
  sharpEnergy (chordBase x 2 3),
  sharpEnergy (chordBase x 2 4),
  sharpEnergy (chordBase x 3 4),
  coord x 0 0,
  coord x 0 1,
  coord x 0 2,
  coord x 1 0,
  coord x 1 1,
  coord x 1 2,
  coord x 2 0,
  coord x 2 1,
  coord x 2 2,
  coord x 3 0,
  coord x 3 1,
  coord x 3 2,
  product x 0 1 0,
  product x 0 1 1,
  product x 0 1 2,
  product x 0 2 0,
  product x 0 2 1,
  product x 0 2 2,
  product x 0 3 0,
  product x 0 3 1,
  product x 0 3 2,
  product x 1 2 0,
  product x 1 2 1,
  product x 1 2 2,
  product x 1 3 0,
  product x 1 3 1,
  product x 1 3 2,
  product x 2 3 0,
  product x 2 3 1,
  product x 2 3 2]

private theorem widen {b : ℚ × ℚ} {v : ℝ} {l h : ℚ}
    (hbound : (b.1 : ℝ) ≤ v ∧ v ≤ (b.2 : ℝ))
    (hl : l ≤ b.1) (hh : b.2 ≤ h) : (l : ℝ) ≤ v ∧ v ≤ (h : ℝ) :=
  ⟨(Rat.cast_le.mpr hl).trans hbound.1, hbound.2.trans (Rat.cast_le.mpr hh)⟩

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) := by
  fin_cases i
  · change (lo 0 : ℝ) ≤ chordBase x 0 1 ∧ chordBase x 0 1 ≤ (hi 0 : ℝ)
    exact widen (base_mem hx 0 1) (by decide +kernel) (by decide +kernel)
  · change (lo 1 : ℝ) ≤ chordBase x 0 2 ∧ chordBase x 0 2 ≤ (hi 1 : ℝ)
    exact widen (base_mem hx 0 2) (by decide +kernel) (by decide +kernel)
  · change (lo 2 : ℝ) ≤ chordBase x 0 3 ∧ chordBase x 0 3 ≤ (hi 2 : ℝ)
    exact widen (base_mem hx 0 3) (by decide +kernel) (by decide +kernel)
  · change (lo 3 : ℝ) ≤ chordBase x 0 4 ∧ chordBase x 0 4 ≤ (hi 3 : ℝ)
    exact widen (base_mem hx 0 4) (by decide +kernel) (by decide +kernel)
  · change (lo 4 : ℝ) ≤ chordBase x 1 2 ∧ chordBase x 1 2 ≤ (hi 4 : ℝ)
    exact widen (base_mem hx 1 2) (by decide +kernel) (by decide +kernel)
  · change (lo 5 : ℝ) ≤ chordBase x 1 3 ∧ chordBase x 1 3 ≤ (hi 5 : ℝ)
    exact widen (base_mem hx 1 3) (by decide +kernel) (by decide +kernel)
  · change (lo 6 : ℝ) ≤ chordBase x 1 4 ∧ chordBase x 1 4 ≤ (hi 6 : ℝ)
    exact widen (base_mem hx 1 4) (by decide +kernel) (by decide +kernel)
  · change (lo 7 : ℝ) ≤ chordBase x 2 3 ∧ chordBase x 2 3 ≤ (hi 7 : ℝ)
    exact widen (base_mem hx 2 3) (by decide +kernel) (by decide +kernel)
  · change (lo 8 : ℝ) ≤ chordBase x 2 4 ∧ chordBase x 2 4 ≤ (hi 8 : ℝ)
    exact widen (base_mem hx 2 4) (by decide +kernel) (by decide +kernel)
  · change (lo 9 : ℝ) ≤ chordBase x 3 4 ∧ chordBase x 3 4 ≤ (hi 9 : ℝ)
    exact widen (base_mem hx 3 4) (by decide +kernel) (by decide +kernel)
  · change (lo 10 : ℝ) ≤ sharpEnergy (chordBase x 0 1) ∧ sharpEnergy (chordBase x 0 1) ≤ (hi 10 : ℝ)
    have h := sharp_mem x 0 1
    norm_num [lo, hi, sharpEnergy] at h ⊢
    exact h
  · change (lo 11 : ℝ) ≤ sharpEnergy (chordBase x 0 2) ∧ sharpEnergy (chordBase x 0 2) ≤ (hi 11 : ℝ)
    have h := sharp_mem x 0 2
    norm_num [lo, hi, sharpEnergy] at h ⊢
    exact h
  · change (lo 12 : ℝ) ≤ sharpEnergy (chordBase x 0 3) ∧ sharpEnergy (chordBase x 0 3) ≤ (hi 12 : ℝ)
    have h := sharp_mem x 0 3
    norm_num [lo, hi, sharpEnergy] at h ⊢
    exact h
  · change (lo 13 : ℝ) ≤ sharpEnergy (chordBase x 0 4) ∧ sharpEnergy (chordBase x 0 4) ≤ (hi 13 : ℝ)
    have h := sharp_mem x 0 4
    norm_num [lo, hi, sharpEnergy] at h ⊢
    exact h
  · change (lo 14 : ℝ) ≤ sharpEnergy (chordBase x 1 2) ∧ sharpEnergy (chordBase x 1 2) ≤ (hi 14 : ℝ)
    have h := sharp_mem x 1 2
    norm_num [lo, hi, sharpEnergy] at h ⊢
    exact h
  · change (lo 15 : ℝ) ≤ sharpEnergy (chordBase x 1 3) ∧ sharpEnergy (chordBase x 1 3) ≤ (hi 15 : ℝ)
    have h := sharp_mem x 1 3
    norm_num [lo, hi, sharpEnergy] at h ⊢
    exact h
  · change (lo 16 : ℝ) ≤ sharpEnergy (chordBase x 1 4) ∧ sharpEnergy (chordBase x 1 4) ≤ (hi 16 : ℝ)
    have h := sharp_mem x 1 4
    norm_num [lo, hi, sharpEnergy] at h ⊢
    exact h
  · change (lo 17 : ℝ) ≤ sharpEnergy (chordBase x 2 3) ∧ sharpEnergy (chordBase x 2 3) ≤ (hi 17 : ℝ)
    have h := sharp_mem x 2 3
    norm_num [lo, hi, sharpEnergy] at h ⊢
    exact h
  · change (lo 18 : ℝ) ≤ sharpEnergy (chordBase x 2 4) ∧ sharpEnergy (chordBase x 2 4) ≤ (hi 18 : ℝ)
    have h := sharp_mem x 2 4
    norm_num [lo, hi, sharpEnergy] at h ⊢
    exact h
  · change (lo 19 : ℝ) ≤ sharpEnergy (chordBase x 3 4) ∧ sharpEnergy (chordBase x 3 4) ≤ (hi 19 : ℝ)
    have h := sharp_mem x 3 4
    norm_num [lo, hi, sharpEnergy] at h ⊢
    exact h
  · change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ)
    exact widen (coord_mem hx 0 0) (by decide +kernel) (by decide +kernel)
  · change (lo 21 : ℝ) ≤ coord x 0 1 ∧ coord x 0 1 ≤ (hi 21 : ℝ)
    exact widen (coord_mem hx 0 1) (by decide +kernel) (by decide +kernel)
  · change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ)
    exact widen (coord_mem hx 0 2) (by decide +kernel) (by decide +kernel)
  · change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ)
    exact widen (coord_mem hx 1 0) (by decide +kernel) (by decide +kernel)
  · change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ)
    exact widen (coord_mem hx 1 1) (by decide +kernel) (by decide +kernel)
  · change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ)
    exact widen (coord_mem hx 1 2) (by decide +kernel) (by decide +kernel)
  · change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ)
    exact widen (coord_mem hx 2 0) (by decide +kernel) (by decide +kernel)
  · change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ)
    exact widen (coord_mem hx 2 1) (by decide +kernel) (by decide +kernel)
  · change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ)
    exact widen (coord_mem hx 2 2) (by decide +kernel) (by decide +kernel)
  · change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ)
    exact widen (coord_mem hx 3 0) (by decide +kernel) (by decide +kernel)
  · change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ)
    exact widen (coord_mem hx 3 1) (by decide +kernel) (by decide +kernel)
  · change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ)
    exact widen (coord_mem hx 3 2) (by decide +kernel) (by decide +kernel)
  · change (lo 32 : ℝ) ≤ product x 0 1 0 ∧ product x 0 1 0 ≤ (hi 32 : ℝ)
    exact widen (product_mem hx 0 1 0) (by decide +kernel) (by decide +kernel)
  · change (lo 33 : ℝ) ≤ product x 0 1 1 ∧ product x 0 1 1 ≤ (hi 33 : ℝ)
    exact widen (product_mem hx 0 1 1) (by decide +kernel) (by decide +kernel)
  · change (lo 34 : ℝ) ≤ product x 0 1 2 ∧ product x 0 1 2 ≤ (hi 34 : ℝ)
    exact widen (product_mem hx 0 1 2) (by decide +kernel) (by decide +kernel)
  · change (lo 35 : ℝ) ≤ product x 0 2 0 ∧ product x 0 2 0 ≤ (hi 35 : ℝ)
    exact widen (product_mem hx 0 2 0) (by decide +kernel) (by decide +kernel)
  · change (lo 36 : ℝ) ≤ product x 0 2 1 ∧ product x 0 2 1 ≤ (hi 36 : ℝ)
    exact widen (product_mem hx 0 2 1) (by decide +kernel) (by decide +kernel)
  · change (lo 37 : ℝ) ≤ product x 0 2 2 ∧ product x 0 2 2 ≤ (hi 37 : ℝ)
    exact widen (product_mem hx 0 2 2) (by decide +kernel) (by decide +kernel)
  · change (lo 38 : ℝ) ≤ product x 0 3 0 ∧ product x 0 3 0 ≤ (hi 38 : ℝ)
    exact widen (product_mem hx 0 3 0) (by decide +kernel) (by decide +kernel)
  · change (lo 39 : ℝ) ≤ product x 0 3 1 ∧ product x 0 3 1 ≤ (hi 39 : ℝ)
    exact widen (product_mem hx 0 3 1) (by decide +kernel) (by decide +kernel)
  · change (lo 40 : ℝ) ≤ product x 0 3 2 ∧ product x 0 3 2 ≤ (hi 40 : ℝ)
    exact widen (product_mem hx 0 3 2) (by decide +kernel) (by decide +kernel)
  · change (lo 41 : ℝ) ≤ product x 1 2 0 ∧ product x 1 2 0 ≤ (hi 41 : ℝ)
    exact widen (product_mem hx 1 2 0) (by decide +kernel) (by decide +kernel)
  · change (lo 42 : ℝ) ≤ product x 1 2 1 ∧ product x 1 2 1 ≤ (hi 42 : ℝ)
    exact widen (product_mem hx 1 2 1) (by decide +kernel) (by decide +kernel)
  · change (lo 43 : ℝ) ≤ product x 1 2 2 ∧ product x 1 2 2 ≤ (hi 43 : ℝ)
    exact widen (product_mem hx 1 2 2) (by decide +kernel) (by decide +kernel)
  · change (lo 44 : ℝ) ≤ product x 1 3 0 ∧ product x 1 3 0 ≤ (hi 44 : ℝ)
    exact widen (product_mem hx 1 3 0) (by decide +kernel) (by decide +kernel)
  · change (lo 45 : ℝ) ≤ product x 1 3 1 ∧ product x 1 3 1 ≤ (hi 45 : ℝ)
    exact widen (product_mem hx 1 3 1) (by decide +kernel) (by decide +kernel)
  · change (lo 46 : ℝ) ≤ product x 1 3 2 ∧ product x 1 3 2 ≤ (hi 46 : ℝ)
    exact widen (product_mem hx 1 3 2) (by decide +kernel) (by decide +kernel)
  · change (lo 47 : ℝ) ≤ product x 2 3 0 ∧ product x 2 3 0 ≤ (hi 47 : ℝ)
    exact widen (product_mem hx 2 3 0) (by decide +kernel) (by decide +kernel)
  · change (lo 48 : ℝ) ≤ product x 2 3 1 ∧ product x 2 3 1 ≤ (hi 48 : ℝ)
    exact widen (product_mem hx 2 3 1) (by decide +kernel) (by decide +kernel)
  · change (lo 49 : ℝ) ≤ product x 2 3 2 ∧ product x 2 3 2 ≤ (hi 49 : ℝ)
    exact widen (product_mem hx 2 3 2) (by decide +kernel) (by decide +kernel)

private def r0 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-52901744989226910295874772625896214617024090111853228449417882946841253653815704239591107973970366965109 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ))], (-24973051653992523476079588338970088500787158258787442245076308530606319160231433244539509868331853182179224584798185 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-24973051653992523476079588338970088500787158258787442245076308530606319160231433244539509868331853182179224584798185 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-52901744989226910295874772625896214617024090111853228449417882946841253653815704239591107973970366965109 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-24973051653992523476079588338970088500787158258787442245076308530606319160231433244539509868331853182179224584798185 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 1)) + (((-52901744989226910295874772625896214617024090111853228449417882946841253653815704239591107973970366965109 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := sharp_tangent x 0 1 (t := (272717729073 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (198135079 / 32768 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-7151073292976027736069780227876654580088175145286642308449104560224324223770571279940769843004939422891170585065 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-27036032470686606777621076550799369489607071027241612758746807970773763783330020537589311333881107180412568116529304172225825 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((-27036032470686606777621076550799369489607071027241612758746807970773763783330020537589311333881107180412568116529304172225825 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-7151073292976027736069780227876654580088175145286642308449104560224324223770571279940769843004939422891170585065 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-27036032470686606777621076550799369489607071027241612758746807970773763783330020537589311333881107180412568116529304172225825 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 3)) + (((-7151073292976027736069780227876654580088175145286642308449104560224324223770571279940769843004939422891170585065 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := sharp_tangent x 0 3 (t := (2183730625205 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (399100909 / 65536 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-15348925036798927227172396323745913280067833695194714031405272512170570098045800352063240284121359613969756143 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-29438785333959577935862023160692932740373618417215949994931521037348598383367151764262533423393860096652812547429258361073 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (15605 / 65536 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((-29438785333959577935862023160692932740373618417215949994931521037348598383367151764262533423393860096652812547429258361073 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-15348925036798927227172396323745913280067833695194714031405272512170570098045800352063240284121359613969756143 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-29438785333959577935862023160692932740373618417215949994931521037348598383367151764262533423393860096652812547429258361073 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 4)) + (((-15348925036798927227172396323745913280067833695194714031405272512170570098045800352063240284121359613969756143 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := sharp_tangent x 0 4 (t := (1105071730051 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-59330272352524467060211814572072368515183508924243507122209038373904165611035065234587574027516072651397 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ))], (-28505673424558907639466960667493856430131700146456921649196508337420865378980695422162955672234156807892279253931273 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ)⟩, (49931 / 65536 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((-28505673424558907639466960667493856430131700146456921649196508337420865378980695422162955672234156807892279253931273 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-59330272352524467060211814572072368515183508924243507122209038373904165611035065234587574027516072651397 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-28505673424558907639466960667493856430131700146456921649196508337420865378980695422162955672234156807892279253931273 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 4)) + (((-59330272352524467060211814572072368515183508924243507122209038373904165611035065234587574027516072651397 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := sharp_tangent x 0 4 (t := (276731274369 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (443035163 / 65536 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-7705472650830365209844967170195388479482456698367693344807359833386965479070201949512249541455684832964656758051 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-29469072663617422419214499440081424191433583120212813675850449228269438610542328053599083879540305964911718313601757319687417 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((-29469072663617422419214499440081424191433583120212813675850449228269438610542328053599083879540305964911718313601757319687417 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-7705472650830365209844967170195388479482456698367693344807359833386965479070201949512249541455684832964656758051 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-29469072663617422419214499440081424191433583120212813675850449228269438610542328053599083879540305964911718313601757319687417 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 2)) + (((-7705472650830365209844967170195388479482456698367693344807359833386965479070201949512249541455684832964656758051 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := sharp_tangent x 1 2 (t := (2204625071047 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (430041899 / 65536 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-661542255554000487975535826108273391555665486878841356475388720067128600913750096601600932668281781105458373 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-534015201627343275267064150430427739210239476133707043714168665463885646150014364125770218477389907388819610058397501833 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (25411 / 65536 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((-534015201627343275267064150430427739210239476133707043714168665463885646150014364125770218477389907388819610058397501833 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-661542255554000487975535826108273391555665486878841356475388720067128600913750096601600932668281781105458373 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-534015201627343275267064150430427739210239476133707043714168665463885646150014364125770218477389907388819610058397501833 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 3)) + (((-661542255554000487975535826108273391555665486878841356475388720067128600913750096601600932668281781105458373 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := sharp_tangent x 1 3 (t := (620299085761 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-361547893608666768396094502655533189044794449203118410774013052891952667535517557188014135991955137716518584607 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-604132940473632613996019712086514401392232157174993578213161576365439996346455494983460388958320485298029602978781743250705 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (40125 / 65536 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((-604132940473632613996019712086514401392232157174993578213161576365439996346455494983460388958320485298029602978781743250705 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-361547893608666768396094502655533189044794449203118410774013052891952667535517557188014135991955137716518584607 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-604132940473632613996019712086514401392232157174993578213161576365439996346455494983460388958320485298029602978781743250705 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 3)) + (((-361547893608666768396094502655533189044794449203118410774013052891952667535517557188014135991955137716518584607 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := sharp_tangent x 1 3 (t := (1267997736819 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (19683751 / 65536 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-573489088285568930729522866608968162218933703534026189450044841709681598892191881337744760660625196439931 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))], (-134633815196362535354035007400312145626382913447181096885391860882737659064081648458925740922640880482278385170484489 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ)⟩, (38227 / 65536 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((-134633815196362535354035007400312145626382913447181096885391860882737659064081648458925740922640880482278385170484489 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-573489088285568930729522866608968162218933703534026189450044841709681598892191881337744760660625196439931 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-134633815196362535354035007400312145626382913447181096885391860882737659064081648458925740922640880482278385170484489 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 4)) + (((-573489088285568930729522866608968162218933703534026189450044841709681598892191881337744760660625196439931 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := sharp_tangent x 1 4 (t := (211142619007 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-153625636963465074319608326428543003425197950903124929199466658456951614149007676734924630704790596691233853549 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-146767192165918220267453712071563538453680034250624437170777298036707582055223638450568623429603549160552581606251904666649 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (27309 / 65536 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((-146767192165918220267453712071563538453680034250624437170777298036707582055223638450568623429603549160552581606251904666649 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-153625636963465074319608326428543003425197950903124929199466658456951614149007676734924630704790596691233853549 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-146767192165918220267453712071563538453680034250624437170777298036707582055223638450568623429603549160552581606251904666649 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 4)) + (((-153625636963465074319608326428543003425197950903124929199466658456951614149007676734924630704790596691233853549 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := sharp_tangent x 1 4 (t := (856070398473 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (4233385 / 32768 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-106487059852595412616028335983990047850357540167610481257664406467695424490668583004418034240924388927 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ))], (-25252119040294141970819316643419911038595510421498663064657172506120037439322366893888644010082386547593828457425 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ)⟩, (1009 / 1024 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((-25252119040294141970819316643419911038595510421498663064657172506120037439322366893888644010082386547593828457425 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-106487059852595412616028335983990047850357540167610481257664406467695424490668583004418034240924388927 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-25252119040294141970819316643419911038595510421498663064657172506120037439322366893888644010082386547593828457425 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 3)) + (((-106487059852595412616028335983990047850357540167610481257664406467695424490668583004418034240924388927 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sharp_tangent x 2 3 (t := (136885694739 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-120417359400174483286272630767589789111756623135558676402458839643680805985299952543525265376234971329 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ))], (-29096434919150914227791603404867094574717330461112174711148914045249257023714564804791604411256333499541241749969 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ)⟩, (15 / 1024 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((-29096434919150914227791603404867094574717330461112174711148914045249257023714564804791604411256333499541241749969 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-120417359400174483286272630767589789111756623135558676402458839643680805985299952543525265376234971329 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-29096434919150914227791603404867094574717330461112174711148914045249257023714564804791604411256333499541241749969 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 3)) + (((-120417359400174483286272630767589789111756623135558676402458839643680805985299952543525265376234971329 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sharp_tangent x 2 3 (t := (139039898093 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (409185035 / 65536 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-7747421368880542140532060344454998547636512390084073060443918016865360592703489772830698640071361856910730325213 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-29654098941177358892516316408249597886446479068610223053835431567121132323568742202197392473081506939421187969339407948882169 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((-29654098941177358892516316408249597886446479068610223053835431567121132323568742202197392473081506939421187969339407948882169 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-7747421368880542140532060344454998547636512390084073060443918016865360592703489772830698640071361856910730325213 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-29654098941177358892516316408249597886446479068610223053835431567121132323568742202197392473081506939421187969339407948882169 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 4)) + (((-7747421368880542140532060344454998547636512390084073060443918016865360592703489772830698640071361856910730325213 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := sharp_tangent x 2 4 (t := (2206146717241 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (216191527 / 32768 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-1169697447836601319315820719897555621080474363923607295611495854784721504980278657604079006102608677038671 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))], (-446877832930721737066994220805757474512112328878072767631329143475247141701420808234101319024507787672222722881760049 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((-446877832930721737066994220805757474512112328878072767631329143475247141701420808234101319024507787672222722881760049 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-1169697447836601319315820719897555621080474363923607295611495854784721504980278657604079006102608677038671 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-446877832930721737066994220805757474512112328878072767631329143475247141701420808234101319024507787672222722881760049 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 3 4)) + (((-1169697447836601319315820719897555621080474363923607295611495854784721504980278657604079006102608677038671 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := sharp_tangent x 3 4 (t := (299368313187 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (17112953 / 65536 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-263 / 256 : ℚ))], (0 / 1 : ℚ)⟩, (198135079 / 16384 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-263 / 256 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-263 / 256 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (20444579527 / 34359738368 : ℚ)), (25, (-1853367425 / 68719476736 : ℚ))], (37891317713163707975 / 2361183241434822606848 : ℚ)⟩, (198135079 / 16384 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((37891317713163707975 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (20444579527 / 34359738368 : ℚ)), (25, (-1853367425 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((37891317713163707975 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((20444579527 / 34359738368 : ℚ) : ℝ) * (coord x 0 2) + (((-1853367425 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-263 / 256 : ℚ))], (0 / 1 : ℚ)⟩, (798201817 / 65536 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-263 / 256 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-263 / 256 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (35685188217 / 68719476736 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (798201817 / 65536 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (35685188217 / 68719476736 : ℚ)), (31, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((35685188217 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (34005514261 / 34359738368 : ℚ)), (26, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (820433153 / 65536 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (34005514261 / 34359738368 : ℚ)), (26, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((34005514261 / 34359738368 : ℚ) : ℝ) * (coord x 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (54975581389 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (860083797 / 65536 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (54975581389 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 1) + (((54975581389 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (-266354561 / 34359738368 : ℚ)), (28, (20444579527 / 34359738368 : ℚ))], (5445507004743672647 / 1180591620717411303424 : ℚ)⟩, (860083797 / 65536 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((5445507004743672647 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (-266354561 / 34359738368 : ℚ)), (28, (20444579527 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((5445507004743672647 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((-266354561 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((20444579527 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparseFast [(45, (1 / 1 : ℚ)), (24, (-14638468417 / 17179869184 : ℚ)), (30, (54975581389 / 68719476736 : ℚ))], (804758311869089491213 / 1180591620717411303424 : ℚ)⟩, (19683751 / 32768 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((804758311869089491213 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(45, (1 / 1 : ℚ)), (24, (-14638468417 / 17179869184 : ℚ)), (30, (54975581389 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((804758311869089491213 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-14638468417 / 17179869184 : ℚ) : ℝ) * (coord x 1 1) + (((54975581389 / 68719476736 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparseFast [(46, (1 / 1 : ℚ)), (25, (14918093689 / 34359738368 : ℚ)), (31, (20444579527 / 34359738368 : ℚ))], (-304994152815997305103 / 1180591620717411303424 : ℚ)⟩, (19683751 / 32768 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((-304994152815997305103 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(46, (1 / 1 : ℚ)), (25, (14918093689 / 34359738368 : ℚ)), (31, (20444579527 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-304994152815997305103 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((14918093689 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((20444579527 / 34359738368 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparseFast [(47, (1 / 1 : ℚ)), (26, (1626496491 / 17179869184 : ℚ)), (29, (1 / 1 : ℚ))], (-1626496491 / 17179869184 : ℚ)⟩, (818370069 / 65536 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((-1626496491 / 17179869184 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(47, (1 / 1 : ℚ)), (26, (1626496491 / 17179869184 : ℚ)), (29, (1 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1626496491 / 17179869184 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((1626496491 / 17179869184 : ℚ) : ℝ) * (coord x 2 0) + (((1 / 1 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-14638468417 / 17179869184 : ℚ)), (30, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (818370069 / 65536 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-14638468417 / 17179869184 : ℚ)), (30, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-14638468417 / 17179869184 : ℚ) : ℝ) * (coord x 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (14918093689 / 34359738368 : ℚ)), (31, (-266354561 / 34359738368 : ℚ))], (3973502295490465529 / 1180591620717411303424 : ℚ)⟩, (818370069 / 65536 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((3973502295490465529 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (14918093689 / 34359738368 : ℚ)), (31, (-266354561 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((3973502295490465529 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((14918093689 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (((-266354561 / 34359738368 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparseFast [(23, (32 / 625 : ℚ)), (24, (96 / 125 : ℚ)), (25, (399 / 625 : ℚ))], (-1 / 1 : ℚ)⟩, (21838481 / 32768 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(23, (32 / 625 : ℚ)), (24, (96 / 125 : ℚ)), (25, (399 / 625 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((32 / 625 : ℚ) : ℝ) * (coord x 1 0) + (((96 / 125 : ℚ) : ℝ) * (coord x 1 1) + (((399 / 625 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h := (support _hx 1).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

private def r35 : Term ℚ 50 := ⟨⟨sparseFast [(26, (-1984 / 1989 : ℚ)), (27, (128 / 1989 : ℚ)), (28, (-59 / 1989 : ℚ))], (954149 / 956709 : ℚ)⟩, (77937947 / 65536 : ℚ)⟩
private theorem r35_valid (x : Configuration) (_hx : Contains box x) :
    (r35.row.rhs : ℝ) ≤ dot (fun i => (r35.row.weights i : ℝ)) (values x) := by
  change ((954149 / 956709 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(26, (-1984 / 1989 : ℚ)), (27, (128 / 1989 : ℚ)), (28, (-59 / 1989 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((954149 / 956709 : ℚ) : ℝ) ≤ ((-1984 / 1989 : ℚ) : ℝ) * (coord x 2 0) + (((128 / 1989 : ℚ) : ℝ) * (coord x 2 1) + (((-59 / 1989 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have hq : ((225 / 256 : ℚ) : ℝ) ≤ ((normBounds (box 2)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 2 (q := ((225 / 256 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r36 : Term ℚ 50 := ⟨⟨sparseFast [(29, (32 / 693 : ℚ)), (30, (-608 / 693 : ℚ)), (31, (331 / 693 : ℚ))], (-1 / 1 : ℚ)⟩, (17948473 / 32768 : ℚ)⟩
private theorem r36_valid (x : Configuration) (_hx : Contains box x) :
    (r36.row.rhs : ℝ) ≤ dot (fun i => (r36.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(29, (32 / 693 : ℚ)), (30, (-608 / 693 : ℚ)), (31, (331 / 693 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((32 / 693 : ℚ) : ℝ) * (coord x 3 0) + (((-608 / 693 : ℚ) : ℝ) * (coord x 3 1) + (((331 / 693 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h := (support _hx 3).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

private def terms : List (Term ℚ 50) := [r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36]
private theorem admissible (x : Configuration) (hx : Contains box x) :
    ∀ t ∈ terms, (t.row.rhs : ℝ) ≤ dot (fun i => (t.row.weights i : ℝ)) (values x) := by
  intro t ht
  simp only [terms, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · exact r0_valid x hx
  · exact r1_valid x hx
  · exact r2_valid x hx
  · exact r3_valid x hx
  · exact r4_valid x hx
  · exact r5_valid x hx
  · exact r6_valid x hx
  · exact r7_valid x hx
  · exact r8_valid x hx
  · exact r9_valid x hx
  · exact r10_valid x hx
  · exact r11_valid x hx
  · exact r12_valid x hx
  · exact r13_valid x hx
  · exact r14_valid x hx
  · exact r15_valid x hx
  · exact r16_valid x hx
  · exact r17_valid x hx
  · exact r18_valid x hx
  · exact r19_valid x hx
  · exact r20_valid x hx
  · exact r21_valid x hx
  · exact r22_valid x hx
  · exact r23_valid x hx
  · exact r24_valid x hx
  · exact r25_valid x hx
  · exact r26_valid x hx
  · exact r27_valid x hx
  · exact r28_valid x hx
  · exact r29_valid x hx
  · exact r30_valid x hx
  · exact r31_valid x hx
  · exact r32_valid x hx
  · exact r33_valid x hx
  · exact r34_valid x hx
  · exact r35_valid x hx
  · exact r36_valid x hx

private theorem arithmetic : sparseCheck lo hi objective terms (10518) = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g10Sharp box := by
  intro x hx _
  have h := check_sound lo hi objective (values x) terms (10518)
    (valueBounds x hx) (admissible x hx)
    (by simpa only [sparseCheck_eq_check] using arithmetic)
  rw [PotentialId.tbpEnergy_eq, sharp_energy_eq]
  change ((10518 : ℚ) : ℝ) < dot (fun i => (sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)] i : ℝ)) (values x) at h
  rw [dot_sparseFast] at h
  norm_num [values, add_assoc] at h ⊢
  exact h

private def address : List (Fin 7 × Bool) := [(4, false), (3, false), (5, true), (6, true), (4, false), (5, true), (1, true), (2, true), (1, true), (3, false), (0, false), (3, false), (0, false), (4, false), (5, true), (1, true), (2, false), (6, false), (3, false), (0, false), (2, false), (5, true), (6, false), (1, true), (2, false), (6, true)]
private def stage0 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 :=
  blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 4 false = stage1 :=
  blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 3 false = stage2 :=
  blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 5 true = stage3 :=
  blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 6 true = stage4 :=
  blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 4 false = stage5 :=
  blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 5 true = stage6 :=
  blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 1 true = stage7 :=
  blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 2 true = stage8 :=
  blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage9_eq : child stage8 1 true = stage9 :=
  blockEq_sound (by decide +kernel)
private def stage10 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage10_eq : child stage9 3 false = stage10 :=
  blockEq_sound (by decide +kernel)
private def stage11 : Block := ![⟨68719476736/68719476736, 76235669504/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage11_eq : child stage10 0 false = stage11 :=
  blockEq_sound (by decide +kernel)
private def stage12 : Block := ![⟨68719476736/68719476736, 76235669504/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage12_eq : child stage11 3 false = stage12 :=
  blockEq_sound (by decide +kernel)
private def stage13 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage13_eq : child stage12 0 false = stage13 :=
  blockEq_sound (by decide +kernel)
private def stage14 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage14_eq : child stage13 4 false = stage14 :=
  blockEq_sound (by decide +kernel)
private def stage15 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage15_eq : child stage14 5 true = stage15 :=
  blockEq_sound (by decide +kernel)
private def stage16 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -34359738368/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage16_eq : child stage15 1 true = stage16 :=
  blockEq_sound (by decide +kernel)
private def stage17 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -34359738368/68719476736, -17179869184/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage17_eq : child stage16 2 false = stage17 :=
  blockEq_sound (by decide +kernel)
private def stage18 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -34359738368/68719476736, -17179869184/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage18_eq : child stage17 6 false = stage18 :=
  blockEq_sound (by decide +kernel)
private def stage19 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -34359738368/68719476736, -17179869184/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage19_eq : child stage18 3 false = stage19 :=
  blockEq_sound (by decide +kernel)
private def stage20 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -34359738368/68719476736, -17179869184/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage20_eq : child stage19 0 false = stage20 :=
  blockEq_sound (by decide +kernel)
private def stage21 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -34359738368/68719476736, -25769803776/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage21_eq : child stage20 2 false = stage21 :=
  blockEq_sound (by decide +kernel)
private def stage22 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -34359738368/68719476736, -25769803776/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage22_eq : child stage21 5 true = stage22 :=
  blockEq_sound (by decide +kernel)
private def stage23 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -34359738368/68719476736, -25769803776/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage23_eq : child stage22 6 false = stage23 :=
  blockEq_sound (by decide +kernel)
private def stage24 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -34359738368/68719476736, -25769803776/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage24_eq : child stage23 1 true = stage24 :=
  blockEq_sound (by decide +kernel)
private def stage25 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -34359738368/68719476736, -30064771072/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage25_eq : child stage24 2 false = stage25 :=
  blockEq_sound (by decide +kernel)
private def stage26 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -34359738368/68719476736, -30064771072/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 38654705664/68719476736, 42949672960/68719476736⟩]
private theorem stage26_eq : child stage25 6 true = stage26 :=
  blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq, stage20_eq, stage21_eq, stage22_eq, stage23_eq, stage24_eq, stage25_eq, stage26_eq] <;> rfl

theorem cert65 : StrictOnBlock .g10Sharp (boxAt [(4, false), (3, false), (5, true), (6, true), (4, false), (5, true), (1, true), (2, true), (1, true), (3, false), (0, false), (3, false), (0, false), (4, false), (5, true), (1, true), (2, false), (6, false), (3, false), (0, false), (2, false), (5, true), (6, false), (1, true), (2, false), (6, true)]) := by
  change StrictOnBlock .g10Sharp (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert65

end
end FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023131.DualReplacement
