import TheFactsDoNotDecide
import Mathlib.Analysis.MeanInequalitiesPow

/-!
# The power that decides, and no smaller one

`x` is an amount in time that rises no faster than `k x^(m+2)`. A zero is a finite time towards which `x`
does not stay limited. The file `TheFactsDoNotDecide` shows that a limit on the total of `x^(m+1)` over time is
the same as no zero. This file shows that no smaller power can take its place.

The main theorem, `no_smaller_power`: for every whole number `m` and every `k` more than 0 there is one `x` with
infinitely many zeros before the time 1, such that

1. for every power `q` with `0 < q < m + 1` the total of `x^q` over all the stretches together is limited;
2. on no stretch is the total of `x^(m+1)` limited.

For the rate `k x³` (`m = 1`) this says: every power below 2 leaves the number of zeros open, and 2 settles it.

Between two zeros `a` and `b` the example is a constant times `d^(-1/(m+1))`, with
`d = (t - a)(b - t)/(b - a)`. This `d` is 0 at both ends and changes no faster than the time itself.

Nothing in this file is taken from physics.
-/

open Set Filter Topology MeasureTheory

namespace NoSmallerPower

open AtMostAtLeast WhatTwoFactsPermit TheFactsDoNotDecide

/-! ## The number `d` between two times -/

/-- `d = (t - a)(b - t)/(b - a)`: 0 at `a` and at `b`, and more than 0 between them. -/
noncomputable def Between (a b t : ℝ) : ℝ := (t - a) * (b - t) / (b - a)

/-- `d` is more than 0 between `a` and `b`, and at most the time to either end. -/
theorem between_pos {a b t : ℝ} (ht : t ∈ Ioo a b) :
    0 < Between a b t ∧ Between a b t ≤ t - a ∧ Between a b t ≤ b - t := by
  have h1 : 0 < t - a := sub_pos.mpr ht.1
  have h2 : 0 < b - t := sub_pos.mpr ht.2
  have h3 : 0 < b - a := by linarith
  refine ⟨by unfold Between; positivity, ?_, ?_⟩ <;> rw [Between, div_le_iff₀ h3] <;> nlinarith

/-- `d` changes no faster than the time itself. -/
theorem between_rate {a b t : ℝ} (ht : t ∈ Ioo a b) : ∃ r, HasDerivAt (Between a b) r t ∧ |r| ≤ 1 := by
  have h3 : 0 < b - a := by linarith [ht.1, ht.2]
  refine ⟨_, (((hasDerivAt_id t).sub_const a).mul ((hasDerivAt_id t).const_sub b)).div_const (b - a), ?_⟩
  rw [abs_div, abs_of_pos h3, div_le_one h3, abs_le]
  simp only [id]
  constructor <;> linarith [ht.1, ht.2]

/-- One over `d` is one over the time since `a` plus one over the time to `b`. -/
theorem between_inv {a b t : ℝ} (ht : t ∈ Ioo a b) : (Between a b t)⁻¹ = (t - a)⁻¹ + (b - t)⁻¹ := by
  have h1 : t - a ≠ 0 := (sub_pos.mpr ht.1).ne'
  have h2 : b - t ≠ 0 := (sub_pos.mpr ht.2).ne'
  have h3 : b - a ≠ 0 := by linarith [ht.1, ht.2]
  unfold Between
  field_simp
  ring

/-- `d` goes to 0 from above towards both ends. -/
theorem between_goes_to_zero {a b : ℝ} (hab : a < b) :
    Tendsto (Between a b) (𝓝[<] b) (𝓝[>] 0) ∧ Tendsto (Between a b) (𝓝[>] a) (𝓝[>] 0) := by
  have hc : Continuous (Between a b) := by unfold Between; fun_prop
  refine ⟨tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩, tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩⟩
  · have h := hc.tendsto b
    rw [show Between a b b = 0 by simp [Between]] at h
    exact h.mono_left nhdsWithin_le_nhds
  · filter_upwards [Ioo_mem_nhdsLT hab] with t ht using (between_pos ht).1
  · have h := hc.tendsto a
    rw [show Between a b a = 0 by simp [Between]] at h
    exact h.mono_left nhdsWithin_le_nhds
  · filter_upwards [Ioo_mem_nhdsGT hab] with t ht using (between_pos ht).1

/-! ## Totals between two times -/

/-- An amount without jumps between `a` and `b` has a total there. -/
theorem a_total_exists {f : ℝ → ℝ} {a b : ℝ} (hab : a < b) (hf : ContinuousOn f (Ioo a b)) :
    ∃ S, TotalOf f S (Ioo a b) :=
  ⟨fun t => ∫ s in ((a + b) / 2)..t, f s, fun t ht => intervalIntegral.integral_hasDerivAt_right
    ((hf.mono (ordConnected_Ioo.uIcc_subset ⟨by linarith, by linarith⟩ ht)).intervalIntegrable)
    (hf.stronglyMeasurableAtFilter isOpen_Ioo t ht) (hf.continuousAt (Ioo_mem_nhds ht.1 ht.2))⟩

/-- The total of the smaller amount rises by no more than the total of the larger one. -/
theorem smaller_total {f g S G : ℝ → ℝ} {a b : ℝ} (hfg : ∀ t ∈ Ioo a b, f t ≤ g t) (hS : TotalOf f S (Ioo a b))
    (hG : TotalOf g G (Ioo a b)) : ∀ t' ∈ Ioo a b, ∀ t ∈ Ioo a b, t' ≤ t → S t - S t' ≤ G t - G t' := by
  have h : MonotoneOn (fun t => G t - S t) (Ioo a b) := by
    refine monotoneOn_of_deriv_nonneg (convex_Ioo a b)
      (fun t ht => ((hG t ht).sub (hS t ht)).continuousAt.continuousWithinAt)
      (fun t ht =>
        ((hG t (interior_subset ht)).sub (hS t (interior_subset ht))).differentiableAt.differentiableWithinAt)
      fun t ht => ?_
    have h1 := ((hG t (interior_subset ht)).sub (hS t (interior_subset ht))).deriv
    exact h1 ▸ sub_nonneg.mpr (hfg t (interior_subset ht))
  intro t' ht' t ht htt
  linarith [h ht' ht htt]

/-! ## One stretch, and the power that decides -/

/-- One stretch of the example, between any two times `a < b`. For every `q` below `m + 1` the total of `x^q`
rises by at most a number that does not depend on the stretch, times `(b - a)^(1 - q/(m+1))`. -/
theorem one_stretch_every_power (m : ℕ) {k a b : ℝ} (hk : 0 < k) (hab : a < b) :
    ∃ x : ℝ → ℝ, (∀ t ∈ Ioo a b, 0 < x t) ∧ RateAtMost m k x (Ioo a b) ∧
      (Tendsto x (𝓝[<] b) atTop ∧ Tendsto x (𝓝[>] a) atTop) ∧
      ∀ q : ℝ, 0 < q → q < m + 1 → ∃ S, TotalOf (fun t => x t ^ q) S (Ioo a b) ∧
        ∀ t' ∈ Ioo a b, ∀ t ∈ Ioo a b, t' ≤ t → S t - S t' ≤
          2 * ((((m : ℝ) + 1) * k) ^ (-(1 : ℝ) / ((m : ℝ) + 1))) ^ q / (1 - q / ((m : ℝ) + 1)) *
            (b - a) ^ (1 - q / ((m : ℝ) + 1)) := by
  have hm : (0 : ℝ) < (m : ℝ) + 1 := by positivity
  have hM : 0 < ((m : ℝ) + 1) * k := by positivity
  obtain ⟨A, hA⟩ : ∃ A, A = (((m : ℝ) + 1) * k) ^ (-(1 : ℝ) / ((m : ℝ) + 1)) := ⟨_, rfl⟩
  have hA0 : 0 < A := hA ▸ Real.rpow_pos_of_pos hM _
  have hA1 : A ^ (m + 1) = (((m : ℝ) + 1) * k)⁻¹ := hA ▸ power_and_back m hM
  have he : -(1 : ℝ) / ((m : ℝ) + 1) < 0 := div_neg_of_neg_of_pos (by norm_num) hm
  have hg : ∀ t ∈ Ioo a b, 0 < Between a b t ^ (-(1 : ℝ) / ((m : ℝ) + 1)) := fun t ht =>
    Real.rpow_pos_of_pos (between_pos ht).1 _
  have hx : RateAtMost m k (fun t => A * Between a b t ^ (-(1 : ℝ) / ((m : ℝ) + 1))) (Ioo a b) := fun t ht => by
    obtain ⟨r, hr, hr1⟩ := between_rate ht
    have hd := (between_pos ht).1
    refine ⟨_, (hr.rpow_const (Or.inl hd.ne')).const_mul A, ?_⟩
    have h1 : k * (A * Between a b t ^ (-(1 : ℝ) / ((m : ℝ) + 1))) ^ (m + 2) =
        A * Between a b t ^ (-(1 : ℝ) / ((m : ℝ) + 1)) / Between a b t / ((m : ℝ) + 1) := by
      rw [pow_succ, mul_pow, hA1, power_and_back m hd]
      field_simp
    have h2 : 0 ≤ A * Between a b t ^ (-(1 : ℝ) / ((m : ℝ) + 1)) / Between a b t / ((m : ℝ) + 1) :=
      (div_pos (div_pos (mul_pos hA0 (hg t ht)) hd) hm).le
    have h3 := mul_le_mul_of_nonneg_right ((neg_le_abs r).trans hr1) h2
    rw [h1, Real.rpow_sub_one hd.ne']
    linear_combination h3
  refine ⟨_, fun t ht => mul_pos hA0 (hg t ht), hx,
    ⟨((tendsto_rpow_neg_nhdsGT_zero he).comp (between_goes_to_zero hab).1).const_mul_atTop hA0,
      ((tendsto_rpow_neg_nhdsGT_zero he).comp (between_goes_to_zero hab).2).const_mul_atTop hA0⟩,
    fun q hq hqm => ?_⟩
  have hp0 : 0 < q / ((m : ℝ) + 1) := div_pos hq hm
  have hp1 : 0 < 1 - q / ((m : ℝ) + 1) := sub_pos.mpr ((div_lt_one hm).mpr hqm)
  obtain ⟨p, hp⟩ : ∃ p, p = q / ((m : ℝ) + 1) := ⟨_, rfl⟩
  rw [← hp] at hp0 hp1 ⊢
  have hcont : ContinuousOn (fun t => (A * Between a b t ^ (-(1 : ℝ) / ((m : ℝ) + 1))) ^ q) (Ioo a b) :=
    fun t ht => by
      obtain ⟨r, hr, -⟩ := hx t ht
      exact (hr.continuousAt.rpow_const (Or.inr hq.le)).continuousWithinAt
  obtain ⟨S, hS⟩ := a_total_exists hab hcont
  refine ⟨S, hS, fun t' ht' t ht htt => ?_⟩
  let G : ℝ → ℝ := fun t => A ^ q / (1 - p) * ((t - a) ^ (1 - p) - (b - t) ^ (1 - p))
  have hG : TotalOf (fun t => A ^ q * ((t - a) ^ (-p) + (b - t) ^ (-p))) G (Ioo a b) := fun t ht => by
    refine (((((hasDerivAt_id t).sub_const a).rpow_const (p := 1 - p) (Or.inl (sub_pos.mpr ht.1).ne')).sub
      (((hasDerivAt_id t).const_sub b).rpow_const (p := 1 - p) (Or.inl (sub_pos.mpr ht.2).ne'))).const_mul
      (A ^ q / (1 - p))).congr_deriv ?_
    rw [show 1 - p - 1 = -p by ring]
    field_simp
    simp only [id]
    ring
  have hle : ∀ t ∈ Ioo a b, (A * Between a b t ^ (-(1 : ℝ) / ((m : ℝ) + 1))) ^ q ≤
      A ^ q * ((t - a) ^ (-p) + (b - t) ^ (-p)) := fun t ht => by
    have hd := (between_pos ht).1
    have h1 : 0 < t - a := sub_pos.mpr ht.1
    have h2 : 0 < b - t := sub_pos.mpr ht.2
    rw [Real.mul_rpow hA0.le (hg t ht).le, ← Real.rpow_mul hd.le,
      show -(1 : ℝ) / ((m : ℝ) + 1) * q = -p by rw [hp]; ring]
    refine mul_le_mul_of_nonneg_left ?_ (Real.rpow_nonneg hA0.le q)
    rw [Real.rpow_neg_eq_inv_rpow, Real.rpow_neg_eq_inv_rpow (t - a), Real.rpow_neg_eq_inv_rpow (b - t),
      between_inv ht]
    exact Real.rpow_add_le_add_rpow (inv_pos.mpr h1).le (inv_pos.mpr h2).le hp0.le (by linarith)
  have h1 := smaller_total hle hS hG t' ht' t ht htt
  have h2 : (t - a) ^ (1 - p) ≤ (b - a) ^ (1 - p) :=
    Real.rpow_le_rpow (sub_pos.mpr ht.1).le (sub_le_sub_right ht.2.le a) hp1.le
  have h3 : (b - t') ^ (1 - p) ≤ (b - a) ^ (1 - p) :=
    Real.rpow_le_rpow (sub_pos.mpr ht'.2).le (sub_le_sub_left ht'.1.le b) hp1.le
  have h4 := Real.rpow_nonneg (sub_pos.mpr ht'.1).le (1 - p)
  have h5 := Real.rpow_nonneg (sub_pos.mpr ht.2).le (1 - p)
  have h6 : 0 ≤ A ^ q / (1 - p) := div_nonneg (Real.rpow_nonneg hA0.le q) hp1.le
  rw [← hA]
  refine h1.trans ?_
  simp only [G]
  linear_combination mul_le_mul_of_nonneg_left (add_le_add (add_le_add h2 h3) (add_nonneg h4 h5)) h6

/-- The power that decides. On a stretch towards whose end `x` does not stay limited, the total of `x^(m+1)`
does not stay limited either. -/
theorem no_limited_total (m : ℕ) {k a T : ℝ} {x : ℝ → ℝ} (hk : 0 ≤ k) (haT : a < T)
    (hpos : ∀ t ∈ Ioo a T, 0 ≤ x t) (hx : RateAtMost m k x (Ioo a T)) (hnot : NotLimitedToward x a T) :
    ¬ ∃ (S : ℝ → ℝ) (B : ℝ), TotalOf (fun t => x t ^ (m + 1)) S (Ioo a T) ∧
      ∀ t' ∈ Ioo a T, ∀ t ∈ Ioo a T, t' ≤ t → S t - S t' ≤ B := by
  rintro ⟨S, B, hS, hB⟩
  obtain ⟨c, hc⟩ : (Ioo a T).Nonempty := nonempty_Ioo.mpr haT
  have hsub : ∀ u ∈ Ico 0 (T - c), c + u ∈ Ioo a T := fun u hu => ⟨by linarith [hc.1, hu.1], by linarith [hu.2]⟩
  obtain ⟨C, hC⟩ := (the_missing_fact m (x := fun u => x (c + u)) hk (sub_pos.mpr hc.2)
    (fun u hu => hpos _ (hsub u hu)) fun u hu => by
      obtain ⟨r, hr, hr2⟩ := hx _ (hsub u hu)
      exact ⟨r, hr.comp_const_add c u, hr2⟩).mpr
    ⟨fun u => S (c + u), B, fun u hu => (hS _ (hsub u hu)).comp_const_add c u, fun u hu => by
      have h := hB c hc _ (hsub u hu) (le_add_of_nonneg_right hu.1)
      simp only [add_zero]
      linarith⟩
  exact hnot c hc ⟨C, fun t ht => by
    simpa using hC (t - c) ⟨sub_nonneg.mpr ht.1, sub_lt_sub_right ht.2 c⟩⟩

/-! ## The main theorem -/

/-- **No smaller power.** For every whole number `m` and every `k` more than 0 there are times
`τ 0 < τ 1 < τ 2 < …`, all before the time 1, and one `x` that is more than 0 between each two of them, rises
no faster than `k x^(m+2)`, and grows without limit towards each `τ (i+1)` from both sides. For every power
`q` with `0 < q < m + 1` the total of `x^q` over all the stretches together is limited. On no stretch is the
total of `x^(m+1)` limited. -/
theorem no_smaller_power (m : ℕ) {k : ℝ} (hk : 0 < k) :
    ∃ (τ : ℕ → ℝ) (x : ℝ → ℝ),
      StrictMono τ ∧ (∀ i, τ i < 1) ∧
      (∀ i, ∀ t ∈ Ioo (τ i) (τ (i + 1)), 0 < x t) ∧
      (∀ i, RateAtMost m k x (Ioo (τ i) (τ (i + 1)))) ∧
      (∀ i, NotLimitedToward x (τ i) (τ (i + 1))) ∧
      (∀ i, Tendsto x (𝓝[<] (τ (i + 1))) atTop ∧ Tendsto x (𝓝[>] (τ (i + 1))) atTop) ∧
      (∀ q : ℝ, 0 < q → q < m + 1 → ∃ (S : ℕ → ℝ → ℝ) (U : ℕ → ℝ) (B : ℝ),
        (∀ i, TotalOf (fun t => x t ^ q) (S i) (Ioo (τ i) (τ (i + 1)))) ∧
        (∀ i, ∀ t' ∈ Ioo (τ i) (τ (i + 1)), ∀ t ∈ Ioo (τ i) (τ (i + 1)), t' ≤ t → S i t - S i t' ≤ U i) ∧
        ∀ n, ∑ i ∈ Finset.range n, U i ≤ B) ∧
      (∀ i, ¬ ∃ (S : ℝ → ℝ) (B : ℝ), TotalOf (fun t => x t ^ (m + 1)) S (Ioo (τ i) (τ (i + 1))) ∧
        ∀ t' ∈ Ioo (τ i) (τ (i + 1)), ∀ t ∈ Ioo (τ i) (τ (i + 1)), t' ≤ t → S t - S t' ≤ B) := by
  let τ : ℕ → ℝ := fun i => 1 - (1 / 2) ^ i
  have hlen : ∀ i, τ (i + 1) - τ i = (1 / 2) ^ (i + 1) := fun i => by
    simp only [τ]
    ring
  have hτ : StrictMono τ := strictMono_nat_of_lt_succ fun i => sub_pos.mp (hlen i ▸ by positivity)
  choose y hy0 hyr hylim hy using fun i : ℕ => one_stretch_every_power m hk (hτ i.lt_succ_self)
  let x : ℝ → ℝ := fun t => y (sInf {i | t < τ (i + 1)}) t
  have hxy : ∀ i, ∀ t ∈ Ioo (τ i) (τ (i + 1)), x t = y i t := fun i t ht => by
    have h1 : sInf {i | t < τ (i + 1)} = i := le_antisymm (Nat.sInf_le ht.2) (le_csInf ⟨i, ht.2⟩ fun j hj =>
      not_lt.mp fun hji => lt_asymm ht.1 (lt_of_lt_of_le hj (hτ.monotone hji)))
    simp only [x, h1]
  have hx0 : ∀ i, ∀ t ∈ Ioo (τ i) (τ (i + 1)), 0 < x t := fun i t ht => hxy i t ht ▸ hy0 i t ht
  have hxr : ∀ i, RateAtMost m k x (Ioo (τ i) (τ (i + 1))) := fun i t ht => by
    obtain ⟨r, hr, hr2⟩ := hyr i t ht
    refine ⟨r, hr.congr_of_eventuallyEq ?_, hxy i t ht ▸ hr2⟩
    filter_upwards [Ioo_mem_nhds ht.1 ht.2] with s hs using hxy i s hs
  have hleft : ∀ i, Tendsto x (𝓝[<] (τ (i + 1))) atTop := fun i => (hylim i).1.congr' <| by
    filter_upwards [Ioo_mem_nhdsLT (hτ i.lt_succ_self)] with t ht using (hxy i t ht).symm
  have hnot : ∀ i, NotLimitedToward x (τ i) (τ (i + 1)) := fun i c hc => by
    rintro ⟨C, hC⟩
    obtain ⟨t, h1, h2⟩ := (((hleft i).eventually_gt_atTop C).and (Ico_mem_nhdsLT hc.2)).exists
    exact not_lt.mpr (hC t h2) h1
  refine ⟨τ, x, hτ, fun i => sub_lt_self 1 (by positivity), hx0, hxr, hnot, fun i => ⟨hleft i, ?_⟩,
    fun q hq hqm => ?_, fun i => no_limited_total m hk.le (hτ i.lt_succ_self) (fun t ht => (hx0 i t ht).le)
      (hxr i) (hnot i)⟩
  · refine (hylim (i + 1)).2.congr' ?_
    filter_upwards [Ioo_mem_nhdsGT (hτ (i + 1).lt_succ_self)] with t ht using (hxy (i + 1) t ht).symm
  · choose S hS hSU using fun i => hy i q hq hqm
    have hp1 : 0 < 1 - q / ((m : ℝ) + 1) := sub_pos.mpr ((div_lt_one (by positivity)).mpr hqm)
    obtain ⟨D, hD⟩ : ∃ D, D = 2 * ((((m : ℝ) + 1) * k) ^ (-(1 : ℝ) / ((m : ℝ) + 1))) ^ q /
      (1 - q / ((m : ℝ) + 1)) := ⟨_, rfl⟩
    have hD0 : 0 ≤ D := hD ▸ div_nonneg (by positivity) hp1.le
    have hU : ∀ i, D * (τ (i + 1) - τ i) ^ (1 - q / ((m : ℝ) + 1)) =
        D * ((1 / 2 : ℝ) ^ (1 - q / ((m : ℝ) + 1))) ^ (i + 1) := fun i => by
      rw [hlen, Real.rpow_pow_comm (by positivity)]
    have hsum : Summable fun i => D * (τ (i + 1) - τ i) ^ (1 - q / ((m : ℝ) + 1)) := by
      simp only [hU]
      exact ((summable_nat_add_iff 1).mpr (summable_geometric_of_lt_one (by positivity)
        (Real.rpow_lt_one (by norm_num) (by norm_num) hp1))).mul_left _
    refine ⟨S, fun i => D * (τ (i + 1) - τ i) ^ (1 - q / ((m : ℝ) + 1)), _, fun i t ht => ?_,
      fun i => hD ▸ hSU i, fun n => hsum.sum_le_tsum _ fun i _ => ?_⟩
    · have h := hS i t ht
      simp only [← hxy i t ht] at h
      exact h
    · rw [hU]
      positivity

end NoSmallerPower
