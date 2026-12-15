module

public import Mathlib.Basic.Real.Basic
import Mathlib.Data.List.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

@[expose] public section

namespace FivePointEnergy.PaperV4.CriticalWPD

variable {A : Type*}

/-! Bivariate integer polynomials in coefficient order and the rectangular
partial-sum test used in Lemmas C1–C3. -/

def addCoeffs [Add A] : List A → List A → List A
  | [], b => b
  | a :: as, [] => a :: as
  | a :: as, b :: bs => (a + b) :: addCoeffs as bs

def mulCoeffs [Zero A] [Add A] [Mul A] : List A → List A → List A
  | [], _ => []
  | a :: as, bs => addCoeffs (bs.map (a * ·)) (0 :: mulCoeffs as bs)

def evalCoeffs {R : Type*} [Zero R] [Add R] [Mul R] (f : A → R) (x : R) : List A → R
  | [] => 0
  | a :: as => f a + x * evalCoeffs f x as

theorem eval_addCoeffs {R : Type*} [CommSemiring R] [Add A] (f : A → R)
    (hf : ∀ a b, f (a+b) = f a+f b) (x : R) (ps qs : List A) :
    evalCoeffs f x (addCoeffs ps qs) = evalCoeffs f x ps + evalCoeffs f x qs := by
  induction ps generalizing qs with
  | nil => simp [addCoeffs, evalCoeffs]
  | cons a as ih =>
    cases qs with
    | nil => simp [addCoeffs, evalCoeffs]
    | cons b bs => simp only [addCoeffs, evalCoeffs, hf, ih]; ring

theorem eval_mulCoeffs {R : Type*} [CommSemiring R] [Zero A] [Add A] [Mul A]
    (f : A → R) (h0 : f 0 = 0)
    (hf : ∀ a b, f (a+b) = f a+f b) (hg : ∀ a b, f (a*b) = f a*f b)
    (x : R) (ps qs : List A) :
    evalCoeffs f x (mulCoeffs ps qs) = evalCoeffs f x ps * evalCoeffs f x qs := by
  have scale (a : A) (l : List A) : evalCoeffs f x (l.map (a * ·)) = f a * evalCoeffs f x l := by
    induction l with
    | nil => simp [evalCoeffs]
    | cons b bs ih => simp only [List.map_cons, evalCoeffs, hg, ih]; ring
  induction ps with
  | nil => simp [mulCoeffs, evalCoeffs]
  | cons a as ih => simp only [mulCoeffs, eval_addCoeffs f hf, evalCoeffs, scale, h0, ih]; ring

structure Row where
  coeffs : List ℤ

instance : Zero Row := ⟨⟨[]⟩⟩
instance : Add Row := ⟨fun a b => ⟨addCoeffs a.coeffs b.coeffs⟩⟩
instance : Neg Row := ⟨fun a => ⟨a.coeffs.map Neg.neg⟩⟩
instance : Mul Row := ⟨fun a b => ⟨mulCoeffs a.coeffs b.coeffs⟩⟩

def rowEval (y : ℝ) (p : Row) : ℝ := evalCoeffs (· : ℤ → ℝ) y p.coeffs

@[simp] theorem rowEval_zero (y : ℝ) : rowEval y 0 = 0 := rfl

@[simp] theorem rowEval_add (y : ℝ) (a b : Row) : rowEval y (a+b) = rowEval y a + rowEval y b :=
  eval_addCoeffs (· : ℤ → ℝ) (by simp) y a.coeffs b.coeffs

@[simp] theorem rowEval_mul (y : ℝ) (a b : Row) : rowEval y (a*b) = rowEval y a * rowEval y b :=
  eval_mulCoeffs (· : ℤ → ℝ) (by simp) (by simp) (by simp) y a.coeffs b.coeffs

def Poly := List Row

def eval (p : Poly) (x y : ℝ) : ℝ := evalCoeffs (rowEval y) x p

def atom (c : ℤ) : Poly := [⟨[c]⟩]
def X : Poly := [0, ⟨[1]⟩]
def Y : Poly := [⟨[0, 1]⟩]

instance {n : ℕ} : OfNat Poly n := ⟨atom n⟩
instance : Add Poly := ⟨addCoeffs⟩
instance : Neg Poly := ⟨List.map Neg.neg⟩
instance : Sub Poly := ⟨fun a b => a + -b⟩
instance : Mul Poly := ⟨mulCoeffs⟩

def pow (p : Poly) : ℕ → Poly
  | 0 => 1
  | n+1 => pow p n * p

instance : HPow Poly ℕ Poly := ⟨pow⟩

@[simp] theorem eval_atom (c : ℤ) (x y : ℝ) : eval (atom c) x y = c := by
  simp [atom, eval, rowEval, evalCoeffs]

@[simp] theorem eval_ofNat (n : ℕ) (x y : ℝ) : eval (ofNat(n) : Poly) x y = n := by
  change eval (atom n) x y = n
  simp

@[simp] theorem eval_X (x y : ℝ) : eval X x y = x := by
  simp [X, eval, rowEval, evalCoeffs]

@[simp] theorem eval_Y (x y : ℝ) : eval Y x y = y := by simp [Y, eval, rowEval, evalCoeffs]

@[simp] theorem eval_add (a b : Poly) (x y : ℝ) : eval (a+b) x y = eval a x y + eval b x y :=
  eval_addCoeffs (rowEval y) (rowEval_add y) x a b

@[simp] theorem eval_mul (a b : Poly) (x y : ℝ) : eval (a*b) x y = eval a x y * eval b x y :=
  eval_mulCoeffs (rowEval y) (rowEval_zero y) (rowEval_add y) (rowEval_mul y) x a b

@[simp] theorem eval_neg (a : Poly) (x y : ℝ) : eval (-a) x y = -eval a x y := by
  have reduced (p : List ℤ) :
      evalCoeffs (· : ℤ → ℝ) y (p.map Neg.neg) = -evalCoeffs (· : ℤ → ℝ) y p := by
    induction p with
    | nil => simp [evalCoeffs]
    | cons c cs ih => simp only [List.map_cons, evalCoeffs, Int.cast_neg, ih]; ring
  induction a with
  | nil => simp [eval, evalCoeffs]; rfl
  | cons p ps ih =>
    change evalCoeffs (rowEval y) x ((p :: ps).map Neg.neg) = -evalCoeffs (rowEval y) x (p :: ps)
    change evalCoeffs (rowEval y) x ((⟨p.coeffs.map Neg.neg⟩ : Row) :: ps.map Neg.neg) = _
    simp only [evalCoeffs, rowEval, reduced]
    have h : evalCoeffs (rowEval y) x (ps.map Neg.neg) = -evalCoeffs (rowEval y) x ps := ih
    rw [h]
    ring

@[simp] theorem eval_sub (a b : Poly) (x y : ℝ) : eval (a-b) x y = eval a x y - eval b x y := by
  change eval (a + -b) x y = _
  simp [sub_eq_add_neg]

@[simp] theorem eval_pow (a : Poly) (n : ℕ) (x y : ℝ) : eval (a ^ n) x y = eval a x y ^ n := by
  change eval (pow a n) x y = _
  induction n with
  | zero => simp [pow]
  | succ n ih => simp [pow, ih, pow_succ]

def partialSums [Add A] (s : A) : List A → List A
  | [] => []
  | a :: as => (s+a) :: partialSums (s+a) as

def total [Add A] (s : A) : List A → A
  | [] => s
  | a :: as => total (s+a) as

theorem sumByParts [Add A] (f : A → ℝ) (hf : ∀ a b, f (a+b) = f a+f b)
    (x : ℝ) (s : A) (ps : List A) :
    f s + evalCoeffs f x ps = (1-x) * evalCoeffs f x (partialSums s ps) +
      x ^ ps.length * f (total s ps) := by
  induction ps generalizing s with
  | nil => simp [evalCoeffs, total, partialSums]
  | cons a as ih =>
    have h := ih (s+a)
    simp only [partialSums, evalCoeffs, total, List.length_cons, hf, pow_succ]
    rw [hf] at h
    linear_combination x * h

theorem eval_nonneg (f : A → ℝ) {x : ℝ} (hx : 0 ≤ x) (ps : List A)
    (h : ∀ p ∈ ps, 0 ≤ f p) : 0 ≤ evalCoeffs f x ps := by
  induction ps with
  | nil => simp [evalCoeffs]
  | cons a as ih =>
    exact add_nonneg (h a (by simp)) (mul_nonneg hx (ih (fun p hp => h p (by simp [hp]))))

def rowCheck (p : Row) : Bool := (partialSums 0 p.coeffs).all (fun c => decide (0 ≤ c)) &&
  decide (0 ≤ total 0 p.coeffs)

def check (p : Poly) : Bool := (partialSums 0 p).all rowCheck && rowCheck (total 0 p)

theorem rowCheck_sound (p : Row) {y : ℝ} (hy : y ∈ Set.Icc (0 : ℝ) 1)
    (h : rowCheck p = true) : 0 ≤ rowEval y p := by
  simp only [rowCheck, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  have he := sumByParts (· : ℤ → ℝ) (by simp) y 0 p.coeffs
  simp only [Int.cast_zero, zero_add] at he
  unfold rowEval
  rw [he]
  exact add_nonneg (mul_nonneg (sub_nonneg.mpr hy.2) (eval_nonneg _ hy.1 _ (by exact_mod_cast h.1)))
    (mul_nonneg (pow_nonneg hy.1 _) (by exact_mod_cast h.2))

/-- The original two-dimensional part of the weak positive dominance check. -/
theorem check_sound (p : Poly) {x y : ℝ} (hx : x ∈ Set.Icc (0 : ℝ) 1)
    (hy : y ∈ Set.Icc (0 : ℝ) 1) (h : check p = true) : 0 ≤ eval p x y := by
  simp only [check, Bool.and_eq_true, List.all_eq_true] at h
  have he := sumByParts (rowEval y) (rowEval_add y) x 0 p
  simp only [rowEval_zero, zero_add] at he
  unfold eval
  rw [he]
  exact add_nonneg (mul_nonneg (sub_nonneg.mpr hx.2) (eval_nonneg _ hx.1 _ (fun q hq =>
    rowCheck_sound q hy (h.1 q hq)))) (mul_nonneg (pow_nonneg hx.1 _) (rowCheck_sound _ hy h.2))

/-- Synthetic division in the first coordinate by the difference of the
two coordinates. The second component is the remainder on the diagonal. -/
def divDiagonal : Poly → Poly × Row
  | [] => ([], 0)
  | a :: as =>
    let (q, r) := divDiagonal as
    (r :: q, a + ⟨0 :: r.coeffs⟩)

theorem eval_divDiagonal (p : Poly) (x y : ℝ) :
    eval p x y = (x-y) * eval (divDiagonal p).1 x y + rowEval y (divDiagonal p).2 := by
  induction p with
  | nil => simp [divDiagonal, eval, evalCoeffs]
  | cons a as ih =>
    change rowEval y a + x * eval as x y =
      (x-y) * (rowEval y (divDiagonal as).2 + x * eval (divDiagonal as).1 x y) +
        rowEval y (a + ⟨0 :: (divDiagonal as).2.coeffs⟩)
    rw [ih, rowEval_add]
    change _ = (x-y) * (rowEval y (divDiagonal as).2 + x * eval (divDiagonal as).1 x y) +
      (rowEval y a + (((0:ℤ):ℝ) + y * rowEval y (divDiagonal as).2))
    simp only [Int.cast_zero, zero_add]
    ring

def zeroRow (p : Row) : Bool := p.coeffs.all (fun z => z == 0)

theorem zeroRow_sound (p : Row) (hp : zeroRow p = true) (y : ℝ) : rowEval y p = 0 := by
  obtain ⟨cs⟩ := p
  simp only [zeroRow, List.all_eq_true, beq_iff_eq] at hp
  change evalCoeffs (· : ℤ → ℝ) y cs = 0
  induction cs with
  | nil => rfl
  | cons a as ih =>
    rw [evalCoeffs, hp a (by simp), ih (fun z hz => hp z (by simp [hz]))]
    simp

theorem eval_divDiagonal_twice (p : Poly) (x y : ℝ)
    (h₁ : zeroRow (divDiagonal p).2 = true)
    (h₂ : zeroRow (divDiagonal (divDiagonal p).1).2 = true) :
    eval p x y = (x-y)^2 * eval (divDiagonal (divDiagonal p).1).1 x y := by
  rw [eval_divDiagonal p, eval_divDiagonal (divDiagonal p).1,
    zeroRow_sound _ h₁, zeroRow_sound _ h₂]
  ring

def rowStrict (p : Row) : Bool := (partialSums 0 p.coeffs).all (fun c => decide (0 < c)) &&
  decide (0 < total 0 p.coeffs)

def checkStrict (p : Poly) : Bool := (partialSums 0 p).all rowStrict && rowStrict (total 0 p)

private theorem posByParts [Zero A] [Add A] (f : A → ℝ) (hz : f 0 = 0)
    (hf : ∀ a b, f (a+b) = f a+f b) (ps : List A)
    {x : ℝ} (hx : x ∈ Set.Icc (0 : ℝ) 1)
    (h : ∀ p ∈ partialSums 0 ps, 0 < f p) (ht : 0 < f (total 0 ps)) :
    0 < evalCoeffs f x ps := by
  have he := sumByParts f hf x 0 ps
  simp only [hz, zero_add] at he
  rw [he]
  rcases eq_or_lt_of_le hx.2 with hOne | hlt
  · subst x; simpa
  have hprefix : 0 < evalCoeffs f x (partialSums 0 ps) := by
    cases ps with
    | nil => exact ((show f (total 0 ([] : List A)) = 0 from hz).not_gt ht).elim
    | cons p ps =>
      change 0 < f (0+p) + x * evalCoeffs f x (partialSums (0+p) ps)
      have hhead := h (0+p) (by simp [partialSums])
      exact add_pos_of_pos_of_nonneg hhead (mul_nonneg hx.1 (eval_nonneg _ hx.1 _ (fun p hp =>
        (h p (by simp [partialSums, hp])).le)))
  exact add_pos_of_pos_of_nonneg (mul_pos (sub_pos.mpr hlt) hprefix)
    (mul_nonneg (pow_nonneg hx.1 _) ht.le)

theorem rowStrict_sound (p : Row) {y : ℝ} (hy : y ∈ Set.Icc (0 : ℝ) 1)
    (h : rowStrict p = true) : 0 < rowEval y p := by
  simp only [rowStrict, Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq] at h
  exact posByParts (· : ℤ → ℝ) (by simp) (by simp) p.coeffs hy
    (by exact_mod_cast h.1) (by exact_mod_cast h.2)

theorem checkStrict_sound (p : Poly) {x y : ℝ} (hx : x ∈ Set.Icc (0 : ℝ) 1)
    (hy : y ∈ Set.Icc (0 : ℝ) 1) (h : checkStrict p = true) : 0 < eval p x y := by
  simp only [checkStrict, Bool.and_eq_true, List.all_eq_true] at h
  exact posByParts (rowEval y) (rowEval_zero y) (rowEval_add y) p hx
    (fun q hq => rowStrict_sound q hy (h.1 q hq)) (rowStrict_sound _ hy h.2)

end FivePointEnergy.PaperV4.CriticalWPD
