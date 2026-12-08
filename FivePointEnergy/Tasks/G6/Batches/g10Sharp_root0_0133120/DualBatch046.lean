module

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0133120.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0133120 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0133120.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨67645734912/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -47244640256/68719476736, -45097156608/68719476736⟩, ⟨-68719476736/68719476736, -66571993088/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 36507222016/68719476736, 38654705664/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(2 / 1 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (4227334209 / 2147483648 : ℚ), (7954803165 / 4294967296 : ℚ), (26605012293 / 34359738368 : ℚ), (82744817039 / 68719476736 : ℚ), (130707270431 / 68719476736 : ℚ), (133076911119 / 68719476736 : ℚ), (1890701521 / 2147483648 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (67100543 / 67108864 : ℚ), (0 / 1 : ℚ), (-67633087 / 4294967296 : ℚ), (0 / 1 : ℚ), (-32081241129 / 34359738368 : ℚ), (-27347068217 / 68719476736 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-2181021177 / 68719476736 : ℚ), (0 / 1 : ℚ), (1778129535 / 2147483648 : ℚ), (-2404265775 / 4294967296 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-283535282407359 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-3000031727 / 68719476736 : ℚ), (-71044708297593087099 / 2361183241434822606848 : ℚ), (-114645938162195769 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-471013766908043044161 / 590295810358705651712 : ℚ), (437013087862874828949 / 2361183241434822606848 : ℚ), (-3347067361 / 68719476736 : ℚ), (0 / 1 : ℚ), (-10079300025104175 / 36893488147419103232 : ℚ)]
private def hi : Fin 50 → ℚ := ![(144300288511 / 68719476736 : ℚ), (224121379 / 68719476736 : ℚ), (145344611581 / 68719476736 : ℚ), (2 / 1 : ℚ), (8698427369 / 4294967296 : ℚ), (64018376319 / 68719476736 : ℚ), (88347107269 / 68719476736 : ℚ), (17958228795 / 8589934592 : ℚ), (8594126849 / 4294967296 : ℚ), (16555841319 / 17179869184 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (3000031727 / 68719476736 : ℚ), (-63000666257 / 68719476736 : ℚ), (-24545923101 / 68719476736 : ℚ), (-68650272831 / 68719476736 : ℚ), (2214524931 / 68719476736 : ℚ), (4192257 / 8589934592 : ℚ), (3347067361 / 68719476736 : ℚ), (14681906009 / 17179869184 : ℚ), (-17803897049 / 34359738368 : ℚ), (3000031727 / 68719476736 : ℚ), (0 / 1 : ℚ), (1849566643915295879 / 295147905179352825856 : ℚ), (-4606470584058247233 / 4611686018427387904 : ℚ), (0 / 1 : ℚ), (147509195012883399 / 295147905179352825856 : ℚ), (3347067361 / 68719476736 : ℚ), (0 / 1 : ℚ), (162607916331697425 / 18446744073709551616 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (59644534910140631409 / 4722366482869645213696 : ℚ), (10041308275406162447 / 4722366482869645213696 : ℚ), (-112023345396249600495 / 147573952589676412928 : ℚ), (65749620160723373175 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (32513446891529210379 / 1180591620717411303424 : ℚ), (5243754570411317175 / 295147905179352825856 : ℚ)]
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

private def r0 : Term ℚ 50 := ⟨⟨sparse [(10, (1 / 1 : ℚ)), (0, (-7740179475065886737640319711663374712043593554870692556270939495958984537270430860305427476731792267134316896763 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-29622147478655194676137623667816331385829491097145757368897080902181648237237202260114669094608809055031762984166892742261769 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-29622147478655194676137623667816331385829491097145757368897080902181648237237202260114669094608809055031762984166892742261769 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(10, (1 / 1 : ℚ)), (0, (-7740179475065886737640319711663374712043593554870692556270939495958984537270430860305427476731792267134316896763 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-29622147478655194676137623667816331385829491097145757368897080902181648237237202260114669094608809055031762984166892742261769 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 1)) + (((-7740179475065886737640319711663374712043593554870692556270939495958984537270430860305427476731792267134316896763 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := sharp_tangent x 0 1 (t := (2205884590591 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparse [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (107994721 / 16384 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparse [(11, (1 / 1 : ℚ)), (1, (-32552984481268519101324058863762153172830658257182587873140232539919408907489341527104868997781205820163087 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-7295819772525219617686476788162964458033084540639657386953243957291126628863189675153750352802344582657170628109745 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((-7295819772525219617686476788162964458033084540639657386953243957291126628863189675153750352802344582657170628109745 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(11, (1 / 1 : ℚ)), (1, (-32552984481268519101324058863762153172830658257182587873140232539919408907489341527104868997781205820163087 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-7295819772525219617686476788162964458033084540639657386953243957291126628863189675153750352802344582657170628109745 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 2)) + (((-32552984481268519101324058863762153172830658257182587873140232539919408907489341527104868997781205820163087 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 0 2) + (0))
  have h := sharp_tangent x 0 2 (t := (224121379 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparse [(1, (1 / 1 : ℚ)), (35, (-2 / 1 : ℚ)), (36, (-2 / 1 : ℚ)), (37, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (1817 / 65536 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(1, (1 / 1 : ℚ)), (35, (-2 / 1 : ℚ)), (36, (-2 / 1 : ℚ)), (37, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (0))))
  have h := pair_eq x 0 2
  norm_num at *
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparse [(12, (1 / 1 : ℚ)), (2, (-15607725618546855254800162155072218271601488134271643098597522308667556231855800971027783099555925342298357905 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-30011380399756737048081880826503907025013442823064918044854577318593497584036457097611325322808561381332551858083726333425 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (32557 / 65536 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((-30011380399756737048081880826503907025013442823064918044854577318593497584036457097611325322808561381332551858083726333425 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(12, (1 / 1 : ℚ)), (2, (-15607725618546855254800162155072218271601488134271643098597522308667556231855800971027783099555925342298357905 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-30011380399756737048081880826503907025013442823064918044854577318593497584036457097611325322808561381332551858083726333425 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 3)) + (((-15607725618546855254800162155072218271601488134271643098597522308667556231855800971027783099555925342298357905 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := sharp_tangent x 0 3 (t := (1107417285885 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparse [(12, (1 / 1 : ℚ)), (2, (-8219315879138623268546330080717379446284504397964399628057383505111065859775459885124717336517856881752629693587 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-31744140306931275823190200015559190402479688260841504430528591172605826779720792526216605619663421941200106238462362192478745 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (32979 / 65536 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((-31744140306931275823190200015559190402479688260841504430528591172605826779720792526216605619663421941200106238462362192478745 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(12, (1 / 1 : ℚ)), (2, (-8219315879138623268546330080717379446284504397964399628057383505111065859775459885124717336517856881752629693587 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-31744140306931275823190200015559190402479688260841504430528591172605826779720792526216605619663421941200106238462362192478745 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 3)) + (((-8219315879138623268546330080717379446284504397964399628057383505111065859775459885124717336517856881752629693587 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := sharp_tangent x 0 3 (t := (2222740229879 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparse [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (452393581 / 65536 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparse [(13, (1 / 1 : ℚ)), (3, (-206523110597790824494630547484995494312519003101597707093900962879449153371816478088315218779435833 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ))], (-24460587366405282368359876934417252983853374731832862278282530192974057244013432174416836031931260659003477313 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((-24460587366405282368359876934417252983853374731832862278282530192974057244013432174416836031931260659003477313 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(13, (1 / 1 : ℚ)), (3, (-206523110597790824494630547484995494312519003101597707093900962879449153371816478088315218779435833 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-24460587366405282368359876934417252983853374731832862278282530192974057244013432174416836031931260659003477313 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 4)) + (((-206523110597790824494630547484995494312519003101597707093900962879449153371816478088315218779435833 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := sharp_tangent x 0 4 (t := (68381311301 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparse [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (405536501 / 65536 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparse [(14, (1 / 1 : ℚ)), (4, (-2910091044210741930861896640662238752352607372580927941512944686820104546213446531912927 / 485667223056432267729865476705879726660601709763034880312953102434726071301302124544 : ℚ))], (-21434566763030286537959578889555986704796895388460693217172147921666859136050459338351081602091921 / 2085924839766513752338888384931203236916703635113918720651407820138886450957656787131798913024 : ℚ)⟩, (16079 / 32768 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((-21434566763030286537959578889555986704796895388460693217172147921666859136050459338351081602091921 / 2085924839766513752338888384931203236916703635113918720651407820138886450957656787131798913024 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(14, (1 / 1 : ℚ)), (4, (-2910091044210741930861896640662238752352607372580927941512944686820104546213446531912927 / 485667223056432267729865476705879726660601709763034880312953102434726071301302124544 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-21434566763030286537959578889555986704796895388460693217172147921666859136050459338351081602091921 / 2085924839766513752338888384931203236916703635113918720651407820138886450957656787131798913024 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 2)) + (((-2910091044210741930861896640662238752352607372580927941512944686820104546213446531912927 / 485667223056432267729865476705879726660601709763034880312953102434726071301302124544 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := sharp_tangent x 1 2 (t := (4256260659 / 2147483648 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparse [(14, (1 / 1 : ℚ)), (4, (-407572239590659130309845416387236380989034188690888492866655043882717112831477742110541424099239 / 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716032 : ℚ))], (-24175149147181774090141979246732424587171522110429176942122227848715907073156174861927866145961225035609217 / 2239744742177804210557442280568444278121645497234649534899989100963791871180160945380877493271607115776 : ℚ)⟩, (16689 / 32768 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((-24175149147181774090141979246732424587171522110429176942122227848715907073156174861927866145961225035609217 / 2239744742177804210557442280568444278121645497234649534899989100963791871180160945380877493271607115776 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(14, (1 / 1 : ℚ)), (4, (-407572239590659130309845416387236380989034188690888492866655043882717112831477742110541424099239 / 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716032 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-24175149147181774090141979246732424587171522110429176942122227848715907073156174861927866145961225035609217 / 2239744742177804210557442280568444278121645497234649534899989100963791871180160945380877493271607115776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 2)) + (((-407572239590659130309845416387236380989034188690888492866655043882717112831477742110541424099239 / 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716032 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := sharp_tangent x 1 2 (t := (34235991323 / 17179869184 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparse [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (401385925 / 65536 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparse [(15, (1 / 1 : ℚ)), (5, (-365343694158135608424961444865513372521205320425363706847676538817024555898898073318661262583087548479189309 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-202724322088829122002308304956265269614481852745529178144345946591801643292272348959811914411065403441494736672407078841 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((-202724322088829122002308304956265269614481852745529178144345946591801643292272348959811914411065403441494736672407078841 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(15, (1 / 1 : ℚ)), (5, (-365343694158135608424961444865513372521205320425363706847676538817024555898898073318661262583087548479189309 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-202724322088829122002308304956265269614481852745529178144345946591801643292272348959811914411065403441494736672407078841 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 3)) + (((-365343694158135608424961444865513372521205320425363706847676538817024555898898073318661262583087548479189309 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := sharp_tangent x 1 3 (t := (479721955353 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparse [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (10439581 / 65536 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparse [(16, (1 / 1 : ℚ)), (6, (-871593732702472213154722348352721380991954401446620043033763950784564561153952462503307274174294853670657531 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-807034896164371040861142031608524223108283735538771860956706499995266260201767115689986766244929369183067314591670486025 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((-807034896164371040861142031608524223108283735538771860956706499995266260201767115689986766244929369183067314591670486025 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(16, (1 / 1 : ℚ)), (6, (-871593732702472213154722348352721380991954401446620043033763950784564561153952462503307274174294853670657531 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-807034896164371040861142031608524223108283735538771860956706499995266260201767115689986766244929369183067314591670486025 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 4)) + (((-871593732702472213154722348352721380991954401446620043033763950784564561153952462503307274174294853670657531 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := sharp_tangent x 1 4 (t := (675964261887 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparse [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (6226379 / 16384 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparse [(17, (1 / 1 : ℚ)), (7, (-7797233488781089711110463692592952550366692204960550156724848050977417928825302078001770971549984249492814112181 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-29873974217379559855674828244827228522193770336051010191922277261841129796982420300502524517099157005487106553299552604792937 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (9917 / 65536 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((-29873974217379559855674828244827228522193770336051010191922277261841129796982420300502524517099157005487106553299552604792937 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(17, (1 / 1 : ℚ)), (7, (-7797233488781089711110463692592952550366692204960550156724848050977417928825302078001770971549984249492814112181 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-29873974217379559855674828244827228522193770336051010191922277261841129796982420300502524517099157005487106553299552604792937 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 3)) + (((-7797233488781089711110463692592952550366692204960550156724848050977417928825302078001770971549984249492814112181 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sharp_tangent x 2 3 (t := (2207943366257 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparse [(17, (1 / 1 : ℚ)), (7, (-15948655897648106589975728575999279653471216742336207453882574254901251611703751609124793879926387198960275529 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-30767522407600430022456071597896973910335041477066672106463198782055664754659108317036213759746986610340141667186997492961 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (55619 / 65536 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((-30767522407600430022456071597896973910335041477066672106463198782055664754659108317036213759746986610340141667186997492961 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(17, (1 / 1 : ℚ)), (7, (-15948655897648106589975728575999279653471216742336207453882574254901251611703751609124793879926387198960275529 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-30767522407600430022456071597896973910335041477066672106463198782055664754659108317036213759746986610340141667186997492961 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 3)) + (((-15948655897648106589975728575999279653471216742336207453882574254901251611703751609124793879926387198960275529 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sharp_tangent x 2 3 (t := (1110450963093 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparse [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (452615987 / 65536 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparse [(18, (1 / 1 : ℚ)), (8, (-7004628186890837538223126870144137635992792525285971839996719445775663824770603092784432219783985086229108723207 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-26397282745892046769263336500806370627646375113634809195760706264534822233454655058262902657662851688548631903998304435597505 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((-26397282745892046769263336500806370627646375113634809195760706264534822233454655058262902657662851688548631903998304435597505 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(18, (1 / 1 : ℚ)), (8, (-7004628186890837538223126870144137635992792525285971839996719445775663824770603092784432219783985086229108723207 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-26397282745892046769263336500806370627646375113634809195760706264534822233454655058262902657662851688548631903998304435597505 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 4)) + (((-7004628186890837538223126870144137635992792525285971839996719445775663824770603092784432219783985086229108723207 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := sharp_tangent x 2 4 (t := (2177950881019 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparse [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (390927817 / 65536 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparse [(19, (1 / 1 : ℚ)), (9, (-767282482665418900424720495533153683829679060615740017580029526251295530390664971307203237234750311613479 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))], (-224250942852904146153706486571103246127960779626921396583089354093039110141582377143353197770087689891933127105849217 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((-224250942852904146153706486571103246127960779626921396583089354093039110141582377143353197770087689891933127105849217 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(19, (1 / 1 : ℚ)), (9, (-767282482665418900424720495533153683829679060615740017580029526251295530390664971307203237234750311613479 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-224250942852904146153706486571103246127960779626921396583089354093039110141582377143353197770087689891933127105849217 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 3 4)) + (((-767282482665418900424720495533153683829679060615740017580029526251295530390664971307203237234750311613479 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := sharp_tangent x 3 4 (t := (249160940443 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparse [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (5612763 / 32768 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparse [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-67100543 / 67108864 : ℚ))], (0 / 1 : ℚ)⟩, (401234651 / 32768 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-67100543 / 67108864 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-67100543 / 67108864 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparse [(34, (1 / 1 : ℚ)), (22, (27347068217 / 68719476736 : ℚ)), (25, (67633087 / 4294967296 : ℚ))], (-1849566643915295879 / 295147905179352825856 : ℚ)⟩, (412759141 / 32768 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((-1849566643915295879 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(34, (1 / 1 : ℚ)), (22, (27347068217 / 68719476736 : ℚ)), (25, (67633087 / 4294967296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1849566643915295879 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((27347068217 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((67633087 / 4294967296 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparse [(34, (1 / 1 : ℚ)), (22, (24545923101 / 68719476736 : ℚ)), (25, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (19219743 / 32768 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(34, (1 / 1 : ℚ)), (22, (24545923101 / 68719476736 : ℚ)), (25, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((24545923101 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparse [(35, (1 / 1 : ℚ)), (20, (68650272831 / 68719476736 : ℚ)), (26, (-1 / 1 : ℚ))], (68650272831 / 68719476736 : ℚ)⟩, (1817 / 32768 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((68650272831 / 68719476736 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(35, (1 / 1 : ℚ)), (20, (68650272831 / 68719476736 : ℚ)), (26, (-1 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((68650272831 / 68719476736 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((68650272831 / 68719476736 : ℚ) : ℝ) * (coord x 0 0) + (((-1 / 1 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparse [(37, (1 / 1 : ℚ)), (22, (-4192257 / 8589934592 : ℚ)), (28, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (1817 / 32768 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(37, (1 / 1 : ℚ)), (22, (-4192257 / 8589934592 : ℚ)), (28, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (((-4192257 / 8589934592 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparse [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-67100543 / 67108864 : ℚ))], (0 / 1 : ℚ)⟩, (226178159 / 16384 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-67100543 / 67108864 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-67100543 / 67108864 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparse [(38, (1 / 1 : ℚ)), (20, (-3347067361 / 68719476736 : ℚ)), (29, (-1 / 1 : ℚ))], (-3347067361 / 68719476736 : ℚ)⟩, (37263 / 32768 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((-3347067361 / 68719476736 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(38, (1 / 1 : ℚ)), (20, (-3347067361 / 68719476736 : ℚ)), (29, (-1 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-3347067361 / 68719476736 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-3347067361 / 68719476736 : ℚ) : ℝ) * (coord x 0 0) + (((-1 / 1 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparse [(40, (1 / 1 : ℚ)), (22, (17803897049 / 34359738368 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (452393581 / 32768 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(40, (1 / 1 : ℚ)), (22, (17803897049 / 34359738368 : ℚ)), (31, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((17803897049 / 34359738368 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparse [(41, (1 / 1 : ℚ)), (23, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (401385925 / 32768 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(41, (1 / 1 : ℚ)), (23, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((1 / 1 : ℚ) : ℝ) * (coord x 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparse [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (32081241129 / 34359738368 : ℚ))], (0 / 1 : ℚ)⟩, (401385925 / 32768 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (32081241129 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 1) + (((32081241129 / 34359738368 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparse [(43, (1 / 1 : ℚ)), (25, (2181021177 / 68719476736 : ℚ)), (28, (27347068217 / 68719476736 : ℚ))], (-59644534910140631409 / 4722366482869645213696 : ℚ)⟩, (35803243 / 4096 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((-59644534910140631409 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(43, (1 / 1 : ℚ)), (25, (2181021177 / 68719476736 : ℚ)), (28, (27347068217 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-59644534910140631409 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((2181021177 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((27347068217 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparse [(43, (1 / 1 : ℚ)), (25, (-4192257 / 8589934592 : ℚ)), (28, (24545923101 / 68719476736 : ℚ))], (102902817941628957 / 590295810358705651712 : ℚ)⟩, (229919963 / 65536 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((102902817941628957 / 590295810358705651712 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(43, (1 / 1 : ℚ)), (25, (-4192257 / 8589934592 : ℚ)), (28, (24545923101 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((102902817941628957 / 590295810358705651712 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((-4192257 / 8589934592 : ℚ) : ℝ) * (coord x 1 2) + (((24545923101 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r35 : Term ℚ 50 := ⟨⟨sparse [(45, (1 / 1 : ℚ)), (24, (-1778129535 / 2147483648 : ℚ)), (30, (32081241129 / 34359738368 : ℚ))], (57044602370931645015 / 73786976294838206464 : ℚ)⟩, (10439581 / 32768 : ℚ)⟩
private theorem r35_valid (x : Configuration) (_hx : Contains box x) :
    (r35.row.rhs : ℝ) ≤ dot (fun i => (r35.row.weights i : ℝ)) (values x) := by
  change ((57044602370931645015 / 73786976294838206464 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(45, (1 / 1 : ℚ)), (24, (-1778129535 / 2147483648 : ℚ)), (30, (32081241129 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((57044602370931645015 / 73786976294838206464 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-1778129535 / 2147483648 : ℚ) : ℝ) * (coord x 1 1) + (((32081241129 / 34359738368 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r36 : Term ℚ 50 := ⟨⟨sparse [(46, (1 / 1 : ℚ)), (25, (2404265775 / 4294967296 : ℚ)), (31, (27347068217 / 68719476736 : ℚ))], (-65749620160723373175 / 295147905179352825856 : ℚ)⟩, (10439581 / 32768 : ℚ)⟩
private theorem r36_valid (x : Configuration) (_hx : Contains box x) :
    (r36.row.rhs : ℝ) ≤ dot (fun i => (r36.row.weights i : ℝ)) (values x) := by
  change ((-65749620160723373175 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(46, (1 / 1 : ℚ)), (25, (2404265775 / 4294967296 : ℚ)), (31, (27347068217 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-65749620160723373175 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((2404265775 / 4294967296 : ℚ) : ℝ) * (coord x 1 2) + (((27347068217 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r37 : Term ℚ 50 := ⟨⟨sparse [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (1 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (905231973 / 65536 : ℚ)⟩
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

private def r38 : Term ℚ 50 := ⟨⟨sparse [(48, (1 / 1 : ℚ)), (27, (-1778129535 / 2147483648 : ℚ)), (30, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (905231973 / 65536 : ℚ)⟩
private theorem r38_valid (x : Configuration) (_hx : Contains box x) :
    (r38.row.rhs : ℝ) ≤ dot (fun i => (r38.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(48, (1 / 1 : ℚ)), (27, (-1778129535 / 2147483648 : ℚ)), (30, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-1778129535 / 2147483648 : ℚ) : ℝ) * (coord x 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r39 : Term ℚ 50 := ⟨⟨sparse [(49, (1 / 1 : ℚ)), (28, (2404265775 / 4294967296 : ℚ)), (31, (2181021177 / 68719476736 : ℚ))], (-5243754570411317175 / 295147905179352825856 : ℚ)⟩, (65015839 / 65536 : ℚ)⟩
private theorem r39_valid (x : Configuration) (_hx : Contains box x) :
    (r39.row.rhs : ℝ) ≤ dot (fun i => (r39.row.weights i : ℝ)) (values x) := by
  change ((-5243754570411317175 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(49, (1 / 1 : ℚ)), (28, (2404265775 / 4294967296 : ℚ)), (31, (2181021177 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-5243754570411317175 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((2404265775 / 4294967296 : ℚ) : ℝ) * (coord x 2 2) + (((2181021177 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r40 : Term ℚ 50 := ⟨⟨sparse [(49, (1 / 1 : ℚ)), (28, (17803897049 / 34359738368 : ℚ)), (31, (-4192257 / 8589934592 : ℚ))], (74638512030949593 / 295147905179352825856 : ℚ)⟩, (420108067 / 32768 : ℚ)⟩
private theorem r40_valid (x : Configuration) (_hx : Contains box x) :
    (r40.row.rhs : ℝ) ≤ dot (fun i => (r40.row.weights i : ℝ)) (values x) := by
  change ((74638512030949593 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(49, (1 / 1 : ℚ)), (28, (17803897049 / 34359738368 : ℚ)), (31, (-4192257 / 8589934592 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((74638512030949593 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((17803897049 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (((-4192257 / 8589934592 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r41 : Term ℚ 50 := ⟨⟨sparse [(23, (-64 / 2973 : ℚ)), (24, (2752 / 2973 : ℚ)), (25, (1123 / 2973 : ℚ))], (-1 / 1 : ℚ)⟩, (4669099 / 16384 : ℚ)⟩
private theorem r41_valid (x : Configuration) (_hx : Contains box x) :
    (r41.row.rhs : ℝ) ≤ dot (fun i => (r41.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(23, (-64 / 2973 : ℚ)), (24, (2752 / 2973 : ℚ)), (25, (1123 / 2973 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((-64 / 2973 : ℚ) : ℝ) * (coord x 1 0) + (((2752 / 2973 : ℚ) : ℝ) * (coord x 1 1) + (((1123 / 2973 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h := (support _hx 1).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

private def r42 : Term ℚ 50 := ⟨⟨sparse [(26, (4032 / 4033 : ℚ)), (27, (-64 / 4033 : ℚ)), (28, (63 / 4033 : ℚ))], (-1 / 1 : ℚ)⟩, (1817 / 32768 : ℚ)⟩
private theorem r42_valid (x : Configuration) (_hx : Contains box x) :
    (r42.row.rhs : ℝ) ≤ dot (fun i => (r42.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(26, (4032 / 4033 : ℚ)), (27, (-64 / 4033 : ℚ)), (28, (63 / 4033 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((4032 / 4033 : ℚ) : ℝ) * (coord x 2 0) + (((-64 / 4033 : ℚ) : ℝ) * (coord x 2 1) + (((63 / 4033 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h := (support _hx 2).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

private def r43 : Term ℚ 50 := ⟨⟨sparse [(29, (-64 / 2661 : ℚ)), (30, (-2240 / 2661 : ℚ)), (31, (1435 / 2661 : ℚ))], (-1 / 1 : ℚ)⟩, (23158543 / 65536 : ℚ)⟩
private theorem r43_valid (x : Configuration) (_hx : Contains box x) :
    (r43.row.rhs : ℝ) ≤ dot (fun i => (r43.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparse [(29, (-64 / 2661 : ℚ)), (30, (-2240 / 2661 : ℚ)), (31, (1435 / 2661 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparse]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((-64 / 2661 : ℚ) : ℝ) * (coord x 3 0) + (((-2240 / 2661 : ℚ) : ℝ) * (coord x 3 1) + (((1435 / 2661 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h := (support _hx 3).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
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

private theorem arithmetic : check lo hi objective terms (10518) = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g10Sharp box := by
  intro x hx _
  have h := check_sound lo hi objective (values x) terms (10518)
    (valueBounds x hx) (admissible x hx) arithmetic
  rw [PotentialId.tbpEnergy_eq, sharp_energy_eq]
  change ((10518 : ℚ) : ℝ) < dot (fun i => (sparse [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)] i : ℝ)) (values x) at h
  rw [dot_sparse] at h
  norm_num [values, add_assoc] at h ⊢
  exact h

private def address : List (Fin 7 × Bool) := [(0, true), (1, false), (5, false), (1, false), (5, false), (0, true), (2, false), (6, true), (4, false), (3, false), (0, true), (1, false), (5, false), (4, false), (6, false), (3, false), (3, false), (2, true), (3, false), (4, false), (2, false), (6, false), (0, true), (4, false), (1, false), (5, false), (3, false), (2, true), (0, true), (6, false), (4, false), (2, false), (1, false), (6, true), (5, false), (0, true)]
private theorem rect_ext {r s : Rect} (hx0 : r.xlo = s.xlo) (hx1 : r.xhi = s.xhi)
    (hy0 : r.ylo = s.ylo) (hy1 : r.yhi = s.yhi) : r = s := by
  cases r
  cases s
  simp_all
private def stage0 : Block := ![⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage1 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 0 true = stage1 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage2 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 1 false = stage2 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage3 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 5 false = stage3 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage4 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 1 false = stage4 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage5 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 5 false = stage5 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage6 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 0 true = stage6 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage7 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 2 false = stage7 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage8 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 6 true = stage8 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage9 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage9_eq : child stage8 4 false = stage9 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage10 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage10_eq : child stage9 3 false = stage10 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage11 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage11_eq : child stage10 0 true = stage11 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage12 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage12_eq : child stage11 1 false = stage12 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage13 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage13_eq : child stage12 5 false = stage13 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage14 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage14_eq : child stage13 4 false = stage14 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage15 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage15_eq : child stage14 6 false = stage15 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage16 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage16_eq : child stage15 3 false = stage16 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage17 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage17_eq : child stage16 3 false = stage17 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage18 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage18_eq : child stage17 2 true = stage18 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage19 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage19_eq : child stage18 3 false = stage19 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage20 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage20_eq : child stage19 4 false = stage20 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage21 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage21_eq : child stage20 2 false = stage21 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage22 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage22_eq : child stage21 6 false = stage22 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage23 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage23_eq : child stage22 0 true = stage23 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage24 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage24_eq : child stage23 4 false = stage24 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage25 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage25_eq : child stage24 1 false = stage25 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage26 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage26_eq : child stage25 5 false = stage26 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage27 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -66571993088/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage27_eq : child stage26 3 false = stage27 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage28 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -66571993088/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage28_eq : child stage27 2 true = stage28 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage29 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -66571993088/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage29_eq : child stage28 0 true = stage29 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage30 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -66571993088/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage30_eq : child stage29 6 false = stage30 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage31 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -66571993088/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage31_eq : child stage30 4 false = stage31 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage32 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -47244640256/68719476736, -45097156608/68719476736⟩, ⟨-68719476736/68719476736, -66571993088/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage32_eq : child stage31 2 false = stage32 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage33 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -47244640256/68719476736, -45097156608/68719476736⟩, ⟨-68719476736/68719476736, -66571993088/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage33_eq : child stage32 1 false = stage33 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage34 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -47244640256/68719476736, -45097156608/68719476736⟩, ⟨-68719476736/68719476736, -66571993088/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 36507222016/68719476736, 38654705664/68719476736⟩]
private theorem stage34_eq : child stage33 6 true = stage34 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage35 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -47244640256/68719476736, -45097156608/68719476736⟩, ⟨-68719476736/68719476736, -66571993088/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 36507222016/68719476736, 38654705664/68719476736⟩]
private theorem stage35_eq : child stage34 5 false = stage35 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel
private def stage36 : Block := ![⟨67645734912/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -47244640256/68719476736, -45097156608/68719476736⟩, ⟨-68719476736/68719476736, -66571993088/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 36507222016/68719476736, 38654705664/68719476736⟩]
private theorem stage36_eq : child stage35 0 true = stage36 := by
  funext i
  fin_cases i <;> apply rect_ext <;> decide +kernel

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq, stage20_eq, stage21_eq, stage22_eq, stage23_eq, stage24_eq, stage25_eq, stage26_eq, stage27_eq, stage28_eq, stage29_eq, stage30_eq, stage31_eq, stage32_eq, stage33_eq, stage34_eq, stage35_eq, stage36_eq] <;> rfl

theorem cert46 : StrictOnBlock .g10Sharp (boxAt [(0, true), (1, false), (5, false), (1, false), (5, false), (0, true), (2, false), (6, true), (4, false), (3, false), (0, true), (1, false), (5, false), (4, false), (6, false), (3, false), (3, false), (2, true), (3, false), (4, false), (2, false), (6, false), (0, true), (4, false), (1, false), (5, false), (3, false), (2, true), (0, true), (6, false), (4, false), (2, false), (1, false), (6, true), (5, false), (0, true)]) := by
  change StrictOnBlock .g10Sharp (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert46

end
end FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0133120.DualReplacement
