module

public import FivePointEnergy.PaperV4.HullStrengthening
import FivePointEnergy.Tasks.G5.Task_G5_1
import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.Calculus.Deriv.Pow

@[expose] public section

noncomputable section

namespace FivePointEnergy.PaperV4

open Contracts Set Tasks.G5.Task_G5_1
open scoped InnerProductSpace BigOperators Topology

def heightInDirection (n : E3) (x y : ℝ) : ℝ :=
  ⟪n, (inverseStereo (plane x y) : E3)⟫_ℝ

private theorem heightInDirection_eq (n : E3) (x y : ℝ) :
    heightInDirection n x y =
      (2*n 0*x + 2*n 1*y + n 2*(x^2+y^2-1))/(1+x^2+y^2) := by
  unfold heightInDirection
  simp only [PiLp.inner_apply, Fin.sum_univ_three, RCLike.inner_apply,
    inverseStereo_coord_zero, inverseStereo_coord_one, inverseStereo_coord_two,
    plane_norm_sq, plane_zero, plane_one]
  simp only [starRingEnd_apply, star_trivial]
  field_simp
  ring

private theorem boundary_functional {p q r n : E3} (hn : ‖n‖ = 1) {t ε : ℝ}
    (ht : t ∈ Icc (0 : ℝ) 1) (he : ‖p-((1-t) • q+t • r)‖ ≤ ε) :
    ⟪n,p⟫_ℝ ≤ max ⟪n,q⟫_ℝ ⟪n,r⟫_ℝ + ε := by
  have h := (real_inner_le_norm n (p-((1-t) • q+t • r))).trans (by rw [hn, one_mul])
  have hq := mul_le_mul_of_nonneg_left (le_max_left ⟪n,q⟫_ℝ ⟪n,r⟫_ℝ) (sub_nonneg.mpr ht.2)
  have hr := mul_le_mul_of_nonneg_left (le_max_right ⟪n,q⟫_ℝ ⟪n,r⟫_ℝ) ht.1
  simp only [inner_sub_right, inner_add_right, real_inner_smul_right] at h
  nlinarith only [h,hq,hr,he]

private theorem chiSq_diameter_antitone {D E x : ℝ} (hD : 0 < D) (hDE : D ≤ E)
    (hx : 0 ≤ x) : chiSq E x ≤ chiSq D x := by
  unfold chiSq
  apply add_le_add
  · exact div_le_div_of_nonneg_left hx (by positivity) (by gcongr)
  · exact div_le_div_of_nonneg_left (sq_nonneg x) (by positivity) (by gcongr)

/-- On an edge, a unit linear functional exceeds the larger endpoint value
by at most the two directional chord errors. -/
theorem hull16_edge_height {n : E3} (hn : ‖n‖ = 1)
    {fixed l t u X Y : ℝ} (hf : fixed ∈ Icc (0 : ℝ) (3/2))
    (hl : 0 ≤ l) (ht : t ∈ Icc l u) (hu : u ≤ 3/2)
    (hX : chordSq (inverseStereo (plane fixed l)) (inverseStereo (plane fixed u)) ≤ X)
    (hY : (4/13) * X ≤ Y) :
    heightInDirection n fixed t ≤ max (heightInDirection n fixed l)
      (heightInDirection n fixed u) + (chiSq (16/13) X + chiSq (16/13) Y) := by
  let x := chordSq (inverseStereo (plane fixed l)) (inverseStereo (plane fixed u))
  let A := 1+fixed^2
  let D := 2 / Real.sqrt A
  have hx : 0 ≤ x := chordSq_nonneg _ _
  have hX0 := hx.trans hX
  have hY0 := (mul_nonneg (by norm_num : (0:ℝ) ≤ 4/13) hX0).trans hY
  have hA : 0 < A := by dsimp [A]; positivity
  obtain ⟨lam, h0, h1, he⟩ := exists_chord_approx_v fixed l t u ht.1 ht.2
    (mul_nonneg hl (hl.trans (ht.1.trans ht.2)))
  have h := boundary_functional hn ⟨h0,h1⟩ he
  change heightInDirection n fixed t ≤ max (heightInDirection n fixed l)
    (heightInDirection n fixed u) + (chiSq 2 (A*x) / Real.sqrt A) at h
  rw [sliceChi_eq hA] at h
  refine h.trans (add_le_add le_rfl ?_)
  change chiSq D x ≤ chiSq (16/13) X + chiSq (16/13) Y
  by_cases hD : (16/13 : ℝ) ≤ D
  · exact ((chiSq_diameter_antitone (by norm_num) hD hx).trans
      (chiSq_mono (by norm_num) hX hx)).trans (le_add_of_nonneg_right (by unfold chiSq; positivity))
  have hR := Real.sqrt_pos.mpr hA
  have hRlo : (13/8 : ℝ) < Real.sqrt A := by
    have he := (div_lt_iff₀ hR).mp (lt_of_not_ge hD)
    linarith
  have hAlo : (5/2 : ℝ) ≤ A := by
    have h := pow_le_pow_left₀ (by norm_num : (0 : ℝ) ≤ 13/8) hRlo.le 2
    rw [Real.sq_sqrt hA.le] at h
    linarith
  have hDlo : (11/10 : ℝ) ≤ D := by
    have hsq := pow_le_pow_left₀ hf.1 hf.2 2
    have hRup : Real.sqrt A ≤ 20/11 := by
      apply (Real.sqrt_le_iff).mpr
      constructor
      · norm_num
      · dsimp [A]
        linarith
    exact (le_div_iff₀ hR).mpr (by linarith)
  have hx' : x ≤ 4/5 := by
    have hformula : x = 4*(u-l)^2/((A+l^2)*(A+u^2)) := by
      change chordSq (inverseStereo (plane fixed l)) (inverseStereo (plane fixed u)) = _
      rw [chordSq_plane]
      simp only [sub_self, zero_pow two_ne_zero, zero_add, A]
      congr 1
      ring
    rw [hformula]
    exact hull16_edge_small_chord hAlo hl (ht.1.trans ht.2) hu
  refine ((chiSq_diameter_antitone (by norm_num) hDlo hx).trans
    (hull16_edge_comparison hx hx')).trans ?_
  exact add_le_add (chiSq_mono (by norm_num) hX hx)
    (chiSq_mono (by norm_num)
      ((mul_le_mul_of_nonneg_left hX (by norm_num)).trans hY) (by positivity))

/-- At a maximum in the interior, the linear functional of unit norm has
value one. Clearing the positive denominator gives a quadratic that has
a local minimum in each coordinate. -/
theorem hull16_interior_height {n : E3} (hn : ‖n‖ = 1)
    {a b c d x y : ℝ} (hx : x ∈ Ioo a b) (hy : y ∈ Ioo c d)
    (hmax : ∀ X ∈ Icc a b, ∀ Y ∈ Icc c d,
      heightInDirection n X Y ≤ heightInDirection n x y) :
    heightInDirection n x y = 1 := by
  let m := heightInDirection n x y
  let F (X Y : ℝ) := (m - n 2)*(X^2+Y^2) - 2*n 0*X - 2*n 1*Y + m + n 2
  have hF (X Y : ℝ) :
      F X Y = (1+X^2+Y^2)*(m-heightInDirection n X Y) := by
    rw [heightInDirection_eq]
    dsimp [F]
    field_simp
    ring
  have hzero : F x y = 0 := by rw [hF]; simp [m]
  have hnonneg (X) (hX : X ∈ Icc a b) (Y) (hY : Y ∈ Icc c d) : 0 ≤ F X Y := by
    rw [hF]
    exact mul_nonneg (by positivity) (sub_nonneg.mpr (hmax X hX Y hY))
  have hxmem : x ∈ Icc a b := Ioo_subset_Icc_self hx
  have hymem : y ∈ Icc c d := Ioo_subset_Icc_self hy
  have hminx : IsMinOn (fun X => F X y) (Icc a b) x := by
    intro X hX
    change F x y ≤ F X y
    rw [hzero]
    exact hnonneg X hX y hymem
  have hminy : IsMinOn (F x) (Icc c d) y := by
    intro Y hY
    change F x y ≤ F x Y
    rw [hzero]
    exact hnonneg x hxmem Y hY
  have hdx : HasDerivAt (fun X => F X y) (2*(m-n 2)*x-2*n 0) x := by
    unfold F
    convert ((((hasDerivAt_id x).pow 2).add_const (y^2)).const_mul (m-n 2) |>.sub
      ((hasDerivAt_id x).const_mul (2*n 0)) |>.sub_const (2*n 1*y) |>.add_const m |>.add_const (n 2))
      using 1 <;> (try rfl) <;> simp <;> ring
  have hdy : HasDerivAt (F x) (2*(m-n 2)*y-2*n 1) y := by
    unfold F
    convert ((((hasDerivAt_id y).pow 2).const_add (x^2)).const_mul (m-n 2) |>.sub_const
      (2*n 0*x) |>.sub ((hasDerivAt_id y).const_mul (2*n 1)) |>.add_const m |>.add_const (n 2))
      using 1 <;> (try rfl) <;> simp <;> ring
  have hnx : n 0 = (m-n 2)*x := by
    have he := (hminx.isLocalMin (Icc_mem_nhds hx.1 hx.2)).deriv_eq_zero
    rw [hdx.deriv] at he
    linarith
  have hny : n 1 = (m-n 2)*y := by
    have he := (hminy.isLocalMin (Icc_mem_nhds hy.1 hy.2)).deriv_eq_zero
    rw [hdy.deriv] at he
    linarith
  have hz : m+n 2 = (m-n 2)*(x^2+y^2) := by
    dsimp only [F] at hzero
    rw [hnx, hny] at hzero
    linarith
  have hnorm : n 0 ^ 2 + n 1 ^ 2 + n 2 ^ 2 = 1 := by
    have h := congrArg (fun u : ℝ => u^2) hn
    rw [SphericalGeometry.norm_sq_coordinates] at h
    simpa [add_assoc] using h
  have hm2 : m^2 = 1 := by
    rw [hnx,hny] at hnorm
    have hh := congrArg (fun u : ℝ => (m-n 2)*u) hz
    nlinarith only [hnorm,hh]
  have hd : 0 ≤ m-n 2 := by
    have hbound := hnonneg b ⟨hx.1.le.trans hx.2.le, le_rfl⟩ y hymem
    have he : F b y = (m-n 2)*(b-x)^2 := by
      dsimp only [F]
      rw [hnx, hny]
      nlinarith only [hz]
    rw [he] at hbound
    exact nonneg_of_mul_nonneg_left hbound (sq_pos_of_pos (sub_pos.mpr hx.2))
  rcases (sq_eq_sq_iff_eq_or_eq_neg.mp (show m^2 = (1:ℝ)^2 by simpa using hm2)) with h | h
  · exact h
  · have h2 : n 2 = -1 := by nlinarith only [hnorm, hd, h, sq_nonneg (n 0), sq_nonneg (n 1)]
    rw [h,h2] at hz
    norm_num at hz

def vertex (a b h : ℝ) (i : Corner) : E3 :=
  inverseStereo (plane (if i 0 then a+h else a) (if i 1 then b+h else b))

def horizontalChord (a b h : ℝ) : ℝ :=
  chordSq (inverseStereo (plane a b)) (inverseStereo (plane (a+h) b))

def verticalChord (a b h : ℝ) : ℝ :=
  chordSq (inverseStereo (plane a b)) (inverseStereo (plane a (b+h)))

def squareError16 (a b h : ℝ) : ℝ :=
  chiSq (16/13) (horizontalChord a b h) + chiSq (16/13) (verticalChord a b h)

/-- The interior value at a maximizing normal is within the required bound
of a vertex. The weights used to compare the four vertices are the bilinear
weights multiplied by their stereographic denominators. -/
theorem hull16_interior_vertex {n : E3} (hn : ‖n‖ = 1) {a b h u v : ℝ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hh : 0 ≤ h) (ha' : a+h ≤ 3/2) (hb' : b+h ≤ 3/2)
    (hu : u ∈ Icc (0 : ℝ) 1) (hv : v ∈ Icc (0 : ℝ) 1)
    (hmax : heightInDirection n (a+u*h) (b+v*h) = 1) :
    ∃ i : Corner, heightInDirection n (a+u*h) (b+v*h) - ⟪n,vertex a b h i⟫_ℝ ≤
      squareError16 a b h := by
  classical
  let x := a+u*h
  let y := b+v*h
  let p : E3 := inverseStereo (plane x y)
  let P := 1+x^2+y^2
  let A := 1+a^2+b^2
  let B := 2*a*h+h^2
  let C := 2*b*h+h^2
  let W := u*(1-u)+v*(1-v)
  have hp : ‖p‖ = 1 := SphericalGeometry.sphere_norm _
  have hnp : n = p := by
    apply sub_eq_zero.mp
    apply norm_eq_zero.mp
    have hn' : ⟪n,p⟫_ℝ = 1 := hmax
    have h := norm_sub_sq_real n p
    rw [hn,hp,hn'] at h
    nlinarith
  rw [hmax, hnp]
  let X (i : Corner) := if i 0 then a+h else a
  let Y (i : Corner) := if i 1 then b+h else b
  let alpha (i : Corner) := (if i 0 then u else 1-u) * (if i 1 then v else 1-v)
  let D (i : Corner) := 1+(X i)^2+(Y i)^2
  let w (i : Corner) := alpha i * D i
  let F (i : Corner) := 1-⟪p,vertex a b h i⟫_ℝ
  have hF (i : Corner) : F i = 2*((x-X i)^2+(y-Y i)^2)/(P*D i) := by
    have hvtx : ‖vertex a b h i‖ = 1 := SphericalGeometry.sphere_norm _
    have hnorm := norm_sub_sq_real p (vertex a b h i)
    rw [hp,hvtx] at hnorm
    have hch := chordSq_plane x y (X i) (Y i)
    change chordSq (inverseStereo (plane x y)) (inverseStereo (plane (X i) (Y i))) = _ at hch
    rw [chordSq, dist_eq_norm] at hch
    change ‖p-vertex a b h i‖^2 = _ at hch
    dsimp [F]
    change _ = 2*((x-X i)^2+(y-Y i)^2) / ((1+x^2+y^2)*(1+(X i)^2+(Y i)^2))
    rw [hnorm] at hch
    calc
      _ = (1^2 - 2*⟪p, vertex a b h i⟫_ℝ + 1^2)/2 := by ring
      _ = _ := by rw [hch]; ring
  have hPn : 0 < P := by dsimp [P]; positivity
  have hDn (i : Corner) : 0 < D i := by dsimp [D]; positivity
  have hterm (i : Corner) : w i * F i = 2/P * (alpha i*((x-X i)^2+(y-Y i)^2)) := by
    rw [hF]
    dsimp [w]
    field_simp [hPn.ne', (hDn i).ne']
  have hw (i : Corner) : 0 ≤ w i := by
    refine mul_nonneg (mul_nonneg ?_ ?_) (hDn i).le
    · split <;> linarith [hu.1,hu.2]
    · split <;> linarith [hv.1,hv.2]
  -- Enumerate the four vertices using the function-space sum.
  have hsum {f : Corner → ℝ} :
      (∑ i, f i) = f ![false,false] + f ![false,true] + f ![true,false] + f ![true,true] := by
    let e : Corner ≃ Bool × Bool :=
      { toFun := fun i => (i 0,i 1)
        invFun := fun k => ![k.1,k.2]
        left_inv := fun i => by funext j; fin_cases j <;> rfl
        right_inv := fun _ => rfl }
    rw [← e.symm.sum_comp, Fintype.sum_prod_type]
    simp only [Fintype.sum_bool]
    change f ![true,true] + f ![true,false] + (f ![false,true] + f ![false,false]) = _
    ring
  have hden : ∑ i, w i = A+u*B+v*C := by
    rw [hsum]
    simp [w,alpha,D,X,Y,A,B,C,Matrix.cons_val_zero,Matrix.cons_val_one]
    ring
  have hnum : ∑ i, w i * F i = 2*h^2*W/P := by
    simp_rw [hterm]
    rw [← Finset.mul_sum, hsum]
    simp [alpha,X,Y,x,y,W,Matrix.cons_val_zero,Matrix.cons_val_one]
    ring
  have hA : 1 ≤ A := by dsimp [A]; nlinarith [sq_nonneg a,sq_nonneg b]
  have hB : 0 ≤ B := by dsimp [B]; positivity
  have hC : 0 ≤ C := by dsimp [C]; positivity
  have hB' : B ≤ 9/4 := by
    have he := pow_le_pow_left₀ (add_nonneg ha hh) ha' 2
    dsimp [B]; nlinarith [sq_nonneg a]
  have hC' : C ≤ 9/4 := by
    have he := pow_le_pow_left₀ (add_nonneg hb hh) hb' 2
    dsimp [C]; nlinarith [sq_nonneg b]
  have hS : 0 < A+u*B+v*C := by
    linarith only [hA, mul_nonneg hu.1 hB, mul_nonneg hv.1 hC]
  have hAP : A ≤ P := by
    have hx := pow_le_pow_left₀ ha (show a ≤ x by dsimp [x]; linarith [mul_nonneg hu.1 hh]) 2
    have hy := pow_le_pow_left₀ hb (show b ≤ y by dsimp [y]; linarith [mul_nonneg hv.1 hh]) 2
    dsimp [A,P]; linarith
  have hX : horizontalChord a b h = 4*h^2/(A*(A+B)) := by
    rw [horizontalChord,chordSq_plane]
    dsimp [A,B]
    congr 1 <;> ring
  have hY : verticalChord a b h = 4*h^2/(A*(A+C)) := by
    rw [verticalChord,chordSq_plane]
    dsimp [A,C]
    congr 1 <;> ring
  have hR : 2*h^2*W/P ≤ (A+u*B+v*C)*squareError16 a b h := by
    have hW : 0 ≤ W :=
      add_nonneg (mul_nonneg hu.1 (sub_nonneg.mpr hu.2)) (mul_nonneg hv.1 (sub_nonneg.mpr hv.2))
    have ha0 : 0 < A := by linarith
    have hAB : 0 < A+B := by linarith
    have hAC : 0 < A+C := by linarith
    have hm := hull16_interior_comparison hA hB hC (by linarith) hu hv
    have hm' := mul_le_mul_of_nonneg_right hm
      (show 0 ≤ h^2/((16/13)*A) by positivity)
    have heq : 2*h^2*W/A ≤ (A+u*B+v*C)*
        (horizontalChord a b h/(4*(16/13)) + verticalChord a b h/(4*(16/13))) := by
      rw [hX,hY]
      rwa [show 2*(16/13)*(u*(1-u)+v*(1-v))*(h^2/(16/13*A)) =
        2*h^2*W/A by dsimp [W]; field_simp,
        show ((A+u*B+v*C)*(1/(A+B)+1/(A+C)))*(h^2/(16/13*A)) =
          (A+u*B+v*C)*(4*h^2/(A*(A+B))/(4*(16/13))+4*h^2/(A*(A+C))/(4*(16/13)))
          by field_simp [ha0.ne',hAB.ne',hAC.ne']] at hm'
    calc
      _ ≤ 2*h^2*W/A := div_le_div_of_nonneg_left (by positivity) ha0 hAP
      _ ≤ _ := heq.trans (mul_le_mul_of_nonneg_left (by
        unfold squareError16 chiSq
        have h₁ : 0 ≤ horizontalChord a b h ^ 2 / (4*(16/13)^3) := by positivity
        have h₂ : 0 ≤ verticalChord a b h ^ 2 / (4*(16/13)^3) := by positivity
        linarith only [h₁,h₂]) hS.le)
  obtain ⟨i, _, hi⟩ := Finset.exists_min_image Finset.univ F Finset.univ_nonempty
  have hmin : (∑ j, w j) * F i ≤ ∑ j, w j * F j := by
    rw [Finset.sum_mul]
    exact Finset.sum_le_sum fun j _ => mul_le_mul_of_nonneg_left (hi j (Finset.mem_univ _)) (hw j)
  rw [hden,hnum] at hmin
  exact ⟨i, (mul_le_mul_iff_of_pos_left hS).mp (hmin.trans hR)⟩

private theorem chord_swap (x y x' y' : ℝ) :
    chordSq (inverseStereo (plane x y)) (inverseStereo (plane x' y')) =
      chordSq (inverseStereo (plane y x)) (inverseStereo (plane y' x')) := by
  rw [chordSq_plane, chordSq_plane]
  ring

private theorem vertical_le {a b h c : ℝ} (ha : 0 ≤ a) (hac : a ≤ c) :
    chordSq (inverseStereo (plane c b)) (inverseStereo (plane c (b+h))) ≤
      verticalChord a b h := by
  rw [verticalChord,chordSq_plane,chordSq_plane]
  simp only [sub_self, zero_pow two_ne_zero, zero_add]
  apply div_le_div_of_nonneg_left (by positivity) (by positivity)
  have h := pow_le_pow_left₀ ha hac 2
  exact mul_le_mul (by linarith) (by linarith) (by positivity) (by positivity)

private theorem edgeRatios {a b h : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hh : 0 ≤ h)
    (ha' : a+h ≤ 3/2) (hb' : b+h ≤ 3/2) :
    (4/13) * verticalChord a b h ≤ horizontalChord a b h ∧
      (4/13) * horizontalChord a b h ≤ verticalChord a b h := by
  let A := 1+a^2+b^2
  let B := 2*a*h+h^2
  let C := 2*b*h+h^2
  have hA : 1 ≤ A := by dsimp [A]; nlinarith [sq_nonneg a,sq_nonneg b]
  have hB : B ∈ Icc (0 : ℝ) (9/4) := by
    refine ⟨by dsimp [B]; positivity, ?_⟩
    have he := pow_le_pow_left₀ (add_nonneg ha hh) ha' 2
    dsimp [B]; nlinarith [sq_nonneg a]
  have hC : C ∈ Icc (0 : ℝ) (9/4) := by
    refine ⟨by dsimp [C]; positivity, ?_⟩
    have he := pow_le_pow_left₀ (add_nonneg hb hh) hb' 2
    dsimp [C]; nlinarith [sq_nonneg b]
  have hX : horizontalChord a b h = (4*h^2/A)*(1/(A+B)) := by
    rw [horizontalChord,chordSq_plane]
    dsimp [A,B]
    field_simp
    ring
  have hY : verticalChord a b h = (4*h^2/A)*(1/(A+C)) := by
    rw [verticalChord,chordSq_plane]
    dsimp [A,C]
    field_simp
    ring
  obtain ⟨h₁,h₂⟩ := hull16_edge_ratios hA hB hC
  have hP : 0 ≤ 4*h^2/A := by dsimp [A]; positivity
  rw [hX,hY]
  constructor
  · convert mul_le_mul_of_nonneg_left h₂ hP using 1; ring
  · convert mul_le_mul_of_nonneg_left h₁ hP using 1; ring

private theorem horizontal_height {n : E3} (hn : ‖n‖ = 1)
    {a b h c t : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hh : 0 ≤ h)
    (ha' : a+h ≤ 3/2) (hb' : b+h ≤ 3/2)
    (hc : c ∈ Icc b (b+h)) (ht : t ∈ Icc a (a+h)) :
    heightInDirection n t c ≤ max (heightInDirection n a c)
      (heightInDirection n (a+h) c) + squareError16 a b h := by
  let n' : E3 := SphericalGeometry.vec3 (n 1) (n 0) (n 2)
  have hn' : ‖n'‖ = 1 := by
    apply (sq_eq_sq₀ (norm_nonneg _) zero_le_one).mp
    have hs : ‖n'‖^2 = ‖n‖^2 := by
      rw [SphericalGeometry.norm_sq_coordinates, SphericalGeometry.norm_sq_coordinates]
      simp [n',SphericalGeometry.vec3_zero,SphericalGeometry.vec3_one,SphericalGeometry.vec3_two]
      ring
    rw [hs,hn]
  have hsw (x y : ℝ) : heightInDirection n' y x = heightInDirection n x y := by
    rw [heightInDirection_eq,heightInDirection_eq]
    simp [n',SphericalGeometry.vec3_zero,SphericalGeometry.vec3_one,SphericalGeometry.vec3_two]
    ring
  have hch : chordSq (inverseStereo (plane c a)) (inverseStereo (plane c (a+h))) ≤
      horizontalChord a b h :=
    (vertical_le hb hc.1).trans_eq (chord_swap b a b (a+h))
  have h := hull16_edge_height hn' ⟨hb.trans hc.1,hc.2.trans hb'⟩ ha ht ha' hch
    (edgeRatios ha hb hh ha' hb').2
  simpa only [hsw,squareError16] using h

private theorem vertex_at (a b h : ℝ) (f g : Bool) :
    vertex a b h ![f,g] = (inverseStereo (plane (if f then a+h else a) (if g then b+h else b)) : E3) := by
  rfl

private theorem maximizingPoint_vertex {a b h X Y : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hh : 0 ≤ h) (ha' : a+h ≤ 3/2) (hb' : b+h ≤ 3/2)
    (hpx : X ∈ Icc a (a+h)) (hpy : Y ∈ Icc b (b+h)) (n : E3) (hn : ‖n‖ = 1)
    (hm : ∀ u ∈ Icc a (a+h), ∀ v ∈ Icc b (b+h),
      heightInDirection n u v ≤ heightInDirection n X Y) :
    ∃ i : Corner, heightInDirection n X Y - ⟪n, vertex a b h i⟫_ℝ ≤ squareError16 a b h := by
  have transfer (i : Corner) (hi : heightInDirection n X Y ≤
      ⟪n,vertex a b h i⟫_ℝ + squareError16 a b h) :
      ∃ j : Corner, heightInDirection n X Y - ⟪n,vertex a b h j⟫_ℝ ≤ squareError16 a b h :=
    ⟨i, by linarith only [hi]⟩
  have edgeV (g : Bool) (hX : X = if g then a+h else a) :
      ∃ j : Corner, heightInDirection n X Y - ⟪n,vertex a b h j⟫_ℝ ≤ squareError16 a b h := by
    have hEdge := hull16_edge_height hn ⟨ha.trans hpx.1,hpx.2.trans ha'⟩ hb hpy hb'
      (vertical_le ha hpx.1) (edgeRatios ha hb hh ha' hb').1
    rw [add_comm (chiSq _ (verticalChord a b h))] at hEdge
    change heightInDirection n X Y ≤ _ + squareError16 a b h at hEdge
    rcases le_total (heightInDirection n X b) (heightInDirection n X (b+h)) with he | he
    · apply transfer ![g,true]
      rw [max_eq_right he] at hEdge
      change heightInDirection n X Y ≤ heightInDirection n (if g then a+h else a) (b+h) + _
      rwa [← hX]
    · apply transfer ![g,false]
      rw [max_eq_left he] at hEdge
      change heightInDirection n X Y ≤ heightInDirection n (if g then a+h else a) b + _
      rwa [← hX]
  have edgeH (g : Bool) (hY : Y = if g then b+h else b) :
      ∃ j : Corner, heightInDirection n X Y - ⟪n,vertex a b h j⟫_ℝ ≤ squareError16 a b h := by
    have hEdge := horizontal_height hn ha hb hh ha' hb' hpy hpx
    rcases le_total (heightInDirection n a Y) (heightInDirection n (a+h) Y) with he | he
    · apply transfer ![true,g]
      rw [max_eq_right he] at hEdge
      change heightInDirection n X Y ≤ heightInDirection n (a+h) (if g then b+h else b) + _
      rwa [← hY]
    · apply transfer ![false,g]
      rw [max_eq_left he] at hEdge
      change heightInDirection n X Y ≤ heightInDirection n a (if g then b+h else b) + _
      rwa [← hY]
  rcases hpx.1.eq_or_lt with hx₀ | hx₀
  · exact edgeV false hx₀.symm
  rcases hpx.2.eq_or_lt with hx₁ | hx₁
  · exact edgeV true hx₁
  rcases hpy.1.eq_or_lt with hy₀ | hy₀
  · exact edgeH false hy₀.symm
  rcases hpy.2.eq_or_lt with hy₁ | hy₁
  · exact edgeH true hy₁
  have hh0 : 0 < h := by linarith
  let u := (X-a)/h
  let v := (Y-b)/h
  have hu : u ∈ Icc (0 : ℝ) 1 :=
    ⟨div_nonneg (by linarith) hh, (div_le_iff₀ hh0).mpr (by linarith)⟩
  have hv : v ∈ Icc (0 : ℝ) 1 :=
    ⟨div_nonneg (by linarith) hh, (div_le_iff₀ hh0).mpr (by linarith)⟩
  have hxx : a+u*h = X := by dsimp [u]; rw [div_mul_cancel₀ _ hh0.ne']; ring
  have hyy : b+v*h = Y := by dsimp [v]; rw [div_mul_cancel₀ _ hh0.ne']; ring
  have hval := hull16_interior_height hn ⟨hx₀,hx₁⟩ ⟨hy₀,hy₁⟩ hm
  obtain ⟨i,hi⟩ := hull16_interior_vertex (u := u) (v := v) hn ha hb hh ha' hb' hu hv
    (by rwa [hxx,hyy])
  rw [hxx,hyy] at hi
  exact transfer i (by linarith only [hi])

private theorem height_continuous (n : E3) :
    Continuous (fun p : ℝ × ℝ => heightInDirection n p.1 p.2) := by
  simp_rw [heightInDirection_eq]
  have hx : Continuous (Prod.fst : ℝ × ℝ → ℝ) := continuous_fst
  have hy : Continuous (Prod.snd : ℝ × ℝ → ℝ) := continuous_snd
  have hsq := (hx.pow 2).add (hy.pow 2)
  have hnum : Continuous (fun p : ℝ × ℝ =>
      2*n 0*p.1 + 2*n 1*p.2 + n 2*(p.1^2+p.2^2-1)) :=
    ((continuous_const.mul hx).add (continuous_const.mul hy)).add
      (continuous_const.mul (hsq.sub continuous_const))
  have hden : Continuous (fun p : ℝ × ℝ => 1+p.1^2+p.2^2) :=
    (continuous_const.add (hx.pow 2)).add (hy.pow 2)
  exact hnum.div hden fun p => (show 0 < 1 + p.1^2 + p.2^2 by positivity).ne'

private theorem hull16_support {a b h x y : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hh : 0 ≤ h) (ha' : a+h ≤ 3/2) (hb' : b+h ≤ 3/2)
    (hx : x ∈ Icc a (a+h)) (hy : y ∈ Icc b (b+h)) (n : E3) (hn : ‖n‖ = 1) :
    ∃ i : Corner, heightInDirection n x y - ⟪n, vertex a b h i⟫_ℝ ≤ squareError16 a b h := by
  let Q : Set (ℝ × ℝ) := Icc a (a+h) ×ˢ Icc b (b+h)
  let f (p : ℝ × ℝ) := heightInDirection n p.1 p.2
  have hcont : Continuous f := height_continuous n
  have hleft : IsCompact (Icc a (a+h)) := isCompact_Icc
  have hright : IsCompact (Icc b (b+h)) := isCompact_Icc
  have hQ : IsCompact Q := hleft.prod hright
  have hne : Q.Nonempty := ⟨(x,y),hx,hy⟩
  have hex : ∃ p ∈ Q, IsMaxOn f Q p := IsCompact.exists_isMaxOn (α := ℝ)
    (β := ℝ × ℝ) hQ hne hcont.continuousOn
  obtain ⟨p, hp, hmax⟩ := hex
  have hm (u : ℝ) (hu : u ∈ Icc a (a+h)) (v : ℝ) (hv : v ∈ Icc b (b+h)) :
      heightInDirection n u v ≤ heightInDirection n p.1 p.2 := by
    change f (u,v) ≤ f p
    exact hmax (show (u,v) ∈ Q from ⟨hu,hv⟩)
  have hpx : p.1 ∈ Icc a (a+h) := hp.1
  have hpy : p.2 ∈ Icc b (b+h) := hp.2
  obtain ⟨i,hi⟩ := maximizingPoint_vertex (a := a) (b := b) (h := h)
    (X := p.1) (Y := p.2) ha hb hh ha' hb' hpx hpy n hn hm
  exact ⟨i, (sub_le_sub_right (hm x hx y hy) _).trans hi⟩

/-- The strengthened spherical square bound at radius 3/2 in the
nonnegative quadrant. The two chord lengths are the maxima in their respective directions. -/
theorem square_hull16_positive_quadrant {a b h x y : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hh : 0 ≤ h) (ha' : a+h ≤ 3/2) (hb' : b+h ≤ 3/2)
    (hx : x ∈ Icc a (a+h)) (hy : y ∈ Icc b (b+h)) :
    Metric.infDist (inverseStereo (plane x y) : E3) (convexHull ℝ (range (vertex a b h))) ≤
      squareError16 a b h := by
  apply hull_distance_of_support
  · have hX : 0 ≤ horizontalChord a b h := chordSq_nonneg _ _
    have hY : 0 ≤ verticalChord a b h := chordSq_nonneg _ _
    unfold squareError16 chiSq
    positivity
  · exact hull16_support ha hb hh ha' hb' hx hy

private def signedCoord (positive : Bool) (x : ℝ) : ℝ := if positive then x else -x

private theorem chord_reflect (s t : Bool) (x y X Y : ℝ) :
    chordSq (inverseStereo (plane (signedCoord s x) (signedCoord t y)))
      (inverseStereo (plane (signedCoord s X) (signedCoord t Y))) =
    chordSq (inverseStereo (plane x y)) (inverseStereo (plane X Y)) := by
  rw [chordSq_plane,chordSq_plane]
  cases s <;> cases t <;> simp [signedCoord] <;> congr 1 <;> ring

private theorem height_reflect (s t : Bool) (n : E3) (x y : ℝ) :
    heightInDirection n (signedCoord s x) (signedCoord t y) =
      heightInDirection (SphericalGeometry.vec3 (signedCoord s (n 0)) (signedCoord t (n 1)) (n 2)) x y := by
  rw [heightInDirection_eq,heightInDirection_eq]
  cases s <;> cases t <;>
    simp [signedCoord,SphericalGeometry.vec3_zero,SphericalGeometry.vec3_one,SphericalGeometry.vec3_two]

private theorem norm_reflect (s t : Bool) (n : E3) (hn : ‖n‖ = 1) :
    ‖SphericalGeometry.vec3 (signedCoord s (n 0)) (signedCoord t (n 1)) (n 2)‖ = 1 := by
  apply (sq_eq_sq₀ (norm_nonneg _) zero_le_one).mp
  have hs : ‖SphericalGeometry.vec3 (signedCoord s (n 0)) (signedCoord t (n 1)) (n 2)‖^2 =
      ‖n‖^2 := by
    rw [SphericalGeometry.norm_sq_vec3,SphericalGeometry.norm_sq_coordinates]
    cases s <;> cases t <;> simp [signedCoord]
  rw [hs,hn]

set_option maxHeartbeats 600000 in
/-- The `16/13` hull bound for a square in any closed quadrant of
`[-3/2,3/2]^2`. The two signs specify the two coordinate reflections. -/
theorem square_hull16 (s t : Bool) {a b h x y : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b)
    (hh : 0 ≤ h) (ha' : a+h ≤ 3/2) (hb' : b+h ≤ 3/2)
    (hx : x ∈ Icc a (a+h)) (hy : y ∈ Icc b (b+h)) :
    let S (x y : ℝ) := inverseStereo (plane (if s then x else -x) (if t then y else -y))
    let v (i : Corner) : E3 := S (if i 0 then a+h else a) (if i 1 then b+h else b)
    Metric.infDist (S x y : E3) (convexHull ℝ (range v)) ≤
      chiSq (16/13) (max (chordSq (S a b) (S (a+h) b))
        (chordSq (S a (b+h)) (S (a+h) (b+h)))) +
      chiSq (16/13) (max (chordSq (S a b) (S a (b+h)))
        (chordSq (S (a+h) b) (S (a+h) (b+h)))) := by
  let S (x y : ℝ) := inverseStereo (plane (signedCoord s x) (signedCoord t y))
  let vs (i : Corner) : E3 := S (if i 0 then a+h else a) (if i 1 then b+h else b)
  have hδ : 0 ≤ squareError16 a b h := by
    have hX : 0 ≤ horizontalChord a b h := chordSq_nonneg _ _
    have hY : 0 ≤ verticalChord a b h := chordSq_nonneg _ _
    unfold squareError16 chiSq
    positivity
  have hnear : Metric.infDist (S x y : E3) (convexHull ℝ (range vs)) ≤ squareError16 a b h := by
    apply hull_distance_of_support _ _ hδ
    intro n hn
    obtain ⟨i,hi⟩ := hull16_support ha hb hh ha' hb' hx hy _ (norm_reflect s t n hn)
    refine ⟨i, ?_⟩
    change heightInDirection n (signedCoord s x) (signedCoord t y) -
      heightInDirection n (signedCoord s (if i 0 then a+h else a))
        (signedCoord t (if i 1 then b+h else b)) ≤ _
    rw [height_reflect,height_reflect]
    exact hi
  change Metric.infDist (S x y : E3) (convexHull ℝ (range vs)) ≤
    chiSq (16/13) (max (chordSq (S a b) (S (a+h) b)) (chordSq (S a (b+h)) (S (a+h) (b+h)))) +
    chiSq (16/13) (max (chordSq (S a b) (S a (b+h))) (chordSq (S (a+h) b) (S (a+h) (b+h))))
  refine hnear.trans ?_
  simp only [S,chord_reflect]
  exact add_le_add (chiSq_mono (by norm_num) (le_max_left _ _) (chordSq_nonneg _ _))
    (chiSq_mono (by norm_num) (le_max_left _ _) (chordSq_nonneg _ _))

end FivePointEnergy.PaperV4
