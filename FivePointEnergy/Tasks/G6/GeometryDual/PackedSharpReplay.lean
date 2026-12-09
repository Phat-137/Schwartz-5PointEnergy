module

public import FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023120.ShapeReplay

@[expose] public section
namespace FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023120.PackedReplay

open FivePointEnergy.G6 FivePointEnergy.TaskStatements.G6 ShapeReplay

/-- Prefix encoding for the grouped-bound trees of this root.
    Axes use 0–6. A leaf uses 7 followed by three numerators over 2^36. -/
def decode (fuel : Nat) (tokens : List Nat) : Option (ShapeReplay.Certificate × List Nat) :=
  match fuel, tokens with
  | fuel + 1, tag :: rest =>
    if axis : tag < 7 then do
      let (l, rest) ← decode fuel rest
      let (r, rest) ← decode fuel rest
      pure (.split ⟨tag, axis⟩ l r, rest)
    else if tag = 7 then
      match rest with
      | a :: b :: c :: tail =>
        some (.leaf false (.grouped ((a : ℚ) / 68719476736) ((b : ℚ) / 68719476736)
          ((c : ℚ) / 68719476736)), tail)
      | _ => none
    else none
  | _, _ => none

def certificate (tokens : List Nat) : Option ShapeReplay.Certificate := do
  let (tree, rest) ← decode tokens.length tokens
  if rest.isEmpty then some tree else none

def check (b : Block) (data : List Nat) : Bool :=
  (certificate data).elim false (ShapeReplay.check .g10Sharp b)

theorem sound (b : Block) (data : List Nat) (h : check b data = true) :
    StrictOnBlock .g10Sharp b := by
  unfold check at h
  cases hc : certificate data with
  | none => simp [hc] at h
  | some tree => exact ShapeReplay.sound b tree (by simpa [hc] using h)

end FivePointEnergy.Tasks.G6.Batches.g10Sharp_root0_0023120.PackedReplay
