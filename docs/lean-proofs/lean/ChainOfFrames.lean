import AtMostAtLeast

/-!
# A chain of frames

`X` changes with the time `t`, and its change in time is `k X^(m+2)`, or at most that, or at least that. A frame
here is a new 0 for the time, at a time `s`. Seen from it, the formula has one zero in its denominator, at the
time `s + 1/((m+1) k X(s)^(m+1))`. With "at most" and "at least", `X` is never negative.

The main theorem, `chain_of_frames`, says:

1. With "=", and `k a^(m+1)` not 0: seen from every new 0, the zero is at the same time as seen from the first
   start `a`.
2. With "=", and `k a^(m+1)` more than 0: no frame sees past the zero.
3. With "at least", and `k` and `a` more than 0: seen from every new 0, the zero is never later than seen from
   the first start. (With "at most" it is never earlier: `AtMostAtLeast.the_zero_is_never_earlier`.)
4. With "at most": `X` stays limited before a time `T` exactly when, seen from some new 0 before `T`, the time
   `T` is before the zero.
5. With "at most": `X` stays limited before `T` exactly when a finite chain of frames reaches `T`.
6. With "at most", when `X` does not stay limited before `T`: seen from every new 0 before `T`, the zero is at
   `T` or before it, so the zeros pile up at `T`; and `X` grows without limit at `T`.

Nothing in this file is taken from physics.
-/

open Set Filter Topology

namespace ChainOfFrames

open AtMostAtLeast

/-! ## A frame, its zero, and a chain of frames -/

/-- Seen from the new 0 for the time at `s`, the time `t` is before the zero in the denominator: the
denominator `1 - (m+1) k x(s)^(m+1) (t - s)` is more than 0 at `t`. Written without dividing. -/
def Before (m : ℕ) (k : ℝ) (x : ℝ → ℝ) (s t : ℝ) : Prop := (m + 1) * k * x s ^ (m + 1) * (t - s) < 1

/-- A finite chain of frames that reaches `T`: new 0s for the time `σ 0 = 0 ≤ σ 1 ≤ … ≤ σ n < T`, each one
taken before the zero seen from the one before it, and `T` before the zero seen from the last one. -/
def ChainTo (m : ℕ) (k : ℝ) (x : ℝ → ℝ) (T : ℝ) : Prop :=
  ∃ (n : ℕ) (σ : ℕ → ℝ), σ 0 = 0 ∧ (∀ i < n, σ i ≤ σ (i + 1) ∧ Before m k x (σ i) (σ (i + 1))) ∧
    σ n < T ∧ Before m k x (σ n) T

/-- `x` stays limited before the time `T`. -/
def Limited (x : ℝ → ℝ) (T : ℝ) : Prop := ∃ C, ∀ t ∈ Ico 0 T, |x t| ≤ C

/-! ## With "=": the zero stays where it is -/

/-- 1. With "=", seen from any new 0 for the time, the zero in the denominator is at the same time as seen
from the first start. -/
theorem the_zero_stays (m : ℕ) {k a T s : ℝ} {x : ℝ → ℝ} (hka : k * a ^ (m + 1) ≠ 0) (hx0 : x 0 = a)
    (hx : ∀ t ∈ Icc 0 T, HasDerivAt x (k * x t ^ (m + 2)) t) (hs : s ∈ Icc 0 T) :
    s + 1 / ((m + 1) * k * x s ^ (m + 1)) = 1 / ((m + 1) * k * a ^ (m + 1)) := by
  have h1 : x s ^ (m + 1) * (1 - (m + 1) * k * a ^ (m + 1) * s) = a ^ (m + 1) :=
    ZeroInTheDenominator.has_the_form m hx0 hx s hs
  have hc : (m + 1) * k * a ^ (m + 1) ≠ 0 := by
    rw [mul_assoc]
    exact mul_ne_zero (by positivity) hka
  have h2 : (m + 1) * k * x s ^ (m + 1) * (1 - (m + 1) * k * a ^ (m + 1) * s) = (m + 1) * k * a ^ (m + 1) := by
    linear_combination (m + 1) * k * h1
  generalize (m + 1) * k * a ^ (m + 1) = c at hc h2 ⊢
  generalize (m + 1) * k * x s ^ (m + 1) = d at h2 ⊢
  have hd : d ≠ 0 := fun h => hc (by rw [← h2, h, zero_mul])
  field_simp
  linear_combination -h2

/-- 2. With "=" and `k a^(m+1)` more than 0: no frame sees past the zero. Seen from every new 0 for the time,
the time `1/((m+1) k a^(m+1))` is not before the zero. -/
theorem equal_never_sees_past (m : ℕ) {k a : ℝ} {x : ℝ → ℝ} (h : 0 < k * a ^ (m + 1)) (hx0 : x 0 = a)
    (hx : ∀ t ∈ Ico 0 (1 / ((m + 1) * k * a ^ (m + 1))), HasDerivAt x (k * x t ^ (m + 2)) t) :
    ∀ s ∈ Ico 0 (1 / ((m + 1) * k * a ^ (m + 1))),
      ¬ Before m k x s (1 / ((m + 1) * k * a ^ (m + 1))) := by
  intro s hs hB
  have h1 := the_zero_stays m h.ne' hx0 (fun t ht => hx t ⟨ht.1, lt_of_le_of_lt ht.2 hs.2⟩)
    (right_mem_Icc.mpr hs.1)
  have hd : (m + 1) * k * x s ^ (m + 1) ≠ 0 := fun h0 => by
    rw [h0, div_zero, add_zero] at h1
    exact hs.2.ne h1
  rw [Before, ← h1, add_sub_cancel_left, mul_one_div_cancel hd] at hB
  exact lt_irrefl 1 hB

/-! ## With "at least": the zero is never later -/

/-- 3. With "at least", seen from any new 0 for the time, the zero in the denominator is never later than
seen from the first start. -/
theorem the_zero_is_never_later (m : ℕ) {k a T s : ℝ} {x : ℝ → ℝ} (hk : 0 < k) (ha : 0 < a) (hx0 : x 0 = a)
    (hpos : ∀ t ∈ Icc 0 T, 0 ≤ x t) (hx : RateAtLeast m k x (Icc 0 T)) (hs : s ∈ Icc 0 T) :
    s + 1 / ((m + 1) * k * x s ^ (m + 1)) ≤ 1 / ((m + 1) * k * a ^ (m + 1)) := by
  have h1 : a ^ (m + 1) ≤ |x s| ^ (m + 1) * (1 - (m + 1) * k * a ^ (m + 1) * s) :=
    has_the_form_at_least m hx0 hpos hx s hs
  rw [abs_of_nonneg (hpos s hs)] at h1
  have hA : 0 < a ^ (m + 1) := pow_pos ha _
  have hX : 0 < x s ^ (m + 1) :=
    (pow_nonneg (hpos s hs) _).lt_of_ne' (left_ne_zero_of_mul (lt_of_lt_of_le hA h1).ne')
  have hc : 0 < (m + 1) * k := mul_pos (by positivity) hk
  generalize (m + 1) * k = c at hc h1 ⊢
  generalize x s ^ (m + 1) = X at hX h1 ⊢
  generalize a ^ (m + 1) = A at hA h1 ⊢
  have h2 : 1 / (c * A) - (s + 1 / (c * X)) = (X * (1 - c * A * s) - A) / (c * A * X) := by
    field_simp
    ring
  exact sub_nonneg.mp (h2 ▸ div_nonneg (sub_nonneg.mpr h1) (mul_pos (mul_pos hc hA) hX).le)

/-! ## With "at most": the three steps behind statements 4, 5 and 6 -/

/-- Where `x` stays limited before `T`, a finite chain of frames reaches `T`: equal steps, small enough for the
limit. -/
theorem chain_of_limited (m : ℕ) {k T : ℝ} {x : ℝ → ℝ} (hT : 0 < T) (h : Limited x T) : ChainTo m k x T := by
  obtain ⟨C, hC⟩ := h
  obtain ⟨n, hn⟩ := exists_nat_gt (|(m + 1) * k| * C ^ (m + 1) * T)
  have hn1 : (0 : ℝ) < n + 1 := by positivity
  have hσ : ∀ i ≤ n, (i : ℝ) * (T / (n + 1)) ∈ Ico 0 T := fun i hi => by
    refine ⟨by positivity, ?_⟩
    rw [← mul_div_assoc, div_lt_iff₀ hn1, mul_comm]
    exact mul_lt_mul_of_pos_left (lt_of_le_of_lt (Nat.cast_le.mpr hi) (lt_add_one _)) hT
  have hstep : ∀ i ≤ n, ∀ t, t - i * (T / (n + 1)) = T / (n + 1) → Before m k x (i * (T / (n + 1))) t :=
    fun i hi t ht => by
    rw [Before, ht, ← mul_div_assoc, div_lt_one hn1]
    have h1 : (m + 1) * k * x (i * (T / (n + 1))) ^ (m + 1) ≤ |(m + 1) * k| * C ^ (m + 1) := by
      refine le_trans (le_abs_self _) ?_
      rw [abs_mul, abs_pow]
      exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (abs_nonneg _) (hC _ (hσ i hi)) _) (abs_nonneg _)
    linarith [mul_le_mul_of_nonneg_right h1 hT.le]
  refine ⟨n, fun i => i * (T / (n + 1)), by simp, fun i hi => ⟨?_, hstep i hi.le _ ?_⟩, (hσ n le_rfl).2,
    hstep n le_rfl T ?_⟩
  · exact mul_le_mul_of_nonneg_right (Nat.cast_le.mpr i.le_succ) (by positivity)
  · push_cast
    ring
  · field_simp
    ring

/-- The last frame of a chain that reaches `T` sees `T` before its zero. -/
theorem frame_of_chain (m : ℕ) {k T : ℝ} {x : ℝ → ℝ} (h : ChainTo m k x T) : ∃ s ∈ Ico 0 T, Before m k x s T := by
  obtain ⟨n, σ, h0, hσ, hn, hB⟩ := h
  have h1 : ∀ i ≤ n, 0 ≤ σ i := fun i => by
    induction i with
    | zero => exact fun _ => h0.ge
    | succ i ih => exact fun hi => le_trans (ih (Nat.le_of_succ_le hi)) (hσ i hi).1
  exact ⟨σ n, ⟨h1 n le_rfl, hn⟩, hB⟩

/-- Where some frame before `T` sees `T` before its zero, `x` stays limited before `T`. -/
theorem limited_of_frame (m : ℕ) {k T : ℝ} {x : ℝ → ℝ} (hpos : ∀ t ∈ Ico 0 T, 0 ≤ x t)
    (hx : RateAtMost m k x (Ico 0 T)) (h : ∃ s ∈ Ico 0 T, Before m k x s T) : Limited x T := by
  obtain ⟨s, hs, hB⟩ := h
  have hsub : ∀ {t}, t < T → ∀ τ ∈ Icc 0 t, τ ∈ Ico 0 T := fun ht τ hτ => ⟨hτ.1, lt_of_le_of_lt hτ.2 ht⟩
  have hxc : ContinuousOn x (Icc 0 s) := fun τ hτ => by
    obtain ⟨r, hr, -⟩ := hx τ (hsub hs.2 τ hτ)
    exact hr.continuousAt.continuousWithinAt
  obtain ⟨C₁, hC₁⟩ := isCompact_Icc.exists_bound_of_continuousOn hxc
  have h1 : AtMost (m + 1) (fun _ => x s ^ (m + 1)) (fun t => 1 - (m + 1) * k * x s ^ (m + 1) * (t - s)) x
      (Ico s T) := fun t ht =>
    from_any_start_at_most m ⟨hs.1, ht.1⟩ (fun τ hτ => hpos τ (hsub ht.2 τ hτ))
      (fun τ hτ => hx τ (hsub ht.2 τ hτ)) t (right_mem_Icc.mpr ht.1)
  obtain ⟨C₂, hC₂⟩ := stays_limited_at_most m.succ_ne_zero h1 (t₁ := s) (t₂ := T) continuousOn_const
    (by fun_prop) fun t ht => by
      rw [Before] at hB
      rcases le_total 0 ((m + 1) * k * x s ^ (m + 1)) with hc | hc
      · linarith [mul_le_mul_of_nonneg_left (sub_le_sub_right ht.2 s) hc]
      · linarith [mul_nonpos_of_nonpos_of_nonneg hc (sub_nonneg.mpr ht.1)]
  refine ⟨max C₁ C₂, fun t ht => ?_⟩
  rcases le_total t s with hts | hts
  · exact le_trans (hC₁ t ⟨ht.1, hts⟩) (le_max_left _ _)
  · exact le_trans (hC₂ t ⟨⟨hts, ht.2.le⟩, hts, ht.2⟩) (le_max_right _ _)

/-! ## With "at most": `x` stays limited exactly when a finite chain of frames reaches the time -/

/-- 4. With "at most": `x` stays limited before `T` exactly when, seen from some new 0 for the time before
`T`, the time `T` is before the zero. -/
theorem limited_iff_a_frame_sees_past (m : ℕ) {k T : ℝ} {x : ℝ → ℝ} (hT : 0 < T)
    (hpos : ∀ t ∈ Ico 0 T, 0 ≤ x t) (hx : RateAtMost m k x (Ico 0 T)) :
    Limited x T ↔ ∃ s ∈ Ico 0 T, Before m k x s T :=
  ⟨fun h => frame_of_chain m (chain_of_limited m hT h), limited_of_frame m hpos hx⟩

/-- 5. With "at most": `x` stays limited before `T` exactly when a finite chain of frames reaches `T`. -/
theorem limited_iff_chain (m : ℕ) {k T : ℝ} {x : ℝ → ℝ} (hT : 0 < T)
    (hpos : ∀ t ∈ Ico 0 T, 0 ≤ x t) (hx : RateAtMost m k x (Ico 0 T)) :
    Limited x T ↔ ChainTo m k x T :=
  ⟨chain_of_limited m hT, fun h => limited_of_frame m hpos hx (frame_of_chain m h)⟩

/-- 6. With "at most", when `x` does not stay limited before `T`: seen from every new 0 for the time the zero
is at `T` or before it, so the zeros pile up at `T`; and `x` grows without limit at `T`. -/
theorem not_limited_piles_up (m : ℕ) {k T : ℝ} {x : ℝ → ℝ} (hT : 0 < T)
    (hpos : ∀ t ∈ Ico 0 T, 0 ≤ x t) (hx : RateAtMost m k x (Ico 0 T)) (hnot : ¬ Limited x T) :
    (∀ s ∈ Ico 0 T, 1 ≤ (m + 1) * k * x s ^ (m + 1) * (T - s)) ∧
    Tendsto x (𝓝[Ico 0 T] T) atTop := by
  have h1 : ∀ s ∈ Ico 0 T, 1 ≤ (m + 1) * k * x s ^ (m + 1) * (T - s) := fun s hs =>
    not_lt.mp fun hB => hnot ((limited_iff_a_frame_sees_past m hT hpos hx).mpr ⟨s, hs, hB⟩)
  have h2 : AtLeast (m + 1) (fun _ => 1) (fun s => (m + 1) * k * (T - s)) x (Ico 0 T) := fun s hs => by
    rw [abs_of_nonneg (hpos s hs)]
    linarith [h1 s hs]
  have h3 : Tendsto (fun s => (m + 1) * k * (T - s)) (𝓝 T) (𝓝 0) := by
    have h4 : Continuous fun s => (m + 1) * k * (T - s) := by fun_prop
    simpa using h4.tendsto T
  refine ⟨h1, (grows_without_limit_at_least h2 (h3.mono_left nhdsWithin_le_nhds) tendsto_const_nhds
    one_pos).congr' ?_⟩
  filter_upwards [eventually_mem_nhdsWithin] with s hs using abs_of_nonneg (hpos s hs)

/-! ## The main theorem -/

/-- **A chain of frames.** The six statements, in order. -/
theorem chain_of_frames :
    (∀ (m : ℕ) (k a T s : ℝ) (x : ℝ → ℝ), k * a ^ (m + 1) ≠ 0 → x 0 = a →
      (∀ t ∈ Icc 0 T, HasDerivAt x (k * x t ^ (m + 2)) t) → s ∈ Icc 0 T →
      s + 1 / ((m + 1) * k * x s ^ (m + 1)) = 1 / ((m + 1) * k * a ^ (m + 1))) ∧
    (∀ (m : ℕ) (k a : ℝ) (x : ℝ → ℝ), 0 < k * a ^ (m + 1) → x 0 = a →
      (∀ t ∈ Ico 0 (1 / ((m + 1) * k * a ^ (m + 1))), HasDerivAt x (k * x t ^ (m + 2)) t) →
      ∀ s ∈ Ico 0 (1 / ((m + 1) * k * a ^ (m + 1))), ¬ Before m k x s (1 / ((m + 1) * k * a ^ (m + 1)))) ∧
    (∀ (m : ℕ) (k a T s : ℝ) (x : ℝ → ℝ), 0 < k → 0 < a → x 0 = a → (∀ t ∈ Icc 0 T, 0 ≤ x t) →
      RateAtLeast m k x (Icc 0 T) → s ∈ Icc 0 T →
      s + 1 / ((m + 1) * k * x s ^ (m + 1)) ≤ 1 / ((m + 1) * k * a ^ (m + 1))) ∧
    (∀ (m : ℕ) (k T : ℝ) (x : ℝ → ℝ), 0 < T → (∀ t ∈ Ico 0 T, 0 ≤ x t) → RateAtMost m k x (Ico 0 T) →
      (Limited x T ↔ ∃ s ∈ Ico 0 T, Before m k x s T)) ∧
    (∀ (m : ℕ) (k T : ℝ) (x : ℝ → ℝ), 0 < T → (∀ t ∈ Ico 0 T, 0 ≤ x t) → RateAtMost m k x (Ico 0 T) →
      (Limited x T ↔ ChainTo m k x T)) ∧
    (∀ (m : ℕ) (k T : ℝ) (x : ℝ → ℝ), 0 < T → (∀ t ∈ Ico 0 T, 0 ≤ x t) → RateAtMost m k x (Ico 0 T) →
      ¬ Limited x T →
      (∀ s ∈ Ico 0 T, 1 ≤ (m + 1) * k * x s ^ (m + 1) * (T - s)) ∧ Tendsto x (𝓝[Ico 0 T] T) atTop) :=
  ⟨@the_zero_stays, @equal_never_sees_past, @the_zero_is_never_later, @limited_iff_a_frame_sees_past,
    @limited_iff_chain, @not_limited_piles_up⟩

end ChainOfFrames
