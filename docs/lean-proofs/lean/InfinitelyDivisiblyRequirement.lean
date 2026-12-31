import Mathlib

/-!
# The requirement on a relationship that can go on forever

A relationship gives `X` from `Y`:  `X = F(Y)`.
`Y` is any real number. `X` may have any number of parts: it lies in any real normed space `E`,
and the plain case, where `X` is one number, is `E = ℝ`.
`N` is any real number except 0. The change of variables is `x = N X`, `y = N Y`.

The main theorem is `infinitely_divisible_requirement`, at the end of the file. It says:

1. `F` is the same relationship at every `N` exactly when `X = U Y`, with one and only one `U`.
2. Then nothing is left over, the dividing goes on forever, and when `N` goes to infinity
   `X` grows without limit while `X / Y` stays the same.
3. If something is left over, `B ≠ 0`, then `F` is not the same at every `N`, the dividing does not
   go on forever, and it ends at `B`.

4. Dividing forever is not enough. In `X = Y^n U` (`U ≠ 0`) the dividing goes on forever for every
   power `n` except 0, and the relationship is the same at every `N` only for `n = 1`.
   So to be the same at every `N` is a requirement of its own.

Nothing in this file is taken from physics.
-/

open Filter Topology

namespace InfinitelyDivisiblyRequirement

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-! ## The definitions -/

/-- Requirements 1 and 2. Change `Y` to `N Y` and `X` becomes `N X`: the same relationship again,
for every `N` except 0. -/
def SameAtEveryN (F : ℝ → E) : Prop :=
  ∀ N : ℝ, N ≠ 0 → ∀ Y : ℝ, F (N * Y) = N • F Y

/-- `B` is what is left of `X` when `Y` is divided away: `F(Y)` goes to `B` as `Y` goes to 0.
Requirement 3, nothing is left over, is `LeftOver F 0`. -/
def LeftOver (F : ℝ → E) (B : E) : Prop :=
  Tendsto F (𝓝[≠] 0) (𝓝 B)

/-- The dividing goes on forever. Start from any `X` that is not 0 and divide `Y` again and again
by any number `d` larger than 1 in size: `X` is never 0, and it gets as small as you like. -/
def DividesForever (F : ℝ → E) : Prop :=
  ∀ Y : ℝ, F Y ≠ 0 → ∀ d : ℝ, 1 < |d| →
    (∀ k : ℕ, F (Y / d ^ k) ≠ 0) ∧ Tendsto (fun k : ℕ => F (Y / d ^ k)) atTop (𝓝 0)

/-- What happens at infinity. `X / Y` is the same at every `N`, and as `N` goes to plus or minus
infinity an `X` that is not 0 grows without limit. -/
def SameRatioToInfinity (F : ℝ → E) : Prop :=
  ∀ Y : ℝ, Y ≠ 0 →
    (∀ N : ℝ, N ≠ 0 → (N * Y)⁻¹ • F (N * Y) = Y⁻¹ • F Y) ∧
    (F Y ≠ 0 → Tendsto (fun N : ℝ => ‖F (N * Y)‖) (atBot ⊔ atTop) atTop)

/-- The dividing ends at `B`. Divide any `Y` again and again and `X` goes to `B`. Below the size of
`B` no size `b` is reached once `Y` is small enough. -/
def EndsAt (F : ℝ → E) (B : E) : Prop :=
  (∀ Y : ℝ, Y ≠ 0 → ∀ d : ℝ, 1 < |d| → Tendsto (fun k : ℕ => F (Y / d ^ k)) atTop (𝓝 B)) ∧
  ∀ b : ℝ, b < ‖B‖ → ∀ᶠ Y in 𝓝[≠] (0 : ℝ), b < ‖F Y‖

/-! ## The steps -/

/-- The only relationship that is the same at every `N` is `X = U Y`. Put `Y = 1`: `F(N) = N F(1)`. -/
theorem same_iff_ratio (F : ℝ → E) :
    SameAtEveryN F ↔ ∃! U : E, ∀ Y : ℝ, F Y = Y • U := by
  constructor
  · intro h
    have h0 : F 0 = 0 := by
      have h2 : F 0 = (2 : ℝ) • F 0 := by simpa using h 2 two_ne_zero 0
      rw [two_smul] at h2
      simpa using h2.symm
    refine ⟨F 1, fun Y => ?_, fun U hU => ?_⟩
    · by_cases hY : Y = 0
      · simp [hY, h0]
      · simpa using h Y hY 1
    · simpa using (hU 1).symm
  · rintro ⟨U, hU, -⟩ N - Y
    rw [hU, hU, mul_smul]

/-- Dividing `Y` again and again brings it to 0 without ever reaching 0. -/
theorem divided_tendsto {Y d : ℝ} (hY : Y ≠ 0) (hd : 1 < |d|) :
    Tendsto (fun k : ℕ => Y / d ^ k) atTop (𝓝[≠] 0) := by
  have hd0 : d ≠ 0 := by rintro rfl; norm_num at hd
  refine tendsto_nhdsWithin_iff.mpr
    ⟨?_, Eventually.of_forall fun k => div_ne_zero hY (pow_ne_zero k hd0)⟩
  have hlt : |d⁻¹| < 1 := by rw [abs_inv]; exact inv_lt_one_of_one_lt₀ hd
  simpa [div_eq_mul_inv] using (tendsto_pow_atTop_nhds_zero_of_abs_lt_one hlt).const_mul Y

/-- Requirement 3 comes for free: `U Y` goes to 0 when `Y` does. -/
theorem nothing_left_over {F : ℝ → E} (h : SameAtEveryN F) : LeftOver F 0 := by
  obtain ⟨U, hU, -⟩ := (same_iff_ratio F).mp h
  have hc : Tendsto (fun Y : ℝ => Y • U) (𝓝 0) (𝓝 ((0 : ℝ) • U)) :=
    (continuous_id.smul continuous_const).tendsto 0
  rw [zero_smul] at hc
  exact (hc.congr fun Y => (hU Y).symm).mono_left nhdsWithin_le_nhds

theorem divides_forever {F : ℝ → E} (h : SameAtEveryN F) : DividesForever F := by
  intro Y hF d hd
  obtain ⟨U, hU, -⟩ := (same_iff_ratio F).mp h
  have hd0 : d ≠ 0 := by rintro rfl; norm_num at hd
  have hY : Y ≠ 0 := by rintro rfl; exact hF (by simp [hU])
  have hU0 : U ≠ 0 := by rintro rfl; exact hF (by simp [hU])
  refine ⟨fun k => ?_, (nothing_left_over h).comp (divided_tendsto hY hd)⟩
  rw [hU]
  exact smul_ne_zero (div_ne_zero hY (pow_ne_zero k hd0)) hU0

theorem same_ratio_to_infinity {F : ℝ → E} (h : SameAtEveryN F) : SameRatioToInfinity F := by
  intro Y hY
  obtain ⟨U, hU, -⟩ := (same_iff_ratio F).mp h
  refine ⟨fun N hN => ?_, fun hF => ?_⟩
  · rw [hU, hU, inv_smul_smul₀ (mul_ne_zero hN hY), inv_smul_smul₀ hY]
  · have hn : ∀ N : ℝ, ‖F (N * Y)‖ = |N| * ‖F Y‖ := fun N => by
      rw [hU, hU, mul_smul, norm_smul, Real.norm_eq_abs]
    simp_rw [hn]
    exact (tendsto_abs_atBot_atTop.sup tendsto_abs_atTop_atTop).atTop_mul_const (norm_pos_iff.mpr hF)

omit [NormedSpace ℝ E] in
theorem ends_at {F : ℝ → E} {B : E} (h : LeftOver F B) : EndsAt F B :=
  ⟨fun _ hY _ hd => h.comp (divided_tendsto hY hd), fun _ hb => h.norm.eventually_const_lt hb⟩

omit [NormedSpace ℝ E] in
/-- If something is left over, the dividing does not go on forever. -/
theorem not_forever {F : ℝ → E} {B : E} (hB : B ≠ 0) (h : LeftOver F B) : ¬ DividesForever F := by
  intro hd
  obtain ⟨Y, hF, hY⟩ := ((h.eventually_ne hB).and self_mem_nhdsWithin).exists
  have h2 : (1 : ℝ) < |2| := by norm_num
  exact hB (tendsto_nhds_unique ((ends_at h).1 Y hY 2 h2) (hd Y hF 2 h2).2)

/-- `X = Y^n U` divides forever for every power `n` except 0. At `n = 0` all of `U` is left over. -/
theorem power_divides_forever {U : E} (hU : U ≠ 0) (n : ℕ) :
    DividesForever (fun Y : ℝ => Y ^ n • U) ↔ n ≠ 0 := by
  constructor
  · rintro hd rfl
    exact not_forever hU (by simp [LeftOver]) hd
  · intro hn Y hF d hd
    have hY : Y ≠ 0 := by rintro rfl; exact hF (by simp [hn])
    have hd0 : d ≠ 0 := by rintro rfl; norm_num at hd
    refine ⟨fun k => smul_ne_zero (pow_ne_zero n (div_ne_zero hY (pow_ne_zero k hd0))) hU, ?_⟩
    have h := (((divided_tendsto hY hd).mono_right nhdsWithin_le_nhds).pow n).smul_const U
    simpa [hn] using h

/-- `X = Y^n U` is the same at every `N` only for `n = 1`. For any other power `N` does not cancel. -/
theorem power_same_iff {U : E} (hU : U ≠ 0) (n : ℕ) :
    SameAtEveryN (fun Y : ℝ => Y ^ n • U) ↔ n = 1 := by
  constructor
  · intro h
    have h2 : (2 : ℝ) ^ n • U = (2 : ℝ) ^ 1 • U := by simpa using h 2 two_ne_zero 1
    exact pow_right_injective₀ two_pos (by norm_num) (smul_left_injective ℝ hU h2)
  · rintro rfl N - Y
    simp [mul_smul]

/-! ## The main theorem -/

/-- **The requirement on a relationship that can go on forever.** -/
theorem infinitely_divisible_requirement (F : ℝ → E) :
    (SameAtEveryN F ↔ ∃! U : E, ∀ Y : ℝ, F Y = Y • U) ∧
    (SameAtEveryN F → LeftOver F 0 ∧ DividesForever F ∧ SameRatioToInfinity F) ∧
    (∀ B : E, B ≠ 0 → LeftOver F B → ¬ SameAtEveryN F ∧ ¬ DividesForever F ∧ EndsAt F B) ∧
    (∀ U : E, U ≠ 0 → ∀ n : ℕ,
      (DividesForever (fun Y : ℝ => Y ^ n • U) ↔ n ≠ 0) ∧
      (SameAtEveryN (fun Y : ℝ => Y ^ n • U) ↔ n = 1)) := by
  exact ⟨same_iff_ratio F,
    fun h => ⟨nothing_left_over h, divides_forever h, same_ratio_to_infinity h⟩,
    fun B hB h => ⟨fun hs => hB (tendsto_nhds_unique h (nothing_left_over hs)), not_forever hB h, ends_at h⟩,
    fun U hU n => ⟨power_divides_forever hU n, power_same_iff hU n⟩⟩

end InfinitelyDivisiblyRequirement
