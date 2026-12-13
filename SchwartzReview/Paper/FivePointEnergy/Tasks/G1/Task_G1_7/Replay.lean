module

public import FivePointEnergy.Tasks.G1.Task_G1_7.Intervals

/-! Each row has its own exponent mesh. All meshes index the same checked endpoints. -/

@[expose] public section

namespace FivePointEnergy.Tasks.G1.Task_G1_7.Certificate

variable {ι : Type} (point : ι → Endpoint)

def chainCheck (r : Row) (i : ι) : List ι → Bool
  | [] => false
  | [j] => rowCheck r (point i) (point j) && decide ((point j).n = 16 * 256)
  | j :: k :: js => rowCheck r (point i) (point j) && chainCheck r j (k :: js)

theorem chainCheck_sound (valid : ∀ i, (point i).check = true) {r : Row}
    {s : ℝ} (hs : s ≤ 16) {i : ι} {js : List ι}
    (h : chainCheck point r i js = true) (lo : (point i).s ≤ s) : 0 < r.eval s := by
  match js with
  | [] => simp [chainCheck] at h
  | [j] =>
    obtain ⟨hc, he⟩ := Bool.and_eq_true_iff.mp h
    have hn : (point j).n = 16 * 256 := of_decide_eq_true he
    apply rowCheck_sound (valid i) (valid j) hc
    exact ⟨lo, by norm_num [Endpoint.s, hn]; exact hs⟩
  | j :: k :: rest =>
    obtain ⟨hc, hnext⟩ := Bool.and_eq_true_iff.mp h
    by_cases hj : s ≤ (point j).s
    · exact rowCheck_sound (valid i) (valid j) hc ⟨lo, hj⟩
    · exact chainCheck_sound valid hs hnext (le_of_not_ge hj)
termination_by js.length

end FivePointEnergy.Tasks.G1.Task_G1_7.Certificate
