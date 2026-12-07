module

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.Flat
public import FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.G6.GeometryDual.Flat
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 32212254720/68719476736, 34359738368/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(41839362265 / 34359738368 : ℚ), (0 / 1 : ℚ), (132115277449 / 68719476736 : ℚ), (2 / 1 : ℚ), (118310787637 / 68719476736 : ℚ), (3152139589 / 4294967296 : ℚ), (79409173117 / 68719476736 : ℚ), (93756909095 / 68719476736 : ℚ), (2 / 1 : ℚ), (49517637359 / 68719476736 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (-100 / 1 : ℚ), (126090783 / 134217728 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-23645411351 / 68719476736 : ℚ), (-63488860397 / 68719476736 : ℚ), (-14507445089 / 34359738368 : ℚ), (-9 / 8 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (52150749143 / 68719476736 : ℚ), (-43960658057 / 68719476736 : ℚ), (-401971992967 / 1099511627776 : ℚ), (0 / 1 : ℚ), (-117901208328823105 / 4611686018427387904 : ℚ), (-153 / 128 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-357265850193045865 / 9223372036854775808 : ℚ), (681456890690224714191 / 4722366482869645213696 : ℚ), (-66104867654148044621 / 295147905179352825856 : ℚ), (-140508890881587943731 / 2361183241434822606848 : ℚ), (-328833577553571549089 / 4722366482869645213696 : ℚ), (-3490337012050132351433 / 4722366482869645213696 : ℚ), (103713896498386715517 / 590295810358705651712 : ℚ), (-125161797951 / 549755813888 : ℚ), (0 / 1 : ℚ), (-425771958337261218603 / 4722366482869645213696 : ℚ)]
private def hi : Fin 50 → ℚ := ![(115750015009 / 68719476736 : ℚ), (13846291219 / 34359738368 : ℚ), (166991044655 / 68719476736 : ℚ), (145760945151 / 68719476736 : ℚ), (47660282253 / 17179869184 : ℚ), (21209891997 / 17179869184 : ℚ), (11977822281 / 8589934592 : ℚ), (164093780813 / 68719476736 : ℚ), (78404772115 / 34359738368 : ℚ), (57690424915 / 68719476736 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (1024 / 1 : ℚ), (17 / 16 : ℚ), (0 / 1 : ℚ), (8126945 / 134217728 : ℚ), (-11543429163 / 68719476736 : ℚ), (-59113528375 / 68719476736 : ℚ), (-5202046903 / 17179869184 : ℚ), (-59034181357 / 68719476736 : ℚ), (1041204193 / 4294967296 : ℚ), (9685295379 / 68719476736 : ℚ), (13906866439 / 68719476736 : ℚ), (54975581389 / 68719476736 : ℚ), (-19937132139 / 34359738368 : ℚ), (-1455520021667704629 / 9223372036854775808 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-7443666151068132531 / 9223372036854775808 : ℚ), (0 / 1 : ℚ), (78711862853887155 / 9223372036854775808 : ℚ), (236416729463 / 1099511627776 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (212808702159 / 549755813888 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-3082814789242237432625 / 4722366482869645213696 : ℚ), (637756832838232932073 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (57240805854839564077 / 295147905179352825856 : ℚ), (0 / 1 : ℚ)]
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

private def r0 : Term ℚ 50 := ⟨⟨sparse [(10, (1 / 1 : ℚ)), (0, (-18313861732839737980162892853106542873567533678725 / 1461501637330902918203684832716283019655932542976 : ℚ))], (-19965131128357951745864910169842606065372689804995321327790625 / 401734511064747568885490523085290650630550748445698208825344 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-19965131128357951745864910169842606065372689804995321327790625 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(10, (1 / 1 : ℚ)), (0, (-18313861732839737980162892853106542873567533678725 / 1461501637330902918203684832716283019655932542976 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-19965131128357951745864910169842606065372689804995321327790625 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 1)) + (((-18313861732839737980162892853106542873567533678725 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := flat_tangent x 0 1 (t := (1819928949665 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparse [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (410611 / 32768 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparse [(11, (1 / 1 : ℚ)), (1, (142724585488224772320280993765832174327131994795 / 5708990770823839524233143877797980545530986496 : ℚ))], (-508940846554425956393001101779894903645463069452099 / 392318858461667547739736838950479151006397215279002157056 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((-508940846554425956393001101779894903645463069452099 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(11, (1 / 1 : ℚ)), (1, (142724585488224772320280993765832174327131994795 / 5708990770823839524233143877797980545530986496 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-508940846554425956393001101779894903645463069452099 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 2)) + (((142724585488224772320280993765832174327131994795 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) * (chordBase x 0 2) + (0))
  have h := flat_tangent x 0 2 (t := (13846291219 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparse [(1, (-1 / 1 : ℚ)), (35, (2 / 1 : ℚ)), (36, (2 / 1 : ℚ)), (37, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (819199 / 32768 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(1, (-1 / 1 : ℚ)), (35, (2 / 1 : ℚ)), (36, (2 / 1 : ℚ)), (37, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 1) + (((2 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (0))))
  have h := pair_eq x 0 2
  norm_num at *
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparse [(12, (1 / 1 : ℚ)), (2, (-426129395712395402413607901818737114732496840725 / 5708990770823839524233143877797980545530986496 : ℚ))], (-66075228297430799745140359833795896011854884181315576878125 / 392318858461667547739736838950479151006397215279002157056 : ℚ)⟩, (639 / 2048 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((-66075228297430799745140359833795896011854884181315576878125 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(12, (1 / 1 : ℚ)), (2, (-426129395712395402413607901818737114732496840725 / 5708990770823839524233143877797980545530986496 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-66075228297430799745140359833795896011854884181315576878125 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 3)) + (((-426129395712395402413607901818737114732496840725 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := flat_tangent x 0 3 (t := (580774760605 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparse [(12, (1 / 1 : ℚ)), (2, (-7377060772145923186443075430234953476385705256405 / 91343852333181432387730302044767688728495783936 : ℚ))], (-2277958604019618938797953883125028670190582204171515811635293 / 12554203470773361527671578846415332832204710888928069025792 : ℚ)⟩, (1409 / 2048 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((-2277958604019618938797953883125028670190582204171515811635293 / 12554203470773361527671578846415332832204710888928069025792 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(12, (1 / 1 : ℚ)), (2, (-7377060772145923186443075430234953476385705256405 / 91343852333181432387730302044767688728495783936 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2277958604019618938797953883125028670190582204171515811635293 / 12554203470773361527671578846415332832204710888928069025792 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 3)) + (((-7377060772145923186443075430234953476385705256405 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := flat_tangent x 0 3 (t := (1178987404813 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparse [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (5167649 / 65536 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparse [(13, (1 / 1 : ℚ)), (3, (-85783374864766278405498379273597364282075034726805 / 1461501637330902918203684832716283019655932542976 : ℚ))], (-54408079882124455990513800419041538621456896268098903634311949 / 401734511064747568885490523085290650630550748445698208825344 : ℚ)⟩, (2655 / 32768 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((-54408079882124455990513800419041538621456896268098903634311949 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(13, (1 / 1 : ℚ)), (3, (-85783374864766278405498379273597364282075034726805 / 1461501637330902918203684832716283019655932542976 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-54408079882124455990513800419041538621456896268098903634311949 / 401734511064747568885490523085290650630550748445698208825344 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 4)) + (((-85783374864766278405498379273597364282075034726805 / 1461501637330902918203684832716283019655932542976 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := flat_tangent x 0 4 (t := (2223989230589 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparse [(13, (1 / 1 : ℚ)), (3, (-342283350276453942247665009049286714176905523205 / 5708990770823839524233143877797980545530986496 : ℚ))], (-54134453407798964628051579245045814253861528966627632452607 / 392318858461667547739736838950479151006397215279002157056 : ℚ)⟩, (30113 / 32768 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((-54134453407798964628051579245045814253861528966627632452607 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(13, (1 / 1 : ℚ)), (3, (-342283350276453942247665009049286714176905523205 / 5708990770823839524233143877797980545530986496 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-54134453407798964628051579245045814253861528966627632452607 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 0 4)) + (((-342283350276453942247665009049286714176905523205 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := flat_tangent x 0 4 (t := (558077805567 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparse [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (3922531 / 65536 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparse [(14, (1 / 1 : ℚ)), (4, (-300254138272924953003517836236172512545116382805 / 5708990770823839524233143877797980545530986496 : ℚ))], (-48335509887350897187060274984589947389608337783580119075843 / 392318858461667547739736838950479151006397215279002157056 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((-48335509887350897187060274984589947389608337783580119075843 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(14, (1 / 1 : ℚ)), (4, (-300254138272924953003517836236172512545116382805 / 5708990770823839524233143877797980545530986496 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-48335509887350897187060274984589947389608337783580119075843 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 1 2)) + (((-300254138272924953003517836236172512545116382805 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := flat_tangent x 1 2 (t := (545573491923 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparse [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (861687 / 16384 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparse [(15, (1 / 1 : ℚ)), (5, (104159254592571005927399965246526347368875061995 / 5708990770823839524233143877797980545530986496 : ℚ))], (-2285790424832234361421683742442101154998841326164540143507 / 392318858461667547739736838950479151006397215279002157056 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((-2285790424832234361421683742442101154998841326164540143507 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(15, (1 / 1 : ℚ)), (5, (104159254592571005927399965246526347368875061995 / 5708990770823839524233143877797980545530986496 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2285790424832234361421683742442101154998841326164540143507 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 1 3)) + (((104159254592571005927399965246526347368875061995 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := flat_tangent x 1 3 (t := (296351603747 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparse [(5, (-1 / 1 : ℚ)), (44, (2 / 1 : ℚ)), (45, (2 / 1 : ℚ)), (46, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (597845 / 32768 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(5, (-1 / 1 : ℚ)), (44, (2 / 1 : ℚ)), (45, (2 / 1 : ℚ)), (46, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparse [(16, (1 / 1 : ℚ)), (6, (80463722756163902281181308362188079629023814395 / 5708990770823839524233143877797980545530986496 : ℚ))], (-4159661732952383406356114230164435083944688728988752887999 / 392318858461667547739736838950479151006397215279002157056 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((-4159661732952383406356114230164435083944688728988752887999 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(16, (1 / 1 : ℚ)), (6, (80463722756163902281181308362188079629023814395 / 5708990770823839524233143877797980545530986496 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-4159661732952383406356114230164435083944688728988752887999 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 1 4)) + (((80463722756163902281181308362188079629023814395 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := flat_tangent x 1 4 (t := (334050097599 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparse [(6, (-1 / 1 : ℚ)), (25, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (461839 / 32768 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(6, (-1 / 1 : ℚ)), (25, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparse [(17, (1 / 1 : ℚ)), (7, (-317707665586982950993906365119314665570008540725 / 5708990770823839524233143877797980545530986496 : ℚ))], (-50727666104157191011726609798738865180994427107733466796875 / 392318858461667547739736838950479151006397215279002157056 : ℚ)⟩, (249 / 16384 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((-50727666104157191011726609798738865180994427107733466796875 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(17, (1 / 1 : ℚ)), (7, (-317707665586982950993906365119314665570008540725 / 5708990770823839524233143877797980545530986496 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-50727666104157191011726609798738865180994427107733466796875 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 2 3)) + (((-317707665586982950993906365119314665570008540725 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := flat_tangent x 2 3 (t := (550869815675 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparse [(17, (1 / 1 : ℚ)), (7, (-6069959855849831033311442109143739573345356410405 / 91343852333181432387730302044767688728495783936 : ℚ))], (-1899445078587798367415570646570613744777544472544672498155049 / 12554203470773361527671578846415332832204710888928069025792 : ℚ)⟩, (16135 / 16384 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((-1899445078587798367415570646570613744777544472544672498155049 / 12554203470773361527671578846415332832204710888928069025792 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(17, (1 / 1 : ℚ)), (7, (-6069959855849831033311442109143739573345356410405 / 91343852333181432387730302044767688728495783936 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1899445078587798367415570646570613744777544472544672498155049 / 12554203470773361527671578846415332832204710888928069025792 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 2 3)) + (((-6069959855849831033311442109143739573345356410405 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := flat_tangent x 2 3 (t := (1136908067209 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparse [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (4344223 / 65536 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparse [(18, (1 / 1 : ℚ)), (8, (-5827511684301508496158880224271600939660181010405 / 91343852333181432387730302044767688728495783936 : ℚ))], (-1830786596464696319224100385229828365241892635774236256560793 / 12554203470773361527671578846415332832204710888928069025792 : ℚ)⟩, (403 / 16384 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((-1830786596464696319224100385229828365241892635774236256560793 / 12554203470773361527671578846415332832204710888928069025792 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(18, (1 / 1 : ℚ)), (8, (-5827511684301508496158880224271600939660181010405 / 91343852333181432387730302044767688728495783936 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1830786596464696319224100385229828365241892635774236256560793 / 12554203470773361527671578846415332832204710888928069025792 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 2 4)) + (((-5827511684301508496158880224271600939660181010405 / 91343852333181432387730302044767688728495783936 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := flat_tangent x 2 4 (t := (1128567513913 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparse [(18, (1 / 1 : ℚ)), (8, (-23865439803173077514807939639631438774929214805 / 356811923176489970264571492362373784095686656 : ℚ))], (-1865922912478194792073458308331903666033213889926444907843 / 12259964326927110866866776217202473468949912977468817408 : ℚ)⟩, (15981 / 16384 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((-1865922912478194792073458308331903666033213889926444907843 / 12259964326927110866866776217202473468949912977468817408 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(18, (1 / 1 : ℚ)), (8, (-23865439803173077514807939639631438774929214805 / 356811923176489970264571492362373784095686656 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1865922912478194792073458308331903666033213889926444907843 / 12259964326927110866866776217202473468949912977468817408 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 2 4)) + (((-23865439803173077514807939639631438774929214805 / 356811923176489970264571492362373784095686656 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := flat_tangent x 2 4 (t := (284563202323 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparse [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (4378411 / 65536 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparse [(19, (1 / 1 : ℚ)), (9, (133314224267702928985881295314621639040770112795 / 5708990770823839524233143877797980545530986496 : ℚ))], (-392017960116752080281327936791962677898370121870695533401 / 392318858461667547739736838950479151006397215279002157056 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((-392017960116752080281327936791962677898370121870695533401 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(19, (1 / 1 : ℚ)), (9, (133314224267702928985881295314621639040770112795 / 5708990770823839524233143877797980545530986496 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-392017960116752080281327936791962677898370121870695533401 / 392318858461667547739736838950479151006397215279002157056 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (flatEnergy (chordBase x 3 4)) + (((133314224267702928985881295314621639040770112795 / 5708990770823839524233143877797980545530986496 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := flat_tangent x 3 4 (t := (208286533881 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparse [(9, (-1 / 1 : ℚ)), (31, (2 / 1 : ℚ))], (-2 / 1 : ℚ)⟩, (382593 / 16384 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((-2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(9, (-1 / 1 : ℚ)), (31, (2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparse [(32, (1 / 1 : ℚ)), (20, (11543429163 / 68719476736 : ℚ)), (23, (-17 / 16 : ℚ))], (196238295771 / 1099511627776 : ℚ)⟩, (410611 / 16384 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((196238295771 / 1099511627776 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(32, (1 / 1 : ℚ)), (20, (11543429163 / 68719476736 : ℚ)), (23, (-17 / 16 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((196238295771 / 1099511627776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((11543429163 / 68719476736 : ℚ) : ℝ) * (coord x 0 0) + (((-17 / 16 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparse [(34, (1 / 1 : ℚ)), (22, (14507445089 / 34359738368 : ℚ)), (25, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (410611 / 16384 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(34, (1 / 1 : ℚ)), (22, (14507445089 / 34359738368 : ℚ)), (25, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((14507445089 / 34359738368 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparse [(35, (-1 / 1 : ℚ)), (20, (-59034181357 / 68719476736 : ℚ)), (26, (126090783 / 134217728 : ℚ))], (-7443666151068132531 / 9223372036854775808 : ℚ)⟩, (819199 / 16384 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((-7443666151068132531 / 9223372036854775808 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(35, (-1 / 1 : ℚ)), (20, (-59034181357 / 68719476736 : ℚ)), (26, (126090783 / 134217728 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-7443666151068132531 / 9223372036854775808 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((-59034181357 / 68719476736 : ℚ) : ℝ) * (coord x 0 0) + (((126090783 / 134217728 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.2.2
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparse [(37, (-1 / 1 : ℚ)), (22, (9685295379 / 68719476736 : ℚ)), (28, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (819199 / 16384 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(37, (-1 / 1 : ℚ)), (22, (9685295379 / 68719476736 : ℚ)), (28, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (((9685295379 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.2.2
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparse [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-126090783 / 134217728 : ℚ))], (0 / 1 : ℚ)⟩, (5167649 / 32768 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-126090783 / 134217728 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-126090783 / 134217728 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparse [(40, (1 / 1 : ℚ)), (22, (43960658057 / 68719476736 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (5167649 / 32768 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(40, (1 / 1 : ℚ)), (22, (43960658057 / 68719476736 : ℚ)), (31, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((43960658057 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparse [(41, (1 / 1 : ℚ)), (23, (59034181357 / 68719476736 : ℚ)), (26, (11543429163 / 68719476736 : ℚ))], (-681456890690224714191 / 4722366482869645213696 : ℚ)⟩, (6893497 / 65536 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((-681456890690224714191 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(41, (1 / 1 : ℚ)), (23, (59034181357 / 68719476736 : ℚ)), (26, (11543429163 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-681456890690224714191 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((59034181357 / 68719476736 : ℚ) : ℝ) * (coord x 1 0) + (((11543429163 / 68719476736 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparse [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (63488860397 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (1016825 / 16384 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (63488860397 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 1) + (((63488860397 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparse [(42, (1 / 1 : ℚ)), (24, (-1041204193 / 4294967296 : ℚ)), (27, (59113528375 / 68719476736 : ℚ))], (61549253607074476375 / 295147905179352825856 : ℚ)⟩, (2826197 / 65536 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((61549253607074476375 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(42, (1 / 1 : ℚ)), (24, (-1041204193 / 4294967296 : ℚ)), (27, (59113528375 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((61549253607074476375 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-1041204193 / 4294967296 : ℚ) : ℝ) * (coord x 1 1) + (((59113528375 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparse [(43, (1 / 1 : ℚ)), (25, (0 / 1 : ℚ)), (28, (14507445089 / 34359738368 : ℚ))], (0 / 1 : ℚ)⟩, (6893497 / 65536 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(43, (1 / 1 : ℚ)), (25, (0 / 1 : ℚ)), (28, (14507445089 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 2) + (((14507445089 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparse [(44, (-1 / 1 : ℚ)), (23, (0 / 1 : ℚ)), (29, (-11543429163 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (2391379 / 65536 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(44, (-1 / 1 : ℚ)), (23, (0 / 1 : ℚ)), (29, (-11543429163 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 0) + (((-11543429163 / 68719476736 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r35 : Term ℚ 50 := ⟨⟨sparse [(45, (-1 / 1 : ℚ)), (24, (52150749143 / 68719476736 : ℚ)), (30, (-59113528375 / 68719476736 : ℚ))], (-3082814789242237432625 / 4722366482869645213696 : ℚ)⟩, (2391379 / 65536 : ℚ)⟩
private theorem r35_valid (x : Configuration) (_hx : Contains box x) :
    (r35.row.rhs : ℝ) ≤ dot (fun i => (r35.row.weights i : ℝ)) (values x) := by
  change ((-3082814789242237432625 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(45, (-1 / 1 : ℚ)), (24, (52150749143 / 68719476736 : ℚ)), (30, (-59113528375 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-3082814789242237432625 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((52150749143 / 68719476736 : ℚ) : ℝ) * (coord x 1 1) + (((-59113528375 / 68719476736 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).2.2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r36 : Term ℚ 50 := ⟨⟨sparse [(46, (-1 / 1 : ℚ)), (25, (-19937132139 / 34359738368 : ℚ)), (31, (-14507445089 / 34359738368 : ℚ))], (289236849738679615371 / 1180591620717411303424 : ℚ)⟩, (2391379 / 65536 : ℚ)⟩
private theorem r36_valid (x : Configuration) (_hx : Contains box x) :
    (r36.row.rhs : ℝ) ≤ dot (fun i => (r36.row.weights i : ℝ)) (values x) := by
  change ((289236849738679615371 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(46, (-1 / 1 : ℚ)), (25, (-19937132139 / 34359738368 : ℚ)), (31, (-14507445089 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((289236849738679615371 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((-1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((-19937132139 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((-14507445089 / 34359738368 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.2.2
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r37 : Term ℚ 50 := ⟨⟨sparse [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (9 / 8 : ℚ))], (0 / 1 : ℚ)⟩, (4344223 / 32768 : ℚ)⟩
private theorem r37_valid (x : Configuration) (_hx : Contains box x) :
    (r37.row.rhs : ℝ) ≤ dot (fun i => (r37.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (9 / 8 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (((9 / 8 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r38 : Term ℚ 50 := ⟨⟨sparse [(48, (1 / 1 : ℚ)), (27, (-52150749143 / 68719476736 : ℚ)), (30, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (3205203 / 32768 : ℚ)⟩
private theorem r38_valid (x : Configuration) (_hx : Contains box x) :
    (r38.row.rhs : ℝ) ≤ dot (fun i => (r38.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(48, (1 / 1 : ℚ)), (27, (-52150749143 / 68719476736 : ℚ)), (30, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-52150749143 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r39 : Term ℚ 50 := ⟨⟨sparse [(48, (1 / 1 : ℚ)), (27, (-54975581389 / 68719476736 : ℚ)), (30, (-1041204193 / 4294967296 : ℚ))], (-57240805854839564077 / 295147905179352825856 : ℚ)⟩, (284755 / 8192 : ℚ)⟩
private theorem r39_valid (x : Configuration) (_hx : Contains box x) :
    (r39.row.rhs : ℝ) ≤ dot (fun i => (r39.row.weights i : ℝ)) (values x) := by
  change ((-57240805854839564077 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(48, (1 / 1 : ℚ)), (27, (-54975581389 / 68719476736 : ℚ)), (30, (-1041204193 / 4294967296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-57240805854839564077 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-54975581389 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (((-1041204193 / 4294967296 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r40 : Term ℚ 50 := ⟨⟨sparse [(49, (1 / 1 : ℚ)), (28, (43960658057 / 68719476736 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (4344223 / 32768 : ℚ)⟩
private theorem r40_valid (x : Configuration) (_hx : Contains box x) :
    (r40.row.rhs : ℝ) ≤ dot (fun i => (r40.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(49, (1 / 1 : ℚ)), (28, (43960658057 / 68719476736 : ℚ)), (31, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((43960658057 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r41 : Term ℚ 50 := ⟨⟨sparse [(20, (2112 / 2113 : ℚ)), (21, (0 / 1 : ℚ)), (22, (65 / 2113 : ℚ))], (2112 / 2113 : ℚ)⟩, (158767 / 4096 : ℚ)⟩
private theorem r41_valid (x : Configuration) (_hx : Contains box x) :
    (r41.row.rhs : ℝ) ≤ dot (fun i => (r41.row.weights i : ℝ)) (values x) := by
  change ((2112 / 2113 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(20, (2112 / 2113 : ℚ)), (21, (0 / 1 : ℚ)), (22, (65 / 2113 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2112 / 2113 : ℚ) : ℝ) ≤ ((2112 / 2113 : ℚ) : ℝ) * (coord x 0 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 1) + (((65 / 2113 : ℚ) : ℝ) * (coord x 0 2) + (0)))
  have hq : ((1 / 1 : ℚ) : ℝ) ≤ ((normBounds (box 0)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 0 (q := ((1 / 1 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r42 : Term ℚ 50 := ⟨⟨sparse [(23, (-384 / 1501 : ℚ)), (24, (-1344 / 1501 : ℚ)), (25, (-547 / 1501 : ℚ))], (13445 / 13509 : ℚ)⟩, (1261625 / 65536 : ℚ)⟩
private theorem r42_valid (x : Configuration) (_hx : Contains box x) :
    (r42.row.rhs : ℝ) ≤ dot (fun i => (r42.row.weights i : ℝ)) (values x) := by
  change ((13445 / 13509 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(23, (-384 / 1501 : ℚ)), (24, (-1344 / 1501 : ℚ)), (25, (-547 / 1501 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((13445 / 13509 : ℚ) : ℝ) ≤ ((-384 / 1501 : ℚ) : ℝ) * (coord x 1 0) + (((-1344 / 1501 : ℚ) : ℝ) * (coord x 1 1) + (((-547 / 1501 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have hq : ((13 / 32 : ℚ) : ℝ) ≤ ((normBounds (box 1)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 1 (q := ((13 / 32 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r43 : Term ℚ 50 := ⟨⟨sparse [(26, (-544 / 549 : ℚ)), (27, (64 / 549 : ℚ)), (28, (37 / 549 : ℚ))], (544 / 549 : ℚ)⟩, (1068821 / 16384 : ℚ)⟩
private theorem r43_valid (x : Configuration) (_hx : Contains box x) :
    (r43.row.rhs : ℝ) ≤ dot (fun i => (r43.row.weights i : ℝ)) (values x) := by
  change ((544 / 549 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(26, (-544 / 549 : ℚ)), (27, (64 / 549 : ℚ)), (28, (37 / 549 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((544 / 549 : ℚ) : ℝ) ≤ ((-544 / 549 : ℚ) : ℝ) * (coord x 2 0) + (((64 / 549 : ℚ) : ℝ) * (coord x 2 1) + (((37 / 549 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have hq : ((1 / 1 : ℚ) : ℝ) ≤ ((normBounds (box 2)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 2 (q := ((1 / 1 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r44 : Term ℚ 50 := ⟨⟨sparse [(29, (512 / 5073 : ℚ)), (30, (3968 / 5073 : ℚ)), (31, (-3119 / 5073 : ℚ))], (6301361 / 6336177 : ℚ)⟩, (3335999 / 65536 : ℚ)⟩
private theorem r44_valid (x : Configuration) (_hx : Contains box x) :
    (r44.row.rhs : ℝ) ≤ dot (fun i => (r44.row.weights i : ℝ)) (values x) := by
  change ((6301361 / 6336177 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(29, (512 / 5073 : ℚ)), (30, (3968 / 5073 : ℚ)), (31, (-3119 / 5073 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((6301361 / 6336177 : ℚ) : ℝ) ≤ ((512 / 5073 : ℚ) : ℝ) * (coord x 3 0) + (((3968 / 5073 : ℚ) : ℝ) * (coord x 3 1) + (((-3119 / 5073 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have hq : ((225 / 1024 : ℚ) : ℝ) ≤ ((normBounds (box 3)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 3 (q := ((225 / 1024 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def terms : List (Term ℚ 50) := [r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44]
private theorem admissible (x : Configuration) (hx : Contains box x) :
    ∀ t ∈ terms, (t.row.rhs : ℝ) ≤ dot (fun i => (t.row.weights i : ℝ)) (values x) := by
  intro t ht
  simp only [terms, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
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
  · exact r44_valid x hx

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

private def address : List (Fin 7 × Bool) := [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, false), (6, true), (6, true), (2, true), (1, false)]
private theorem rect_ext {r s : Rect} (hx0 : r.xlo = s.xlo) (hx1 : r.xhi = s.xhi)
    (hy0 : r.ylo = s.ylo) (hy1 : r.yhi = s.yhi) : r = s := by
  cases r
  cases s
  simp_all
private def stage0 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage1 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 3 true = stage1 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage2 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 3 true = stage2 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage3 : Block := ![⟨68719476736/68719476736, 103079215104/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 4 false = stage3 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage4 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 0 false = stage4 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage5 : Block := ![⟨68719476736/68719476736, 85899345920/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 5 false = stage5 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage6 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 0 false = stage6 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage7 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage7_eq : child stage6 6 false = stage7 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage8 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage8_eq : child stage7 5 false = stage8 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage9 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage9_eq : child stage8 1 true = stage9 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage10 : Block := ![⟨68719476736/68719476736, 77309411328/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage10_eq : child stage9 2 false = stage10 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage11 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage11_eq : child stage10 0 false = stage11 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage12 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage12_eq : child stage11 5 false = stage12 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage13 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage13_eq : child stage12 6 true = stage13 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage14 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage14_eq : child stage13 3 true = stage14 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage15 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage15_eq : child stage14 1 true = stage15 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage16 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage16_eq : child stage15 2 true = stage16 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage17 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage17_eq : child stage16 4 false = stage17 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage18 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩]
private theorem stage18_eq : child stage17 6 true = stage18 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage19 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩]
private theorem stage19_eq : child stage18 2 false = stage19 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage20 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 30064771072/68719476736, 34359738368/68719476736⟩]
private theorem stage20_eq : child stage19 6 true = stage20 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage21 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 32212254720/68719476736, 34359738368/68719476736⟩]
private theorem stage21_eq : child stage20 6 true = stage21 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage22 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 32212254720/68719476736, 34359738368/68719476736⟩]
private theorem stage22_eq : child stage21 2 true = stage22 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage23 : Block := ![⟨68719476736/68719476736, 73014444032/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, -8589934592/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 32212254720/68719476736, 34359738368/68719476736⟩]
private theorem stage23_eq : child stage22 1 false = stage23 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq, stage20_eq, stage21_eq, stage22_eq, stage23_eq] <;> rfl

theorem cert0 : StrictOnBlock .g5Flat (boxAt [(3, true), (3, true), (4, false), (0, false), (5, false), (0, false), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (6, true), (3, true), (1, true), (2, true), (4, false), (6, true), (2, false), (6, true), (6, true), (2, true), (1, false)]) := by
  change StrictOnBlock .g5Flat (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert0

end
end FivePointEnergy.Tasks.G6.Batches.g5Flat_root0_1023020.DualReplacement
