import ZeroInTheDenominator
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

/-!
# A zero in the denominator, with "at most" and with "at least"

`ZeroInTheDenominator.lean` proves the rule for a formula with "=". Many formulas are known only with "at
most" or with "at least". `X` changes with `t`, and `|X(t)|^p D(t)` is at most `A(t)`, or at least `A(t)`. `A`
is the numerator, `D` the denominator, `p` a whole number.

The main theorem, `at_most_and_at_least`, says:

1. "At least", with `D` 0 and `A` more than 0: `X` has no value there.
2. "At least", as `t` gets close to such a place: `X` grows without limit.
3. "At most", over a closed stretch of `t` where `D` is more than 0: `X` stays limited.
4. "At most" never shows growing without limit: where `A` is not negative, `X = 0` meets it, zero in `D` or not.
5. "At least" never shows staying limited: where `D` is not negative, anything larger meets it too.
6. The rewrite with "at most". `X` is never negative and changes in time at most as fast as `k X^(m+2)`, from
   the start `a`: then `X^(m+1) (1 - (m+1) k a^(m+1) t)` is at most `a^(m+1)`.
7. The rewrite with "at least": then it is at least `a^(m+1)`.
8. "At most", before the zero in the denominator: `X^(m+1)` is at most the numerator over the denominator.
9. "At least", `k a^(m+1)` more than 0: no `X` reaches the time `1/((m+1) k a^(m+1))`.
10. "At least", `k a^(m+1)` more than 0: an `X` with a value all the way up to that time grows without limit there.
11. "At most", a new 0 for `t` at any later time `s`: the same form holds from `s`, with `X(s)` as the start.
12. `k` and `X(s)` more than 0: seen from the new 0, the zero in the denominator is never earlier. It is at the
    same time exactly when `X(s)` is as large as "at most" allows.
13. "At most" with a zero in the denominator decides nothing. For every `k` and `a` more than 0, two things obey
    the same "at most" from the start `a`: one never changes, the other grows without limit at the zero.

Nothing in this file is taken from physics.
-/

open Set Filter Topology

namespace AtMostAtLeast

/-! ## The form with "at most" and with "at least" -/

/-- At most: `|X(t)|^p D(t) ≤ A(t)` at every `t` in `s`. `A` is the numerator, `D` the denominator.
It is `|X|^p ≤ A/D`, written without dividing. -/
def AtMost (p : ℕ) (A D x : ℝ → ℝ) (s : Set ℝ) : Prop := ∀ t ∈ s, |x t| ^ p * D t ≤ A t

/-- At least: `A(t) ≤ |X(t)|^p D(t)` at every `t` in `s`. It is `A/D ≤ |X|^p`, written without dividing. -/
def AtLeast (p : ℕ) (A D x : ℝ → ℝ) (s : Set ℝ) : Prop := ∀ t ∈ s, A t ≤ |x t| ^ p * D t

/-- `x` changes in time at most as fast as `k x^(m+2)`, at every `t` in `s`. -/
def RateAtMost (m : ℕ) (k : ℝ) (x : ℝ → ℝ) (s : Set ℝ) : Prop :=
  ∀ t ∈ s, ∃ r : ℝ, HasDerivAt x r t ∧ r ≤ k * x t ^ (m + 2)

/-- `x` changes in time at least as fast as `k x^(m+2)`, at every `t` in `s`. -/
def RateAtLeast (m : ℕ) (k : ℝ) (x : ℝ → ℝ) (s : Set ℝ) : Prop :=
  ∀ t ∈ s, ∃ r : ℝ, HasDerivAt x r t ∧ k * x t ^ (m + 2) ≤ r

/-! ## The general rule -/

/-- 1. "At least", a zero in the denominator, the numerator more than 0: `X` has no value there. -/
theorem no_value_at_least {p : ℕ} {A D x : ℝ → ℝ} {s : Set ℝ} (h : AtLeast p A D x s) {t : ℝ} (hD : D t = 0)
    (hA : 0 < A t) : t ∉ s := fun ht => by
  have h1 := h t ht
  rw [hD, mul_zero] at h1
  exact not_lt.mpr h1 hA

/-- 2. "At least", the denominator goes to 0, the numerator goes to something more than 0: `X` grows without
limit. -/
theorem grows_without_limit_at_least {p : ℕ} {A D x : ℝ → ℝ} {s : Set ℝ} (h : AtLeast p A D x s) {t₀ A₀ : ℝ}
    (hD : Tendsto D (𝓝[s] t₀) (𝓝 0)) (hA : Tendsto A (𝓝[s] t₀) (𝓝 A₀)) (hA₀ : 0 < A₀) :
    Tendsto (fun t => |x t|) (𝓝[s] t₀) atTop := by
  refine tendsto_atTop.mpr fun M => ?_
  have hM : (0 : ℝ) < max M 1 := lt_of_lt_of_le one_pos (le_max_right M 1)
  have hMp : 0 < max M 1 ^ p := pow_pos hM p
  filter_upwards [Metric.tendsto_nhds.mp hD (A₀ / 2 / max M 1 ^ p) (div_pos (half_pos hA₀) hMp),
    hA.eventually (lt_mem_nhds (half_lt_self hA₀)), eventually_mem_nhdsWithin] with t h1 h2 hts
  rw [Real.dist_eq, sub_zero] at h1
  have h3 : max M 1 ^ p * |D t| < A₀ / 2 := (lt_div_iff₀' hMp).mp h1
  by_contra hlt
  have h4 : |x t| ≤ max M 1 := le_trans (le_of_lt (not_le.mp hlt)) (le_max_left M 1)
  have h5 : |x t| ^ p * D t ≤ |x t| ^ p * |D t| :=
    mul_le_mul_of_nonneg_left (le_abs_self _) (pow_nonneg (abs_nonneg _) p)
  have h6 : |x t| ^ p * |D t| ≤ max M 1 ^ p * |D t| :=
    mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg _) h4 p) (abs_nonneg _)
  linarith [h t hts]

/-- 3. "At most", over a closed stretch where the denominator is more than 0: `X` stays limited. -/
theorem stays_limited_at_most {p : ℕ} (hp : p ≠ 0) {A D x : ℝ → ℝ} {s : Set ℝ} (h : AtMost p A D x s)
    {t₁ t₂ : ℝ} (hA : ContinuousOn A (Icc t₁ t₂)) (hD : ContinuousOn D (Icc t₁ t₂))
    (hD0 : ∀ t ∈ Icc t₁ t₂, 0 < D t) : ∃ C, ∀ t ∈ Icc t₁ t₂ ∩ s, |x t| ≤ C := by
  obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn (f := fun t => A t / D t)
    (hA.div hD fun t ht => (hD0 t ht).ne')
  refine ⟨max 1 K, fun t ht => ?_⟩
  have h1 : |x t| ^ p ≤ K :=
    le_trans ((le_div_iff₀ (hD0 t ht.1)).mpr (h t ht.2)) (le_trans (le_abs_self _) (hK t ht.1))
  rcases le_total (|x t|) 1 with h2 | h2
  · exact le_trans h2 (le_max_left 1 K)
  · exact le_trans (le_trans (le_self_pow₀ h2 hp) h1) (le_max_right 1 K)

/-- 4. "At most" never shows growing without limit: `X = 0` meets every "at most" whose numerator is not
negative, with a zero in the denominator or without. -/
theorem at_most_met_by_zero {p : ℕ} (hp : p ≠ 0) {A D : ℝ → ℝ} {s : Set ℝ} (hA : ∀ t ∈ s, 0 ≤ A t) :
    AtMost p A D (fun _ => 0) s := fun t ht => by
  rw [abs_zero, zero_pow hp, zero_mul]
  exact hA t ht

/-- 5. "At least" never shows staying limited: where the denominator is not negative, anything larger meets
it too. -/
theorem at_least_met_by_larger {p : ℕ} {A D x y : ℝ → ℝ} {s : Set ℝ} (h : AtLeast p A D x s)
    (hD : ∀ t ∈ s, 0 ≤ D t) (hxy : ∀ t ∈ s, |x t| ≤ |y t|) : AtLeast p A D y s := fun t ht =>
  le_trans (h t ht) (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (abs_nonneg _) (hxy t ht) p) (hD t ht))

/-! ## The comparison behind the rewrite -/

/-- `w` starts at 0 or less, and its rate of change is at most `φ w`, with `φ` limited from above: `w` is
never more than 0. -/
theorem never_more_than_zero {w φ : ℝ → ℝ} {K T : ℝ} (hw0 : w 0 ≤ 0)
    (hw : ∀ t ∈ Icc 0 T, ∃ r : ℝ, HasDerivAt w r t ∧ r ≤ φ t * w t) (hφ : ∀ t ∈ Icc 0 T, φ t ≤ K) :
    ∀ t ∈ Icc 0 T, w t ≤ 0 := by
  have h1 : ∀ t ∈ Icc 0 T, HasDerivAt w (deriv w t) t ∧ deriv w t ≤ φ t * w t := fun t ht => by
    obtain ⟨r, hr, hr2⟩ := hw t ht
    rw [hr.deriv]
    exact ⟨hr, hr2⟩
  have h2 : ∀ ε > 0, ∀ t ∈ Icc 0 T, w t ≤ ε * Real.exp ((K + 1) * t) := fun ε hε => by
    have hB : ∀ t, HasDerivAt (fun t => ε * Real.exp ((K + 1) * t)) ((K + 1) * (ε * Real.exp ((K + 1) * t))) t :=
      fun t => (((hasDerivAt_id t).const_mul (K + 1)).exp.const_mul ε).congr_deriv (by simp only [id]; ring)
    refine image_le_of_deriv_right_lt_deriv_boundary'
      (fun t ht => (h1 t ht).1.continuousAt.continuousWithinAt)
      (fun t ht => (h1 t (Ico_subset_Icc_self ht)).1.hasDerivWithinAt)
      (le_trans hw0 (mul_nonneg hε.le (Real.exp_pos _).le))
      (fun t _ => (hB t).continuousAt.continuousWithinAt) (fun t _ => (hB t).hasDerivWithinAt)
      (fun t ht he => ?_)
    have hpos : 0 < ε * Real.exp ((K + 1) * t) := mul_pos hε (Real.exp_pos _)
    have h3 := (h1 t (Ico_subset_Icc_self ht)).2
    rw [he] at h3
    linarith [mul_le_mul_of_nonneg_right (hφ t (Ico_subset_Icc_self ht)) hpos.le]
  intro t ht
  refine le_of_forall_pos_le_add fun ε hε => ?_
  have hE := Real.exp_pos ((K + 1) * t)
  have h4 := h2 _ (div_pos hε hE) t ht
  rwa [div_mul_cancel₀ ε hE.ne', ← zero_add ε] at h4

/-- The denominator `1 - c t` changes in time at the constant rate `-c`. -/
theorem rate_of_the_denominator (c t : ℝ) : HasDerivAt (fun t => 1 - c * t) (-c) t := by
  simpa using ((hasDerivAt_id t).const_mul c).const_sub 1

/-- The comparison for "at most" (`σ = 1`) and for "at least" (`σ = -1`) in one: up to a time `t` where the
denominator is not negative. -/
theorem compare_up_to (m : ℕ) (σ : ℝ) {k a t : ℝ} {x : ℝ → ℝ} (ht : 0 ≤ t) (hx0 : x 0 = a)
    (hpos : ∀ τ ∈ Icc 0 t, 0 ≤ x τ) (hD : 0 ≤ 1 - (m + 1) * k * a ^ (m + 1) * t)
    (hx : ∀ τ ∈ Icc 0 t, ∃ r : ℝ, HasDerivAt x r τ ∧ σ * r ≤ σ * (k * x τ ^ (m + 2))) :
    σ * (x t ^ (m + 1) * (1 - (m + 1) * k * a ^ (m + 1) * t) - a ^ (m + 1)) ≤ 0 := by
  have hDτ : ∀ τ ∈ Icc 0 t, 0 ≤ 1 - (m + 1) * k * a ^ (m + 1) * τ := fun τ hτ => by
    rcases le_total 0 ((m + 1) * k * a ^ (m + 1)) with hc | hc
    · linarith [mul_le_mul_of_nonneg_left hτ.2 hc]
    · linarith [mul_nonpos_of_nonpos_of_nonneg hc hτ.1]
  have hxc : ContinuousOn x (Icc 0 t) := fun τ hτ => by
    obtain ⟨r, hr, -⟩ := hx τ hτ
    exact hr.continuousAt.continuousWithinAt
  obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn
    (f := fun τ => (m + 1) * k * x τ ^ (m + 1)) (by fun_prop)
  refine never_more_than_zero (K := K) (T := t) (φ := fun τ => (m + 1) * k * x τ ^ (m + 1))
    (w := fun τ => σ * (x τ ^ (m + 1) * (1 - (m + 1) * k * a ^ (m + 1) * τ) - a ^ (m + 1)))
    (by simp [hx0]) (fun τ hτ => ?_) (fun τ hτ => le_trans (le_abs_self _) (hK τ hτ)) t (right_mem_Icc.mpr ht)
  obtain ⟨r, hr, hr2⟩ := hx τ hτ
  refine ⟨_, (((hr.pow (m + 1)).mul (rate_of_the_denominator _ τ)).sub_const _).const_mul σ, ?_⟩
  simp only [Pi.pow_apply, Nat.add_sub_cancel]
  push_cast
  have h1 : 0 ≤ (m + 1) * x τ ^ m * (1 - (m + 1) * k * a ^ (m + 1) * τ) :=
    mul_nonneg (mul_nonneg (by positivity) (pow_nonneg (hpos τ hτ) m)) (hDτ τ hτ)
  calc _ = (m + 1) * x τ ^ m * (1 - (m + 1) * k * a ^ (m + 1) * τ) * (σ * r)
          - σ * (x τ ^ (m + 1) * ((m + 1) * k * a ^ (m + 1))) := by ring
    _ ≤ (m + 1) * x τ ^ m * (1 - (m + 1) * k * a ^ (m + 1) * τ) * (σ * (k * x τ ^ (m + 2)))
          - σ * (x τ ^ (m + 1) * ((m + 1) * k * a ^ (m + 1))) :=
        sub_le_sub_right (mul_le_mul_of_nonneg_left hr2 h1) _
    _ = _ := by ring

/-- `k a^(m+1)` more than 0: the time `1/((m+1) k a^(m+1))` is more than 0, and the denominator is 0 there. -/
theorem the_time_of_the_zero (m : ℕ) {k a : ℝ} (h : 0 < k * a ^ (m + 1)) :
    0 < 1 / ((m + 1) * k * a ^ (m + 1)) ∧
    1 - (m + 1) * k * a ^ (m + 1) * (1 / ((m + 1) * k * a ^ (m + 1))) = 0 := by
  have hc : 0 < (m + 1) * k * a ^ (m + 1) := mul_assoc (m + 1 : ℝ) _ _ ▸ mul_pos (by positivity) h
  exact ⟨one_div_pos.mpr hc, by rw [mul_one_div_cancel hc.ne', sub_self]⟩

/-! ## The rewrite -/

/-- 6. The rewrite with "at most". `x` is never negative and changes at most as fast as `k x^(m+2)`, from the
start `a`: it has the form with "at most", with the same numerator and denominator as with "=". -/
theorem has_the_form_at_most (m : ℕ) {k a T : ℝ} {x : ℝ → ℝ} (hx0 : x 0 = a) (hpos : ∀ t ∈ Icc 0 T, 0 ≤ x t)
    (hx : RateAtMost m k x (Icc 0 T)) :
    AtMost (m + 1) (fun _ => a ^ (m + 1)) (fun t => 1 - (m + 1) * k * a ^ (m + 1) * t) x (Icc 0 T) := by
  intro t ht
  show |x t| ^ (m + 1) * (1 - (m + 1) * k * a ^ (m + 1) * t) ≤ a ^ (m + 1)
  have hsub : ∀ τ ∈ Icc 0 t, τ ∈ Icc 0 T := fun τ hτ => ⟨hτ.1, le_trans hτ.2 ht.2⟩
  have ha : 0 ≤ a := hx0 ▸ hpos 0 (left_mem_Icc.mpr (le_trans ht.1 ht.2))
  rw [abs_of_nonneg (hpos t ht)]
  rcases le_total 0 (1 - (m + 1) * k * a ^ (m + 1) * t) with hD | hD
  · have h1 := compare_up_to m 1 ht.1 hx0 (fun τ hτ => hpos τ (hsub τ hτ)) hD fun τ hτ => by
      simpa only [one_mul] using hx τ (hsub τ hτ)
    linarith
  · exact le_trans (mul_nonpos_of_nonneg_of_nonpos (pow_nonneg (hpos t ht) _) hD) (pow_nonneg ha _)

/-- 7. The rewrite with "at least". -/
theorem has_the_form_at_least (m : ℕ) {k a T : ℝ} {x : ℝ → ℝ} (hx0 : x 0 = a) (hpos : ∀ t ∈ Icc 0 T, 0 ≤ x t)
    (hx : RateAtLeast m k x (Icc 0 T)) :
    AtLeast (m + 1) (fun _ => a ^ (m + 1)) (fun t => 1 - (m + 1) * k * a ^ (m + 1) * t) x (Icc 0 T) := by
  have key : ∀ t ∈ Icc 0 T, 0 ≤ 1 - (m + 1) * k * a ^ (m + 1) * t →
      a ^ (m + 1) ≤ x t ^ (m + 1) * (1 - (m + 1) * k * a ^ (m + 1) * t) := fun t ht hD => by
    have hsub : ∀ τ ∈ Icc 0 t, τ ∈ Icc 0 T := fun τ hτ => ⟨hτ.1, le_trans hτ.2 ht.2⟩
    have h1 := compare_up_to m (-1) ht.1 hx0 (fun τ hτ => hpos τ (hsub τ hτ)) hD fun τ hτ => by
      obtain ⟨r, hr, hr2⟩ := hx τ (hsub τ hτ)
      exact ⟨r, hr, by linarith⟩
    linarith
  intro t ht
  show a ^ (m + 1) ≤ |x t| ^ (m + 1) * (1 - (m + 1) * k * a ^ (m + 1) * t)
  rw [abs_of_nonneg (hpos t ht)]
  rcases le_or_gt 0 (1 - (m + 1) * k * a ^ (m + 1) * t) with hD | hD
  · exact key t ht hD
  · exfalso
    have ha : 0 ≤ a := hx0 ▸ hpos 0 (left_mem_Icc.mpr (le_trans ht.1 ht.2))
    have hc : 0 < (m + 1) * k * a ^ (m + 1) := pos_of_mul_pos_left (by linarith) ht.1
    have hka : 0 < k * a ^ (m + 1) := pos_of_mul_pos_right (mul_assoc (m + 1 : ℝ) _ _ ▸ hc) (by positivity)
    obtain ⟨h1, h2⟩ := the_time_of_the_zero m hka
    have h3 := key _ ⟨h1.le, le_trans ((div_le_iff₀' hc).mpr (by linarith)) ht.2⟩ h2.ge
    rw [h2, mul_zero] at h3
    exact not_lt.mpr h3 ((pow_nonneg ha _).lt_of_ne' (right_ne_zero_of_mul hka.ne'))

/-- 8. "At most", before the zero in the denominator: `x` is limited by the numerator over the denominator. -/
theorem limited_before_the_zero (m : ℕ) {k a T : ℝ} {x : ℝ → ℝ} (hx0 : x 0 = a)
    (hpos : ∀ t ∈ Icc 0 T, 0 ≤ x t) (hx : RateAtMost m k x (Icc 0 T)) {t : ℝ} (ht : t ∈ Icc 0 T)
    (hD : (m + 1) * k * a ^ (m + 1) * t < 1) :
    x t ^ (m + 1) ≤ a ^ (m + 1) / (1 - (m + 1) * k * a ^ (m + 1) * t) := by
  rw [le_div_iff₀ (sub_pos.mpr hD), ← abs_of_nonneg (hpos t ht)]
  exact has_the_form_at_most m hx0 hpos hx t ht

/-- 9. "At least", `k a^(m+1)` more than 0: no `x` reaches the time `1/((m+1) k a^(m+1))`. -/
theorem breaks_down_at_least (m : ℕ) {k a : ℝ} (h : 0 < k * a ^ (m + 1)) :
    ¬ ∃ x : ℝ → ℝ, x 0 = a ∧ (∀ t ∈ Icc 0 (1 / ((m + 1) * k * a ^ (m + 1))), 0 ≤ x t) ∧
      RateAtLeast m k x (Icc 0 (1 / ((m + 1) * k * a ^ (m + 1)))) := by
  rintro ⟨x, hx0, hpos, hx⟩
  obtain ⟨h1, h2⟩ := the_time_of_the_zero m h
  have ha : 0 ≤ a := hx0 ▸ hpos 0 (left_mem_Icc.mpr h1.le)
  have hA : 0 < a ^ (m + 1) := (pow_nonneg ha _).lt_of_ne' (right_ne_zero_of_mul h.ne')
  exact no_value_at_least (has_the_form_at_least m hx0 hpos hx) h2 hA (right_mem_Icc.mpr h1.le)

/-- 10. "At least", `k a^(m+1)` more than 0: an `x` that has a value all the way up to that time grows
without limit there. -/
theorem grows_without_limit_by_the_zero (m : ℕ) {k a : ℝ} (h : 0 < k * a ^ (m + 1)) {x : ℝ → ℝ}
    (hx0 : x 0 = a) (hpos : ∀ t ∈ Ico 0 (1 / ((m + 1) * k * a ^ (m + 1))), 0 ≤ x t)
    (hx : RateAtLeast m k x (Ico 0 (1 / ((m + 1) * k * a ^ (m + 1))))) :
    Tendsto (fun t => |x t|)
      (𝓝[Ico 0 (1 / ((m + 1) * k * a ^ (m + 1)))] (1 / ((m + 1) * k * a ^ (m + 1)))) atTop := by
  obtain ⟨h1, h2⟩ := the_time_of_the_zero m h
  have ha : 0 ≤ a := hx0 ▸ hpos 0 (left_mem_Ico.mpr h1)
  have hA : 0 < a ^ (m + 1) := (pow_nonneg ha _).lt_of_ne' (right_ne_zero_of_mul h.ne')
  have h3 : AtLeast (m + 1) (fun _ => a ^ (m + 1)) (fun t => 1 - (m + 1) * k * a ^ (m + 1) * t) x
      (Ico 0 (1 / ((m + 1) * k * a ^ (m + 1)))) := fun t ht =>
    has_the_form_at_least m (T := t) hx0 (fun τ hτ => hpos τ ⟨hτ.1, lt_of_le_of_lt hτ.2 ht.2⟩)
      (fun τ hτ => hx τ ⟨hτ.1, lt_of_le_of_lt hτ.2 ht.2⟩) t (right_mem_Icc.mpr ht.1)
  have h4 := (rate_of_the_denominator ((m + 1) * k * a ^ (m + 1))
    (1 / ((m + 1) * k * a ^ (m + 1)))).continuousAt.tendsto
  rw [h2] at h4
  exact grows_without_limit_at_least h3 (h4.mono_left nhdsWithin_le_nhds) tendsto_const_nhds hA

/-! ## A new 0 for the time -/

/-- 11. A new 0 for `t`, at any later time `s`: the same form holds from `s`, with the value at `s` as the
start. -/
theorem from_any_start_at_most (m : ℕ) {k T s : ℝ} {x : ℝ → ℝ} (hs : s ∈ Icc 0 T)
    (hpos : ∀ t ∈ Icc 0 T, 0 ≤ x t) (hx : RateAtMost m k x (Icc 0 T)) :
    ∀ t ∈ Icc s T, |x t| ^ (m + 1) * (1 - (m + 1) * k * x s ^ (m + 1) * (t - s)) ≤ x s ^ (m + 1) := by
  intro t ht
  have hsub : ∀ τ ∈ Icc 0 (T - s), s + τ ∈ Icc 0 T := fun τ hτ =>
    ⟨add_nonneg hs.1 hτ.1, by linarith [hτ.2]⟩
  have h1 := has_the_form_at_most m (k := k) (T := T - s) (x := fun τ => x (s + τ)) rfl
    (fun τ hτ => hpos _ (hsub τ hτ))
    (fun τ hτ => by
      obtain ⟨r, hr, hr2⟩ := hx _ (hsub τ hτ)
      exact ⟨r, hr.comp_const_add s τ, hr2⟩)
    (t - s) ⟨sub_nonneg.mpr ht.1, sub_le_sub_right ht.2 s⟩
  simpa only [add_zero, add_sub_cancel] using h1

/-- 12. Seen from the new 0 at `s`, the zero in the denominator is never earlier than it was seen from the
first start. It is at the same time exactly when `x` at `s` is as large as "at most" allows. -/
theorem the_zero_is_never_earlier (m : ℕ) {k a T s : ℝ} {x : ℝ → ℝ} (hk : 0 < k) (hx0 : x 0 = a)
    (hpos : ∀ t ∈ Icc 0 T, 0 ≤ x t) (hx : RateAtMost m k x (Icc 0 T)) (hs : s ∈ Icc 0 T) (hxs : 0 < x s) :
    1 / ((m + 1) * k * a ^ (m + 1)) ≤ s + 1 / ((m + 1) * k * x s ^ (m + 1)) ∧
    (1 / ((m + 1) * k * a ^ (m + 1)) = s + 1 / ((m + 1) * k * x s ^ (m + 1)) ↔
      x s ^ (m + 1) * (1 - (m + 1) * k * a ^ (m + 1) * s) = a ^ (m + 1)) := by
  have h1 : |x s| ^ (m + 1) * (1 - (m + 1) * k * a ^ (m + 1) * s) ≤ a ^ (m + 1) :=
    has_the_form_at_most m hx0 hpos hx s hs
  rw [abs_of_pos hxs] at h1
  have ha : 0 ≤ a := hx0 ▸ hpos 0 (left_mem_Icc.mpr (le_trans hs.1 hs.2))
  have hX : 0 < x s ^ (m + 1) := pow_pos hxs _
  have hA : 0 < a ^ (m + 1) := lt_of_le_of_ne (pow_nonneg ha _) fun h0 => by
    rw [← h0] at h1
    linarith
  have hc : 0 < (m + 1) * k := mul_pos (by positivity) hk
  generalize (m + 1) * k = c at hc h1 ⊢
  generalize x s ^ (m + 1) = X at hX h1 ⊢
  generalize a ^ (m + 1) = A at hA h1 ⊢
  have h2 : s + 1 / (c * X) - 1 / (c * A) = (A - X * (1 - c * A * s)) / (c * A * X) := by
    field_simp
    ring
  have h3 : 0 < c * A * X := mul_pos (mul_pos hc hA) hX
  refine ⟨sub_nonneg.mp (h2 ▸ div_nonneg (sub_nonneg.mpr h1) h3.le), fun h => ?_, fun h => ?_⟩
  · rw [h, sub_self, eq_comm, div_eq_zero_iff, or_iff_left h3.ne'] at h2
    linarith
  · rw [h, sub_self, zero_div] at h2
    linarith

/-! ## "At most" with a zero in the denominator decides nothing -/

/-- 13. Two things obey the same "at most", from the same start `a`, with the same zero in the denominator.
The first never changes. The second also obeys "at least", and grows without limit at the zero. -/
theorem at_most_decides_nothing (m : ℕ) {k a : ℝ} (hk : 0 < k) (ha : 0 < a) :
    (∃ x : ℝ → ℝ, x 0 = a ∧ (∀ t, 0 ≤ x t) ∧ RateAtMost m k x univ ∧ ∀ t, |x t| ≤ a) ∧
    (∃ x : ℝ → ℝ, x 0 = a ∧ (∀ t ∈ Ico 0 (1 / ((m + 1) * k * a ^ (m + 1))), 0 ≤ x t) ∧
      RateAtMost m k x (Ico 0 (1 / ((m + 1) * k * a ^ (m + 1)))) ∧
      RateAtLeast m k x (Ico 0 (1 / ((m + 1) * k * a ^ (m + 1)))) ∧
      Tendsto (fun t => |x t|)
        (𝓝[Ico 0 (1 / ((m + 1) * k * a ^ (m + 1)))] (1 / ((m + 1) * k * a ^ (m + 1)))) atTop) := by
  refine ⟨⟨fun _ => a, rfl, fun _ => ha.le,
    fun t _ => ⟨0, hasDerivAt_const t a, by positivity⟩, fun _ => (abs_of_pos ha).le⟩, ?_⟩
  have h : 0 < k * a ^ (m + 1) := by positivity
  have hc : 0 < (m + 1) * k * a ^ (m + 1) := by positivity
  have hD : ∀ t ∈ Ico 0 (1 / ((m + 1) * k * a ^ (m + 1))), 0 < 1 - (m + 1) * k * a ^ (m + 1) * t :=
    fun t ht => sub_pos.mpr ((lt_div_iff₀' hc).mp ht.2)
  let x : ℝ → ℝ := fun t => a * (1 - (m + 1) * k * a ^ (m + 1) * t) ^ (-1 / (m + 1) : ℝ)
  have hx0 : x 0 = a := by simp [x]
  have hpos : ∀ t ∈ Ico 0 (1 / ((m + 1) * k * a ^ (m + 1))), 0 ≤ x t := fun t ht =>
    mul_nonneg ha.le (Real.rpow_nonneg (hD t ht).le _)
  have hx : ∀ t ∈ Ico 0 (1 / ((m + 1) * k * a ^ (m + 1))), HasDerivAt x (k * x t ^ (m + 2)) t :=
    fun t ht => by
    refine (((rate_of_the_denominator _ t).rpow_const (Or.inl (hD t ht).ne')).const_mul a).congr_deriv ?_
    have hm : (m + 1 : ℝ) ≠ 0 := by positivity
    have h1 : ((1 - (m + 1) * k * a ^ (m + 1) * t) ^ (-1 / (m + 1) : ℝ)) ^ (m + 2) =
        (1 - (m + 1) * k * a ^ (m + 1) * t) ^ (-1 / (m + 1) - 1 : ℝ) := by
      rw [← Real.rpow_natCast, ← Real.rpow_mul (hD t ht).le]
      congr 1
      push_cast
      field_simp
      ring
    have h2 : -((m + 1) * k * a ^ (m + 1)) * (-1 / (m + 1)) = k * a ^ (m + 1) := by field_simp
    simp only [x]
    rw [mul_pow, h1, h2]
    ring
  have hle : RateAtLeast m k x (Ico 0 (1 / ((m + 1) * k * a ^ (m + 1)))) := fun t ht => ⟨_, hx t ht, le_rfl⟩
  exact ⟨x, hx0, hpos, fun t ht => ⟨_, hx t ht, le_rfl⟩, hle, grows_without_limit_by_the_zero m h hx0 hpos hle⟩

/-! ## The main theorem -/

/-- **A zero in the denominator, with "at most" and with "at least".** The thirteen statements, in order. -/
theorem at_most_and_at_least :
    (∀ (p : ℕ) (A D x : ℝ → ℝ) (s : Set ℝ), AtLeast p A D x s → ∀ t : ℝ, D t = 0 → 0 < A t → t ∉ s) ∧
    (∀ (p : ℕ) (A D x : ℝ → ℝ) (s : Set ℝ), AtLeast p A D x s → ∀ t₀ A₀ : ℝ,
      Tendsto D (𝓝[s] t₀) (𝓝 0) → Tendsto A (𝓝[s] t₀) (𝓝 A₀) → 0 < A₀ →
      Tendsto (fun t => |x t|) (𝓝[s] t₀) atTop) ∧
    (∀ p : ℕ, p ≠ 0 → ∀ (A D x : ℝ → ℝ) (s : Set ℝ), AtMost p A D x s → ∀ t₁ t₂ : ℝ,
      ContinuousOn A (Icc t₁ t₂) → ContinuousOn D (Icc t₁ t₂) → (∀ t ∈ Icc t₁ t₂, 0 < D t) →
      ∃ C, ∀ t ∈ Icc t₁ t₂ ∩ s, |x t| ≤ C) ∧
    (∀ p : ℕ, p ≠ 0 → ∀ (A D : ℝ → ℝ) (s : Set ℝ), (∀ t ∈ s, 0 ≤ A t) → AtMost p A D (fun _ => 0) s) ∧
    (∀ (p : ℕ) (A D x y : ℝ → ℝ) (s : Set ℝ), AtLeast p A D x s → (∀ t ∈ s, 0 ≤ D t) →
      (∀ t ∈ s, |x t| ≤ |y t|) → AtLeast p A D y s) ∧
    (∀ (m : ℕ) (k a T : ℝ) (x : ℝ → ℝ), x 0 = a → (∀ t ∈ Icc 0 T, 0 ≤ x t) → RateAtMost m k x (Icc 0 T) →
      AtMost (m + 1) (fun _ => a ^ (m + 1)) (fun t => 1 - (m + 1) * k * a ^ (m + 1) * t) x (Icc 0 T)) ∧
    (∀ (m : ℕ) (k a T : ℝ) (x : ℝ → ℝ), x 0 = a → (∀ t ∈ Icc 0 T, 0 ≤ x t) → RateAtLeast m k x (Icc 0 T) →
      AtLeast (m + 1) (fun _ => a ^ (m + 1)) (fun t => 1 - (m + 1) * k * a ^ (m + 1) * t) x (Icc 0 T)) ∧
    (∀ (m : ℕ) (k a T : ℝ) (x : ℝ → ℝ), x 0 = a → (∀ t ∈ Icc 0 T, 0 ≤ x t) → RateAtMost m k x (Icc 0 T) →
      ∀ t ∈ Icc 0 T, (m + 1) * k * a ^ (m + 1) * t < 1 →
      x t ^ (m + 1) ≤ a ^ (m + 1) / (1 - (m + 1) * k * a ^ (m + 1) * t)) ∧
    (∀ (m : ℕ) (k a : ℝ), 0 < k * a ^ (m + 1) →
      ¬ ∃ x : ℝ → ℝ, x 0 = a ∧ (∀ t ∈ Icc 0 (1 / ((m + 1) * k * a ^ (m + 1))), 0 ≤ x t) ∧
        RateAtLeast m k x (Icc 0 (1 / ((m + 1) * k * a ^ (m + 1))))) ∧
    (∀ (m : ℕ) (k a : ℝ), 0 < k * a ^ (m + 1) → ∀ x : ℝ → ℝ, x 0 = a →
      (∀ t ∈ Ico 0 (1 / ((m + 1) * k * a ^ (m + 1))), 0 ≤ x t) →
      RateAtLeast m k x (Ico 0 (1 / ((m + 1) * k * a ^ (m + 1)))) →
      Tendsto (fun t => |x t|)
        (𝓝[Ico 0 (1 / ((m + 1) * k * a ^ (m + 1)))] (1 / ((m + 1) * k * a ^ (m + 1)))) atTop) ∧
    (∀ (m : ℕ) (k T s : ℝ) (x : ℝ → ℝ), s ∈ Icc 0 T → (∀ t ∈ Icc 0 T, 0 ≤ x t) → RateAtMost m k x (Icc 0 T) →
      ∀ t ∈ Icc s T, |x t| ^ (m + 1) * (1 - (m + 1) * k * x s ^ (m + 1) * (t - s)) ≤ x s ^ (m + 1)) ∧
    (∀ (m : ℕ) (k a T s : ℝ) (x : ℝ → ℝ), 0 < k → x 0 = a → (∀ t ∈ Icc 0 T, 0 ≤ x t) →
      RateAtMost m k x (Icc 0 T) → s ∈ Icc 0 T → 0 < x s →
      1 / ((m + 1) * k * a ^ (m + 1)) ≤ s + 1 / ((m + 1) * k * x s ^ (m + 1)) ∧
      (1 / ((m + 1) * k * a ^ (m + 1)) = s + 1 / ((m + 1) * k * x s ^ (m + 1)) ↔
        x s ^ (m + 1) * (1 - (m + 1) * k * a ^ (m + 1) * s) = a ^ (m + 1))) ∧
    (∀ (m : ℕ) (k a : ℝ), 0 < k → 0 < a →
      (∃ x : ℝ → ℝ, x 0 = a ∧ (∀ t, 0 ≤ x t) ∧ RateAtMost m k x univ ∧ ∀ t, |x t| ≤ a) ∧
      (∃ x : ℝ → ℝ, x 0 = a ∧ (∀ t ∈ Ico 0 (1 / ((m + 1) * k * a ^ (m + 1))), 0 ≤ x t) ∧
        RateAtMost m k x (Ico 0 (1 / ((m + 1) * k * a ^ (m + 1)))) ∧
        RateAtLeast m k x (Ico 0 (1 / ((m + 1) * k * a ^ (m + 1)))) ∧
        Tendsto (fun t => |x t|)
          (𝓝[Ico 0 (1 / ((m + 1) * k * a ^ (m + 1)))] (1 / ((m + 1) * k * a ^ (m + 1)))) atTop)) :=
  ⟨@no_value_at_least, @grows_without_limit_at_least, @stays_limited_at_most, @at_most_met_by_zero,
    @at_least_met_by_larger, @has_the_form_at_most, @has_the_form_at_least, @limited_before_the_zero,
    @breaks_down_at_least, @grows_without_limit_by_the_zero, @from_any_start_at_most,
    @the_zero_is_never_earlier, @at_most_decides_nothing⟩

end AtMostAtLeast
