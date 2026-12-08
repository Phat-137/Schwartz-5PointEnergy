module

public import FivePointEnergy.Tasks.G6.GeometryDual.Sharp
public import FivePointEnergy.Tasks.G6.GeometryDual.PowerIntervals
import FivePointEnergy.Tasks.G6.GeometryDual.BlockEquality
import FivePointEnergy.Tasks.G6.GeometryDual.SparseRows
public import FivePointEnergy.Tasks.G6.Batches.g6_root0_1133031.Base
import all FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.NormNum

@[expose] public section
open FivePointEnergy FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6
open FivePointEnergy.G6.GeometryDual FivePointEnergy.G6.GeometryDual.Cubic FivePointEnergy.G6.GeometryDual.Sharp
open FivePointEnergy.G6.GeometryDual.Power
open FivePointEnergy.Tasks.G6.Batches.g4_root0_0022020.PairInterval (normBounds)
open FivePointEnergy.Tasks.G6.Batches.g6_root0_1133031 (checkedRoot boxAt)
open FivePointEnergy.Tasks.G6.PairBatches.BinaryMomentReplay (child subBox)

namespace FivePointEnergy.Tasks.G6.Batches.g6_root0_1133031.DualReplacement
noncomputable section
set_option Elab.async false
set_option maxRecDepth 4096
set_option maxHeartbeats 3200000

private def box : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -38654705664/68719476736, -34359738368/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 30064771072/68719476736, 34359738368/68719476736⟩]
private def lo : Fin 50 → ℚ := ![(130655731967 / 68719476736 : ℚ), (0 / 1 : ℚ), (114158274135 / 68719476736 : ℚ), (2 / 1 : ℚ), (113295319309 / 68719476736 : ℚ), (84140859875 / 68719476736 : ℚ), (13743895347 / 17179869184 : ℚ), (67199354251 / 34359738368 : ℚ), (2 / 1 : ℚ), (22080356459 / 34359738368 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (63066792149 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-14681906009 / 17179869184 : ℚ), (-20615843021 / 34359738368 : ℚ), (-33 / 32 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-7186350509 / 68719476736 : ℚ), (25152226779 / 34359738368 : ℚ), (-46639120277 / 68719476736 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-116534858092818217327 / 2361183241434822606848 : ℚ), (-4587 / 4096 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-998902720751 / 8796093022208 : ℚ), (0 / 1 : ℚ), (-263636236341037070599 / 4722366482869645213696 : ℚ), (-226067811321 / 2199023255552 : ℚ), (-62935385490607501369 / 1180591620717411303424 : ℚ), (-46175241482761830979 / 2361183241434822606848 : ℚ), (-49230379725914676133 / 4722366482869645213696 : ℚ), (-807146318743427666501 / 1180591620717411303424 : ℚ), (361626775805748823599 / 1180591620717411303424 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-104462021715063817723 / 4722366482869645213696 : ℚ)]
private def hi : Fin 50 → ℚ := ![(19039683683 / 8589934592 : ℚ), (3946239293 / 17179869184 : ℚ), (2 / 1 : ℚ), (74372161323 / 34359738368 : ℚ), (2 / 1 : ℚ), (113169510823 / 68719476736 : ℚ), (66686356123 / 68719476736 : ℚ), (159119353463 / 68719476736 : ℚ), (141918541469 / 68719476736 : ℚ), (55660635363 / 68719476736 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (4096 / 1 : ℚ), (139 / 128 : ℚ), (0 / 1 : ℚ), (5652684587 / 68719476736 : ℚ), (6850539737 / 68719476736 : ℚ), (-54804317895 / 68719476736 : ℚ), (-17688149337 / 34359738368 : ℚ), (-66479682737 / 68719476736 : ℚ), (4286595041 / 68719476736 : ℚ), (2239793999 / 68719476736 : ℚ), (0 / 1 : ℚ), (54975581389 / 68719476736 : ℚ), (-20444579527 / 34359738368 : ℚ), (952225023443 / 8796093022208 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-4192660333305842431813 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (12660849016202393413 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (0 / 1 : ℚ), (-1378450632163447910205 / 2361183241434822606848 : ℚ), (961504782268170036817 / 2361183241434822606848 : ℚ), (237149566797 / 2199023255552 : ℚ), (235658054558179291949 / 4722366482869645213696 : ℚ), (0 / 1 : ℚ)]
private def objective : Fin 50 → ℚ := sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)]
private abbrev values := PowerIntervals.values 6

private theorem bounds_checked : PowerIntervals.check 6 box lo hi = true := by
  decide +kernel

private theorem valueBounds (x : Configuration) (hx : Contains box x) (i : Fin 50) :
    (lo i : ℝ) ≤ values x i ∧ values x i ≤ (hi i : ℝ) :=
  PowerIntervals.check_sound hx bounds_checked i

private def r0 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-154187898824307452980340295024764019905893290637546755872959671 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))], (-565047355748714631437334598963457015273095428415512266162008012338619105245 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ)⟩, (64661 / 65536 : ℚ)⟩
private theorem r0_valid (x : Configuration) (_hx : Contains box x) :
    (r0.row.rhs : ℝ) ≤ dot (fun i => (r0.row.weights i : ℝ)) (values x) := by
  change ((-565047355748714631437334598963457015273095428415512266162008012338619105245 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-154187898824307452980340295024764019905893290637546755872959671 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-565047355748714631437334598963457015273095428415512266162008012338619105245 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 0 1)) + (((-154187898824307452980340295024764019905893290637546755872959671 / 803469022129495137770981046170581301261101496891396417650688 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := sextic_tangent x 0 1 (t := (2198800398957 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r1 : Term ℚ 50 := ⟨⟨sparseFast [(10, (1 / 1 : ℚ)), (0, (-5060438323965762081660312675115220088582740847972953639789721 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))], (-9363759743522262551493100245073331332089043230200866878513482862473824445 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ)⟩, (875 / 65536 : ℚ)⟩
private theorem r1_valid (x : Configuration) (_hx : Contains box x) :
    (r1.row.rhs : ℝ) ≤ dot (fun i => (r1.row.weights i : ℝ)) (values x) := by
  change ((-9363759743522262551493100245073331332089043230200866878513482862473824445 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(10, (1 / 1 : ℚ)), (0, (-5060438323965762081660312675115220088582740847972953639789721 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-9363759743522262551493100245073331332089043230200866878513482862473824445 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 0 1)) + (((-5060438323965762081660312675115220088582740847972953639789721 / 25108406941546723055343157692830665664409421777856138051584 : ℚ) : ℝ) * (chordBase x 0 1) + (0))
  have h := sextic_tangent x 0 1 (t := (1110231068227 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r2 : Term ℚ 50 := ⟨⟨sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (12584971 / 65536 : ℚ)⟩
private theorem r2_valid (x : Configuration) (_hx : Contains box x) :
    (r2.row.rhs : ℝ) ≤ dot (fun i => (r2.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(0, (1 / 1 : ℚ)), (32, (-2 / 1 : ℚ)), (33, (-2 / 1 : ℚ)), (34, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (0))))
  have h := pair_eq x 0 1
  norm_num at *
  linarith only [h]

private def r3 : Term ℚ 50 := ⟨⟨sparseFast [(12, (1 / 1 : ℚ)), (2, (-4331602919141825874181374723184723949445950144131246151538597 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))], (-7769675196548580480874018668403260897847688020309799658942254947375666805 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r3_valid (x : Configuration) (_hx : Contains box x) :
    (r3.row.rhs : ℝ) ≤ dot (fun i => (r3.row.weights i : ℝ)) (values x) := by
  change ((-7769675196548580480874018668403260897847688020309799658942254947375666805 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(12, (1 / 1 : ℚ)), (2, (-4331602919141825874181374723184723949445950144131246151538597 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-7769675196548580480874018668403260897847688020309799658942254947375666805 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 0 3)) + (((-4331602919141825874181374723184723949445950144131246151538597 / 25108406941546723055343157692830665664409421777856138051584 : ℚ) : ℝ) * (chordBase x 0 3) + (0))
  have h := sextic_tangent x 0 3 (t := (1076230948439 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r4 : Term ℚ 50 := ⟨⟨sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (11306011 / 65536 : ℚ)⟩
private theorem r4_valid (x : Configuration) (_hx : Contains box x) :
    (r4.row.rhs : ℝ) ≤ dot (fun i => (r4.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(2, (1 / 1 : ℚ)), (38, (-2 / 1 : ℚ)), (39, (-2 / 1 : ℚ)), (40, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (0))))
  have h := pair_eq x 0 3
  norm_num at *
  linarith only [h]

private def r5 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-158556429845073467764284655580576436996583575149522431640625 / 784637716923335095479473677900958302012794430558004314112 : ℚ))], (-146772647706348219345037759647484147078729870297739295618083936767578125 / 431359146674410236714672241392314090778194310760649159697657763987456 : ℚ)⟩, (20135 / 65536 : ℚ)⟩
private theorem r5_valid (x : Configuration) (_hx : Contains box x) :
    (r5.row.rhs : ℝ) ≤ dot (fun i => (r5.row.weights i : ℝ)) (values x) := by
  change ((-146772647706348219345037759647484147078729870297739295618083936767578125 / 431359146674410236714672241392314090778194310760649159697657763987456 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-158556429845073467764284655580576436996583575149522431640625 / 784637716923335095479473677900958302012794430558004314112 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-146772647706348219345037759647484147078729870297739295618083936767578125 / 431359146674410236714672241392314090778194310760649159697657763987456 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 0 4)) + (((-158556429845073467764284655580576436996583575149522431640625 / 784637716923335095479473677900958302012794430558004314112 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := sextic_tangent x 0 4 (t := (555408498475 / 274877906944 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r6 : Term ℚ 50 := ⟨⟨sparseFast [(13, (1 / 1 : ℚ)), (3, (-5204223324501268038692781096197116828562983354768898881354371 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))], (-9683929262922263560853343173753414645605495752409107373829783562688247045 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ)⟩, (45401 / 65536 : ℚ)⟩
private theorem r6_valid (x : Configuration) (_hx : Contains box x) :
    (r6.row.rhs : ℝ) ≤ dot (fun i => (r6.row.weights i : ℝ)) (values x) := by
  change ((-9683929262922263560853343173753414645605495752409107373829783562688247045 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(13, (1 / 1 : ℚ)), (3, (-5204223324501268038692781096197116828562983354768898881354371 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-9683929262922263560853343173753414645605495752409107373829783562688247045 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 0 4)) + (((-5204223324501268038692781096197116828562983354768898881354371 / 25108406941546723055343157692830665664409421777856138051584 : ℚ) : ℝ) * (chordBase x 0 4) + (0))
  have h := sextic_tangent x 0 4 (t := (1116469681537 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r7 : Term ℚ 50 := ⟨⟨sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (6739537 / 32768 : ℚ)⟩
private theorem r7_valid (x : Configuration) (_hx : Contains box x) :
    (r7.row.rhs : ℝ) ≤ dot (fun i => (r7.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(3, (1 / 1 : ℚ)), (22, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 0 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 0 2) + (0))
  have h := north_eq x 0
  norm_num at *
  linarith only [h]

private def r8 : Term ℚ 50 := ⟨⟨sparseFast [(14, (1 / 1 : ℚ)), (4, (-4314264688884379337819385975750030001611001484884736572857879 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))], (-7732370270668347786412711045529900059428296374180104858203698556047878045 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r8_valid (x : Configuration) (_hx : Contains box x) :
    (r8.row.rhs : ℝ) ≤ dot (fun i => (r8.row.weights i : ℝ)) (values x) := by
  change ((-7732370270668347786412711045529900059428296374180104858203698556047878045 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(14, (1 / 1 : ℚ)), (4, (-4314264688884379337819385975750030001611001484884736572857879 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-7732370270668347786412711045529900059428296374180104858203698556047878045 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 1 2)) + (((-4314264688884379337819385975750030001611001484884736572857879 / 25108406941546723055343157692830665664409421777856138051584 : ℚ) : ℝ) * (chordBase x 1 2) + (0))
  have h := sextic_tangent x 1 2 (t := (1075367993613 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r9 : Term ℚ 50 := ⟨⟨sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (2815189 / 16384 : ℚ)⟩
private theorem r9_valid (x : Configuration) (_hx : Contains box x) :
    (r9.row.rhs : ℝ) ≤ dot (fun i => (r9.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(4, (1 / 1 : ℚ)), (41, (-2 / 1 : ℚ)), (42, (-2 / 1 : ℚ)), (43, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 2) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (0))))
  have h := pair_eq x 1 2
  norm_num at *
  linarith only [h]

private def r10 : Term ℚ 50 := ⟨⟨sparseFast [(15, (1 / 1 : ℚ)), (5, (-500020604572387797157237551327744613769316234451657623621 / 24519928653854221733733552434404946937899825954937634816 : ℚ))], (-146288430245185127350295191973440987631998674342918114125273990709045 / 6739986666787659948666753771754907668409286105635143120275902562304 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r10_valid (x : Configuration) (_hx : Contains box x) :
    (r10.row.rhs : ℝ) ≤ dot (fun i => (r10.row.weights i : ℝ)) (values x) := by
  change ((-146288430245185127350295191973440987631998674342918114125273990709045 / 6739986666787659948666753771754907668409286105635143120275902562304 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(15, (1 / 1 : ℚ)), (5, (-500020604572387797157237551327744613769316234451657623621 / 24519928653854221733733552434404946937899825954937634816 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-146288430245185127350295191973440987631998674342918114125273990709045 / 6739986666787659948666753771754907668409286105635143120275902562304 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 1 3)) + (((-500020604572387797157237551327744613769316234451657623621 / 24519928653854221733733552434404946937899825954937634816 : ℚ) : ℝ) * (chordBase x 1 3) + (0))
  have h := sextic_tangent x 1 3 (t := (175538882487 / 137438953472 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r11 : Term ℚ 50 := ⟨⟨sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (1336437 / 65536 : ℚ)⟩
private theorem r11_valid (x : Configuration) (_hx : Contains box x) :
    (r11.row.rhs : ℝ) ≤ dot (fun i => (r11.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(5, (1 / 1 : ℚ)), (44, (-2 / 1 : ℚ)), (45, (-2 / 1 : ℚ)), (46, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (0))))
  have h := pair_eq x 1 3
  norm_num at *
  linarith only [h]

private def r12 : Term ℚ 50 := ⟨⟨sparseFast [(16, (1 / 1 : ℚ)), (6, (-3509156841141044458238286834063384401821292459973969628095129 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))], (-6034868814945889997648196459930451819446071635772357173385234782067834045 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r12_valid (x : Configuration) (_hx : Contains box x) :
    (r12.row.rhs : ℝ) ≤ dot (fun i => (r12.row.weights i : ℝ)) (values x) := by
  change ((-6034868814945889997648196459930451819446071635772357173385234782067834045 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(16, (1 / 1 : ℚ)), (6, (-3509156841141044458238286834063384401821292459973969628095129 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-6034868814945889997648196459930451819446071635772357173385234782067834045 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 1 4)) + (((-3509156841141044458238286834063384401821292459973969628095129 / 803469022129495137770981046170581301261101496891396417650688 : ℚ) : ℝ) * (chordBase x 1 4) + (0))
  have h := sextic_tangent x 1 4 (t := (1031849373763 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r13 : Term ℚ 50 := ⟨⟨sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (286229 / 65536 : ℚ)⟩
private theorem r13_valid (x : Configuration) (_hx : Contains box x) :
    (r13.row.rhs : ℝ) ≤ dot (fun i => (r13.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(6, (1 / 1 : ℚ)), (25, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 1 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0))
  have h := north_eq x 1
  norm_num at *
  linarith only [h]

private def r14 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-4829560659605619419988105851245491106948125620652153794185971 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))], (-8853472627747039029378444527434721881172305051191704757687049009254409445 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ)⟩, (12605 / 16384 : ℚ)⟩
private theorem r14_valid (x : Configuration) (_hx : Contains box x) :
    (r14.row.rhs : ℝ) ≤ dot (fun i => (r14.row.weights i : ℝ)) (values x) := by
  change ((-8853472627747039029378444527434721881172305051191704757687049009254409445 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-4829560659605619419988105851245491106948125620652153794185971 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-8853472627747039029378444527434721881172305051191704757687049009254409445 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 2 3)) + (((-4829560659605619419988105851245491106948125620652153794185971 / 25108406941546723055343157692830665664409421777856138051584 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sextic_tangent x 2 3 (t := (1099910312977 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r15 : Term ℚ 50 := ⟨⟨sparseFast [(17, (1 / 1 : ℚ)), (7, (-163426918474292927587708153234526908493254370025273380354465625 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))], (-605916541540876136486593933880736761797249973333998877006735257721966328125 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ)⟩, (3779 / 16384 : ℚ)⟩
private theorem r15_valid (x : Configuration) (_hx : Contains box x) :
    (r15.row.rhs : ℝ) ≤ dot (fun i => (r15.row.weights i : ℝ)) (values x) := by
  change ((-605916541540876136486593933880736761797249973333998877006735257721966328125 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(17, (1 / 1 : ℚ)), (7, (-163426918474292927587708153234526908493254370025273380354465625 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-605916541540876136486593933880736761797249973333998877006735257721966328125 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 2 3)) + (((-163426918474292927587708153234526908493254370025273380354465625 / 803469022129495137770981046170581301261101496891396417650688 : ℚ) : ℝ) * (chordBase x 2 3) + (0))
  have h := sextic_tangent x 2 3 (t := (2224541270915 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r16 : Term ℚ 50 := ⟨⟨sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (3193207 / 16384 : ℚ)⟩
private theorem r16_valid (x : Configuration) (_hx : Contains box x) :
    (r16.row.rhs : ℝ) ≤ dot (fun i => (r16.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(7, (1 / 1 : ℚ)), (47, (-2 / 1 : ℚ)), (48, (-2 / 1 : ℚ)), (49, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 3) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-2 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (0))))
  have h := pair_eq x 2 3
  norm_num at *
  linarith only [h]

private def r17 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-5122716101564194266102796265375202415180955800996828713910821 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))], (-9502214820244981616598003586405860042037615578194886343786071657751017845 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ)⟩, (52885 / 65536 : ℚ)⟩
private theorem r17_valid (x : Configuration) (_hx : Contains box x) :
    (r17.row.rhs : ℝ) ≤ dot (fun i => (r17.row.weights i : ℝ)) (values x) := by
  change ((-9502214820244981616598003586405860042037615578194886343786071657751017845 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-5122716101564194266102796265375202415180955800996828713910821 / 25108406941546723055343157692830665664409421777856138051584 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-9502214820244981616598003586405860042037615578194886343786071657751017845 / 27606985387162255149739023449108101809804435888681546220650096895197184 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 2 4)) + (((-5122716101564194266102796265375202415180955800996828713910821 / 25108406941546723055343157692830665664409421777856138051584 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := sextic_tangent x 2 4 (t := (1112950391767 / 549755813888 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r18 : Term ℚ 50 := ⟨⟨sparseFast [(18, (1 / 1 : ℚ)), (8, (-165583068649181105296550047732511814606144703892017593049159953 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))], (-615522043621672719883707545656959141948500028503710301483622898532644163405 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ)⟩, (12651 / 65536 : ℚ)⟩
private theorem r18_valid (x : Configuration) (_hx : Contains box x) :
    (r18.row.rhs : ℝ) ≤ dot (fun i => (r18.row.weights i : ℝ)) (values x) := by
  change ((-615522043621672719883707545656959141948500028503710301483622898532644163405 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(18, (1 / 1 : ℚ)), (8, (-165583068649181105296550047732511814606144703892017593049159953 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-615522043621672719883707545656959141948500028503710301483622898532644163405 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 2 4)) + (((-165583068649181105296550047732511814606144703892017593049159953 / 803469022129495137770981046170581301261101496891396417650688 : ℚ) : ℝ) * (chordBase x 2 4) + (0))
  have h := sextic_tangent x 2 4 (t := (2230380371531 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r19 : Term ℚ 50 := ⟨⟨sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (13396989 / 65536 : ℚ)⟩
private theorem r19_valid (x : Configuration) (_hx : Contains box x) :
    (r19.row.rhs : ℝ) ≤ dot (fun i => (r19.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(8, (1 / 1 : ℚ)), (28, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 2 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 2 2) + (0))
  have h := north_eq x 2
  norm_num at *
  linarith only [h]

private def r20 : Term ℚ 50 := ⟨⟨sparseFast [(19, (1 / 1 : ℚ)), (9, (-1379331502871845720029969877385369888338048145694015343030779 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))], (-1968008115483104848998393184059134252816747319685557456399557936722667445 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ)⟩, (1 / 1 : ℚ)⟩
private theorem r20_valid (x : Configuration) (_hx : Contains box x) :
    (r20.row.rhs : ℝ) ≤ dot (fun i => (r20.row.weights i : ℝ)) (values x) := by
  change ((-1968008115483104848998393184059134252816747319685557456399557936722667445 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(19, (1 / 1 : ℚ)), (9, (-1379331502871845720029969877385369888338048145694015343030779 / 803469022129495137770981046170581301261101496891396417650688 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1968008115483104848998393184059134252816747319685557456399557936722667445 / 1766847064778384329583297500742918515827483896875618958121606201292619776 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (sexticEnergy (chordBase x 3 4)) + (((-1379331502871845720029969877385369888338048145694015343030779 / 803469022129495137770981046170581301261101496891396417650688 : ℚ) : ℝ) * (chordBase x 3 4) + (0))
  have h := sextic_tangent x 3 4 (t := (856070398473 / 1099511627776 : ℝ)) (by norm_num)
  norm_num at h ⊢
  linarith only [h]

private def r21 : Term ℚ 50 := ⟨⟨sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))], (2 / 1 : ℚ)⟩, (112507 / 65536 : ℚ)⟩
private theorem r21_valid (x : Configuration) (_hx : Contains box x) :
    (r21.row.rhs : ℝ) ≤ dot (fun i => (r21.row.weights i : ℝ)) (values x) := by
  change ((2 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(9, (1 / 1 : ℚ)), (31, (-2 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((2 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (chordBase x 3 4) + (((-2 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0))
  have h := north_eq x 3
  norm_num at *
  linarith only [h]

private def r22 : Term ℚ 50 := ⟨⟨sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-63066792149 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (25169941 / 65536 : ℚ)⟩
private theorem r22_valid (x : Configuration) (_hx : Contains box x) :
    (r22.row.rhs : ℝ) ≤ dot (fun i => (r22.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(32, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (23, (-63066792149 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-63066792149 / 68719476736 : ℚ) : ℝ) * (coord x 1 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r23 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (20615843021 / 34359738368 : ℚ)), (25, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (4181427 / 65536 : ℚ)⟩
private theorem r23_valid (x : Configuration) (_hx : Contains box x) :
    (r23.row.rhs : ℝ) ≤ dot (fun i => (r23.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (20615843021 / 34359738368 : ℚ)), (25, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((20615843021 / 34359738368 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r24 : Term ℚ 50 := ⟨⟨sparseFast [(34, (1 / 1 : ℚ)), (22, (17688149337 / 34359738368 : ℚ)), (25, (-5652684587 / 68719476736 : ℚ))], (99985529129814168819 / 2361183241434822606848 : ℚ)⟩, (10494257 / 32768 : ℚ)⟩
private theorem r24_valid (x : Configuration) (_hx : Contains box x) :
    (r24.row.rhs : ℝ) ≤ dot (fun i => (r24.row.weights i : ℝ)) (values x) := by
  change ((99985529129814168819 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(34, (1 / 1 : ℚ)), (22, (17688149337 / 34359738368 : ℚ)), (25, (-5652684587 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((99985529129814168819 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 1 2) + (((17688149337 / 34359738368 : ℚ) : ℝ) * (coord x 0 2) + (((-5652684587 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r25 : Term ℚ 50 := ⟨⟨sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-139 / 128 : ℚ))], (0 / 1 : ℚ)⟩, (11306011 / 32768 : ℚ)⟩
private theorem r25_valid (x : Configuration) (_hx : Contains box x) :
    (r25.row.rhs : ℝ) ≤ dot (fun i => (r25.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(38, (1 / 1 : ℚ)), (20, (0 / 1 : ℚ)), (29, (-139 / 128 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 0 0) + (((-139 / 128 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 20
  change (lo 20 : ℝ) ≤ coord x 0 0 ∧ coord x 0 0 ≤ (hi 20 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r26 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (46639120277 / 68719476736 : ℚ)), (31, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (2271313 / 65536 : ℚ)⟩
private theorem r26_valid (x : Configuration) (_hx : Contains box x) :
    (r26.row.rhs : ℝ) ≤ dot (fun i => (r26.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (46639120277 / 68719476736 : ℚ)), (31, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((46639120277 / 68719476736 : ℚ) : ℝ) * (coord x 0 2) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r27 : Term ℚ 50 := ⟨⟨sparseFast [(40, (1 / 1 : ℚ)), (22, (20444579527 / 34359738368 : ℚ)), (31, (-5652684587 / 68719476736 : ℚ))], (115566759579968650349 / 2361183241434822606848 : ℚ)⟩, (10170355 / 32768 : ℚ)⟩
private theorem r27_valid (x : Configuration) (_hx : Contains box x) :
    (r27.row.rhs : ℝ) ≤ dot (fun i => (r27.row.weights i : ℝ)) (values x) := by
  change ((115566759579968650349 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(40, (1 / 1 : ℚ)), (22, (20444579527 / 34359738368 : ℚ)), (31, (-5652684587 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((115566759579968650349 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 0 3 2) + (((20444579527 / 34359738368 : ℚ) : ℝ) * (coord x 0 2) + (((-5652684587 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 22
  change (lo 22 : ℝ) ≤ coord x 0 2 ∧ coord x 0 2 ≤ (hi 22 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r28 : Term ℚ 50 := ⟨⟨sparseFast [(41, (1 / 1 : ℚ)), (23, (33 / 32 : ℚ)), (26, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (22521513 / 65536 : ℚ)⟩
private theorem r28_valid (x : Configuration) (_hx : Contains box x) :
    (r28.row.rhs : ℝ) ≤ dot (fun i => (r28.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(41, (1 / 1 : ℚ)), (23, (33 / 32 : ℚ)), (26, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 0) + (((33 / 32 : ℚ) : ℝ) * (coord x 1 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r29 : Term ℚ 50 := ⟨⟨sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (14681906009 / 17179869184 : ℚ))], (0 / 1 : ℚ)⟩, (22521513 / 65536 : ℚ)⟩
private theorem r29_valid (x : Configuration) (_hx : Contains box x) :
    (r29.row.rhs : ℝ) ≤ dot (fun i => (r29.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(42, (1 / 1 : ℚ)), (24, (0 / 1 : ℚ)), (27, (14681906009 / 17179869184 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 1) + (((14681906009 / 17179869184 : ℚ) : ℝ) * (coord x 2 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r30 : Term ℚ 50 := ⟨⟨sparseFast [(43, (1 / 1 : ℚ)), (25, (-2239793999 / 68719476736 : ℚ)), (28, (17688149337 / 34359738368 : ℚ))], (39617810738428428663 / 2361183241434822606848 : ℚ)⟩, (22521513 / 65536 : ℚ)⟩
private theorem r30_valid (x : Configuration) (_hx : Contains box x) :
    (r30.row.rhs : ℝ) ≤ dot (fun i => (r30.row.weights i : ℝ)) (values x) := by
  change ((39617810738428428663 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(43, (1 / 1 : ℚ)), (25, (-2239793999 / 68719476736 : ℚ)), (28, (17688149337 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((39617810738428428663 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 2 2) + (((-2239793999 / 68719476736 : ℚ) : ℝ) * (coord x 1 2) + (((17688149337 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r31 : Term ℚ 50 := ⟨⟨sparseFast [(44, (1 / 1 : ℚ)), (23, (0 / 1 : ℚ)), (29, (-6850539737 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (2672875 / 65536 : ℚ)⟩
private theorem r31_valid (x : Configuration) (_hx : Contains box x) :
    (r31.row.rhs : ℝ) ≤ dot (fun i => (r31.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(44, (1 / 1 : ℚ)), (23, (0 / 1 : ℚ)), (29, (-6850539737 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 1 0) + (((-6850539737 / 68719476736 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 23
  change (lo 23 : ℝ) ≤ coord x 1 0 ∧ coord x 1 0 ≤ (hi 23 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r32 : Term ℚ 50 := ⟨⟨sparseFast [(45, (1 / 1 : ℚ)), (24, (-54975581389 / 68719476736 : ℚ)), (30, (54804317895 / 68719476736 : ℚ))], (3012899238905201656155 / 4722366482869645213696 : ℚ)⟩, (2672875 / 65536 : ℚ)⟩
private theorem r32_valid (x : Configuration) (_hx : Contains box x) :
    (r32.row.rhs : ℝ) ≤ dot (fun i => (r32.row.weights i : ℝ)) (values x) := by
  change ((3012899238905201656155 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(45, (1 / 1 : ℚ)), (24, (-54975581389 / 68719476736 : ℚ)), (30, (54804317895 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((3012899238905201656155 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 1) + (((-54975581389 / 68719476736 : ℚ) : ℝ) * (coord x 1 1) + (((54804317895 / 68719476736 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 24
  change (lo 24 : ℝ) ≤ coord x 1 1 ∧ coord x 1 1 ≤ (hi 24 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r33 : Term ℚ 50 := ⟨⟨sparseFast [(46, (1 / 1 : ℚ)), (25, (20444579527 / 34359738368 : ℚ)), (31, (17688149337 / 34359738368 : ℚ))], (-361626775805748823599 / 1180591620717411303424 : ℚ)⟩, (2672875 / 65536 : ℚ)⟩
private theorem r33_valid (x : Configuration) (_hx : Contains box x) :
    (r33.row.rhs : ℝ) ≤ dot (fun i => (r33.row.weights i : ℝ)) (values x) := by
  change ((-361626775805748823599 / 1180591620717411303424 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(46, (1 / 1 : ℚ)), (25, (20444579527 / 34359738368 : ℚ)), (31, (17688149337 / 34359738368 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-361626775805748823599 / 1180591620717411303424 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 1 3 2) + (((20444579527 / 34359738368 : ℚ) : ℝ) * (coord x 1 2) + (((17688149337 / 34359738368 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 25
  change (lo 25 : ℝ) ≤ coord x 1 2 ∧ coord x 1 2 ≤ (hi 25 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r34 : Term ℚ 50 := ⟨⟨sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (66479682737 / 68719476736 : ℚ))], (0 / 1 : ℚ)⟩, (25545657 / 65536 : ℚ)⟩
private theorem r34_valid (x : Configuration) (_hx : Contains box x) :
    (r34.row.rhs : ℝ) ≤ dot (fun i => (r34.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(47, (1 / 1 : ℚ)), (26, (0 / 1 : ℚ)), (29, (66479682737 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 0) + (((0 / 1 : ℚ) : ℝ) * (coord x 2 0) + (((66479682737 / 68719476736 : ℚ) : ℝ) * (coord x 3 0) + (0)))
  have h1 := valueBounds x _hx 26
  change (lo 26 : ℝ) ≤ coord x 2 0 ∧ coord x 2 0 ≤ (hi 26 : ℝ) at h1
  have h2 := valueBounds x _hx 29
  change (lo 29 : ℝ) ≤ coord x 3 0 ∧ coord x 3 0 ≤ (hi 29 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r35 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-25152226779 / 34359738368 : ℚ)), (30, (0 / 1 : ℚ))], (0 / 1 : ℚ)⟩, (8750823 / 32768 : ℚ)⟩
private theorem r35_valid (x : Configuration) (_hx : Contains box x) :
    (r35.row.rhs : ℝ) ≤ dot (fun i => (r35.row.weights i : ℝ)) (values x) := by
  change ((0 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-25152226779 / 34359738368 : ℚ)), (30, (0 / 1 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((0 / 1 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-25152226779 / 34359738368 : ℚ) : ℝ) * (coord x 2 1) + (((0 / 1 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r36 : Term ℚ 50 := ⟨⟨sparseFast [(48, (1 / 1 : ℚ)), (27, (-54975581389 / 68719476736 : ℚ)), (30, (-4286595041 / 68719476736 : ℚ))], (-235658054558179291949 / 4722366482869645213696 : ℚ)⟩, (8044011 / 65536 : ℚ)⟩
private theorem r36_valid (x : Configuration) (_hx : Contains box x) :
    (r36.row.rhs : ℝ) ≤ dot (fun i => (r36.row.weights i : ℝ)) (values x) := by
  change ((-235658054558179291949 / 4722366482869645213696 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(48, (1 / 1 : ℚ)), (27, (-54975581389 / 68719476736 : ℚ)), (30, (-4286595041 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-235658054558179291949 / 4722366482869645213696 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 1) + (((-54975581389 / 68719476736 : ℚ) : ℝ) * (coord x 2 1) + (((-4286595041 / 68719476736 : ℚ) : ℝ) * (coord x 3 1) + (0)))
  have h1 := valueBounds x _hx 27
  change (lo 27 : ℝ) ≤ coord x 2 1 ∧ coord x 2 1 ≤ (hi 27 : ℝ) at h1
  have h2 := valueBounds x _hx 30
  change (lo 30 : ℝ) ≤ coord x 3 1 ∧ coord x 3 1 ≤ (hi 30 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r37 : Term ℚ 50 := ⟨⟨sparseFast [(49, (1 / 1 : ℚ)), (28, (20444579527 / 34359738368 : ℚ)), (31, (-2239793999 / 68719476736 : ℚ))], (45791646536652858473 / 2361183241434822606848 : ℚ)⟩, (25545657 / 65536 : ℚ)⟩
private theorem r37_valid (x : Configuration) (_hx : Contains box x) :
    (r37.row.rhs : ℝ) ≤ dot (fun i => (r37.row.weights i : ℝ)) (values x) := by
  change ((45791646536652858473 / 2361183241434822606848 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(49, (1 / 1 : ℚ)), (28, (20444579527 / 34359738368 : ℚ)), (31, (-2239793999 / 68719476736 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((45791646536652858473 / 2361183241434822606848 : ℚ) : ℝ) ≤ ((1 / 1 : ℚ) : ℝ) * (product x 2 3 2) + (((20444579527 / 34359738368 : ℚ) : ℝ) * (coord x 2 2) + (((-2239793999 / 68719476736 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h1 := valueBounds x _hx 28
  change (lo 28 : ℝ) ≤ coord x 2 2 ∧ coord x 2 2 ≤ (hi 28 : ℝ) at h1
  have h2 := valueBounds x _hx 31
  change (lo 31 : ℝ) ≤ coord x 3 2 ∧ coord x 3 2 ≤ (hi 31 : ℝ) at h2
  have h := (productRows h1 h2).2.1
  dsimp [product]
  norm_num [lo, hi] at h ⊢
  linarith only [h]

private def r38 : Term ℚ 50 := ⟨⟨sparseFast [(23, (-32 / 657 : ℚ)), (24, (544 / 657 : ℚ)), (25, (367 / 657 : ℚ))], (-1 / 1 : ℚ)⟩, (2582469 / 65536 : ℚ)⟩
private theorem r38_valid (x : Configuration) (_hx : Contains box x) :
    (r38.row.rhs : ℝ) ≤ dot (fun i => (r38.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(23, (-32 / 657 : ℚ)), (24, (544 / 657 : ℚ)), (25, (367 / 657 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((-32 / 657 : ℚ) : ℝ) * (coord x 1 0) + (((544 / 657 : ℚ) : ℝ) * (coord x 1 1) + (((367 / 657 : ℚ) : ℝ) * (coord x 1 2) + (0)))
  have h := (support _hx 1).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

private def r39 : Term ℚ 50 := ⟨⟨sparseFast [(29, (32 / 625 : ℚ)), (30, (-96 / 125 : ℚ)), (31, (399 / 625 : ℚ))], (-1 / 1 : ℚ)⟩, (132639 / 4096 : ℚ)⟩
private theorem r39_valid (x : Configuration) (_hx : Contains box x) :
    (r39.row.rhs : ℝ) ≤ dot (fun i => (r39.row.weights i : ℝ)) (values x) := by
  change ((-1 / 1 : ℚ) : ℝ) ≤ dot (fun i => (sparseFast [(29, (32 / 625 : ℚ)), (30, (-96 / 125 : ℚ)), (31, (399 / 625 : ℚ))] i : ℝ)) (values x)
  rw [dot_sparseFast]
  simp only [List.map_cons, List.map_nil, List.sum_cons, List.sum_nil]
  change ((-1 / 1 : ℚ) : ℝ) ≤ ((32 / 625 : ℚ) : ℝ) * (coord x 3 0) + (((-96 / 125 : ℚ) : ℝ) * (coord x 3 1) + (((399 / 625 : ℚ) : ℝ) * (coord x 3 2) + (0)))
  have h := (support _hx 3).2
  norm_num [centerDot, centerCoord_zero, centerCoord_one, centerCoord_two,
    center_norm_sq, box] at h ⊢
  linarith only [h]

private def terms : List (Term ℚ 50) := [r0, r1, r2, r3, r4, r5, r6, r7, r8, r9, r10, r11, r12, r13, r14, r15, r16, r17, r18, r19, r20, r21, r22, r23, r24, r25, r26, r27, r28, r29, r30, r31, r32, r33, r34, r35, r36, r37, r38, r39]
private theorem admissible (x : Configuration) (hx : Contains box x) :
    ∀ t ∈ terms, (t.row.rhs : ℝ) ≤ dot (fun i => (t.row.weights i : ℝ)) (values x) := by
  intro t ht
  simp only [terms, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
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

private theorem arithmetic : sparseCheck lo hi objective terms (387) = true := by
  decide +kernel

private theorem certificate : StrictOnBlock .g6 box := by
  intro x hx _
  have h := check_sound lo hi objective (values x) terms (387)
    (valueBounds x hx) (admissible x hx)
    (by simpa only [sparseCheck_eq_check] using arithmetic)
  rw [PotentialId.tbpEnergy_eq, sextic_energy_eq]
  change ((387 : ℚ) : ℝ) < dot (fun i => (sparseFast [(10,1), (11,1), (12,1), (13,1), (14,1), (15,1), (16,1), (17,1), (18,1), (19,1)] i : ℝ)) (values x) at h
  rw [dot_sparseFast] at h
  norm_num [values, add_assoc] at h ⊢
  exact h

private def address : List (Fin 7 × Bool) := [(3, true), (3, true), (4, false), (1, false), (5, true), (0, false), (2, false), (6, false), (5, true), (0, false), (3, true), (1, false), (4, false), (6, true), (5, true), (2, true), (1, false), (4, false), (6, true), (2, true), (3, true), (3, true), (5, true), (1, false), (6, true), (4, false), (2, true)]
private def stage0 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-137438953472/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage0_eq : checkedRoot = stage0 := by
  exact blockEq_sound (by decide +kernel)
private def stage1 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-103079215104/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage1_eq : child stage0 3 true = stage1 := by
  exact blockEq_sound (by decide +kernel)
private def stage2 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 68719476736/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage2_eq : child stage1 3 true = stage2 := by
  exact blockEq_sound (by decide +kernel)
private def stage3 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 68719476736/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage3_eq : child stage2 4 false = stage3 := by
  exact blockEq_sound (by decide +kernel)
private def stage4 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-68719476736/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage4_eq : child stage3 1 false = stage4 := by
  exact blockEq_sound (by decide +kernel)
private def stage5 : Block := ![⟨68719476736/68719476736, 92341796864/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage5_eq : child stage4 5 true = stage5 := by
  exact blockEq_sound (by decide +kernel)
private def stage6 : Block := ![⟨68719476736/68719476736, 80530636800/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, 0/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage6_eq : child stage5 0 false = stage6 := by
  exact blockEq_sound (by decide +kernel)
private def stage7 : Block := ![⟨68719476736/68719476736, 80530636800/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 68719476736/68719476736⟩]
private theorem stage7_eq : child stage6 2 false = stage7 := by
  exact blockEq_sound (by decide +kernel)
private def stage8 : Block := ![⟨68719476736/68719476736, 80530636800/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-34359738368/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage8_eq : child stage7 6 false = stage8 := by
  exact blockEq_sound (by decide +kernel)
private def stage9 : Block := ![⟨68719476736/68719476736, 80530636800/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage9_eq : child stage8 5 true = stage9 := by
  exact blockEq_sound (by decide +kernel)
private def stage10 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-85899345920/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage10_eq : child stage9 0 false = stage10 := by
  exact blockEq_sound (by decide +kernel)
private def stage11 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 34359738368/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage11_eq : child stage10 3 true = stage11 := by
  exact blockEq_sound (by decide +kernel)
private def stage12 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 34359738368/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage12_eq : child stage11 1 false = stage12 := by
  exact blockEq_sound (by decide +kernel)
private def stage13 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 0/68719476736, 34359738368/68719476736⟩]
private theorem stage13_eq : child stage12 4 false = stage13 := by
  exact blockEq_sound (by decide +kernel)
private def stage14 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-17179869184/68719476736, 0/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage14_eq : child stage13 6 true = stage14 := by
  exact blockEq_sound (by decide +kernel)
private def stage15 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -68719476736/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage15_eq : child stage14 5 true = stage15 := by
  exact blockEq_sound (by decide +kernel)
private def stage16 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 17179869184/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage16_eq : child stage15 2 true = stage16 := by
  exact blockEq_sound (by decide +kernel)
private def stage17 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 17179869184/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage17_eq : child stage16 1 false = stage17 := by
  exact blockEq_sound (by decide +kernel)
private def stage18 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 17179869184/68719476736, 34359738368/68719476736⟩]
private theorem stage18_eq : child stage17 4 false = stage18 := by
  exact blockEq_sound (by decide +kernel)
private def stage19 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -51539607552/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩]
private theorem stage19_eq : child stage18 6 true = stage19 := by
  exact blockEq_sound (by decide +kernel)
private def stage20 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-77309411328/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩]
private theorem stage20_eq : child stage19 2 true = stage20 := by
  exact blockEq_sound (by decide +kernel)
private def stage21 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-73014444032/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩]
private theorem stage21_eq : child stage20 3 true = stage21 := by
  exact blockEq_sound (by decide +kernel)
private def stage22 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-8589934592/68719476736, 0/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩]
private theorem stage22_eq : child stage21 3 true = stage22 := by
  exact blockEq_sound (by decide +kernel)
private def stage23 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 8589934592/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩]
private theorem stage23_eq : child stage22 5 true = stage23 := by
  exact blockEq_sound (by decide +kernel)
private def stage24 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 25769803776/68719476736, 34359738368/68719476736⟩]
private theorem stage24_eq : child stage23 1 false = stage24 := by
  exact blockEq_sound (by decide +kernel)
private def stage25 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 8589934592/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 30064771072/68719476736, 34359738368/68719476736⟩]
private theorem stage25_eq : child stage24 6 true = stage25 := by
  exact blockEq_sound (by decide +kernel)
private def stage26 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -42949672960/68719476736, -34359738368/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 30064771072/68719476736, 34359738368/68719476736⟩]
private theorem stage26_eq : child stage25 4 false = stage26 := by
  exact blockEq_sound (by decide +kernel)
private def stage27 : Block := ![⟨68719476736/68719476736, 74625056768/68719476736, 0/68719476736, 0/68719476736⟩, ⟨0/68719476736, 4294967296/68719476736, -38654705664/68719476736, -34359738368/68719476736⟩, ⟨-70866960384/68719476736, -68719476736/68719476736, 0/68719476736, 4294967296/68719476736⟩, ⟨-4294967296/68719476736, 0/68719476736, 30064771072/68719476736, 34359738368/68719476736⟩]
private theorem stage27_eq : child stage26 2 true = stage27 := by
  exact blockEq_sound (by decide +kernel)

private theorem box_decoded : boxAt address = box := by
  simp only [boxAt, address, subBox, List.foldl_cons, List.foldl_nil]
  rw [stage0_eq, stage1_eq, stage2_eq, stage3_eq, stage4_eq, stage5_eq, stage6_eq, stage7_eq, stage8_eq, stage9_eq, stage10_eq, stage11_eq, stage12_eq, stage13_eq, stage14_eq, stage15_eq, stage16_eq, stage17_eq, stage18_eq, stage19_eq, stage20_eq, stage21_eq, stage22_eq, stage23_eq, stage24_eq, stage25_eq, stage26_eq, stage27_eq] <;> rfl

theorem cert25 : StrictOnBlock .g6 (boxAt [(3, true), (3, true), (4, false), (1, false), (5, true), (0, false), (2, false), (6, false), (5, true), (0, false), (3, true), (1, false), (4, false), (6, true), (5, true), (2, true), (1, false), (4, false), (6, true), (2, true), (3, true), (3, true), (5, true), (1, false), (6, true), (4, false), (2, true)]) := by
  change StrictOnBlock .g6 (boxAt address)
  rw [box_decoded]
  exact certificate

#print axioms cert25

end
end FivePointEnergy.Tasks.G6.Batches.g6_root0_1133031.DualReplacement
