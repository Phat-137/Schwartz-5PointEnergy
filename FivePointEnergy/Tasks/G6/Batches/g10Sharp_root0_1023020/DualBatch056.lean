module

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023020.Base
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
open FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023020 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023020.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨68719476736/68719476736, 69659000832/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, -1073741824/68719476736, -45097156608/68719476736, -44023414784/68719476736⟩, ⟨-69793218560/68719476736, -68719476736/68719476736, 2147483648/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 34225520640/68719476736, 34359738368/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(130489850425 / 68719476736 : ℚ), (0 / 1 : ℚ), (136314567207 / 68719476736 : ℚ), (2 / 1 : ℚ), (65762938959 / 34359738368 : ℚ), (69154727145 / 68719476736 : ℚ), (40009054991 / 34359738368 : ℚ), (67939249921 / 34359738368 : ℚ), (137506029583 / 68719476736 : ℚ), (27316059741 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (67786374575 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-3043104315 / 68719476736 : ℚ), (-7879114207 / 8589934592 : ℚ), (-28710421745 / 68719476736 : ℚ), (-8719894559 / 8589934592 : ℚ), (528293875 / 17179869184 : ℚ), (33538055 / 68719476736 : ℚ), (0 / 1 : ℚ), (54835636275 / 68719476736 : ℚ), (-41403416995 / 68719476736 : ℚ), (-1579371139485 / 35184372088832 : ℚ), (0 / 1 : ℚ), (-26789756573480890945 / 4722366482869645213696 : ℚ), (-4525625276121 / 4398046511104 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-38633617870818626195 / 4722366482869645213696 : ℚ), (50669670766317683025 / 2361183241434822606848 : ℚ), (-33774571887198847487 / 590295810358705651712 : ℚ), (-34314495412486424195 / 4722366482869645213696 : ℚ), (-654394358649082965 / 590295810358705651712 : ℚ), (-433158884360154693523 / 590295810358705651712 : ℚ), (562139039254781311587 / 2361183241434822606848 : ℚ), (-1875141045706950449 / 73786976294838206464 : ℚ), (28969330775810315625 / 1180591620717411303424 : ℚ), (-49485074623942621945 / 4722366482869645213696 : ℚ)]
private def hi : Fin 50 → ℚ := ![(134478142709 / 68719476736 : ℚ), (532073793 / 8589934592 : ℚ), (140926661223 / 68719476736 : ℚ), (139305157793 / 68719476736 : ℚ), (139753925813 / 68719476736 : ℚ), (18118804573 / 17179869184 : ℚ), (41437938223 / 34359738368 : ℚ), (144257280829 / 68719476736 : ℚ), (139829339493 / 68719476736 : ℚ), (55018522675 / 68719476736 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (519 / 512 : ℚ), (0 / 1 : ℚ), (933102161 / 68719476736 : ℚ), (-750391829 / 34359738368 : ℚ), (-62383638455 / 68719476736 : ℚ), (-27281538513 / 68719476736 : ℚ), (-67524283725 / 68719476736 : ℚ), (4286595041 / 68719476736 : ℚ), (1195193011 / 68719476736 : ℚ), (215041711 / 8589934592 : ℚ), (54975581389 / 68719476736 : ℚ), (-20605107699 / 34359738368 : ℚ), (-50866341598613347675 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-4577226389491426291875 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (1115237181376196771 / 4722366482869645213696 : ℚ), (111606648009 / 4398046511104 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (26535548758837922085 / 590295810358705651712 : ℚ), (-32956894095990963125 / 1180591620717411303424 : ℚ), (-914969739133612215 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (-3420846507829482955125 / 4722366482869645213696 : ℚ), (1188709563610550556275 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (235658054558179291949 / 4722366482869645213696 : ℚ), (-691055235289985445 / 2361183241434822606848 : ℚ)]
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

private def r0 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-92754213543465909410772778172946513753549238214587888361871117866250675409643217564601626776513533737 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ))], (-21524786527491406029198531741609225457602944436473570214432052065434935729440764281971699107828228030823890342305 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-21524786527491406029198531741609225457602944436473570214432052065434935729440764281971699107828228030823890342305 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-92754213543465909410772778172946513753549238214587888361871117866250675409643217564601626776513533737 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-21524786527491406029198531741609225457602944436473570214432052065434935729440764281971699107828228030823890342305 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 1)) + (((-92754213543465909410772778172946513753549238214587888361871117866250675409643217564601626776513533737 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := sharp_tangent x 0 1 (t := (134478142709 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (355733675 / 65536 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-119522405124686384704904457738511366786675710863863685307714560074189539868976402843317216915657444503 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ))], (-28847683341229061470052499603709280223557880456084341588169002951865174036982678358120101402209261363924416050209 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((-28847683341229061470052499603709280223557880456084341588169002951865174036982678358120101402209261363924416050209 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-119522405124686384704904457738511366786675710863863685307714560074189539868976402843317216915657444503 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-28847683341229061470052499603709280223557880456084341588169002951865174036982678358120101402209261363924416050209 / 2348542582773833227889480596789337027375682548908319870707290971532209025114608443463698998384768703031934976 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 3)) + (((-119522405124686384704904457738511366786675710863863685307714560074189539868976402843317216915657444503 / 17087896287367280659160173649356416916821636178853222159576332862577757806245124400183696695492608 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := sharp_tangent x 0 3 (t := (138908870091 / 68719476736 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (458395827 / 65536 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-7603412003921122999046570188851563571418200011508638459217475412876639003606600597829214905188218640050876915749 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-29019442187150640955095264327343988354422641696323634848145774447828646574301156723060412702679423006445502653260813091787849 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (55317 / 65536 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((-29019442187150640955095264327343988354422641696323634848145774447828646574301156723060412702679423006445502653260813091787849 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-7603412003921122999046570188851563571418200011508638459217475412876639003606600597829214905188218640050876915749 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-29019442187150640955095264327343988354422641696323634848145774447828646574301156723060412702679423006445502653260813091787849 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 4)) + (((-7603412003921122999046570188851563571418200011508638459217475412876639003606600597829214905188218640050876915749 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := sharp_tangent x 0 4 (t := (2200889459873 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-14949678239024812198002036986590279957977478967644787736839767904668700411829766454579052047431423884888449061 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-28557861196259277183150840147077282989029490336671945401403587954161847574511883633479188066228701830456086114333668201545 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (10219 / 65536 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((-28557861196259277183150840147077282989029490336671945401403587954161847574511883633479188066228701830456086114333668201545 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-14949678239024812198002036986590279957977478967644787736839767904668700411829766454579052047431423884888449061 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-28557861196259277183150840147077282989029490336671945401403587954161847574511883633479188066228701830456086114333668201545 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 4)) + (((-14949678239024812198002036986590279957977478967644787736839767904668700411829766454579052047431423884888449061 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := sharp_tangent x 0 4 (t := (1101377832097 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (424788185 / 65536 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-7017573816799833512031665449246558394651900025986664489237614396786733375917932631827048599939139308600367745259 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-26453679314728910433815887325455360632802686751189575717313229165013020279834019425181312072397634929172750607374360762676009 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((-26453679314728910433815887325455360632802686751189575717313229165013020279834019425181312072397634929172750607374360762676009 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-7017573816799833512031665449246558394651900025986664489237614396786733375917932631827048599939139308600367745259 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-26453679314728910433815887325455360632802686751189575717313229165013020279834019425181312072397634929172750607374360762676009 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 2)) + (((-7017573816799833512031665449246558394651900025986664489237614396786733375917932631827048599939139308600367745259 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := sharp_tangent x 1 2 (t := (2178466477743 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (48956289 / 8192 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-279775509893921321148795640496709066842559517667179247792260096244839142340154752004351598373586127589970446825 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-405355166132800686567569129036066275002497229299412301594689084368079667151227799793229878537503977419982133971920195470625 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((-405355166132800686567569129036066275002497229299412301594689084368079667151227799793229878537503977419982133971920195470625 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-279775509893921321148795640496709066842559517667179247792260096244839142340154752004351598373586127589970446825 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-405355166132800686567569129036066275002497229299412301594689084368079667151227799793229878537503977419982133971920195470625 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 3)) + (((-279775509893921321148795640496709066842559517667179247792260096244839142340154752004351598373586127589970446825 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := sharp_tangent x 1 3 (t := (1156283001525 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (3903563 / 16384 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-10586745991685693183136300008976371918506426720962609164818488854343582253347490884857990904147403 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ))], (-561339797086698974351509418391295678532114594953503327431128615928691497327653398506098069346595466337595753 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((-561339797086698974351509418391295678532114594953503327431128615928691497327653398506098069346595466337595753 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-10586745991685693183136300008976371918506426720962609164818488854343582253347490884857990904147403 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-561339797086698974351509418391295678532114594953503327431128615928691497327653398506098069346595466337595753 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 4)) + (((-10586745991685693183136300008976371918506426720962609164818488854343582253347490884857990904147403 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := sharp_tangent x 1 4 (t := (40009054991 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (20155663 / 65536 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-8022972898021695789528265415857411173291333611468971653127240715184757069326348750862549807382785890998563828131 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-30872629511052080324303562839225919875805514870004479320640699130626240236369829895603952710628304439017256714854314250783737 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (6419 / 8192 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((-30872629511052080324303562839225919875805514870004479320640699130626240236369829895603952710628304439017256714854314250783737 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-8022972898021695789528265415857411173291333611468971653127240715184757069326348750862549807382785890998563828131 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-30872629511052080324303562839225919875805514870004479320640699130626240236369829895603952710628304439017256714854314250783737 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 3)) + (((-8022972898021695789528265415857411173291333611468971653127240715184757069326348750862549807382785890998563828131 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sharp_tangent x 2 3 (t := (2215949902407 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-16144346521012323371175981793090771014504223199622071142257848006997852621450227330230434612796452201533041861 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-31202468034130575424098300853515132499853878321287910482113361325470094281784683938826773005177284897450900368701789284745 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (1773 / 8192 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((-31202468034130575424098300853515132499853878321287910482113361325470094281784683938826773005177284897450900368701789284745 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-16144346521012323371175981793090771014504223199622071142257848006997852621450227330230434612796452201533041861 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-31202468034130575424098300853515132499853878321287910482113361325470094281784683938826773005177284897450900368701789284745 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 3)) + (((-16144346521012323371175981793090771014504223199622071142257848006997852621450227330230434612796452201533041861 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sharp_tangent x 2 3 (t := (1112164341697 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (450695947 / 65536 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-15181408999950574790888394220226731018045093729198725360680057321415794795077405177974874818656936010448613917 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-29068808136753502166283833140439833189703252266863147013281230624266713288766107958994497504063773568859518183625746630521 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (19659 / 32768 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((-29068808136753502166283833140439833189703252266863147013281230624266713288766107958994497504063773568859518183625746630521 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-15181408999950574790888394220226731018045093729198725360680057321415794795077405177974874818656936010448613917 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-29068808136753502166283833140439833189703252266863147013281230624266713288766107958994497504063773568859518183625746630521 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 4)) + (((-15181408999950574790888394220226731018045093729198725360680057321415794795077405177974874818656936010448613917 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := sharp_tangent x 2 4 (t := (1103533201529 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-58394346637887085041923439988190938523786107847889629201916903147736214085894199660179492413123155358253 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ))], (-27988194102424166852657012208493855091905382192899082038149207127134635166466097486155269853097228202303009675295641 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ)⟩, (13109 / 32768 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((-27988194102424166852657012208493855091905382192899082038149207127134635166466097486155269853097228202303009675295641 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-58394346637887085041923439988190938523786107847889629201916903147736214085894199660179492413123155358253 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-27988194102424166852657012208493855091905382192899082038149207127134635166466097486155269853097228202303009675295641 / 2404907604760405225358828131112281116032698930082119547604265954848982041717359046106827774346003151904701415424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 4)) + (((-58394346637887085041923439988190938523786107847889629201916903147736214085894199660179492413123155358253 / 8749002899132047697490008908470485461412677723572849745703082425639811996797503692894052708092215296 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := sharp_tangent x 2 4 (t := (276173714121 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (108811993 / 16384 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-4517402586603003050792167311468875150099641716822490500451075235203594968688160129457361989399153 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ))], (-138525654299438102630622312049250186118007880486549001588458439206983378114464210806842274087557996316376753 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((-138525654299438102630622312049250186118007880486549001588458439206983378114464210806842274087557996316376753 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-4517402586603003050792167311468875150099641716822490500451075235203594968688160129457361989399153 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-138525654299438102630622312049250186118007880486549001588458439206983378114464210806842274087557996316376753 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 3 4)) + (((-4517402586603003050792167311468875150099641716822490500451075235203594968688160129457361989399153 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := sharp_tangent x 3 4 (t := (27316059741 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (1662961 / 16384 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparseFast [(32, (1 / 1 : ℚ)), (20, (750391829 / 34359738368 : ℚ)), (23, (-519 / 512 : ℚ))], (389453359251 / 17592186044416 : ℚ)⟩, (711467349 / 65536 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((389453359251 / 17592186044416 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(32, (1 / 1 : ℚ)), (20, (750391829 / 34359738368 : ℚ)), (23, (-519 / 512 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((389453359251 / 17592186044416 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((750391829 / 34359738368 : ℚ) : ℝ) * (coord x 0 0) + (((-519 / 512 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (28710421745 / 68719476736 : ℚ)), (25, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (711467349 / 65536 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (28710421745 / 68719476736 : ℚ)), (25, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((28710421745 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-67786374575 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (500143155 / 65536 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-67786374575 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-67786374575 / 68719476736 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (-215041711 / 8589934592 : ℚ)), (29, (-519 / 512 : ℚ))], (-111606648009 / 4398046511104 : ℚ)⟩, (208324249 / 32768 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((-111606648009 / 4398046511104 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(38, (1 / 1 : ℚ)), (20, (-215041711 / 8589934592 : ℚ)), (29, (-519 / 512 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-111606648009 / 4398046511104 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-215041711 / 8589934592 : ℚ) : ℝ) * (coord x 0 0) + (((-519 / 512 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (41403416995 / 68719476736 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (916791653 / 65536 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (41403416995 / 68719476736 : ℚ)), (31, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((41403416995 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (67524283725 / 68719476736 : ℚ)), (26, (750391829 / 34359738368 : ℚ))], (-50669670766317683025 / 2361183241434822606848 : ℚ)⟩, (48956289 / 4096 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((-50669670766317683025 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (67524283725 / 68719476736 : ℚ)), (26, (750391829 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-50669670766317683025 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((67524283725 / 68719476736 : ℚ) : ℝ) * (coord x 1 0) + (((750391829 / 34359738368 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (-528293875 / 17179869184 : ℚ)), (27, (7879114207 / 8589934592 : ℚ))], (4162487775983582125 / 147573952589676412928 : ℚ)⟩, (48956289 / 4096 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((4162487775983582125 / 147573952589676412928 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (-528293875 / 17179869184 : ℚ)), (27, (7879114207 / 8589934592 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((4162487775983582125 / 147573952589676412928 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-528293875 / 17179869184 : ℚ) : ℝ) * (coord x 1 1) + (((7879114207 / 8589934592 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (-33538055 / 68719476736 : ℚ)), (28, (28710421745 / 68719476736 : ℚ))], (962891703557005975 / 4722366482869645213696 : ℚ)⟩, (48956289 / 4096 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((962891703557005975 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (-33538055 / 68719476736 : ℚ)), (28, (28710421745 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((962891703557005975 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((-33538055 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((28710421745 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparseFast [(44, (1 / 1 : ℚ)), (23, (-215041711 / 8589934592 : ℚ)), (29, (750391829 / 34359738368 : ℚ))], (161365542828579419 / 295147905179352825856 : ℚ)⟩, (3903563 / 8192 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((161365542828579419 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(44, (1 / 1 : ℚ)), (23, (-215041711 / 8589934592 : ℚ)), (29, (750391829 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((161365542828579419 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((-215041711 / 8589934592 : ℚ) : ℝ) * (coord x 1 0) + (((750391829 / 34359738368 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparseFast [(45, (1 / 1 : ℚ)), (24, (-54835636275 / 68719476736 : ℚ)), (30, (7879114207 / 8589934592 : ℚ))], (432056240824237058925 / 590295810358705651712 : ℚ)⟩, (3903563 / 8192 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((432056240824237058925 / 590295810358705651712 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(45, (1 / 1 : ℚ)), (24, (-54835636275 / 68719476736 : ℚ)), (30, (7879114207 / 8589934592 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((432056240824237058925 / 590295810358705651712 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-54835636275 / 68719476736 : ℚ) : ℝ) * (coord x 1 1) + (((7879114207 / 8589934592 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparseFast [(46, (1 / 1 : ℚ)), (25, (41403416995 / 68719476736 : ℚ)), (31, (28710421745 / 68719476736 : ℚ))], (-1188709563610550556275 / 4722366482869645213696 : ℚ)⟩, (3903563 / 8192 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((-1188709563610550556275 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(46, (1 / 1 : ℚ)), (25, (41403416995 / 68719476736 : ℚ)), (31, (28710421745 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1188709563610550556275 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((41403416995 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((28710421745 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (8719894559 / 8589934592 : ℚ))], (0 / 1 : ℚ)⟩, (450695947 / 32768 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (8719894559 / 8589934592 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (((8719894559 / 8589934592 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-54835636275 / 68719476736 : ℚ)), (30, (-528293875 / 17179869184 : ℚ))], (-28969330775810315625 / 1180591620717411303424 : ℚ)⟩, (450695947 / 32768 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((-28969330775810315625 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-54835636275 / 68719476736 : ℚ)), (30, (-528293875 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-28969330775810315625 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-54835636275 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (((-528293875 / 17179869184 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (41403416995 / 68719476736 : ℚ)), (31, (-33538055 / 68719476736 : ℚ))], (1388590076366244725 / 4722366482869645213696 : ℚ)⟩, (450695947 / 32768 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((1388590076366244725 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (41403416995 / 68719476736 : ℚ)), (31, (-33538055 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((1388590076366244725 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((41403416995 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (((-33538055 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r35 : Term ℚ 50 := ⟨⟨sparseFast [(20, (-2111488 / 2111537 : ℚ)), (21, (0 / 1 : ℚ)), (22, (-14385 / 2111537 : ℚ))], (-1 / 1 : ℚ)⟩, (2553805 / 32768 : ℚ)⟩
private theorem r35_valid (x : Configuration) (_hx : Contains box x) :
    (r35.row.rhs : ℝ) ≤ dot (fun i => (r35.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(20, (-2111488 / 2111537 : ℚ)), (21, (0 / 1 : ℚ)), (22, (-14385 / 2111537 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((-2111488 / 2111537 : ℚ) : ℝ) * (coord x 0 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 1) + (((-14385 / 2111537 : ℚ) : ℝ) * (coord x 0 2) + (0)))
  have h := (support _hx 0).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

private def r36 : Term ℚ 50 := ⟨⟨sparseFast [(23, (384 / 11641 : ℚ)), (24, (10624 / 11641 : ℚ)), (25, (4743 / 11641 : ℚ))], (-1 / 1 : ℚ)⟩, (26848749 / 32768 : ℚ)⟩
private theorem r36_valid (x : Configuration) (_hx : Contains box x) :
    (r36.row.rhs : ℝ) ≤ dot (fun i => (r36.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(23, (384 / 11641 : ℚ)), (24, (10624 / 11641 : ℚ)), (25, (4743 / 11641 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((384 / 11641 : ℚ) : ℝ) * (coord x 1 0) + (((10624 / 11641 : ℚ) : ℝ) * (coord x 1 1) + (((4743 / 11641 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h := (support _hx 1).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

private def r37 : Term ℚ 50 := ⟨⟨sparseFast [(26, (-33024 / 33061 : ℚ)), (27, (1536 / 33061 : ℚ)), (28, (293 / 33061 : ℚ))], (67731749 / 67741989 : ℚ)⟩, (17125885 / 65536 : ℚ)⟩
private theorem r37_valid (x : Configuration) (_hx : Contains box x) :
    (r37.row.rhs : ℝ) ≤ dot (fun i => (r37.row.weights i : ℝ)) (values x) := by
  change ((67731749 / 67741989 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(26, (-33024 / 33061 : ℚ)), (27, (1536 / 33061 : ℚ)), (28, (293 / 33061 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((67731749 / 67741989 : ℚ) : ℝ) ≤ ((-33024 / 33061 : ℚ) : ℝ) * (coord x 2 0) + (((1536 / 33061 : ℚ) : ℝ) * (coord x 2 1) + (((293 / 33061 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have hq : ((1025 / 1024 : ℚ) : ℝ) ≤ ((normBounds (box 2)).1 : ℝ) :=
    Rat.cast_le.mpr (by decide +kernel)
  have h := support_lower _hx 2 (q := ((1025 / 1024 : ℚ) : ℝ)) (by norm_num) hq
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, halfDiagSq, box] at h ⊢
  linarith only [h]

private def r38 : Term ℚ 50 := ⟨⟨sparseFast [(29, (-16384 / 1309761 : ℚ)), (30, (-1046528 / 1309761 : ℚ)), (31, (787391 / 1309761 : ℚ))], (-1 / 1 : ℚ)⟩, (72421 / 4096 : ℚ)⟩
private theorem r38_valid (x : Configuration) (_hx : Contains box x) :
    (r38.row.rhs : ℝ) ≤ dot (fun i => (r38.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(29, (-16384 / 1309761 : ℚ)), (30, (-1046528 / 1309761 : ℚ)), (31, (787391 / 1309761 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((-16384 / 1309761 : ℚ) : ℝ) * (coord x 3 0) + (((-1046528 / 1309761 : ℚ) : ℝ) * (coord x 3 1) + (((787391 / 1309761 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h := (support _hx 3).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

private def terms : List (Term ℚ 50) := [r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38]
private theorem admissible (x : Configuration) (hx : Contains box x) :
    ∀ t ∈ terms, (t.row.rhs : ℝ) ≤ dot (fun i => (t.row.weights i : ℝ)) (values x) := by
  intro t ht
  simp only [terms, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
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

private def address : List (Fin 7 × Bool) := [(5, false), (4, false), (3, true), (3, true), (3, true), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (4, false), (6, true), (1, true), (2, true), (0, false), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (0, false), (5, false), (6, true), (6, true), (3, true), (1, true), (2, true), (4, false), (2, true), (5, false), (6, true), (1, true), (4, true), (6, true), (0, false), (3, true), (2, false), (5, false), (1, false)]
private def stage0 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 :=
  blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 5 false = stage1 :=
  blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 4 false = stage2 :=
  blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 3 true = stage3 :=
  blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 3 true = stage4 :=
  blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 3 true = stage5 :=
  blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage6_eq : child stage5 6 false = stage6 :=
  blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage7_eq : child stage6 5 false = stage7 :=
  blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage8_eq : child stage7 1 true = stage8 :=
  blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨68719476736/68719476736, 83751862272/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage9_eq : child stage8 2 false = stage9 :=
  blockEq_sound (by decide +kernel)
private def stage10 : Block := ![⟨68719476736/68719476736, 76235669504/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage10_eq : child stage9 0 false = stage10 :=
  blockEq_sound (by decide +kernel)
private def stage11 : Block := ![⟨68719476736/68719476736, 76235669504/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage11_eq : child stage10 5 false = stage11 :=
  blockEq_sound (by decide +kernel)
private def stage12 : Block := ![⟨68719476736/68719476736, 76235669504/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage12_eq : child stage11 4 false = stage12 :=
  blockEq_sound (by decide +kernel)
private def stage13 : Block := ![⟨68719476736/68719476736, 76235669504/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage13_eq : child stage12 6 true = stage13 :=
  blockEq_sound (by decide +kernel)
private def stage14 : Block := ![⟨68719476736/68719476736, 76235669504/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage14_eq : child stage13 1 true = stage14 :=
  blockEq_sound (by decide +kernel)
private def stage15 : Block := ![⟨68719476736/68719476736, 76235669504/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage15_eq : child stage14 2 true = stage15 :=
  blockEq_sound (by decide +kernel)
private def stage16 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage16_eq : child stage15 0 false = stage16 :=
  blockEq_sound (by decide +kernel)
private def stage17 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage17_eq : child stage16 3 true = stage17 :=
  blockEq_sound (by decide +kernel)
private def stage18 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage18_eq : child stage17 1 true = stage18 :=
  blockEq_sound (by decide +kernel)
private def stage19 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage19_eq : child stage18 2 false = stage19 :=
  blockEq_sound (by decide +kernel)
private def stage20 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩]
private theorem stage20_eq : child stage19 6 true = stage20 :=
  blockEq_sound (by decide +kernel)
private def stage21 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 30064771072/68719476736, 34359738368/68719476736⟩]
private theorem stage21_eq : child stage20 6 true = stage21 :=
  blockEq_sound (by decide +kernel)
private def stage22 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 32212254720/68719476736, 34359738368/68719476736⟩]
private theorem stage22_eq : child stage21 6 true = stage22 :=
  blockEq_sound (by decide +kernel)
private def stage23 : Block := ![⟨68719476736/68719476736, 72477573120/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 32212254720/68719476736, 34359738368/68719476736⟩]
private theorem stage23_eq : child stage22 4 false = stage23 :=
  blockEq_sound (by decide +kernel)
private def stage24 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, 32212254720/68719476736, 34359738368/68719476736⟩]
private theorem stage24_eq : child stage23 0 false = stage24 :=
  blockEq_sound (by decide +kernel)
private def stage25 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 32212254720/68719476736, 34359738368/68719476736⟩]
private theorem stage25_eq : child stage24 5 false = stage25 :=
  blockEq_sound (by decide +kernel)
private def stage26 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 33285996544/68719476736, 34359738368/68719476736⟩]
private theorem stage26_eq : child stage25 6 true = stage26 :=
  blockEq_sound (by decide +kernel)
private def stage27 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 33822867456/68719476736, 34359738368/68719476736⟩]
private theorem stage27_eq : child stage26 6 true = stage27 :=
  blockEq_sound (by decide +kernel)
private def stage28 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 33822867456/68719476736, 34359738368/68719476736⟩]
private theorem stage28_eq : child stage27 3 true = stage28 :=
  blockEq_sound (by decide +kernel)
private def stage29 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 33822867456/68719476736, 34359738368/68719476736⟩]
private theorem stage29_eq : child stage28 1 true = stage29 :=
  blockEq_sound (by decide +kernel)
private def stage30 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 33822867456/68719476736, 34359738368/68719476736⟩]
private theorem stage30_eq : child stage29 2 true = stage30 :=
  blockEq_sound (by decide +kernel)
private def stage31 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -47244640256/68719476736, -42949672960/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 33822867456/68719476736, 34359738368/68719476736⟩]
private theorem stage31_eq : child stage30 4 false = stage31 :=
  blockEq_sound (by decide +kernel)
private def stage32 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 33822867456/68719476736, 34359738368/68719476736⟩]
private theorem stage32_eq : child stage31 2 true = stage32 :=
  blockEq_sound (by decide +kernel)
private def stage33 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 33822867456/68719476736, 34359738368/68719476736⟩]
private theorem stage33_eq : child stage32 5 false = stage33 :=
  blockEq_sound (by decide +kernel)
private def stage34 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 34091302912/68719476736, 34359738368/68719476736⟩]
private theorem stage34_eq : child stage33 6 true = stage34 :=
  blockEq_sound (by decide +kernel)
private def stage35 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 34091302912/68719476736, 34359738368/68719476736⟩]
private theorem stage35_eq : child stage34 1 true = stage35 :=
  blockEq_sound (by decide +kernel)
private def stage36 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 2147483648/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 34091302912/68719476736, 34359738368/68719476736⟩]
private theorem stage36_eq : child stage35 4 true = stage36 :=
  blockEq_sound (by decide +kernel)
private def stage37 : Block := ![⟨68719476736/68719476736, 70598524928/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 2147483648/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 34225520640/68719476736, 34359738368/68719476736⟩]
private theorem stage37_eq : child stage36 6 true = stage37 :=
  blockEq_sound (by decide +kernel)
private def stage38 : Block := ![⟨68719476736/68719476736, 69659000832/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 2147483648/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 34225520640/68719476736, 34359738368/68719476736⟩]
private theorem stage38_eq : child stage37 0 false = stage38 :=
  blockEq_sound (by decide +kernel)
private def stage39 : Block := ![⟨68719476736/68719476736, 69659000832/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -45097156608/68719476736, -42949672960/68719476736⟩, ⟨-69793218560/68719476736, -68719476736/68719476736, 2147483648/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 34225520640/68719476736, 34359738368/68719476736⟩]
private theorem stage39_eq : child stage38 3 true = stage39 :=
  blockEq_sound (by decide +kernel)
private def stage40 : Block := ![⟨68719476736/68719476736, 69659000832/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -45097156608/68719476736, -44023414784/68719476736⟩, ⟨-69793218560/68719476736, -68719476736/68719476736, 2147483648/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 34225520640/68719476736, 34359738368/68719476736⟩]
private theorem stage40_eq : child stage39 2 false = stage40 :=
  blockEq_sound (by decide +kernel)
private def stage41 : Block := ![⟨68719476736/68719476736, 69659000832/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -45097156608/68719476736, -44023414784/68719476736⟩, ⟨-69793218560/68719476736, -68719476736/68719476736, 2147483648/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 34225520640/68719476736, 34359738368/68719476736⟩]
private theorem stage41_eq : child stage40 5 false = stage41 :=
  blockEq_sound (by decide +kernel)
private def stage42 : Block := ![⟨68719476736/68719476736, 69659000832/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, -1073741824/68719476736, -45097156608/68719476736, -44023414784/68719476736⟩, ⟨-69793218560/68719476736, -68719476736/68719476736, 2147483648/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 34225520640/68719476736, 34359738368/68719476736⟩]
private theorem stage42_eq : child stage41 1 false = stage42 :=
  blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq, stage20_eq, stage21_eq, stage22_eq, stage23_eq, stage24_eq, stage25_eq, stage26_eq, stage27_eq, stage28_eq, stage29_eq, stage30_eq, stage31_eq, stage32_eq, stage33_eq, stage34_eq, stage35_eq, stage36_eq, stage37_eq, stage38_eq, stage39_eq, stage40_eq, stage41_eq, stage42_eq] <;> rfl

theorem cert56 : StrictOnBlock .g10Sharp (boxAt [(5, false), (4, false), (3, true), (3, true), (3, true), (6, false), (5, false), (1, true), (2, false), (0, false), (5, false), (4, false), (6, true), (1, true), (2, true), (0, false), (3, true), (1, true), (2, false), (6, true), (6, true), (6, true), (4, false), (0, false), (5, false), (6, true), (6, true), (3, true), (1, true), (2, true), (4, false), (2, true), (5, false), (6, true), (1, true), (4, true), (6, true), (0, false), (3, true), (2, false), (5, false), (1, false)]) := by
  change StrictOnBlock .g10Sharp (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert56

end
end FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_1023020.DualReplacement
