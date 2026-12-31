import InfinitelyDivisibleOwnPowers
import ZeroInTheDenominator

/-!
# Term by term

What this file shows.

1. `term_by_term`. A formula that writes `X` out as a sum of terms: yes. When every term comes out with the
   same power of `N`, from 1, 2, 3, ..., and the sum is not 0 everywhere, the sum meets the four constraints.
   When every term can be differentiated as often as you like, so can the sum. Each term is checked alone. The
   one thing checked across the terms is that their powers of `N` are the same
   (`InfinitelyDivisibleOwnPowers.two_powers`: with two different powers `N` does not come out).

2. `not_term_by_term`. A formula that gives only how `X` changes: no, for constraint 2. A class of formulas,
   one for every whole number `n` and every pair of numbers `k`, `l`:
   change of `X` in time = `k X Y^(n+1)`, change of `Y` in time = `l X^(n+1) Y`.
   - The first term alone: every start goes on for all time (`first_term_goes_on`).
   - The second term alone: every start goes on for all time (`second_term_goes_on`).
   - The two terms together: from every start `a`, `b` with `l a^(n+1) = k b^(n+1)` more than 0, `X` breaks
     down by the time `1/((n+1) l a^(n+1))` (`together_breaks_down`).
   - The change by `N` is the same for all three: `X` and `Y` times `N`, the time times `N^-(n+1)`
     (`comes_out`).
   The reason is in `amount_kept`: together, `l X^(n+1) - k Y^(n+1)` does not change. So `X` obeys
   "change of `X` in time = `l X^(n+2)`", which has the form of `ZeroInTheDenominator` with a zero in the
   denominator.

Nothing in this file is taken from physics.
-/

open Set InfinitelyDivisibleOwnPowers ZeroInTheDenominator

namespace TermByTerm

/-! ## 1. A formula that writes `X` out -/

section written_out

variable {V E J : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **Term by term, for a formula that writes `X` out.** Every term has the same power `p` of `N`, `p` from
1, 2, 3, ...; the sum is not 0 everywhere. Then the sum meets the four constraints. And when every term can
be differentiated `n` times in everything it depends on (`n` may be: as often as you like), so can the sum. -/
theorem term_by_term {S : ℝ → V → V} {s : Finset J} {T : J → V → E} {p : ℕ} (hp : p ≠ 0)
    (hT : ∀ j ∈ s, HasPower S (T j) p) {n : WithTop ℕ∞} (h2 : ∀ j ∈ s, ContDiff ℝ n (T j))
    (h0 : ∃ Y, ∑ j ∈ s, T j Y ≠ 0) :
    MeetsFour S (fun Y => ∑ j ∈ s, T j Y) ∧ ContDiff ℝ n (fun Y => ∑ j ∈ s, T j Y) :=
  ⟨(sum_meets_four_iff (m := fun _ => (p : ℤ)) hT).mpr
      ⟨h0, p, hp, fun _ hk _ => Finset.sum_eq_zero fun _ hj => absurd (Finset.mem_filter.mp hj).2 hk.symm⟩,
    ContDiff.sum h2⟩

end written_out

/-! ## 2. A formula that gives only how `X` changes -/

/-- The class of formulas. `x` and `y` obey, at the time `t`:
change of `X` in time = `p X Y^(n+1)`, change of `Y` in time = `q X^(n+1) Y`.
The first term alone is `q = 0`; the second term alone is `p = 0`. -/
def Obeys (n : ℕ) (p q : ℝ) (x y : ℝ → ℝ) (t : ℝ) : Prop :=
  HasDerivAt x (p * x t * y t ^ (n + 1)) t ∧ HasDerivAt y (q * x t ^ (n + 1) * y t) t

/-- The first term alone: every start goes on for all time, and can be differentiated as often as you
like. -/
theorem first_term_goes_on (n : ℕ) (k a b : ℝ) :
    ∃ x y : ℝ → ℝ, x 0 = a ∧ y 0 = b ∧ ContDiff ℝ ⊤ x ∧ ContDiff ℝ ⊤ y ∧ ∀ t, Obeys n k 0 x y t := by
  refine ⟨fun t => a * Real.exp (k * b ^ (n + 1) * t), fun _ => b, by simp, rfl, by fun_prop, contDiff_const,
    fun t => ⟨?_, ?_⟩⟩
  · have h := (((hasDerivAt_id t).const_mul (k * b ^ (n + 1))).exp).const_mul a
    refine h.congr_deriv ?_
    simp only [id_eq]
    ring
  · exact (hasDerivAt_const t b).congr_deriv (by simp)

/-- The second term alone: every start goes on for all time, and can be differentiated as often as you
like. -/
theorem second_term_goes_on (n : ℕ) (l a b : ℝ) :
    ∃ x y : ℝ → ℝ, x 0 = a ∧ y 0 = b ∧ ContDiff ℝ ⊤ x ∧ ContDiff ℝ ⊤ y ∧ ∀ t, Obeys n 0 l x y t := by
  refine ⟨fun _ => a, fun t => b * Real.exp (l * a ^ (n + 1) * t), rfl, by simp, contDiff_const, by fun_prop,
    fun t => ⟨?_, ?_⟩⟩
  · exact (hasDerivAt_const t a).congr_deriv (by simp)
  · have h := (((hasDerivAt_id t).const_mul (l * a ^ (n + 1))).exp).const_mul b
    refine h.congr_deriv ?_
    simp only [id_eq]
    ring

/-- While the two terms act together, `l X^(n+1) - k Y^(n+1)` does not change. -/
theorem amount_kept (n : ℕ) {k l T : ℝ} {x y : ℝ → ℝ} (h : ∀ t ∈ Icc 0 T, Obeys n k l x y t) :
    ∀ t ∈ Icc 0 T, l * x t ^ (n + 1) - k * y t ^ (n + 1) = l * x 0 ^ (n + 1) - k * y 0 ^ (n + 1) := by
  have hd : ∀ s ∈ Icc 0 T, HasDerivAt (fun s => l * x s ^ (n + 1) - k * y s ^ (n + 1)) 0 s := fun s hs => by
    have h1 := (((h s hs).1.pow (n + 1)).const_mul l).sub (((h s hs).2.pow (n + 1)).const_mul k)
    refine h1.congr_deriv ?_
    simp only [Nat.add_sub_cancel]
    push_cast
    ring
  exact constant_of_has_deriv_right_zero (f := fun s => l * x s ^ (n + 1) - k * y s ^ (n + 1))
    (fun s hs => (hd s hs).continuousAt.continuousWithinAt)
    (fun s hs => (hd s (Ico_subset_Icc_self hs)).hasDerivWithinAt)

/-- The two terms together: from a start with `l a^(n+1) = k b^(n+1)` more than 0, no `X` reaches the time
`1/((n+1) l a^(n+1))`. -/
theorem together_breaks_down (n : ℕ) {k l a b : ℝ} (hpos : 0 < l * a ^ (n + 1))
    (hab : l * a ^ (n + 1) = k * b ^ (n + 1)) :
    ¬ ∃ x y : ℝ → ℝ, x 0 = a ∧ y 0 = b ∧
      ∀ t ∈ Icc 0 (1 / ((n + 1) * l * a ^ (n + 1))), Obeys n k l x y t := by
  rintro ⟨x, y, hx0, hy0, h⟩
  refine breaks_down n hpos ⟨x, hx0, fun t ht => ?_⟩
  have hc := amount_kept n h t ht
  rw [hx0, hy0] at hc
  have h2 : k * y t ^ (n + 1) = l * x t ^ (n + 1) := by linarith
  refine (h t ht).1.congr_deriv ?_
  calc k * x t * y t ^ (n + 1) = x t * (k * y t ^ (n + 1)) := by ring
    _ = x t * (l * x t ^ (n + 1)) := by rw [h2]
    _ = l * x t ^ (n + 2) := by ring

/-- The change by `N` is the same for every formula of the class, each term alone included: `X` and `Y`
times `N`, the time times `N^-(n+1)`. What obeys the formula still obeys it after the change. -/
theorem comes_out (n : ℕ) (p q N : ℝ) {x y : ℝ → ℝ} (h : ∀ t, Obeys n p q x y t) :
    ∀ t, Obeys n p q (fun t => N * x (N ^ (n + 1) * t)) (fun t => N * y (N ^ (n + 1) * t)) t := by
  intro t
  have hl : HasDerivAt (fun t => N ^ (n + 1) * t) (N ^ (n + 1)) t := by
    simpa using (hasDerivAt_id t).const_mul (N ^ (n + 1))
  refine ⟨?_, ?_⟩
  · refine (((h (N ^ (n + 1) * t)).1.comp t hl).const_mul N).congr_deriv ?_
    ring
  · refine (((h (N ^ (n + 1) * t)).2.comp t hl).const_mul N).congr_deriv ?_
    ring

/-- The class is not empty: for every `n` there are numbers that meet what `not_term_by_term` asks. -/
theorem class_not_empty (n : ℕ) :
    ∃ k l a b : ℝ, 0 < l * a ^ (n + 1) ∧ l * a ^ (n + 1) = k * b ^ (n + 1) := ⟨1, 1, 1, 1, by simp, rfl⟩

/-- **Not term by term, for a formula that gives only how `X` changes.** From the same start: the first term
alone goes on for all time, the second term alone goes on for all time, the two together break down. -/
theorem not_term_by_term (n : ℕ) {k l a b : ℝ} (hpos : 0 < l * a ^ (n + 1))
    (hab : l * a ^ (n + 1) = k * b ^ (n + 1)) :
    (∃ x y : ℝ → ℝ, x 0 = a ∧ y 0 = b ∧ ContDiff ℝ ⊤ x ∧ ContDiff ℝ ⊤ y ∧ ∀ t, Obeys n k 0 x y t) ∧
    (∃ x y : ℝ → ℝ, x 0 = a ∧ y 0 = b ∧ ContDiff ℝ ⊤ x ∧ ContDiff ℝ ⊤ y ∧ ∀ t, Obeys n 0 l x y t) ∧
    ¬ ∃ x y : ℝ → ℝ, x 0 = a ∧ y 0 = b ∧
      ∀ t ∈ Icc 0 (1 / ((n + 1) * l * a ^ (n + 1))), Obeys n k l x y t :=
  ⟨first_term_goes_on n k a b, second_term_goes_on n l a b, together_breaks_down n hpos hab⟩

end TermByTerm
