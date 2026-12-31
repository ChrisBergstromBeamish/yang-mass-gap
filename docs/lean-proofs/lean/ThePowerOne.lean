import ChainOfFrames

/-!
# The power one

`X` changes with the time `t`, and its change in time is at most a number times `X`: the power 1. The main
theorem, `the_power_one`, says:

1. When the number is the same `k` at all times, `X` never passes `X(0) e^(k t)`, whatever the signs of `k` and `X`.
2. So for an `X` that is never negative there is no zero in the denominator at any finite time: `X` stays limited
   before every time `T`.
3. When the number is `c |V|^q`, with `c` and `X` never negative and `V` a second quantity that may change with
   the time: if `X` does not stay limited before `T`, then `V` does not either.

Nothing in this file is taken from physics.
-/

open Set Filter Topology

namespace ThePowerOne

open AtMostAtLeast ChainOfFrames

/-- `x` rises in time no faster than `φ x`, at every `t` in `s`: the power 1 of `x`, times a number `φ t`
that may change with the time. -/
def RateAtMostTimes (φ x : ℝ → ℝ) (s : Set ℝ) : Prop :=
  ∀ t ∈ s, ∃ r : ℝ, HasDerivAt x r t ∧ r ≤ φ t * x t

/-- 1. The power 1: `x` never passes `x(0) e^(k t)`. For every `k` and every `x`, of either sign. -/
theorem never_passes (k : ℝ) {T : ℝ} {x : ℝ → ℝ} (hx : RateAtMostTimes (fun _ => k) x (Ico 0 T)) :
    ∀ t ∈ Ico 0 T, x t ≤ x 0 * Real.exp (k * t) := fun t ht =>
  sub_nonpos.mp (never_more_than_zero (K := k) (T := t) (φ := fun _ => k)
    (w := fun τ => x τ - x 0 * Real.exp (k * τ)) (by simp) (fun τ hτ => by
      obtain ⟨r, hr, hr2⟩ := hx τ ⟨hτ.1, lt_of_le_of_lt hτ.2 ht.2⟩
      refine ⟨_, hr.sub (((hasDerivAt_id τ).const_mul k).exp.const_mul (x 0)), ?_⟩
      simp only [id]
      linear_combination hr2) (fun _ _ => le_rfl) t (right_mem_Icc.mpr ht.1))

/-- 2. The power 1 has no zero in the denominator at any finite time: `x`, never negative, stays limited before
every time `T`. -/
theorem no_zero (k : ℝ) {T : ℝ} {x : ℝ → ℝ} (hpos : ∀ t ∈ Ico 0 T, 0 ≤ x t)
    (hx : RateAtMostTimes (fun _ => k) x (Ico 0 T)) : Limited x T := by
  refine ⟨x 0 * Real.exp (|k| * T), fun t ht => ?_⟩
  rw [abs_of_nonneg (hpos t ht)]
  refine le_trans (never_passes k hx t ht) (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_)
    (hpos 0 ⟨le_rfl, lt_of_le_of_lt ht.1 ht.2⟩))
  exact mul_le_mul (le_abs_self k) ht.2.le ht.1 (abs_nonneg k)

/-- 3. What a zero needs. The rate of change of `x` is at most `c |v|^q x`, with a second quantity `v` that may
change with the time. If `x` does not stay limited before `T`, then `v` does not stay limited before `T` either:
`v` passes every number before the zero. -/
theorem a_zero_needs (q : ℕ) {c T : ℝ} {x v : ℝ → ℝ} (hc : 0 ≤ c) (hpos : ∀ t ∈ Ico 0 T, 0 ≤ x t)
    (hx : RateAtMostTimes (fun t => c * |v t| ^ q) x (Ico 0 T)) (hnot : ¬ Limited x T) : ¬ Limited v T := by
  rintro ⟨C, hC⟩
  refine hnot (no_zero (c * C ^ q) hpos fun t ht => ?_)
  obtain ⟨r, hr, hr2⟩ := hx t ht
  exact ⟨r, hr, le_trans hr2 (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) (hC t ht) q) hc) (hpos t ht))⟩

/-- **The power one.** The three statements, in order. -/
theorem the_power_one :
    (∀ (k T : ℝ) (x : ℝ → ℝ), RateAtMostTimes (fun _ => k) x (Ico 0 T) →
      ∀ t ∈ Ico 0 T, x t ≤ x 0 * Real.exp (k * t)) ∧
    (∀ (k T : ℝ) (x : ℝ → ℝ), (∀ t ∈ Ico 0 T, 0 ≤ x t) → RateAtMostTimes (fun _ => k) x (Ico 0 T) →
      Limited x T) ∧
    (∀ (q : ℕ) (c T : ℝ) (x v : ℝ → ℝ), 0 ≤ c → (∀ t ∈ Ico 0 T, 0 ≤ x t) →
      RateAtMostTimes (fun t => c * |v t| ^ q) x (Ico 0 T) → ¬ Limited x T → ¬ Limited v T) :=
  ⟨@never_passes, @no_zero, @a_zero_needs⟩

end ThePowerOne
