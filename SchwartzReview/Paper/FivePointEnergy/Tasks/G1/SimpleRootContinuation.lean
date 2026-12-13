module

public import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Topology.Maps.Proper.Basic
import Mathlib.Topology.Connected.Clopen
import Mathlib.Tactic.Linarith

@[expose] public section

open Set Filter
open scoped Topology

namespace FivePointEnergy.Tasks.G1.SimpleRootContinuation

variable {S : Type*} [TopologicalSpace S]

/-- A simple real zero persists uniquely in a sufficiently small interval. -/
private theorem positive_window {f g : S × ℝ → ℝ} (hf : Continuous f) (hg : Continuous g)
    (hd : ∀ s t, HasDerivAt (fun x => f (s, x)) (g (s, t)) t)
    {s : S} {t l u : ℝ} (hl : l < t) (hu : t < u) (hz : f (s, t) = 0)
    (hpos : 0 < g (s, t)) :
    ∃ a b, l < a ∧ a < t ∧ t < b ∧ b < u ∧
      ∀ᶠ p in 𝓝 s, ∃! x : Icc a b, f (p, (x : ℝ)) = 0 := by
  have hprod : {p : S × ℝ | 0 < g p} ∈ 𝓝 (s, t) :=
    continuousAt_const.eventually_lt (hg.continuousAt (x := (s, t))) hpos
  rcases mem_nhds_prod_iff.mp hprod with ⟨A, hA, B, hB, hAB⟩
  obtain ⟨ε, hε, hBε⟩ := Metric.mem_nhds_iff.mp hB
  let δ := min (ε / 2) (min ((t - l) / 2) ((u - t) / 2))
  have hδ : 0 < δ := lt_min (by linarith) (lt_min (by linarith) (by linarith))
  have hδε : δ ≤ ε / 2 := min_le_left _ _
  have hδl : δ ≤ (t - l) / 2 := (min_le_right _ _).trans (min_le_left _ _)
  have hδu : δ ≤ (u - t) / 2 := (min_le_right _ _).trans (min_le_right _ _)
  let a := t - δ
  let b := t + δ
  have hat : a < t := by dsimp [a]; linarith
  have htb : t < b := by dsimp [b]; linarith
  have hab : a ≤ b := (hat.trans htb).le
  have hmono (p : S) (hp : p ∈ A) : StrictMonoOn (fun x => f (p, x)) (Icc a b) := by
    refine strictMonoOn_of_deriv_pos (convex_Icc a b) ?_ ?_
    · exact (hf.comp (continuous_const.prodMk continuous_id)).continuousOn
    · intro x hx
      rw [(hd p x).deriv]
      have hx' := interior_subset hx
      have hxB : x ∈ B := hBε (by
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        dsimp [a, b] at hx'
        constructor <;> linarith [hx'.1, hx'.2])
      exact hAB ⟨hp, hxB⟩
  have hms := hmono s (mem_of_mem_nhds hA)
  have hfa : f (s, a) < 0 := by simpa [hz] using hms ⟨le_rfl, hab⟩ ⟨hat.le, htb.le⟩ hat
  have hfb : 0 < f (s, b) := by simpa [hz] using hms ⟨hat.le, htb.le⟩ ⟨hab, le_rfl⟩ htb
  have hca (x : ℝ) : Continuous (fun p : S => f (p, x)) :=
    hf.comp (continuous_id.prodMk continuous_const)
  refine ⟨a, b, by dsimp [a]; linarith, hat, htb, by dsimp [b]; linarith, ?_⟩
  filter_upwards [hA, (hca a).continuousAt.eventually_lt continuousAt_const hfa,
    continuousAt_const.eventually_lt (hca b).continuousAt hfb] with p hp hpa hpb
  obtain ⟨x, hx, h0⟩ := intermediate_value_Icc hab
    (hf.comp (continuous_const.prodMk continuous_id)).continuousOn ⟨hpa.le, hpb.le⟩
  exact ⟨⟨x, hx⟩, h0, fun y hy => Subtype.ext ((hmono p hp).injOn y.property hx (hy.trans h0.symm))⟩

theorem window {f g : S × ℝ → ℝ} (hf : Continuous f) (hg : Continuous g)
    (hd : ∀ s t, HasDerivAt (fun x => f (s, x)) (g (s, t)) t)
    {s : S} {t l u : ℝ} (hl : l < t) (hu : t < u) (hz : f (s, t) = 0)
    (hsimple : g (s, t) ≠ 0) :
    ∃ a b, l < a ∧ a < t ∧ t < b ∧ b < u ∧
      ∀ᶠ p in 𝓝 s, ∃! x : Icc a b, f (p, (x : ℝ)) = 0 := by
  rcases lt_or_gt_of_ne hsimple with hn | hp
  · simpa only [Pi.neg_apply, neg_eq_zero] using
      positive_window hf.neg hg.neg (fun p x => (hd p x).neg) hl hu
        (by simpa only [Pi.neg_apply, neg_eq_zero] using hz) (neg_pos.mpr hn)
  · exact positive_window hf hg hd hl hu hz hp

/-- A specified simple root varies continuously while it is the unique root
in a fixed open interval. Its endpoints need not be free of other roots. -/
theorem continuous_branch {f g : S × ℝ → ℝ} (hf : Continuous f) (hg : Continuous g)
    (hd : ∀ s t, HasDerivAt (fun x => f (s, x)) (g (s, t)) t) {l u : ℝ}
    (r : S → ℝ) (hr : ∀ s, r s ∈ Ioo l u ∧ f (s, r s) = 0 ∧ g (s, r s) ≠ 0)
    (hunique : ∀ s x, x ∈ Ioo l u → f (s, x) = 0 → x = r s) : Continuous r := by
  rw [continuous_iff_continuousAt]
  intro s
  show Tendsto r (𝓝 s) (𝓝 (r s))
  rw [Metric.tendsto_nhds]
  intro ε hε
  let a := max l (r s - ε)
  let b := min u (r s + ε)
  have ha : a < r s := max_lt (hr s).1.1 (by linarith)
  have hb : r s < b := lt_min (hr s).1.2 (by linarith)
  obtain ⟨x, y, hx, _, _, hy, hnear⟩ := window hf hg hd ha hb (hr s).2.1 (hr s).2.2
  filter_upwards [hnear] with p hp
  obtain ⟨t, ht, _⟩ := hp
  have hx' : l < x := (le_max_left _ _).trans_lt hx
  have hy' : y < u := hy.trans_le (min_le_left _ _)
  have heq := hunique p t ⟨hx'.trans_le t.property.1, t.property.2.trans_lt hy'⟩ ht
  rw [← heq, Real.dist_eq, abs_lt]
  constructor
  · linarith [(le_max_right l (r s - ε)).trans_lt hx, t.property.1]
  · linarith [hy.trans_le (min_le_right u (r s + ε)), t.property.2]

/-- On a closed interval, roots outside an open neighborhood of the current
roots cannot appear under a small change of parameter. -/
private theorem eventually_no_roots {f : S × ℝ → ℝ} (hf : Continuous f) {s : S} {l u : ℝ}
    {A : Set ℝ} (hA : IsOpen A) (hs : ∀ x ∈ Icc l u, f (s, x) = 0 → x ∈ A) :
    ∀ᶠ p in 𝓝 s, ∀ x ∈ Icc l u, f (p, x) = 0 → x ∈ A := by
  let : CompactSpace (Icc l u) := isCompact_iff_compactSpace.mp isCompact_Icc
  let F (p : S × Icc l u) := f (p.1, (p.2 : ℝ))
  have hF : Continuous F :=
    hf.comp (continuous_fst.prodMk (continuous_subtype_val.comp continuous_snd))
  let bad := Prod.fst '' ({p : S × Icc l u | F p = 0} ∩
    (fun p : S × Icc l u => (p.2 : ℝ)) ⁻¹' Aᶜ)
  have hc : IsClosed bad := isClosedMap_fst_of_compactSpace _
    ((isClosed_eq hF continuous_const).inter
      (hA.isClosed_compl.preimage (continuous_subtype_val.comp continuous_snd)))
  have hgood : s ∈ badᶜ := by
    rintro ⟨⟨_, x⟩, ⟨hx, hbad⟩, rfl⟩
    exact hbad (hs x x.property hx)
  filter_upwards [hc.isOpen_compl.mem_nhds hgood] with p hp x hx hz
  by_contra hnot
  exact hp ⟨(p, ⟨x, hx⟩), ⟨hz, hnot⟩, rfl⟩

/-- Equality to the root count one is locally constant whenever every zero is
simple and interior. A single baseline count thus extends across a connected interval. -/
theorem unique_on_connected [PreconnectedSpace S] {f g : S × ℝ → ℝ}
    (hf : Continuous f) (hg : Continuous g)
    (hd : ∀ s t, HasDerivAt (fun x => f (s, x)) (g (s, t)) t)
    {l u : ℝ} (hsimple : ∀ s (t : Icc l u), f (s, t) = 0 →
      (t : ℝ) ∈ Ioo l u ∧ g (s, t) ≠ 0)
    (s₀ : S) (h₀ : ∃! t : Icc l u, f (s₀, t) = 0) :
    ∀ s, ∃! t : Icc l u, f (s, t) = 0 := by
  classical
  let good : Set S := {s | ∃! t : Icc l u, f (s, t) = 0}
  have hop : IsOpen good := by
    rw [isOpen_iff_mem_nhds]
    rintro s ⟨t, ht, huniq⟩
    obtain ⟨hinside, hsimple'⟩ := hsimple s t ht
    obtain ⟨a, b, ha, hat, htb, hb, hwin⟩ := window hf hg hd hinside.1 hinside.2 ht hsimple'
    have hnear := eventually_no_roots hf isOpen_Ioo (A := Ioo a b) (s := s) (l := l) (u := u)
      (fun x hx h0 => by
        have he : x = (t : ℝ) := congrArg Subtype.val (huniq ⟨x, hx⟩ h0)
        rw [he]
        exact ⟨hat, htb⟩)
    filter_upwards [hwin, hnear] with p hp hnear
    obtain ⟨x, hx, huniq⟩ := hp
    refine ⟨⟨x, ha.le.trans x.property.1, x.property.2.trans hb.le⟩, hx, ?_⟩
    intro y hy
    have hy' := hnear y y.property hy
    exact Subtype.ext (congrArg (fun z : Icc a b => (z : ℝ))
      (huniq ⟨y, hy'.1.le, hy'.2.le⟩ hy))
  have hcl : IsClosed good := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro s hs
    by_cases h : ∃ x : Icc l u, f (s, x) = 0
    · obtain ⟨x, hx⟩ := h
      have hother : ∃ y : Icc l u, f (s, y) = 0 ∧ y ≠ x := by
        by_contra! e
        exact hs ⟨x, hx, e⟩
      obtain ⟨y, hy, hxy⟩ := hother
      wlog hlt : (x : ℝ) < (y : ℝ) generalizing x y
      · exact this y hy x hx hxy.symm (lt_of_le_of_ne (le_of_not_gt hlt)
          (fun h => hxy (Subtype.ext h)))
      let m := ((x : ℝ) + y) / 2
      have hxm : (x : ℝ) < m := by dsimp [m]; linarith
      have hmy : m < (y : ℝ) := by dsimp [m]; linarith
      obtain ⟨hxi, hxs⟩ := hsimple s x hx
      obtain ⟨hyi, hys⟩ := hsimple s y hy
      obtain ⟨a, b, ha, _, _, hb, hwx⟩ := window hf hg hd hxi.1 hxm hx hxs
      obtain ⟨c, d, hc, _, _, hdd, hwy⟩ := window hf hg hd hmy hyi.2 hy hys
      filter_upwards [hwx, hwy] with p hp hq hpUnique
      obtain ⟨r, hr, _⟩ := hp
      obtain ⟨t, ht, _⟩ := hq
      obtain ⟨v, _, hv⟩ := hpUnique
      have hrI : (r : ℝ) ∈ Icc l u := ⟨ha.le.trans r.property.1,
        r.property.2.trans (hb.trans (hmy.trans hyi.2)).le⟩
      have htI : (t : ℝ) ∈ Icc l u := ⟨(hxi.1.trans (hxm.trans hc)).le.trans t.property.1,
        t.property.2.trans hdd.le⟩
      have heq := (hv ⟨r, hrI⟩ hr).trans (hv ⟨t, htI⟩ ht).symm
      exact (r.property.2.trans_lt (hb.trans (hc.trans_le t.property.1))).ne
        (congrArg Subtype.val heq)
    · have hnear := eventually_no_roots hf isOpen_empty (A := (∅ : Set ℝ)) (s := s)
        (l := l) (u := u) (fun x hx h0 => (h ⟨⟨x, hx⟩, h0⟩).elim)
      filter_upwards [hnear] with p hp hpUnique
      obtain ⟨x, hx, _⟩ := hpUnique
      exact hp x x.property hx
  have hall : good = univ := (show IsClopen good from ⟨hcl, hop⟩).eq_univ ⟨s₀, h₀⟩
  intro s
  show s ∈ good
  rw [hall]
  trivial

end FivePointEnergy.Tasks.G1.SimpleRootContinuation
