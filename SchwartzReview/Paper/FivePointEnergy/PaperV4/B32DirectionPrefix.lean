module

public import FivePointEnergy.PaperV4.B32PrefixCertificate

@[expose] public section
noncomputable section

namespace FivePointEnergy.PaperV4

/-- Convert an exact directional coefficient table with ordered pairs and
positive total to the weak positive dominance used in Lemma 6.9. -/
def B32WeakPositiveDominance.ofPairs {f : (Fin 5 → ℝ) → ℝ} (scale : ℝ) (hs : 0 < scale)
    (pairs : List (PrefixContribution 5 7)) (ho : pairs.all PrefixContribution.ordered = true)
    (ht : 0 < ((pairs.flatMap PrefixContribution.terms).map Prod.snd).sum)
    (he : ∀ x, f x = scale * (pairs.map (PrefixContribution.evaluate x)).sum) :
    B32WeakPositiveDominance f where
  scale := scale
  rows := pairs.flatMap PrefixContribution.terms
  scale_pos := hs
  eval_eq x := by rw [B32TableValue_pairs, he]
  prefix_nonneg := paired_prefix_nonneg pairs ho
  total_pos := ht

end FivePointEnergy.PaperV4
