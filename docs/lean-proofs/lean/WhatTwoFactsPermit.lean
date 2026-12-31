import ChainOfFrames

/-!
# What two facts permit

This file is about any `X` with those two facts, for every power `m+2` in place of the 3. `X` changes with the
time `t`, is never negative, and changes in time at most as fast as `k X^(m+2)`. A zero in the denominator is a
time towards which `X` does not stay limited. `S` is the total of `X` over time.

The main theorem, `what_two_facts_permit`, says:

1. `k` not negative: if the total of `X^(m+1)`, the power one below, is limited, there is no zero at all.
2. Before a zero at `T`, `(m+1) k X(t)^(m+1) (T - t)` is at least 1.
3. For the power 3, the least a zero uses of the total after a smooth stretch of length `g` is `√(2 g / k)`.
4. For every power from 3 up, and `k` more than 0: a smooth stretch of length `g` that ends in a zero uses at
   least `Least m k g` of the total. That amount shrinks with `g`.
5. So with a least length `L` for the smooth stretches, the number of zeros is limited: `n` zeros use at least
   `n` times `Least m k L`.
6. Without a least length it is not. For every power from 3 up and every `k` more than 0 there is an `X` with
   infinitely many zeros before one time, whose stretches together use a limited total.

Nothing in this file is taken from physics.
-/

open Set Filter Topology

namespace WhatTwoFactsPermit

open AtMostAtLeast ChainOfFrames

/-! ## The total, the least a zero uses, a smooth stretch that ends in a zero -/

/-- `S` is the total of `f` over time, on `s`: at every time of `s`, the rate of change of `S` is `f`. -/
def TotalOf (f S : ℝ → ℝ) (s : Set ℝ) : Prop := ∀ t ∈ s, HasDerivAt S (f t) t

/-- The least a zero uses of the total, after a smooth stretch of length `g`:
`((m+1) k)^(-1/(m+1)) · (m+1)/m · g^(m/(m+1))`. -/
noncomputable def Least (m : ℕ) (k g : ℝ) : ℝ :=
  (((m : ℝ) + 1) * k) ^ (-(1 : ℝ) / ((m : ℝ) + 1)) * (((m : ℝ) + 1) / (m : ℝ)) *
    g ^ ((m : ℝ) / ((m : ℝ) + 1))

/-- `x` does not stay limited towards the time `T`: from any time `c` between `a` and `T` on, `x` passes
every number before `T`. -/
def NotLimitedToward (x : ℝ → ℝ) (a T : ℝ) : Prop := ∀ c ∈ Ioo a T, ¬ ∃ C, ∀ t ∈ Ico c T, x t ≤ C

/-- A smooth stretch between the times `a` and `T` that ends in a zero at `T` and uses at most `U` of the
total: `x` is never negative there, changes at most as fast as `k x^(m+2)`, does not stay limited towards `T`,
`S` is the total of `x`, and `S` grows by at most `U` between any two times of the stretch. -/
def Stretch (m : ℕ) (k : ℝ) (x S : ℝ → ℝ) (a T U : ℝ) : Prop :=
  (∀ t ∈ Ioo a T, 0 ≤ x t) ∧ RateAtMost m k x (Ioo a T) ∧ NotLimitedToward x a T ∧
    TotalOf x S (Ioo a T) ∧ ∀ t' ∈ Ioo a T, ∀ t ∈ Ioo a T, t' ≤ t → S t - S t' ≤ U

/-! ## The powers used below -/

/-- The power `-1/(m+1)` and then the power `m+1` give one over the number. -/
theorem power_and_back (m : ℕ) {y : ℝ} (hy : 0 < y) : (y ^ (-(1 : ℝ) / ((m : ℝ) + 1))) ^ (m + 1) = y⁻¹ := by
  rw [← Real.rpow_natCast, ← Real.rpow_mul hy.le, ← Real.rpow_neg_one]
  congr 1
  push_cast
  field_simp

/-- Where `u` is more than 0 and changes at the rate `v`, `(m+1)/m · u^(m/(m+1))` changes at the rate
`v u^(-1/(m+1))`. -/
theorem rate_of_the_power (m : ℕ) (hm : 1 ≤ m) {u : ℝ → ℝ} {v t : ℝ} (hu : HasDerivAt u v t) (h0 : 0 < u t) :
    HasDerivAt (fun t => ((m : ℝ) + 1) / (m : ℝ) * u t ^ ((m : ℝ) / ((m : ℝ) + 1)))
      (v * u t ^ (-(1 : ℝ) / ((m : ℝ) + 1))) t := by
  have hm0 : (0 : ℝ) < m := Nat.cast_pos.mpr hm
  refine ((hu.rpow_const (Or.inl h0.ne')).const_mul _).congr_deriv ?_
  have h1 : (m : ℝ) / ((m : ℝ) + 1) - 1 = -(1 : ℝ) / ((m : ℝ) + 1) := by
    field_simp
    ring
  rw [h1]
  field_simp

/-- `Least m k g` is never less for a longer stretch. -/
theorem least_rises (m : ℕ) {k g g' : ℝ} (hk : 0 < k) (hg : 0 ≤ g) (h : g ≤ g') : Least m k g ≤ Least m k g' :=
  mul_le_mul_of_nonneg_left (Real.rpow_le_rpow hg h (by positivity)) (by positivity)

/-! ## No zero, and the least a zero uses -/

/-- 1. No zero when the total of the power one below is limited. `x` is never negative and changes at most
as fast as `k x^(m+2)`; `S` is the total of `x^(m+1)` and never rises more than `B` above its start. Then `x`
never passes `x(0) e^(k B)`. With `m = 0`: the rate is at most `k x²` and the total of `x` itself is limited. -/
theorem limited_by_the_total (m : ℕ) {k T B : ℝ} {x S : ℝ → ℝ} (hk : 0 ≤ k)
    (hpos : ∀ t ∈ Ico 0 T, 0 ≤ x t) (hx : RateAtMost m k x (Ico 0 T))
    (hS : TotalOf (fun t => x t ^ (m + 1)) S (Ico 0 T)) (hB : ∀ t ∈ Ico 0 T, S t ≤ S 0 + B) :
    ∀ t ∈ Ico 0 T, x t ≤ x 0 * Real.exp (k * B) := by
  intro t ht
  have hsub : ∀ τ ∈ Icc 0 t, τ ∈ Ico 0 T := fun τ hτ => ⟨hτ.1, lt_of_le_of_lt hτ.2 ht.2⟩
  have hxc : ContinuousOn x (Icc 0 t) := fun τ hτ => by
    obtain ⟨r, hr, -⟩ := hx τ (hsub τ hτ)
    exact hr.continuousAt.continuousWithinAt
  obtain ⟨K, hK⟩ := isCompact_Icc.exists_bound_of_continuousOn (f := fun τ => k * x τ ^ (m + 1)) (by fun_prop)
  have h1 := never_more_than_zero (K := K) (T := t) (φ := fun τ => k * x τ ^ (m + 1))
    (w := fun τ => x τ - x 0 * Real.exp (k * (S τ - S 0))) (by simp) (fun τ hτ => by
      obtain ⟨r, hr, hr2⟩ := hx τ (hsub τ hτ)
      refine ⟨_, hr.sub ((((hS τ (hsub τ hτ)).sub_const (S 0)).const_mul k).exp.const_mul (x 0)), ?_⟩
      linear_combination hr2) (fun τ hτ => le_trans (le_abs_self _) (hK τ hτ)) t (right_mem_Icc.mpr ht.1)
  refine le_trans (sub_nonpos.mp h1) (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr ?_) (hpos 0 ?_))
  · exact mul_le_mul_of_nonneg_left (by linarith [hB t ht]) hk
  · exact ⟨le_rfl, lt_of_le_of_lt ht.1 ht.2⟩

/-- 2. Before a zero, `x` is at least this large. `x` is never negative, changes at most as fast as
`k x^(m+2)` from the time `a` on, and does not stay limited before `T`. Then at every time `t` from `a` up to
`T`, `(m+1) k x(t)^(m+1) (T - t)` is at least 1. -/
theorem before_a_zero_at_least (m : ℕ) {k a T : ℝ} {x : ℝ → ℝ} (hpos : ∀ t ∈ Ico a T, 0 ≤ x t)
    (hx : RateAtMost m k x (Ico a T)) (hnot : ¬ ∃ C, ∀ t ∈ Ico a T, x t ≤ C) :
    ∀ t ∈ Ico a T, 1 ≤ (m + 1) * k * x t ^ (m + 1) * (T - t) := by
  intro t ht
  have hsub : ∀ u ∈ Ico 0 (T - a), a + u ∈ Ico a T := fun u hu =>
    ⟨le_add_of_nonneg_right hu.1, by linarith [hu.2]⟩
  have h1 := (not_limited_piles_up m (k := k) (T := T - a) (x := fun u => x (a + u))
    (sub_pos.mpr (lt_of_le_of_lt ht.1 ht.2)) (fun u hu => hpos _ (hsub u hu))
    (fun u hu => by
      obtain ⟨r, hr, hr2⟩ := hx _ (hsub u hu)
      exact ⟨r, hr.comp_const_add a u, hr2⟩)
    (fun ⟨C, hC⟩ => hnot ⟨C, fun τ hτ => by
      have h2 := hC (τ - a) ⟨sub_nonneg.mpr hτ.1, sub_lt_sub_right hτ.2 a⟩
      simp only [add_sub_cancel] at h2
      exact le_trans (le_abs_self _) h2⟩)).1 (t - a) ⟨sub_nonneg.mpr ht.1, sub_lt_sub_right ht.2 a⟩
  rwa [add_sub_cancel, sub_sub_sub_cancel_right] at h1

/-- 3. For the power 3 (`m = 1`), the least a zero uses after a smooth stretch of length `g` is
`√(2 g / k)`. -/
theorem least_for_the_power_three {k g : ℝ} (hk : 0 < k) (hg : 0 ≤ g) :
    Least 1 k g = Real.sqrt (2 * g / k) := by
  have h2 : (0 : ℝ) ≤ 2 * k := by positivity
  have h1 : 2 * g / k = (2 * k)⁻¹ * 2 ^ 2 * g := by
    field_simp
  rw [h1, Real.sqrt_mul' _ hg, Real.sqrt_mul (by positivity), Real.sqrt_sq two_pos.le, Real.sqrt_inv,
    Real.sqrt_eq_rpow, Real.sqrt_eq_rpow, ← Real.rpow_neg h2, Least]
  norm_num

/-- 4. The least a zero uses. With the power `m+2` at least 3 and `k` more than 0: a smooth stretch between
`a` and `T` that ends in a zero at `T` uses at least `Least m k (T - a)` of the total. -/
theorem the_least_a_zero_uses (m : ℕ) (hm : 1 ≤ m) {k a T U : ℝ} {x S : ℝ → ℝ} (hk : 0 < k) (haT : a < T)
    (h : Stretch m k x S a T U) : Least m k (T - a) ≤ U := by
  obtain ⟨hpos, hx, hnot, hS, hU⟩ := h
  have hq : 0 < (m : ℝ) / ((m : ℝ) + 1) := div_pos (Nat.cast_pos.mpr hm) (by positivity)
  have hM : 0 < ((m : ℝ) + 1) * k := by positivity
  let F : ℝ → ℝ := fun t => S t + (((m : ℝ) + 1) * k) ^ (-(1 : ℝ) / ((m : ℝ) + 1)) *
    (((m : ℝ) + 1) / (m : ℝ) * (T - t) ^ ((m : ℝ) / ((m : ℝ) + 1)))
  have hF : ∀ t ∈ Ioo a T, ∃ r, HasDerivAt F r t ∧ 0 ≤ r := fun t ht => by
    have hTt : 0 < T - t := sub_pos.mpr ht.2
    refine ⟨_, (hS t ht).add ((rate_of_the_power m hm ((hasDerivAt_id t).const_sub T) hTt).const_mul _), ?_⟩
    have h1 := before_a_zero_at_least m (fun τ hτ => hpos τ ⟨lt_of_lt_of_le ht.1 hτ.1, hτ.2⟩)
      (fun τ hτ => hx τ ⟨lt_of_lt_of_le ht.1 hτ.1, hτ.2⟩) (hnot t ht) t (left_mem_Ico.mpr ht.2)
    have h2 : (((m : ℝ) + 1) * k * (T - t)) ^ (-(1 : ℝ) / ((m : ℝ) + 1)) ≤ x t := by
      refine le_of_pow_le_pow_left₀ (n := m + 1) m.succ_ne_zero (hpos t ht) ?_
      rw [power_and_back m (mul_pos hM hTt), inv_le_iff_one_le_mul₀ (mul_pos hM hTt)]
      exact h1.trans_eq (by ring)
    rw [Real.mul_rpow hM.le hTt.le] at h2
    simp only [id]
    linarith
  have hmono : MonotoneOn F (Ioo a T) := by
    refine monotoneOn_of_deriv_nonneg (convex_Ioo a T) (fun t ht => ?_) (fun t ht => ?_) (fun t ht => ?_)
    · obtain ⟨r, hr, -⟩ := hF t ht
      exact hr.continuousAt.continuousWithinAt
    · obtain ⟨r, hr, -⟩ := hF t (interior_subset ht)
      exact hr.differentiableAt.differentiableWithinAt
    · obtain ⟨r, hr, hr2⟩ := hF t (interior_subset ht)
      exact hr.deriv ▸ hr2
  have hlim : Tendsto (fun ε => (((m : ℝ) + 1) * k) ^ (-(1 : ℝ) / ((m : ℝ) + 1)) * (((m : ℝ) + 1) / (m : ℝ)) *
      ((T - (a + ε)) ^ ((m : ℝ) / ((m : ℝ) + 1)) - (T - (T - ε)) ^ ((m : ℝ) / ((m : ℝ) + 1))))
      (𝓝[>] 0) (𝓝 (Least m k (T - a))) := by
    have h1 : Continuous fun ε => (((m : ℝ) + 1) * k) ^ (-(1 : ℝ) / ((m : ℝ) + 1)) * (((m : ℝ) + 1) / (m : ℝ)) *
        ((T - (a + ε)) ^ ((m : ℝ) / ((m : ℝ) + 1)) - (T - (T - ε)) ^ ((m : ℝ) / ((m : ℝ) + 1))) :=
      continuous_const.mul (((by fun_prop : Continuous fun ε : ℝ => T - (a + ε)).rpow_const fun _ => Or.inr hq.le).sub
        ((by fun_prop : Continuous fun ε : ℝ => T - (T - ε)).rpow_const fun _ => Or.inr hq.le))
    have h2 := h1.tendsto 0
    simp only [add_zero, sub_zero, sub_self, Real.zero_rpow hq.ne'] at h2
    exact h2.mono_left nhdsWithin_le_nhds
  refine le_of_tendsto hlim ?_
  filter_upwards [Ioo_mem_nhdsGT (half_pos (sub_pos.mpr haT))] with ε hε
  have h1 : a + ε ∈ Ioo a T := ⟨lt_add_of_pos_right a hε.1, by linarith [hε.1, hε.2]⟩
  have h2 : T - ε ∈ Ioo a T := ⟨by linarith [hε.1, hε.2], sub_lt_self T hε.1⟩
  have h3 : a + ε ≤ T - ε := by linarith [hε.2]
  have h4 : F (a + ε) ≤ F (T - ε) := hmono h1 h2 h3
  simp only [F] at h4
  linarith [hU _ h1 _ h2 h3]

/-- 5. With a least length for the smooth stretches, the number of zeros is limited. `n` smooth stretches,
each at least `L` long and each ending in a zero, that together use at most `B` of the total: then `n` times
the least one zero uses after a stretch of length `L` is at most `B`. -/
theorem at_most_this_many_zeros (m : ℕ) (hm : 1 ≤ m) {k L B : ℝ} (hk : 0 < k) (hL : 0 < L) (n : ℕ)
    {a T U : ℕ → ℝ} {x : ℝ → ℝ} {S : ℕ → ℝ → ℝ} (hlen : ∀ i < n, a i + L ≤ T i)
    (h : ∀ i < n, Stretch m k x (S i) (a i) (T i) (U i)) (hB : ∑ i ∈ Finset.range n, U i ≤ B) :
    (n : ℝ) * Least m k L ≤ B := by
  have h1 : ∑ _i ∈ Finset.range n, Least m k L ≤ ∑ i ∈ Finset.range n, U i := Finset.sum_le_sum fun i hi => by
    have hi := Finset.mem_range.mp hi
    exact le_trans (least_rises m hk hL.le (by linarith [hlen i hi]))
      (the_least_a_zero_uses m hm hk (by linarith [hlen i hi]) (h i hi))
  rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul] at h1
  exact le_trans h1 hB

/-! ## The example with infinitely many zeros -/

/-- One stretch of the example. Between any two times `a < b` there is an `x`, more than 0, that grows without
limit towards both ends, and the stretch ends in a zero at `b` and uses at most twice the least. -/
theorem one_stretch (m : ℕ) (hm : 1 ≤ m) {k a b : ℝ} (hk : 0 < k) (hab : a < b) :
    ∃ x S : ℝ → ℝ, (∀ t ∈ Ioo a b, 0 < x t) ∧ (Tendsto x (𝓝[<] b) atTop ∧ Tendsto x (𝓝[>] a) atTop) ∧
      Stretch m k x S a b (2 * Least m k (b - a)) := by
  have hM : 0 < ((m : ℝ) + 1) * k := by positivity
  obtain ⟨A, hA⟩ : ∃ A, A = (((m : ℝ) + 1) * k) ^ (-(1 : ℝ) / ((m : ℝ) + 1)) := ⟨_, rfl⟩
  have hA0 : 0 < A := hA ▸ Real.rpow_pos_of_pos hM _
  have hA1 : A ^ (m + 1) = (((m : ℝ) + 1) * k)⁻¹ := hA ▸ power_and_back m hM
  let x : ℝ → ℝ := fun t => A * ((t - a) ^ (-(1 : ℝ) / ((m : ℝ) + 1)) + (b - t) ^ (-(1 : ℝ) / ((m : ℝ) + 1)))
  let S : ℝ → ℝ := fun t => A * (((m : ℝ) + 1) / (m : ℝ) * (t - a) ^ ((m : ℝ) / ((m : ℝ) + 1)) -
    ((m : ℝ) + 1) / (m : ℝ) * (b - t) ^ ((m : ℝ) / ((m : ℝ) + 1)))
  have ha : ∀ t ∈ Ioo a b, 0 < t - a := fun t ht => sub_pos.mpr ht.1
  have hb : ∀ t ∈ Ioo a b, 0 < b - t := fun t ht => sub_pos.mpr ht.2
  have hda : ∀ t, HasDerivAt (fun t => t - a) 1 t := fun t => (hasDerivAt_id t).sub_const a
  have hdb : ∀ t, HasDerivAt (fun t => b - t) (-1) t := fun t => (hasDerivAt_id t).const_sub b
  have hpa : ∀ t ∈ Ioo a b, 0 < (t - a) ^ (-(1 : ℝ) / ((m : ℝ) + 1)) := fun t ht => Real.rpow_pos_of_pos (ha t ht) _
  have hpb : ∀ t ∈ Ioo a b, 0 < (b - t) ^ (-(1 : ℝ) / ((m : ℝ) + 1)) := fun t ht => Real.rpow_pos_of_pos (hb t ht) _
  have hx0 : ∀ t ∈ Ioo a b, 0 < x t := fun t ht => mul_pos hA0 (add_pos (hpa t ht) (hpb t ht))
  have hgrow : ∀ (D : ℝ → ℝ) (c : ℝ), ContinuousAt D c → D c = 0 →
      (∀ t ∈ Ioo a b, 0 < D t ∧ A * D t ^ (-(1 : ℝ) / ((m : ℝ) + 1)) ≤ x t) →
      Tendsto x (𝓝[Ioo a b] c) atTop := fun D c hD hc h => by
    have h1 : AtLeast (m + 1) (fun _ => (((m : ℝ) + 1) * k)⁻¹) D x (Ioo a b) := fun t ht => by
      obtain ⟨h2, h3⟩ := h t ht
      calc (((m : ℝ) + 1) * k)⁻¹ = (A * D t ^ (-(1 : ℝ) / ((m : ℝ) + 1))) ^ (m + 1) * D t := by
            rw [mul_pow, hA1, power_and_back m h2, mul_assoc, inv_mul_cancel₀ h2.ne', mul_one]
        _ ≤ |x t| ^ (m + 1) * D t := mul_le_mul_of_nonneg_right (pow_le_pow_left₀
            (mul_nonneg hA0.le (Real.rpow_nonneg h2.le _)) (le_trans h3 (le_abs_self _)) _) h2.le
    refine (grows_without_limit_at_least h1 ?_ tendsto_const_nhds (inv_pos.mpr hM)).congr' ?_
    · exact hc ▸ hD.tendsto.mono_left nhdsWithin_le_nhds
    · filter_upwards [eventually_mem_nhdsWithin] with t ht using abs_of_pos (hx0 t ht)
  have hgb : Tendsto x (𝓝[<] b) atTop := by
    rw [← nhdsWithin_Ioo_eq_nhdsLT hab]
    exact hgrow (fun t => b - t) b (hdb b).continuousAt (sub_self b) fun t ht =>
      ⟨hb t ht, mul_le_mul_of_nonneg_left (le_add_of_nonneg_left (hpa t ht).le) hA0.le⟩
  have hga : Tendsto x (𝓝[>] a) atTop := by
    rw [← nhdsWithin_Ioo_eq_nhdsGT hab]
    exact hgrow (fun t => t - a) a (hda a).continuousAt (sub_self a) fun t ht =>
      ⟨ha t ht, mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (hpb t ht).le) hA0.le⟩
  refine ⟨x, S, hx0, ⟨hgb, hga⟩, fun t ht => (hx0 t ht).le, fun t ht => ?_, fun c hc => ?_, fun t ht => ?_,
    fun t' ht' t ht _ => ?_⟩
  · refine ⟨_, (((hda t).rpow_const (Or.inl (ha t ht).ne')).add
      ((hdb t).rpow_const (Or.inl (hb t ht).ne'))).const_mul A, ?_⟩
    have h1 : k * (A * (b - t) ^ (-(1 : ℝ) / ((m : ℝ) + 1))) ^ (m + 2) ≤ k * x t ^ (m + 2) :=
      mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (mul_pos hA0 (hpb t ht)).le
        (mul_le_mul_of_nonneg_left (le_add_of_nonneg_left (hpa t ht).le) hA0.le) _) hk.le
    refine le_trans ?_ h1
    rw [Real.rpow_sub_one (ha t ht).ne', Real.rpow_sub_one (hb t ht).ne', pow_succ, mul_pow, hA1,
      power_and_back m (hb t ht)]
    have h2 : 0 ≤ A * ((t - a) ^ (-(1 : ℝ) / ((m : ℝ) + 1)) / (t - a) / ((m : ℝ) + 1)) :=
      mul_nonneg hA0.le (div_nonneg (div_nonneg (hpa t ht).le (ha t ht).le) (by positivity))
    have h3 : k * ((((m : ℝ) + 1) * k)⁻¹ * (b - t)⁻¹ * (A * (b - t) ^ (-(1 : ℝ) / ((m : ℝ) + 1)))) =
        A * ((b - t) ^ (-(1 : ℝ) / ((m : ℝ) + 1)) / (b - t) / ((m : ℝ) + 1)) := by
      field_simp
    rw [h3]
    linear_combination h2
  · rintro ⟨C, hC⟩
    obtain ⟨t, h1, h2⟩ := ((hgb.eventually_gt_atTop C).and (Ico_mem_nhdsLT hc.2)).exists
    exact not_lt.mpr (hC t h2) h1
  · refine (((rate_of_the_power m hm (hda t) (ha t ht)).sub (rate_of_the_power m hm (hdb t) (hb t ht))).const_mul
      A).congr_deriv ?_
    simp only [x]
    ring
  · have hq : 0 ≤ (m : ℝ) / ((m : ℝ) + 1) := by positivity
    have h1 : (t - a) ^ ((m : ℝ) / ((m : ℝ) + 1)) ≤ (b - a) ^ ((m : ℝ) / ((m : ℝ) + 1)) :=
      Real.rpow_le_rpow (ha t ht).le (sub_le_sub_right ht.2.le a) hq
    have h2 : (b - t') ^ ((m : ℝ) / ((m : ℝ) + 1)) ≤ (b - a) ^ ((m : ℝ) / ((m : ℝ) + 1)) :=
      Real.rpow_le_rpow (hb t' ht').le (sub_le_sub_left ht'.1.le b) hq
    have h3 := Real.rpow_nonneg (ha t' ht').le ((m : ℝ) / ((m : ℝ) + 1))
    have h4 := Real.rpow_nonneg (hb t ht).le ((m : ℝ) / ((m : ℝ) + 1))
    have h5 : 0 ≤ A * (((m : ℝ) + 1) / (m : ℝ)) := by positivity
    simp only [S, Least, ← hA]
    linear_combination mul_le_mul_of_nonneg_left (add_le_add (add_le_add h1 h2) (add_nonneg h3 h4)) h5

/-- A smooth stretch stays one when `x` is replaced by a function equal to it on the stretch. -/
theorem same_on_the_stretch (m : ℕ) {k a T U : ℝ} {x y S : ℝ → ℝ} (hxy : ∀ t ∈ Ioo a T, x t = y t)
    (h : Stretch m k y S a T U) : Stretch m k x S a T U := by
  obtain ⟨hpos, hy, hnot, hS, hU⟩ := h
  refine ⟨fun t ht => hxy t ht ▸ hpos t ht, fun t ht => ?_, fun c hc ⟨C, hC⟩ => hnot c hc ⟨C, fun t ht => ?_⟩,
    fun t ht => hxy t ht ▸ hS t ht, hU⟩
  · obtain ⟨r, hr, hr2⟩ := hy t ht
    refine ⟨r, hr.congr_of_eventuallyEq ?_, hxy t ht ▸ hr2⟩
    filter_upwards [Ioo_mem_nhds ht.1 ht.2] with τ hτ using hxy τ hτ
  · exact hxy t ⟨lt_of_lt_of_le hc.1 ht.1, ht.2⟩ ▸ hC t ht

/-- 6. The two facts permit infinitely many zeros. For every power `m+2` at least 3 and every `k` more than 0
there are: times `τ 0 < τ 1 < τ 2 < …`, all before one time `Tend`; one `x`, more than 0 between each two of
them, that grows without limit towards each `τ (i+1)` from both sides; every stretch between two of them is a
smooth stretch that ends in a zero; and all the stretches together use at most `B` of the total. -/
theorem infinitely_many_are_permitted (m : ℕ) (hm : 1 ≤ m) {k : ℝ} (hk : 0 < k) :
    ∃ (τ : ℕ → ℝ) (x : ℝ → ℝ) (S : ℕ → ℝ → ℝ) (U : ℕ → ℝ) (B Tend : ℝ),
      StrictMono τ ∧ (∀ i, τ i < Tend) ∧
      (∀ i, ∀ t ∈ Ioo (τ i) (τ (i + 1)), 0 < x t) ∧
      (∀ i, Tendsto x (𝓝[<] (τ (i + 1))) atTop ∧ Tendsto x (𝓝[>] (τ (i + 1))) atTop) ∧
      (∀ i, Stretch m k x (S i) (τ i) (τ (i + 1)) (U i)) ∧
      (∀ n, ∑ i ∈ Finset.range n, U i ≤ B) := by
  let τ : ℕ → ℝ := fun i => 1 - (1 / 2) ^ i
  have hlen : ∀ i, τ (i + 1) - τ i = (1 / 2) ^ (i + 1) := fun i => by
    simp only [τ]
    ring
  have hτ : StrictMono τ := strictMono_nat_of_lt_succ fun i => sub_pos.mp (hlen i ▸ by positivity)
  choose y S hy0 hylim hy using fun i : ℕ => one_stretch m hm hk (hτ i.lt_succ_self)
  let x : ℝ → ℝ := fun t => y (sInf {i | t < τ (i + 1)}) t
  have hxy : ∀ i, ∀ t ∈ Ioo (τ i) (τ (i + 1)), x t = y i t := fun i t ht => by
    have h1 : sInf {i | t < τ (i + 1)} = i := le_antisymm (Nat.sInf_le ht.2) (le_csInf ⟨i, ht.2⟩ fun j hj =>
      not_lt.mp fun hji => lt_asymm ht.1 (lt_of_lt_of_le hj (hτ.monotone hji)))
    simp only [x, h1]
  have hU : ∀ i, 2 * Least m k (τ (i + 1) - τ i) =
      2 * Least m k 1 * ((1 / 2 : ℝ) ^ ((m : ℝ) / ((m : ℝ) + 1))) ^ (i + 1) := fun i => by
    rw [hlen, Real.rpow_pow_comm (by positivity), Least, Least, Real.one_rpow]
    ring
  have hL : 0 ≤ Least m k 1 := by
    unfold Least
    positivity
  have hsum : Summable fun i => 2 * Least m k (τ (i + 1) - τ i) := by
    simp only [hU]
    exact ((summable_nat_add_iff 1).mpr (summable_geometric_of_lt_one (by positivity)
      (Real.rpow_lt_one (by norm_num) (by norm_num)
        (div_pos (Nat.cast_pos.mpr hm) (by positivity))))).mul_left _
  refine ⟨τ, x, S, fun i => 2 * Least m k (τ (i + 1) - τ i), ∑' i, 2 * Least m k (τ (i + 1) - τ i), 1, hτ,
    fun i => sub_lt_self 1 (by positivity), fun i t ht => hxy i t ht ▸ hy0 i t ht, fun i => ⟨?_, ?_⟩,
    fun i => same_on_the_stretch m (hxy i) (hy i), fun n => hsum.sum_le_tsum _ fun i _ => ?_⟩
  · refine (hylim i).1.congr' ?_
    filter_upwards [Ioo_mem_nhdsLT (hτ i.lt_succ_self)] with t ht using (hxy i t ht).symm
  · refine (hylim (i + 1)).2.congr' ?_
    filter_upwards [Ioo_mem_nhdsGT (hτ (i + 1).lt_succ_self)] with t ht using (hxy (i + 1) t ht).symm
  · rw [hU]
    positivity

/-! ## The main theorem -/

/-- **What two facts permit.** The six statements, in order. -/
theorem what_two_facts_permit :
    (∀ (m : ℕ) (k T B : ℝ) (x S : ℝ → ℝ), 0 ≤ k → (∀ t ∈ Ico 0 T, 0 ≤ x t) → RateAtMost m k x (Ico 0 T) →
      TotalOf (fun t => x t ^ (m + 1)) S (Ico 0 T) → (∀ t ∈ Ico 0 T, S t ≤ S 0 + B) →
      ∀ t ∈ Ico 0 T, x t ≤ x 0 * Real.exp (k * B)) ∧
    (∀ (m : ℕ) (k a T : ℝ) (x : ℝ → ℝ), (∀ t ∈ Ico a T, 0 ≤ x t) → RateAtMost m k x (Ico a T) →
      (¬ ∃ C, ∀ t ∈ Ico a T, x t ≤ C) →
      ∀ t ∈ Ico a T, 1 ≤ (m + 1) * k * x t ^ (m + 1) * (T - t)) ∧
    (∀ k g : ℝ, 0 < k → 0 ≤ g → Least 1 k g = Real.sqrt (2 * g / k)) ∧
    (∀ m : ℕ, 1 ≤ m → ∀ (k a T U : ℝ) (x S : ℝ → ℝ), 0 < k → a < T → Stretch m k x S a T U →
      Least m k (T - a) ≤ U) ∧
    (∀ m : ℕ, 1 ≤ m → ∀ k L B : ℝ, 0 < k → 0 < L → ∀ (n : ℕ) (a T U : ℕ → ℝ) (x : ℝ → ℝ) (S : ℕ → ℝ → ℝ),
      (∀ i < n, a i + L ≤ T i) → (∀ i < n, Stretch m k x (S i) (a i) (T i) (U i)) →
      ∑ i ∈ Finset.range n, U i ≤ B → (n : ℝ) * Least m k L ≤ B) ∧
    (∀ m : ℕ, 1 ≤ m → ∀ k : ℝ, 0 < k →
      ∃ (τ : ℕ → ℝ) (x : ℝ → ℝ) (S : ℕ → ℝ → ℝ) (U : ℕ → ℝ) (B Tend : ℝ),
        StrictMono τ ∧ (∀ i, τ i < Tend) ∧
        (∀ i, ∀ t ∈ Ioo (τ i) (τ (i + 1)), 0 < x t) ∧
        (∀ i, Tendsto x (𝓝[<] (τ (i + 1))) atTop ∧ Tendsto x (𝓝[>] (τ (i + 1))) atTop) ∧
        (∀ i, Stretch m k x (S i) (τ i) (τ (i + 1)) (U i)) ∧
        (∀ n, ∑ i ∈ Finset.range n, U i ≤ B)) :=
  ⟨@limited_by_the_total, @before_a_zero_at_least, @least_for_the_power_three, @the_least_a_zero_uses,
    @at_most_this_many_zeros, @infinitely_many_are_permitted⟩

end WhatTwoFactsPermit
