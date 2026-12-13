module

public import FivePointEnergy.Shared.PowerLogBounds
public import FivePointEnergy.Tasks.G4.Task_G4_10.Geometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# G4-10: the fixed competing witness at the right endpoint (Schwartz v4 §7.3)

Delivery for `FivePointEnergy.Tasks.G4.Task_G4_10.proof`, target path
`FivePointEnergy/Tasks/G4/Task_G4_10.lean`.

`difference sPlus (445 / 512) < 0`: the square pyramid with parameter `445 / 512 ∈ I` has strictly
lower Riesz energy than the triangular bipyramid at `s = s₊ = 15 + 25/512`. This is the second
component of `Contracts.EndgameNumericalCertificate`, used by G4-6 to show `m(s₊) < 0`.

## Method (执行说明 G4-10)

With `u = s₊ / 2 = 7705 / 1024`, `t = 445 / 512` and `B = 2 ^ 48`,
`D(s₊, t) = 2 a(t) ^ u + 4 b(t) ^ u + 4 (2 a(t)) ^ u - (6 (1/2) ^ u + 3 (1/3) ^ u + (1/4) ^ u)`,
where `a = oppositeBase`, `b = poleBase` and `crossBase t t = 2 * oppositeBase t`.
The six rational enclosures `L / B ≤ q ^ u ≤ U / B` of the table are replayed by C-2's
`rpowPointCheck` (kernel-decided integer cross-multiplication). Taking upper bounds for the three
pyramid terms and lower bounds for the three bipyramid terms gives the upper bound
`-22385571 / B < 0` for the difference.

The diagonal energy formula for general positive parameters is proved in `Task_G4_10.Geometry`.
-/

@[expose] public section

noncomputable section


namespace FivePointEnergy.Tasks.G4.Task_G4_10

open FivePointEnergy.TaskStatements.G4 (oppositeBase poleBase crossBase)

/-! ### The six rational enclosures at `u = 7705 / 1024`, scale `B = 2 ^ 48 = 281474976710656` -/

/-- One row of the table, as a pair of real inequalities, replayed by C-2's `rpowPointCheck`. -/
theorem bound_of_check (q lo hi : ℚ) (h : rpowPointCheck q 7705 1024 lo hi = true) :
    lo ≤ (q : ℝ) ^ ((7705 : ℝ) / 1024) ∧ (q : ℝ) ^ ((7705 : ℝ) / 1024) ≤ hi :=
  ⟨(rpowPointCheck_sound h).1, (rpowPointCheck_sound h).2⟩

/-- Row 1: `a(t)`, `L = 9624094276`, `U = 9624094279`. -/
theorem check_a : rpowPointCheck (211755508561 / 830577049600) 7705 1024
    (9624094276 / 281474976710656) (9624094279 / 281474976710656) = true := by
  decide +kernel

/-- Row 2: `b(t)`, `L = 572912299549`, `U = 572912299552`. -/
theorem check_b : rpowPointCheck (460169 / 1048576) 7705 1024
    (572912299549 / 281474976710656) (572912299552 / 281474976710656) = true := by
  decide +kernel

/-- Row 3: `2 a(t)`, `L = 1771879572402`, `U = 1771879572405`. -/
theorem check_c : rpowPointCheck (211755508561 / 415288524800) 7705 1024
    (1771879572402 / 281474976710656) (1771879572405 / 281474976710656) = true := by
  decide +kernel

/-- Row 4: `1/2`, `L = 1528852047684`, `U = 1528852047687`. -/
theorem check_half : rpowPointCheck (1 / 2) 7705 1024
    (1528852047684 / 281474976710656) (1528852047687 / 281474976710656) = true := by
  decide +kernel

/-- Row 5: `1/3`, `L = 72340567820`, `U = 72340567823`. -/
theorem check_third : rpowPointCheck (1 / 3) 7705 1024
    (72340567820 / 281474976710656) (72340567823 / 281474976710656) = true := by
  decide +kernel

/-- Row 6: `1/4`, `L = 8304072393`, `U = 8304072396`. -/
theorem check_quarter : rpowPointCheck (1 / 4) 7705 1024
    (8304072393 / 281474976710656) (8304072396 / 281474976710656) = true := by
  decide +kernel

/-! ### The witness -/

theorem proof : FivePointEnergy.TaskStatements.G4.G4_10 := by
  unfold FivePointEnergy.TaskStatements.G4.G4_10
  refine ⟨?_, ?_⟩
  · show (445 / 512 : ℝ) ∈ criticalInterval
    unfold criticalInterval
    norm_num
  · show diagonalEnergy sPlus (445 / 512) - energy (riesz sPlus) tbp < 0
    have hs : 0 < sPlus := by
      unfold sPlus
      norm_num
    have ht : (0 : ℝ) < 445 / 512 := by norm_num
    have hu : sPlus / 2 = 7705 / 1024 := by
      unfold sPlus
      norm_num
    have ha : oppositeBase (445 / 512 : ℝ) = 211755508561 / 830577049600 := by
      norm_num [oppositeBase]
    have hb : poleBase (445 / 512 : ℝ) = 460169 / 1048576 := by
      norm_num [poleBase]
    have hc : crossBase (445 / 512 : ℝ) (445 / 512 : ℝ) = 211755508561 / 415288524800 := by
      norm_num [crossBase_self, ha]
    -- upper bounds for the three pyramid terms
    have e1 : (211755508561 / 830577049600 : ℝ) ^ (7705 / 1024 : ℝ) ≤
        9624094279 / 281474976710656 := by
      have h := (bound_of_check _ _ _ check_a).2
      norm_num at h ⊢
      exact h
    have e2 : (460169 / 1048576 : ℝ) ^ (7705 / 1024 : ℝ) ≤ 572912299552 / 281474976710656 := by
      have h := (bound_of_check _ _ _ check_b).2
      norm_num at h ⊢
      exact h
    have e3 : (211755508561 / 415288524800 : ℝ) ^ (7705 / 1024 : ℝ) ≤
        1771879572405 / 281474976710656 := by
      have h := (bound_of_check _ _ _ check_c).2
      norm_num at h ⊢
      exact h
    -- lower bounds for the three bipyramid terms
    have e4 : 1528852047684 / 281474976710656 ≤ (1 / 2 : ℝ) ^ (7705 / 1024 : ℝ) := by
      have h := (bound_of_check _ _ _ check_half).1
      norm_num at h ⊢
      exact h
    have e5 : 72340567820 / 281474976710656 ≤ (1 / 3 : ℝ) ^ (7705 / 1024 : ℝ) := by
      have h := (bound_of_check _ _ _ check_third).1
      norm_num at h ⊢
      exact h
    have e6 : 8304072393 / 281474976710656 ≤ (1 / 4 : ℝ) ^ (7705 / 1024 : ℝ) := by
      have h := (bound_of_check _ _ _ check_quarter).1
      norm_num at h ⊢
      exact h
    -- the weighted bound is strictly negative: `-22385571 / 2 ^ 48 < 0`
    have hsum : (2 : ℝ) * (9624094279 / 281474976710656) +
        4 * (572912299552 / 281474976710656) + 4 * (1771879572405 / 281474976710656) -
        (6 * (1528852047684 / 281474976710656) + 3 * (72340567820 / 281474976710656) +
          (8304072393 / 281474976710656)) < 0 := by
      norm_num
    unfold diagonalEnergy axisEnergy
    change energy (riesz sPlus) (pyramid (445 / 512)) - energy (riesz sPlus) tbp < 0
    rw [pyramid_energy sPlus (445 / 512) hs ht, tbp_energy_riesz sPlus hs, ha, hb, hc, hu]
    linarith

end FivePointEnergy.Tasks.G4.Task_G4_10

-- Local axiom audit (the project's `verify_task.py` repeats this on the delivered module).
#print axioms FivePointEnergy.Tasks.G4.Task_G4_10.proof
