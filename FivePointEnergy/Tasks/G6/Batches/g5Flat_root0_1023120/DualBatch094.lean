module

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.Flat
public import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.G6.GeometryDual.Flat
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨71940702208/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 33822867456/68719476736, 34359738368/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(121302015235 / 68719476736 : ℚ), (0 / 1 : ℚ), (66181336739 / 34359738368 : ℚ), (71865283883 / 34359738368 : ℚ), (60166877683 / 34359738368 : ℚ), (33782952339 / 34359738368 : ℚ), (9651611901 / 8589934592 : ℚ), (123002761227 / 68719476736 : ℚ), (128581141501 / 68719476736 : ℚ), (53603420265 / 68719476736 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (8448082461 / 8589934592 : ℚ), (0 / 1 : ℚ), (3145807147 / 68719476736 : ℚ), (-384983063 / 4294967296 : ℚ), (-31521835063 / 34359738368 : ℚ), (-7528257283 / 17179869184 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-2214452993 / 34359738368 : ℚ), (0 / 1 : ℚ), (54283573531 / 68719476736 : ℚ), (-10479441651 / 17179869184 : ℚ), (-26822549181445545157 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (-61181732884790435 / 2305843009213693952 : ℚ), (-69672023939 / 68719476736 : ℚ), (0 / 1 : ℚ), (-17996737679196385 / 4611686018427387904 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-85165845928386195 / 2305843009213693952 : ℚ), (0 / 1 : ℚ), (-285844323161179034631 / 2361183241434822606848 : ℚ), (-2005185663708517763 / 590295810358705651712 : ℚ), (-2653746845756273285 / 295147905179352825856 : ℚ), (-1732931209036590442507 / 2361183241434822606848 : ℚ), (553751346037825475481 / 2361183241434822606848 : ℚ), (-6893152195 / 68719476736 : ℚ), (0 / 1 : ℚ), (-2791247080477220211 / 590295810358705651712 : ℚ)]
private def hi : Fin 50 → ℚ := ![(134959140895 / 68719476736 : ℚ), (1863821899 / 34359738368 : ℚ), (73836373323 / 34359738368 : ℚ), (145760945151 / 68719476736 : ℚ), (19204990575 / 8589934592 : ℚ), (76860782717 / 68719476736 : ℚ), (83267984065 / 68719476736 : ℚ), (9834443411 / 4294967296 : ℚ), (34626092929 / 17179869184 : ℚ), (55660635363 / 68719476736 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (69672023939 / 68719476736 : ℚ), (0 / 1 : ℚ), (8126945 / 134217728 : ℚ), (0 / 1 : ℚ), (-61597290071 / 68719476736 : ℚ), (-27085484703 / 68719476736 : ℚ), (-34005514261 / 34359738368 : ℚ), (9068137137 / 68719476736 : ℚ), (266354561 / 34359738368 : ℚ), (6893152195 / 68719476736 : ℚ), (54975581389 / 68719476736 : ℚ), (-20444579527 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-85205711358656572341 / 4722366482869645213696 : ℚ), (-287281388605639476321 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (2164648867746145 / 4611686018427387904 : ℚ), (480259864745210396105 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (-64314704393446479469 / 2361183241434822606848 : ℚ), (384983063 / 4294967296 : ℚ), (0 / 1 : ℚ), (16670971872413398019 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-3343721024879464710701 / 4722366482869645213696 : ℚ), (78891932930914294233 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (498526111221756943293 / 4722366482869645213696 : ℚ), (23206230929025811443 / 590295810358705651712 : ℚ)]
private def objective : Fin 50 → ℚ := sparse [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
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
  flatEnergy (chordBase x 0 1),
  flatEnergy (chordBase x 0 2),
  flatEnergy (chordBase x 0 3),
  flatEnergy (chordBase x 0 4),
  flatEnergy (chordBase x 1 2),
  flatEnergy (chordBase x 1 3),
  flatEnergy (chordBase x 1 4),
  flatEnergy (chordBase x 2 3),
  flatEnergy (chordBase x 2 4),
  flatEnergy (chordBase x 3 4),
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
  · change (lo 10 : ℝ) ≤ flatEnergy (chordBase x 0 1) ∧ flatEnergy (chordBase x 0 1) ≤ (hi 10 : ℝ)
    have h := flat_mem x 0 1
    norm_num [lo, hi, flatEnergy] at h ⊢
    exact h
  · change (lo 11 : ℝ) ≤ flatEnergy (chordBase x 0 2) ∧ flatEnergy (chordBase x 0 2) ≤ (hi 11 : ℝ)
    have h := flat_mem x 0 2
    norm_num [lo, hi, flatEnergy] at h ⊢
    exact h
  · change (lo 12 : ℝ) ≤ flatEnergy (chordBase x 0 3) ∧ flatEnergy (chordBase x 0 3) ≤ (hi 12 : ℝ)
    have h := flat_mem x 0 3
    norm_num [lo, hi, flatEnergy] at h ⊢
    exact h
  · change (lo 13 : ℝ) ≤ flatEnergy (chordBase x 0 4) ∧ flatEnergy (chordBase x 0 4) ≤ (hi 13 : ℝ)
    have h := flat_mem x 0 4
    norm_num [lo, hi, flatEnergy] at h ⊢
    exact h
  · change (lo 14 : ℝ) ≤ flatEnergy (chordBase x 1 2) ∧ flatEnergy (chordBase x 1 2) ≤ (hi 14 : ℝ)
    have h := flat_mem x 1 2
    norm_num [lo, hi, flatEnergy] at h ⊢
    exact h
  · change (lo 15 : ℝ) ≤ flatEnergy (chordBase x 1 3) ∧ flatEnergy (chordBase x 1 3) ≤ (hi 15 : ℝ)
    have h := flat_mem x 1 3
    norm_num [lo, hi, flatEnergy] at h ⊢
    exact h
  · change (lo 16 : ℝ) ≤ flatEnergy (chordBase x 1 4) ∧ flatEnergy (chordBase x 1 4) ≤ (hi 16 : ℝ)
    have h := flat_mem x 1 4
    norm_num [lo, hi, flatEnergy] at h ⊢
    exact h
  · change (lo 17 : ℝ) ≤ flatEnergy (chordBase x 2 3) ∧ flatEnergy (chordBase x 2 3) ≤ (hi 17 : ℝ)
    have h := flat_mem x 2 3
    norm_num [lo, hi, flatEnergy] at h ⊢
    exact h
  · change (lo 18 : ℝ) ≤ flatEnergy (chordBase x 2 4) ∧ flatEnergy (chordBase x 2 4) ≤ (hi 18 : ℝ)
    have h := flat_mem x 2 4
    norm_num [lo, hi, flatEnergy] at h ⊢
    exact h
  · change (lo 19 : ℝ) ≤ flatEnergy (chordBase x 3 4) ∧ flatEnergy (chordBase x 3 4) ≤ (hi 19 : ℝ)
    have h := flat_mem x 3 4
    norm_num [lo, hi, flatEnergy] at h ⊢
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

private def r0 : Term ℚ 50 := ⟨⟨sparse [(10, (1 / 1 : ℚ)), (0, (-16302016266323386450240304602019092996484786725 / 356811923176489970264571492362373784095686656 : ℚ))], (-1344369534370859547614087910548103980101103523040771484375 / 12259964326927110866866776217202473468949912977468817408 : ℚ)⟩, (12991 / 16384 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-1344369534370859547614087910548103980101103523040771484375 / 12259964326927110866866776217202473468949912977468817408 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(10, (1 / 1 : ℚ)), (0, (-16302016266323386450240304602019092996484786725 / 356811923176489970264571492362373784095686656 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1344369534370859547614087910548103980101103523040771484375 / 12259964326927110866866776217202473468949912977468817408 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 1)) + (((-16302016266323386450240304602019092996484786725 / 356811923176489970264571492362373784095686656 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := flat_tangent x 0 1 (t := (266504000375 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparse [(10, (1 / 1 : ℚ)), (0, (-271272276706787410643440909803026104863016340725 / 5708990770823839524233143877797980545530986496 : ℚ))], (-44415448042551287146453471087278589754047983379018929353125 / 392318858461667547739736838950479151006397215279002157056 : ℚ)⟩, (3393 / 16384 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((-44415448042551287146453471087278589754047983379018929353125 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(10, (1 / 1 : ℚ)), (0, (-271272276706787410643440909803026104863016340725 / 5708990770823839524233143877797980545530986496 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-44415448042551287146453471087278589754047983379018929353125 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 1)) + (((-271272276706787410643440909803026104863016340725 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := flat_tangent x 0 1 (t := (536422282165 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparse [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (3019027 / 65536 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparse [(11, (1 / 1 : ℚ)), (1, (34844854035157804449320898798435243221232395 / 1393796574908163946345982392040522594123776 : ℚ))], (-22491688023014728729692990367881836064213009499 / 11972621413014756705924586149611790497021399392059392 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((-22491688023014728729692990367881836064213009499 / 11972621413014756705924586149611790497021399392059392 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(11, (1 / 1 : ℚ)), (1, (34844854035157804449320898798435243221232395 / 1393796574908163946345982392040522594123776 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-22491688023014728729692990367881836064213009499 / 11972621413014756705924586149611790497021399392059392 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 2)) + (((34844854035157804449320898798435243221232395 / 1393796574908163946345982392040522594123776 : ℚ) : ℝ) * (chordBase x 0 2) + (0))
  have h := flat_tangent x 0 2 (t := (1863821899 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparse [(1, (-1 / 1 : ℚ)), (35, (2 / 1 : ℚ)), (36, (2 / 1 : ℚ)), (37, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (1638397 / 65536 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(1, (-1 / 1 : ℚ)), (35, (2 / 1 : ℚ)), (36, (2 / 1 : ℚ)), (37, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 1) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (0))))
  have h := pair_eq x 0 2
  norm_num at *
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparse [(12, (1 / 1 : ℚ)), (2, (-4927035298974410604442676739507096417224005 / 87112285931760246646623899502532662132736 : ℚ))], (-49060340630173537398255816765940007567981902700829649 / 374144419156711147060143317175368453031918731001856 : ℚ)⟩, (1743 / 8192 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((-49060340630173537398255816765940007567981902700829649 / 374144419156711147060143317175368453031918731001856 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(12, (1 / 1 : ℚ)), (2, (-4927035298974410604442676739507096417224005 / 87112285931760246646623899502532662132736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-49060340630173537398255816765940007567981902700829649 / 374144419156711147060143317175368453031918731001856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 3)) + (((-4927035298974410604442676739507096417224005 / 87112285931760246646623899502532662132736 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := flat_tangent x 0 3 (t := (34525987729 / 17179869184 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparse [(12, (1 / 1 : ℚ)), (2, (-1312256070836256473200003416368440018850152805 / 22300745198530623141535718272648361505980416 : ℚ))], (-52002484544100605761802125164824573508570689727219091449 / 383123885216472214589586756787577295904684780545900544 : ℚ)⟩, (6449 / 8192 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((-52002484544100605761802125164824573508570689727219091449 / 383123885216472214589586756787577295904684780545900544 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(12, (1 / 1 : ℚ)), (2, (-1312256070836256473200003416368440018850152805 / 22300745198530623141535718272648361505980416 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-52002484544100605761802125164824573508570689727219091449 / 383123885216472214589586756787577295904684780545900544 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 3)) + (((-1312256070836256473200003416368440018850152805 / 22300745198530623141535718272648361505980416 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := flat_tangent x 0 3 (t := (139060830489 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparse [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (3824525 / 65536 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparse [(13, (1 / 1 : ℚ)), (3, (-98521534127718683576307304463125513542009205 / 1393796574908163946345982392040522594123776 : ℚ))], (-1916883536390076578167172851320363366563234222104339643 / 11972621413014756705924586149611790497021399392059392 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((-1916883536390076578167172851320363366563234222104339643 / 11972621413014756705924586149611790497021399392059392 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(13, (1 / 1 : ℚ)), (3, (-98521534127718683576307304463125513542009205 / 1393796574908163946345982392040522594123776 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1916883536390076578167172851320363366563234222104339643 / 11972621413014756705924586149611790497021399392059392 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 4)) + (((-98521534127718683576307304463125513542009205 / 1393796574908163946345982392040522594123776 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := flat_tangent x 0 4 (t := (71865283883 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparse [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (938955 / 16384 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparse [(14, (1 / 1 : ℚ)), (4, (-255667176723933022841093489293036364582015840725 / 5708990770823839524233143877797980545530986496 : ℚ))], (-42332672047699181565157734347515728358850616957314723571875 / 392318858461667547739736838950479151006397215279002157056 : ℚ)⟩, (23733 / 65536 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((-42332672047699181565157734347515728358850616957314723571875 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(14, (1 / 1 : ℚ)), (4, (-255667176723933022841093489293036364582015840725 / 5708990770823839524233143877797980545530986496 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-42332672047699181565157734347515728358850616957314723571875 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 1 2)) + (((-255667176723933022841093489293036364582015840725 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := flat_tangent x 1 2 (t := (531294275315 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparse [(14, (1 / 1 : ℚ)), (4, (-4499762183154200839555563540238918286200957992005 / 91343852333181432387730302044767688728495783936 : ℚ))], (-1464176582163106212928240429764854072171838932018055120401007 / 12554203470773361527671578846415332832204710888928069025792 : ℚ)⟩, (41803 / 65536 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((-1464176582163106212928240429764854072171838932018055120401007 / 12554203470773361527671578846415332832204710888928069025792 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(14, (1 / 1 : ℚ)), (4, (-4499762183154200839555563540238918286200957992005 / 91343852333181432387730302044767688728495783936 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1464176582163106212928240429764854072171838932018055120401007 / 12554203470773361527671578846415332832204710888928069025792 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 1 2)) + (((-4499762183154200839555563540238918286200957992005 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := flat_tangent x 1 2 (t := (1079241635247 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparse [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (3122133 / 65536 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparse [(15, (1 / 1 : ℚ)), (5, (26104141345359472906360602220773139675198454571275 / 1461501637330902918203684832716283019655932542976 : ℚ))], (-2507955321902840517344974506354647334075297550822900119846875 / 401734511064747568885490523085290650630550748445698208825344 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((-2507955321902840517344974506354647334075297550822900119846875 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(15, (1 / 1 : ℚ)), (5, (26104141345359472906360602220773139675198454571275 / 1461501637330902918203684832716283019655932542976 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2507955321902840517344974506354647334075297550822900119846875 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 1 3)) + (((26104141345359472906360602220773139675198454571275 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := flat_tangent x 1 3 (t := (1201887889355 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparse [(5, (-1 / 1 : ℚ)), (44, (2 / 1 : ℚ)), (45, (2 / 1 : ℚ)), (46, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (585275 / 32768 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(5, (-1 / 1 : ℚ)), (44, (2 / 1 : ℚ)), (45, (2 / 1 : ℚ)), (46, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparse [(16, (1 / 1 : ℚ)), (6, (24190395363601229431854873896369621340209765072395 / 1461501637330902918203684832716283019655932542976 : ℚ))], (-3095606180497460035064782374961469941156449253236096527849499 / 401734511064747568885490523085290650630550748445698208825344 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((-3095606180497460035064782374961469941156449253236096527849499 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(16, (1 / 1 : ℚ)), (6, (24190395363601229431854873896369621340209765072395 / 1461501637330902918203684832716283019655932542976 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-3095606180497460035064782374961469941156449253236096527849499 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 1 4)) + (((24190395363601229431854873896369621340209765072395 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := flat_tangent x 1 4 (t := (1253571589899 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparse [(6, (-1 / 1 : ℚ)), (25, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (1084735 / 65536 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(6, (-1 / 1 : ℚ)), (25, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparse [(17, (1 / 1 : ℚ)), (7, (-82407369511811086185334186675650092615074032128725 / 1461501637330902918203684832716283019655932542976 : ℚ))], (-52537550947447835263413077180042767798192457042285535576171875 / 401734511064747568885490523085290650630550748445698208825344 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((-52537550947447835263413077180042767798192457042285535576171875 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(17, (1 / 1 : ℚ)), (7, (-82407369511811086185334186675650092615074032128725 / 1461501637330902918203684832716283019655932542976 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-52537550947447835263413077180042767798192457042285535576171875 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 2 3)) + (((-82407369511811086185334186675650092615074032128725 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := flat_tangent x 2 3 (t := (2208482513075 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparse [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (1847637 / 32768 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparse [(18, (1 / 1 : ℚ)), (8, (-77700100366445003619168237127740219175162413714805 / 1461501637330902918203684832716283019655932542976 : ℚ))], (-49951556902211087497215195637789092941825821737303165473605051 / 401734511064747568885490523085290650630550748445698208825344 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((-49951556902211087497215195637789092941825821737303165473605051 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(18, (1 / 1 : ℚ)), (8, (-77700100366445003619168237127740219175162413714805 / 1461501637330902918203684832716283019655932542976 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-49951556902211087497215195637789092941825821737303165473605051 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 2 4)) + (((-77700100366445003619168237127740219175162413714805 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := flat_tangent x 2 4 (t := (2186300256811 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparse [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (3484193 / 65536 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparse [(19, (1 / 1 : ℚ)), (9, (2109593662862496725906642841657829390403075020795 / 91343852333181432387730302044767688728495783936 : ℚ))], (-15030807352310409360787702601805125219046450513331752068607 / 12554203470773361527671578846415332832204710888928069025792 : ℚ)⟩, (3415 / 8192 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((-15030807352310409360787702601805125219046450513331752068607 / 12554203470773361527671578846415332832204710888928069025792 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(19, (1 / 1 : ℚ)), (9, (2109593662862496725906642841657829390403075020795 / 91343852333181432387730302044767688728495783936 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-15030807352310409360787702601805125219046450513331752068607 / 12554203470773361527671578846415332832204710888928069025792 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 3 4)) + (((2109593662862496725906642841657829390403075020795 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := flat_tangent x 3 4 (t := (431913184767 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparse [(19, (1 / 1 : ℚ)), (9, (8234102237699751225013864633271942691347975995 / 356811923176489970264571492362373784095686656 : ℚ))], (-14854142879539756628935449959928317997025769450993496399 / 12259964326927110866866776217202473468949912977468817408 : ℚ)⟩, (4777 / 8192 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((-14854142879539756628935449959928317997025769450993496399 / 12259964326927110866866776217202473468949912977468817408 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(19, (1 / 1 : ℚ)), (9, (8234102237699751225013864633271942691347975995 / 356811923176489970264571492362373784095686656 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-14854142879539756628935449959928317997025769450993496399 / 12259964326927110866866776217202473468949912977468817408 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 3 4)) + (((8234102237699751225013864633271942691347975995 / 356811923176489970264571492362373784095686656 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := flat_tangent x 3 4 (t := (108235448079 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparse [(9, (-1 / 1 : ℚ)), (31, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (1512863 / 65536 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(9, (-1 / 1 : ℚ)), (31, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparse [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-69672023939 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (6038053 / 65536 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-69672023939 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-69672023939 / 68719476736 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparse [(34, (1 / 1 : ℚ)), (22, (7528257283 / 17179869184 : ℚ)), (25, (-3145807147 / 68719476736 : ℚ))], (23682445565316201601 / 1180591620717411303424 : ℚ)⟩, (6038053 / 65536 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((23682445565316201601 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(34, (1 / 1 : ℚ)), (22, (7528257283 / 17179869184 : ℚ)), (25, (-3145807147 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((23682445565316201601 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((7528257283 / 17179869184 : ℚ) : ℝ) * (coord x 0 2) + (((-3145807147 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparse [(35, (-1 / 1 : ℚ)), (20, (-1 / 1 : ℚ)), (26, (69672023939 / 68719476736 : ℚ))], (-69672023939 / 68719476736 : ℚ)⟩, (1638397 / 32768 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((-69672023939 / 68719476736 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(35, (-1 / 1 : ℚ)), (20, (-1 / 1 : ℚ)), (26, (69672023939 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-69672023939 / 68719476736 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((-1 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((69672023939 / 68719476736 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparse [(37, (-1 / 1 : ℚ)), (22, (266354561 / 34359738368 : ℚ)), (28, (3145807147 / 68719476736 : ℚ))], (837900081629847467 / 2361183241434822606848 : ℚ)⟩, (1638397 / 32768 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((837900081629847467 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(37, (-1 / 1 : ℚ)), (22, (266354561 / 34359738368 : ℚ)), (28, (3145807147 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((837900081629847467 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (((266354561 / 34359738368 : ℚ) : ℝ) * (coord x 0 2) + (((3145807147 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.2.2
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparse [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-8448082461 / 8589934592 : ℚ))], (0 / 1 : ℚ)⟩, (3824525 / 32768 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-8448082461 / 8589934592 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-8448082461 / 8589934592 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparse [(40, (1 / 1 : ℚ)), (22, (10479441651 / 17179869184 : ℚ)), (31, (-3145807147 / 68719476736 : ℚ))], (32966302442285279697 / 1180591620717411303424 : ℚ)⟩, (3824525 / 32768 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((32966302442285279697 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(40, (1 / 1 : ℚ)), (22, (10479441651 / 17179869184 : ℚ)), (31, (-3145807147 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((32966302442285279697 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((10479441651 / 17179869184 : ℚ) : ℝ) * (coord x 0 2) + (((-3145807147 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparse [(41, (1 / 1 : ℚ)), (23, (34005514261 / 34359738368 : ℚ)), (26, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (6244267 / 65536 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(41, (1 / 1 : ℚ)), (23, (34005514261 / 34359738368 : ℚ)), (26, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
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

private def r31 : Term ℚ 50 := ⟨⟨sparse [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (31521835063 / 34359738368 : ℚ))], (0 / 1 : ℚ)⟩, (631365 / 32768 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (31521835063 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 1) + (((31521835063 / 34359738368 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparse [(42, (1 / 1 : ℚ)), (24, (-9068137137 / 68719476736 : ℚ)), (27, (61597290071 / 68719476736 : ℚ))], (558572673631396466727 / 4722366482869645213696 : ℚ)⟩, (155673 / 2048 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((558572673631396466727 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(42, (1 / 1 : ℚ)), (24, (-9068137137 / 68719476736 : ℚ)), (27, (61597290071 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((558572673631396466727 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-9068137137 / 68719476736 : ℚ) : ℝ) * (coord x 1 1) + (((61597290071 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparse [(43, (1 / 1 : ℚ)), (25, (2214452993 / 34359738368 : ℚ)), (28, (7528257283 / 17179869184 : ℚ))], (-16670971872413398019 / 590295810358705651712 : ℚ)⟩, (83041 / 4096 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((-16670971872413398019 / 590295810358705651712 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(43, (1 / 1 : ℚ)), (25, (2214452993 / 34359738368 : ℚ)), (28, (7528257283 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-16670971872413398019 / 590295810358705651712 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((2214452993 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((7528257283 / 17179869184 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparse [(43, (1 / 1 : ℚ)), (25, (-266354561 / 34359738368 : ℚ)), (28, (27085484703 / 68719476736 : ℚ))], (7214342387539780383 / 2361183241434822606848 : ℚ)⟩, (4915611 / 65536 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((7214342387539780383 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(43, (1 / 1 : ℚ)), (25, (-266354561 / 34359738368 : ℚ)), (28, (27085484703 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((7214342387539780383 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((-266354561 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((27085484703 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r35 : Term ℚ 50 := ⟨⟨sparse [(45, (-1 / 1 : ℚ)), (24, (54283573531 / 68719476736 : ℚ)), (30, (-61597290071 / 68719476736 : ℚ))], (-3343721024879464710701 / 4722366482869645213696 : ℚ)⟩, (585275 / 16384 : ℚ)⟩
private theorem r35_valid (x : Configuration) (_hx : Contains box x) :
    (r35.row.rhs : ℝ) ≤ dot (fun i => (r35.row.weights i : ℝ)) (values x) := by
  change ((-3343721024879464710701 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(45, (-1 / 1 : ℚ)), (24, (54283573531 / 68719476736 : ℚ)), (30, (-61597290071 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-3343721024879464710701 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((54283573531 / 68719476736 : ℚ) : ℝ) * (coord x 1 1) + (((-61597290071 / 68719476736 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).2.2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r36 : Term ℚ 50 := ⟨⟨sparse [(46, (-1 / 1 : ℚ)), (25, (-20444579527 / 34359738368 : ℚ)), (31, (-7528257283 / 17179869184 : ℚ))], (153912054722010445141 / 590295810358705651712 : ℚ)⟩, (585275 / 16384 : ℚ)⟩
private theorem r36_valid (x : Configuration) (_hx : Contains box x) :
    (r36.row.rhs : ℝ) ≤ dot (fun i => (r36.row.weights i : ℝ)) (values x) := by
  change ((153912054722010445141 / 590295810358705651712 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(46, (-1 / 1 : ℚ)), (25, (-20444579527 / 34359738368 : ℚ)), (31, (-7528257283 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((153912054722010445141 / 590295810358705651712 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((-20444579527 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((-7528257283 / 17179869184 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.2.2
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r37 : Term ℚ 50 := ⟨⟨sparse [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (1 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (7390549 / 65536 : ℚ)⟩
private theorem r37_valid (x : Configuration) (_hx : Contains box x) :
    (r37.row.rhs : ℝ) ≤ dot (fun i => (r37.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (1 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (((1 / 1 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r38 : Term ℚ 50 := ⟨⟨sparse [(48, (1 / 1 : ℚ)), (27, (-54283573531 / 68719476736 : ℚ)), (30, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (7390549 / 65536 : ℚ)⟩
private theorem r38_valid (x : Configuration) (_hx : Contains box x) :
    (r38.row.rhs : ℝ) ≤ dot (fun i => (r38.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(48, (1 / 1 : ℚ)), (27, (-54283573531 / 68719476736 : ℚ)), (30, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-54283573531 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r39 : Term ℚ 50 := ⟨⟨sparse [(49, (1 / 1 : ℚ)), (28, (20444579527 / 34359738368 : ℚ)), (31, (-266354561 / 34359738368 : ℚ))], (5445507004743672647 / 1180591620717411303424 : ℚ)⟩, (7390549 / 65536 : ℚ)⟩
private theorem r39_valid (x : Configuration) (_hx : Contains box x) :
    (r39.row.rhs : ℝ) ≤ dot (fun i => (r39.row.weights i : ℝ)) (values x) := by
  change ((5445507004743672647 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(49, (1 / 1 : ℚ)), (28, (20444579527 / 34359738368 : ℚ)), (31, (-266354561 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((5445507004743672647 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((20444579527 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (((-266354561 / 34359738368 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r40 : Term ℚ 50 := ⟨⟨sparse [(20, (34560 / 34609 : ℚ)), (21, (0 / 1 : ℚ)), (22, (1841 / 34609 : ℚ))], (297110073 / 297118265 : ℚ)⟩, (102545 / 2048 : ℚ)⟩
private theorem r40_valid (x : Configuration) (_hx : Contains box x) :
    (r40.row.rhs : ℝ) ≤ dot (fun i => (r40.row.weights i : ℝ)) (values x) := by
  change ((297110073 / 297118265 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(20, (34560 / 34609 : ℚ)), (21, (0 / 1 : ℚ)), (22, (1841 / 34609 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((297110073 / 297118265 : ℚ) : ℝ) ≤ ((34560 / 34609 : ℚ) : ℝ) * (coord x 0 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 1) + (((1841 / 34609 : ℚ) : ℝ) * (coord x 0 2) + (0)))
  have hq : ((4489 / 4096 : ℚ) : ℝ) ≤ ((normBounds (box 0)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 0 (q := ((4489 / 4096 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r41 : Term ℚ 50 := ⟨⟨sparse [(23, (-256 / 5781 : ℚ)), (24, (-128 / 141 : ℚ)), (25, (-2411 / 5781 : ℚ))], (513869 / 514509 : ℚ)⟩, (1313005 / 65536 : ℚ)⟩
private theorem r41_valid (x : Configuration) (_hx : Contains box x) :
    (r41.row.rhs : ℝ) ≤ dot (fun i => (r41.row.weights i : ℝ)) (values x) := by
  change ((513869 / 514509 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(23, (-256 / 5781 : ℚ)), (24, (-128 / 141 : ℚ)), (25, (-2411 / 5781 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((513869 / 514509 : ℚ) : ℝ) ≤ ((-256 / 5781 : ℚ) : ℝ) * (coord x 1 0) + (((-128 / 141 : ℚ) : ℝ) * (coord x 1 1) + (((-2411 / 5781 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have hq : ((25 / 64 : ℚ) : ℝ) ≤ ((normBounds (box 1)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 1 (q := ((25 / 64 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r42 : Term ℚ 50 := ⟨⟨sparse [(26, (-1984 / 1989 : ℚ)), (27, (128 / 1989 : ℚ)), (28, (-59 / 1989 : ℚ))], (954149 / 956709 : ℚ)⟩, (832647 / 16384 : ℚ)⟩
private theorem r42_valid (x : Configuration) (_hx : Contains box x) :
    (r42.row.rhs : ℝ) ≤ dot (fun i => (r42.row.weights i : ℝ)) (values x) := by
  change ((954149 / 956709 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(26, (-1984 / 1989 : ℚ)), (27, (128 / 1989 : ℚ)), (28, (-59 / 1989 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((954149 / 956709 : ℚ) : ℝ) ≤ ((-1984 / 1989 : ℚ) : ℝ) * (coord x 2 0) + (((128 / 1989 : ℚ) : ℝ) * (coord x 2 1) + (((-59 / 1989 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have hq : ((225 / 256 : ℚ) : ℝ) ≤ ((normBounds (box 2)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 2 (q := ((225 / 256 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r43 : Term ℚ 50 := ⟨⟨sparse [(29, (4096 / 81729 : ℚ)), (30, (65024 / 81729 : ℚ)), (31, (-49343 / 81729 : ℚ))], (1661300417 / 1663430337 : ℚ)⟩, (659393 / 16384 : ℚ)⟩
private theorem r43_valid (x : Configuration) (_hx : Contains box x) :
    (r43.row.rhs : ℝ) ≤ dot (fun i => (r43.row.weights i : ℝ)) (values x) := by
  change ((1661300417 / 1663430337 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(29, (4096 / 81729 : ℚ)), (30, (65024 / 81729 : ℚ)), (31, (-49343 / 81729 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((1661300417 / 1663430337 : ℚ) : ℝ) ≤ ((4096 / 81729 : ℚ) : ℝ) * (coord x 3 0) + (((65024 / 81729 : ℚ) : ℝ) * (coord x 3 1) + (((-49343 / 81729 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have hq : ((3969 / 16384 : ℚ) : ℝ) ≤ ((normBounds (box 3)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 3 (q := ((3969 / 16384 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def terms : List (Term ℚ 50) := [r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43]
private theorem admissible (x : Configuration) (hx : Contains box x) :
    ∀ t ∈ terms, (t.row.rhs : ℝ) ≤ dot (fun i => (t.row.weights i : ℝ)) (values x) := by
  intro t ht
  simp only [terms, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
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
  · exact r37_valid x hx
  · exact r38_valid x hx
  · exact r39_valid x hx
  · exact r40_valid x hx
  · exact r41_valid x hx
  · exact r42_valid x hx
  · exact r43_valid x hx

private theorem arithmetic : check lo hi objective terms (-180) = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g5Flat box := by
  intro x hx _
  have h := check_sound lo hi objective (values x) terms (-180)
    (valueBounds x hx) (admissible x hx) arithmetic
  rw [PotentialId.tbpEnergy_eq, flat_energy_eq]
  change ((-180 : ℚ) : ℝ) < dot (fun i => (sparse [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)] i : ℝ)) (values x) at h
  rw [dot_sparse] at h
  norm_num [values, add_assoc] at h ⊢
  exact h

private def address : List (Fin 7 × Bool) := [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, false), (6, true), (2, false), (6, true), (6, true), (2, true), (1, true), (2, true), (3, false), (5, false), (6, true), (1, true), (4, false), (6, true), (0, true), (3, false), (0, true)]
private theorem rect_ext {r s : Rect} (hx0 : r.xlo = s.xlo) (hx1 : r.xhi = s.xhi)
    (hy0 : r.ylo = s.ylo) (hy1 : r.yhi = s.yhi) : r = s := by
  cases r
  cases s
  simp_all
private def stage0 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage1 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 5 false = stage1 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage2 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage2_eq : child stage1 6 false = stage2 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage3 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage3_eq : child stage2 3 false = stage3 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage4 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage4_eq : child stage3 0 false = stage4 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage5 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage5_eq : child stage4 5 false = stage5 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage6 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage6_eq : child stage5 1 true = stage6 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage7 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage7_eq : child stage6 2 false = stage7 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage8 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage8_eq : child stage7 0 false = stage8 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage9 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage9_eq : child stage8 6 true = stage9 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage10 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage10_eq : child stage9 5 false = stage10 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage11 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage11_eq : child stage10 4 false = stage11 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage12 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage12_eq : child stage11 3 false = stage12 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage13 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage13_eq : child stage12 4 false = stage13 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage14 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage14_eq : child stage13 1 true = stage14 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage15 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage15_eq : child stage14 2 true = stage15 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage16 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage16_eq : child stage15 0 false = stage16 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage17 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩]
private theorem stage17_eq : child stage16 6 true = stage17 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage18 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩]
private theorem stage18_eq : child stage17 2 false = stage18 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage19 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 30064771072/68719476736, 34359738368/68719476736⟩]
private theorem stage19_eq : child stage18 6 true = stage19 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage20 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 32212254720/68719476736, 34359738368/68719476736⟩]
private theorem stage20_eq : child stage19 6 true = stage20 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage21 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 32212254720/68719476736, 34359738368/68719476736⟩]
private theorem stage21_eq : child stage20 2 true = stage21 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage22 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 32212254720/68719476736, 34359738368/68719476736⟩]
private theorem stage22_eq : child stage21 1 true = stage22 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage23 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 32212254720/68719476736, 34359738368/68719476736⟩]
private theorem stage23_eq : child stage22 2 true = stage23 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage24 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 32212254720/68719476736, 34359738368/68719476736⟩]
private theorem stage24_eq : child stage23 3 false = stage24 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage25 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 32212254720/68719476736, 34359738368/68719476736⟩]
private theorem stage25_eq : child stage24 5 false = stage25 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage26 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 33285996544/68719476736, 34359738368/68719476736⟩]
private theorem stage26_eq : child stage25 6 true = stage26 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage27 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 33285996544/68719476736, 34359738368/68719476736⟩]
private theorem stage27_eq : child stage26 1 true = stage27 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage28 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 33285996544/68719476736, 34359738368/68719476736⟩]
private theorem stage28_eq : child stage27 4 false = stage28 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage29 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 33822867456/68719476736, 34359738368/68719476736⟩]
private theorem stage29_eq : child stage28 6 true = stage29 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage30 : Block := ![⟨70866960384/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 33822867456/68719476736, 34359738368/68719476736⟩]
private theorem stage30_eq : child stage29 0 true = stage30 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage31 : Block := ![⟨70866960384/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 33822867456/68719476736, 34359738368/68719476736⟩]
private theorem stage31_eq : child stage30 3 false = stage31 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage32 : Block := ![⟨71940702208/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 33822867456/68719476736, 34359738368/68719476736⟩]
private theorem stage32_eq : child stage31 0 true = stage32 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq, stage20_eq, stage21_eq, stage22_eq, stage23_eq, stage24_eq, stage25_eq, stage26_eq, stage27_eq, stage28_eq, stage29_eq, stage30_eq, stage31_eq, stage32_eq] <;> rfl

theorem cert94 : StrictOnBlock .g5Flat (boxAt [(5, false), (6, false), (3, false), (0, false), (5, false), (1, true), (2, false), (0, false), (6, true), (5, false), (4, false), (3, false), (4, false), (1, true), (2, true), (0, false), (6, true), (2, false), (6, true), (6, true), (2, true), (1, true), (2, true), (3, false), (5, false), (6, true), (1, true), (4, false), (6, true), (0, true), (3, false), (0, true)]) := by
  change StrictOnBlock .g5Flat (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert94

end
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023120.DualReplacement
