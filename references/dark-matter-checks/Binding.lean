import Std

/-!
# A bound on the fraction that stays together

Run with lean +leanprover/lean4:v4.37.0-rc1 -j1 Binding.lean

Use any linearly ordered field. In particular the example does not ask
for a rational number whose square is two.

All energy terms are scaled by 2/(G M²). D is the magnitude of the
negative total energy, T the nonnegative kinetic term, and A and B
the nonnegative contributions to the magnitude of the interaction energy
from close and distant pairs. Thus D + T = A + B. The variable p is the
probability of a close pair. The two kernel caps are a = v(0) and b = 1/L.

The analytic inputs are the energy identity, the two integrated kernel
bounds and the interpretation of p as the average of ball fractions.
This file verifies consequences of those inputs. It does not construct
a measure, solve an evolution equation or prove energy conservation.
-/

namespace Binding

open Lean.Grind

section Algebra

variable {R : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

/-- Safe division of x ≤ z*y by a strictly positive y. -/
theorem quotient_bound {x y z : R} (hx : 0 < x) (hy : 0 < y)
    (hz : x ≤ z*y) : 0 < x/y ∧ x/y ≤ z := by
  have h0 : y ≠ 0 := by grind
  have he : x/y*y = x := Field.div_mul_cancel h0
  constructor
  · apply Std.not_le.mp
    intro hn
    have hmul := OrderedRing.mul_le_mul_of_nonneg_right hn (show 0 ≤ y by grind)
    grind
  · apply Std.not_lt.mp
    intro hn
    have hmul := OrderedRing.mul_lt_mul_of_pos_right hn hy
    grind

/-- F may be any upper bound on p. In particular we can use the supremum
of the fractions of mass inside balls of radius L. -/
theorem concentration {D T A B a b p F : R}
    (energy : D + T = A + B) (kinetic : 0 ≤ T)
    (near : A ≤ p*a) (far : B ≤ (1-p)*b)
    (pairBound : p ≤ F) (gap : b < a) (radius : b < D) :
    0 < (D-b)/(a-b) ∧ (D-b)/(a-b) ≤ F := by
  have ha : 0 < a-b := by grind
  have hd : 0 < D-b := by grind
  have hpair := OrderedRing.mul_le_mul_of_nonneg_right pairBound (show 0 ≤ a-b by grind)
  apply quotient_bound hd ha
  grind

/-- In the example multiply D, T, A, B and both caps by L, where
L = 4√(2π)σ. This gives D = 2, b = 1 and a = 4s with s = √2.
The bounds 1 < 4s < 6 give an exact comparison with one fifth. -/
theorem example_bound {s T A B p F : R}
    (hs : 0 < s) (h2 : s*s = 2)
    (energy : 2 + T = A + B) (kinetic : 0 ≤ T)
    (near : A ≤ p * (4*s)) (far : B ≤ (1-p)*1)
    (pairBound : p ≤ F) :
    1/5 < (1:R)/(4*s-1) ∧ 1/(4*s-1) ≤ F := by
  have low : 1 < 4*s := by
    apply Std.not_le.mp
    intro h
    have hh := OrderedRing.mul_le_mul_of_nonneg_right h (show 0 ≤ s by grind)
    grind
  have high : 4*s < 6 := by
    apply Std.not_le.mp
    intro h
    have hh := OrderedRing.mul_le_mul_of_nonneg_right h (show 0 ≤ s by grind)
    grind
  have g : 0 < 4*s-1 := by grind
  have hdiv : 1/(4*s-1) * (4*s-1) = 1 := Field.div_mul_cancel (by grind)
  have pos : 0 < (1:R)/(4*s-1) := by
    apply Std.not_le.mp
    intro h
    have hh := OrderedRing.mul_le_mul_of_nonneg_right h (show 0 ≤ 4*s-1 by grind)
    grind
  constructor
  · have hx := OrderedRing.mul_lt_mul_of_pos_left (show 4*s-1 < 5 by grind) pos
    have hf : (1:R)/5 * 5 = 1 := Field.div_mul_cancel (by grind)
    apply Std.not_le.mp
    intro h
    have hh := OrderedRing.mul_le_mul_of_nonneg_right h (show 0 ≤ (5:R) by grind)
    grind
  · have hr : (1:R) < 2 := by grind
    have bound := (concentration energy kinetic near far pairBound low hr).2
    rw [show (2:R)-1 = 1 by grind] at bound
    exact bound

end Algebra

/-- A domain of admissible functions avoids requiring an expectation
on all functions, including unbounded or nonmeasurable ones. The only
averaging properties used below are monotonicity and constant preservation.
A finite probability space, for instance, can admit every function. -/
structure Mean (X : Type) (R : Type) [LE R] where
  admissible : (X → R) → Prop
  eval : (f : X → R) → admissible f → R
  constants : ∀ c, admissible (fun _ => c)
  fixed : ∀ c, eval (fun _ => c) (constants c) = c
  monotone : ∀ f g hf hg, (∀ x, f x ≤ g x) → eval f hf ≤ eval g hg

/-- Average over the first draw. At centre x the chance of a second
independent draw landing within L is the ball fraction mass x. -/
theorem pair_upper_bound {R X : Type} [LE R] (avg : Mean X R) (mass : X → R)
    (ok : avg.admissible mass) {F : R} (upper : ∀ x, mass x ≤ F) :
    avg.eval mass ok ≤ F := by
  have bound := avg.monotone mass (fun _ => F) ok (avg.constants F) upper
  rw [avg.fixed] at bound
  exact bound

variable {R : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

/-- Even without an attained supremum, some ball has more than a fifth.
The hypotheses refer to one instant and do not fix a centre across time. -/
theorem example_some_ball {X : Type} (avg : Mean X R) (mass : X → R)
    (ok : avg.admissible mass) {s T A B : R}
    (hs : 0 < s) (h2 : s*s = 2)
    (energy : 2 + T = A + B) (kinetic : 0 ≤ T)
    (near : A ≤ avg.eval mass ok * (4*s))
    (far : B ≤ (1-avg.eval mass ok)*1) :
    ∃ x, 1/5 < mass x := by
  apply Classical.byContradiction
  intro h
  have upper : ∀ x, mass x ≤ 1/5 := by
    intro x
    apply Std.not_lt.mp
    intro hx
    exact h ⟨x, hx⟩
  have bound := pair_upper_bound avg mass ok upper
  obtain ⟨lt, le⟩ := example_bound hs h2 energy kinetic near far bound
  exact (Std.not_le.mpr lt) le

end Binding

#print axioms Binding.quotient_bound
#print axioms Binding.concentration
#print axioms Binding.example_bound
#print axioms Binding.pair_upper_bound
#print axioms Binding.example_some_ball

