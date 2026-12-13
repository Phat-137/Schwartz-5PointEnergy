module

public import FivePointEnergy.Tasks.G6.GeometryDual.RuleCertificate

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0133120.Base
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
open FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0133120 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0133120.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨66571993088/68719476736, 66840428544/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 536870912/68719476736, -48855252992/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -66303557632/68719476736, 0/68719476736, 536870912/68719476736⟩, ⟨0/68719476736, 536870912/68719476736, 46707769344/68719476736, 46976204800/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(138690239433 / 68719476736 : ℚ), (60699361 / 17179869184 : ℚ), (34705437715 / 17179869184 : ℚ), (133076911119 / 68719476736 : ℚ), (136383635311 / 68719476736 : ℚ), (16436121031 / 34359738368 : ℚ), (45468694785 / 34359738368 : ℚ), (137552622831 / 68719476736 : ℚ), (132522234973 / 68719476736 : ℚ), (86859720187 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (8585607169 / 8589934592 : ℚ), (0 / 1 : ℚ), (-2181021177 / 68719476736 : ℚ), (0 / 1 : ℚ), (-32452644031 / 34359738368 : ℚ), (-23250781951 / 68719476736 : ℚ), (-68684857353 / 68719476736 : ℚ), (0 / 1 : ℚ), (-1229179625 / 34359738368 : ℚ), (0 / 1 : ℚ), (63894138175 / 68719476736 : ℚ), (-25289616643 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (42993858262006028353 / 4722366482869645213696 : ℚ), (-36860734588223384685 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (2075000547477556623 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (5939069558541120663 / 590295810358705651712 : ℚ), (-49349266463984327253 / 4722366482869645213696 : ℚ), (-18045593452089785277 / 2361183241434822606848 : ℚ), (24589998734918189871 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (-2077968542344418876641 / 2361183241434822606848 : ℚ), (70381529830751472951 / 590295810358705651712 : ℚ), (-25221607875259501923 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (3396804074692114041 / 295147905179352825856 : ℚ)]
private def hi : Fin 50 → ℚ := ![(140351246261 / 68719476736 : ℚ), (19847111 / 4294967296 : ℚ), (140512505399 / 68719476736 : ℚ), (133629496605 / 68719476736 : ℚ), (69551246383 / 34359738368 : ℚ), (17160351053 / 34359738368 : ℚ), (92294608989 / 68719476736 : ℚ), (70142303039 / 34359738368 : ℚ), (133081375747 / 68719476736 : ℚ), (5471868281 / 4294967296 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (536664645 / 536870912 : ℚ), (0 / 1 : ℚ), (-1904728433 / 68719476736 : ℚ), (718488301 / 68719476736 : ℚ), (-64663947069 / 68719476736 : ℚ), (-22572172241 / 68719476736 : ℚ), (-4292082467 / 4294967296 : ℚ), (556059267 / 68719476736 : ℚ), (-1089394431 / 34359738368 : ℚ), (367207691 / 34359738368 : ℚ), (64030793311 / 68719476736 : ℚ), (-3118066311 / 8589934592 : ℚ), (385587268992818145 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (50710447816940376327 / 4722366482869645213696 : ℚ), (-36850133998614405923 / 36893488147419103232 : ℚ), (0 / 1 : ℚ), (2680866792461918625 / 2361183241434822606848 : ℚ), (197067385131784695 / 18446744073709551616 : ℚ), (0 / 1 : ℚ), (55157189456594648811 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (28579387439486948375 / 2361183241434822606848 : ℚ), (263834430020722991 / 2361183241434822606848 : ℚ), (-4131647168967572259075 / 4722366482869645213696 : ℚ), (588003362190773610493 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (35604915993943163037 / 4722366482869645213696 : ℚ), (31085481501636498875 / 2361183241434822606848 : ℚ)]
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
  (.tangent 0 (277795730573/137438953472), 1),
  (.pair 0 true, (458108663/65536)),
  (.tangent 1 (1176769689/274877906944), 1),
  (.pair 1 true, (38157/65536)),
  (.tangent 2 (1112264761419/549755813888), (181/65536)),
  (.tangent 2 (2226220277377/1099511627776), (65355/65536)),
  (.pair 2 true, (58053333/8192)),
  (.tangent 3 (133076911119/68719476736), 1),
  (.north 0 true, (325915297/65536)),
  (.tangent 4 (1110101084673/549755813888), (3271/16384)),
  (.tangent 4 (2222921026801/1099511627776), (13113/16384)),
  (.pair 3 true, (458132143/65536)),
  (.tangent 5 (133299543303/274877906944), 1),
  (.pair 4 true, (4558785/65536)),
  (.tangent 6 (1464498769053/1099511627776), 1),
  (.north 1 true, (8481619/16384)),
  (.tangent 7 (2225429814519/1099511627776), (739/1024)),
  (.tangent 7 (1114080898883/549755813888), (285/1024)),
  (.pair 5 true, (116097219/16384)),
  (.tangent 8 (8300112835/4294967296), (47705/65536)),
  (.tangent 8 (1062694013267/549755813888), (17831/65536)),
  (.north 2 true, (80797741/16384)),
  (.tangent 9 (5471868281/4294967296), 1),
  (.north 3 true, (28372983/65536)),
  (.product 0 0 0, (458108663/32768)),
  (.product 0 2 0, (458108663/32768)),
  (.product 1 0 0, (76313/65536)),
  (.product 1 2 0, (76313/65536)),
  (.product 2 0 0, (58053333/4096)),
  (.product 2 2 0, (58053333/4096)),
  (.product 3 0 0, (458132143/32768)),
  (.product 3 1 0, (458132143/32768)),
  (.product 3 2 0, (419006859/32768)),
  (.product 3 2 1, (9781321/8192)),
  (.product 4 1 1, (9117571/65536)),
  (.product 4 2 1, (9117571/65536)),
  (.product 5 0 0, (928777751/65536)),
  (.product 5 1 1, (928777751/65536)),
  (.product 5 2 1, (928777751/65536)),
  (.supportUpper 0, (76309/65536)),
  (.supportUpper 1, (9011235/65536)),
  (.supportUpper 2, (76319/65536)),
  (.supportLower 3 (7569/16384), (14161557/65536))]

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

private def address : List (Fin 7 × Bool) := [(0, true), (1, false), (5, false), (1, false), (5, false), (0, true), (2, false), (6, true), (4, false), (3, false), (0, true), (1, false), (5, false), (4, false), (6, false), (3, false), (3, false), (2, true), (3, false), (4, false), (2, false), (6, true), (1, false), (5, false), (4, false), (6, false), (0, true), (2, false), (4, false), (0, true), (3, true), (1, false), (6, true), (5, false), (2, true), (2, false), (6, true), (0, false), (3, false), (1, false), (4, false), (5, false), (0, false), (3, false), (4, false), (2, true), (1, false), (6, true), (5, false), (3, false), (0, false), (6, false)]
private def stage0 : Block := ![⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 :=
  blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 0 true = stage1 :=
  blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 1 false = stage2 :=
  blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 5 false = stage3 :=
  blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 1 false = stage4 :=
  blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 5 false = stage5 :=
  blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 0 true = stage6 :=
  blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 2 false = stage7 :=
  blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 6 true = stage8 :=
  blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage9_eq : child stage8 4 false = stage9 :=
  blockEq_sound (by decide +kernel)
private def stage10 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage10_eq : child stage9 3 false = stage10 :=
  blockEq_sound (by decide +kernel)
private def stage11 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage11_eq : child stage10 0 true = stage11 :=
  blockEq_sound (by decide +kernel)
private def stage12 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage12_eq : child stage11 1 false = stage12 :=
  blockEq_sound (by decide +kernel)
private def stage13 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage13_eq : child stage12 5 false = stage13 :=
  blockEq_sound (by decide +kernel)
private def stage14 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage14_eq : child stage13 4 false = stage14 :=
  blockEq_sound (by decide +kernel)
private def stage15 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage15_eq : child stage14 6 false = stage15 :=
  blockEq_sound (by decide +kernel)
private def stage16 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage16_eq : child stage15 3 false = stage16 :=
  blockEq_sound (by decide +kernel)
private def stage17 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage17_eq : child stage16 3 false = stage17 :=
  blockEq_sound (by decide +kernel)
private def stage18 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage18_eq : child stage17 2 true = stage18 :=
  blockEq_sound (by decide +kernel)
private def stage19 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage19_eq : child stage18 3 false = stage19 :=
  blockEq_sound (by decide +kernel)
private def stage20 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage20_eq : child stage19 4 false = stage20 :=
  blockEq_sound (by decide +kernel)
private def stage21 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage21_eq : child stage20 2 false = stage21 :=
  blockEq_sound (by decide +kernel)
private def stage22 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩]
private theorem stage22_eq : child stage21 6 true = stage22 :=
  blockEq_sound (by decide +kernel)
private def stage23 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩]
private theorem stage23_eq : child stage22 1 false = stage23 :=
  blockEq_sound (by decide +kernel)
private def stage24 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩]
private theorem stage24_eq : child stage23 5 false = stage24 :=
  blockEq_sound (by decide +kernel)
private def stage25 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩]
private theorem stage25_eq : child stage24 4 false = stage25 :=
  blockEq_sound (by decide +kernel)
private def stage26 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 42949672960/68719476736, 47244640256/68719476736⟩]
private theorem stage26_eq : child stage25 6 false = stage26 :=
  blockEq_sound (by decide +kernel)
private def stage27 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 42949672960/68719476736, 47244640256/68719476736⟩]
private theorem stage27_eq : child stage26 0 true = stage27 :=
  blockEq_sound (by decide +kernel)
private def stage28 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 42949672960/68719476736, 47244640256/68719476736⟩]
private theorem stage28_eq : child stage27 2 false = stage28 :=
  blockEq_sound (by decide +kernel)
private def stage29 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 42949672960/68719476736, 47244640256/68719476736⟩]
private theorem stage29_eq : child stage28 4 false = stage29 :=
  blockEq_sound (by decide +kernel)
private def stage30 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 42949672960/68719476736, 47244640256/68719476736⟩]
private theorem stage30_eq : child stage29 0 true = stage30 :=
  blockEq_sound (by decide +kernel)
private def stage31 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 42949672960/68719476736, 47244640256/68719476736⟩]
private theorem stage31_eq : child stage30 3 true = stage31 :=
  blockEq_sound (by decide +kernel)
private def stage32 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 42949672960/68719476736, 47244640256/68719476736⟩]
private theorem stage32_eq : child stage31 1 false = stage32 :=
  blockEq_sound (by decide +kernel)
private def stage33 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 45097156608/68719476736, 47244640256/68719476736⟩]
private theorem stage33_eq : child stage32 6 true = stage33 :=
  blockEq_sound (by decide +kernel)
private def stage34 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 45097156608/68719476736, 47244640256/68719476736⟩]
private theorem stage34_eq : child stage33 5 false = stage34 :=
  blockEq_sound (by decide +kernel)
private def stage35 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -49392123904/68719476736, -47244640256/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 45097156608/68719476736, 47244640256/68719476736⟩]
private theorem stage35_eq : child stage34 2 true = stage35 :=
  blockEq_sound (by decide +kernel)
private def stage36 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -49392123904/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 45097156608/68719476736, 47244640256/68719476736⟩]
private theorem stage36_eq : child stage35 2 false = stage36 :=
  blockEq_sound (by decide +kernel)
private def stage37 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -49392123904/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 46170898432/68719476736, 47244640256/68719476736⟩]
private theorem stage37_eq : child stage36 6 true = stage37 :=
  blockEq_sound (by decide +kernel)
private def stage38 : Block := ![⟨66571993088/68719476736, 67645734912/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -49392123904/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 46170898432/68719476736, 47244640256/68719476736⟩]
private theorem stage38_eq : child stage37 0 false = stage38 :=
  blockEq_sound (by decide +kernel)
private def stage39 : Block := ![⟨66571993088/68719476736, 67645734912/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, -49392123904/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 46170898432/68719476736, 47244640256/68719476736⟩]
private theorem stage39_eq : child stage38 3 false = stage39 :=
  blockEq_sound (by decide +kernel)
private def stage40 : Block := ![⟨66571993088/68719476736, 67645734912/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, -49392123904/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 46170898432/68719476736, 47244640256/68719476736⟩]
private theorem stage40_eq : child stage39 1 false = stage40 :=
  blockEq_sound (by decide +kernel)
private def stage41 : Block := ![⟨66571993088/68719476736, 67645734912/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, -49392123904/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 1073741824/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 46170898432/68719476736, 47244640256/68719476736⟩]
private theorem stage41_eq : child stage40 4 false = stage41 :=
  blockEq_sound (by decide +kernel)
private def stage42 : Block := ![⟨66571993088/68719476736, 67645734912/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, -49392123904/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 1073741824/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 46170898432/68719476736, 47244640256/68719476736⟩]
private theorem stage42_eq : child stage41 5 false = stage42 :=
  blockEq_sound (by decide +kernel)
private def stage43 : Block := ![⟨66571993088/68719476736, 67108864000/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, -49392123904/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 1073741824/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 46170898432/68719476736, 47244640256/68719476736⟩]
private theorem stage43_eq : child stage42 0 false = stage43 :=
  blockEq_sound (by decide +kernel)
private def stage44 : Block := ![⟨66571993088/68719476736, 67108864000/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, -49392123904/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -66035122176/68719476736, 0/68719476736, 1073741824/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 46170898432/68719476736, 47244640256/68719476736⟩]
private theorem stage44_eq : child stage43 3 false = stage44 :=
  blockEq_sound (by decide +kernel)
private def stage45 : Block := ![⟨66571993088/68719476736, 67108864000/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, -49392123904/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -66035122176/68719476736, 0/68719476736, 536870912/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 46170898432/68719476736, 47244640256/68719476736⟩]
private theorem stage45_eq : child stage44 4 false = stage45 :=
  blockEq_sound (by decide +kernel)
private def stage46 : Block := ![⟨66571993088/68719476736, 67108864000/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, -48855252992/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -66035122176/68719476736, 0/68719476736, 536870912/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 46170898432/68719476736, 47244640256/68719476736⟩]
private theorem stage46_eq : child stage45 2 true = stage46 :=
  blockEq_sound (by decide +kernel)
private def stage47 : Block := ![⟨66571993088/68719476736, 67108864000/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 536870912/68719476736, -48855252992/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -66035122176/68719476736, 0/68719476736, 536870912/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 46170898432/68719476736, 47244640256/68719476736⟩]
private theorem stage47_eq : child stage46 1 false = stage47 :=
  blockEq_sound (by decide +kernel)
private def stage48 : Block := ![⟨66571993088/68719476736, 67108864000/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 536870912/68719476736, -48855252992/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -66035122176/68719476736, 0/68719476736, 536870912/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 46707769344/68719476736, 47244640256/68719476736⟩]
private theorem stage48_eq : child stage47 6 true = stage48 :=
  blockEq_sound (by decide +kernel)
private def stage49 : Block := ![⟨66571993088/68719476736, 67108864000/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 536870912/68719476736, -48855252992/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -66035122176/68719476736, 0/68719476736, 536870912/68719476736⟩, ⟨0/68719476736, 536870912/68719476736, 46707769344/68719476736, 47244640256/68719476736⟩]
private theorem stage49_eq : child stage48 5 false = stage49 :=
  blockEq_sound (by decide +kernel)
private def stage50 : Block := ![⟨66571993088/68719476736, 67108864000/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 536870912/68719476736, -48855252992/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -66303557632/68719476736, 0/68719476736, 536870912/68719476736⟩, ⟨0/68719476736, 536870912/68719476736, 46707769344/68719476736, 47244640256/68719476736⟩]
private theorem stage50_eq : child stage49 3 false = stage50 :=
  blockEq_sound (by decide +kernel)
private def stage51 : Block := ![⟨66571993088/68719476736, 66840428544/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 536870912/68719476736, -48855252992/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -66303557632/68719476736, 0/68719476736, 536870912/68719476736⟩, ⟨0/68719476736, 536870912/68719476736, 46707769344/68719476736, 47244640256/68719476736⟩]
private theorem stage51_eq : child stage50 0 false = stage51 :=
  blockEq_sound (by decide +kernel)
private def stage52 : Block := ![⟨66571993088/68719476736, 66840428544/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 536870912/68719476736, -48855252992/68719476736, -48318382080/68719476736⟩, ⟨-66571993088/68719476736, -66303557632/68719476736, 0/68719476736, 536870912/68719476736⟩, ⟨0/68719476736, 536870912/68719476736, 46707769344/68719476736, 46976204800/68719476736⟩]
private theorem stage52_eq : child stage51 6 false = stage52 :=
  blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq, stage20_eq, stage21_eq, stage22_eq, stage23_eq, stage24_eq, stage25_eq, stage26_eq, stage27_eq, stage28_eq, stage29_eq, stage30_eq, stage31_eq, stage32_eq, stage33_eq, stage34_eq, stage35_eq, stage36_eq, stage37_eq, stage38_eq, stage39_eq, stage40_eq, stage41_eq, stage42_eq, stage43_eq, stage44_eq, stage45_eq, stage46_eq, stage47_eq, stage48_eq, stage49_eq, stage50_eq, stage51_eq, stage52_eq] <;> rfl

theorem cert94 : StrictOnBlock .g10Sharp (boxAt [(0, true), (1, false), (5, false), (1, false), (5, false), (0, true), (2, false), (6, true), (4, false), (3, false), (0, true), (1, false), (5, false), (4, false), (6, false), (3, false), (3, false), (2, true), (3, false), (4, false), (2, false), (6, true), (1, false), (5, false), (4, false), (6, false), (0, true), (2, false), (4, false), (0, true), (3, true), (1, false), (6, true), (5, false), (2, true), (2, false), (6, true), (0, false), (3, false), (1, false), (4, false), (5, false), (0, false), (3, false), (4, false), (2, true), (1, false), (6, true), (5, false), (3, false), (0, false), (6, false)]) := by
  change StrictOnBlock .g10Sharp (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert94

end
end FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0133120.DualReplacement
