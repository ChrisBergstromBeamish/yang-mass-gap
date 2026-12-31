import WhatTwoFactsPermit
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

/-!
# The facts in hand do not decide, and a fact that would

Two facts about an amount `x` in time: it changes at most as fast as `k x^(m+2)`, and its total over time is
limited. A zero is a finite time towards which `x` does not stay limited.

1. The two facts do not decide. With one and the same limit `B` on the total, one `x` has no zero at all and
   another has infinitely many, all before one time.
2. The fact that is missing, exactly. Up to a time `T`, `x` stays limited if and only if the total of
   `x^(m+1)` stays limited. For the power 3 that is the total of `x²`.

Nothing in this file is taken from physics, and no fluid is named in it. It does not say that the missing fact
cannot be found.
-/

open Set Filter Topology MeasureTheory

namespace TheFactsDoNotDecide

open AtMostAtLeast WhatTwoFactsPermit

/-- 1. The two facts permit no zero and infinitely many zeros, with one limit `B` on the total for both. -/
theorem two_facts_do_not_decide (m : ℕ) (hm : 1 ≤ m) {k : ℝ} (hk : 0 < k) :
    ∃ B : ℝ,
      (∃ x S : ℝ → ℝ, (∀ t ∈ Ici (0 : ℝ), 0 < x t) ∧ RateAtMost m k x (Ici 0) ∧ TotalOf x S (Ici 0) ∧
        (∀ t' ∈ Ici (0 : ℝ), ∀ t ∈ Ici (0 : ℝ), t' ≤ t → S t - S t' ≤ B) ∧
        ∃ C, ∀ t ∈ Ici (0 : ℝ), x t ≤ C) ∧
      (∃ (τ : ℕ → ℝ) (x : ℝ → ℝ) (S : ℕ → ℝ → ℝ) (U : ℕ → ℝ) (Tend : ℝ),
        StrictMono τ ∧ (∀ i, τ i < Tend) ∧
        (∀ i, ∀ t ∈ Ioo (τ i) (τ (i + 1)), 0 < x t) ∧
        (∀ i, Stretch m k x (S i) (τ i) (τ (i + 1)) (U i)) ∧
        (∀ n, ∑ i ∈ Finset.range n, U i ≤ B)) := by
  obtain ⟨τ, x, S, U, B, Tend, h1, h2, h3, -, h5, h6⟩ := infinitely_many_are_permitted m hm hk
  have hp : ∀ t ∈ Ici (0 : ℝ), 0 < 1 + t := fun t ht => by linarith [mem_Ici.mp ht]
  have h0 : ∀ t : ℝ, HasDerivAt (fun s : ℝ => 1 + s) 1 t := fun t => (hasDerivAt_id' t).const_add 1
  refine ⟨max B 1, ⟨fun t => ((1 + t) ^ 2)⁻¹, fun t => -(1 + t)⁻¹, ?_, ?_, ?_, ?_, 1, ?_⟩,
    τ, x, S, U, Tend, h1, h2, h3, h5, fun n => (h6 n).trans (le_max_left _ _)⟩
  · intro t ht
    have := hp t ht
    positivity
  · intro t ht
    have h := hp t ht
    have hd : HasDerivAt (fun s : ℝ => ((1 + s) ^ 2)⁻¹) _ t := ((h0 t).pow 2).inv (pow_ne_zero 2 h.ne')
    refine ⟨_, hd, ?_⟩
    have h7 : (0 : ℝ) ≤ k * ((1 + t) ^ 2)⁻¹ ^ (m + 2) := by positivity
    have h8 : (0 : ℝ) ≤ ((2 : ℕ) : ℝ) * (1 + t) ^ (2 - 1) * 1 / ((1 + t) ^ 2) ^ 2 := by positivity
    refine le_trans ?_ h7
    show -(((2 : ℕ) : ℝ) * (1 + t) ^ (2 - 1) * 1) / ((1 + t) ^ 2) ^ 2 ≤ 0
    rw [neg_div]
    linarith
  · intro t ht
    have h := hp t ht
    have hd : HasDerivAt (fun s : ℝ => -(1 + s)⁻¹) _ t := ((h0 t).inv h.ne').neg
    refine hd.congr_deriv ?_
    rw [neg_div, neg_neg, one_div]
  · intro t' ht' t ht _
    have h9 : (1 + t')⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by linarith [mem_Ici.mp ht'])
    have h10 : 0 < (1 + t)⁻¹ := inv_pos.mpr (hp t ht)
    have h11 := le_max_right B 1
    show -(1 + t)⁻¹ - -(1 + t')⁻¹ ≤ max B 1
    linarith
  · intro t ht
    exact inv_le_one_of_one_le₀ (one_le_pow₀ (by linarith [mem_Ici.mp ht]))

/-- 2. The missing fact, exactly. `x` is never negative and changes at most as fast as `k x^(m+2)` from the
time 0 up to `T`. Then `x` stays limited up to `T` if and only if the total of `x^(m+1)` does. -/
theorem the_missing_fact (m : ℕ) {k T : ℝ} {x : ℝ → ℝ} (hk : 0 ≤ k) (hT : 0 < T)
    (hpos : ∀ t ∈ Ico 0 T, 0 ≤ x t) (hx : RateAtMost m k x (Ico 0 T)) :
    (∃ C, ∀ t ∈ Ico 0 T, x t ≤ C) ↔
      ∃ (S : ℝ → ℝ) (B : ℝ), TotalOf (fun t => x t ^ (m + 1)) S (Ico 0 T) ∧ ∀ t ∈ Ico 0 T, S t ≤ S 0 + B := by
  constructor
  · rintro ⟨C, hC⟩
    have hin : ∀ s ∈ Iio T, max 0 s ∈ Ico 0 T := fun s hs => ⟨le_max_left _ _, max_lt hT hs⟩
    have hxc : ContinuousOn x (Ico 0 T) := fun t ht => by
      obtain ⟨r, hr, -⟩ := hx t ht
      exact hr.continuousAt.continuousWithinAt
    let g : ℝ → ℝ := fun s => x (max 0 s) ^ (m + 1)
    have hg : ContinuousOn g (Iio T) :=
      (hxc.comp (continuous_const.max continuous_id).continuousOn hin).pow _
    have hC0 : 0 ≤ C := (hpos 0 ⟨le_rfl, hT⟩).trans (hC 0 ⟨le_rfl, hT⟩)
    refine ⟨fun t => ∫ s in (0 : ℝ)..t, g s, C ^ (m + 1) * T, fun t ht => ?_, fun t ht => ?_⟩
    · have hsub : uIcc 0 t ⊆ Iio T := fun s hs => by
        rw [uIcc_of_le ht.1] at hs
        exact lt_of_le_of_lt hs.2 ht.2
      have h := intervalIntegral.integral_hasDerivAt_right ((hg.mono hsub).intervalIntegrable)
        (hg.stronglyMeasurableAtFilter isOpen_Iio t ht.2) (hg.continuousAt (isOpen_Iio.mem_nhds ht.2))
      have he : g t = x t ^ (m + 1) := by simp only [g, max_eq_right ht.1]
      rw [he] at h
      exact h
    · have hb : ∀ s ∈ Set.uIoc 0 t, ‖g s‖ ≤ C ^ (m + 1) := fun s hs => by
        rw [uIoc_of_le ht.1] at hs
        have hs' := hin s (lt_of_le_of_lt hs.2 ht.2)
        rw [Real.norm_of_nonneg (pow_nonneg (hpos _ hs') _)]
        exact pow_le_pow_left₀ (hpos _ hs') (hC _ hs') _
      have h := intervalIntegral.norm_integral_le_of_norm_le_const hb
      rw [sub_zero, abs_of_nonneg ht.1] at h
      have h1 : C ^ (m + 1) * t ≤ C ^ (m + 1) * T := mul_le_mul_of_nonneg_left ht.2.le (pow_nonneg hC0 _)
      have h2 := (le_abs_self _).trans h
      simp only [intervalIntegral.integral_same, zero_add]
      exact h2.trans h1
  · rintro ⟨S, B, hS, hB⟩
    exact ⟨x 0 * Real.exp (k * B), limited_by_the_total m hk hpos hx hS hB⟩

/-- The two together. -/
theorem the_facts_do_not_decide (m : ℕ) (hm : 1 ≤ m) {k : ℝ} (hk : 0 < k) :
    (∃ B : ℝ,
      (∃ x S : ℝ → ℝ, (∀ t ∈ Ici (0 : ℝ), 0 < x t) ∧ RateAtMost m k x (Ici 0) ∧ TotalOf x S (Ici 0) ∧
        (∀ t' ∈ Ici (0 : ℝ), ∀ t ∈ Ici (0 : ℝ), t' ≤ t → S t - S t' ≤ B) ∧
        ∃ C, ∀ t ∈ Ici (0 : ℝ), x t ≤ C) ∧
      (∃ (τ : ℕ → ℝ) (x : ℝ → ℝ) (S : ℕ → ℝ → ℝ) (U : ℕ → ℝ) (Tend : ℝ),
        StrictMono τ ∧ (∀ i, τ i < Tend) ∧
        (∀ i, ∀ t ∈ Ioo (τ i) (τ (i + 1)), 0 < x t) ∧
        (∀ i, Stretch m k x (S i) (τ i) (τ (i + 1)) (U i)) ∧
        (∀ n, ∑ i ∈ Finset.range n, U i ≤ B))) ∧
    ∀ (T : ℝ) (x : ℝ → ℝ), 0 < T → (∀ t ∈ Ico 0 T, 0 ≤ x t) → RateAtMost m k x (Ico 0 T) →
      ((∃ C, ∀ t ∈ Ico 0 T, x t ≤ C) ↔
        ∃ (S : ℝ → ℝ) (B : ℝ), TotalOf (fun t => x t ^ (m + 1)) S (Ico 0 T) ∧
          ∀ t ∈ Ico 0 T, S t ≤ S 0 + B) :=
  ⟨two_facts_do_not_decide m hm hk, fun _ _ hT hpos hx => the_missing_fact m hk.le hT hpos hx⟩

end TheFactsDoNotDecide
