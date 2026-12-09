module

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023120.Base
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
open FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023120 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023120.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -51539607552/68719476736, -49392123904/68719476736⟩, ⟨-68719476736/68719476736, -66571993088/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(65889330975 / 34359738368 : ℚ), (0 / 1 : ℚ), (2 / 1 : ℚ), (133076911119 / 68719476736 : ℚ), (133165685903 / 68719476736 : ℚ), (44282549487 / 68719476736 : ℚ), (93631946409 / 68719476736 : ℚ), (16316515581 / 8589934592 : ℚ), (133076911119 / 68719476736 : ℚ), (13743895347 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (8585607169 / 8589934592 : ℚ), (0 / 1 : ℚ), (-2181021177 / 68719476736 : ℚ), (-2830145761 / 68719476736 : ℚ), (-65970697667 / 68719476736 : ℚ), (-5475875883 / 17179869184 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-2181021177 / 68719476736 : ℚ), (0 / 1 : ℚ), (13733166311 / 17179869184 : ℚ), (-20615843021 / 34359738368 : ℚ), (-2830145761 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1 / 1 : ℚ), (0 / 1 : ℚ), (-9143401296426489 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-146093754699035035977 / 4722366482869645213696 : ℚ), (-22956279001637931 / 147573952589676412928 : ℚ), (-4858357802876850429 / 2361183241434822606848 : ℚ), (-968575582495049581003 / 1180591620717411303424 : ℚ), (170797344342973086929 / 1180591620717411303424 : ℚ), (-1716645789 / 34359738368 : ℚ), (0 / 1 : ℚ), (-86426912215688397 / 295147905179352825856 : ℚ)]
private def hi : Fin 50 → ℚ := ![(8676831363 / 4294967296 : ℚ), (173009753 / 34359738368 : ℚ), (146922762041 / 68719476736 : ℚ), (2 / 1 : ℚ), (72244796665 / 34359738368 : ℚ), (14913774229 / 17179869184 : ℚ), (99065928987 / 68719476736 : ℚ), (143841242269 / 68719476736 : ℚ), (8594126849 / 4294967296 : ℚ), (16555841319 / 17179869184 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-2034167265 / 2147483648 : ℚ), (-9593256121 / 34359738368 : ℚ), (-68650272831 / 68719476736 : ℚ), (2214524931 / 68719476736 : ℚ), (4192257 / 8589934592 : ℚ), (1716645789 / 34359738368 : ℚ), (14681906009 / 17179869184 : ℚ), (-17803897049 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (11943001263446574291 / 1180591620717411303424 : ℚ), (-589404274571639525439 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (4756853374522465329 / 4722366482869645213696 : ℚ), (1716645789 / 34359738368 : ℚ), (0 / 1 : ℚ), (44963590210508655717 / 2361183241434822606848 : ℚ), (2830145761 / 68719476736 : ℚ), (0 / 1 : ℚ), (11943001263446574291 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-27935557354637009415 / 36893488147419103232 : ℚ), (112889797606407762543 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (32513446891529210379 / 1180591620717411303424 : ℚ), (44963590210508655717 / 2361183241434822606848 : ℚ)]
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

private def r0 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-14081601578954781180011436075962129379068532718512672494481353097680115762318852984453184707079945231835705487 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-26652896578845771077789759507503806709913899604752298680701209323485768147634440265144148862951146196664975915594950856881 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (53781 / 65536 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-26652896578845771077789759507503806709913899604752298680701209323485768147634440265144148862951146196664975915594950856881 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-14081601578954781180011436075962129379068532718512672494481353097680115762318852984453184707079945231835705487 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-26652896578845771077789759507503806709913899604752298680701209323485768147634440265144148862951146196664975915594950856881 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 1)) + (((-14081601578954781180011436075962129379068532718512672494481353097680115762318852984453184707079945231835705487 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := sharp_tangent x 0 1 (t := (1093007814819 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-55088592231610871028341864605881442330717613893596740992186961867225779799428882992009961870717529283651 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ))], (-26168951404586324691139400920223916287119035704134277228603363871317350749948738356874652823984203961614640780502201 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ)⟩, (11755 / 65536 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((-26168951404586324691139400920223916287119035704134277228603363871317350749948738356874652823984203961614640780502201 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-55088592231610871028341864605881442330717613893596740992186961867225779799428882992009961870717529283651 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-26168951404586324691139400920223916287119035704134277228603363871317350749948738356874652823984203961614640780502201 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 1)) + (((-55088592231610871028341864605881442330717613893596740992186961867225779799428882992009961870717529283651 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := sharp_tangent x 0 1 (t := (274133283687 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (404208697 / 65536 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparseFast [(11, (1 / 1 : ℚ)), (1, (-1497815138678365208673501901210352623782621586253639875271080137557978757238567723878660162461997949 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ))], (-259136627330634926601891658938657162947463966838589634018609471531921061709901987121594434475215881853524025 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((-259136627330634926601891658938657162947463966838589634018609471531921061709901987121594434475215881853524025 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(11, (1 / 1 : ℚ)), (1, (-1497815138678365208673501901210352623782621586253639875271080137557978757238567723878660162461997949 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-259136627330634926601891658938657162947463966838589634018609471531921061709901987121594434475215881853524025 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 2)) + (((-1497815138678365208673501901210352623782621586253639875271080137557978757238567723878660162461997949 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ) : ℝ) * (chordBase x 0 2) + (0))
  have h := sharp_tangent x 0 2 (t := (173009753 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparseFast [(1, (1 / 1 : ℚ)), (35, (-2 / 1 : ℚ)), (36, (-2 / 1 : ℚ)), (37, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (2805 / 16384 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(1, (1 / 1 : ℚ)), (35, (-2 / 1 : ℚ)), (36, (-2 / 1 : ℚ)), (37, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (0))))
  have h := pair_eq x 0 2
  norm_num at *
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-8358924474506372878342659292656072809494423340545944157260062172042743119919248776502629378892465089167813051127 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-32365430334208527737734946859769406210750867798982515941901558266922613846294842540529920534336785284751339349424330566919265 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((-32365430334208527737734946859769406210750867798982515941901558266922613846294842540529920534336785284751339349424330566919265 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-8358924474506372878342659292656072809494423340545944157260062172042743119919248776502629378892465089167813051127 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-32365430334208527737734946859769406210750867798982515941901558266922613846294842540529920534336785284751339349424330566919265 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 3)) + (((-8358924474506372878342659292656072809494423340545944157260062172042743119919248776502629378892465089167813051127 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := sharp_tangent x 0 3 (t := (2227474681259 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (58313875 / 8192 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-6771110201220408694739702695408695862207988412911240621510073006228021020242386262161530578087235761966395456333 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-25382298815171707026557283403425472350032014751282746212018404003461911018895643515272639999464356350390018247939443142222809 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((-25382298815171707026557283403425472350032014751282746212018404003461911018895643515272639999464356350390018247939443142222809 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-6771110201220408694739702695408695862207988412911240621510073006228021020242386262161530578087235761966395456333 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-25382298815171707026557283403425472350032014751282746212018404003461911018895643515272639999464356350390018247939443142222809 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 4)) + (((-6771110201220408694739702695408695862207988412911240621510073006228021020242386262161530578087235761966395456333 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := sharp_tangent x 0 4 (t := (2168488959081 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (377895195 / 65536 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-7242217823468703610840850794084174119653505042120323325576683429839781491304487327249237150982181920322152191579 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-27434425973048118023184800161805825504616397912531145900090389560543615265812818914046751328110259908703831884670977392576329 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((-27434425973048118023184800161805825504616397912531145900090389560543615265812818914046751328110259908703831884670977392576329 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-7242217823468703610840850794084174119653505042120323325576683429839781491304487327249237150982181920322152191579 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-27434425973048118023184800161805825504616397912531145900090389560543615265812818914046751328110259908703831884670977392576329 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 2)) + (((-7242217823468703610840850794084174119653505042120323325576683429839781491304487327249237150982181920322152191579 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := sharp_tangent x 1 2 (t := (2187270511583 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (404187679 / 65536 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-159997641708753288797282069928561256993480520663059483399148478863397839457002184530892930259029340917085948323 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-157815274322177282016346376052689333770171101038567846400734595700957157993250318096083952583538609006309158198895303760889 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((-157815274322177282016346376052689333770171101038567846400734595700957157993250318096083952583538609006309158198895303760889 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-159997641708753288797282069928561256993480520663059483399148478863397839457002184530892930259029340917085948323 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-157815274322177282016346376052689333770171101038567846400734595700957157993250318096083952583538609006309158198895303760889 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 3)) + (((-159997641708753288797282069928561256993480520663059483399148478863397839457002184530892930259029340917085948323 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := sharp_tangent x 1 3 (t := (877618813511 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (8929457 / 65536 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-9760085286190861428828424823060563351178587309964574517558297131877509994233921371879960160916893837 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ))], (-1336070458992579944328934578411147041132104514412670417398981044475508019952736409941844083547859588275875734105 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ)⟩, (14817 / 16384 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((-1336070458992579944328934578411147041132104514412670417398981044475508019952736409941844083547859588275875734105 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-9760085286190861428828424823060563351178587309964574517558297131877509994233921371879960160916893837 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1336070458992579944328934578411147041132104514412670417398981044475508019952736409941844083547859588275875734105 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 4)) + (((-9760085286190861428828424823060563351178587309964574517558297131877509994233921371879960160916893837 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := sharp_tangent x 1 4 (t := (93631946409 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-1331308056409192028713529372033552421062969591348274344530259332365552292392616383495901830073339794218416773 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-1466609971480507150567643810860292958326989713581138117019556440874084887980873856449574062576059459006676347366773306633 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (1567 / 16384 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((-1466609971480507150567643810860292958326989713581138117019556440874084887980873856449574062576059459006676347366773306633 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-1331308056409192028713529372033552421062969591348274344530259332365552292392616383495901830073339794218416773 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1466609971480507150567643810860292958326989713581138117019556440874084887980873856449574062576059459006676347366773306633 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 4)) + (((-1331308056409192028713529372033552421062969591348274344530259332365552292392616383495901830073339794218416773 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := sharp_tangent x 1 4 (t := (751772562561 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (37490461 / 65536 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-15988629809162747448914856845814463066342938966713860032707587221883328160538343918244424543465541630248125997 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-30856314606007042445840096715994243015222279918499998845698144716888961489560083488460994605130000141235370194405435351961 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (38563 / 65536 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((-30856314606007042445840096715994243015222279918499998845698144716888961489560083488460994605130000141235370194405435351961 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-15988629809162747448914856845814463066342938966713860032707587221883328160538343918244424543465541630248125997 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-30856314606007042445840096715994243015222279918499998845698144716888961489560083488460994605130000141235370194405435351961 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 3)) + (((-15988629809162747448914856845814463066342938966713860032707587221883328160538343918244424543465541630248125997 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sharp_tangent x 2 3 (t := (1110802585289 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-8582891357393934322231764212328539319062939354244422972028738114236895845274720896762482814019717291733832778147 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-33364864696969894594240726434424263435540128630133910376326251828437301565351770753741735715190195900608975661713762088594425 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (26973 / 65536 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((-33364864696969894594240726434424263435540128630133910376326251828437301565351770753741735715190195900608975661713762088594425 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-8582891357393934322231764212328539319062939354244422972028738114236895845274720896762482814019717291733832778147 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-33364864696969894594240726434424263435540128630133910376326251828437301565351770753741735715190195900608975661713762088594425 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 3)) + (((-8582891357393934322231764212328539319062939354244422972028738114236895845274720896762482814019717291733832778147 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sharp_tangent x 2 3 (t := (2234914288199 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (463066987 / 65536 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-6785781698133288487237192924274160284284892790662365723969819913565921210503315521229842487145148666669657103517 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-25445937633359312393154908254847608913594542813221823920377885323466323051057233052057765800042625825946849018958426410660985 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((-25445937633359312393154908254847608913594542813221823920377885323466323051057233052057765800042625825946849018958426410660985 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-6785781698133288487237192924274160284284892790662365723969819913565921210503315521229842487145148666669657103517 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-25445937633359312393154908254847608913594542813221823920377885323466323051057233052057765800042625825946849018958426410660985 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 4)) + (((-6785781698133288487237192924274160284284892790662365723969819913565921210503315521229842487145148666669657103517 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := sharp_tangent x 2 4 (t := (2169092644089 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (189357005 / 32768 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-5191191354493639665776379978461409709071361673653904387761141949565113113339868818565974981355889 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ))], (-176913607074083150210089970519864299430756408630828014940491908476776129523213613368252894183411462821622961 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ)⟩, (2407 / 65536 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((-176913607074083150210089970519864299430756408630828014940491908476776129523213613368252894183411462821622961 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-5191191354493639665776379978461409709071361673653904387761141949565113113339868818565974981355889 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-176913607074083150210089970519864299430756408630828014940491908476776129523213613368252894183411462821622961 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 3 4)) + (((-5191191354493639665776379978461409709071361673653904387761141949565113113339868818565974981355889 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := sharp_tangent x 3 4 (t := (29596750173 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-2716233883710158097402741510657201777389427244262940419227797943752513481761426020618940903121222227 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ))], (-188107887195235495569770613133774340661799752972222633695457302021956732430400376102061492289336341577805404825 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ)⟩, (63129 / 65536 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((-188107887195235495569770613133774340661799752972222633695457302021956732430400376102061492289336341577805404825 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-2716233883710158097402741510657201777389427244262940419227797943752513481761426020618940903121222227 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-188107887195235495569770613133774340661799752972222633695457302021956732430400376102061492289336341577805404825 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 3 4)) + (((-2716233883710158097402741510657201777389427244262940419227797943752513481761426020618940903121222227 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := sharp_tangent x 3 4 (t := (59896486839 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (1301145 / 8192 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-1 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (808417393 / 65536 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-1 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-1 / 1 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (5475875883 / 17179869184 : ℚ)), (25, (2181021177 / 68719476736 : ℚ))], (-11943001263446574291 / 1180591620717411303424 : ℚ)⟩, (808417393 / 65536 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((-11943001263446574291 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (5475875883 / 17179869184 : ℚ)), (25, (2181021177 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-11943001263446574291 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((5475875883 / 17179869184 : ℚ) : ℝ) * (coord x 0 2) + (((2181021177 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparseFast [(35, (1 / 1 : ℚ)), (20, (68650272831 / 68719476736 : ℚ)), (26, (-1 / 1 : ℚ))], (68650272831 / 68719476736 : ℚ)⟩, (22439 / 65536 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((68650272831 / 68719476736 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(35, (1 / 1 : ℚ)), (20, (68650272831 / 68719476736 : ℚ)), (26, (-1 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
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

private def r27 : Term ℚ 50 := ⟨⟨sparseFast [(37, (1 / 1 : ℚ)), (22, (-4192257 / 8589934592 : ℚ)), (28, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (22439 / 65536 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(37, (1 / 1 : ℚ)), (22, (-4192257 / 8589934592 : ℚ)), (28, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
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

private def r28 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-8585607169 / 8589934592 : ℚ))], (0 / 1 : ℚ)⟩, (58313875 / 4096 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-8585607169 / 8589934592 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-8585607169 / 8589934592 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (20615843021 / 34359738368 : ℚ)), (31, (2181021177 / 68719476736 : ℚ))], (-44963590210508655717 / 2361183241434822606848 : ℚ)⟩, (89528481 / 32768 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((-44963590210508655717 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (20615843021 / 34359738368 : ℚ)), (31, (2181021177 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-44963590210508655717 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((20615843021 / 34359738368 : ℚ) : ℝ) * (coord x 0 2) + (((2181021177 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (17803897049 / 34359738368 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (753965037 / 65536 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (17803897049 / 34359738368 : ℚ)), (31, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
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

private def r31 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (68650272831 / 68719476736 : ℚ)), (26, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (808375357 / 65536 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (68650272831 / 68719476736 : ℚ)), (26, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((68650272831 / 68719476736 : ℚ) : ℝ) * (coord x 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (-2214524931 / 68719476736 : ℚ)), (27, (2034167265 / 2147483648 : ℚ))], (4504714122166583715 / 147573952589676412928 : ℚ)⟩, (808375357 / 65536 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((4504714122166583715 / 147573952589676412928 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (-2214524931 / 68719476736 : ℚ)), (27, (2034167265 / 2147483648 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((4504714122166583715 / 147573952589676412928 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2214524931 / 68719476736 : ℚ) : ℝ) * (coord x 1 1) + (((2034167265 / 2147483648 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (2181021177 / 68719476736 : ℚ)), (28, (5475875883 / 17179869184 : ℚ))], (-11943001263446574291 / 1180591620717411303424 : ℚ)⟩, (808375357 / 65536 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((-11943001263446574291 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (2181021177 / 68719476736 : ℚ)), (28, (5475875883 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-11943001263446574291 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((2181021177 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((5475875883 / 17179869184 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparseFast [(44, (1 / 1 : ℚ)), (23, (0 / 1 : ℚ)), (29, (2830145761 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (17858915 / 65536 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(44, (1 / 1 : ℚ)), (23, (0 / 1 : ℚ)), (29, (2830145761 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 0) + (((2830145761 / 68719476736 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r35 : Term ℚ 50 := ⟨⟨sparseFast [(45, (1 / 1 : ℚ)), (24, (-14681906009 / 17179869184 : ℚ)), (30, (2034167265 / 2147483648 : ℚ))], (29865452591314595385 / 36893488147419103232 : ℚ)⟩, (17858915 / 65536 : ℚ)⟩
private theorem r35_valid (x : Configuration) (_hx : Contains box x) :
    (r35.row.rhs : ℝ) ≤ dot (fun i => (r35.row.weights i : ℝ)) (values x) := by
  change ((29865452591314595385 / 36893488147419103232 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(45, (1 / 1 : ℚ)), (24, (-14681906009 / 17179869184 : ℚ)), (30, (2034167265 / 2147483648 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((29865452591314595385 / 36893488147419103232 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-14681906009 / 17179869184 : ℚ) : ℝ) * (coord x 1 1) + (((2034167265 / 2147483648 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r36 : Term ℚ 50 := ⟨⟨sparseFast [(46, (1 / 1 : ℚ)), (25, (20615843021 / 34359738368 : ℚ)), (31, (5475875883 / 17179869184 : ℚ))], (-112889797606407762543 / 590295810358705651712 : ℚ)⟩, (17858915 / 65536 : ℚ)⟩
private theorem r36_valid (x : Configuration) (_hx : Contains box x) :
    (r36.row.rhs : ℝ) ≤ dot (fun i => (r36.row.weights i : ℝ)) (values x) := by
  change ((-112889797606407762543 / 590295810358705651712 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(46, (1 / 1 : ℚ)), (25, (20615843021 / 34359738368 : ℚ)), (31, (5475875883 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-112889797606407762543 / 590295810358705651712 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((20615843021 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((5475875883 / 17179869184 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r37 : Term ℚ 50 := ⟨⟨sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (1 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (463066987 / 32768 : ℚ)⟩
private theorem r37_valid (x : Configuration) (_hx : Contains box x) :
    (r37.row.rhs : ℝ) ≤ dot (fun i => (r37.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (1 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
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

private def r38 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-13733166311 / 17179869184 : ℚ)), (30, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (553747759 / 65536 : ℚ)⟩
private theorem r38_valid (x : Configuration) (_hx : Contains box x) :
    (r38.row.rhs : ℝ) ≤ dot (fun i => (r38.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-13733166311 / 17179869184 : ℚ)), (30, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-13733166311 / 17179869184 : ℚ) : ℝ) * (coord x 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r39 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-14681906009 / 17179869184 : ℚ)), (30, (-2214524931 / 68719476736 : ℚ))], (-32513446891529210379 / 1180591620717411303424 : ℚ)⟩, (372386215 / 65536 : ℚ)⟩
private theorem r39_valid (x : Configuration) (_hx : Contains box x) :
    (r39.row.rhs : ℝ) ≤ dot (fun i => (r39.row.weights i : ℝ)) (values x) := by
  change ((-32513446891529210379 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-14681906009 / 17179869184 : ℚ)), (30, (-2214524931 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-32513446891529210379 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-14681906009 / 17179869184 : ℚ) : ℝ) * (coord x 2 1) + (((-2214524931 / 68719476736 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r40 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (20615843021 / 34359738368 : ℚ)), (31, (2181021177 / 68719476736 : ℚ))], (-44963590210508655717 / 2361183241434822606848 : ℚ)⟩, (101531497 / 32768 : ℚ)⟩
private theorem r40_valid (x : Configuration) (_hx : Contains box x) :
    (r40.row.rhs : ℝ) ≤ dot (fun i => (r40.row.weights i : ℝ)) (values x) := by
  change ((-44963590210508655717 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (20615843021 / 34359738368 : ℚ)), (31, (2181021177 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-44963590210508655717 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((20615843021 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (((2181021177 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r41 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (17803897049 / 34359738368 : ℚ)), (31, (-4192257 / 8589934592 : ℚ))], (74638512030949593 / 295147905179352825856 : ℚ)⟩, (723070979 / 65536 : ℚ)⟩
private theorem r41_valid (x : Configuration) (_hx : Contains box x) :
    (r41.row.rhs : ℝ) ≤ dot (fun i => (r41.row.weights i : ℝ)) (values x) := by
  change ((74638512030949593 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (17803897049 / 34359738368 : ℚ)), (31, (-4192257 / 8589934592 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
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

private def r42 : Term ℚ 50 := ⟨⟨sparseFast [(23, (64 / 3153 : ℚ)), (24, (3008 / 3153 : ℚ)), (25, (943 / 3153 : ℚ))], (-1 / 1 : ℚ)⟩, (21640581 / 32768 : ℚ)⟩
private theorem r42_valid (x : Configuration) (_hx : Contains box x) :
    (r42.row.rhs : ℝ) ≤ dot (fun i => (r42.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(23, (64 / 3153 : ℚ)), (24, (3008 / 3153 : ℚ)), (25, (943 / 3153 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((64 / 3153 : ℚ) : ℝ) * (coord x 1 0) + (((3008 / 3153 : ℚ) : ℝ) * (coord x 1 1) + (((943 / 3153 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h := (support _hx 1).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

private def r43 : Term ℚ 50 := ⟨⟨sparseFast [(26, (-4032 / 4033 : ℚ)), (27, (64 / 4033 : ℚ)), (28, (-63 / 4033 : ℚ))], (8003457 / 8005505 : ℚ)⟩, (1415363 / 16384 : ℚ)⟩
private theorem r43_valid (x : Configuration) (_hx : Contains box x) :
    (r43.row.rhs : ℝ) ≤ dot (fun i => (r43.row.weights i : ℝ)) (values x) := by
  change ((8003457 / 8005505 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(26, (-4032 / 4033 : ℚ)), (27, (64 / 4033 : ℚ)), (28, (-63 / 4033 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((8003457 / 8005505 : ℚ) : ℝ) ≤ ((-4032 / 4033 : ℚ) : ℝ) * (coord x 2 0) + (((64 / 4033 : ℚ) : ℝ) * (coord x 2 1) + (((-63 / 4033 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have hq : ((961 / 1024 : ℚ) : ℝ) ≤ ((normBounds (box 2)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 2 (q := ((961 / 1024 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r44 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (20, (-134574188327 / 68719476736 : ℚ)), (23, (-134574188327 / 68719476736 : ℚ)), (21, (131064050147 / 68719476736 : ℚ)), (24, (131064050147 / 68719476736 : ℚ)), (22, (43271036951 / 68719476736 : ℚ)), (25, (43271036951 / 68719476736 : ℚ))], (-37160380043621001156939 / 18889465931478580854784 : ℚ)⟩, (11447 / 65536 : ℚ)⟩
private theorem r44_valid (x : Configuration) (_hx : Contains box x) :
    (r44.row.rhs : ℝ) ≤ dot (fun i => (r44.row.weights i : ℝ)) (values x) := by
  change ((-37160380043621001156939 / 18889465931478580854784 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (20, (-134574188327 / 68719476736 : ℚ)), (23, (-134574188327 / 68719476736 : ℚ)), (21, (131064050147 / 68719476736 : ℚ)), (24, (131064050147 / 68719476736 : ℚ)), (22, (43271036951 / 68719476736 : ℚ)), (25, (43271036951 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-37160380043621001156939 / 18889465931478580854784 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-134574188327 / 68719476736 : ℚ) : ℝ) * (coord x 0 0) + (((-134574188327 / 68719476736 : ℚ) : ℝ) * (coord x 1 0) + (((131064050147 / 68719476736 : ℚ) : ℝ) * (coord x 0 1) + (((131064050147 / 68719476736 : ℚ) : ℝ) * (coord x 1 1) + (((43271036951 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((43271036951 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (0)))))))
  have h := PairSquare.tangent x 0 1 (134574188327 / 137438953472 : ℝ) (-131064050147 / 137438953472 : ℝ) (-43271036951 / 137438953472 : ℝ)
  norm_num at h ⊢
  linarith only [h]

private def r45 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (26, (133936457989 / 68719476736 : ℚ)), (29, (133936457989 / 68719476736 : ℚ)), (27, (-115874814211 / 68719476736 : ℚ)), (30, (-115874814211 / 68719476736 : ℚ)), (28, (78986963261 / 68719476736 : ℚ)), (31, (78986963261 / 68719476736 : ℚ))], (-37604887712267493230763 / 18889465931478580854784 : ℚ)⟩, (364443 / 8192 : ℚ)⟩
private theorem r45_valid (x : Configuration) (_hx : Contains box x) :
    (r45.row.rhs : ℝ) ≤ dot (fun i => (r45.row.weights i : ℝ)) (values x) := by
  change ((-37604887712267493230763 / 18889465931478580854784 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (26, (133936457989 / 68719476736 : ℚ)), (29, (133936457989 / 68719476736 : ℚ)), (27, (-115874814211 / 68719476736 : ℚ)), (30, (-115874814211 / 68719476736 : ℚ)), (28, (78986963261 / 68719476736 : ℚ)), (31, (78986963261 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-37604887712267493230763 / 18889465931478580854784 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((133936457989 / 68719476736 : ℚ) : ℝ) * (coord x 2 0) + (((133936457989 / 68719476736 : ℚ) : ℝ) * (coord x 3 0) + (((-115874814211 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (((-115874814211 / 68719476736 : ℚ) : ℝ) * (coord x 3 1) + (((78986963261 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (((78986963261 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))))))
  have h := PairSquare.tangent x 2 3 (-133936457989 / 137438953472 : ℝ) (115874814211 / 137438953472 : ℝ) (-78986963261 / 137438953472 : ℝ)
  norm_num at h ⊢
  linarith only [h]

private def terms : List (Term ℚ 50) := [r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39, r40, r41, r42, r43, r44, r45]
private theorem admissible (x : Configuration) (hx : Contains box x) :
    ∀ t ∈ terms, (t.row.rhs : ℝ) ≤ dot (fun i => (t.row.weights i : ℝ)) (values x) := by
  intro t ht
  simp only [terms, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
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
  · exact r45_valid x hx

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

private def address : List (Fin 7 × Bool) := [(5, false), (0, true), (5, false), (5, false), (4, false), (0, true), (5, false), (3, false), (6, true), (4, false), (4, false), (1, true), (0, true), (3, false), (2, false), (1, true), (6, false), (3, false), (3, false), (0, true), (1, true), (2, true), (6, false), (2, false), (1, true), (0, true), (6, false), (4, false), (5, false), (2, false), (3, false), (4, false), (1, true), (2, false)]
private def stage0 : Block := ![⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 :=
  blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 5 false = stage1 :=
  blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 0 true = stage2 :=
  blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 5 false = stage3 :=
  blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 5 false = stage4 :=
  blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨34359738368/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 4 false = stage5 :=
  blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 0 true = stage6 :=
  blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 5 false = stage7 :=
  blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage8_eq : child stage7 3 false = stage8 :=
  blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage9_eq : child stage8 6 true = stage9 :=
  blockEq_sound (by decide +kernel)
private def stage10 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage10_eq : child stage9 4 false = stage10 :=
  blockEq_sound (by decide +kernel)
private def stage11 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage11_eq : child stage10 4 false = stage11 :=
  blockEq_sound (by decide +kernel)
private def stage12 : Block := ![⟨51539607552/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage12_eq : child stage11 1 true = stage12 :=
  blockEq_sound (by decide +kernel)
private def stage13 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -34359738368/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage13_eq : child stage12 0 true = stage13 :=
  blockEq_sound (by decide +kernel)
private def stage14 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage14_eq : child stage13 3 false = stage14 :=
  blockEq_sound (by decide +kernel)
private def stage15 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage15_eq : child stage14 2 false = stage15 :=
  blockEq_sound (by decide +kernel)
private def stage16 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 68719476736/68719476736⟩]
private theorem stage16_eq : child stage15 1 true = stage16 :=
  blockEq_sound (by decide +kernel)
private def stage17 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage17_eq : child stage16 6 false = stage17 :=
  blockEq_sound (by decide +kernel)
private def stage18 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -60129542144/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage18_eq : child stage17 3 false = stage18 :=
  blockEq_sound (by decide +kernel)
private def stage19 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage19_eq : child stage18 3 false = stage19 :=
  blockEq_sound (by decide +kernel)
private def stage20 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage20_eq : child stage19 0 true = stage20 :=
  blockEq_sound (by decide +kernel)
private def stage21 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage21_eq : child stage20 1 true = stage21 :=
  blockEq_sound (by decide +kernel)
private def stage22 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 51539607552/68719476736⟩]
private theorem stage22_eq : child stage21 2 true = stage22 :=
  blockEq_sound (by decide +kernel)
private def stage23 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage23_eq : child stage22 6 false = stage23 :=
  blockEq_sound (by decide +kernel)
private def stage24 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage24_eq : child stage23 2 false = stage24 :=
  blockEq_sound (by decide +kernel)
private def stage25 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage25_eq : child stage24 1 true = stage25 :=
  blockEq_sound (by decide +kernel)
private def stage26 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 42949672960/68719476736⟩]
private theorem stage26_eq : child stage25 0 true = stage26 :=
  blockEq_sound (by decide +kernel)
private def stage27 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage27_eq : child stage26 6 false = stage27 :=
  blockEq_sound (by decide +kernel)
private def stage28 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage28_eq : child stage27 4 false = stage28 :=
  blockEq_sound (by decide +kernel)
private def stage29 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage29_eq : child stage28 5 false = stage29 :=
  blockEq_sound (by decide +kernel)
private def stage30 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage30_eq : child stage29 2 false = stage30 :=
  blockEq_sound (by decide +kernel)
private def stage31 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-68719476736/68719476736, -66571993088/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage31_eq : child stage30 3 false = stage31 :=
  blockEq_sound (by decide +kernel)
private def stage32 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-68719476736/68719476736, -66571993088/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage32_eq : child stage31 4 false = stage32 :=
  blockEq_sound (by decide +kernel)
private def stage33 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-68719476736/68719476736, -66571993088/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage33_eq : child stage32 1 true = stage33 :=
  blockEq_sound (by decide +kernel)
private def stage34 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -51539607552/68719476736, -49392123904/68719476736⟩, ⟨-68719476736/68719476736, -66571993088/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 34359738368/68719476736, 38654705664/68719476736⟩]
private theorem stage34_eq : child stage33 2 false = stage34 :=
  blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq, stage20_eq, stage21_eq, stage22_eq, stage23_eq, stage24_eq, stage25_eq, stage26_eq, stage27_eq, stage28_eq, stage29_eq, stage30_eq, stage31_eq, stage32_eq, stage33_eq, stage34_eq] <;> rfl

theorem cert93 : StrictOnBlock .g10Sharp (boxAt [(5, false), (0, true), (5, false), (5, false), (4, false), (0, true), (5, false), (3, false), (6, true), (4, false), (4, false), (1, true), (0, true), (3, false), (2, false), (1, true), (6, false), (3, false), (3, false), (0, true), (1, true), (2, true), (6, false), (2, false), (1, true), (0, true), (6, false), (4, false), (5, false), (2, false), (3, false), (4, false), (1, true), (2, false)]) := by
  change StrictOnBlock .g10Sharp (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert93

end
end FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023120.DualReplacement
