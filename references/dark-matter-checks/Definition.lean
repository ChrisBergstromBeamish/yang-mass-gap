import Std

/-!
Curvature with no “what”

Run with lean +leanprover/lean4:v4.37.0-rc1 -j1 Definition.lean

The first part generalises the original zero-section test. E is an entire
external history. A indexes independent matter sectors, not readouts.
Q and P may be different types. Their zero values must be supplied.

The second part concerns observations under an evolution law. The final
part checks exact algebra for a three-mode model over the rationals.
No physical field equations, existence of a hidden sector, exponential
of an operator or sufficiency of an actual detector list are assumed as facts.
-/

namespace NoWhat

section Admission

structure History (E A T : Type) (Q P : A → Type) where
  outside : E
  inside : (a : A) → T → Q a × P a

variable {E A T : Type} {Q P : A → Type}
local notation "Hist" => History E A T Q P
variable (blank : (a : A) → Q a × P a)

def EmptyWhat (z : Hist) : Prop :=
  ∀ a t, z.inside a t = blank a

def zeroSection (e : E) : Hist :=
  ⟨e, fun a _ => blank a⟩

theorem empty_iff_components_zero (z : Hist) :
    EmptyWhat blank z ↔ ∀ a t,
      (z.inside a t).1 = (blank a).1 ∧ (z.inside a t).2 = (blank a).2 := by
  constructor
  · intro h a t
    exact ⟨congrArg Prod.fst (h a t), congrArg Prod.snd (h a t)⟩
  · intro h a t
    exact Prod.ext (h a t).1 (h a t).2

theorem empty_iff_zeroSection (z : Hist) :
    EmptyWhat blank z ↔ z = zeroSection blank z.outside := by
  constructor
  · intro h
    have hi : z.inside = (fun a _ => blank a) :=
      funext (fun a => funext (h a))
    cases z with
    | mk e w =>
      change w = _ at hi
      rw [hi]
      rfl
  · intro h a t
    exact congrArg (fun y : Hist => y.inside a t) h

/-- L07's 'Dark' means this predicate for its chosen catalogue. -/
def Candidate (ok nonvac : Hist → Prop) (z : Hist) : Prop :=
  ok z ∧ nonvac z ∧ EmptyWhat blank z

theorem candidate_exists_iff_zeroSection (ok nonvac : Hist → Prop) :
    (∃ z, Candidate blank ok nonvac z) ↔
    ∃ e, ok (zeroSection blank e) ∧ nonvac (zeroSection blank e) := by
  constructor
  · rintro ⟨z, ho, hn, hz⟩
    refine ⟨z.outside, ?_⟩
    rw [← (empty_iff_zeroSection blank z).mp hz]
    exact ⟨ho, hn⟩
  · rintro ⟨e, ho, hn⟩
    exact ⟨zeroSection blank e, ho, hn, fun _ _ => rfl⟩

variable (rho : E → (a : A) → T → Q a × P a)

def Consistent (z : Hist) : Prop :=
  ∀ a t, z.inside a t = rho z.outside a t

theorem empty_iff_commonZeroFibre (z : Hist) (hc : Consistent rho z) :
    EmptyWhat blank z ↔ ∀ a t, rho z.outside a t = blank a := by
  constructor
  · exact fun h a t => (hc a t).symm.trans (h a t)
  · exact fun h a t => (hc a t).trans (h a t)

/-- Sufficient checks for one witness. The implication called bridge must
be justified for the actual theory, including evolution and conservation. -/
theorem candidate_from_checks (ok nonvac : Hist → Prop)
    (ext : E → Prop) (insideOK : (a : A) → (T → Q a × P a) → Prop)
    (joint : Hist → Prop)
    (bridge : ∀ z : Hist, ext z.outside → (∀ a, insideOK a (z.inside a)) →
      Consistent rho z → joint z → ok z)
    (e : E) (he : ext e) (hi : ∀ a, insideOK a (fun _ => blank a))
    (hr : ∀ a t, rho e a t = blank a)
    (hj : joint (zeroSection blank e)) (hn : nonvac (zeroSection blank e)) :
    ∃ z, Candidate blank ok nonvac z := by
  refine ⟨zeroSection blank e, ?_, hn, fun _ _ => rfl⟩
  exact bridge _ he hi (fun a t => (hr a t).symm) hj

/-- The converse obstruction. If the full matter data already determine
every admitted history and vacuum has blank data, no candidate is left. -/
theorem impossible_if_complete (ok nonvac : Hist → Prop) (vac : Hist)
    (hv : ok vac) (hv0 : EmptyWhat blank vac) (hn : ¬nonvac vac)
    (complete : ∀ z w : Hist, ok z → ok w → z.inside = w.inside → z = w) :
    ¬∃ z, Candidate blank ok nonvac z := by
  rintro ⟨z, ho, hnv, hz⟩
  have heq := complete z vac ho hv
    (funext (fun a => funext (fun t => (hz a t).trans (hv0 a t).symm)))
  exact hn (heq ▸ hnv)

/-- Closure of cycles is only one local part of admission. -/
theorem zero_block_admitted {S J : Type} (allowed : S → Prop)
    (register : S → J → Prop) (closes : J → Prop) (s0 : S) (j0 : J)
    (ha : allowed s0) (hr : ∀ j, register s0 j → j = j0) (hc : closes j0) :
    allowed s0 ∧ ∀ j, register s0 j → closes j := by
  refine ⟨ha, ?_⟩
  intro j h
  rw [hr j h]
  exact hc

end Admission

section Tests

structure Flow (T V : Type) where
  now : T
  after : T → T → T
  run : T → V → V
  start : ∀ x, run now x = x
  compose : ∀ s t x, run t (run s x) = run (after s t) x

variable {T V K R : Type}
variable (U : Flow T V) (C : K → V → R) (zero : R)

def Quiet (x : V) : Prop := ∀ k, C k x = zero
def Silent (x : V) : Prop := ∀ t, Quiet C zero (U.run t x)

theorem silent_now (x : V) (h : Silent U C zero x) :
    Quiet C zero x := by
  have hn := h U.now
  rw [U.start] at hn
  exact hn

theorem silent_preserved (x : V) (h : Silent U C zero x) (s : T) :
    Silent U C zero (U.run s x) := by
  intro t
  rw [U.compose]
  exact h (U.after s t)

theorem silent_greatest (D : V → Prop)
    (quiet : ∀ x, D x → Quiet C zero x)
    (inv : ∀ x, D x → ∀ t, D (U.run t x)) :
    ∀ x, D x → Silent U C zero x :=
  fun x hx t => quiet _ (inv x hx t)

/-- Adding channels cannot make a previously visible state invisible. -/
theorem more_tests {L : Type} (B : L → V → R) (keep : K → L)
    (h : ∀ k, B (keep k) = C k) (x : V) :
    Silent U B zero x → Silent U C zero x := by
  intro hs t k
  rw [← h k]
  exact hs t (keep k)

/-- For linear maps the silent set is closed under linear combinations.
Mix represents a fixed combination of two vectors with any two coefficients. -/
theorem closed_under_mix (mix : V → V → V) (combine : R → R → R)
    (hU : ∀ t x y, U.run t (mix x y) = mix (U.run t x) (U.run t y))
    (hC : ∀ k x y, C k (mix x y) = combine (C k x) (C k y))
    (h0 : combine zero zero = zero) (x y : V)
    (hx : Silent U C zero x) (hy : Silent U C zero y) :
    Silent U C zero (mix x y) := by
  intro t k
  rw [hU, hC, hx t k, hy t k, h0]

/-- An exchange-odd state is protected only against probes even under
the exchange. State and result negations are given separately. -/
theorem exchange_protection (swap neg : V → V) (opposite : R → R)
    (fixed : ∀ r, opposite r = r → r = zero)
    (commutes : ∀ t x, swap (U.run t x) = U.run t (swap x))
    (negU : ∀ t x, U.run t (neg x) = neg (U.run t x))
    (evenC : ∀ k x, C k (swap x) = C k x)
    (negC : ∀ k x, C k (neg x) = opposite (C k x))
    (x : V) (odd : swap x = neg x) : Silent U C zero x := by
  intro t k
  apply fixed
  rw [← negC, ← negU, ← odd, ← commutes, evenC]

end Tests

section Reference

/- The all-inputs test permits a particularly strong conclusion. Once the
ordinary output is the specified background for every coherent preparation,
the remaining state is independent of that preparation. The article proves
that factorisation by linearity. Here we check the next step: persistence
of factorisation, using an onto ordinary evolution. -/
variable {T X B J : Type}
variable (U : Flow T J) (V : T → B → B) (pair : X → B → J)

def NoRecord (x : X) : Prop :=
  ∀ t, ∃ y, ∀ b, U.run t (pair x b) = pair y (V t b)

theorem noRecord_preserved
    (background : ∀ s t b, V (U.after s t) b = V t (V s b))
    (onto : ∀ s b, ∃ a, V s a = b)
    (x : X) (hx : NoRecord U V pair x) (s : T) (y : X)
    (hy : ∀ a, U.run s (pair x a) = pair y (V s a)) :
    NoRecord U V pair y := by
  intro t
  obtain ⟨z, hz⟩ := hx (U.after s t)
  refine ⟨z, ?_⟩
  intro b
  obtain ⟨a, rfl⟩ := onto s b
  rw [← hy, U.compose, hz, background]

end Reference

namespace Receiver

/- Coordinates are (difference, sum, receiver). The angular frequency
common to all three modes has been removed. -/
abbrev V := Rat × Rat × Rat

def K (d g : Rat) (v : V) : V :=
  (d * v.2.1, d * v.1 + g * v.2.2, g * v.2.1)

def C (v : V) : Rat := v.2.2
def initial : V := (1, 0, 0)

theorem direct_and_indirect (d g : Rat) :
    C initial = 0 ∧ C (K d g initial) = 0 ∧
    C (K d g (K d g initial)) = g * d := by
  simp only [C, K, initial]
  grind

theorem cubic (d g : Rat) (v : V) :
    let w := K d g v
    let s := d*d + g*g
    K d g (K d g w) = (s*w.1, s*w.2.1, s*w.2.2) := by
  simp only [K, Prod.mk.injEq]
  grind

theorem quiet_through_second_order (d g : Rat) (hg : g ≠ 0) (v : V) :
    (C v = 0 ∧ C (K d g v) = 0 ∧ C (K d g (K d g v)) = 0) ↔
    (v.2.2 = 0 ∧ v.2.1 = 0 ∧ (d = 0 ∨ v.1 = 0)) := by
  simp only [C, K]
  grind

theorem protected_line (g x : Rat) : K 0 g (x, 0, 0) = (0, 0, 0) := by
  simp only [K, Prod.mk.injEq]
  grind

end Receiver
end NoWhat

#print axioms NoWhat.empty_iff_components_zero
#print axioms NoWhat.empty_iff_zeroSection
#print axioms NoWhat.candidate_exists_iff_zeroSection
#print axioms NoWhat.empty_iff_commonZeroFibre
#print axioms NoWhat.candidate_from_checks
#print axioms NoWhat.impossible_if_complete
#print axioms NoWhat.zero_block_admitted
#print axioms NoWhat.silent_now
#print axioms NoWhat.silent_preserved
#print axioms NoWhat.silent_greatest
#print axioms NoWhat.more_tests
#print axioms NoWhat.closed_under_mix
#print axioms NoWhat.exchange_protection
#print axioms NoWhat.noRecord_preserved
#print axioms NoWhat.Receiver.direct_and_indirect
#print axioms NoWhat.Receiver.cubic
#print axioms NoWhat.Receiver.quiet_through_second_order
#print axioms NoWhat.Receiver.protected_line
