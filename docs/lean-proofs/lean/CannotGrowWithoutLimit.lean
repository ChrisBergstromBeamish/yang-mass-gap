import InfinitelyDivisibleOwnPowers

/-!
# What has to be true so that X cannot grow without limit?

`X = R(Y)`, where `Y` is everything the relationship depends on, and the change by `N` multiplies `X` by
`N^p`, with `p` one of 1, 2, 3, ... So `X` meets the four constraints when it is not 0 everywhere.

Then the relationship itself never holds `X` back: `N` can grow without limit, and `X` grows with it. If `X`
is held back, something else does it: an amount `K`, 0 or more, that is limited, and that the change by `N`
multiplies by `N^k`. In this file `N` is more than 0, because a size cannot change its sign. There may also be things `Z` that `N` does not change at all, of any kind; every value
of `Z` may have a limit of its own.

`X` is held by `K` when a limit on `K` puts one limit on `X`, for every `Y` with the same `Z`.

The main theorem, `cannot_grow_without_limit`, says:

1. Every relationship in the set grows without limit, and so does `X` from every `Y` where it is not 0.
2. `K` holds `X` exactly when two things are true: `k` is more than 0, so that `K` has to grow when `N` makes
   `X` grow; and `|X|^k` is never more than a number `C` times `K^p`, with one `C` for every `Y` with the
   same `Z`. Both sides have the same power of `N`, so `C` has no unit.
3. If `k` is 0 or less, then `X` has no limit however small the limit on `K` is, as long as it can be met at
   some `Y` where `X` is not 0.
4. `X` can be held by its own start. Let `A` be an amount with the same power as `X`, such as the size of `X`
   at the start. `A` holds `X` exactly when `X` is never more than `C` times `A`, with one `C` for every `Y`
   with the same `Z`.

One limit has to serve every `Y` with the same `K` and `Z`. A limit of its own for each `Y` is a weaker thing,
and this theorem does not speak of it. Nothing in this file is taken from physics.
-/

open Filter Topology InfinitelyDivisiblyRequirement InfinitelyDivisibleRelationships
open InfinitelyDivisibleOwnPowers

namespace CannotGrowWithoutLimit

variable {V E ζ : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-! ## The definitions -/

/-- The change by `N`, for `N` more than 0, multiplies `T` by `N^m`. Everything with the power `m` does this,
and so do sizes, which cannot follow a negative `N`. -/
def GrowsAs (S : ℝ → V → V) (T : V → E) (m : ℤ) : Prop := ∀ N : ℝ, 0 < N → ∀ Y, T (S N Y) = N ^ m • T Y

theorem grows_as_of_power {S : ℝ → V → V} {T : V → E} {m : ℤ} (h : HasPower S T m) : GrowsAs S T m :=
  fun N hN Y => h N hN.ne' Y

/-- `X` is held by `K`: for every value `z` of the things `N` does not change, and every limit `K₀` on `K`,
there is one limit `M` on `X`. -/
def Held (R : V → E) (K : V → ℝ) (Z : V → ζ) : Prop :=
  ∀ (z : ζ) (K₀ : ℝ), ∃ M : ℝ, ∀ Y : V, Z Y = z → K Y ≤ K₀ → ‖R Y‖ ≤ M

/-! ## The relationship itself does not hold X back -/

theorem power_grows {U : E} (hU : U ≠ 0) {p : ℕ} (hp : p ≠ 0) :
    Tendsto (fun N : ℝ => ‖N ^ p • U‖) (atBot ⊔ atTop) atTop := by
  have h1 : Tendsto (fun N : ℝ => |N|) (atBot ⊔ atTop) atTop := tendsto_abs_atBot_atTop.sup tendsto_abs_atTop_atTop
  have h2 := ((tendsto_pow_atTop hp).comp h1).atTop_mul_const (norm_pos_iff.mpr hU)
  exact h2.congr fun N => by simp [norm_smul]

theorem member_grows {F : ℝ → E} (h : F ∈ TheSet E) : Tendsto (fun Y => ‖F Y‖) (atBot ⊔ atTop) atTop := by
  obtain ⟨p, hp, U, hU, hF⟩ := (mem_iff F).mp h
  simpa only [hF] using power_grows hU hp

theorem grows {S : ℝ → V → V} {R : V → E} {p : ℕ} (hp : p ≠ 0) (hR : GrowsAs S R p) {Y : V} (hY : R Y ≠ 0) :
    Tendsto (fun N => ‖R (S N Y)‖) atTop atTop := by
  refine ((power_grows hY hp).mono_left le_sup_right).congr' ?_
  filter_upwards [eventually_gt_atTop (0 : ℝ)] with N hN
  rw [hR N hN Y, zpow_natCast]

/-! ## What holds it -/

theorem size_changed {S : ℝ → V → V} {R : V → E} {p : ℕ} (hR : GrowsAs S R p) {N : ℝ} (hN : 0 < N) (Y : V) :
    ‖R (S N Y)‖ = N ^ p * ‖R Y‖ := by
  simp only [hR N hN Y, norm_smul, zpow_natCast]
  rw [Real.norm_of_nonneg (by positivity)]

/-- With `k` 0 or less, `X` has no limit, whatever limit is put on `K`. -/
theorem no_limit {S : ℝ → V → V} {R : V → E} {K : V → ℝ} {p : ℕ} {k : ℤ} (hp : p ≠ 0)
    (hR : GrowsAs S R p) {Y : V} (hK0 : 0 ≤ K Y) (hK : GrowsAs S K k) (hk : k ≤ 0) (hY : R Y ≠ 0) (M : ℝ) :
    ∃ N : ℝ, 0 < N ∧ K (S N Y) ≤ K Y ∧ M < ‖R (S N Y)‖ := by
  obtain ⟨N, hN1, hNM⟩ := ((eventually_ge_atTop (1 : ℝ)).and ((grows hp hR hY).eventually_gt_atTop M)).exists
  have hN0 : 0 < N := by linarith
  refine ⟨N, hN0, ?_, hNM⟩
  rw [hK N hN0 Y]
  exact mul_le_of_le_one_left hK0 (zpow_le_one_of_nonpos₀ hN1 hk)

theorem held_iff {S : ℝ → V → V} {R : V → E} {K : V → ℝ} {Z : V → ζ} {p : ℕ} {k : ℤ} (hp : p ≠ 0)
    (hR : GrowsAs S R p) (hK0 : ∀ Y, 0 ≤ K Y) (hK : GrowsAs S K k)
    (hZ : ∀ N : ℝ, 0 < N → ∀ Y, Z (S N Y) = Z Y) (h0 : ∃ Y, R Y ≠ 0) :
    Held R K Z ↔ 0 < k ∧ ∀ z, ∃ C : ℝ, ∀ Y, Z Y = z → ‖R Y‖ ^ k ≤ C * K Y ^ p := by
  constructor
  · intro h
    have hk : 0 < k := by
      by_contra hk
      obtain ⟨Y, hY⟩ := h0
      obtain ⟨M, hM⟩ := h (Z Y) (K Y)
      obtain ⟨N, h1, h2, h3⟩ := no_limit hp hR (hK0 Y) hK (not_lt.mp hk) hY M
      exact absurd (hM _ (hZ N h1 Y) h2) (not_le.mpr h3)
    refine ⟨hk, fun z => ?_⟩
    obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hk.le
    have hn : n ≠ 0 := by rintro rfl; simp at hk
    obtain ⟨M, hM⟩ := h z 1
    refine ⟨M ^ n, fun Y hY => ?_⟩
    have hbound : ∀ N : ℝ, 0 < N → N ^ n * K Y ≤ 1 → N ^ p * ‖R Y‖ ≤ M := fun N hN hN1 => by
      rw [← size_changed hR hN Y]
      refine hM _ ((hZ N hN Y).trans hY) ?_
      rw [hK N hN Y]; simpa using hN1
    simp only [zpow_natCast]
    rcases (hK0 Y).eq_or_lt with hKY | hKY
    · have hRY : R Y = 0 := by
        by_contra hRY
        have h1 := (power_grows hRY hp).mono_left (le_sup_right (a := atBot))
        obtain ⟨N, hN1, hN2⟩ := ((eventually_gt_atTop (0 : ℝ)).and (h1.eventually_gt_atTop M)).exists
        rw [norm_smul, norm_pow, Real.norm_of_nonneg hN1.le] at hN2
        exact absurd (hbound N hN1 (by rw [← hKY]; simp)) (not_le.mpr hN2)
      simp [hRY, ← hKY, hn, hp]
    · set N : ℝ := (K Y)⁻¹ ^ ((n : ℝ)⁻¹) with hNdef
      have hN : 0 < N := Real.rpow_pos_of_pos (inv_pos.mpr hKY) _
      have hNn : N ^ n = (K Y)⁻¹ := Real.rpow_inv_natCast_pow (inv_pos.mpr hKY).le hn
      have h1 := pow_le_pow_left₀ (by positivity) (hbound N hN (by rw [hNn, inv_mul_cancel₀ hKY.ne'])) n
      rw [mul_pow, ← pow_mul, mul_comm p n, pow_mul, hNn, inv_pow, inv_mul_le_iff₀ (by positivity)] at h1
      linarith
  · rintro ⟨hk, h⟩ z K₀
    obtain ⟨n, rfl⟩ := Int.eq_ofNat_of_zero_le hk.le
    have hn : n ≠ 0 := by rintro rfl; simp at hk
    obtain ⟨C, hC⟩ := h z
    simp only [zpow_natCast] at hC
    refine ⟨max 1 (|C| * |K₀| ^ p), fun Y hY hKY => ?_⟩
    have h1 : ‖R Y‖ ^ n ≤ |C| * |K₀| ^ p := (hC Y hY).trans (by
      have := hK0 Y
      gcongr
      exacts [le_abs_self C, hKY.trans (le_abs_self K₀)])
    by_contra h2
    obtain ⟨h3, h4⟩ := max_lt_iff.mp (not_le.mp h2)
    exact absurd (h1.trans_lt h4) (not_lt.mpr (le_self_pow₀ h3.le hn))

/-- Held by an amount with the same power, such as its own start. -/
theorem held_by_start_iff {S : ℝ → V → V} {R : V → E} {A : V → ℝ} {Z : V → ζ} {p : ℕ} (hp : p ≠ 0)
    (hR : GrowsAs S R p) (hA0 : ∀ Y, 0 ≤ A Y) (hA : GrowsAs S A p)
    (hZ : ∀ N : ℝ, 0 < N → ∀ Y, Z (S N Y) = Z Y) :
    Held R A Z ↔ ∀ z, ∃ C : ℝ, ∀ Y, Z Y = z → ‖R Y‖ ≤ C * A Y := by
  constructor
  · intro h z
    by_cases h0 : ∃ Y, R Y ≠ 0
    · obtain ⟨-, h1⟩ := (held_iff hp hR hA0 hA hZ h0).mp h
      obtain ⟨C, hC⟩ := h1 z
      refine ⟨max C 1, fun Y hY => ?_⟩
      have hA := hA0 Y
      refine le_of_pow_le_pow_left₀ hp (by positivity) ((by simpa using hC Y hY : ‖R Y‖ ^ p ≤ C * A Y ^ p).trans ?_)
      rw [mul_pow]
      gcongr
      exact (le_max_left C 1).trans (le_self_pow₀ (le_max_right C 1) hp)
    · push Not at h0
      exact ⟨0, fun Y _ => by simp [h0 Y]⟩
  · intro h z A₀
    obtain ⟨C, hC⟩ := h z
    refine ⟨|C| * |A₀|, fun Y hY hAY => (hC Y hY).trans ?_⟩
    have := hA0 Y
    gcongr
    exacts [le_abs_self C, hAY.trans (le_abs_self A₀)]

/-! ## The main theorem -/

/-- **What has to be true so that X cannot grow without limit.** -/
theorem cannot_grow_without_limit (S : ℝ → V → V) (R : V → E) (Z : V → ζ) (p : ℕ) (hp : p ≠ 0)
    (hR : GrowsAs S R p) (h0 : ∃ Y, R Y ≠ 0) (hZ : ∀ N : ℝ, 0 < N → ∀ Y, Z (S N Y) = Z Y) :
    ((∀ F ∈ TheSet E, Tendsto (fun Y => ‖F Y‖) (atBot ⊔ atTop) atTop) ∧
      ∀ Y, R Y ≠ 0 → Tendsto (fun N => ‖R (S N Y)‖) atTop atTop) ∧
    (∀ (K : V → ℝ) (k : ℤ), (∀ Y, 0 ≤ K Y) → GrowsAs S K k →
      (Held R K Z ↔ 0 < k ∧ ∀ z, ∃ C : ℝ, ∀ Y, Z Y = z → ‖R Y‖ ^ k ≤ C * K Y ^ p) ∧
      (k ≤ 0 → ∀ Y, R Y ≠ 0 → ∀ M : ℝ, ∃ N : ℝ, 0 < N ∧ K (S N Y) ≤ K Y ∧ M < ‖R (S N Y)‖)) ∧
    (∀ A : V → ℝ, (∀ Y, 0 ≤ A Y) → GrowsAs S A p →
      (Held R A Z ↔ ∀ z, ∃ C : ℝ, ∀ Y, Z Y = z → ‖R Y‖ ≤ C * A Y)) :=
  ⟨⟨fun _ hF => member_grows hF, fun _ hY => grows hp hR hY⟩,
    fun _ _ hK0 hK => ⟨held_iff hp hR hK0 hK hZ h0, fun hk Y hY M => no_limit hp hR (hK0 Y) hK hk hY M⟩,
    fun _ hA0 hA => held_by_start_iff hp hR hA0 hA hZ⟩

end CannotGrowWithoutLimit
