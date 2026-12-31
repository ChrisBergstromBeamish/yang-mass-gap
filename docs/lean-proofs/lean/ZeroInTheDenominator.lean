import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.Tactic

/-!
# A zero in the denominator

`X` changes with `t`. `X` has the form when `X(t)^p D(t) = A(t)`. That is `X^p = A/D`, written without
dividing. `A` is the numerator, `D` the denominator, `p` a whole number.

The main theorem, `zero_in_the_denominator`, says:

1. Where `D` is 0 and `A` is not 0, `X` has no value.
2. As `t` gets close to a place where `D` goes to 0 and `A` does not, through times where `X` has a value,
   `X` grows without limit.
3. Over a closed stretch of `t` where `D` is never 0, `X` stays limited.
4. Where `A` is 0 and `D` is not 0, `X` is 0. So the numerator has to be not 0.
5. Where `A` and `D` are both 0, the form says nothing: every value of `X` meets it. The form is not reduced.
6. Cancelling a common factor that is not 0 changes nothing. So: reduce first, then read 1 to 4.
7. The rewrite. Every formula "change of `X` in time = `k X^(m+2)`", from the start `a`, has the form, with a
   constant numerator: `X^(m+1) (1 - (m+1) k a^(m+1) t) = a^(m+1)`, for as long as `X` has a value. When
   `k a^(m+1)` is 0 or less, the denominator is never 0 after the start, and `X` is never more than its start.
8. When `k a^(m+1)` is more than 0, the denominator is 0 at the time `1/((m+1) k a^(m+1))`, the numerator is
   not 0, and no `X` reaches that time.

Nothing in this file is taken from physics.
-/

open Set Filter Topology

namespace ZeroInTheDenominator

/-! ## The specific form -/

/-- The specific form: `X(t)^p D(t) = A(t)` at every `t` in `s`. `A` is the numerator, `D` the denominator.
It is `X^p = A/D`, written without dividing, so that it also speaks at a place where `D` is 0. -/
def HasForm (p : ℕ) (A D x : ℝ → ℝ) (s : Set ℝ) : Prop := ∀ t ∈ s, x t ^ p * D t = A t

/-! ## A zero in the denominator, with the numerator not 0 -/

/-- Where the denominator is 0 and the numerator is not 0, `X` has no value. -/
theorem no_value {p : ℕ} {A D x : ℝ → ℝ} {s : Set ℝ} (h : HasForm p A D x s) {t : ℝ} (hD : D t = 0)
    (hA : A t ≠ 0) : t ∉ s := fun ht => hA (by rw [← h t ht, hD, mul_zero])

/-- As `t` gets close to a place where the denominator goes to 0 and the numerator does not, `X` grows
without limit. -/
theorem grows_without_limit {p : ℕ} {A D x : ℝ → ℝ} {s : Set ℝ} (h : HasForm p A D x s) {t₀ A₀ : ℝ}
    (hD : Tendsto D (𝓝[s] t₀) (𝓝 0)) (hA : Tendsto A (𝓝[s] t₀) (𝓝 A₀)) (hA₀ : A₀ ≠ 0) :
    Tendsto (fun t => |x t|) (𝓝[s] t₀) atTop := by
  refine tendsto_atTop.mpr fun M => ?_
  have hA0 : 0 < |A₀| / 2 := half_pos (abs_pos.mpr hA₀)
  have hM : (0 : ℝ) < max M 1 := lt_of_lt_of_le one_pos (le_max_right M 1)
  have hMp : 0 < max M 1 ^ p := pow_pos hM p
  filter_upwards [Metric.tendsto_nhds.mp hD (|A₀| / 2 / max M 1 ^ p) (div_pos hA0 hMp),
    Metric.tendsto_nhds.mp hA (|A₀| / 2) hA0, eventually_mem_nhdsWithin] with t h1 h2 hts
  rw [Real.dist_eq, sub_zero] at h1
  rw [Real.dist_eq] at h2
  obtain ⟨h3a, h3b⟩ := abs_lt.mp h2
  have hA2 : |A₀| / 2 < |A t| := by
    rcases le_total 0 A₀ with h4 | h4
    · rw [abs_of_nonneg h4] at h3a h3b ⊢
      linarith [le_abs_self (A t)]
    · rw [abs_of_nonpos h4] at h3a h3b ⊢
      linarith [neg_le_abs (A t)]
  have h5 : |x t| ^ p * |D t| = |A t| := by rw [← abs_pow, ← abs_mul, h t hts]
  have h6 : max M 1 ^ p * |D t| < |A₀| / 2 := (lt_div_iff₀' hMp).mp h1
  by_contra hlt
  have h7 : |x t| ≤ max M 1 := le_trans (le_of_lt (not_le.mp hlt)) (le_max_left M 1)
  have h8 : |x t| ^ p * |D t| ≤ max M 1 ^ p * |D t| :=
    mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg _) h7 p) (abs_nonneg _)
  linarith

/-- Over a closed stretch of `t` where the denominator is never 0, `X` stays limited. -/
theorem stays_limited {p : ℕ} (hp : p ≠ 0) {A D x : ℝ → ℝ} {s : Set ℝ} (h : HasForm p A D x s) {t₁ t₂ : ℝ}
    (hA : ContinuousOn A (Icc t₁ t₂)) (hD : ContinuousOn D (Icc t₁ t₂)) (hD0 : ∀ t ∈ Icc t₁ t₂, D t ≠ 0) :
    ∃ C, ∀ t ∈ Icc t₁ t₂ ∩ s, |x t| ≤ C := by
  obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn (f := fun t => A t / D t) (hA.div hD hD0)
  refine ⟨max 1 K, fun t ht => ?_⟩
  have h1 : x t ^ p = A t / D t := (eq_div_iff (hD0 t ht.1)).mpr (h t ht.2)
  have h2 : |x t| ^ p ≤ K := by
    have h3 := hK t ht.1
    simp only [Real.norm_eq_abs] at h3
    rwa [← h1, abs_pow] at h3
  rcases le_total (|x t|) 1 with h3 | h3
  · exact le_trans h3 (le_max_left 1 K)
  · exact le_trans (le_trans (le_self_pow₀ h3 hp) h2) (le_max_right 1 K)

/-- Where the numerator is 0 and the denominator is not 0, `X` is 0. -/
theorem zero_numerator {p : ℕ} (hp : p ≠ 0) {A D x : ℝ → ℝ} {s : Set ℝ} (h : HasForm p A D x s) {t : ℝ}
    (ht : t ∈ s) (hA : A t = 0) (hD : D t ≠ 0) : x t = 0 := by
  have h1 := h t ht
  rw [hA] at h1
  exact (pow_eq_zero_iff hp).mp ((mul_eq_zero.mp h1).resolve_right hD)

/-! ## The simplest, reduced form -/

/-- Where the numerator and the denominator are both 0, the form says nothing: every value meets it. -/
theorem not_reduced_says_nothing (p : ℕ) {A D : ℝ → ℝ} {t : ℝ} (hA : A t = 0) (hD : D t = 0) (v : ℝ) :
    v ^ p * D t = A t := by rw [hA, hD, mul_zero]

/-- Cancelling a common factor `C` of the numerator `B C` and the denominator `E C`, where `C` is not 0,
changes nothing. -/
theorem cancel (p : ℕ) {B E C : ℝ → ℝ} {t : ℝ} (hC : C t ≠ 0) (v : ℝ) :
    v ^ p * (E t * C t) = B t * C t ↔ v ^ p * E t = B t := by
  rw [← mul_assoc]
  exact mul_left_inj' hC

/-! ## The rewrite -/

/-- **The rewrite.** While `x` obeys "change of `x` in time = `k x^(m+2)`" from the start `a`, it has the
form with the constant numerator `a^(m+1)` and the denominator `1 - (m+1) k a^(m+1) t`. -/
theorem has_the_form (m : ℕ) {k a T : ℝ} {x : ℝ → ℝ} (hx0 : x 0 = a)
    (hx : ∀ t ∈ Icc 0 T, HasDerivAt x (k * x t ^ (m + 2)) t) :
    HasForm (m + 1) (fun _ => a ^ (m + 1)) (fun t => 1 - (m + 1) * k * a ^ (m + 1) * t) x (Icc 0 T) := by
  intro t ht
  let z : ℝ → ℝ := fun t => x t ^ (m + 1) * (1 - (m + 1) * k * a ^ (m + 1) * t) - a ^ (m + 1)
  have hz : ∀ t ∈ Icc 0 T, HasDerivAt z ((m + 1) * k * x t ^ (m + 1) * z t) t := fun t ht => by
    have h1 : HasDerivAt (fun t => 1 - (m + 1) * k * a ^ (m + 1) * t) (-((m + 1) * k * a ^ (m + 1))) t := by
      simpa using ((hasDerivAt_id t).const_mul ((m + 1) * k * a ^ (m + 1))).const_sub 1
    have h2 := (((hx t ht).pow (m + 1)).mul h1).sub_const (a ^ (m + 1))
    convert h2 using 1
    simp only [z, Pi.pow_apply, Nat.add_sub_cancel]
    push_cast
    ring
  have hxc : ContinuousOn x (Icc 0 T) := fun t ht => (hx t ht).continuousAt.continuousWithinAt
  obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn
    (f := fun t => (m + 1) * k * x t ^ (m + 1)) (by fun_prop)
  have h3 := norm_le_gronwallBound_of_norm_deriv_right_le (f := z)
    (f' := fun t => (m + 1) * k * x t ^ (m + 1) * z t)
    (δ := 0) (K := K) (ε := 0) (a := 0) (b := T)
    (fun t ht => (hz t ht).continuousAt.continuousWithinAt)
    (fun t ht => (hz t (Ico_subset_Icc_self ht)).hasDerivWithinAt) (by simp [z, hx0])
    (fun t ht => by
      rw [norm_mul, add_zero]
      exact mul_le_mul_of_nonneg_right (hK t (Ico_subset_Icc_self ht)) (norm_nonneg _))
    t ht
  rw [gronwallBound_ε0_δ0] at h3
  have h4 : z t = 0 := norm_le_zero_iff.mp h3
  simp only [z] at h4
  show x t ^ (m + 1) * (1 - (m + 1) * k * a ^ (m + 1) * t) = a ^ (m + 1)
  linarith

/-- `k a^(m+1)` more than 0: the denominator is 0 at the time `1/((m+1) k a^(m+1))`, the numerator is not 0,
and no `x` reaches that time. -/
theorem breaks_down (m : ℕ) {k a : ℝ} (h : 0 < k * a ^ (m + 1)) :
    ¬ ∃ x : ℝ → ℝ, x 0 = a ∧
      ∀ t ∈ Icc 0 (1 / ((m + 1) * k * a ^ (m + 1))), HasDerivAt x (k * x t ^ (m + 2)) t := by
  rintro ⟨x, hx0, hx⟩
  have hpos : 0 < (m + 1 : ℝ) * k * a ^ (m + 1) := by
    rw [mul_assoc]
    exact mul_pos (by positivity) h
  have hne : a ^ (m + 1) ≠ 0 := fun h0 => by
    rw [h0, mul_zero] at h
    exact lt_irrefl 0 h
  refine no_value (has_the_form m hx0 hx) (t := 1 / ((m + 1) * k * a ^ (m + 1))) ?_ hne
    (right_mem_Icc.mpr (one_div_pos.mpr hpos).le)
  show 1 - (m + 1 : ℝ) * k * a ^ (m + 1) * (1 / ((m + 1) * k * a ^ (m + 1))) = 0
  rw [mul_one_div_cancel hpos.ne', sub_self]

/-- `k a^(m+1)` 0 or less: the denominator is never 0 after the start, and `x` is never more than its
start. -/
theorem never_more_than_the_start (m : ℕ) {k a T : ℝ} (h : k * a ^ (m + 1) ≤ 0) {x : ℝ → ℝ} (hx0 : x 0 = a)
    (hx : ∀ t ∈ Icc 0 T, HasDerivAt x (k * x t ^ (m + 2)) t) : ∀ t ∈ Icc 0 T, |x t| ≤ |a| := by
  intro t ht
  have h1 : x t ^ (m + 1) * (1 - (m + 1) * k * a ^ (m + 1) * t) = a ^ (m + 1) := has_the_form m hx0 hx t ht
  have hm : (0 : ℝ) ≤ (m : ℝ) + 1 := by positivity
  have h2 : (1 : ℝ) ≤ 1 - (m + 1) * k * a ^ (m + 1) * t := by
    nlinarith [mul_nonneg (mul_nonneg hm ht.1) (neg_nonneg.mpr h)]
  have h3 : |x t| ^ (m + 1) ≤ |a| ^ (m + 1) := by
    rw [← abs_pow, ← abs_pow, ← h1, abs_mul]
    exact le_mul_of_one_le_right (abs_nonneg _) (le_trans h2 (le_abs_self _))
  exact le_of_pow_le_pow_left₀ (Nat.succ_ne_zero m) (abs_nonneg a) h3

/-! ## The main theorem -/

/-- **A zero in the denominator, with the numerator not 0.** -/
theorem zero_in_the_denominator :
    (∀ (p : ℕ) (A D x : ℝ → ℝ) (s : Set ℝ), HasForm p A D x s →
      (∀ t, D t = 0 → A t ≠ 0 → t ∉ s) ∧
      (∀ t₀ A₀, Tendsto D (𝓝[s] t₀) (𝓝 0) → Tendsto A (𝓝[s] t₀) (𝓝 A₀) → A₀ ≠ 0 →
        Tendsto (fun t => |x t|) (𝓝[s] t₀) atTop) ∧
      (p ≠ 0 → ∀ t₁ t₂, ContinuousOn A (Icc t₁ t₂) → ContinuousOn D (Icc t₁ t₂) →
        (∀ t ∈ Icc t₁ t₂, D t ≠ 0) → ∃ C, ∀ t ∈ Icc t₁ t₂ ∩ s, |x t| ≤ C) ∧
      (p ≠ 0 → ∀ t ∈ s, A t = 0 → D t ≠ 0 → x t = 0)) ∧
    (∀ (p : ℕ) (A D : ℝ → ℝ) (t : ℝ), A t = 0 → D t = 0 → ∀ v : ℝ, v ^ p * D t = A t) ∧
    (∀ (p : ℕ) (B E C : ℝ → ℝ) (t : ℝ), C t ≠ 0 →
      ∀ v : ℝ, v ^ p * (E t * C t) = B t * C t ↔ v ^ p * E t = B t) ∧
    (∀ (m : ℕ) (k a T : ℝ) (x : ℝ → ℝ), x 0 = a → (∀ t ∈ Icc 0 T, HasDerivAt x (k * x t ^ (m + 2)) t) →
      HasForm (m + 1) (fun _ => a ^ (m + 1)) (fun t => 1 - (m + 1) * k * a ^ (m + 1) * t) x (Icc 0 T) ∧
      (k * a ^ (m + 1) ≤ 0 → ∀ t ∈ Icc 0 T, |x t| ≤ |a|)) ∧
    (∀ (m : ℕ) (k a : ℝ), 0 < k * a ^ (m + 1) → ¬ ∃ x : ℝ → ℝ, x 0 = a ∧
      ∀ t ∈ Icc 0 (1 / ((m + 1) * k * a ^ (m + 1))), HasDerivAt x (k * x t ^ (m + 2)) t) :=
  ⟨fun _ _ _ _ _ h => ⟨fun _ hD hA => no_value h hD hA,
      fun _ _ hD hA hA₀ => grows_without_limit h hD hA hA₀,
      fun hp _ _ hA hD hD0 => stays_limited hp h hA hD hD0,
      fun hp _ ht hA hD => zero_numerator hp h ht hA hD⟩,
    fun p _ _ _ hA hD v => not_reduced_says_nothing p hA hD v,
    fun p _ _ _ _ hC v => cancel p hC v,
    fun m _ _ _ _ hx0 hx => ⟨has_the_form m hx0 hx, fun h => never_more_than_the_start m h hx0 hx⟩,
    fun m _ _ h => breaks_down m h⟩

end ZeroInTheDenominator
