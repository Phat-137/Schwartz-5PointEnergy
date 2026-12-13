module

public import FivePointEnergy.Tasks.G2.Task_G2_3.Jets
import Mathlib.Tactic.Ring

/-! Coordinate reflections preserve convolution of truncated Taylor coefficients. -/

@[expose] public section

open scoped BigOperators

namespace FivePointEnergy.Tasks.G2.Task_G2_3

/-- Degree in the reflected coordinate directions. -/
def reflectionDegree (x y : ℕ) (α : MultiIndex) : ℕ :=
  x * (α 0 + α 2) + y * (α 1 + α 3)

/-- Reflect the two horizontal variables when `x = 1` and the two vertical variables when
`y = 1`. A variable absent from a north-pole term has exponent zero. -/
def reflectJet (x y : ℕ) (f : Jet) : Jet :=
  fun α => (-1 : Quad) ^ reflectionDegree x y α * f α

private theorem mul_term (u : Quad) (v : Unit → Quad) : nonzeroMul u v = u * v () := by
  by_cases h : u = 0 <;> simp [nonzeroMul, h]

private theorem mul_reflect (x y : ℕ) (f g : Jet) (α : MultiIndex) :
    mulJet (reflectJet x y f) (reflectJet x y g) α = reflectJet x y (mulJet f g) α := by
  simp only [mulJet, reflectJet, mul_term, Finset.mul_sum]
  refine Finset.sum_congr rfl fun a ha => Finset.sum_congr rfl fun b hb =>
    Finset.sum_congr rfl fun c hc => Finset.sum_congr rfl fun e he => ?_
  simp only [Finset.mem_range] at ha hb hc he
  let β : MultiIndex := ![a, b, c, e]
  let γ : MultiIndex := ![α 0 - a, α 1 - b, α 2 - c, α 3 - e]
  have hx : a + c + ((α 0 - a) + (α 2 - c)) = α 0 + α 2 := by omega
  have hy : b + e + ((α 1 - b) + (α 3 - e)) = α 1 + α 3 := by omega
  have hdegree : reflectionDegree x y β + reflectionDegree x y γ =
      reflectionDegree x y α := by
    change x * (a + c) + y * (b + e) +
      (x * ((α 0 - a) + (α 2 - c)) + y * ((α 1 - b) + (α 3 - e))) = _
    calc
      _ = x * (a + c + ((α 0 - a) + (α 2 - c))) +
          y * (b + e + ((α 1 - b) + (α 3 - e))) := by ring
      _ = _ := by rw [hx, hy]; rfl
  change (_ * f β) * (_ * g γ) = _
  calc
    _ = (-1 : Quad) ^ (reflectionDegree x y β + reflectionDegree x y γ) *
        (f β * g γ) := by rw [pow_add]; ring
    _ = _ := by rw [hdegree]

private theorem checked_coeff {d : ℕ} {f g : Jet} (h : checkJet d f g = true)
    {α : MultiIndex} (hα : totalDegree α ≤ d) : f α = g α :=
  of_decide_eq_true (List.all_eq_true.mp h α (mem_jetIndices hα))

private theorem degree_of_mem {d : ℕ} {α : MultiIndex} (h : α ∈ jetIndices d) :
    totalDegree α ≤ d := by
  simp only [jetIndices, List.mem_flatMap, List.mem_map, List.mem_range] at h
  obtain ⟨a, ha, b, hb, c, hc, e, he, rfl⟩ := h
  change a + b + c + e ≤ d
  omega

private theorem mul_congr {d : ℕ} {f g f' g' : Jet}
    (hf : checkJet d f f' = true) (hg : checkJet d g g' = true)
    {α : MultiIndex} (hα : totalDegree α ≤ d) : mulJet f g α = mulJet f' g' α := by
  simp only [mulJet, mul_term]
  refine Finset.sum_congr rfl fun a ha => Finset.sum_congr rfl fun b hb =>
    Finset.sum_congr rfl fun c hc => Finset.sum_congr rfl fun e he => ?_
  simp only [Finset.mem_range] at ha hb hc he
  have hβ : totalDegree ![a, b, c, e] ≤ d := by
    unfold totalDegree at hα
    change a + b + c + e ≤ d
    omega
  have hγ : totalDegree ![α 0 - a, α 1 - b, α 2 - c, α 3 - e] ≤ d := by
    unfold totalDegree at hα
    change (α 0 - a) + (α 1 - b) + (α 2 - c) + (α 3 - e) ≤ d
    omega
  rw [checked_coeff hf hβ, checked_coeff hg hγ]

def swapPairs (α : MultiIndex) : MultiIndex := ![α 2, α 3, α 0, α 1]

/-- Reverse the order of the two points in a point-pair jet. -/
def swapJet (f : Jet) : Jet := fun α => f (swapPairs α)

private theorem mul_swap (f g : Jet) (α : MultiIndex) :
    mulJet (swapJet f) (swapJet g) α = swapJet (mulJet f g) α := by
  simp only [mulJet, swapJet, mul_term]
  let term (a b c e : ℕ) : Quad :=
    f ![c, e, a, b] * g ![α 2 - c, α 3 - e, α 0 - a, α 1 - b]
  let aRange := Finset.range (α 0 + 1)
  let bRange := Finset.range (α 1 + 1)
  let cRange := Finset.range (α 2 + 1)
  let eRange := Finset.range (α 3 + 1)
  change (∑ a ∈ aRange, ∑ b ∈ bRange, ∑ c ∈ cRange, ∑ e ∈ eRange, term a b c e) =
    (∑ c ∈ cRange, ∑ e ∈ eRange, ∑ a ∈ aRange, ∑ b ∈ bRange, term a b c e)
  calc
    _ = ∑ a ∈ aRange, ∑ c ∈ cRange, ∑ b ∈ bRange, ∑ e ∈ eRange, term a b c e :=
      Finset.sum_congr rfl fun _ _ => Finset.sum_comm
    _ = ∑ c ∈ cRange, ∑ a ∈ aRange, ∑ b ∈ bRange, ∑ e ∈ eRange, term a b c e :=
      Finset.sum_comm
    _ = ∑ c ∈ cRange, ∑ a ∈ aRange, ∑ e ∈ eRange, ∑ b ∈ bRange, term a b c e :=
      Finset.sum_congr rfl fun _ _ => Finset.sum_congr rfl fun _ _ => Finset.sum_comm
    _ = _ := Finset.sum_congr rfl fun _ _ => Finset.sum_comm

private theorem checkJet_of_transformed_product {d : ℕ} {f g out f' g' out' : Jet}
    (transform : Jet → Jet)
    (agree : ∀ (u v : Jet) (α : MultiIndex), checkJet d u v = true → totalDegree α ≤ d →
      transform u α = transform v α)
    (products : ∀ (u v : Jet) (α : MultiIndex),
      mulJet (transform u) (transform v) α = transform (mulJet u v) α)
    (hf : checkJet d f' (transform f) = true)
    (hg : checkJet d g' (transform g) = true)
    (ho : checkJet d out' (transform out) = true)
    (hm : checkJet d out (mulJet f g) = true) : checkJet d out' (mulJet f' g') = true := by
  apply List.all_eq_true.mpr
  intro α hmem
  apply decide_eq_true
  have hα := degree_of_mem hmem
  calc
    out' α = transform out α := checked_coeff ho hα
    _ = transform (mulJet f g) α := agree out (mulJet f g) α hm hα
    _ = mulJet (transform f) (transform g) α := (products f g α).symm
    _ = mulJet f' g' α := (mul_congr hf hg hα).symm

/-- Transport a verified product by checking only signed equality of the input and output
coefficient arrays through degree `d`. -/
theorem checkJet_of_reflected_product {d x y : ℕ} {f g out f' g' out' : Jet}
    (hf : checkJet d f' (reflectJet x y f) = true)
    (hg : checkJet d g' (reflectJet x y g) = true)
    (ho : checkJet d out' (reflectJet x y out) = true)
    (hm : checkJet d out (mulJet f g) = true) : checkJet d out' (mulJet f' g') = true :=
  checkJet_of_transformed_product (reflectJet x y)
    (fun _ _ _ h hα => by unfold reflectJet; rw [checked_coeff h hα])
    (mul_reflect x y) hf hg ho hm

/-- Reflect the points and swap their order before comparing the exact coefficients. -/
theorem checkJet_of_swapped_reflected_product {d x y : ℕ} {f g out f' g' out' : Jet}
    (hf : checkJet d f' (swapJet (reflectJet x y f)) = true)
    (hg : checkJet d g' (swapJet (reflectJet x y g)) = true)
    (ho : checkJet d out' (swapJet (reflectJet x y out)) = true)
    (hm : checkJet d out (mulJet f g) = true) : checkJet d out' (mulJet f' g') = true := by
  apply checkJet_of_transformed_product (fun f => swapJet (reflectJet x y f)) _ _ hf hg ho hm
  · intro u v α h hα
    have hs : totalDegree (swapPairs α) ≤ d := by
      unfold totalDegree at hα
      change α 2 + α 3 + α 0 + α 1 ≤ d
      omega
    unfold swapJet reflectJet
    rw [checked_coeff h hs]
  · intro u v α
    rw [mul_swap]
    exact mul_reflect x y u v (swapPairs α)

end FivePointEnergy.Tasks.G2.Task_G2_3
