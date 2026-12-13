module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023131.Base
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
open FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023131 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023131.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨66035122176/68719476736, 66571993088/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, -50465865728/68719476736, -49392123904/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 1073741824/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, 46170898432/68719476736, 46707769344/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(67956734141 / 34359738368 : ℚ), (69079641 / 17179869184 : ℚ), (8505379637 / 4294967296 : ℚ), (131965469937 / 68719476736 : ℚ), (136591140185 / 68719476736 : ℚ), (30620831979 / 68719476736 : ℚ), (93631946409 / 68719476736 : ℚ), (69518337585 / 34359738368 : ℚ), (65422840715 / 34359738368 : ℚ), (85491883925 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (68664959967 / 68719476736 : ℚ), (0 / 1 : ℚ), (-342092721 / 8589934592 : ℚ), (-1415756161 / 68719476736 : ℚ), (-32784803493 / 34359738368 : ℚ), (-5475875883 / 17179869184 : ℚ), (-68684857353 / 68719476736 : ℚ), (0 / 1 : ℚ), (-3296636021 / 68719476736 : ℚ), (-1479329469 / 68719476736 : ℚ), (63611167163 / 68719476736 : ℚ), (-12986767387 / 34359738368 : ℚ), (-97241009964915901833 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (2801608623262575951 / 295147905179352825856 : ℚ), (-4717609629601958166609 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (296086269930150801 / 295147905179352825856 : ℚ), (-101607533556354235557 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (6890369431941757039 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-36886439147770453683 / 2361183241434822606848 : ℚ), (11160558899134431039 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-261855527157796369551 / 295147905179352825856 : ℚ), (259722863542854806721 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (27448649766228991071 / 2361183241434822606848 : ℚ)]
private def hi : Fin 50 → ℚ := ![(69591780133 / 34359738368 : ℚ), (136817035 / 17179869184 : ℚ), (139507736905 / 68719476736 : ℚ), (8317306945 / 4294967296 : ℚ), (8898160325 / 4294967296 : ℚ), (16745016657 / 34359738368 : ℚ), (24083419535 / 17179869184 : ℚ), (144980443385 / 68719476736 : ℚ), (133094767939 / 68719476736 : ℚ), (43445556399 / 34359738368 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (68684857353 / 68719476736 : ℚ), (0 / 1 : ℚ), (-272627647 / 8589934592 : ℚ), (0 / 1 : ℚ), (-254393685 / 268435456 : ℚ), (-10276318833 / 34359738368 : ℚ), (-34315788843 / 34359738368 : ℚ), (1125107831 / 68719476736 : ℚ), (-1086046383 / 34359738368 : ℚ), (0 / 1 : ℚ), (7987100707 / 8589934592 : ℚ), (-25273920337 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (1873257280673747643 / 147573952589676412928 : ℚ), (-2356292267140620248181 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (1127755186570503141 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (4442678592412890027 / 295147905179352825856 : ℚ), (97241009964915901833 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (18051969682422981543 / 1180591620717411303424 : ℚ), (2094369809885608509 / 4722366482869645213696 : ℚ), (-16182279221746565655 / 18446744073709551616 : ℚ), (71113926332604227721 / 590295810358705651712 : ℚ), (101607533556354235557 / 4722366482869645213696 : ℚ), (8986349552431336517 / 590295810358705651712 : ℚ), (42812645164332247127 / 2361183241434822606848 : ℚ)]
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

private theorem rules_values (x : Configuration) : Rules.values .sharp x = values x := by
  funext i
  fin_cases i <;> rfl

private def witnesses : Rules.Witness := [
  (.tangent 0 (8673424923/4294967296), (11755/65536)),
  (.tangent 0 (138979179517/68719476736), (53781/65536)),
  (.pair 0 true, (459232099/65536)),
  (.tangent 1 (721980613/137438953472), 1),
  (.pair 1 true, (11705/16384)),
  (.tangent 2 (2228702127767/1099511627776), 1),
  (.pair 2 true, (468551587/65536)),
  (.tangent 3 (265042381057/137438953472), (9969/32768)),
  (.tangent 3 (2121450489639/1099511627776), (22799/32768)),
  (.north 0 true, (318718215/65536)),
  (.tangent 4 (1110067396525/549755813888), (30109/65536)),
  (.tangent 4 (2225914218065/1099511627776), (35427/65536)),
  (.pair 3 true, (227682541/32768)),
  (.tangent 5 (510017721009/1099511627776), 1),
  (.pair 4 true, (2166093/32768)),
  (.tangent 6 (757160766465/549755813888), 1),
  (.north 1 true, (9822047/16384)),
  (.tangent 7 (2230530570935/1099511627776), 1),
  (.pair 5 true, (471607135/65536)),
  (.tangent 8 (1058010883985/549755813888), (3749/32768)),
  (.tangent 8 (2118270854479/1099511627776), (29019/32768)),
  (.north 2 true, (315179317/65536)),
  (.tangent 9 (43445556399/34359738368), 1),
  (.north 3 true, (6893175/16384)),
  (.product 0 0 1, (918464199/65536)),
  (.product 0 2 0, (918464199/65536)),
  (.product 1 0 1, (93641/65536)),
  (.product 1 2 1, (93641/65536)),
  (.product 2 0 1, (937103173/65536)),
  (.product 2 2 1, (937103173/65536)),
  (.product 3 0 1, (227682541/16384)),
  (.product 3 1 0, (227682541/16384)),
  (.product 3 2 0, (53824805/8192)),
  (.product 3 2 1, (120032931/16384)),
  (.product 4 1 1, (2166093/16384)),
  (.product 4 2 1, (2166093/16384)),
  (.product 5 0 1, (938032277/65536)),
  (.product 5 1 1, (471607135/32768)),
  (.product 5 2 1, (471607135/32768)),
  (.supportLower 2 (3721/4096), (2110785/16384)),
  (.supportLower 3 (1849/4096), (4693257/16384)),
  (.pairSquare 0 (135934061159/137438953472) (-65347195173/68719476736) (-23686952071/68719476736), (23639/32768)),
  (.pairSquare 3 (-4335380975/4294967296) (-129569282515/137438953472) (-47924869985/137438953472), (4225127/65536))]

private theorem arithmetic : Rules.check witnesses .sharp box lo hi objective 10518 = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g10Sharp box := by
  intro x hx _
  have h : ((10518 : ℚ) : ℝ) < dot (fun i => (objective i : ℝ)) (values x) :=
    by simpa only [rules_values x] using Rules.sound (m := .sharp) hx (by rw [rules_values]; exact valueBounds x hx) arithmetic
  rw [PotentialId.tbpEnergy_eq, sharp_energy_eq]
  change ((10518 : ℚ) : ℝ) < dot (fun i => (sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)] i : ℝ)) (values x) at h
  rw [dot_sparseFast] at h
  norm_num [values, add_assoc] at h ⊢
  exact h

private def address : List (Fin 7 × Bool) := [(0, true), (4, false), (3, false), (5, true), (0, true), (6, true), (4, false), (5, true), (1, true), (2, false), (3, false), (6, false), (4, false), (1, true), (3, false), (5, true), (2, true), (3, false), (0, true), (1, true), (2, false), (6, true), (5, true), (4, false), (1, true), (6, false), (0, true), (2, false), (4, false), (5, true), (0, false), (1, true), (2, false), (6, true), (0, true), (4, false), (5, true), (2, true), (6, true), (1, true), (3, true), (3, false), (6, false), (0, true)]
private def stage0 : Block := ![⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 :=
  blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 0 true = stage1 :=
  blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 4 false = stage2 :=
  blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 3 false = stage3 :=
  blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 5 true = stage4 :=
  blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 0 true = stage5 :=
  blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 6 true = stage6 :=
  blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 4 false = stage7 :=
  blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 5 true = stage8 :=
  blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage9_eq : child stage8 1 true = stage9 :=
  blockEq_sound (by decide +kernel)
private def stage10 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage10_eq : child stage9 2 false = stage10 :=
  blockEq_sound (by decide +kernel)
private def stage11 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage11_eq : child stage10 3 false = stage11 :=
  blockEq_sound (by decide +kernel)
private def stage12 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage12_eq : child stage11 6 false = stage12 :=
  blockEq_sound (by decide +kernel)
private def stage13 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage13_eq : child stage12 4 false = stage13 :=
  blockEq_sound (by decide +kernel)
private def stage14 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage14_eq : child stage13 1 true = stage14 :=
  blockEq_sound (by decide +kernel)
private def stage15 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage15_eq : child stage14 3 false = stage15 :=
  blockEq_sound (by decide +kernel)
private def stage16 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage16_eq : child stage15 5 true = stage16 :=
  blockEq_sound (by decide +kernel)
private def stage17 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage17_eq : child stage16 2 true = stage17 :=
  blockEq_sound (by decide +kernel)
private def stage18 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage18_eq : child stage17 3 false = stage18 :=
  blockEq_sound (by decide +kernel)
private def stage19 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage19_eq : child stage18 0 true = stage19 :=
  blockEq_sound (by decide +kernel)
private def stage20 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage20_eq : child stage19 1 true = stage20 :=
  blockEq_sound (by decide +kernel)
private def stage21 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage21_eq : child stage20 2 false = stage21 :=
  blockEq_sound (by decide +kernel)
private def stage22 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩]
private theorem stage22_eq : child stage21 6 true = stage22 :=
  blockEq_sound (by decide +kernel)
private def stage23 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩]
private theorem stage23_eq : child stage22 5 true = stage23 :=
  blockEq_sound (by decide +kernel)
private def stage24 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩]
private theorem stage24_eq : child stage23 4 false = stage24 :=
  blockEq_sound (by decide +kernel)
private def stage25 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩]
private theorem stage25_eq : child stage24 1 true = stage25 :=
  blockEq_sound (by decide +kernel)
private def stage26 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 42949672960/68719476736, 47244640256/68719476736⟩]
private theorem stage26_eq : child stage25 6 false = stage26 :=
  blockEq_sound (by decide +kernel)
private def stage27 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 42949672960/68719476736, 47244640256/68719476736⟩]
private theorem stage27_eq : child stage26 0 true = stage27 :=
  blockEq_sound (by decide +kernel)
private def stage28 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 42949672960/68719476736, 47244640256/68719476736⟩]
private theorem stage28_eq : child stage27 2 false = stage28 :=
  blockEq_sound (by decide +kernel)
private def stage29 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 42949672960/68719476736, 47244640256/68719476736⟩]
private theorem stage29_eq : child stage28 4 false = stage29 :=
  blockEq_sound (by decide +kernel)
private def stage30 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, 42949672960/68719476736, 47244640256/68719476736⟩]
private theorem stage30_eq : child stage29 5 true = stage30 :=
  blockEq_sound (by decide +kernel)
private def stage31 : Block := ![⟨64424509440/68719476736, 66571993088/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, 42949672960/68719476736, 47244640256/68719476736⟩]
private theorem stage31_eq : child stage30 0 false = stage31 :=
  blockEq_sound (by decide +kernel)
private def stage32 : Block := ![⟨64424509440/68719476736, 66571993088/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, 42949672960/68719476736, 47244640256/68719476736⟩]
private theorem stage32_eq : child stage31 1 true = stage32 :=
  blockEq_sound (by decide +kernel)
private def stage33 : Block := ![⟨64424509440/68719476736, 66571993088/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -51539607552/68719476736, -49392123904/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, 42949672960/68719476736, 47244640256/68719476736⟩]
private theorem stage33_eq : child stage32 2 false = stage33 :=
  blockEq_sound (by decide +kernel)
private def stage34 : Block := ![⟨64424509440/68719476736, 66571993088/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -51539607552/68719476736, -49392123904/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, 45097156608/68719476736, 47244640256/68719476736⟩]
private theorem stage34_eq : child stage33 6 true = stage34 :=
  blockEq_sound (by decide +kernel)
private def stage35 : Block := ![⟨65498251264/68719476736, 66571993088/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -51539607552/68719476736, -49392123904/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, 45097156608/68719476736, 47244640256/68719476736⟩]
private theorem stage35_eq : child stage34 0 true = stage35 :=
  blockEq_sound (by decide +kernel)
private def stage36 : Block := ![⟨65498251264/68719476736, 66571993088/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -51539607552/68719476736, -49392123904/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 1073741824/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, 45097156608/68719476736, 47244640256/68719476736⟩]
private theorem stage36_eq : child stage35 4 false = stage36 :=
  blockEq_sound (by decide +kernel)
private def stage37 : Block := ![⟨65498251264/68719476736, 66571993088/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -51539607552/68719476736, -49392123904/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 1073741824/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, 45097156608/68719476736, 47244640256/68719476736⟩]
private theorem stage37_eq : child stage36 5 true = stage37 :=
  blockEq_sound (by decide +kernel)
private def stage38 : Block := ![⟨65498251264/68719476736, 66571993088/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -50465865728/68719476736, -49392123904/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 1073741824/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, 45097156608/68719476736, 47244640256/68719476736⟩]
private theorem stage38_eq : child stage37 2 true = stage38 :=
  blockEq_sound (by decide +kernel)
private def stage39 : Block := ![⟨65498251264/68719476736, 66571993088/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -50465865728/68719476736, -49392123904/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 1073741824/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, 46170898432/68719476736, 47244640256/68719476736⟩]
private theorem stage39_eq : child stage38 6 true = stage39 :=
  blockEq_sound (by decide +kernel)
private def stage40 : Block := ![⟨65498251264/68719476736, 66571993088/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, -50465865728/68719476736, -49392123904/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 1073741824/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, 46170898432/68719476736, 47244640256/68719476736⟩]
private theorem stage40_eq : child stage39 1 true = stage40 :=
  blockEq_sound (by decide +kernel)
private def stage41 : Block := ![⟨65498251264/68719476736, 66571993088/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, -50465865728/68719476736, -49392123904/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 1073741824/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, 46170898432/68719476736, 47244640256/68719476736⟩]
private theorem stage41_eq : child stage40 3 true = stage41 :=
  blockEq_sound (by decide +kernel)
private def stage42 : Block := ![⟨65498251264/68719476736, 66571993088/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, -50465865728/68719476736, -49392123904/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 1073741824/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, 46170898432/68719476736, 47244640256/68719476736⟩]
private theorem stage42_eq : child stage41 3 false = stage42 :=
  blockEq_sound (by decide +kernel)
private def stage43 : Block := ![⟨65498251264/68719476736, 66571993088/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, -50465865728/68719476736, -49392123904/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 1073741824/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, 46170898432/68719476736, 46707769344/68719476736⟩]
private theorem stage43_eq : child stage42 6 false = stage43 :=
  blockEq_sound (by decide +kernel)
private def stage44 : Block := ![⟨66035122176/68719476736, 66571993088/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, -50465865728/68719476736, -49392123904/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 1073741824/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, 46170898432/68719476736, 46707769344/68719476736⟩]
private theorem stage44_eq : child stage43 0 true = stage44 :=
  blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq, stage20_eq, stage21_eq, stage22_eq, stage23_eq, stage24_eq, stage25_eq, stage26_eq, stage27_eq, stage28_eq, stage29_eq, stage30_eq, stage31_eq, stage32_eq, stage33_eq, stage34_eq, stage35_eq, stage36_eq, stage37_eq, stage38_eq, stage39_eq, stage40_eq, stage41_eq, stage42_eq, stage43_eq, stage44_eq] <;> rfl

theorem cert1175 : StrictOnBlock .g10Sharp (boxAt [(0, true), (4, false), (3, false), (5, true), (0, true), (6, true), (4, false), (5, true), (1, true), (2, false), (3, false), (6, false), (4, false), (1, true), (3, false), (5, true), (2, true), (3, false), (0, true), (1, true), (2, false), (6, true), (5, true), (4, false), (1, true), (6, false), (0, true), (2, false), (4, false), (5, true), (0, false), (1, true), (2, false), (6, true), (0, true), (4, false), (5, true), (2, true), (6, true), (1, true), (3, true), (3, false), (6, false), (0, true)]) := by
  change StrictOnBlock .g10Sharp (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert1175

end
end FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023131.DualReplacement
