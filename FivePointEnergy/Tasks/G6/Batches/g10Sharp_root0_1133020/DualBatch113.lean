module

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1133020.Base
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
open FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1133020 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1133020.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨69659000832/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, -36507222016/68719476736, -35433480192/68719476736⟩, ⟨-69793218560/68719476736, -68719476736/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 39728447488/68719476736, 40802189312/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(135289261727 / 68719476736 : ℚ), (0 / 1 : ℚ), (135589316521 / 68719476736 : ℚ), (4353286181 / 2147483648 : ℚ), (64581540971 / 34359738368 : ℚ), (74238143541 / 68719476736 : ℚ), (57732312567 / 68719476736 : ℚ), (66537269279 / 34359738368 : ℚ), (2 / 1 : ℚ), (34428897951 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (67780294399 / 68719476736 : ℚ), (0 / 1 : ℚ), (58318885 / 4294967296 : ℚ), (0 / 1 : ℚ), (-3558967569 / 4294967296 : ℚ), (-39853320453 / 68719476736 : ℚ), (-65 / 64 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (29770896617 / 34359738368 : ℚ), (-34290578785 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-73862845905676443525 / 4722366482869645213696 : ℚ), (-141456063645 / 137438953472 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-63553041704515078625 / 4722366482869645213696 : ℚ), (-110247984275 / 4398046511104 : ℚ), (-14920106703913233 / 576460752303423488 : ℚ), (-21876697344194050815 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-107363752022031243777 / 147573952589676412928 : ℚ), (1264076770831784525869 / 4722366482869645213696 : ℚ), (-104600447575 / 4398046511104 : ℚ), (0 / 1 : ℚ), (-18823139585605518675 / 2361183241434822606848 : ℚ)]
private def hi : Fin 50 → ℚ := ![(139832512711 / 68719476736 : ℚ), (4103296093 / 68719476736 : ℚ), (69903841259 / 34359738368 : ℚ), (70572844161 / 34359738368 : ℚ), (2 / 1 : ℚ), (40148922313 / 34359738368 : ℚ), (60543258773 / 68719476736 : ℚ), (35302000343 / 17179869184 : ℚ), (139634674891 / 68719476736 : ℚ), (71683554509 / 68719476736 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (2176247133 / 2147483648 : ℚ), (0 / 1 : ℚ), (1853367425 / 68719476736 : ℚ), (1696122835 / 68719476736 : ℚ), (-27986026777 / 34359738368 : ℚ), (-38447847349 / 68719476736 : ℚ), (-33810808013 / 34359738368 : ℚ), (4192257 / 134217728 : ℚ), (548930355 / 34359738368 : ℚ), (1609237655 / 68719476736 : ℚ), (30167106033 / 34359738368 : ℚ), (-32877699481 / 68719476736 : ℚ), (3691182456884582055 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (-2242235588043885865 / 295147905179352825856 : ℚ), (-2291706520989208219187 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (1017369638550685875 / 2361183241434822606848 : ℚ), (3502098833009393115 / 147573952589676412928 : ℚ), (0 / 1 : ℚ), (-1917390775096998685 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (2729464733587351925 / 4722366482869645213696 : ℚ), (-833169109898660713409 / 1180591620717411303424 : ℚ), (1366593424837448389605 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (126468261436586481 / 4611686018427387904 : ℚ), (0 / 1 : ℚ)]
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

private def r0 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-209262863909353652605146071791982731705810351142614353050903966629622684979360280105112049639149139 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ))], (-24835599443992200165216552093310561441572613936128879990658857599294158622008868516733389825035433492121399961 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-24835599443992200165216552093310561441572613936128879990658857599294158622008868516733389825035433492121399961 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-209262863909353652605146071791982731705810351142614353050903966629622684979360280105112049639149139 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-24835599443992200165216552093310561441572613936128879990658857599294158622008868516733389825035433492121399961 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 1)) + (((-209262863909353652605146071791982731705810351142614353050903966629622684979360280105112049639149139 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := sharp_tangent x 0 1 (t := (68496490423 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (410916383 / 65536 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-7326892556587819660182183199818747430357551340993245535409810312724444078426559313926593227957541208464092073653 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-27805114805236472799083846292948068844448684158572810913779259399209231852332917857940140655742990406741663787962134708345449 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (8897 / 65536 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((-27805114805236472799083846292948068844448684158572810913779259399209231852332917857940140655742990406741663787962134708345449 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-7326892556587819660182183199818747430357551340993245535409810312724444078426559313926593227957541208464092073653 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-27805114805236472799083846292948068844448684158572810913779259399209231852332917857940140655742990406741663787962134708345449 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 3)) + (((-7326892556587819660182183199818747430357551340993245535409810312724444078426559313926593227957541208464092073653 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := sharp_tangent x 0 3 (t := (2190520894321 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-14527744517111957782853355324846125163854575881357840786434131725862581603718561460859538718115681665295245707 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-27630127742573759956591756246756505143189762334296470039316884947598533360252914457257001321910668092567598012976220312041 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (56639 / 65536 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((-27630127742573759956591756246756505143189762334296470039316884947598533360252914457257001321910668092567598012976220312041 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-14527744517111957782853355324846125163854575881357840786434131725862581603718561460859538718115681665295245707 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-27630127742573759956591756246756505143189762334296470039316884947598533360252914457257001321910668092567598012976220312041 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 3)) + (((-14527744517111957782853355324846125163854575881357840786434131725862581603718561460859538718115681665295245707 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := sharp_tangent x 0 3 (t := (1097369630159 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (103570581 / 16384 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-3474520110921764489015988835353533806332288617990169290017842971483954960512350755292313 / 485667223056432267729865476705879726660601709763034880312953102434726071301302124544 : ℚ))], (-26295597579775206312297196645180468837842653025505159451140777807721740305603815629205219571621633 / 2085924839766513752338888384931203236916703635113918720651407820138886450957656787131798913024 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((-26295597579775206312297196645180468837842653025505159451140777807721740305603815629205219571621633 / 2085924839766513752338888384931203236916703635113918720651407820138886450957656787131798913024 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-3474520110921764489015988835353533806332288617990169290017842971483954960512350755292313 / 485667223056432267729865476705879726660601709763034880312953102434726071301302124544 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-26295597579775206312297196645180468837842653025505159451140777807721740305603815629205219571621633 / 2085924839766513752338888384931203236916703635113918720651407820138886450957656787131798913024 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 4)) + (((-3474520110921764489015988835353533806332288617990169290017842971483954960512350755292313 / 485667223056432267729865476705879726660601709763034880312953102434726071301302124544 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := sharp_tangent x 0 4 (t := (4353286181 / 2147483648 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (222515977 / 32768 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-27156528665551581399439534638753914331723315164157254300127723022737293893720643427648990287190638267368119 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))], (-25649689914291066657523880506903651435799762393557379740431834974504299599510040458569266276449612420467207071110815457 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ)⟩, (27287 / 32768 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((-25649689914291066657523880506903651435799762393557379740431834974504299599510040458569266276449612420467207071110815457 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-27156528665551581399439534638753914331723315164157254300127723022737293893720643427648990287190638267368119 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-25649689914291066657523880506903651435799762393557379740431834974504299599510040458569266276449612420467207071110815457 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 2)) + (((-27156528665551581399439534638753914331723315164157254300127723022737293893720643427648990287190638267368119 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := sharp_tangent x 1 2 (t := (545617878123 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-14321929975427031905531987088649130742837963510623254955378495708069030881475071796400727525410361628446589623 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-27178828341046250902362728098235323585477035660964744767987196982860008984702853403357136894036080007351747147949107076833 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (5481 / 32768 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((-27178828341046250902362728098235323585477035660964744767987196982860008984702853403357136894036080007351747147949107076833 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-14321929975427031905531987088649130742837963510623254955378495708069030881475071796400727525410361628446589623 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-27178828341046250902362728098235323585477035660964744767987196982860008984702853403357136894036080007351747147949107076833 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 2)) + (((-14321929975427031905531987088649130742837963510623254955378495708069030881475071796400727525410361628446589623 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := sharp_tangent x 1 2 (t := (1095373692011 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (399303313 / 65536 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-2498179129279213806837243665879124679016156970115616701111522902985928869927674524670229248648323046691 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ))], (-501411104538025393706836113583468168635982266235974692676002041416527260126460266255996236394789726505542997978361 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((-501411104538025393706836113583468168635982266235974692676002041416527260126460266255996236394789726505542997978361 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-2498179129279213806837243665879124679016156970115616701111522902985928869927674524670229248648323046691 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-501411104538025393706836113583468168635982266235974692676002041416527260126460266255996236394789726505542997978361 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 3)) + (((-2498179129279213806837243665879124679016156970115616701111522902985928869927674524670229248648323046691 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := sharp_tangent x 1 3 (t := (154535988167 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (9356533 / 32768 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-369930354930007548642958588924614453304119812869811771670804768039341114808937522621912936743931453797745533 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-207139765845866317764190189055926787791377558163421025759979387565285578831682577105596879949169978220668416888665450553 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((-207139765845866317764190189055926787791377558163421025759979387565285578831682577105596879949169978220668416888665450553 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-369930354930007548642958588924614453304119812869811771670804768039341114808937522621912936743931453797745533 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-207139765845866317764190189055926787791377558163421025759979387565285578831682577105596879949169978220668416888665450553 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 4)) + (((-369930354930007548642958588924614453304119812869811771670804768039341114808937522621912936743931453797745533 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := sharp_tangent x 1 4 (t := (482940597081 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (10570643 / 65536 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-14087206029813051075017373173572852703384487818448286527661789486770486132919022498577213447454867063497960189 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-26665148307720488881950554737898133496059892299934759610207259388645110076034899170621598224906906725216005701271451524921 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((-26665148307720488881950554737898133496059892299934759610207259388645110076034899170621598224906906725216005701271451524921 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-14087206029813051075017373173572852703384487818448286527661789486770486132919022498577213447454867063497960189 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-26665148307720488881950554737898133496059892299934759610207259388645110076034899170621598224906906725216005701271451524921 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 3)) + (((-14087206029813051075017373173572852703384487818448286527661789486770486132919022498577213447454867063497960189 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sharp_tangent x 2 3 (t := (1093063428313 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (393103 / 64 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-7612362282466749189396411774732381945884041065330356491092605453359541539311557694565093063745063530594434910103 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-29058842284403830787746579676277095983678325174681461355457775537891061993953573049576581345323693420820233213935555789538849 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (27923 / 65536 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((-29058842284403830787746579676277095983678325174681461355457775537891061993953573049576581345323693420820233213935555789538849 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-7612362282466749189396411774732381945884041065330356491092605453359541539311557694565093063745063530594434910103 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-29058842284403830787746579676277095983678325174681461355457775537891061993953573049576581345323693420820233213935555789538849 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 4)) + (((-7612362282466749189396411774732381945884041065330356491092605453359541539311557694565093063745063530594434910103 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := sharp_tangent x 2 4 (t := (2201218976971 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-14984884512445182570575810396486593866892401127610686522937933232800137445628938847226348278253896164921149335 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-28635423619886602862772915180895204441650939427601110965527530670627388312189530377006878699022634947186047490806099297825 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (37613 / 65536 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((-28635423619886602862772915180895204441650939427601110965527530670627388312189530377006878699022634947186047490806099297825 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-14984884512445182570575810396486593866892401127610686522937933232800137445628938847226348278253896164921149335 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-28635423619886602862772915180895204441650939427601110965527530670627388312189530377006878699022634947186047490806099297825 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 4)) + (((-14984884512445182570575810396486593866892401127610686522937933232800137445628938847226348278253896164921149335 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := sharp_tangent x 2 4 (t := (1101707349195 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (426764001 / 65536 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-7074832033556344794750484503785013695487334992036910021251315849672262621654310321690279932448283 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ))], (-298114136138874416294683512823066081145468696933487771022002710984107367508170818676399285104008265509664713 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ)⟩, (11791 / 16384 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((-298114136138874416294683512823066081145468696933487771022002710984107367508170818676399285104008265509664713 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-7074832033556344794750484503785013695487334992036910021251315849672262621654310321690279932448283 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-298114136138874416294683512823066081145468696933487771022002710984107367508170818676399285104008265509664713 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 3 4)) + (((-7074832033556344794750484503785013695487334992036910021251315849672262621654310321690279932448283 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := sharp_tangent x 3 4 (t := (34428897951 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-250405261315622720834004148784337273398949461450308845261228742842782911361023273159480321786431664289241693867 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-338915806791369687799292500824128502653989465283542110699406053521120358469353595796087854854624228958728866006398756175785 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (4593 / 16384 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((-338915806791369687799292500824128502653989465283542110699406053521120358469353595796087854854624228958728866006398756175785 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-250405261315622720834004148784337273398949461450308845261228742842782911361023273159480321786431664289241693867 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-338915806791369687799292500824128502653989465283542110699406053521120358469353595796087854854624228958728866006398756175785 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 3 4)) + (((-250405261315622720834004148784337273398949461450308845261228742842782911361023273159480321786431664289241693867 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := sharp_tangent x 3 4 (t := (1104550493039 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (13915587 / 65536 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-67780294399 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (410916383 / 32768 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-67780294399 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-67780294399 / 68719476736 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (39853320453 / 68719476736 : ℚ)), (25, (-58318885 / 4294967296 : ℚ))], (2324201212366654905 / 295147905179352825856 : ℚ)⟩, (410916383 / 32768 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((2324201212366654905 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (39853320453 / 68719476736 : ℚ)), (25, (-58318885 / 4294967296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2324201212366654905 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((39853320453 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((-58318885 / 4294967296 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-67780294399 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (828564649 / 65536 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-67780294399 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-67780294399 / 68719476736 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (34290578785 / 68719476736 : ℚ)), (31, (-58318885 / 4294967296 : ℚ))], (1999788320745854725 / 295147905179352825856 : ℚ)⟩, (828564649 / 65536 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((1999788320745854725 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (34290578785 / 68719476736 : ℚ)), (31, (-58318885 / 4294967296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((1999788320745854725 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((34290578785 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((-58318885 / 4294967296 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (65 / 64 : ℚ)), (26, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (399303313 / 32768 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (65 / 64 : ℚ)), (26, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((65 / 64 : ℚ) : ℝ) * (coord x 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (3558967569 / 4294967296 : ℚ))], (0 / 1 : ℚ)⟩, (399303313 / 32768 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (3558967569 / 4294967296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 1) + (((3558967569 / 4294967296 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (0 / 1 : ℚ)), (28, (39853320453 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (243908095 / 65536 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (0 / 1 : ℚ)), (28, (39853320453 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 2) + (((39853320453 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (-548930355 / 34359738368 : ℚ)), (28, (38447847349 / 68719476736 : ℚ))], (21105190494272378895 / 2361183241434822606848 : ℚ)⟩, (554698531 / 65536 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((21105190494272378895 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (-548930355 / 34359738368 : ℚ)), (28, (38447847349 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((21105190494272378895 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((-548930355 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((38447847349 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparseFast [(45, (1 / 1 : ℚ)), (24, (-29770896617 / 34359738368 : ℚ)), (30, (3558967569 / 4294967296 : ℚ))], (105953655559954814073 / 147573952589676412928 : ℚ)⟩, (9356533 / 16384 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((105953655559954814073 / 147573952589676412928 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(45, (1 / 1 : ℚ)), (24, (-29770896617 / 34359738368 : ℚ)), (30, (3558967569 / 4294967296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((105953655559954814073 / 147573952589676412928 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-29770896617 / 34359738368 : ℚ) : ℝ) * (coord x 1 1) + (((3558967569 / 4294967296 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparseFast [(46, (1 / 1 : ℚ)), (25, (34290578785 / 68719476736 : ℚ)), (31, (39853320453 / 68719476736 : ℚ))], (-1366593424837448389605 / 4722366482869645213696 : ℚ)⟩, (9356533 / 16384 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((-1366593424837448389605 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(46, (1 / 1 : ℚ)), (25, (34290578785 / 68719476736 : ℚ)), (31, (39853320453 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1366593424837448389605 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((34290578785 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((39853320453 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (65 / 64 : ℚ))], (0 / 1 : ℚ)⟩, (393103 / 32 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (65 / 64 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (((65 / 64 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-29770896617 / 34359738368 : ℚ)), (30, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (95469583 / 8192 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-29770896617 / 34359738368 : ℚ)), (30, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-29770896617 / 34359738368 : ℚ) : ℝ) * (coord x 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (34290578785 / 68719476736 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (393103 / 32 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (34290578785 / 68719476736 : ℚ)), (31, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((34290578785 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r35 : Term ℚ 50 := ⟨⟨sparseFast [(23, (-128 / 10437 : ℚ)), (24, (8576 / 10437 : ℚ)), (25, (5947 / 10437 : ℚ))], (-1 / 1 : ℚ)⟩, (39464619 / 65536 : ℚ)⟩
private theorem r35_valid (x : Configuration) (_hx : Contains box x) :
    (r35.row.rhs : ℝ) ≤ dot (fun i => (r35.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(23, (-128 / 10437 : ℚ)), (24, (8576 / 10437 : ℚ)), (25, (5947 / 10437 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((-128 / 10437 : ℚ) : ℝ) * (coord x 1 0) + (((8576 / 10437 : ℚ) : ℝ) * (coord x 1 1) + (((5947 / 10437 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h := (support _hx 1).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

private def r36 : Term ℚ 50 := ⟨⟨sparseFast [(29, (-128 / 11005 : ℚ)), (30, (-1920 / 2201 : ℚ)), (31, (5379 / 11005 : ℚ))], (-1 / 1 : ℚ)⟩, (8887875 / 16384 : ℚ)⟩
private theorem r36_valid (x : Configuration) (_hx : Contains box x) :
    (r36.row.rhs : ℝ) ≤ dot (fun i => (r36.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(29, (-128 / 11005 : ℚ)), (30, (-1920 / 2201 : ℚ)), (31, (5379 / 11005 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((-128 / 11005 : ℚ) : ℝ) * (coord x 3 0) + (((-1920 / 2201 : ℚ) : ℝ) * (coord x 3 1) + (((5379 / 11005 : ℚ) : ℝ) * (coord x 3 2) + (0)))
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

private def address : List (Fin 7 × Bool) := [(1, false), (5, false), (4, false), (3, true), (3, true), (3, true), (2, false), (0, false), (1, false), (6, true), (5, false), (0, false), (6, false), (5, false), (2, true), (1, false), (3, true), (4, false), (4, false), (2, true), (1, false), (5, false), (6, false), (3, true), (0, false), (4, false), (2, true), (6, true), (1, false), (5, false), (2, true), (6, false), (3, true), (4, false), (1, false), (5, false), (6, true), (2, false), (0, true)]
private def stage0 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 :=
  blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 1 false = stage1 :=
  blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 5 false = stage2 :=
  blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 4 false = stage3 :=
  blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 3 true = stage4 :=
  blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 3 true = stage5 :=
  blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 3 true = stage6 :=
  blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 2 false = stage7 :=
  blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 76235669504/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 0 false = stage8 :=
  blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨68719476736/68719476736, 76235669504/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage9_eq : child stage8 1 false = stage9 :=
  blockEq_sound (by decide +kernel)
private def stage10 : Block := ![⟨68719476736/68719476736, 76235669504/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage10_eq : child stage9 6 true = stage10 :=
  blockEq_sound (by decide +kernel)
private def stage11 : Block := ![⟨68719476736/68719476736, 76235669504/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage11_eq : child stage10 5 false = stage11 :=
  blockEq_sound (by decide +kernel)
private def stage12 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage12_eq : child stage11 0 false = stage12 :=
  blockEq_sound (by decide +kernel)
private def stage13 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage13_eq : child stage12 6 false = stage13 :=
  blockEq_sound (by decide +kernel)
private def stage14 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage14_eq : child stage13 5 false = stage14 :=
  blockEq_sound (by decide +kernel)
private def stage15 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage15_eq : child stage14 2 true = stage15 :=
  blockEq_sound (by decide +kernel)
private def stage16 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage16_eq : child stage15 1 false = stage16 :=
  blockEq_sound (by decide +kernel)
private def stage17 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage17_eq : child stage16 3 true = stage17 :=
  blockEq_sound (by decide +kernel)
private def stage18 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage18_eq : child stage17 4 false = stage18 :=
  blockEq_sound (by decide +kernel)
private def stage19 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage19_eq : child stage18 4 false = stage19 :=
  blockEq_sound (by decide +kernel)
private def stage20 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage20_eq : child stage19 2 true = stage20 :=
  blockEq_sound (by decide +kernel)
private def stage21 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage21_eq : child stage20 1 false = stage21 :=
  blockEq_sound (by decide +kernel)
private def stage22 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage22_eq : child stage21 5 false = stage22 :=
  blockEq_sound (by decide +kernel)
private def stage23 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage23_eq : child stage22 6 false = stage23 :=
  blockEq_sound (by decide +kernel)
private def stage24 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage24_eq : child stage23 3 true = stage24 :=
  blockEq_sound (by decide +kernel)
private def stage25 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage25_eq : child stage24 0 false = stage25 :=
  blockEq_sound (by decide +kernel)
private def stage26 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage26_eq : child stage25 4 false = stage26 :=
  blockEq_sound (by decide +kernel)
private def stage27 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -38654705664/68719476736, -34359738368/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage27_eq : child stage26 2 true = stage27 :=
  blockEq_sound (by decide +kernel)
private def stage28 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -38654705664/68719476736, -34359738368/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 38654705664/68719476736, 42949672960/68719476736⟩]
private theorem stage28_eq : child stage27 6 true = stage28 :=
  blockEq_sound (by decide +kernel)
private def stage29 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -38654705664/68719476736, -34359738368/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 38654705664/68719476736, 42949672960/68719476736⟩]
private theorem stage29_eq : child stage28 1 false = stage29 :=
  blockEq_sound (by decide +kernel)
private def stage30 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -38654705664/68719476736, -34359738368/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 38654705664/68719476736, 42949672960/68719476736⟩]
private theorem stage30_eq : child stage29 5 false = stage30 :=
  blockEq_sound (by decide +kernel)
private def stage31 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -36507222016/68719476736, -34359738368/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 38654705664/68719476736, 42949672960/68719476736⟩]
private theorem stage31_eq : child stage30 2 true = stage31 :=
  blockEq_sound (by decide +kernel)
private def stage32 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -36507222016/68719476736, -34359738368/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 38654705664/68719476736, 40802189312/68719476736⟩]
private theorem stage32_eq : child stage31 6 false = stage32 :=
  blockEq_sound (by decide +kernel)
private def stage33 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -36507222016/68719476736, -34359738368/68719476736⟩, ⟨-69793218560/68719476736, -68719476736/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 38654705664/68719476736, 40802189312/68719476736⟩]
private theorem stage33_eq : child stage32 3 true = stage33 :=
  blockEq_sound (by decide +kernel)
private def stage34 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -36507222016/68719476736, -34359738368/68719476736⟩, ⟨-69793218560/68719476736, -68719476736/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 38654705664/68719476736, 40802189312/68719476736⟩]
private theorem stage34_eq : child stage33 4 false = stage34 :=
  blockEq_sound (by decide +kernel)
private def stage35 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, -36507222016/68719476736, -34359738368/68719476736⟩, ⟨-69793218560/68719476736, -68719476736/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 38654705664/68719476736, 40802189312/68719476736⟩]
private theorem stage35_eq : child stage34 1 false = stage35 :=
  blockEq_sound (by decide +kernel)
private def stage36 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, -36507222016/68719476736, -34359738368/68719476736⟩, ⟨-69793218560/68719476736, -68719476736/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 38654705664/68719476736, 40802189312/68719476736⟩]
private theorem stage36_eq : child stage35 5 false = stage36 :=
  blockEq_sound (by decide +kernel)
private def stage37 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, -36507222016/68719476736, -34359738368/68719476736⟩, ⟨-69793218560/68719476736, -68719476736/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 39728447488/68719476736, 40802189312/68719476736⟩]
private theorem stage37_eq : child stage36 6 true = stage37 :=
  blockEq_sound (by decide +kernel)
private def stage38 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, -36507222016/68719476736, -35433480192/68719476736⟩, ⟨-69793218560/68719476736, -68719476736/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 39728447488/68719476736, 40802189312/68719476736⟩]
private theorem stage38_eq : child stage37 2 false = stage38 :=
  blockEq_sound (by decide +kernel)
private def stage39 : Block := ![⟨69659000832/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, -36507222016/68719476736, -35433480192/68719476736⟩, ⟨-69793218560/68719476736, -68719476736/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 39728447488/68719476736, 40802189312/68719476736⟩]
private theorem stage39_eq : child stage38 0 true = stage39 :=
  blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq, stage20_eq, stage21_eq, stage22_eq, stage23_eq, stage24_eq, stage25_eq, stage26_eq, stage27_eq, stage28_eq, stage29_eq, stage30_eq, stage31_eq, stage32_eq, stage33_eq, stage34_eq, stage35_eq, stage36_eq, stage37_eq, stage38_eq, stage39_eq] <;> rfl

theorem cert113 : StrictOnBlock .g10Sharp (boxAt [(1, false), (5, false), (4, false), (3, true), (3, true), (3, true), (2, false), (0, false), (1, false), (6, true), (5, false), (0, false), (6, false), (5, false), (2, true), (1, false), (3, true), (4, false), (4, false), (2, true), (1, false), (5, false), (6, false), (3, true), (0, false), (4, false), (2, true), (6, true), (1, false), (5, false), (2, true), (6, false), (3, true), (4, false), (1, false), (5, false), (6, true), (2, false), (0, true)]) := by
  change StrictOnBlock .g10Sharp (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert113

end
end FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1133020.DualReplacement
