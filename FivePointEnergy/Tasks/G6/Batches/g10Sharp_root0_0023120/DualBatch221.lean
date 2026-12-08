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

private def box : Block := ![⟨66840428544/68719476736, 67108864000/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-536870912/68719476736, 0/68719476736, -50465865728/68719476736, -49928994816/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 536870912/68719476736, 48318382080/68719476736, 49392123904/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(137009080397 / 68719476736 : ℚ), (209603185 / 68719476736 : ℚ), (138477535817 / 68719476736 : ℚ), (33407374151 / 17179869184 : ℚ), (67215181605 / 34359738368 : ℚ), (6557821201 / 17179869184 : ℚ), (11871424805 / 8589934592 : ℚ), (137370063433 / 68719476736 : ℚ), (65422840715 / 34359738368 : ℚ), (45468694785 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (68693074559 / 68719476736 : ℚ), (0 / 1 : ℚ), (-952364217 / 34359738368 : ℚ), (-702731727 / 68719476736 : ℚ), (-32784803493 / 34359738368 : ℚ), (-5308444379 / 17179869184 : ℚ), (-68684857353 / 68719476736 : ℚ), (0 / 1 : ℚ), (-3296636021 / 68719476736 : ℚ), (0 / 1 : ℚ), (64663947069 / 68719476736 : ℚ), (-23250781951 / 68719476736 : ℚ), (-24138889220210255343 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (16753726036158920325 / 2361183241434822606848 : ℚ), (-2359330166901672838377 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (3495761558958881925 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (4460677207567325181 / 590295810358705651712 : ℚ), (0 / 1 : ℚ), (-73744580321899548867 / 2361183241434822606848 : ℚ), (22057393202325930625 / 2361183241434822606848 : ℚ), (-504904524591025827 / 4722366482869645213696 : ℚ), (-533861732822113567131 / 590295810358705651712 : ℚ), (28145772947188310425 / 295147905179352825856 : ℚ), (-49349266463984327253 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (5872777846767484825 / 590295810358705651712 : ℚ)]
private def hi : Fin 50 → ℚ := ![(69308022833 / 34359738368 : ℚ), (115978779 / 17179869184 : ℚ), (70082215329 / 34359738368 : ℚ), (67089994939 / 34359738368 : ℚ), (140880978059 / 68719476736 : ℚ), (28813302829 / 68719476736 : ℚ), (24078110143 / 17179869184 : ℚ), (71966904583 / 34359738368 : ℚ), (133148311421 / 68719476736 : ℚ), (93639240303 / 68719476736 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (1062976 / 1 : ℚ), (34350077409 / 34359738368 : ℚ), (0 / 1 : ℚ), (-1629481797 / 68719476736 : ℚ), (0 / 1 : ℚ), (-4084628161 / 4294967296 : ℚ), (-10281628225 / 34359738368 : ℚ), (-68605251803 / 68719476736 : ℚ), (2249352519 / 68719476736 : ℚ), (-2145321025 / 68719476736 : ℚ), (718488301 / 68719476736 : ℚ), (16283816767 / 17179869184 : ℚ), (-2737482073 / 8589934592 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (5055572474494386243 / 590295810358705651712 : ℚ), (-4712705677242448179877 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (3139598182873660557 / 2361183241434822606848 : ℚ), (24680128756810892109 / 2361183241434822606848 : ℚ), (0 / 1 : ℚ), (22143212747401847367 / 2361183241434822606848 : ℚ), (48267028426422338631 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (17500008955286375959 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (-264128179199450810109 / 295147905179352825856 : ℚ), (123425482755140603429 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (36628044263785886073 / 1180591620717411303424 : ℚ), (76649365296083256971 / 4722366482869645213696 : ℚ)]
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

private def r0 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-229580644784821052007271050157548739803832364744601871113540757120066724560344340330508810396081269 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ))], (-27635725711231730270586994993963348904713001430310078089018681895974686557046438885805448866153413573392715241 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-27635725711231730270586994993963348904713001430310078089018681895974686557046438885805448866153413573392715241 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-229580644784821052007271050157548739803832364744601871113540757120066724560344340330508810396081269 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-27635725711231730270586994993963348904713001430310078089018681895974686557046438885805448866153413573392715241 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 1)) + (((-229580644784821052007271050157548739803832364744601871113540757120066724560344340330508810396081269 / 33374797436264220037422214158899251790667258161822699530422525122222183215322508594108782608384 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := sharp_tangent x 0 1 (t := (69308022833 / 34359738368 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (450813137 / 65536 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparseFast [(11, (1 / 1 : ℚ)), (1, (-819550867608879668009290391106757262413544181402281135076293868088088105245397186873549902830560781208098767 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-4624281806389900521678334423043876404283850030212918142506597720506428765936360480378994777159676015869590812377127985 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((-4624281806389900521678334423043876404283850030212918142506597720506428765936360480378994777159676015869590812377127985 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(11, (1 / 1 : ℚ)), (1, (-819550867608879668009290391106757262413544181402281135076293868088088105245397186873549902830560781208098767 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-4624281806389900521678334423043876404283850030212918142506597720506428765936360480378994777159676015869590812377127985 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 2)) + (((-819550867608879668009290391106757262413544181402281135076293868088088105245397186873549902830560781208098767 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 0 2) + (0))
  have h := sharp_tangent x 0 2 (t := (5642458339 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparseFast [(1, (1 / 1 : ℚ)), (35, (-2 / 1 : ℚ)), (36, (-2 / 1 : ℚ)), (37, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (45739 / 65536 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(1, (1 / 1 : ℚ)), (35, (-2 / 1 : ℚ)), (36, (-2 / 1 : ℚ)), (37, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (0))))
  have h := pair_eq x 0 2
  norm_num at *
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-16226874545931646466892775946064699688398079772763628405393283808258938341863893137309074780783354553893565407 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))], (-31386096677214928899338269415340897138560953523232511917314268963285610239312844755612546031752664962010953705073933706641 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((-31386096677214928899338269415340897138560953523232511917314268963285610239312844755612546031752664962010953705073933706641 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-16226874545931646466892775946064699688398079772763628405393283808258938341863893137309074780783354553893565407 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-31386096677214928899338269415340897138560953523232511917314268963285610239312844755612546031752664962010953705073933706641 / 2521728396569246669585858566409191283525103313309788586748690777871726193375821479130513040312634601011624191379636224 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 3)) + (((-16226874545931646466892775946064699688398079772763628405393283808258938341863893137309074780783354553893565407 / 2293498615990071511610820895302086940796564989168281123737588839386922876088484808070018553110125686554624 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := sharp_tangent x 0 3 (t := (1112880971059 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (463677825 / 65536 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-336972006807877806647906837976332091133843168036554526055487862698436818522769464632707586854563 / 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716032 : ℚ))], (-19397719256067360067906218578302736357677307765040685793320797373234868028626458453376465360058821699297785 / 2239744742177804210557442280568444278121645497234649534899989100963791871180160945380877493271607115776 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((-19397719256067360067906218578302736357677307765040685793320797373234868028626458453376465360058821699297785 / 2239744742177804210557442280568444278121645497234649534899989100963791871180160945380877493271607115776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-336972006807877806647906837976332091133843168036554526055487862698436818522769464632707586854563 / 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716032 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-19397719256067360067906218578302736357677307765040685793320797373234868028626458453376465360058821699297785 / 2239744742177804210557442280568444278121645497234649534899989100963791871180160945380877493271607115776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 0 4)) + (((-336972006807877806647906837976332091133843168036554526055487862698436818522769464632707586854563 / 65185151242703554760590262029100101153646988597309960020356494379340201592426774597868716032 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := sharp_tangent x 0 4 (t := (33407374151 / 17179869184 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (296183417 / 65536 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-8193098751735796890076546482850347655331414953845282621984283938347493112195475014749631710989113876872913182647 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-31627616101301314852335150244025180882858970334247424402625457229415474547720321061504169099219205231237734417917574470835425 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (29351 / 32768 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((-31627616101301314852335150244025180882858970334247424402625457229415474547720321061504169099219205231237734417917574470835425 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-8193098751735796890076546482850347655331414953845282621984283938347493112195475014749631710989113876872913182647 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-31627616101301314852335150244025180882858970334247424402625457229415474547720321061504169099219205231237734417917574470835425 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 2)) + (((-8193098751735796890076546482850347655331414953845282621984283938347493112195475014749631710989113876872913182647 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := sharp_tangent x 1 2 (t := (2221842574699 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-31979710503866183135913070865753626494240595401114506115314253297821353660033499502464969744979011189129271 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))], (-30969614066710512723927219901990221503950912732142303160573161324755676597319508029263819437533033504872488261247764449 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ)⟩, (3417 / 32768 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((-30969614066710512723927219901990221503950912732142303160573161324755676597319508029263819437533033504872488261247764449 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-31979710503866183135913070865753626494240595401114506115314253297821353660033499502464969744979011189129271 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-30969614066710512723927219901990221503950912732142303160573161324755676597319508029263819437533033504872488261247764449 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 2)) + (((-31979710503866183135913070865753626494240595401114506115314253297821353660033499502464969744979011189129271 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := sharp_tangent x 1 2 (t := (557073297387 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (458363163 / 65536 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-65506625009578244616283772702252851549469383473145037770646149607357519918461954310753890709178323489624963867 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-29182009511146997537525058874039556829181474505213615058522885760837173851955642715651661458139837074866411414234171235785 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((-29182009511146997537525058874039556829181474505213615058522885760837173851955642715651661458139837074866411414234171235785 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-65506625009578244616283772702252851549469383473145037770646149607357519918461954310753890709178323489624963867 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-29182009511146997537525058874039556829181474505213615058522885760837173851955642715651661458139837074866411414234171235785 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 3)) + (((-65506625009578244616283772702252851549469383473145037770646149607357519918461954310753890709178323489624963867 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := sharp_tangent x 1 3 (t := (437774683039 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (15163 / 65536 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-2739017298846317679315289301509000867458969331288555211397218079977558743894452426299070369349842684739529 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))], (-1537195278705507526494027319620457182940224679552226016316951289197245612030060520344247378359194397246752577720322017 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((-1537195278705507526494027319620457182940224679552226016316951289197245612030060520344247378359194397246752577720322017 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-2739017298846317679315289301509000867458969331288555211397218079977558743894452426299070369349842684739529 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1537195278705507526494027319620457182940224679552226016316951289197245612030060520344247378359194397246752577720322017 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 1 4)) + (((-2739017298846317679315289301509000867458969331288555211397218079977558743894452426299070369349842684739529 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := sharp_tangent x 1 4 (t := (380220854293 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (40072477 / 65536 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-31514801721066109959712520791438128171144228049047081871149012167525025581082076170707195922870851010756045 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))], (-30452114942349470181692443291870186963690451727802447091650854192159083048677841934882511515971885558409496970205278425 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ)⟩, (49497 / 65536 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((-30452114942349470181692443291870186963690451727802447091650854192159083048677841934882511515971885558409496970205278425 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-31514801721066109959712520791438128171144228049047081871149012167525025581082076170707195922870851010756045 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-30452114942349470181692443291870186963690451727802447091650854192159083048677841934882511515971885558409496970205278425 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 3)) + (((-31514801721066109959712520791438128171144228049047081871149012167525025581082076170707195922870851010756045 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sharp_tangent x 2 3 (t := (556043999465 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-8456521781415997061108443751557696063632962394713671321840487947075994454685315730472265426708479659681327007309 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-32800540644906204011328908273350315137994303633685501398325024851530456926834981204051402559050525921487253135166267317774809 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (16039 / 65536 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((-32800540644906204011328908273350315137994303633685501398325024851530456926834981204051402559050525921487253135166267317774809 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-8456521781415997061108443751557696063632962394713671321840487947075994454685315730472265426708479659681327007309 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-32800540644906204011328908273350315137994303633685501398325024851530456926834981204051402559050525921487253135166267317774809 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 3)) + (((-8456521781415997061108443751557696063632962394713671321840487947075994454685315730472265426708479659681327007309 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sharp_tangent x 2 3 (t := (2230739743593 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (463687971 / 65536 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-5300493195799228827582812058867440245981551097007498432879820950448966425504450679069944170473175335936977545289 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))], (-19100370567991590122584339600382762795488786935143661220838846316257640542811745738540134049577423263867517931485028994673889 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ)⟩, (7341 / 16384 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((-19100370567991590122584339600382762795488786935143661220838846316257640542811745738540134049577423263867517931485028994673889 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-5300493195799228827582812058867440245981551097007498432879820950448966425504450679069944170473175335936977545289 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-19100370567991590122584339600382762795488786935143661220838846316257640542811745738540134049577423263867517931485028994673889 / 2582249878086908589655919172003011874329705792829223512830659356540647622016841194629645353280137831435903171972747493376 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 4)) + (((-5300493195799228827582812058867440245981551097007498432879820950448966425504450679069944170473175335936977545289 / 1174271291386916613944740298394668513687841274454159935353645485766104512557304221731849499192384351515967488 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := sharp_tangent x 2 4 (t := (2100438792853 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-20388496795992987466867373702319072181546488349134774998846913397663004090472104930559420795970653034563003 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))], (-18392823008102468198211496244379365153381636263751229271244372078728580202998949089500335966347066054749875330029831305 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ)⟩, (9043 / 16384 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((-18392823008102468198211496244379365153381636263751229271244372078728580202998949089500335966347066054749875330029831305 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-20388496795992987466867373702319072181546488349134774998846913397663004090472104930559420795970653034563003 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-18392823008102468198211496244379365153381636263751229271244372078728580202998949089500335966347066054749875330029831305 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 2 4)) + (((-20388496795992987466867373702319072181546488349134774998846913397663004090472104930559420795970653034563003 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := sharp_tangent x 2 4 (t := (525685355711 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (297182577 / 65536 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-2479030301430096020693741052075819692430286157831711209265755881554998250581315002647562261437255368988427 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))], (-1341619492685798048665029954800244798811619698117702785809647933866509301608454861071754216558049136584552742824040169 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((-1341619492685798048665029954800244798811619698117702785809647933866509301608454861071754216558049136584552742824040169 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-2479030301430096020693741052075819692430286157831711209265755881554998250581315002647562261437255368988427 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1341619492685798048665029954800244798811619698117702785809647933866509301608454861071754216558049136584552742824040169 / 2462625387274654950767440006258975862817483704404090416746768337765357610718575663213391640930307227550414249394176 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sharpEnergy (chordBase x 3 4)) + (((-2479030301430096020693741052075819692430286157831711209265755881554998250581315002647562261437255368988427 / 4479489484355608421114884561136888556243290994469299069799978201927583742360321890761754986543214231552 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := sharp_tangent x 3 4 (t := (371855110479 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (36268805 / 65536 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-34350077409 / 34359738368 : ℚ))], (0 / 1 : ℚ)⟩, (450813137 / 32768 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-34350077409 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-34350077409 / 34359738368 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (5308444379 / 17179869184 : ℚ)), (25, (952364217 / 34359738368 : ℚ))], (-5055572474494386243 / 590295810358705651712 : ℚ)⟩, (450813137 / 32768 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((-5055572474494386243 / 590295810358705651712 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (5308444379 / 17179869184 : ℚ)), (25, (952364217 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-5055572474494386243 / 590295810358705651712 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((5308444379 / 17179869184 : ℚ) : ℝ) * (coord x 0 2) + (((952364217 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparseFast [(35, (1 / 1 : ℚ)), (20, (68684857353 / 68719476736 : ℚ)), (26, (-68693074559 / 68719476736 : ℚ))], (4718174027223908382327 / 4722366482869645213696 : ℚ)⟩, (45739 / 32768 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((4718174027223908382327 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(35, (1 / 1 : ℚ)), (20, (68684857353 / 68719476736 : ℚ)), (26, (-68693074559 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((4718174027223908382327 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 2 0) + (((68684857353 / 68719476736 : ℚ) : ℝ) * (coord x 0 0) + (((-68693074559 / 68719476736 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparseFast [(37, (1 / 1 : ℚ)), (22, (3296636021 / 68719476736 : ℚ)), (28, (952364217 / 34359738368 : ℚ))], (-3139598182873660557 / 2361183241434822606848 : ℚ)⟩, (45739 / 32768 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((-3139598182873660557 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(37, (1 / 1 : ℚ)), (22, (3296636021 / 68719476736 : ℚ)), (28, (952364217 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-3139598182873660557 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 2 2) + (((3296636021 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((952364217 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-68693074559 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (463677825 / 32768 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-68693074559 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-68693074559 / 68719476736 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (23250781951 / 68719476736 : ℚ)), (31, (952364217 / 34359738368 : ℚ))], (-22143212747401847367 / 2361183241434822606848 : ℚ)⟩, (463677825 / 32768 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((-22143212747401847367 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (23250781951 / 68719476736 : ℚ)), (31, (952364217 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-22143212747401847367 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((23250781951 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((952364217 / 34359738368 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (68605251803 / 68719476736 : ℚ)), (26, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (112845575 / 8192 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (68605251803 / 68719476736 : ℚ)), (26, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((68605251803 / 68719476736 : ℚ) : ℝ) * (coord x 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (32784803493 / 34359738368 : ℚ))], (0 / 1 : ℚ)⟩, (288026611 / 65536 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (32784803493 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 1) + (((32784803493 / 34359738368 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (-2249352519 / 68719476736 : ℚ)), (27, (4084628161 / 4294967296 : ℚ))], (9187768643123687559 / 295147905179352825856 : ℚ)⟩, (314349857 / 32768 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((9187768643123687559 / 295147905179352825856 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (-2249352519 / 68719476736 : ℚ)), (27, (4084628161 / 4294967296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((9187768643123687559 / 295147905179352825856 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2249352519 / 68719476736 : ℚ) : ℝ) * (coord x 1 1) + (((4084628161 / 4294967296 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (3296636021 / 68719476736 : ℚ)), (28, (5308444379 / 17179869184 : ℚ))], (-17500008955286375959 / 1180591620717411303424 : ℚ)⟩, (916726325 / 65536 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((-17500008955286375959 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (3296636021 / 68719476736 : ℚ)), (28, (5308444379 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-17500008955286375959 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((3296636021 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((5308444379 / 17179869184 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparseFast [(44, (1 / 1 : ℚ)), (23, (-718488301 / 68719476736 : ℚ)), (29, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (30327 / 65536 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(44, (1 / 1 : ℚ)), (23, (-718488301 / 68719476736 : ℚ)), (29, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((-718488301 / 68719476736 : ℚ) : ℝ) * (coord x 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparseFast [(45, (1 / 1 : ℚ)), (24, (-16283816767 / 17179869184 : ℚ)), (30, (4084628161 / 4294967296 : ℚ))], (66513336535052175487 / 73786976294838206464 : ℚ)⟩, (30327 / 65536 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((66513336535052175487 / 73786976294838206464 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(45, (1 / 1 : ℚ)), (24, (-16283816767 / 17179869184 : ℚ)), (30, (4084628161 / 4294967296 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((66513336535052175487 / 73786976294838206464 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-16283816767 / 17179869184 : ℚ) : ℝ) * (coord x 1 1) + (((4084628161 / 4294967296 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r35 : Term ℚ 50 := ⟨⟨sparseFast [(46, (1 / 1 : ℚ)), (25, (23250781951 / 68719476736 : ℚ)), (31, (5308444379 / 17179869184 : ℚ))], (-123425482755140603429 / 1180591620717411303424 : ℚ)⟩, (30327 / 65536 : ℚ)⟩
private theorem r35_valid (x : Configuration) (_hx : Contains box x) :
    (r35.row.rhs : ℝ) ≤ dot (fun i => (r35.row.weights i : ℝ)) (values x) := by
  change ((-123425482755140603429 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(46, (1 / 1 : ℚ)), (25, (23250781951 / 68719476736 : ℚ)), (31, (5308444379 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-123425482755140603429 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((23250781951 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((5308444379 / 17179869184 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r36 : Term ℚ 50 := ⟨⟨sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (68684857353 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (463687971 / 32768 : ℚ)⟩
private theorem r36_valid (x : Configuration) (_hx : Contains box x) :
    (r36.row.rhs : ℝ) ≤ dot (fun i => (r36.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (68684857353 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (((68684857353 / 68719476736 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r37 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-64663947069 / 68719476736 : ℚ)), (30, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (463687971 / 32768 : ℚ)⟩
private theorem r37_valid (x : Configuration) (_hx : Contains box x) :
    (r37.row.rhs : ℝ) ≤ dot (fun i => (r37.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-64663947069 / 68719476736 : ℚ)), (30, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-64663947069 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r38 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (23250781951 / 68719476736 : ℚ)), (31, (3296636021 / 68719476736 : ℚ))], (-76649365296083256971 / 4722366482869645213696 : ℚ)⟩, (98728373 / 8192 : ℚ)⟩
private theorem r38_valid (x : Configuration) (_hx : Contains box x) :
    (r38.row.rhs : ℝ) ≤ dot (fun i => (r38.row.weights i : ℝ)) (values x) := by
  change ((-76649365296083256971 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (23250781951 / 68719476736 : ℚ)), (31, (3296636021 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-76649365296083256971 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((23250781951 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (((3296636021 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r39 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (2737482073 / 8589934592 : ℚ)), (31, (2145321025 / 68719476736 : ℚ))], (-5872777846767484825 / 590295810358705651712 : ℚ)⟩, (68774479 / 32768 : ℚ)⟩
private theorem r39_valid (x : Configuration) (_hx : Contains box x) :
    (r39.row.rhs : ℝ) ≤ dot (fun i => (r39.row.weights i : ℝ)) (values x) := by
  change ((-5872777846767484825 / 590295810358705651712 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (2737482073 / 8589934592 : ℚ)), (31, (2145321025 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-5872777846767484825 / 590295810358705651712 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((2737482073 / 8589934592 : ℚ) : ℝ) * (coord x 2 2) + (((2145321025 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r40 : Term ℚ 50 := ⟨⟨sparseFast [(20, (-510976 / 511145 : ℚ)), (21, (0 / 1 : ℚ)), (22, (13143 / 511145 : ℚ))], (-1 / 1 : ℚ)⟩, (45731 / 32768 : ℚ)⟩
private theorem r40_valid (x : Configuration) (_hx : Contains box x) :
    (r40.row.rhs : ℝ) ≤ dot (fun i => (r40.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(20, (-510976 / 511145 : ℚ)), (21, (0 / 1 : ℚ)), (22, (13143 / 511145 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((-510976 / 511145 : ℚ) : ℝ) * (coord x 0 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 1) + (((13143 / 511145 : ℚ) : ℝ) * (coord x 0 2) + (0)))
  have h := (support _hx 0).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

private def r41 : Term ℚ 50 := ⟨⟨sparseFast [(23, (256 / 50253 : ℚ)), (24, (47872 / 50253 : ℚ)), (25, (15283 / 50253 : ℚ))], (-1 / 1 : ℚ)⟩, (21570007 / 65536 : ℚ)⟩
private theorem r41_valid (x : Configuration) (_hx : Contains box x) :
    (r41.row.rhs : ℝ) ≤ dot (fun i => (r41.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(23, (256 / 50253 : ℚ)), (24, (47872 / 50253 : ℚ)), (25, (15283 / 50253 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((256 / 50253 : ℚ) : ℝ) * (coord x 1 0) + (((47872 / 50253 : ℚ) : ℝ) * (coord x 1 1) + (((15283 / 50253 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h := (support _hx 1).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

private def r42 : Term ℚ 50 := ⟨⟨sparseFast [(5, (1 / 1 : ℚ)), (23, (-7878287 / 34359738368 : ℚ)), (29, (-7878287 / 34359738368 : ℚ)), (24, (1124443425 / 68719476736 : ℚ)), (30, (1124443425 / 68719476736 : ℚ)), (25, (86947672501 / 68719476736 : ℚ)), (31, (86947672501 / 68719476736 : ℚ))], (-3780581187313400771551 / 9444732965739290427392 : ℚ)⟩, (3640757 / 65536 : ℚ)⟩
private theorem r42_valid (x : Configuration) (_hx : Contains box x) :
    (r42.row.rhs : ℝ) ≤ dot (fun i => (r42.row.weights i : ℝ)) (values x) := by
  change ((-3780581187313400771551 / 9444732965739290427392 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(5, (1 / 1 : ℚ)), (23, (-7878287 / 34359738368 : ℚ)), (29, (-7878287 / 34359738368 : ℚ)), (24, (1124443425 / 68719476736 : ℚ)), (30, (1124443425 / 68719476736 : ℚ)), (25, (86947672501 / 68719476736 : ℚ)), (31, (86947672501 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-3780581187313400771551 / 9444732965739290427392 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((-7878287 / 34359738368 : ℚ) : ℝ) * (coord x 1 0) + (((-7878287 / 34359738368 : ℚ) : ℝ) * (coord x 3 0) + (((1124443425 / 68719476736 : ℚ) : ℝ) * (coord x 1 1) + (((1124443425 / 68719476736 : ℚ) : ℝ) * (coord x 3 1) + (((86947672501 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((86947672501 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))))))
  have h := PairSquare.tangent x 1 3 (7878287 / 68719476736 : ℝ) (-1124443425 / 137438953472 : ℝ) (-86947672501 / 137438953472 : ℝ)
  norm_num at h ⊢
  linarith only [h]

private def r43 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (26, (136571620855 / 68719476736 : ℚ)), (29, (136571620855 / 68719476736 : ℚ)), (27, (-1031629427 / 536870912 : ℚ)), (30, (-1031629427 / 536870912 : ℚ)), (28, (50592595581 / 68719476736 : ℚ)), (31, (50592595581 / 68719476736 : ℚ))], (-19324121153244283340461 / 9444732965739290427392 : ℚ)⟩, (11503 / 16384 : ℚ)⟩
private theorem r43_valid (x : Configuration) (_hx : Contains box x) :
    (r43.row.rhs : ℝ) ≤ dot (fun i => (r43.row.weights i : ℝ)) (values x) := by
  change ((-19324121153244283340461 / 9444732965739290427392 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (26, (136571620855 / 68719476736 : ℚ)), (29, (136571620855 / 68719476736 : ℚ)), (27, (-1031629427 / 536870912 : ℚ)), (30, (-1031629427 / 536870912 : ℚ)), (28, (50592595581 / 68719476736 : ℚ)), (31, (50592595581 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-19324121153244283340461 / 9444732965739290427392 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((136571620855 / 68719476736 : ℚ) : ℝ) * (coord x 2 0) + (((136571620855 / 68719476736 : ℚ) : ℝ) * (coord x 3 0) + (((-1031629427 / 536870912 : ℚ) : ℝ) * (coord x 2 1) + (((-1031629427 / 536870912 : ℚ) : ℝ) * (coord x 3 1) + (((50592595581 / 68719476736 : ℚ) : ℝ) * (coord x 2 2) + (((50592595581 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))))))
  have h := PairSquare.tangent x 2 3 (-136571620855 / 137438953472 : ℝ) (1031629427 / 1073741824 : ℝ) (-50592595581 / 137438953472 : ℝ)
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

private def address : List (Fin 7 × Bool) := [(5, false), (0, true), (5, false), (5, false), (4, false), (0, true), (5, false), (3, false), (6, true), (4, false), (4, false), (1, true), (0, true), (3, false), (2, false), (1, true), (6, false), (3, false), (3, false), (0, true), (1, true), (2, true), (6, true), (2, false), (1, true), (3, true), (6, true), (2, false), (0, true), (1, true), (5, false), (4, false), (0, false), (6, false), (2, false), (1, true), (5, false), (4, false), (3, false), (0, false), (0, true), (1, true), (2, true), (6, true), (5, false), (2, false)]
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
private def stage23 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩]
private theorem stage23_eq : child stage22 6 true = stage23 :=
  blockEq_sound (by decide +kernel)
private def stage24 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩]
private theorem stage24_eq : child stage23 2 false = stage24 :=
  blockEq_sound (by decide +kernel)
private def stage25 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-68719476736/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩]
private theorem stage25_eq : child stage24 1 true = stage25 :=
  blockEq_sound (by decide +kernel)
private def stage26 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 42949672960/68719476736, 51539607552/68719476736⟩]
private theorem stage26_eq : child stage25 3 true = stage26 :=
  blockEq_sound (by decide +kernel)
private def stage27 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -42949672960/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 47244640256/68719476736, 51539607552/68719476736⟩]
private theorem stage27_eq : child stage26 6 true = stage27 :=
  blockEq_sound (by decide +kernel)
private def stage28 : Block := ![⟨64424509440/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 47244640256/68719476736, 51539607552/68719476736⟩]
private theorem stage28_eq : child stage27 2 false = stage28 :=
  blockEq_sound (by decide +kernel)
private def stage29 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 47244640256/68719476736, 51539607552/68719476736⟩]
private theorem stage29_eq : child stage28 0 true = stage29 :=
  blockEq_sound (by decide +kernel)
private def stage30 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, 47244640256/68719476736, 51539607552/68719476736⟩]
private theorem stage30_eq : child stage29 1 true = stage30 :=
  blockEq_sound (by decide +kernel)
private def stage31 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 47244640256/68719476736, 51539607552/68719476736⟩]
private theorem stage31_eq : child stage30 5 false = stage31 :=
  blockEq_sound (by decide +kernel)
private def stage32 : Block := ![⟨66571993088/68719476736, 68719476736/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 47244640256/68719476736, 51539607552/68719476736⟩]
private theorem stage32_eq : child stage31 4 false = stage32 :=
  blockEq_sound (by decide +kernel)
private def stage33 : Block := ![⟨66571993088/68719476736, 67645734912/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 47244640256/68719476736, 51539607552/68719476736⟩]
private theorem stage33_eq : child stage32 0 false = stage33 :=
  blockEq_sound (by decide +kernel)
private def stage34 : Block := ![⟨66571993088/68719476736, 67645734912/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -51539607552/68719476736, -47244640256/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 47244640256/68719476736, 49392123904/68719476736⟩]
private theorem stage34_eq : child stage33 6 false = stage34 :=
  blockEq_sound (by decide +kernel)
private def stage35 : Block := ![⟨66571993088/68719476736, 67645734912/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-2147483648/68719476736, 0/68719476736, -51539607552/68719476736, -49392123904/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 47244640256/68719476736, 49392123904/68719476736⟩]
private theorem stage35_eq : child stage34 2 false = stage35 :=
  blockEq_sound (by decide +kernel)
private def stage36 : Block := ![⟨66571993088/68719476736, 67645734912/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, -51539607552/68719476736, -49392123904/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 2147483648/68719476736, 47244640256/68719476736, 49392123904/68719476736⟩]
private theorem stage36_eq : child stage35 1 true = stage36 :=
  blockEq_sound (by decide +kernel)
private def stage37 : Block := ![⟨66571993088/68719476736, 67645734912/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, -51539607552/68719476736, -49392123904/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 47244640256/68719476736, 49392123904/68719476736⟩]
private theorem stage37_eq : child stage36 5 false = stage37 :=
  blockEq_sound (by decide +kernel)
private def stage38 : Block := ![⟨66571993088/68719476736, 67645734912/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, -51539607552/68719476736, -49392123904/68719476736⟩, ⟨-66571993088/68719476736, -64424509440/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 47244640256/68719476736, 49392123904/68719476736⟩]
private theorem stage38_eq : child stage37 4 false = stage38 :=
  blockEq_sound (by decide +kernel)
private def stage39 : Block := ![⟨66571993088/68719476736, 67645734912/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, -51539607552/68719476736, -49392123904/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 47244640256/68719476736, 49392123904/68719476736⟩]
private theorem stage39_eq : child stage38 3 false = stage39 :=
  blockEq_sound (by decide +kernel)
private def stage40 : Block := ![⟨66571993088/68719476736, 67108864000/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, -51539607552/68719476736, -49392123904/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 47244640256/68719476736, 49392123904/68719476736⟩]
private theorem stage40_eq : child stage39 0 false = stage40 :=
  blockEq_sound (by decide +kernel)
private def stage41 : Block := ![⟨66840428544/68719476736, 67108864000/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-1073741824/68719476736, 0/68719476736, -51539607552/68719476736, -49392123904/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 47244640256/68719476736, 49392123904/68719476736⟩]
private theorem stage41_eq : child stage40 0 true = stage41 :=
  blockEq_sound (by decide +kernel)
private def stage42 : Block := ![⟨66840428544/68719476736, 67108864000/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-536870912/68719476736, 0/68719476736, -51539607552/68719476736, -49392123904/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 47244640256/68719476736, 49392123904/68719476736⟩]
private theorem stage42_eq : child stage41 1 true = stage42 :=
  blockEq_sound (by decide +kernel)
private def stage43 : Block := ![⟨66840428544/68719476736, 67108864000/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-536870912/68719476736, 0/68719476736, -50465865728/68719476736, -49392123904/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 47244640256/68719476736, 49392123904/68719476736⟩]
private theorem stage43_eq : child stage42 2 true = stage43 :=
  blockEq_sound (by decide +kernel)
private def stage44 : Block := ![⟨66840428544/68719476736, 67108864000/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-536870912/68719476736, 0/68719476736, -50465865728/68719476736, -49392123904/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 1073741824/68719476736, 48318382080/68719476736, 49392123904/68719476736⟩]
private theorem stage44_eq : child stage43 6 true = stage44 :=
  blockEq_sound (by decide +kernel)
private def stage45 : Block := ![⟨66840428544/68719476736, 67108864000/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-536870912/68719476736, 0/68719476736, -50465865728/68719476736, -49392123904/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 536870912/68719476736, 48318382080/68719476736, 49392123904/68719476736⟩]
private theorem stage45_eq : child stage44 5 false = stage45 :=
  blockEq_sound (by decide +kernel)
private def stage46 : Block := ![⟨66840428544/68719476736, 67108864000/68719476736, 0/68719476736, 0/68719476736⟩, ⟨-536870912/68719476736, 0/68719476736, -50465865728/68719476736, -49928994816/68719476736⟩, ⟨-66571993088/68719476736, -65498251264/68719476736, 0/68719476736, 2147483648/68719476736⟩, ⟨0/68719476736, 536870912/68719476736, 48318382080/68719476736, 49392123904/68719476736⟩]
private theorem stage46_eq : child stage45 2 false = stage46 :=
  blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq, stage20_eq, stage21_eq, stage22_eq, stage23_eq, stage24_eq, stage25_eq, stage26_eq, stage27_eq, stage28_eq, stage29_eq, stage30_eq, stage31_eq, stage32_eq, stage33_eq, stage34_eq, stage35_eq, stage36_eq, stage37_eq, stage38_eq, stage39_eq, stage40_eq, stage41_eq, stage42_eq, stage43_eq, stage44_eq, stage45_eq, stage46_eq] <;> rfl

theorem cert221 : StrictOnBlock .g10Sharp (boxAt [(5, false), (0, true), (5, false), (5, false), (4, false), (0, true), (5, false), (3, false), (6, true), (4, false), (4, false), (1, true), (0, true), (3, false), (2, false), (1, true), (6, false), (3, false), (3, false), (0, true), (1, true), (2, true), (6, true), (2, false), (1, true), (3, true), (6, true), (2, false), (0, true), (1, true), (5, false), (4, false), (0, false), (6, false), (2, false), (1, true), (5, false), (4, false), (3, false), (0, false), (0, true), (1, true), (2, true), (6, true), (5, false), (2, false)]) := by
  change StrictOnBlock .g10Sharp (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert221

end
end FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023120.DualReplacement
