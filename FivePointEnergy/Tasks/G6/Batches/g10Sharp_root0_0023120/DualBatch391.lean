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

private def box : Block := ![⟨60129542144/68719476736, 61203283968/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2684354560/68719476736, -2147483648/68719476736, -59055800320/68719476736, -57982058496/68719476736⟩, ⟨-60129542144/68719476736, -57982058496/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 60129542144/68719476736, 61203283968/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(66790937899 / 34359738368 : ℚ), (2094629949 / 34359738368 : ℚ), (34814245587 / 17179869184 : ℚ), (29798711151 / 17179869184 : ℚ), (33769149529 / 17179869184 : ℚ), (4679102469 / 68719476736 : ℚ), (114401865489 / 68719476736 : ℚ), (134672927271 / 68719476736 : ℚ), (57155160913 / 34359738368 : ℚ), (29798711151 / 17179869184 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (68111339773 / 68719476736 : ℚ), (0 / 1 : ℚ), (-4561027217 / 34359738368 : ℚ), (-783323213 / 17179869184 : ℚ), (-67899665435 / 68719476736 : ℚ), (-1439817999 / 8589934592 : ℚ), (-34055669887 / 34359738368 : ℚ), (0 / 1 : ℚ), (-11564315823 / 68719476736 : ℚ), (0 / 1 : ℚ), (68073688397 / 68719476736 : ℚ), (-4561027217 / 34359738368 : ℚ), (-26735226639635929269 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (20338408347103942655 / 1180591620717411303424 : ℚ), (-1162337637495200231031 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (8865742647922277495 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (7808374566134755305 / 590295810358705651712 : ℚ), (166873264133548664601 / 4722366482869645213696 : ℚ), (-21245438724317816435 / 295147905179352825856 : ℚ), (2871370109678634121 / 147573952589676412928 : ℚ), (-952208934590153327 / 590295810358705651712 : ℚ), (-2317450720256108263155 / 2361183241434822606848 : ℚ), (2528917680644452119 / 147573952589676412928 : ℚ), (-41398126088539951573 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (1102383871526838351 / 73786976294838206464 : ℚ)]
private def hi : Fin 50 → ℚ := ![(4237578657 / 2147483648 : ℚ), (6534857031 / 68719476736 : ℚ), (144690706043 / 68719476736 : ℚ), (121589968641 / 68719476736 : ℚ), (73763415821 / 34359738368 : ℚ), (6410746183 / 68719476736 : ℚ), (116906753015 / 68719476736 : ℚ), (150454956759 / 68719476736 : ℚ), (7471157239 / 4294967296 : ℚ), (121673401999 / 68719476736 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (34130517513 / 34359738368 : ℚ), (0 / 1 : ℚ), (-7924492415 / 68719476736 : ℚ), (-2469078743 / 68719476736 : ℚ), (-67679125593 / 68719476736 : ℚ), (-2566525057 / 17179869184 : ℚ), (-67585233807 / 68719476736 : ℚ), (312894601 / 4294967296 : ℚ), (-1118777353 / 8589934592 : ℚ), (1215601579 / 34359738368 : ℚ), (34130517513 / 34359738368 : ℚ), (-985346967 / 8589934592 : ℚ), (-168172261190764745339 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (6567049080965478783 / 295147905179352825856 : ℚ), (-4603320823466223305811 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (52745159214686754591 / 2361183241434822606848 : ℚ), (41489110980889953027 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (20802969274214765089 / 1180591620717411303424 : ℚ), (26676596756752186931 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (16650510068075898177 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-4607167706599309844421 / 4722366482869645213696 : ℚ), (6567049080965478783 / 295147905179352825856 : ℚ), (0 / 1 : ℚ), (10679254659153647313 / 147573952589676412928 : ℚ), (52745159214686754591 / 2361183241434822606848 : ℚ)]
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

private def r0 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-13183665167949081406308944870194909995759816159524207236022128075747726373666431542838038504349827062260902567 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-24698165268772655614550391712742563659628793027758367620391396027281869994828748671866691450779232240850564210161975854721 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-24698165268772655614550391712742563659628793027758367620391396027281869994828748671866691450779232240850564210161975854721 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-13183665167949081406308944870194909995759816159524207236022128075747726373666431542838038504349827062260902567 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-24698165268772655614550391712742563659628793027758367620391396027281869994828748671866691450779232240850564210161975854721 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 1)) + (((-13183665167949081406308944870194909995759816159524207236022128075747726373666431542838038504349827062260902567 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := sharp_tangent x 0 1 (t := (1083809815579 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (376710777 / 65536 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparseFast [(11, (1 / 1 : ℚ)), (1, (-23011823551271980968189496874393211082942147523465007075364597980894441194993061705066968466966325007948499 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-933256849181050077635999921668435911241306965882105306543027503450221570497065175665722154397480966200063017301430681 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((-933256849181050077635999921668435911241306965882105306543027503450221570497065175665722154397480966200063017301430681 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(11, (1 / 1 : ℚ)), (1, (-23011823551271980968189496874393211082942147523465007075364597980894441194993061705066968466966325007948499 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-933256849181050077635999921668435911241306965882105306543027503450221570497065175665722154397480966200063017301430681 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 2)) + (((-23011823551271980968189496874393211082942147523465007075364597980894441194993061705066968466966325007948499 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 0 2) + (0))
  have h := sharp_tangent x 0 2 (t := (40550870583 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparseFast [(1, (1 / 1 : ℚ)), (35, (-2 / 1 : ℚ)), (36, (-2 / 1 : ℚ)), (37, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (164389 / 16384 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(1, (1 / 1 : ℚ)), (35, (-2 / 1 : ℚ)), (36, (-2 / 1 : ℚ)), (37, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (0))))
  have h := pair_eq x 0 2
  norm_num at *
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-18368680921915772530141529636896691651840780262430327932394832643513345879676434411890318039806459221616147137 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-36191415383622081795219741607615281541183769310483223288593999487756151302263797904535280588346447656085808299210867312081 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (10907 / 65536 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((-36191415383622081795219741607615281541183769310483223288593999487756151302263797904535280588346447656085808299210867312081 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-18368680921915772530141529636896691651840780262430327932394832643513345879676434411890318039806459221616147137 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-36191415383622081795219741607615281541183769310483223288593999487756151302263797904535280588346447656085808299210867312081 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 3)) + (((-18368680921915772530141529636896691651840780262430327932394832643513345879676434411890318039806459221616147137 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := sharp_tangent x 0 3 (t := (1130357029869 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-9587159833114155685878747087550227093558607443991352122250456638229220358164002949893701013163985514544780811629 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-37885690244545722735022524856300701047035468181416208191556310411171054337955680909450973638019670685792211639011813995247129 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (54629 / 65536 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((-37885690244545722735022524856300701047035468181416208191556310411171054337955680909450973638019670685792211639011813995247129 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-9587159833114155685878747087550227093558607443991352122250456638229220358164002949893701013163985514544780811629 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-37885690244545722735022524856300701047035468181416208191556310411171054337955680909450973638019670685792211639011813995247129 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 3)) + (((-9587159833114155685878747087550227093558607443991352122250456638229220358164002949893701013163985514544780811629 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := sharp_tangent x 0 3 (t := (2266147783433 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (66670571 / 8192 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-146356482426447323998001739271072953574502460397671151581257068031875078965832258032882575995563 / 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716032 : ℚ))], (-7255095866413404811204638748341212416138049429335585347604081297409007292344626926616086781867651404879785 / 2239744742177804210557442280568444278121645497234649534899989100963791871180160945380877493271607115776 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((-7255095866413404811204638748341212416138049429335585347604081297409007292344626926616086781867651404879785 / 2239744742177804210557442280568444278121645497234649534899989100963791871180160945380877493271607115776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-146356482426447323998001739271072953574502460397671151581257068031875078965832258032882575995563 / 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716032 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-7255095866413404811204638748341212416138049429335585347604081297409007292344626926616086781867651404879785 / 2239744742177804210557442280568444278121645497234649534899989100963791871180160945380877493271607115776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 4)) + (((-146356482426447323998001739271072953574502460397671151581257068031875078965832258032882575995563 / 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716032 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := sharp_tangent x 0 4 (t := (29798711151 / 17179869184 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (67914287 / 32768 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-136912225667755524522905830645686610751580505497232751722990643057559170959241935310777235962664617147 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ))], (-33721393302142268012121450145464568481308597530324985217245143292833510938151767281497420549233789299115857397385 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ)⟩, (40715 / 65536 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((-33721393302142268012121450145464568481308597530324985217245143292833510938151767281497420549233789299115857397385 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-136912225667755524522905830645686610751580505497232751722990643057559170959241935310777235962664617147 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-33721393302142268012121450145464568481308597530324985217245143292833510938151767281497420549233789299115857397385 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 2)) + (((-136912225667755524522905830645686610751580505497232751722990643057559170959241935310777235962664617147 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := sharp_tangent x 1 2 (t := (141301714879 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-19202328677106125445815092101490640862274710137885503296196510482172366221998078645723531667673318936985899135 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-38081328194874244254843549467608921471438634281105059028455123053841248352316886072512262138164223353129998668962964799825 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (24821 / 65536 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((-38081328194874244254843549467608921471438634281105059028455123053841248352316886072512262138164223353129998668962964799825 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-19202328677106125445815092101490640862274710137885503296196510482172366221998078645723531667673318936985899135 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-38081328194874244254843549467608921471438634281105059028455123053841248352316886072512262138164223353129998668962964799825 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 2)) + (((-19202328677106125445815092101490640862274710137885503296196510482172366221998078645723531667673318936985899135 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := sharp_tangent x 1 2 (t := (1136638835795 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (66753985 / 8192 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-51090057794305450194989689115793434150686966859953807021764590181852817526523696201296834038058578405853 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))], (-1177595820424607912569401470653709787261332777861035919692325841803473557492234065785237734637335960042409121696505 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((-1177595820424607912569401470653709787261332777861035919692325841803473557492234065785237734637335960042409121696505 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-51090057794305450194989689115793434150686966859953807021764590181852817526523696201296834038058578405853 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1177595820424607912569401470653709787261332777861035919692325841803473557492234065785237734637335960042409121696505 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 3)) + (((-51090057794305450194989689115793434150686966859953807021764590181852817526523696201296834038058578405853 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := sharp_tangent x 1 3 (t := (23045519161 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (2069 / 32768 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-4168181429980747346037175832028256677608663093311872398796454249832300358551794463784202897700134274107419009 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-6325046484627473115420048388418717046804510557902204759619754352729104031051594351316850303365875541005432106868968777041 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (24445 / 65536 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((-6325046484627473115420048388418717046804510557902204759619754352729104031051594351316850303365875541005432106868968777041 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-4168181429980747346037175832028256677608663093311872398796454249832300358551794463784202897700134274107419009 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-6325046484627473115420048388418717046804510557902204759619754352729104031051594351316850303365875541005432106868968777041 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 4)) + (((-4168181429980747346037175832028256677608663093311872398796454249832300358551794463784202897700134274107419009 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := sharp_tangent x 1 4 (t := (923982030253 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-119526351136609111705718833760767624880782815089122947536721860196135146403922174420968844315109 / 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716032 : ℚ))], (-5678996818710502450909207242921712097451359169674325308303871034106835289333640686740992830382824475502537 / 2239744742177804210557442280568444278121645497234649534899989100963791871180160945380877493271607115776 : ℚ)⟩, (41091 / 65536 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((-5678996818710502450909207242921712097451359169674325308303871034106835289333640686740992830382824475502537 / 2239744742177804210557442280568444278121645497234649534899989100963791871180160945380877493271607115776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-119526351136609111705718833760767624880782815089122947536721860196135146403922174420968844315109 / 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716032 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-5678996818710502450909207242921712097451359169674325308303871034106835289333640686740992830382824475502537 / 2239744742177804210557442280568444278121645497234649534899989100963791871180160945380877493271607115776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 4)) + (((-119526351136609111705718833760767624880782815089122947536721860196135146403922174420968844315109 / 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716032 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := sharp_tangent x 1 4 (t := (28913577313 / 17179869184 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (119772359 / 65536 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-530491825419616575358221873371645616363292425692014365166613618337109613584199040697736861640849 / 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716032 : ℚ))], (-32740059360238918803412917612275634612543239195846067836633741562220769576679576180906910869261375470740977 / 2239744742177804210557442280568444278121645497234649534899989100963791871180160945380877493271607115776 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((-32740059360238918803412917612275634612543239195846067836633741562220769576679576180906910869261375470740977 / 2239744742177804210557442280568444278121645497234649534899989100963791871180160945380877493271607115776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-530491825419616575358221873371645616363292425692014365166613618337109613584199040697736861640849 / 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716032 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-32740059360238918803412917612275634612543239195846067836633741562220769576679576180906910869261375470740977 / 2239744742177804210557442280568444278121645497234649534899989100963791871180160945380877493271607115776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 3)) + (((-530491825419616575358221873371645616363292425692014365166613618337109613584199040697736861640849 / 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716032 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sharp_tangent x 2 3 (t := (35394391293 / 17179869184 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (266673557 / 32768 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-4964619446427811571804268978925690772190961056232190204963800513044305711408056355818086905724061606308768535 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-7816932736027369194697530836027778238684031121699989057911841695955130665839891695434041497305037074923479615777851265825 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (46259 / 65536 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((-7816932736027369194697530836027778238684031121699989057911841695955130665839891695434041497305037074923479615777851265825 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-4964619446427811571804268978925690772190961056232190204963800513044305711408056355818086905724061606308768535 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-7816932736027369194697530836027778238684031121699989057911841695955130665839891695434041497305037074923479615777851265825 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 4)) + (((-4964619446427811571804268978925690772190961056232190204963800513044305711408056355818086905724061606308768535 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := sharp_tangent x 2 4 (t := (948465835595 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-9880110943580542986546199220834064479443411769343328122052165953320996672823877423368187524325628145131901 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))], (-7808091618139199205979202834689159967794708802012905911519984994252043990979233208919488466463782122293776953397773369 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ)⟩, (19277 / 65536 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((-7808091618139199205979202834689159967794708802012905911519984994252043990979233208919488466463782122293776953397773369 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-9880110943580542986546199220834064479443411769343328122052165953320996672823877423368187524325628145131901 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-7808091618139199205979202834689159967794708802012905911519984994252043990979233208919488466463782122293776953397773369 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 4)) + (((-9880110943580542986546199220834064479443411769343328122052165953320996672823877423368187524325628145131901 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := sharp_tangent x 2 4 (t := (475539966297 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (71326255 / 32768 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-5241990190751220648310416439746045865978059484488302602390625604865714487302692315604265208344323276713869151 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-8345205968990720088113879722176465236419798207647605173688287231206356653436071325012170521764498613251341096752455170705 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((-8345205968990720088113879722176465236419798207647605173688287231206356653436071325012170521764498613251341096752455170705 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-5241990190751220648310416439746045865978059484488302602390625604865714487302692315604265208344323276713869151 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-8345205968990720088113879722176465236419798207647605173688287231206356653436071325012170521764498613251341096752455170705 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 3 4)) + (((-5241990190751220648310416439746045865978059484488302602390625604865714487302692315604265208344323276713869151 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := sharp_tangent x 3 4 (t := (956037314227 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (149788217 / 65536 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparseFast [(32, (1 / 1 : ℚ)), (20, (2469078743 / 68719476736 : ℚ)), (23, (-34130517513 / 34359738368 : ℚ))], (84270935278937526159 / 2361183241434822606848 : ℚ)⟩, (376710777 / 32768 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((84270935278937526159 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(32, (1 / 1 : ℚ)), (20, (2469078743 / 68719476736 : ℚ)), (23, (-34130517513 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((84270935278937526159 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((2469078743 / 68719476736 : ℚ) : ℝ) * (coord x 0 0) + (((-34130517513 / 34359738368 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (1439817999 / 8589934592 : ℚ)), (25, (4561027217 / 34359738368 : ℚ))], (-6567049080965478783 / 295147905179352825856 : ℚ)⟩, (376710777 / 32768 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((-6567049080965478783 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (1439817999 / 8589934592 : ℚ)), (25, (4561027217 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-6567049080965478783 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((1439817999 / 8589934592 : ℚ) : ℝ) * (coord x 0 2) + (((4561027217 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparseFast [(35, (1 / 1 : ℚ)), (20, (34055669887 / 34359738368 : ℚ)), (26, (-68111339773 / 68719476736 : ℚ))], (2319577302870581515651 / 2361183241434822606848 : ℚ)⟩, (1315111 / 65536 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((2319577302870581515651 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(35, (1 / 1 : ℚ)), (20, (34055669887 / 34359738368 : ℚ)), (26, (-68111339773 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2319577302870581515651 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((34055669887 / 34359738368 : ℚ) : ℝ) * (coord x 0 0) + (((-68111339773 / 68719476736 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparseFast [(37, (1 / 1 : ℚ)), (22, (11564315823 / 68719476736 : ℚ)), (28, (4561027217 / 34359738368 : ℚ))], (-52745159214686754591 / 2361183241434822606848 : ℚ)⟩, (1315111 / 65536 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((-52745159214686754591 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(37, (1 / 1 : ℚ)), (22, (11564315823 / 68719476736 : ℚ)), (28, (4561027217 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-52745159214686754591 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (((11564315823 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((4561027217 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-68111339773 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (1066729135 / 65536 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-68111339773 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-68111339773 / 68719476736 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (4561027217 / 34359738368 : ℚ)), (31, (4561027217 / 34359738368 : ℚ))], (-20802969274214765089 / 1180591620717411303424 : ℚ)⟩, (1066729135 / 65536 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((-20802969274214765089 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (4561027217 / 34359738368 : ℚ)), (31, (4561027217 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-20802969274214765089 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((4561027217 / 34359738368 : ℚ) : ℝ) * (coord x 0 2) + (((4561027217 / 34359738368 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (67585233807 / 68719476736 : ℚ)), (26, (2469078743 / 68719476736 : ℚ))], (-166873264133548664601 / 4722366482869645213696 : ℚ)⟩, (1068063759 / 65536 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((-166873264133548664601 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (67585233807 / 68719476736 : ℚ)), (26, (2469078743 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-166873264133548664601 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((67585233807 / 68719476736 : ℚ) : ℝ) * (coord x 1 0) + (((2469078743 / 68719476736 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (67899665435 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (1068063759 / 65536 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (67899665435 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 1) + (((67899665435 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (1118777353 / 8589934592 : ℚ)), (28, (2566525057 / 17179869184 : ℚ))], (-2871370109678634121 / 147573952589676412928 : ℚ)⟩, (1068063759 / 65536 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((-2871370109678634121 / 147573952589676412928 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (1118777353 / 8589934592 : ℚ)), (28, (2566525057 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-2871370109678634121 / 147573952589676412928 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((1118777353 / 8589934592 : ℚ) : ℝ) * (coord x 1 2) + (((2566525057 / 17179869184 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparseFast [(44, (1 / 1 : ℚ)), (23, (-1215601579 / 34359738368 : ℚ)), (29, (2469078743 / 68719476736 : ℚ))], (3001416018666135197 / 2361183241434822606848 : ℚ)⟩, (8275 / 65536 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((3001416018666135197 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(44, (1 / 1 : ℚ)), (23, (-1215601579 / 34359738368 : ℚ)), (29, (2469078743 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((3001416018666135197 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((-1215601579 / 34359738368 : ℚ) : ℝ) * (coord x 1 0) + (((2469078743 / 68719476736 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparseFast [(45, (1 / 1 : ℚ)), (24, (-68073688397 / 68719476736 : ℚ)), (30, (67899665435 / 68719476736 : ℚ))], (4622180667082741457695 / 4722366482869645213696 : ℚ)⟩, (8275 / 65536 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((4622180667082741457695 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(45, (1 / 1 : ℚ)), (24, (-68073688397 / 68719476736 : ℚ)), (30, (67899665435 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((4622180667082741457695 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-68073688397 / 68719476736 : ℚ) : ℝ) * (coord x 1 1) + (((67899665435 / 68719476736 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r35 : Term ℚ 50 := ⟨⟨sparseFast [(46, (1 / 1 : ℚ)), (25, (4561027217 / 34359738368 : ℚ)), (31, (1439817999 / 8589934592 : ℚ))], (-6567049080965478783 / 295147905179352825856 : ℚ)⟩, (8275 / 65536 : ℚ)⟩
private theorem r35_valid (x : Configuration) (_hx : Contains box x) :
    (r35.row.rhs : ℝ) ≤ dot (fun i => (r35.row.weights i : ℝ)) (values x) := by
  change ((-6567049080965478783 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(46, (1 / 1 : ℚ)), (25, (4561027217 / 34359738368 : ℚ)), (31, (1439817999 / 8589934592 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-6567049080965478783 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((4561027217 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((1439817999 / 8589934592 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r36 : Term ℚ 50 := ⟨⟨sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (34055669887 / 34359738368 : ℚ))], (0 / 1 : ℚ)⟩, (1066694227 / 65536 : ℚ)⟩
private theorem r36_valid (x : Configuration) (_hx : Contains box x) :
    (r36.row.rhs : ℝ) ≤ dot (fun i => (r36.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (34055669887 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (((34055669887 / 34359738368 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r37 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-68073688397 / 68719476736 : ℚ)), (30, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (1066694227 / 65536 : ℚ)⟩
private theorem r37_valid (x : Configuration) (_hx : Contains box x) :
    (r37.row.rhs : ℝ) ≤ dot (fun i => (r37.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-68073688397 / 68719476736 : ℚ)), (30, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-68073688397 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r38 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (4561027217 / 34359738368 : ℚ)), (31, (11564315823 / 68719476736 : ℚ))], (-52745159214686754591 / 2361183241434822606848 : ℚ)⟩, (489614367 / 65536 : ℚ)⟩
private theorem r38_valid (x : Configuration) (_hx : Contains box x) :
    (r38.row.rhs : ℝ) ≤ dot (fun i => (r38.row.weights i : ℝ)) (values x) := by
  change ((-52745159214686754591 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (4561027217 / 34359738368 : ℚ)), (31, (11564315823 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-52745159214686754591 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((4561027217 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (((11564315823 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r39 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (985346967 / 8589934592 : ℚ)), (31, (1118777353 / 8589934592 : ℚ))], (-1102383871526838351 / 73786976294838206464 : ℚ)⟩, (144269965 / 16384 : ℚ)⟩
private theorem r39_valid (x : Configuration) (_hx : Contains box x) :
    (r39.row.rhs : ℝ) ≤ dot (fun i => (r39.row.weights i : ℝ)) (values x) := by
  change ((-1102383871526838351 / 73786976294838206464 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (985346967 / 8589934592 : ℚ)), (31, (1118777353 / 8589934592 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1102383871526838351 / 73786976294838206464 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((985346967 / 8589934592 : ℚ) : ℝ) * (coord x 2 2) + (((1118777353 / 8589934592 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r40 : Term ℚ 50 := ⟨⟨sparseFast [(20, (-28928 / 29153 : ℚ)), (21, (0 / 1 : ℚ)), (22, (3615 / 29153 : ℚ))], (-1 / 1 : ℚ)⟩, (14289275 / 32768 : ℚ)⟩
private theorem r40_valid (x : Configuration) (_hx : Contains box x) :
    (r40.row.rhs : ℝ) ≤ dot (fun i => (r40.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(20, (-28928 / 29153 : ℚ)), (21, (0 / 1 : ℚ)), (22, (3615 / 29153 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((-28928 / 29153 : ℚ) : ℝ) * (coord x 0 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 1) + (((3615 / 29153 : ℚ) : ℝ) * (coord x 0 2) + (0)))
  have h := (support _hx 0).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

private def r41 : Term ℚ 50 := ⟨⟨sparseFast [(26, (-1408 / 1425 : ℚ)), (27, (256 / 7125 : ℚ)), (28, (-1067 / 7125 : ℚ))], (2495977 / 2498025 : ℚ)⟩, (37519471 / 65536 : ℚ)⟩
private theorem r41_valid (x : Configuration) (_hx : Contains box x) :
    (r41.row.rhs : ℝ) ≤ dot (fun i => (r41.row.weights i : ℝ)) (values x) := by
  change ((2495977 / 2498025 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(26, (-1408 / 1425 : ℚ)), (27, (256 / 7125 : ℚ)), (28, (-1067 / 7125 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2495977 / 2498025 : ℚ) : ℝ) ≤ ((-1408 / 1425 : ℚ) : ℝ) * (coord x 2 0) + (((256 / 7125 : ℚ) : ℝ) * (coord x 2 1) + (((-1067 / 7125 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have hq : ((729 / 1024 : ℚ) : ℝ) ≤ ((normBounds (box 2)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 2 (q := ((729 / 1024 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r42 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (20, (-32692500801 / 17179869184 : ℚ)), (23, (-32692500801 / 17179869184 : ℚ)), (21, (33894697757 / 17179869184 : ℚ)), (24, (33894697757 / 17179869184 : ℚ)), (22, (38831191069 / 68719476736 : ℚ)), (25, (38831191069 / 68719476736 : ℚ))], (-36990263714425448925161 / 18889465931478580854784 : ℚ)⟩, (2075 / 16384 : ℚ)⟩
private theorem r42_valid (x : Configuration) (_hx : Contains box x) :
    (r42.row.rhs : ℝ) ≤ dot (fun i => (r42.row.weights i : ℝ)) (values x) := by
  change ((-36990263714425448925161 / 18889465931478580854784 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (20, (-32692500801 / 17179869184 : ℚ)), (23, (-32692500801 / 17179869184 : ℚ)), (21, (33894697757 / 17179869184 : ℚ)), (24, (33894697757 / 17179869184 : ℚ)), (22, (38831191069 / 68719476736 : ℚ)), (25, (38831191069 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-36990263714425448925161 / 18889465931478580854784 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-32692500801 / 17179869184 : ℚ) : ℝ) * (coord x 0 0) + (((-32692500801 / 17179869184 : ℚ) : ℝ) * (coord x 1 0) + (((33894697757 / 17179869184 : ℚ) : ℝ) * (coord x 0 1) + (((33894697757 / 17179869184 : ℚ) : ℝ) * (coord x 1 1) + (((38831191069 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((38831191069 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (0)))))))
  have h := PairSquare.tangent x 0 1 (32692500801 / 34359738368 : ℝ) (-33894697757 / 34359738368 : ℝ) (-38831191069 / 137438953472 : ℝ)
  norm_num at h ⊢
  linarith only [h]

private def r43 : Term ℚ 50 := ⟨⟨sparseFast [(5, (1 / 1 : ℚ)), (23, (3171168437 / 68719476736 : ℚ)), (29, (3171168437 / 68719476736 : ℚ)), (24, (-755932395 / 68719476736 : ℚ)), (30, (-755932395 / 68719476736 : ℚ)), (25, (19394737195 / 34359738368 : ℚ)), (31, (19394737195 / 34359738368 : ℚ))], (-757625533247050665547 / 9444732965739290427392 : ℚ)⟩, (371661 / 32768 : ℚ)⟩
private theorem r43_valid (x : Configuration) (_hx : Contains box x) :
    (r43.row.rhs : ℝ) ≤ dot (fun i => (r43.row.weights i : ℝ)) (values x) := by
  change ((-757625533247050665547 / 9444732965739290427392 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(5, (1 / 1 : ℚ)), (23, (3171168437 / 68719476736 : ℚ)), (29, (3171168437 / 68719476736 : ℚ)), (24, (-755932395 / 68719476736 : ℚ)), (30, (-755932395 / 68719476736 : ℚ)), (25, (19394737195 / 34359738368 : ℚ)), (31, (19394737195 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-757625533247050665547 / 9444732965739290427392 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((3171168437 / 68719476736 : ℚ) : ℝ) * (coord x 1 0) + (((3171168437 / 68719476736 : ℚ) : ℝ) * (coord x 3 0) + (((-755932395 / 68719476736 : ℚ) : ℝ) * (coord x 1 1) + (((-755932395 / 68719476736 : ℚ) : ℝ) * (coord x 3 1) + (((19394737195 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((19394737195 / 34359738368 : ℚ) : ℝ) * (coord x 3 2) + (0)))))))
  have h := PairSquare.tangent x 1 3 (-3171168437 / 137438953472 : ℝ) (755932395 / 137438953472 : ℝ) (-19394737195 / 68719476736 : ℝ)
  norm_num at h ⊢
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

private def address : List (Fin 7 × Bool) := [(5, false), (0, true), (5, false), (5, false), (4, false), (0, true), (5, false), (3, false), (6, true), (4, false), (4, false), (1, true), (0, true), (3, false), (2, false), (1, true), (6, true), (2, false), (3, true), (1, true), (0, false), (3, false), (6, true), (6, false), (2, true), (1, true), (2, false), (6, false), (1, false), (1, true), (0, false), (2, false), (6, false), (5, false), (4, false), (1, true), (0, false), (3, false), (2, true)]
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
private def stage17 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 51539607552/68719476736, 68719476736/68719476736⟩]
private theorem stage17_eq : child stage16 6 true = stage17 :=
  blockEq_sound (by decide +kernel)
private def stage18 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-68719476736/68719476736, -51539607552/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 51539607552/68719476736, 68719476736/68719476736⟩]
private theorem stage18_eq : child stage17 2 false = stage18 :=
  blockEq_sound (by decide +kernel)
private def stage19 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-60129542144/68719476736, -51539607552/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 51539607552/68719476736, 68719476736/68719476736⟩]
private theorem stage19_eq : child stage18 3 true = stage19 :=
  blockEq_sound (by decide +kernel)
private def stage20 : Block := ![⟨60129542144/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-60129542144/68719476736, -51539607552/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 51539607552/68719476736, 68719476736/68719476736⟩]
private theorem stage20_eq : child stage19 1 true = stage20 :=
  blockEq_sound (by decide +kernel)
private def stage21 : Block := ![⟨60129542144/68719476736, 64424509440/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-60129542144/68719476736, -51539607552/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 51539607552/68719476736, 68719476736/68719476736⟩]
private theorem stage21_eq : child stage20 0 false = stage21 :=
  blockEq_sound (by decide +kernel)
private def stage22 : Block := ![⟨60129542144/68719476736, 64424509440/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-60129542144/68719476736, -55834574848/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 51539607552/68719476736, 68719476736/68719476736⟩]
private theorem stage22_eq : child stage21 3 false = stage22 :=
  blockEq_sound (by decide +kernel)
private def stage23 : Block := ![⟨60129542144/68719476736, 64424509440/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-60129542144/68719476736, -55834574848/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 60129542144/68719476736, 68719476736/68719476736⟩]
private theorem stage23_eq : child stage22 6 true = stage23 :=
  blockEq_sound (by decide +kernel)
private def stage24 : Block := ![⟨60129542144/68719476736, 64424509440/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -68719476736/68719476736, -51539607552/68719476736⟩, ⟨-60129542144/68719476736, -55834574848/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 60129542144/68719476736, 64424509440/68719476736⟩]
private theorem stage24_eq : child stage23 6 false = stage24 :=
  blockEq_sound (by decide +kernel)
private def stage25 : Block := ![⟨60129542144/68719476736, 64424509440/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -60129542144/68719476736, -51539607552/68719476736⟩, ⟨-60129542144/68719476736, -55834574848/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 60129542144/68719476736, 64424509440/68719476736⟩]
private theorem stage25_eq : child stage24 2 true = stage25 :=
  blockEq_sound (by decide +kernel)
private def stage26 : Block := ![⟨60129542144/68719476736, 64424509440/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -60129542144/68719476736, -51539607552/68719476736⟩, ⟨-60129542144/68719476736, -55834574848/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 60129542144/68719476736, 64424509440/68719476736⟩]
private theorem stage26_eq : child stage25 1 true = stage26 :=
  blockEq_sound (by decide +kernel)
private def stage27 : Block := ![⟨60129542144/68719476736, 64424509440/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -60129542144/68719476736, -55834574848/68719476736⟩, ⟨-60129542144/68719476736, -55834574848/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 60129542144/68719476736, 64424509440/68719476736⟩]
private theorem stage27_eq : child stage26 2 false = stage27 :=
  blockEq_sound (by decide +kernel)
private def stage28 : Block := ![⟨60129542144/68719476736, 64424509440/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -60129542144/68719476736, -55834574848/68719476736⟩, ⟨-60129542144/68719476736, -55834574848/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 60129542144/68719476736, 62277025792/68719476736⟩]
private theorem stage28_eq : child stage27 6 false = stage28 :=
  blockEq_sound (by decide +kernel)
private def stage29 : Block := ![⟨60129542144/68719476736, 64424509440/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, -2147483648/68719476736, -60129542144/68719476736, -55834574848/68719476736⟩, ⟨-60129542144/68719476736, -55834574848/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 60129542144/68719476736, 62277025792/68719476736⟩]
private theorem stage29_eq : child stage28 1 false = stage29 :=
  blockEq_sound (by decide +kernel)
private def stage30 : Block := ![⟨60129542144/68719476736, 64424509440/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-3221225472/68719476736, -2147483648/68719476736, -60129542144/68719476736, -55834574848/68719476736⟩, ⟨-60129542144/68719476736, -55834574848/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 60129542144/68719476736, 62277025792/68719476736⟩]
private theorem stage30_eq : child stage29 1 true = stage30 :=
  blockEq_sound (by decide +kernel)
private def stage31 : Block := ![⟨60129542144/68719476736, 62277025792/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-3221225472/68719476736, -2147483648/68719476736, -60129542144/68719476736, -55834574848/68719476736⟩, ⟨-60129542144/68719476736, -55834574848/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 60129542144/68719476736, 62277025792/68719476736⟩]
private theorem stage31_eq : child stage30 0 false = stage31 :=
  blockEq_sound (by decide +kernel)
private def stage32 : Block := ![⟨60129542144/68719476736, 62277025792/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-3221225472/68719476736, -2147483648/68719476736, -60129542144/68719476736, -57982058496/68719476736⟩, ⟨-60129542144/68719476736, -55834574848/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 60129542144/68719476736, 62277025792/68719476736⟩]
private theorem stage32_eq : child stage31 2 false = stage32 :=
  blockEq_sound (by decide +kernel)
private def stage33 : Block := ![⟨60129542144/68719476736, 62277025792/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-3221225472/68719476736, -2147483648/68719476736, -60129542144/68719476736, -57982058496/68719476736⟩, ⟨-60129542144/68719476736, -55834574848/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 60129542144/68719476736, 61203283968/68719476736⟩]
private theorem stage33_eq : child stage32 6 false = stage33 :=
  blockEq_sound (by decide +kernel)
private def stage34 : Block := ![⟨60129542144/68719476736, 62277025792/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-3221225472/68719476736, -2147483648/68719476736, -60129542144/68719476736, -57982058496/68719476736⟩, ⟨-60129542144/68719476736, -55834574848/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 60129542144/68719476736, 61203283968/68719476736⟩]
private theorem stage34_eq : child stage33 5 false = stage34 :=
  blockEq_sound (by decide +kernel)
private def stage35 : Block := ![⟨60129542144/68719476736, 62277025792/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-3221225472/68719476736, -2147483648/68719476736, -60129542144/68719476736, -57982058496/68719476736⟩, ⟨-60129542144/68719476736, -55834574848/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 60129542144/68719476736, 61203283968/68719476736⟩]
private theorem stage35_eq : child stage34 4 false = stage35 :=
  blockEq_sound (by decide +kernel)
private def stage36 : Block := ![⟨60129542144/68719476736, 62277025792/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2684354560/68719476736, -2147483648/68719476736, -60129542144/68719476736, -57982058496/68719476736⟩, ⟨-60129542144/68719476736, -55834574848/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 60129542144/68719476736, 61203283968/68719476736⟩]
private theorem stage36_eq : child stage35 1 true = stage36 :=
  blockEq_sound (by decide +kernel)
private def stage37 : Block := ![⟨60129542144/68719476736, 61203283968/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2684354560/68719476736, -2147483648/68719476736, -60129542144/68719476736, -57982058496/68719476736⟩, ⟨-60129542144/68719476736, -55834574848/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 60129542144/68719476736, 61203283968/68719476736⟩]
private theorem stage37_eq : child stage36 0 false = stage37 :=
  blockEq_sound (by decide +kernel)
private def stage38 : Block := ![⟨60129542144/68719476736, 61203283968/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2684354560/68719476736, -2147483648/68719476736, -60129542144/68719476736, -57982058496/68719476736⟩, ⟨-60129542144/68719476736, -57982058496/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 60129542144/68719476736, 61203283968/68719476736⟩]
private theorem stage38_eq : child stage37 3 false = stage38 :=
  blockEq_sound (by decide +kernel)
private def stage39 : Block := ![⟨60129542144/68719476736, 61203283968/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2684354560/68719476736, -2147483648/68719476736, -59055800320/68719476736, -57982058496/68719476736⟩, ⟨-60129542144/68719476736, -57982058496/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 60129542144/68719476736, 61203283968/68719476736⟩]
private theorem stage39_eq : child stage38 2 true = stage39 :=
  blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq, stage20_eq, stage21_eq, stage22_eq, stage23_eq, stage24_eq, stage25_eq, stage26_eq, stage27_eq, stage28_eq, stage29_eq, stage30_eq, stage31_eq, stage32_eq, stage33_eq, stage34_eq, stage35_eq, stage36_eq, stage37_eq, stage38_eq, stage39_eq] <;> rfl

theorem cert391 : StrictOnBlock .g10Sharp (boxAt [(5, false), (0, true), (5, false), (5, false), (4, false), (0, true), (5, false), (3, false), (6, true), (4, false), (4, false), (1, true), (0, true), (3, false), (2, false), (1, true), (6, true), (2, false), (3, true), (1, true), (0, false), (3, false), (6, true), (6, false), (2, true), (1, true), (2, false), (6, false), (1, false), (1, true), (0, false), (2, false), (6, false), (5, false), (4, false), (1, true), (0, false), (3, false), (2, true)]) := by
  change StrictOnBlock .g10Sharp (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert391

end
end FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023120.DualReplacement
