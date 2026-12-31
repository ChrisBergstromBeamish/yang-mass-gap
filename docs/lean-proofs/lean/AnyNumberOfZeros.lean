import NoSmallerPower
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Data.Set.Card
import Mathlib.MeasureTheory.Integral.IntervalIntegral.AbsolutelyContinuousFun

/-!
# From one past, any number of zeros

`H 0, H 1, H 2, …` are amounts in time. A zero is a time towards which `H 1` does not stay limited. The laws
(`ObeysTheLaws`) are these, with `ν` more than 0 and a list of numbers `c n`:

1. the balance: `H 0` falls by `2 ν` times the total of `H 1`, across the zeros as well;
2. the ladder: between zeros, for every `n = 1, 2, 3, …`, `H n` rises no faster than
   `-ν H (n+1) + (c n/ν³) (H 1)² H n`;
3. `H 1` goes to infinity towards every time of `Z` and stays limited near every other time.

The amounts are `H n = m² (P n λ^(2n-1) + Q n)`, with a size `m` and a number `λ` that both change in time. The
`P n`, `Q n` and `c n` are any numbers that meet the five facts written in the theorems.

What is shown:

* `any_set_of_zeros`: one past up to the time `z1` goes on in as many ways as there are sets `Z`. Every closed
  set `Z` of total length 0 that starts at `z1`, ends by `T1`, and whose gaps have a limited sum of square
  roots, is exactly the set of zeros of a history with that past that obeys the laws.
* `any_number_of_zeros`: so from one past there is a history with 1 zero, with 2, with any whole number of
  zeros, and with infinitely many. The laws do not fix the number.
* `roots_are_limited`: the other half. Whatever obeys the laws, the sum of the square roots of the lengths of
  its stretches that end in a zero is at most `√(c 1/(2 ν³)) · H 0 (0)/(2 ν)`.
* `exactly_these_sets`: both halves together. A closed, bounded set of times more than 0, not empty, of total
  length 0, is the set of zeros of something that obeys the laws if and only if that sum is limited.

At a time of `Z` itself `λ` is written as 0. Lean reads `1/0` as 0, so the amount for 0 is `Q 0` there, which is
its limit. For `n ≥ 1` the number that the formula gives at a time of `Z` has no meaning. It is used nowhere: `H 1`
enters there only through its total, and `Z` has total length 0. The case with no zero, from the same start, is in
the file `WithAndWithoutZeros`.

Nothing in this file is taken from physics.
-/

open Set Filter Topology MeasureTheory

namespace AnyNumberOfZeros

open AtMostAtLeast WhatTwoFactsPermit NoSmallerPower

/-! ## The laws, and what is asked of the timing -/

/-- The laws hold for the amounts `H 0, H 1, H 2, …` from the time 0 up to `T`, with the zeros `Z`. -/
def ObeysTheLaws (ν : ℝ) (c : ℕ → ℝ) (Z : Set ℝ) (T : ℝ) (H : ℕ → ℝ → ℝ) : Prop :=
  -- the zeros lie between 0 and `T`, and no amount is negative
  0 < T ∧ (∀ z ∈ Z, 0 < z ∧ z < T) ∧ (∀ n, ∀ t ∈ Icc 0 T \ Z, 0 ≤ H n t) ∧
  -- between zeros `H 0` falls at the rate `2 ν (H 1)`
  (∀ t ∈ Icc 0 T \ Z, HasDerivAt (H 0) (-2 * ν * H 1 t) t) ∧
  -- every step of the ladder, between zeros
  (∀ n, 1 ≤ n → ∀ t ∈ Icc 0 T \ Z, ∃ r, HasDerivAt (H n) r t ∧
    r ≤ -ν * H (n + 1) t + c n / ν ^ 3 * H 1 t ^ 2 * H n t) ∧
  -- the balance of `H 0` holds across the zeros as well
  (IntervalIntegrable (H 1) volume 0 T ∧ ∀ t ∈ Icc 0 T, H 0 t = H 0 0 - 2 * ν * ∫ s in (0 : ℝ)..t, H 1 s) ∧
  -- `H 1` goes to infinity towards each time of `Z`, and stays limited near every other time
  (∀ z ∈ Z, Tendsto (H 1) (𝓝[Zᶜ] z) atTop) ∧ (∀ t ∈ Icc 0 T \ Z, ∃ C, ∀ᶠ s in 𝓝 t, H 1 s ≤ C)

/-- What is asked of the number `λ` in time: off `Z` it is at least 4 and `|λ'| ≤ λ³/32`; it goes to infinity
towards each time of `Z` (at such a time itself it is written as 0); and its total up to `T` is at most `I`. -/
def Timing (I T : ℝ) (Z : Set ℝ) (lam : ℝ → ℝ) : Prop :=
  (IsClosed Z ∧ volume Z = 0 ∧ ∀ z ∈ Z, 0 < z ∧ z < T) ∧ 0 < T ∧
  (∀ t ∈ Ioo (-1) (T + 1) \ Z, 4 ≤ lam t ∧ ∃ r, HasDerivAt lam r t ∧ |r| ≤ lam t ^ 3 / 32) ∧
  (∀ z ∈ Z, lam z = 0 ∧ Tendsto lam (𝓝[Zᶜ] z) atTop) ∧
  ∫⁻ t in Ioc 0 T, ENNReal.ofReal (lam t) ≤ ENNReal.ofReal I

/-! ## The amounts at size 1 -/

/-- The amount for `n` at size 1: `P n λ^(2n-1) + Q n`. For `n = 0` this is `P 0 / λ + Q 0`. -/
noncomputable def Amount (P Q : ℕ → ℝ) (n : ℕ) (l : ℝ) : ℝ := P n * l ^ (2 * (n : ℤ) - 1) + Q n

/-- The amount for `n = 0`. -/
theorem amount_zero (P Q : ℕ → ℝ) (l : ℝ) : Amount P Q 0 l = P 0 * l⁻¹ + Q 0 := by
  simp [Amount]

/-- The amount for `n + 1`. -/
theorem amount_succ (P Q : ℕ → ℝ) (n : ℕ) (l : ℝ) :
    Amount P Q (n + 1) l = P (n + 1) * l ^ (2 * n + 1) + Q (n + 1) := by
  unfold Amount
  congr 2
  rw [← zpow_natCast]
  congr 1
  push_cast
  ring

/-- The amount for `n = 0` stays between two positive numbers. -/
theorem amount_zero_between {P Q : ℕ → ℝ} (h0 : ∀ x, 0 ≤ x → x ≤ 1 / 4 → 0 < Q 0 + P 0 * x) :
    ∃ k1 k2 : ℝ, 0 < k1 ∧ 0 < k2 ∧ ∀ l, l = 0 ∨ 4 ≤ l → k1 ≤ Amount P Q 0 l ∧ Amount P Q 0 l ≤ k2 := by
  have h1 := h0 0 le_rfl (by norm_num)
  have h2 := h0 (1 / 4) (by norm_num) le_rfl
  rw [mul_zero, add_zero] at h1
  refine ⟨min (Q 0) (Q 0 + P 0 * (1 / 4)), max (Q 0) (Q 0 + P 0 * (1 / 4)), lt_min h1 h2, lt_max_of_lt_left h1,
    fun l hl => ?_⟩
  obtain ⟨x, hx, hx0, hx1⟩ : ∃ x, l⁻¹ = x ∧ 0 ≤ x ∧ x ≤ 1 / 4 := by
    refine ⟨_, rfl, ?_⟩
    rcases hl with rfl | hl
    · norm_num
    · exact ⟨by positivity, by rw [one_div]; exact inv_anti₀ (by norm_num) hl⟩
  rw [amount_zero, hx]
  constructor
  · nlinarith [min_le_left (Q 0) (Q 0 + P 0 * (1 / 4)), min_le_right (Q 0) (Q 0 + P 0 * (1 / 4))]
  · nlinarith [le_max_left (Q 0) (Q 0 + P 0 * (1 / 4)), le_max_right (Q 0) (Q 0 + P 0 * (1 / 4))]

/-! ## The total of `λ` -/

/-- A function without jumps off `Z` can be added up over time, when `Z` has total length 0. -/
theorem measurable_off {F : ℝ → ℝ} {Z : Set ℝ} {T : ℝ} (hZ : IsClosed Z) (h0 : volume Z = 0)
    (hF : ∀ t ∈ Ioo (-1) (T + 1) \ Z, ContinuousAt F t) : AEStronglyMeasurable F (volume.restrict (Ioc 0 T)) := by
  have h1 : ContinuousOn F (Icc 0 T \ Z) := fun t ht =>
    (hF t ⟨⟨by linarith [ht.1.1], by linarith [ht.1.2]⟩, ht.2⟩).continuousWithinAt
  have h2 := h1.aestronglyMeasurable (μ := volume) (measurableSet_Icc.diff hZ.measurableSet)
  rwa [Measure.restrict_congr_set ((sdiff_null_ae_eq_self h0).trans Ioc_ae_eq_Icc.symm)] at h2

/-- The total of `λ` up to any time is at most `I`. -/
theorem total_of_the_timing {I T : ℝ} {Z : Set ℝ} {lam : ℝ → ℝ} (hI : 0 ≤ I) (h : Timing I T Z lam) :
    IntegrableOn lam (Ioc 0 T) ∧ ∀ t ∈ Icc 0 T, ∫ s in (0 : ℝ)..t, lam s ≤ I := by
  obtain ⟨⟨hZ, hZ0, -⟩, -, hl, hz, hI2⟩ := h
  have hlam : ∀ t ∈ Ioc 0 T, 0 ≤ lam t := fun t ht => by
    by_cases h1 : t ∈ Z
    · exact (hz t h1).1.ge
    · linarith [(hl t ⟨⟨by linarith [ht.1], by linarith [ht.2]⟩, h1⟩).1]
  have hm := measurable_off hZ hZ0 (F := lam) fun t ht => by
    obtain ⟨-, r, hr, -⟩ := hl t ht
    exact hr.continuousAt
  have h0 : 0 ≤ᵐ[volume.restrict (Ioc 0 T)] lam := (ae_restrict_iff' measurableSet_Ioc).mpr (ae_of_all _ hlam)
  have hint : IntegrableOn lam (Ioc 0 T) :=
    ⟨hm, (hasFiniteIntegral_iff_ofReal h0).mpr (hI2.trans_lt ENNReal.ofReal_lt_top)⟩
  refine ⟨hint, fun t ht => ?_⟩
  rw [intervalIntegral.integral_of_le ht.1]
  refine (setIntegral_mono_set hint h0 (Ioc_subset_Ioc_right ht.2).eventuallySubset).trans ?_
  rw [integral_eq_lintegral_of_nonneg_ae h0 hm]
  exact ENNReal.toReal_le_of_le_ofReal hI hI2

/-! ## The size `m`, set so that the balance of `H 0` holds -/

/-- The square of the size, before the scale `A`:
`(k(0)/k(t)) exp(-2 ν · total from 0 to t of (amount for 1)/k)`, with `k` the amount for 0. -/
noncomputable def SizeSq (ν : ℝ) (P Q : ℕ → ℝ) (lam : ℝ → ℝ) (t : ℝ) : ℝ :=
  Amount P Q 0 (lam 0) / Amount P Q 0 (lam t) *
    Real.exp (-(2 * ν) * ∫ s in (0 : ℝ)..t, Amount P Q 1 (lam s) / Amount P Q 0 (lam s))

/-- What the size does. It never falls below a fixed number `q` and has no jump; its rate between zeros is
`-(2 ν (amount for 1) + k')/k` times itself; and the balance of `H 0` holds, across the zeros as well. The
number `q` does not depend on `λ`. -/
theorem size_facts {ν I : ℝ} (hν : 0 < ν) (hI : 0 ≤ I) {P Q : ℕ → ℝ}
    (h0 : ∀ x, 0 ≤ x → x ≤ 1 / 4 → 0 < Q 0 + P 0 * x) (h1 : ∀ l, 4 ≤ l → 0 ≤ Amount P Q 1 l) :
    ∃ q : ℝ, 0 < q ∧ ∀ (T : ℝ) (Z : Set ℝ) (lam : ℝ → ℝ), Timing I T Z lam →
      (∀ t ∈ Icc 0 T, q ≤ SizeSq ν P Q lam t) ∧ ContinuousOn (SizeSq ν P Q lam) (Icc 0 T) ∧
      (∀ t ∈ Icc 0 T \ Z, ∀ r, HasDerivAt lam r t → HasDerivAt (SizeSq ν P Q lam)
        (SizeSq ν P Q lam t * (-(2 * ν * Amount P Q 1 (lam t) - P 0 * r / lam t ^ 2) / Amount P Q 0 (lam t))) t) ∧
      (∀ t ∈ Icc 0 T \ Z, HasDerivAt (fun s => SizeSq ν P Q lam s * Amount P Q 0 (lam s))
        (-2 * ν * (SizeSq ν P Q lam t * Amount P Q 1 (lam t))) t) ∧
      IntervalIntegrable (fun s => SizeSq ν P Q lam s * Amount P Q 1 (lam s)) volume 0 T ∧
      ∀ t ∈ Icc 0 T, SizeSq ν P Q lam t * Amount P Q 0 (lam t) = SizeSq ν P Q lam 0 * Amount P Q 0 (lam 0) -
        2 * ν * ∫ s in (0 : ℝ)..t, SizeSq ν P Q lam s * Amount P Q 1 (lam s) := by
  obtain ⟨k1, k2, hk1, hk2, hk⟩ := amount_zero_between h0
  obtain ⟨E, hE⟩ : ∃ E, E = |P 1| + |Q 1| := ⟨_, rfl⟩
  have hE0 : 0 ≤ E := by rw [hE]; positivity
  refine ⟨k1 / k2 * Real.exp (-(2 * ν) * (E / k1 * I)), by positivity, fun T Z lam hT => ?_⟩
  obtain ⟨hint, htot⟩ := total_of_the_timing hI hT
  obtain ⟨⟨hZ, hZ0, hZT⟩, hT0, hl, hz, -⟩ := hT
  have hmem : ∀ t ∈ Icc 0 T, t ∈ Ioo (-1) (T + 1) := fun t ht => ⟨by linarith [ht.1], by linarith [ht.2]⟩
  have hae : ∀ᵐ s : ℝ, s ∉ Z := measure_eq_zero_iff_ae_notMem.mp hZ0
  have hT' : T ∈ Icc 0 T := ⟨hT0.le, le_rfl⟩
  have h0' : (0 : ℝ) ∈ Icc 0 T := ⟨le_rfl, hT0.le⟩
  have hkb : ∀ t ∈ Ioo (-1) (T + 1), k1 ≤ Amount P Q 0 (lam t) ∧ Amount P Q 0 (lam t) ≤ k2 := fun t ht => by
    by_cases htZ : t ∈ Z
    · exact hk _ (Or.inl (hz t htZ).1)
    · exact hk _ (Or.inr (hl t ⟨ht, htZ⟩).1)
  -- no jumps
  have hcont : ∀ n, ∀ t ∈ Ioo (-1) (T + 1) \ Z, ContinuousAt (fun s => Amount P Q n (lam s)) t := fun n t ht => by
    obtain ⟨h2, r, hr, -⟩ := hl t ht
    exact ((hr.continuousAt.zpow₀ _ (Or.inl (by linarith))).const_mul _).add_const _
  have hcont0 : ContinuousOn (fun s => Amount P Q 0 (lam s)) (Icc 0 T) := fun t ht => by
    by_cases htZ : t ∈ Z
    · refine ContinuousAt.continuousWithinAt ?_
      have h2 : Amount P Q 0 (lam t) = Q 0 := by simp [amount_zero, (hz t htZ).1]
      rw [ContinuousAt, h2, ← nhdsWithin_univ, ← union_compl_self Z, nhdsWithin_union]
      refine Tendsto.sup ?_ ?_
      · refine tendsto_const_nhds.congr' ?_
        filter_upwards [self_mem_nhdsWithin] with s hs
        simp [amount_zero, (hz s hs).1]
      · have h3 := ((tendsto_inv_atTop_zero.comp (hz t htZ).2).const_mul (P 0)).add_const (Q 0)
        simpa [amount_zero, Function.comp_def] using h3
    · exact (hcont 0 t ⟨hmem t ht, htZ⟩).continuousWithinAt
  -- the number that is added up
  let g : ℝ → ℝ := fun s => Amount P Q 1 (lam s) / Amount P Q 0 (lam s)
  have hgc : ∀ t ∈ Ioo (-1) (T + 1) \ Z, ContinuousAt g t := fun t ht =>
    (hcont 1 t ht).div (hcont 0 t ht) (hk1.trans_le (hkb t ht.1).1).ne'
  have hgb : ∀ s ∈ Icc 0 T \ Z, 0 ≤ g s ∧ g s ≤ E / k1 * lam s := fun s hs => by
    have h2 := (hl s ⟨hmem s hs.1, hs.2⟩).1
    have h3 := (hkb s (hmem s hs.1)).1
    have h4 : Amount P Q 1 (lam s) ≤ E * lam s := by
      have h5 : Amount P Q 1 (lam s) = P 1 * lam s + Q 1 := by simpa using amount_succ P Q 0 (lam s)
      rw [h5, hE, add_mul]
      exact add_le_add (mul_le_mul_of_nonneg_right (le_abs_self _) (by linarith))
        ((le_abs_self _).trans (le_mul_of_one_le_right (abs_nonneg _) (by linarith)))
    refine ⟨div_nonneg (h1 _ h2) (hk1.le.trans h3), ?_⟩
    refine (div_le_div₀ (by positivity) h4 hk1 h3).trans (le_of_eq ?_)
    ring
  have hgi : IntegrableOn g (Ioc 0 T) := by
    refine Integrable.mono' (hint.const_mul (E / k1)) (measurable_off hZ hZ0 hgc) ?_
    filter_upwards [ae_restrict_mem measurableSet_Ioc, ae_restrict_of_ae hae] with s hs hsZ
    obtain ⟨h2, h3⟩ := hgb s ⟨⟨hs.1.le, hs.2⟩, hsZ⟩
    rwa [Real.norm_of_nonneg h2]
  have hsub : ∀ t ∈ Icc 0 T, ∀ F : ℝ → ℝ, IntegrableOn F (Ioc 0 T) → IntervalIntegrable F volume 0 t :=
    fun t ht F hF => (intervalIntegrable_iff_integrableOn_Ioc_of_le ht.1).mpr
      (hF.mono_set (Ioc_subset_Ioc_right ht.2))
  let Φ : ℝ → ℝ := fun t => ∫ s in (0 : ℝ)..t, g s
  have hΦ : ∀ t ∈ Icc 0 T, Φ t ≤ E / k1 * I := fun t ht => by
    have h2 := intervalIntegral.integral_mono_ae_restrict ht.1 (hsub t ht g hgi)
      ((hsub t ht lam hint).const_mul (E / k1)) (by
        filter_upwards [ae_restrict_mem measurableSet_Icc, ae_restrict_of_ae hae] with s hs hsZ
        exact (hgb s ⟨⟨hs.1, hs.2.trans ht.2⟩, hsZ⟩).2)
    rw [intervalIntegral.integral_const_mul] at h2
    exact h2.trans (mul_le_mul_of_nonneg_left (htot t ht) (by positivity))
  have hΦa : AbsolutelyContinuousOnInterval Φ 0 T :=
    (hsub T hT' g hgi).absolutelyContinuousOnInterval_intervalIntegral left_mem_uIcc
  have hΦc : ContinuousOn Φ (Icc 0 T) := uIcc_of_le hT0.le ▸ hΦa.continuousOn
  -- the square of the size times the amount for 0
  let K : ℝ → ℝ := fun t => Amount P Q 0 (lam 0) * Real.exp (-(2 * ν) * Φ t)
  have hSK : SizeSq ν P Q lam = fun t => K t / Amount P Q 0 (lam t) := by
    funext t
    simp only [SizeSq, K, Φ, g]
    ring
  have hK : ∀ t ∈ Ioo (-1) (T + 1), SizeSq ν P Q lam t * Amount P Q 0 (lam t) = K t := fun t ht => by
    rw [hSK]
    exact div_mul_cancel₀ _ (hk1.trans_le (hkb t ht).1).ne'
  have hSc : ContinuousOn (SizeSq ν P Q lam) (Icc 0 T) := by
    rw [hSK]
    exact ContinuousOn.div (continuousOn_const.mul (Real.continuous_exp.comp_continuousOn
      (continuousOn_const.mul hΦc))) hcont0 fun t ht => (hk1.trans_le (hkb t (hmem t ht)).1).ne'
  have hKd : ∀ t ∈ Icc 0 T \ Z, HasDerivAt K (-2 * ν * (SizeSq ν P Q lam t * Amount P Q 1 (lam t))) t :=
    fun t ht => by
    have hV : IsOpen (Ioo (-1) (T + 1) \ Z) := isOpen_Ioo.sdiff hZ
    have ht' : t ∈ Ioo (-1) (T + 1) \ Z := ⟨hmem t ht.1, ht.2⟩
    have h2 : HasDerivAt Φ (g t) t := intervalIntegral.integral_hasDerivAt_right (hsub t ht.1 g hgi)
      (ContinuousOn.stronglyMeasurableAtFilter hV (fun s hs => (hgc s hs).continuousWithinAt) t ht') (hgc t ht')
    refine ((h2.const_mul (-(2 * ν))).exp.const_mul (Amount P Q 0 (lam 0))).congr_deriv ?_
    rw [hSK]
    simp only [K, g]
    ring
  have hEi : IntervalIntegrable (fun s => SizeSq ν P Q lam s * Amount P Q 1 (lam s)) volume 0 T := by
    have h3 : IntervalIntegrable (fun s => P 1 * lam s + Q 1) volume 0 T :=
      ((hsub T hT' lam hint).const_mul _).add intervalIntegrable_const
    refine (h3.congr fun s _ => ?_).continuousOn_mul (uIcc_of_le hT0.le ▸ hSc)
    simp [Amount]
  have hbal : ∀ t ∈ Icc 0 T, K t = K 0 - 2 * ν * ∫ s in (0 : ℝ)..t, SizeSq ν P Q lam s * Amount P Q 1 (lam s) :=
    fun t ht => by
    let F : ℝ → ℝ := fun t => K t + 2 * ν * ∫ s in (0 : ℝ)..t, SizeSq ν P Q lam s * Amount P Q 1 (lam s)
    have h2 : AbsolutelyContinuousOnInterval F 0 T := by
      obtain ⟨R, hR⟩ := hΦa.exists_bound
      have h3 : ContDiffOn ℝ 1 (fun x => Amount P Q 0 (lam 0) * Real.exp (-(2 * ν) * x)) (Icc (-R) R) := by fun_prop
      obtain ⟨L, hL⟩ := h3.exists_lipschitzOnWith one_ne_zero (convex_Icc _ _) isCompact_Icc
      exact (hL.comp_absolutelyContinuousOnInterval (fun s hs => abs_le.mp (hR s hs)) hΦa).add
        ((hEi.absolutelyContinuousOnInterval_intervalIntegral left_mem_uIcc).const_mul (2 * ν))
    obtain ⟨C, hC⟩ := h2.const_of_ae_hasDerivAt_zero (by
      filter_upwards [hae, hEi.ae_hasDerivAt_integral] with s hsZ hs hsT
      exact ((hKd s ⟨uIcc_of_le hT0.le ▸ hsT, hsZ⟩).add ((hs hsT 0 left_mem_uIcc).const_mul (2 * ν))).congr_deriv
        (by ring))
    rw [uIcc_of_le hT0.le] at hC
    have h8 := (hC t ht).trans (hC 0 h0').symm
    simp only [F, intervalIntegral.integral_same, mul_zero, add_zero] at h8
    linarith
  refine ⟨fun t ht => ?_, hSc, fun t ht r hr => ?_, fun t ht => ?_, hEi, fun t ht => ?_⟩
  · have h2 := hkb t (hmem t ht)
    have h3 := hkb 0 (hmem 0 h0')
    refine mul_le_mul (div_le_div₀ (hk1.le.trans h3.1) h3.1 (hk1.trans_le h2.1) h2.2) (Real.exp_le_exp.mpr ?_)
      (Real.exp_pos _).le (div_nonneg (hk1.le.trans h3.1) (hk1.le.trans h2.1))
    linarith [mul_le_mul_of_nonneg_left (hΦ t ht) (by positivity : 0 ≤ 2 * ν)]
  · have h2 := (hl t ⟨hmem t ht.1, ht.2⟩).1
    have h3 : 0 < Amount P Q 0 (lam t) := hk1.trans_le (hkb t (hmem t ht.1)).1
    have hs : HasDerivAt (fun s => Amount P Q 0 (lam s)) (P 0 * (-r / lam t ^ 2)) t := by
      simp only [amount_zero]
      exact ((hr.inv (by linarith : (0 : ℝ) < lam t).ne').const_mul _).add_const _
    have h4 := (hKd t ht).div hs h3.ne'
    rw [← hK t (hmem t ht.1)] at h4
    have h5 : SizeSq ν P Q lam = K / fun s => Amount P Q 0 (lam s) := hSK
    rw [h5] at h4 ⊢
    refine h4.congr_deriv ?_
    field_simp
    ring
  · refine (hKd t ht).congr_of_eventuallyEq ?_
    filter_upwards [Ioo_mem_nhds (hmem t ht.1).1 (hmem t ht.1).2] with s hs using hK s hs
  · rw [hK t (hmem t ht), hK 0 (hmem 0 h0')]
    exact hbal t ht

/-! ## One history obeys the laws, whatever the timing -/

/-- What the given facts say at once: the amounts for `n + 1` are more than 0 from `λ = 4` on, and so are the
number `M` and every `c n`. -/
theorem amounts_positive {M : ℝ} {c P Q : ℕ → ℝ} (hP : ∀ n, 1 ≤ n → 0 < P n)
    (hhalf : ∀ n, 1 ≤ n → ∀ l, 4 ≤ l → 1 / 2 * (P n * l ^ (2 * (n : ℤ) - 1)) ≤ Amount P Q n l)
    (hM : ∀ n : ℕ, 1 ≤ n → ∀ l, 4 ≤ l → Amount P Q (n + 1) l ≤ M * ((n : ℝ) + 1) ^ 8 * l ^ 2 * Amount P Q n l)
    (hc : ∀ n : ℕ, 1 ≤ n → ((n : ℝ) + 1) ^ 8 ≤ M * c n) :
    (∀ (n : ℕ) (l : ℝ), 4 ≤ l → 1 / 2 * (P (n + 1) * l ^ (2 * n + 1)) ≤ Amount P Q (n + 1) l) ∧
      (∀ (n : ℕ) (l : ℝ), 4 ≤ l → 0 < Amount P Q (n + 1) l) ∧ 0 < M ∧ ∀ n : ℕ, 1 ≤ n → 0 < c n := by
  have h1 : ∀ (n : ℕ) (l : ℝ), 4 ≤ l → 1 / 2 * (P (n + 1) * l ^ (2 * n + 1)) ≤ Amount P Q (n + 1) l :=
    fun n l hl => by
      have h := hhalf (n + 1) (by omega) l hl
      rwa [show (2 * ((n + 1 : ℕ) : ℤ) - 1) = ((2 * n + 1 : ℕ) : ℤ) by push_cast; ring, zpow_natCast] at h
  have h2 : ∀ (n : ℕ) (l : ℝ), 4 ≤ l → 0 < Amount P Q (n + 1) l := fun n l hl => by
    have h3 := hP (n + 1) (by omega)
    have h4 : 0 < 1 / 2 * (P (n + 1) * l ^ (2 * n + 1)) := by positivity
    exact h4.trans_le (h1 n l hl)
  have h5 : 0 < M := by
    have h6 := (h2 1 4 le_rfl).trans_le (hM 1 le_rfl 4 le_rfl)
    have h7 := h2 0 4 le_rfl
    norm_num at h6 h7 ⊢
    nlinarith
  exact ⟨h1, h2, h5, fun n hn =>
    pos_of_mul_pos_right ((by positivity : (0 : ℝ) < ((n : ℝ) + 1) ^ 8).trans_le (hc n hn)) h5.le⟩

/-- **One scale for every timing.** There is one number `A` such that for every closed set `Z` of total length 0
and every `λ` with the timing `I`, the history with the size `m = A √SizeSq` obeys the laws with the zeros `Z`,
every step of the ladder at once. The rate of `H 1` stays within `s m³ λ³` of `-2 ν (H 2)`. -/
theorem one_scale {ν I s M : ℝ} (hν : 0 < ν) (hI : 0 ≤ I) (hs : 0 < s) {c P Q : ℕ → ℝ}
    (h0 : ∀ x, 0 ≤ x → x ≤ 1 / 4 → 0 < Q 0 + P 0 * x) (hP : ∀ n, 1 ≤ n → 0 < P n)
    (hhalf : ∀ n, 1 ≤ n → ∀ l, 4 ≤ l → 1 / 2 * (P n * l ^ (2 * (n : ℤ) - 1)) ≤ Amount P Q n l)
    (hM : ∀ n : ℕ, 1 ≤ n → ∀ l, 4 ≤ l → Amount P Q (n + 1) l ≤ M * ((n : ℝ) + 1) ^ 8 * l ^ 2 * Amount P Q n l)
    (hc : ∀ n : ℕ, 1 ≤ n → ((n : ℝ) + 1) ^ 8 ≤ M * c n) :
    ∃ A : ℝ, 0 < A ∧ ∀ (T : ℝ) (Z : Set ℝ) (lam : ℝ → ℝ), Timing I T Z lam →
      (∀ t ∈ Icc 0 T, 0 < A * √(SizeSq ν P Q lam t)) ∧
      ContinuousOn (fun t => A * √(SizeSq ν P Q lam t)) (Icc 0 T) ∧
      ObeysTheLaws ν c Z T (fun n t => (A * √(SizeSq ν P Q lam t)) ^ 2 * Amount P Q n (lam t)) ∧
      ∀ t ∈ Icc 0 T \ Z, ∃ r,
        HasDerivAt (fun t => (A * √(SizeSq ν P Q lam t)) ^ 2 * Amount P Q 1 (lam t)) r t ∧
        |r + 2 * ν * ((A * √(SizeSq ν P Q lam t)) ^ 2 * Amount P Q 2 (lam t))| ≤
          s * (A * √(SizeSq ν P Q lam t)) ^ 3 * lam t ^ 3 := by
  obtain ⟨k1, k2, hk1, -, hk⟩ := amount_zero_between h0
  obtain ⟨hhalf', hpos, hM0, hc0⟩ := amounts_positive hP hhalf hM hc
  have hP1 := hP 1 le_rfl
  obtain ⟨q, hq, hsize⟩ := size_facts hν hI h0 fun l hl => (hpos 0 l hl).le
  -- the numbers from which `A` is made
  obtain ⟨E, hE⟩ : ∃ E, E = P 1 + |Q 1| := ⟨_, rfl⟩
  have hE0 : 0 < E := by rw [hE]; positivity
  have hEl : ∀ l, 4 ≤ l → Amount P Q 1 l ≤ E * l := fun l hl => by
    have h2 : Amount P Q 1 l = P 1 * l + Q 1 := by simpa using amount_succ P Q 0 l
    rw [h2, hE, add_mul]
    linarith [(le_abs_self (Q 1)).trans (le_mul_of_one_le_right (abs_nonneg _) (by linarith : 1 ≤ l))]
  obtain ⟨a0, ha0⟩ : ∃ a0, a0 = |P 0| / (32 * k1) := ⟨_, rfl⟩
  have ha00 : 0 ≤ a0 := by rw [ha0]; positivity
  obtain ⟨C, hC⟩ : ∃ C, C = a0 + 1 + ν * M := ⟨_, rfl⟩
  have hC0 : 0 < C := by rw [hC]; positivity
  obtain ⟨C2, hC2⟩ : ∃ C2, C2 = (a0 + 2 * ν * E / k1) * E + E + 512 * ν * M * E := ⟨_, rfl⟩
  have hC20 : 0 < C2 := by rw [hC2]; positivity
  obtain ⟨A, hA1, hA2, hA3⟩ : ∃ A : ℝ, 1 ≤ A ∧ M * C * ν ^ 3 ≤ A ^ 4 * (q * P 1 / 2) ^ 2 ∧ C2 ≤ s * (A * √q) := by
    have h2 : 0 < M * C * ν ^ 3 / (q * P 1 / 2) ^ 2 := by positivity
    have h3 : 0 < C2 / (s * √q) := by positivity
    have h4 : 1 ≤ 1 + M * C * ν ^ 3 / (q * P 1 / 2) ^ 2 + C2 / (s * √q) := by linarith
    refine ⟨_, h4, ?_, ?_⟩
    · refine le_trans ?_ (mul_le_mul_of_nonneg_right (le_self_pow₀ h4 (by norm_num)) (by positivity))
      rw [← div_le_iff₀ (by positivity)]
      linarith
    · rw [mul_left_comm, ← div_le_iff₀ (by positivity)]
      linarith
  have hA0 : 0 < A := by linarith
  refine ⟨A, hA0, fun T Z lam hT => ?_⟩
  obtain ⟨hlow, hScont, hSd, hS0, hSint, hSbal⟩ := hsize T Z lam hT
  obtain ⟨⟨-, -, hZT⟩, hT0, hl, hz, -⟩ := hT
  have hmem : ∀ t ∈ Icc 0 T \ Z, t ∈ Ioo (-1) (T + 1) \ Z := fun t ht =>
    ⟨⟨by linarith [ht.1.1], by linarith [ht.1.2]⟩, ht.2⟩
  have hsq : ∀ t, 0 ≤ SizeSq ν P Q lam t → (A * √(SizeSq ν P Q lam t)) ^ 2 = A ^ 2 * SizeSq ν P Q lam t :=
    fun t ht => by rw [mul_pow, Real.sq_sqrt ht]
  have hsqI : ∀ t ∈ Icc 0 T, (A * √(SizeSq ν P Q lam t)) ^ 2 = A ^ 2 * SizeSq ν P Q lam t :=
    fun t ht => hsq t (hq.le.trans (hlow t ht))
  have hnear : ∀ (n : ℕ), ∀ t ∈ Icc 0 T \ Z, ∀ r,
      HasDerivAt (fun s => A ^ 2 * (SizeSq ν P Q lam s * Amount P Q n (lam s))) r t →
      HasDerivAt (fun s => (A * √(SizeSq ν P Q lam s)) ^ 2 * Amount P Q n (lam s)) r t := fun n t ht r hr => by
    obtain ⟨-, r', hr', -⟩ := hl t (hmem t ht)
    refine hr.congr_of_eventuallyEq ?_
    filter_upwards [(hSd t ht r' hr').continuousAt.eventually_const_lt (hq.trans_le (hlow t ht.1))] with s hs
    rw [hsq s hs.le, mul_assoc]
  -- the rate for `n + 1`
  have hrate : ∀ n, ∀ t ∈ Icc 0 T \ Z, ∃ ρ e : ℝ,
      HasDerivAt (fun s => (A * √(SizeSq ν P Q lam s)) ^ 2 * Amount P Q (n + 1) (lam s))
        (A ^ 2 * SizeSq ν P Q lam t * (ρ * Amount P Q (n + 1) (lam t) + e)) t ∧
      ρ ≤ a0 * lam t ∧ |ρ| ≤ (a0 + 2 * ν * E / k1) * lam t ∧
      |e| ≤ (2 * n + 1) / 16 * lam t ^ 2 * Amount P Q (n + 1) (lam t) := fun n t ht => by
    obtain ⟨h2, r, hr, hr1⟩ := hl t (hmem t ht)
    have hl0 : 0 < lam t := by linarith
    have hkt := (hk _ (Or.inr h2)).1
    have hkt0 := hk1.trans_le hkt
    have h3 : HasDerivAt (fun s => Amount P Q (n + 1) (lam s))
        (P (n + 1) * (((2 * n + 1 : ℕ) : ℝ) * lam t ^ (2 * n + 1 - 1) * r)) t := by
      simp only [amount_succ]
      exact ((hr.pow (2 * n + 1)).const_mul _).add_const _
    have h4 := hnear (n + 1) t ht _ (((hSd t ht r hr).mul h3).const_mul (A ^ 2))
    have h5 : |P 0 * r / lam t ^ 2 / Amount P Q 0 (lam t)| ≤ a0 * lam t := by
      rw [abs_div, abs_div, abs_mul, abs_of_pos hkt0, abs_of_pos (by positivity : 0 < lam t ^ 2)]
      have h6 : |P 0| * |r| / lam t ^ 2 ≤ |P 0| * lam t / 32 := by
        rw [div_le_iff₀ (by positivity)]
        exact (mul_le_mul_of_nonneg_left hr1 (abs_nonneg _)).trans (le_of_eq (by ring))
      refine (div_le_div₀ (by positivity) h6 hk1 hkt).trans (le_of_eq ?_)
      rw [ha0]
      field_simp
    have h7 : 0 ≤ 2 * ν * Amount P Q 1 (lam t) / Amount P Q 0 (lam t) := by
      have := hpos 0 _ h2
      positivity
    have h8 : 2 * ν * Amount P Q 1 (lam t) / Amount P Q 0 (lam t) ≤ 2 * ν * E / k1 * lam t := by
      have h9 := mul_le_mul_of_nonneg_left (hEl _ h2) (by positivity : 0 ≤ 2 * ν)
      exact (div_le_div₀ (by positivity) h9 hk1 hkt).trans (le_of_eq (by ring))
    have h10 : -(2 * ν * Amount P Q 1 (lam t) - P 0 * r / lam t ^ 2) / Amount P Q 0 (lam t) =
        P 0 * r / lam t ^ 2 / Amount P Q 0 (lam t) - 2 * ν * Amount P Q 1 (lam t) / Amount P Q 0 (lam t) := by
      ring
    refine ⟨-(2 * ν * Amount P Q 1 (lam t) - P 0 * r / lam t ^ 2) / Amount P Q 0 (lam t),
      P (n + 1) * (((2 * n + 1 : ℕ) : ℝ) * lam t ^ (2 * n + 1 - 1) * r), h4.congr_deriv (by ring), ?_, ?_, ?_⟩
    · rw [h10]
      linarith [le_abs_self (P 0 * r / lam t ^ 2 / Amount P Q 0 (lam t))]
    · rw [h10, add_mul]
      refine (abs_sub _ _).trans (add_le_add h5 ?_)
      rwa [abs_of_nonneg h7]
    · have h11 := hP (n + 1) (by omega)
      rw [Nat.add_sub_cancel, abs_mul, abs_mul, abs_of_pos h11, abs_of_nonneg (by positivity)]
      push_cast
      have h12 : 0 ≤ P (n + 1) * ((2 * (n : ℝ) + 1) * lam t ^ (2 * n)) := by positivity
      have h13 : 0 ≤ (2 * (n : ℝ) + 1) / 16 * lam t ^ 2 := by positivity
      refine le_trans (le_of_eq (by ring)) ((mul_le_mul_of_nonneg_left hr1 h12).trans ?_)
      refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left (hhalf' n _ h2) h13)
      ring
  refine ⟨fun t ht => mul_pos hA0 (Real.sqrt_pos.mpr (hq.trans_le (hlow t ht))),
    continuousOn_const.mul hScont.sqrt, ⟨hT0, hZT, fun n t ht => ?_, fun t ht => ?_, fun n hn t ht => ?_,
    ⟨?_, fun t ht => ?_⟩, fun z hzZ => ?_, fun t ht => ?_⟩, fun t ht => ?_⟩
  · refine mul_nonneg (sq_nonneg _) ?_
    have h2 := (hl t (hmem t ht)).1
    cases n with
    | zero => exact hk1.le.trans (hk _ (Or.inr h2)).1
    | succ n => exact (hpos n _ h2).le
  · refine (hnear 0 t ht _ ((hS0 t ht).const_mul (A ^ 2))).congr_deriv ?_
    simp only [hsqI t ht.1]
    ring
  · -- the ladder
    obtain ⟨j, rfl⟩ : ∃ j, n = j + 1 := ⟨n - 1, by omega⟩
    obtain ⟨ρ, e, hd, hρ, -, he⟩ := hrate j t ht
    have h2 := (hl t (hmem t ht)).1
    have hb := hlow t ht.1
    have hb0 := hq.trans_le hb
    have hcj := hc0 (j + 1) (by omega)
    have h3 := hc (j + 1) (by omega)
    have h4 := hM (j + 1) (by omega) _ h2
    have h5 : 1 / 2 * (P 1 * lam t) ≤ Amount P Q 1 (lam t) := by simpa using hhalf' 0 _ h2
    have hh := hpos j _ h2
    refine ⟨_, hd, ?_⟩
    simp only [hsqI t ht.1]
    obtain ⟨X, hX⟩ : ∃ X, X = (((j + 1 : ℕ) : ℝ) + 1) ^ 8 := ⟨_, rfl⟩
    rw [← hX] at h3 h4
    have hX1 : (2 * (j : ℝ) + 1) / 16 ≤ X ∧ 1 ≤ X := by
      have h6 : 1 ≤ ((j + 1 : ℕ) : ℝ) + 1 := by push_cast; linarith [(Nat.cast_nonneg j : (0 : ℝ) ≤ j)]
      have h7 := le_self_pow₀ h6 (by norm_num : 8 ≠ 0)
      rw [← hX] at h7
      push_cast at h6 h7
      constructor <;> linarith [(Nat.cast_nonneg j : (0 : ℝ) ≤ j)]
    generalize Amount P Q (j + 1) (lam t) = h at *
    generalize Amount P Q (j + 1 + 1) (lam t) = h' at *
    generalize Amount P Q 1 (lam t) = h1 at *
    generalize SizeSq ν P Q lam t = b at *
    generalize lam t = l at *
    have hlh : 0 < l ^ 2 * h := by positivity
    have h8 : ρ * h ≤ a0 * X * (l ^ 2 * h) := by
      have h9 : a0 * l ≤ a0 * X * l ^ 2 := by
        have h10 : l ≤ X * l ^ 2 := by nlinarith
        linarith [mul_le_mul_of_nonneg_left h10 ha00]
      linarith [mul_le_mul_of_nonneg_right (hρ.trans h9) hh.le]
    have h11 : e ≤ X * (l ^ 2 * h) := by
      linarith [le_abs_self e, mul_le_mul_of_nonneg_right hX1.1 hlh.le]
    have h12 : ν * h' ≤ ν * M * X * (l ^ 2 * h) := by linarith [mul_le_mul_of_nonneg_left h4 hν.le]
    have h13 : ρ * h + e + ν * h' ≤ C * (M * c (j + 1)) * (l ^ 2 * h) := by
      have h14 := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left h3 hC0.le) hlh.le
      rw [hC] at h14 ⊢
      linarith
    have h15 : A ^ 4 * (q * P 1 / 2) ^ 2 * l ^ 2 ≤ (A ^ 2 * b * h1) ^ 2 := by
      have h16 : A ^ 2 * q * (1 / 2 * (P 1 * l)) ≤ A ^ 2 * b * h1 :=
        mul_le_mul (mul_le_mul_of_nonneg_left hb (by positivity)) h5 (by positivity) (by positivity)
      refine le_trans (le_of_eq (by ring)) (pow_le_pow_left₀ (by positivity) h16 2)
    have h17 : C * (M * c (j + 1)) * (l ^ 2 * h) ≤ c (j + 1) / ν ^ 3 * (A ^ 2 * b * h1) ^ 2 * h := by
      have h18 := mul_le_mul_of_nonneg_left ((mul_le_mul_of_nonneg_right hA2 (sq_nonneg l)).trans h15)
        (by positivity : 0 ≤ c (j + 1) / ν ^ 3 * h)
      refine le_trans (le_of_eq ?_) (h18.trans (le_of_eq (by ring)))
      field_simp
    have h19 := mul_le_mul_of_nonneg_left (h13.trans h17) (by positivity : 0 ≤ A ^ 2 * b)
    linarith
  · refine (hSint.const_mul (A ^ 2)).congr fun t ht => ?_
    rw [uIoc_of_le hT0.le] at ht
    simp only [hsqI t ⟨ht.1.le, ht.2⟩]
    ring
  · have h2 : ∫ s in (0 : ℝ)..t, (A * √(SizeSq ν P Q lam s)) ^ 2 * Amount P Q 1 (lam s) =
        A ^ 2 * ∫ s in (0 : ℝ)..t, SizeSq ν P Q lam s * Amount P Q 1 (lam s) := by
      rw [← intervalIntegral.integral_const_mul]
      refine intervalIntegral.integral_congr fun s hs => ?_
      rw [uIcc_of_le ht.1] at hs
      simp only [hsqI s ⟨hs.1, hs.2.trans ht.2⟩]
      ring
    simp only [h2, hsqI t ht, hsqI 0 ⟨le_rfl, hT0.le⟩]
    linear_combination A ^ 2 * hSbal t ht
  · have h2 : ∀ᶠ t in 𝓝[Zᶜ] z, A ^ 2 * q * (1 / 2 * P 1) * lam t ≤
        (A * √(SizeSq ν P Q lam t)) ^ 2 * Amount P Q 1 (lam t) := by
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds (Icc_mem_nhds (hZT z hzZ).1 (hZT z hzZ).2)]
        with t htZ htT
      have h3 := (hl t (hmem t ⟨htT, htZ⟩)).1
      have h4 : 1 / 2 * (P 1 * lam t) ≤ Amount P Q 1 (lam t) := by simpa using hhalf' 0 _ h3
      rw [hsqI t htT]
      refine le_trans (le_of_eq (by ring)) (mul_le_mul (mul_le_mul_of_nonneg_left (hlow t htT) (sq_nonneg A)) h4
        (by positivity) (mul_nonneg (sq_nonneg A) (hq.le.trans (hlow t htT))))
    exact tendsto_atTop_mono' _ h2 ((hz z hzZ).2.const_mul_atTop (by positivity))
  · obtain ⟨ρ, e, hd, -⟩ := hrate 0 t ht
    exact ⟨_, (hd.continuousAt.eventually_lt continuousAt_const (lt_add_one _)).mono fun s hs => hs.le⟩
  · -- the room for the exact law of `H 1`
    obtain ⟨ρ, e, hd, -, hρ, he⟩ := hrate 0 t ht
    have h2 := (hl t (hmem t ht)).1
    have hb := hlow t ht.1
    have hb0 := hq.trans_le hb
    refine ⟨_, hd, ?_⟩
    have h3 : C2 ≤ s * (A * √(SizeSq ν P Q lam t)) :=
      hA3.trans (mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left (Real.sqrt_le_sqrt hb) hA0.le) hs.le)
    have h4 : s * (A * √(SizeSq ν P Q lam t)) ^ 3 * lam t ^ 3 =
        A ^ 2 * SizeSq ν P Q lam t * (s * (A * √(SizeSq ν P Q lam t)) * lam t ^ 3) := by
      rw [← hsqI t ht.1]
      ring
    rw [h4, hsqI t ht.1]
    have h5 := hpos 0 _ h2
    have h6 := hEl _ h2
    have h7 := hM 1 le_rfl _ h2
    have h8 := hpos 1 _ h2
    norm_num at h5 h7 h8 he ⊢
    generalize Amount P Q 1 (lam t) = h at *
    generalize Amount P Q 2 (lam t) = h' at *
    generalize SizeSq ν P Q lam t = b at *
    generalize lam t = l at *
    have hl0 : 0 < l := by linarith
    have h9 : |ρ * h| ≤ (a0 + 2 * ν * E / k1) * E * l ^ 3 := by
      rw [abs_mul, abs_of_pos h5]
      have h10 : 0 ≤ (a0 + 2 * ν * E / k1) := by positivity
      refine (mul_le_mul hρ h6 h5.le (by positivity)).trans ?_
      have h11 : l ^ 2 ≤ l ^ 3 := pow_le_pow_right₀ (by linarith) (by norm_num)
      refine le_trans (le_of_eq (by ring)) (mul_le_mul_of_nonneg_left h11 (mul_nonneg h10 hE0.le))
    have h12 : l ^ 2 * h ≤ E * l ^ 3 :=
      (mul_le_mul_of_nonneg_left h6 (sq_nonneg l)).trans (le_of_eq (by ring))
    have h13 : |2 * ν * h'| ≤ 512 * ν * M * E * l ^ 3 := by
      rw [abs_of_pos (by positivity)]
      have h14 := mul_le_mul_of_nonneg_left h7 (by positivity : 0 ≤ 2 * ν)
      have h15 := mul_le_mul_of_nonneg_left h12 (by positivity : 0 ≤ 512 * ν * M)
      linarith
    have h16 : 0 < E * l ^ 3 := by positivity
    have h17 : |ρ * h + e + 2 * ν * h'| ≤ C2 * l ^ 3 := by
      refine (abs_add_three _ _ _).trans ?_
      rw [hC2]
      linarith
    rw [show A ^ 2 * b * (ρ * h + e) + 2 * ν * (A ^ 2 * b * h') = A ^ 2 * b * (ρ * h + e + 2 * ν * h') by ring,
      abs_mul, abs_of_pos (by positivity : 0 < A ^ 2 * b)]
    exact mul_le_mul_of_nonneg_left (h17.trans (mul_le_mul_of_nonneg_right h3 (by positivity))) (by positivity)

/-! ## The gaps of a set of times -/

/-- The gaps of `Z`: the pairs of times of `Z` with no time of `Z` between them. -/
def Gaps (Z : Set ℝ) : Set (ℝ × ℝ) := {p | p.1 ∈ Z ∧ p.2 ∈ Z ∧ p.1 < p.2 ∧ ∀ z ∈ Z, z ≤ p.1 ∨ p.2 ≤ z}

/-- The sum of the square roots of the lengths of the gaps is at most `S`. -/
def RootsAtMost (S : ℝ) (Z : Set ℝ) : Prop :=
  ∀ F : Finset (ℝ × ℝ), ↑F ⊆ Gaps Z → ∑ p ∈ F, √(p.2 - p.1) ≤ S

/-- Two different gaps have no time in common. -/
theorem gaps_apart (Z : Set ℝ) : (Gaps Z).PairwiseDisjoint fun p => Ioo p.1 p.2 := by
  intro p hp q hq hpq
  refine Set.disjoint_left.mpr fun t ht hs => hpq ?_
  obtain ⟨hp1, hp2, -, hp3⟩ := hp
  obtain ⟨hq1, hq2, -, hq3⟩ := hq
  refine Prod.ext (le_antisymm ?_ ?_) (le_antisymm ?_ ?_)
  · exact (hq3 _ hp1).resolve_right fun h => by linarith [ht.1, hs.2]
  · exact (hp3 _ hq1).resolve_right fun h => by linarith [hs.1, ht.2]
  · exact (hp3 _ hq2).resolve_left fun h => by linarith [ht.1, hs.2]
  · exact (hq3 _ hp2).resolve_left fun h => by linarith [hs.1, ht.2]

/-- A time between the first and the last time of a closed set `Z`, and not in `Z`, lies in a gap. -/
theorem in_a_gap {Z : Set ℝ} (hZ : IsClosed Z) {y z t : ℝ} (hy : y ∈ Z) (hz : z ∈ Z) (ht : t ∉ Z) (hyt : y < t)
    (htz : t < z) : ∃ p ∈ Gaps Z, t ∈ Ioo p.1 p.2 := by
  have h1 := (hZ.inter isClosed_Iic).csSup_mem ⟨y, hy, hyt.le⟩ ⟨t, fun s hs => hs.2⟩
  have h2 := (hZ.inter isClosed_Ici).csInf_mem ⟨z, hz, htz.le⟩ ⟨t, fun s hs => hs.2⟩
  have h3 : sSup (Z ∩ Iic t) < t := lt_of_le_of_ne h1.2 fun h => ht (h ▸ h1.1)
  have h4 : t < sInf (Z ∩ Ici t) := lt_of_le_of_ne h2.2 fun h => ht (h ▸ h2.1)
  refine ⟨(sSup (Z ∩ Iic t), sInf (Z ∩ Ici t)), ⟨h1.1, h2.1, h3.trans h4, fun s hs => ?_⟩, h3, h4⟩
  rcases le_total s t with h | h
  · exact Or.inl (le_csSup ⟨t, fun s hs => hs.2⟩ ⟨hs, h⟩)
  · exact Or.inr (csInf_le ⟨t, fun s hs => hs.2⟩ ⟨hs, h⟩)

/-! ## The timing on one stretch: `λ = 4 θ / √d` -/

/-- On a stretch `(a, b)` no longer than `θ`, with `θ` at least 1, `λ = 4 θ/√d` is at least 4 and changes no
faster than `λ³/32`. -/
theorem timing_on_a_stretch {θ a b t : ℝ} (hθ : 1 ≤ θ) (hab : b - a ≤ θ) (ht : t ∈ Ioo a b) :
    4 ≤ 4 * θ / √(Between a b t) ∧ ∃ r, HasDerivAt (fun s => 4 * θ / √(Between a b s)) r t ∧
      |r| ≤ (4 * θ / √(Between a b t)) ^ 3 / 32 := by
  obtain ⟨hd, hd1, -⟩ := between_pos ht
  obtain ⟨r, hr, hr1⟩ := between_rate ht
  have hs := Real.sqrt_pos.mpr hd
  have h1 : √(Between a b t) ≤ θ := (Real.sqrt_le_left (by linarith)).mpr (by nlinarith [ht.2])
  refine ⟨by rw [le_div_iff₀ hs]; linarith, _, ((hr.sqrt hd.ne').inv hs.ne').const_mul (4 * θ), ?_⟩
  have h2 : (4 * θ / √(Between a b t)) ^ 3 / 32 = 2 * θ ^ 3 / √(Between a b t) ^ 3 := by
    field_simp
    ring
  have h3 : 4 * θ * (-(r / (2 * √(Between a b t))) / √(Between a b t) ^ 2) =
      -r * (2 * θ / √(Between a b t) ^ 3) := by
    field_simp
    ring
  rw [h2, h3, abs_mul, abs_neg, abs_of_pos (by positivity : 0 < 2 * θ / √(Between a b t) ^ 3)]
  refine (mul_le_of_le_one_left (by positivity) hr1).trans (div_le_div_of_nonneg_right ?_ (by positivity))
  linarith [le_self_pow₀ hθ (by norm_num : 3 ≠ 0)]

/-- The total of `λ = 4 θ/√d` over the stretch `(a, b)` is at most `16 θ √(b - a)`. -/
theorem total_on_a_stretch {θ a b : ℝ} (hθ : 0 ≤ θ) (hab : a ≤ b) :
    ∫⁻ t in Ioo a b, ENNReal.ofReal (4 * θ / √(Between a b t)) ≤ ENNReal.ofReal (16 * θ * √(b - a)) := by
  let G : ℝ → ℝ := fun t => 8 * θ * (√(t - a) - √(b - t))
  let g : ℝ → ℝ := fun t => 4 * θ * (1 / √(t - a) + 1 / √(b - t))
  have hG : ∀ t ∈ Ioo a b, HasDerivAt G (g t) t := fun t ht => by
    have h1 : t - a ≠ 0 := (sub_pos.mpr ht.1).ne'
    have h2 : b - t ≠ 0 := (sub_pos.mpr ht.2).ne'
    refine ((((hasDerivAt_id' t).sub_const a).sqrt h1).sub (((hasDerivAt_id' t).const_sub b).sqrt h2)).const_mul
      (8 * θ) |>.congr_deriv ?_
    simp only [g]
    ring
  have hg : ∀ t ∈ Ioo a b, 0 ≤ g t := fun t _ => by positivity
  have hGc : ContinuousOn G (Icc a b) := by fun_prop
  have hint : IntegrableOn g (Ioc a b) := intervalIntegral.integrableOn_deriv_of_nonneg hGc hG hg
  have htot := intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hab hGc hG
    ((intervalIntegrable_iff_integrableOn_Ioc_of_le hab).mpr hint)
  have hGab : G b - G a = 16 * θ * √(b - a) := by
    simp only [G, sub_self, Real.sqrt_zero]
    ring
  have h1 : ∫⁻ t in Ioo a b, ENNReal.ofReal (g t) = ENNReal.ofReal (16 * θ * √(b - a)) := by
    rw [← ofReal_integral_eq_lintegral_ofReal (hint.mono_set Ioo_subset_Ioc_self)
      ((ae_restrict_iff' measurableSet_Ioo).mpr (ae_of_all _ hg)), ← integral_Ioc_eq_integral_Ioo,
      ← intervalIntegral.integral_of_le hab, htot, hGab]
  rw [← h1]
  refine setLIntegral_mono' measurableSet_Ioo fun t ht => ENNReal.ofReal_le_ofReal ?_
  have h2 : 0 < t - a := sub_pos.mpr ht.1
  have h3 : 0 < b - t := sub_pos.mpr ht.2
  have h4 : 1 / √(Between a b t) ≤ 1 / √(t - a) + 1 / √(b - t) := by
    rw [one_div, one_div, one_div, ← Real.sqrt_inv, ← Real.sqrt_inv, ← Real.sqrt_inv, between_inv ht]
    refine (Real.sqrt_le_left (by positivity)).mpr ?_
    have h5 := Real.sq_sqrt (inv_pos.mpr h2).le
    have h6 := Real.sq_sqrt (inv_pos.mpr h3).le
    nlinarith [mul_nonneg (Real.sqrt_nonneg (t - a)⁻¹) (Real.sqrt_nonneg (b - t)⁻¹)]
  calc 4 * θ / √(Between a b t) = 4 * θ * (1 / √(Between a b t)) := by ring
    _ ≤ g t := mul_le_mul_of_nonneg_left h4 (by positivity)

/-! ## The timing for a whole set of times -/

/-- `d` for a whole set of times `W`: at the time `t`, `d` between the last time of `W` up to `t` and the first
one from `t` on. At a time of `W` it is 0. -/
noncomputable def Near (W : Set ℝ) (t : ℝ) : ℝ := Between (sSup (W ∩ Iic t)) (sInf (W ∩ Ici t)) t

/-- Between two times of `W` with none between them, `d` is the one of that stretch. -/
theorem near_eq {W : Set ℝ} {a b t : ℝ} (ha : a ∈ W) (hb : b ∈ W) (hW : ∀ z ∈ W, z ≤ a ∨ b ≤ z)
    (ht : t ∈ Ioo a b) : Near W t = Between a b t := by
  have h1 : IsGreatest (W ∩ Iic t) a :=
    ⟨⟨ha, ht.1.le⟩, fun z hz => (hW z hz.1).resolve_right fun h => not_lt.mpr hz.2 (ht.2.trans_le h)⟩
  have h2 : IsLeast (W ∩ Ici t) b :=
    ⟨⟨hb, ht.2.le⟩, fun z hz => (hW z hz.1).resolve_left fun h => not_lt.mpr hz.2 (h.trans_lt ht.1)⟩
  rw [Near, h1.csSup_eq, h2.csInf_eq]

/-- At a time of `W`, `d` is 0. -/
theorem near_zero {W : Set ℝ} {t : ℝ} (ht : t ∈ W) : Near W t = 0 := by
  have h1 : IsGreatest (W ∩ Iic t) t := ⟨⟨ht, mem_Iic.mpr le_rfl⟩, fun z hz => hz.2⟩
  rw [Near, h1.csSup_eq, Between, sub_self, zero_mul, zero_div]

/-- **A timing for every closed set.** For every `z1` more than 0, `T1` and `S` there is one number `I`, and one
`λ` up to `z1`, for all closed sets `Z` of total length 0 between `z1` and `T1` that contain `z1` and whose
gaps have a sum of square roots of at most `S`. -/
theorem timing_exists {z1 : ℝ} (hz1 : 0 < z1) (T1 S : ℝ) :
    ∃ (I : ℝ) (lam0 : ℝ → ℝ), 0 ≤ I ∧ ∀ Z : Set ℝ, IsClosed Z → volume Z = 0 → z1 ∈ Z →
      (∀ z ∈ Z, z1 ≤ z ∧ z ≤ T1) → RootsAtMost S Z → ∃ (T : ℝ) (lam : ℝ → ℝ),
        (∀ t ∈ Ico 0 z1, lam t = lam0 t) ∧ Timing I T Z lam := by
  obtain ⟨θ, hθ⟩ : ∃ θ, θ = |T1| + 2 := ⟨_, rfl⟩
  have hθ1 : 1 ≤ θ := by rw [hθ]; linarith [abs_nonneg T1]
  refine ⟨16 * θ * √(z1 + 1) + 16 * θ * √2 + 16 * θ * |S|, fun t => 4 * θ / √(Between (-1) z1 t), by positivity,
    fun Z hZ hZ0 hz1Z hZT hS => ?_⟩
  -- the last time of `Z`
  have hzZ : sSup Z ∈ Z := hZ.csSup_mem ⟨z1, hz1Z⟩ ⟨T1, fun z hz => (hZT z hz).2⟩
  have hzle : ∀ y ∈ Z, y ≤ sSup Z := fun y hy => le_csSup ⟨T1, fun z hz => (hZT z hz).2⟩ hy
  generalize sSup Z = z at hzZ hzle
  have hz1z := hzle z1 hz1Z
  have hzT := (hZT z hzZ).2.trans (le_abs_self T1)
  let W : Set ℝ := insert (-1) (insert (z + 2) Z)
  have hZW : Z ⊆ W := fun y hy => Or.inr (Or.inr hy)
  let lam : ℝ → ℝ := fun t => 4 * θ / √(Near W t)
  -- every time off `Z` lies in a stretch
  have hlamW : ∀ a b, a ∈ W → b ∈ W → (∀ y ∈ W, y ≤ a ∨ b ≤ y) → ∀ t ∈ Ioo a b,
      lam t = 4 * θ / √(Between a b t) := fun a b ha hb hW t ht => by
    simp only [lam, near_eq ha hb hW ht]
  have hfirst : ∀ y ∈ W, y ≤ -1 ∨ z1 ≤ y := by
    rintro y (rfl | rfl | hy)
    · exact Or.inl le_rfl
    · exact Or.inr (by linarith)
    · exact Or.inr (hZT y hy).1
  have hlast : ∀ y ∈ W, y ≤ z ∨ z + 2 ≤ y := by
    rintro y (rfl | rfl | hy)
    · exact Or.inl (by linarith)
    · exact Or.inr le_rfl
    · exact Or.inl (hzle y hy)
  have hmid : ∀ p ∈ Gaps Z, ∀ y ∈ W, y ≤ p.1 ∨ p.2 ≤ y := by
    rintro p ⟨h1, h2, -, h3⟩ y (rfl | rfl | hy)
    · exact Or.inl (by linarith [(hZT _ h1).1])
    · exact Or.inr (by linarith [hzle _ h2])
    · exact h3 y hy
  have hcover : ∀ t ∈ Ioo (-1) (z + 2) \ Z, t ∈ Ioo (-1) z1 ∨ t ∈ Ioo z (z + 2) ∨ ∃ p ∈ Gaps Z, t ∈ Ioo p.1 p.2 :=
    fun t ht => by
      rcases lt_trichotomy t z1 with h | rfl | h
      · exact Or.inl ⟨ht.1.1, h⟩
      · exact absurd hz1Z ht.2
      rcases lt_trichotomy t z with h' | rfl | h'
      · exact Or.inr (Or.inr (in_a_gap hZ hz1Z hzZ ht.2 h h'))
      · exact absurd hzZ ht.2
      · exact Or.inr (Or.inl ⟨h', ht.1.2⟩)
  have hstretch : ∀ t ∈ Ioo (-1) (z + 2) \ Z, ∃ a b, a ∈ W ∧ b ∈ W ∧ (∀ y ∈ W, y ≤ a ∨ b ≤ y) ∧ b - a ≤ θ ∧
      t ∈ Ioo a b := fun t ht => by
    rcases hcover t ht with h | h | ⟨p, hp, h⟩
    · exact ⟨-1, z1, Or.inl rfl, hZW hz1Z, hfirst, by linarith, h⟩
    · exact ⟨z, z + 2, hZW hzZ, Or.inr (Or.inl rfl), hlast, by linarith [abs_nonneg T1], h⟩
    · exact ⟨p.1, p.2, hZW hp.1, hZW hp.2.1, hmid p hp, by linarith [hzle _ hp.2.1, (hZT _ hp.1).1], h⟩
  refine ⟨z + 1, lam, fun t ht => hlamW _ _ (Or.inl rfl) (hZW hz1Z) hfirst t ⟨by linarith [ht.1], ht.2⟩,
    ⟨hZ, hZ0, fun y hy => ⟨hz1.trans_le (hZT y hy).1, by linarith [hzle y hy]⟩⟩, by linarith, fun t ht => ?_,
    fun y hy => ⟨by simp [lam, near_zero (hZW hy)], ?_⟩, ?_⟩
  · rw [show z + 1 + 1 = z + 2 by ring] at ht
    obtain ⟨a, b, ha, hb, hW, hab, h⟩ := hstretch t ht
    obtain ⟨h1, r, hr, hr1⟩ := timing_on_a_stretch hθ1 hab h
    rw [hlamW a b ha hb hW t h]
    refine ⟨h1, r, hr.congr_of_eventuallyEq ?_, hr1⟩
    filter_upwards [Ioo_mem_nhds h.1 h.2] with s hs using hlamW a b ha hb hW s hs
  · -- near a time `y` of `Z`, `d` is at most the time to `y`
    have h1 : ∀ᶠ t in 𝓝[Zᶜ] y, 1 / √|t - y| ≤ lam t := by
      have hy1 := (hZT y hy).1
      filter_upwards [self_mem_nhdsWithin, mem_nhdsWithin_of_mem_nhds
        (Ioo_mem_nhds (by linarith : -1 < y) (by linarith [hzle y hy] : y < z + 2))] with t htZ htI
      obtain ⟨a, b, ha, hb, hW, -, h⟩ := hstretch t ⟨htI, htZ⟩
      obtain ⟨hd, hd1, hd2⟩ := between_pos h
      rw [hlamW a b ha hb hW t h]
      have h2 : Between a b t ≤ |t - y| := by
        rcases hW y (hZW hy) with h3 | h3
        · exact (hd1.trans (by linarith)).trans (le_abs_self _)
        · exact (hd2.trans (by linarith)).trans (neg_le_abs _)
      exact div_le_div₀ (by linarith) (by linarith) (Real.sqrt_pos.mpr hd) (Real.sqrt_le_sqrt h2)
    refine tendsto_atTop_mono' _ h1 ?_
    simp only [one_div]
    refine tendsto_inv_nhdsGT_zero.comp (tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩)
    · have h2 : ContinuousAt (fun t => √|t - y|) y := by fun_prop
      have h3 := h2.tendsto
      simp only [sub_self, abs_zero, Real.sqrt_zero] at h3
      exact h3.mono_left nhdsWithin_le_nhds
    · filter_upwards [self_mem_nhdsWithin] with t ht
      exact Real.sqrt_pos.mpr (abs_pos.mpr (sub_ne_zero.mpr fun h => ht (h ▸ hy)))
  · -- the total
    have hcount : Countable (Gaps Z) := ((gaps_apart Z).countable_of_isOpen (fun _ _ => isOpen_Ioo)
      fun p hp => nonempty_Ioo.mpr hp.2.2.1).to_subtype
    have hsub : Ioc 0 (z + 1) ⊆ Z ∪ (Ioo (-1) z1 ∪ (Ioo z (z + 2) ∪ ⋃ p : Gaps Z, Ioo p.1.1 p.1.2)) := fun t ht => by
      by_cases htZ : t ∈ Z
      · exact Or.inl htZ
      · rcases hcover t ⟨⟨by linarith [ht.1], by linarith [ht.2]⟩, htZ⟩ with h | h | ⟨p, hp, h⟩
        · exact Or.inr (Or.inl h)
        · exact Or.inr (Or.inr (Or.inl h))
        · exact Or.inr (Or.inr (Or.inr (mem_iUnion.mpr ⟨⟨p, hp⟩, h⟩)))
    have hone : ∀ a b, a ∈ W → b ∈ W → a ≤ b → (∀ y ∈ W, y ≤ a ∨ b ≤ y) →
        ∫⁻ t in Ioo a b, ENNReal.ofReal (lam t) ≤ ENNReal.ofReal (16 * θ * √(b - a)) := fun a b ha hb hab hW => by
      rw [setLIntegral_congr_fun measurableSet_Ioo fun t ht => by rw [hlamW a b ha hb hW t ht]]
      exact total_on_a_stretch (by linarith) hab
    refine (lintegral_mono_set hsub).trans ((lintegral_union_le _ _ _).trans ?_)
    rw [setLIntegral_measure_zero _ _ hZ0, zero_add, add_assoc,
      ENNReal.ofReal_add (by positivity) (by positivity), ENNReal.ofReal_add (by positivity) (by positivity)]
    refine (lintegral_union_le _ _ _).trans (add_le_add ?_ ((lintegral_union_le _ _ _).trans (add_le_add ?_ ?_)))
    · simpa using hone (-1) z1 (Or.inl rfl) (hZW hz1Z) (by linarith) hfirst
    · simpa using hone z (z + 2) (hZW hzZ) (Or.inr (Or.inl rfl)) (by linarith) hlast
    · refine (lintegral_iUnion_le _ _).trans ?_
      rw [tsum_eq_iSup_sum]
      refine iSup_le fun F => ?_
      refine (Finset.sum_le_sum fun p _ => hone p.1.1 p.1.2 (hZW p.2.1) (hZW p.2.2.1) p.2.2.2.1.le
        (hmid p.1 p.2)).trans ?_
      rw [← ENNReal.ofReal_sum_of_nonneg fun p _ => by positivity, ← Finset.mul_sum]
      refine ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left ?_ (by positivity))
      have h1 := hS (F.map (Function.Embedding.subtype _)) fun p hp => by
        obtain ⟨q, -, rfl⟩ := Finset.mem_map.mp (Finset.mem_coe.mp hp)
        exact q.2
      rw [Finset.sum_map] at h1
      exact h1.trans (le_abs_self S)

/-! ## One past, any set of zeros -/

/-- A history from the time 0 up to `T`, given by a size `m` and a number `λ` in time, with exactly the zeros `Z`. -/
def HistoryWithZeros (ν s : ℝ) (c P Q : ℕ → ℝ) (Z : Set ℝ) (T : ℝ) (m lam : ℝ → ℝ) : Prop :=
  -- the size is more than 0 and has no jump, not even at a zero
  (∀ t ∈ Icc 0 T, 0 < m t) ∧ ContinuousOn m (Icc 0 T) ∧
  -- off `Z`, `λ` is at least 4 and has a rate; towards each time of `Z` it goes to infinity
  (∀ t ∈ Icc 0 T \ Z, 4 ≤ lam t ∧ ∃ r, HasDerivAt lam r t ∧ |r| ≤ lam t ^ 3 / 32) ∧
  (∀ z ∈ Z, lam z = 0 ∧ Tendsto lam (𝓝[Zᶜ] z) atTop) ∧
  -- the laws hold for `H n = m² (P n λ^(2n-1) + Q n)`, for every `n`
  ObeysTheLaws ν c Z T (fun n t => m t ^ 2 * Amount P Q n (lam t)) ∧
  -- the room for an exact law of `H 1`: its rate stays within `s m³ λ³` of `-2 ν (H 2)`
  ∀ t ∈ Icc 0 T \ Z, ∃ r, HasDerivAt (fun t => m t ^ 2 * Amount P Q 1 (lam t)) r t ∧
    |r + 2 * ν * (m t ^ 2 * Amount P Q 2 (lam t))| ≤ s * m t ^ 3 * lam t ^ 3

/-- The size at the time `t` depends on `λ` up to `t` only. -/
theorem size_same {ν t : ℝ} {P Q : ℕ → ℝ} {lam lam' : ℝ → ℝ} (ht : 0 ≤ t) (h : ∀ s ∈ Icc 0 t, lam s = lam' s) :
    SizeSq ν P Q lam t = SizeSq ν P Q lam' t := by
  have h1 : ∫ s in (0 : ℝ)..t, Amount P Q 1 (lam s) / Amount P Q 0 (lam s) =
      ∫ s in (0 : ℝ)..t, Amount P Q 1 (lam' s) / Amount P Q 0 (lam' s) :=
    intervalIntegral.integral_congr fun s hs => by
      rw [uIcc_of_le ht] at hs
      simp only [h s hs]
  rw [SizeSq, SizeSq, h1, h t ⟨ht, le_rfl⟩, h 0 ⟨le_rfl, ht⟩]

/-- **One past, any set of zeros.** Take any `z1` more than 0, any `T1` and any `S`. There is one past, a size
`m0` and a number `λ0` up to the time `z1`, such that for every closed set `Z` of times between `z1` and `T1`
that contains `z1`, has total length 0, and whose gaps have a sum of square roots of at most `S`, there is a
history with that past that obeys the laws and has exactly the zeros `Z`. -/
theorem any_set_of_zeros {ν s M : ℝ} (hν : 0 < ν) (hs : 0 < s) {c P Q : ℕ → ℝ}
    (h0 : ∀ x, 0 ≤ x → x ≤ 1 / 4 → 0 < Q 0 + P 0 * x) (hP : ∀ n, 1 ≤ n → 0 < P n)
    (hhalf : ∀ n, 1 ≤ n → ∀ l, 4 ≤ l → 1 / 2 * (P n * l ^ (2 * (n : ℤ) - 1)) ≤ Amount P Q n l)
    (hM : ∀ n : ℕ, 1 ≤ n → ∀ l, 4 ≤ l → Amount P Q (n + 1) l ≤ M * ((n : ℝ) + 1) ^ 8 * l ^ 2 * Amount P Q n l)
    (hc : ∀ n : ℕ, 1 ≤ n → ((n : ℝ) + 1) ^ 8 ≤ M * c n) {z1 : ℝ} (hz1 : 0 < z1) (T1 S : ℝ) :
    ∃ m0 lam0 : ℝ → ℝ, ∀ Z : Set ℝ, IsClosed Z → volume Z = 0 → z1 ∈ Z → (∀ z ∈ Z, z1 ≤ z ∧ z ≤ T1) →
      RootsAtMost S Z → ∃ (T : ℝ) (m lam : ℝ → ℝ), (∀ t ∈ Ico 0 z1, m t = m0 t ∧ lam t = lam0 t) ∧
        HistoryWithZeros ν s c P Q Z T m lam := by
  obtain ⟨I, lam0, hI, h1⟩ := timing_exists hz1 T1 S
  obtain ⟨A, -, h2⟩ := one_scale hν hI hs h0 hP hhalf hM hc
  refine ⟨fun t => A * √(SizeSq ν P Q lam0 t), lam0, fun Z hZ hZ0 hz1Z hZT hS => ?_⟩
  obtain ⟨T, lam, hsame, hT⟩ := h1 Z hZ hZ0 hz1Z hZT hS
  obtain ⟨h3, h4, h5, h6⟩ := h2 T Z lam hT
  refine ⟨T, fun t => A * √(SizeSq ν P Q lam t), lam, fun t ht => ⟨?_, hsame t ht⟩, h3, h4,
    fun t ht => hT.2.2.1 t ⟨⟨by linarith [ht.1.1], by linarith [ht.1.2]⟩, ht.2⟩, hT.2.2.2.1, h5, h6⟩
  simp only [size_same ht.1 fun s hs => hsame s ⟨hs.1, hs.2.trans_lt ht.2⟩]

/-! ## The list, and any number of zeros -/

/-- The first `N` times of the list `1 - (1/2)^(i+1)`, `i = 0, 1, 2, …`; for `N` infinite, all of them and the
time 1. -/
def Zeros (N : ℕ∞) : Set ℝ := {t | (∃ i : ℕ, (i : ℕ∞) < N ∧ t = 1 - (1 / 2) ^ (i + 1)) ∨ (N = ⊤ ∧ t = 1)}

/-- The list rises. -/
theorem list_rises : StrictMono fun i : ℕ => (1 : ℝ) - (1 / 2) ^ (i + 1) :=
  strictMono_nat_of_lt_succ fun i => by
    have h : (0 : ℝ) < (1 / 2) ^ (i + 1) := by positivity
    rw [pow_succ (1 / 2 : ℝ) (i + 1)]
    linarith

/-- For `N` infinite, the set is the whole list and the time 1. -/
theorem zeros_top : Zeros ⊤ = insert 1 (range fun i : ℕ => (1 : ℝ) - (1 / 2) ^ (i + 1)) := by
  ext t
  simp only [Zeros, ENat.natCast_lt_top, true_and, mem_ofPred_eq, mem_insert_iff, mem_range, eq_comm (b := t)]
  exact or_comm

/-- For a whole number `n`, the set is the first `n` times of the list. -/
theorem zeros_nat (n : ℕ) : Zeros n = (fun i : ℕ => (1 : ℝ) - (1 / 2) ^ (i + 1)) '' (Finset.range n : Set ℕ) := by
  ext t
  simp [Zeros, eq_comm (b := t)]

/-- `Zeros N` has exactly `N` times in it. -/
theorem number_of_zeros (N : ℕ∞) : (Zeros N).encard = N := by
  induction N using ENat.recTopCoe with
  | top =>
    rw [zeros_top]
    exact ((infinite_range_of_injective list_rises.injective).mono (subset_insert _ _)).encard_eq
  | coe n => rw [zeros_nat, list_rises.injective.encard_image, encard_coe_eq_coe_finsetCard, Finset.card_range]

/-- `Zeros N` is closed, has total length 0 and lies between 1/2 and 1. -/
theorem zeros_closed (N : ℕ∞) : IsClosed (Zeros N) ∧ volume (Zeros N) = 0 ∧ ∀ z ∈ Zeros N, 1 / 2 ≤ z ∧ z ≤ 1 := by
  refine ⟨?_, ?_, ?_⟩
  · induction N using ENat.recTopCoe with
    | top =>
      rw [zeros_top]
      refine (Tendsto.isCompact_insert_range ?_).isClosed
      have h := (((tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2) (by norm_num)).comp
        (tendsto_add_atTop_nat 1)).const_sub 1)
      simpa using h
    | coe n =>
      rw [zeros_nat]
      exact ((Finset.finite_toSet _).image _).isClosed
  · refine Countable.measure_zero (((countable_range fun i : ℕ => (1 : ℝ) - (1 / 2) ^ (i + 1)).insert 1).mono ?_) _
    rintro t (⟨i, -, rfl⟩ | ⟨-, rfl⟩)
    · exact Or.inr ⟨i, rfl⟩
    · exact Or.inl rfl
  · rintro t (⟨i, -, rfl⟩ | ⟨-, rfl⟩)
    · have h1 : (0 : ℝ) < (1 / 2) ^ (i + 1) := by positivity
      have h2 : ((1 : ℝ) / 2) ^ (i + 1) ≤ 1 / 2 := pow_le_of_le_one (by norm_num) (by norm_num) (by omega)
      constructor <;> linarith
    · norm_num

/-- The gaps of `Zeros N` have a limited sum of square roots, with one limit for every `N`. -/
theorem zeros_roots (N : ℕ∞) : RootsAtMost (∑' i : ℕ, √(1 / 2) ^ (i + 1)) (Zeros N) := by
  intro F hF
  have h1 : ∀ p ∈ Gaps (Zeros N), ∃ i : ℕ, p.1 = 1 - (1 / 2) ^ (i + 1) := by
    rintro p ⟨⟨i, -, hi⟩ | ⟨-, hi⟩, h2, h3, -⟩
    · exact ⟨i, hi⟩
    · linarith [((zeros_closed N).2.2 _ h2).2]
  choose! f hf using h1
  have hsum : Summable fun i : ℕ => √(1 / 2 : ℝ) ^ (i + 1) := (summable_nat_add_iff 1).mpr
    (summable_geometric_of_lt_one (Real.sqrt_nonneg _) ((Real.sqrt_lt' one_pos).mpr (by norm_num)))
  have hinj : Set.InjOn f F := fun p hp q hq hpq => by
    have hp' := hF hp
    have hq' := hF hq
    have h2 : p.1 = q.1 := by rw [hf p hp', hf q hq', hpq]
    refine Prod.ext h2 (le_antisymm ?_ ?_)
    · exact (hp'.2.2.2 _ hq'.2.1).resolve_left fun h => by linarith [hq'.2.2.1]
    · exact (hq'.2.2.2 _ hp'.2.1).resolve_left fun h => by linarith [hp'.2.2.1]
  calc ∑ p ∈ F, √(p.2 - p.1) ≤ ∑ p ∈ F, √(1 / 2 : ℝ) ^ (f p + 1) := Finset.sum_le_sum fun p hp => by
        have hp' := hF (Finset.mem_coe.mpr hp)
        refine Real.sqrt_le_iff.mpr ⟨by positivity, ?_⟩
        rw [← pow_mul, mul_comm, pow_mul, Real.sq_sqrt (by norm_num)]
        linarith [hf p hp', ((zeros_closed N).2.2 _ hp'.2.1).2]
    _ = ∑ i ∈ F.image f, √(1 / 2 : ℝ) ^ (i + 1) :=
      (Finset.sum_image (f := fun i : ℕ => √(1 / 2 : ℝ) ^ (i + 1)) hinj).symm
    _ ≤ _ := hsum.sum_le_tsum _ fun i _ => by positivity

/-- **Any number of zeros.** There is one past up to the time 1/2 such that for every number `N`, 1, 2, 3, … or
infinite, there is a history with that past that obeys the laws and has exactly the zeros `Zeros N`. -/
theorem any_number_of_zeros {ν s M : ℝ} (hν : 0 < ν) (hs : 0 < s) {c P Q : ℕ → ℝ}
    (h0 : ∀ x, 0 ≤ x → x ≤ 1 / 4 → 0 < Q 0 + P 0 * x) (hP : ∀ n, 1 ≤ n → 0 < P n)
    (hhalf : ∀ n, 1 ≤ n → ∀ l, 4 ≤ l → 1 / 2 * (P n * l ^ (2 * (n : ℤ) - 1)) ≤ Amount P Q n l)
    (hM : ∀ n : ℕ, 1 ≤ n → ∀ l, 4 ≤ l → Amount P Q (n + 1) l ≤ M * ((n : ℝ) + 1) ^ 8 * l ^ 2 * Amount P Q n l)
    (hc : ∀ n : ℕ, 1 ≤ n → ((n : ℝ) + 1) ^ 8 ≤ M * c n) :
    ∃ m0 lam0 : ℝ → ℝ, ∀ N : ℕ∞, 1 ≤ N → ∃ (T : ℝ) (m lam : ℝ → ℝ),
      (∀ t ∈ Ico 0 (1 / 2), m t = m0 t ∧ lam t = lam0 t) ∧ (Zeros N).encard = N ∧
      HistoryWithZeros ν s c P Q (Zeros N) T m lam := by
  obtain ⟨m0, lam0, h⟩ := any_set_of_zeros hν hs h0 hP hhalf hM hc one_half_pos 1 (∑' i : ℕ, √(1 / 2) ^ (i + 1))
  refine ⟨m0, lam0, fun N hN => ?_⟩
  obtain ⟨h1, h2, h3⟩ := zeros_closed N
  obtain ⟨T, m, lam, h4, h5⟩ := h (Zeros N) h1 h2
    (Or.inl ⟨0, lt_of_lt_of_le (by norm_num) hN, by norm_num⟩) h3 (zeros_roots N)
  exact ⟨T, m, lam, h4, number_of_zeros N, h5⟩

/-! ## The other half: the sum of the square roots is limited -/

/-- **The limit on the lengths.** Whatever obeys the laws with the zeros `Z`: take finitely many stretches with
no time in common, each ending in a zero and without a zero inside. The sum of the square roots of their lengths
is at most `√(c 1/(2 ν³)) · H 0 (0)/(2 ν)`. Only the balance of `H 0` and the first step of the ladder are used. -/
theorem roots_are_limited {ν T : ℝ} {c : ℕ → ℝ} {Z : Set ℝ} {H : ℕ → ℝ → ℝ} (hν : 0 < ν) (hc : 0 < c 1)
    (hZ0 : volume Z = 0) (h : ObeysTheLaws ν c Z T H) (F : Finset (ℝ × ℝ))
    (hF : ∀ p ∈ F, 0 ≤ p.1 ∧ p.1 < p.2 ∧ p.2 ∈ Z ∧ ∀ z ∈ Z, z ≤ p.1 ∨ p.2 ≤ z)
    (hap : (F : Set (ℝ × ℝ)).PairwiseDisjoint fun p => Ioo p.1 p.2) :
    ∑ p ∈ F, √(p.2 - p.1) ≤ √(c 1 / (2 * ν ^ 3)) * (H 0 0 / (2 * ν)) := by
  obtain ⟨hT, hZT, hpos, hd, hlad, ⟨hint, hbal⟩, hinf, -⟩ := h
  have hk : 0 < c 1 / ν ^ 3 := by positivity
  have hT' : T ∈ Icc 0 T := ⟨hT.le, le_rfl⟩
  have hint' : IntegrableOn (H 1) (Ioc 0 T) := (intervalIntegrable_iff_integrableOn_Ioc_of_le hT.le).mp hint
  have h1 : 0 ≤ᵐ[volume.restrict (Ioc 0 T)] H 1 := by
    filter_upwards [ae_restrict_mem measurableSet_Ioc, ae_restrict_of_ae (measure_eq_zero_iff_ae_notMem.mp hZ0)]
      with t ht htZ using hpos 1 t ⟨⟨ht.1.le, ht.2⟩, htZ⟩
  have hin : ∀ p ∈ F, Ioo p.1 p.2 ⊆ Icc 0 T \ Z := fun p hp t ht => by
    obtain ⟨h2, -, h3, h4⟩ := hF p hp
    refine ⟨⟨h2.trans ht.1.le, ht.2.le.trans (hZT _ h3).2.le⟩, fun htZ => ?_⟩
    rcases h4 t htZ with h5 | h5
    · exact not_lt.mpr h5 ht.1
    · exact not_lt.mpr h5 ht.2
  have hsubset : ∀ p ∈ F, Ioo p.1 p.2 ⊆ Ioc 0 T := fun p hp t ht =>
    ⟨(hF p hp).1.trans_lt ht.1, (hin p hp ht).1.2⟩
  -- each stretch uses at least this much
  have hone : ∀ p ∈ F, √(2 * (p.2 - p.1) / (c 1 / ν ^ 3)) ≤ ∫ t in Ioo p.1 p.2, H 1 t := fun p hp => by
    obtain ⟨h2, h3, h4, h5⟩ := hF p hp
    have h6 : Stretch 1 (c 1 / ν ^ 3) (H 1) (fun t => -(H 0 t / (2 * ν))) p.1 p.2 (∫ t in Ioo p.1 p.2, H 1 t) := by
      refine ⟨fun t ht => hpos 1 t (hin p hp ht), fun t ht => ?_, fun a ha => ?_, fun t ht => ?_,
        fun t' ht' t ht htt => ?_⟩
      · obtain ⟨r, hr, hr1⟩ := hlad 1 le_rfl t (hin p hp ht)
        refine ⟨r, hr, hr1.trans ?_⟩
        linarith [mul_nonneg hν.le (hpos 2 t (hin p hp ht))]
      · rintro ⟨C, hC⟩
        have h7 : Tendsto (H 1) (𝓝[<] p.2) atTop := by
          rw [← nhdsWithin_Ioo_eq_nhdsLT h3]
          exact (hinf _ h4).mono_left (nhdsWithin_mono _ fun t ht => (hin p hp ht).2)
        obtain ⟨t, h8, h9⟩ := ((h7.eventually_gt_atTop C).and (Ico_mem_nhdsLT ha.2)).exists
        exact not_lt.mpr (hC t h9) h8
      · refine ((hd t (hin p hp ht)).div_const (2 * ν)).neg.congr_deriv ?_
        field_simp
      · have h7 := hin p hp ht
        have h7' := hin p hp ht'
        have h8 : ∫ s in t'..t, H 1 s = (H 0 t' - H 0 t) / (2 * ν) := by
          rw [← intervalIntegral.integral_interval_sub_left
            (hint.mono_set (uIcc_subset_uIcc left_mem_uIcc (uIcc_of_le hT.le ▸ h7.1)))
            (hint.mono_set (uIcc_subset_uIcc left_mem_uIcc (uIcc_of_le hT.le ▸ h7'.1))),
            hbal t h7.1, hbal t' h7'.1]
          field_simp
          ring
        have h9 : ∫ s in t'..t, H 1 s ≤ ∫ s in Ioo p.1 p.2, H 1 s := by
          rw [intervalIntegral.integral_of_le htt]
          have h10 : Ioc t' t ⊆ Ioo p.1 p.2 := fun s hs => ⟨ht'.1.trans hs.1, hs.2.trans_lt ht.2⟩
          exact setIntegral_mono_set (hint'.mono_set (hsubset p hp))
            (ae_restrict_of_ae_restrict_of_subset (hsubset p hp) h1) h10.eventuallySubset
        have h10 : -(H 0 t / (2 * ν)) - -(H 0 t' / (2 * ν)) = (H 0 t' - H 0 t) / (2 * ν) := by ring
        rw [h10, ← h8]
        exact h9
    rw [← least_for_the_power_three hk (sub_pos.mpr h3).le]
    exact the_least_a_zero_uses 1 le_rfl hk h3 h6
  -- all of them together use no more than there is
  have htot : ∑ p ∈ F, ∫ t in Ioo p.1 p.2, H 1 t ≤ H 0 0 / (2 * ν) := by
    rw [← integral_biUnion_finset F (fun p _ => measurableSet_Ioo) hap fun p hp => hint'.mono_set (hsubset p hp)]
    refine (setIntegral_mono_set hint' h1 (iUnion₂_subset hsubset).eventuallySubset).trans ?_
    have h2 := hbal T hT'
    have h3 := hpos 0 T ⟨hT', fun hTZ => lt_irrefl _ (hZT T hTZ).2⟩
    rw [intervalIntegral.integral_of_le hT.le] at h2
    rw [le_div_iff₀ (by positivity)]
    linarith
  calc ∑ p ∈ F, √(p.2 - p.1) = √(c 1 / (2 * ν ^ 3)) * ∑ p ∈ F, √(2 * (p.2 - p.1) / (c 1 / ν ^ 3)) := by
        rw [Finset.mul_sum]
        refine Finset.sum_congr rfl fun p _ => ?_
        rw [← Real.sqrt_mul (by positivity)]
        congr 1
        field_simp
    _ ≤ _ := mul_le_mul_of_nonneg_left ((Finset.sum_le_sum hone).trans htot) (Real.sqrt_nonneg _)

/-- **Exactly these sets.** Let `Z` be a closed, bounded set of times more than 0, not empty, of total length 0.
It is the set of zeros of something that obeys the laws if and only if the sum of the square roots of the
lengths of its gaps is limited. -/
theorem exactly_these_sets {ν M : ℝ} (hν : 0 < ν) {c P Q : ℕ → ℝ}
    (h0 : ∀ x, 0 ≤ x → x ≤ 1 / 4 → 0 < Q 0 + P 0 * x) (hP : ∀ n, 1 ≤ n → 0 < P n)
    (hhalf : ∀ n, 1 ≤ n → ∀ l, 4 ≤ l → 1 / 2 * (P n * l ^ (2 * (n : ℤ) - 1)) ≤ Amount P Q n l)
    (hM : ∀ n : ℕ, 1 ≤ n → ∀ l, 4 ≤ l → Amount P Q (n + 1) l ≤ M * ((n : ℝ) + 1) ^ 8 * l ^ 2 * Amount P Q n l)
    (hc : ∀ n : ℕ, 1 ≤ n → ((n : ℝ) + 1) ^ 8 ≤ M * c n) {Z : Set ℝ} (hZ : IsClosed Z) (hZ0 : volume Z = 0)
    (hne : Z.Nonempty) (hpos : ∀ z ∈ Z, 0 < z) (hbdd : BddAbove Z) :
    (∃ S, RootsAtMost S Z) ↔ ∃ (T : ℝ) (H : ℕ → ℝ → ℝ), ObeysTheLaws ν c Z T H := by
  constructor
  · rintro ⟨S, hS⟩
    have hbelow : BddBelow Z := ⟨0, fun z hz => (hpos z hz).le⟩
    have hz1 := hZ.csInf_mem hne hbelow
    obtain ⟨m0, lam0, h⟩ := any_set_of_zeros hν one_pos h0 hP hhalf hM hc (hpos _ hz1) (sSup Z) S
    obtain ⟨T, m, lam, -, h1⟩ := h Z hZ hZ0 hz1 (fun z hz => ⟨csInf_le hbelow hz, le_csSup hbdd hz⟩) hS
    exact ⟨T, _, h1.2.2.2.2.1⟩
  · rintro ⟨T, H, h⟩
    exact ⟨_, fun F hF => roots_are_limited hν ((amounts_positive hP hhalf hM hc).2.2.2 1 le_rfl) hZ0 h F
      (fun p hp => ⟨(hpos _ (hF hp).1).le, (hF hp).2.2.1, (hF hp).2.1, (hF hp).2.2.2⟩)
      ((gaps_apart Z).subset hF)⟩

end AnyNumberOfZeros
