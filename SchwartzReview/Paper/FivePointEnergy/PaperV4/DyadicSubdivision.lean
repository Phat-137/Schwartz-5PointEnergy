module

public import FivePointEnergy.PaperV4.Subdivision
import FivePointEnergy.Tasks.G6.Task_G6_2.OmegaExclusion
import Mathlib.Tactic

@[expose] public section

namespace FivePointEnergy.PaperV4

open FivePointEnergy.G6 TaskStatements.G6

/-- An endpoint with a finite binary expansion. -/
def IsDyadic (q : ℚ) : Prop :=
  ∃ m : ℤ, ∃ n : ℕ, q = (m : ℚ) / 2 ^ n

def HasDyadicEndpoints (r : Rect) : Prop :=
  IsDyadic r.xlo ∧ IsDyadic r.xhi ∧ IsDyadic r.ylo ∧ IsDyadic r.yhi

private theorem dyadic_int (n : ℤ) : IsDyadic n := ⟨n, 0, by simp⟩

private theorem dyadic_midpoint {p q : ℚ} (hp : IsDyadic p) (hq : IsDyadic q) :
    IsDyadic ((p + q) / 2) := by
  obtain ⟨a, i, rfl⟩ := hp
  obtain ⟨b, j, rfl⟩ := hq
  refine ⟨a * 2 ^ j + b * 2 ^ i, i + j + 1, ?_⟩
  push_cast
  rw [pow_succ, pow_add]
  field_simp

private theorem integerRect_dyadic (a b c d : ℤ) : HasDyadicEndpoints (rect 1 a b c d) := by
  simpa [rect, HasDyadicEndpoints] using
    And.intro (dyadic_int a) (And.intro (dyadic_int b) (And.intro (dyadic_int c) (dyadic_int d)))

private theorem replace_dyadic {b : G6.Block} (hb : ∀ j, HasDyadicEndpoints (b j))
    (i : Fin 4) {r : Rect} (hr : HasDyadicEndpoints r) : ∀ j, HasDyadicEndpoints (replace b i r j) := by
  intro j
  by_cases h : j = i <;> simp [replace, h, hb, hr]

private theorem xHalf_dyadic {r : Rect} (h : HasDyadicEndpoints r) (upper : Bool) :
    HasDyadicEndpoints (xHalf r upper) := by
  obtain ⟨hl, hh, hb, ht⟩ := h
  have hm := dyadic_midpoint hl hh
  cases upper <;> simp [xHalf, HasDyadicEndpoints, hl, hh, hb, ht, hm]

private theorem yHalf_dyadic {r : Rect} (h : HasDyadicEndpoints r) (upper : Bool) :
    HasDyadicEndpoints (yHalf r upper) := by
  obtain ⟨hl, hh, hb, ht⟩ := h
  have hm := dyadic_midpoint hb ht
  cases upper <;> simp [yHalf, HasDyadicEndpoints, hl, hh, hb, ht, hm]

private theorem xChild_dyadic {b : G6.Block} (hb : ∀ j, HasDyadicEndpoints (b j))
    (upper : Bool) : ∀ j, HasDyadicEndpoints (xChild b upper j) :=
  replace_dyadic hb 0 (xHalf_dyadic (hb 0) upper)

private theorem xyChild_dyadic {b : G6.Block} (hb : ∀ j, HasDyadicEndpoints (b j))
    (i : Fin 4) (right top : Bool) : ∀ j, HasDyadicEndpoints (xyChild b i right top j) :=
  replace_dyadic hb i (yHalf_dyadic (xHalf_dyadic (hb i) right) top)

/-- Arbitrarily many permitted bisections and quarterings preserve dyadic endpoints. -/
theorem partition_leaf_dyadic (t : Partition) {b child : G6.Block}
    (hb : ∀ j, HasDyadicEndpoints (b j)) {path : List (Fin 4)}
    (hpath : t.leafBlock b path = some child) : ∀ j, HasDyadicEndpoints (child j) := by
  induction t generalizing b path with
  | leaf =>
    cases path with
    | nil =>
      simp [Partition.leafBlock] at hpath
      subst child
      exact hb
    | cons => simp [Partition.leafBlock] at hpath
  | bisect left right ihl ihr =>
    cases path with
    | nil => simp [Partition.leafBlock] at hpath
    | cons k path =>
      simp only [Partition.leafBlock] at hpath
      split at hpath
      · exact ihl (xChild_dyadic hb false) hpath
      split at hpath
      · exact ihr (xChild_dyadic hb true) hpath
      · simp at hpath
  | quarter i sw se ne nw ihsw ihse ihne ihnw =>
    cases path with
    | nil => simp [Partition.leafBlock] at hpath
    | cons k path =>
      simp only [Partition.leafBlock] at hpath
      split at hpath
      · exact ihsw (xyChild_dyadic hb i.succ false false) hpath
      split at hpath
      · exact ihse (xyChild_dyadic hb i.succ true false) hpath
      split at hpath
      · exact ihne (xyChild_dyadic hb i.succ true true) hpath
      · exact ihnw (xyChild_dyadic hb i.succ false true) hpath

theorem motherBox_dyadic (extended : Bool) :
    ∀ j, HasDyadicEndpoints ((if extended then extendedInitial else initial) j) := by
  have hinit : ∀ j, HasDyadicEndpoints (initial j) := by
    intro j
    fin_cases j
    · exact integerRect_dyadic 0 2 0 0
    all_goals exact integerRect_dyadic (-2) 2 (-2) 2
  cases extended
  · exact hinit
  · exact replace_dyadic hinit 0 (integerRect_dyadic 2 4 0 0)

/-- Each dyadic partition of either mother box covers its entire closed domain. -/
theorem motherBox_dyadicSubdivision (t : Partition) (extended : Bool) {x : Configuration}
    (hx : Contains (if extended then extendedInitial else initial) x) :
    ∃ path child, t.leafBlock (if extended then extendedInitial else initial) path = some child ∧
      Contains child x ∧ ∀ j, HasDyadicEndpoints (child j) := by
  obtain ⟨path, child, hpath, hin⟩ := t.covers hx
  exact ⟨path, child, hpath, hin, partition_leaf_dyadic t (motherBox_dyadic extended) hpath⟩

/-- Points on the first coordinate's bisector belong to both closed children. -/
theorem bisect_sharedBoundary {b : G6.Block} {x : Configuration} (hx : Contains b x)
    (hm : (x 0).1 = (((b 0).xlo + (b 0).xhi) / 2 : ℚ)) :
    Contains (xChild b false) x ∧ Contains (xChild b true) x := by
  obtain ⟨hl, hr, hb', ht⟩ := hx 0
  exact ⟨in_replace hx ⟨hl, hm.le, hb', ht⟩, in_replace hx ⟨hm.ge, hr, hb', ht⟩⟩

/-- The vertical dividing line belongs to both children on its left and right. -/
theorem quarter_sharedVerticalBoundary {b : G6.Block} {x : Configuration} (i : Fin 4)
    (hx : Contains b x) (hm : (x i).1 = (((b i).xlo + (b i).xhi) / 2 : ℚ)) :
    ∃ top, Contains (xyChild b i false top) x ∧ Contains (xyChild b i true top) x := by
  obtain ⟨hl, hr, hb', ht⟩ := hx i
  rcases le_total (x i).2 (↑(((b i).ylo + (b i).yhi) / 2 : ℚ) : ℝ) with h | h
  · exact ⟨false, in_replace hx ⟨hl, hm.le, hb', h⟩, in_replace hx ⟨hm.ge, hr, hb', h⟩⟩
  · exact ⟨true, in_replace hx ⟨hl, hm.le, h, ht⟩, in_replace hx ⟨hm.ge, hr, h, ht⟩⟩

/-- The horizontal dividing line belongs to both children above and below it. -/
theorem quarter_sharedHorizontalBoundary {b : G6.Block} {x : Configuration} (i : Fin 4)
    (hx : Contains b x) (hm : (x i).2 = (((b i).ylo + (b i).yhi) / 2 : ℚ)) :
    ∃ right, Contains (xyChild b i right false) x ∧ Contains (xyChild b i right true) x := by
  obtain ⟨hl, hr, hb', ht⟩ := hx i
  rcases le_total (x i).1 (↑(((b i).xlo + (b i).xhi) / 2 : ℚ) : ℝ) with h | h
  · exact ⟨false, in_replace hx ⟨hl, h, hb', hm.le⟩, in_replace hx ⟨hl, h, hm.ge, ht⟩⟩
  · exact ⟨true, in_replace hx ⟨h, hr, hb', hm.le⟩, in_replace hx ⟨h, hr, hm.ge, ht⟩⟩

/-- A point on both bisectors of a square belongs to all four closed children. -/
theorem quarter_sharedCenter {b : G6.Block} {x : Configuration} (i : Fin 4)
    (hx : Contains b x)
    (hmx : (x i).1 = (((b i).xlo + (b i).xhi) / 2 : ℚ))
    (hmy : (x i).2 = (((b i).ylo + (b i).yhi) / 2 : ℚ)) :
    ∀ right top, Contains (xyChild b i right top) x := by
  intro right top
  obtain ⟨hl, hr, hb', ht⟩ := hx i
  apply in_replace hx
  cases right <;> cases top
  · exact ⟨hl, hmx.le, hb', hmy.le⟩
  · exact ⟨hl, hmx.le, hmy.ge, ht⟩
  · exact ⟨hmx.ge, hr, hb', hmy.le⟩
  · exact ⟨hmx.ge, hr, hmy.ge, ht⟩

/-- The coordinate choices specifying the four vertices of a closed rectangle. -/
def normRectVertex (r : Rect) (right top : Bool) : ℝ × ℝ :=
  (if right then r.xhi else r.xlo, if top then r.yhi else r.ylo)

private theorem min_endpoint (lo hi : ℚ) :
    ∃ right : Bool, ((if right then hi else lo) : ℝ) ^ 2 =
      (min (lo ^ 2) (hi ^ 2) : ℚ) := by
  rcases le_total (lo ^ 2) (hi ^ 2) with h | h
  · exact ⟨false, by simp [min_eq_left h]⟩
  · exact ⟨true, by simp [min_eq_right h]⟩

private theorem max_endpoint (lo hi : ℚ) :
    ∃ right : Bool, ((if right then hi else lo) : ℝ) ^ 2 =
      (max (lo ^ 2) (hi ^ 2) : ℚ) := by
  rcases le_total (lo ^ 2) (hi ^ 2) with h | h
  · exact ⟨true, by simp [max_eq_right h]⟩
  · exact ⟨false, by simp [max_eq_left h]⟩

/-- The extreme squared vertex norms are attained by explicit corner choices. -/
theorem vertexNormSq_extrema_attained (r : Rect) :
    (∃ right top : Bool, ‖plane (normRectVertex r right top).1 (normRectVertex r right top).2‖ ^ 2 =
      (minNormSq r : ℝ)) ∧
    (∃ right top : Bool, ‖plane (normRectVertex r right top).1 (normRectVertex r right top).2‖ ^ 2 =
      (maxNormSq r : ℝ)) := by
  obtain ⟨l, hl⟩ := min_endpoint r.xlo r.xhi
  obtain ⟨b, hb⟩ := min_endpoint r.ylo r.yhi
  obtain ⟨r', hr⟩ := max_endpoint r.xlo r.xhi
  obtain ⟨t, ht⟩ := max_endpoint r.ylo r.yhi
  constructor
  · refine ⟨l, b, ?_⟩
    simpa only [normRectVertex, plane_norm_sq, plane_zero, plane_one, minNormSq, Rat.cast_add,
      apply_ite ((↑) : ℚ → ℝ)] using congrArg₂ (· + ·) hl hb
  · refine ⟨r', t, ?_⟩
    simpa only [normRectVertex, plane_norm_sq, plane_zero, plane_one, maxNormSq, Rat.cast_add,
      apply_ite ((↑) : ℚ → ℝ)] using congrArg₂ (· + ·) hr ht

/-- The Vertex Norm Property of §10.1, with both extrema attained at vertices. -/
theorem vertexNormSq_extrema (b : G6.Block) (hb : AlmostAcceptable b) (i : Fin 4) :
    (∃ right top : Bool, ‖plane (normRectVertex (b i) right top).1
      (normRectVertex (b i) right top).2‖ ^ 2 = (minNormSq (b i) : ℝ)) ∧
    (∃ right top : Bool, ‖plane (normRectVertex (b i) right top).1
      (normRectVertex (b i) right top).2‖ ^ 2 = (maxNormSq (b i) : ℝ)) ∧
    ∀ x, Contains b x →
      (minNormSq (b i) : ℝ) ≤ ‖parametersOf x i‖ ^ 2 ∧
        ‖parametersOf x i‖ ^ 2 ≤ (maxNormSq (b i) : ℝ) :=
  ⟨(vertexNormSq_extrema_attained (b i)).1, (vertexNormSq_extrema_attained (b i)).2,
    fun x hx => Tasks.G6.Task_G6_2.OmegaExclusion.vertexNormSq_bounds b hb x hx i⟩

private theorem normRectVertex_mem (r : Rect) (hx : r.xlo ≤ r.xhi) (hy : r.ylo ≤ r.yhi)
    (right top : Bool) : r.Contains (normRectVertex r right top) := by
  have hx' : (r.xlo : ℝ) ≤ r.xhi := by exact_mod_cast hx
  have hy' : (r.ylo : ℝ) ≤ r.yhi := by exact_mod_cast hy
  cases right <;> cases top <;> simp [normRectVertex, Rect.Contains, hx', hy']

private theorem rectNormSq_bounds (r : Rect) {p : ℝ × ℝ} (hp : r.Contains p)
    (hsx : 0 ≤ r.xlo * r.xhi) (hsy : 0 ≤ r.ylo * r.yhi) :
    (minNormSq r : ℝ) ≤ ‖plane p.1 p.2‖ ^ 2 ∧ ‖plane p.1 p.2‖ ^ 2 ≤ (maxNormSq r : ℝ) := by
  have coordinateBounds {l u x : ℝ} (hl : l ≤ x) (hu : x ≤ u) (hs : 0 ≤ l * u) :
      min (l ^ 2) (u ^ 2) ≤ x ^ 2 ∧ x ^ 2 ≤ max (l ^ 2) (u ^ 2) := by
    constructor
    · rcases le_or_gt 0 l with hn | hn
      · exact min_le_of_left_le (by nlinarith)
      · exact min_le_of_right_le (by nlinarith [show u ≤ 0 by nlinarith])
    · rcases le_total 0 x with hn | hn
      · exact le_max_of_le_right (by nlinarith)
      · exact le_max_of_le_left (by nlinarith)
  have hxr : 0 ≤ (r.xlo : ℝ) * r.xhi := by exact_mod_cast hsx
  have hyr : 0 ≤ (r.ylo : ℝ) * r.yhi := by exact_mod_cast hsy
  have hX := coordinateBounds hp.1 hp.2.1 hxr
  have hY := coordinateBounds hp.2.2.1 hp.2.2.2 hyr
  rw [plane_norm_sq, plane_zero, plane_one, minNormSq, maxNormSq]
  push_cast
  exact ⟨add_le_add hX.1 hY.1, add_le_add hX.2 hY.2⟩

/-- The three vertex tests for containment in a closed disk, disjointness from
a closed disk, and disjointness from an open disk, respectively. -/
theorem vertexNormSq_diskTests (r : Rect) (hx : r.xlo ≤ r.xhi) (hy : r.ylo ≤ r.yhi)
    (hsx : 0 ≤ r.xlo * r.xhi) (hsy : 0 ≤ r.ylo * r.yhi) (R : ℝ) :
    ((∀ p, r.Contains p → ‖plane p.1 p.2‖ ^ 2 ≤ R ^ 2) ↔
      (maxNormSq r : ℝ) ≤ R ^ 2) ∧
    ((∀ p, r.Contains p → R ^ 2 < ‖plane p.1 p.2‖ ^ 2) ↔
      R ^ 2 < (minNormSq r : ℝ)) ∧
    ((∀ p, r.Contains p → R ^ 2 ≤ ‖plane p.1 p.2‖ ^ 2) ↔
      R ^ 2 ≤ (minNormSq r : ℝ)) := by
  obtain ⟨⟨loRight, loTop, hlo⟩, ⟨hiRight, hiTop, hhi⟩⟩ := vertexNormSq_extrema_attained r
  have lowIn := normRectVertex_mem r hx hy loRight loTop
  have highIn := normRectVertex_mem r hx hy hiRight hiTop
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro h
    exact hhi ▸ h _ highIn
  · exact fun h p hp => (rectNormSq_bounds r hp hsx hsy).2.trans h
  · intro h
    exact hlo ▸ h _ lowIn
  · exact fun h p hp => h.trans_le (rectNormSq_bounds r hp hsx hsy).1
  · intro h
    exact hlo ▸ h _ lowIn
  · exact fun h p hp => h.trans (rectNormSq_bounds r hp hsx hsy).1

end FivePointEnergy.PaperV4
