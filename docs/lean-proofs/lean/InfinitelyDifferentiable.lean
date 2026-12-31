import InfinitelyDivisibleRelationships

/-!
# Differentiate as often as you like: the general rule

Constraint 2 of the set of infinitely divisible relationships says that `X = F(Y)` can be differentiated
as many times as you like. This file gives the rule a relationship has to follow for that to be true.

Take a step `h` in `Y`. The first change is `F(Y + h) - F(Y)`. The second change is the change of that
change, and so on. Order `n` is limited when the `n`-th change, divided by `h^n`, stays limited however
finely the step is divided. One limit has to serve every `Y` of a bounded range: a limit of its own for
each `Y` is not asked for here, and it would not be enough.

The main theorem, `infinitely_differentiable`, says:

1. `F` can be differentiated as often as you like exactly when every order 1, 2, 3, ... is limited.
2. Order by order: if the orders 1 to `n + 1` are limited, `F` can be differentiated `n` times, and the
   last derivative has no jumps. If `F` can be differentiated `n` times and the last derivative has no
   jumps, order `n` is limited.
3. A derivative takes one away from the order, whichever way it is read.
4. Together with constraints 1 and 3 (`F` is not 0 everywhere, and `N` comes out in front as `c(N)`),
   and with no jumps, the rule becomes: `c(N) = N^p` with `p` one of 0, 1, 2, 3, ...
5. Sums, products and integrals of relationships that follow the rule follow it too.

Nothing is assumed about `F` in 1 and 2, not even that it has no jumps: order 1 gives that.
Nothing in this file is taken from physics.
-/

open Filter Topology InfinitelyDivisiblyRequirement InfinitelyDivisibleRelationships
open scoped ContDiff

namespace InfinitelyDifferentiable

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-! ## The definitions -/

/-- The `n`-th change of `F` at `Y`, with the step `h`. -/
def Change (F : ℝ → E) (n : ℕ) (h Y : ℝ) : E := (fwdDiff h)^[n] F Y

/-- Order `n` is limited: on every bounded range of `Y` there is one limit `C` for the `n`-th change
divided by `h^n`, however finely the step `h` is divided. -/
def OrderLimited (F : ℝ → E) (n : ℕ) : Prop :=
  ∀ R : ℝ, ∃ C : ℝ, ∀ᶠ h in 𝓝[≠] (0 : ℝ), ∀ Y : ℝ, |Y| ≤ R → ‖Change F n h Y‖ ≤ C * |h| ^ n

/-- The rule: every order 1, 2, 3, ... is limited. -/
def FollowsRule (F : ℝ → E) : Prop := ∀ n : ℕ, 1 ≤ n → OrderLimited F n

theorem eventually_step {P : ℝ → Prop} (h : ∀ᶠ k in 𝓝[≠] (0 : ℝ), P k) :
    ∃ δ > 0, ∀ k : ℝ, k ≠ 0 → |k| < δ → P k := by
  obtain ⟨δ, hδ, h⟩ := Metric.eventually_nhds_iff.mp (eventually_nhdsWithin_iff.mp h)
  exact ⟨δ, hδ, fun k hk hk' => h (by simpa using hk') hk⟩

theorem step_eventually {P : ℝ → Prop} {δ : ℝ} (hδ : 0 < δ) (h : ∀ k : ℝ, k ≠ 0 → |k| < δ → P k) :
    ∀ᶠ k in 𝓝[≠] (0 : ℝ), P k :=
  eventually_nhdsWithin_iff.mpr (Metric.eventually_nhds_iff.mpr
    ⟨δ, hδ, fun {k} hk hk' => h k hk' (by simpa using hk)⟩)

/-! ## Order 1: no jumps -/

omit [NormedSpace ℝ E] in
theorem no_jumps {F : ℝ → E} (h : OrderLimited F 1) : Continuous F := by
  refine continuous_iff_continuousAt.mpr fun Y => ?_
  obtain ⟨C, hC⟩ := h |Y|
  obtain ⟨δ, hδ, hC⟩ := eventually_step hC
  have h0 : Tendsto (fun Z : ℝ => C * |Z - Y|) (𝓝 Y) (𝓝 0) := by
    have : Continuous fun Z : ℝ => C * |Z - Y| := by fun_prop
    simpa using this.tendsto Y
  refine tendsto_iff_norm_sub_tendsto_zero.mpr
    (squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ h0)
  filter_upwards [Metric.ball_mem_nhds Y hδ] with Z hZ
  by_cases hZY : Z = Y
  · simp [hZY]
  · simpa [Change, fwdDiff] using hC (Z - Y) (sub_ne_zero.mpr hZY) (by simpa [Real.dist_eq] using hZ) Y le_rfl

/-! ## Orders 1 and 2: one derivative -/

/-- Halve the step again and again. With order 2 limited the first rates of change settle, all together
on a bounded range, and what they settle on is the derivative. -/
theorem one_derivative [CompleteSpace E] {F : ℝ → E} (h1 : OrderLimited F 1) (h2 : OrderLimited F 2) :
    Differentiable ℝ F := by
  have hF := no_jumps h1
  intro Y₀
  set R : ℝ := |Y₀| + 1 with hR
  obtain ⟨C, hC⟩ := h2 R
  obtain ⟨δ, hδ, hC⟩ := eventually_step hC
  obtain ⟨K, hK⟩ := exists_pow_lt_of_lt_one hδ (by norm_num : (2 : ℝ)⁻¹ < 1)
  let a : ℕ → ℝ := fun j => (2 : ℝ)⁻¹ ^ (K + j)
  have ha0 : ∀ j, 0 < a j := fun j => by positivity
  have haδ : ∀ j, a j < δ := fun j =>
    (pow_le_pow_of_le_one (by norm_num) (by norm_num) (Nat.le_add_right K j)).trans_lt hK
  have hhalf : ∀ j, a j = 2 * a (j + 1) := fun j => by
    simp only [a, ← add_assoc, pow_succ]; ring
  let q : ℕ → ℝ → E := fun j Y => (a j)⁻¹ • (F (Y + a j) - F Y)
  have hstep : ∀ Y : ℝ, |Y| ≤ R → ∀ j, dist (q j Y) (q (j + 1) Y) ≤ C * a 1 / 2 * (2⁻¹ : ℝ) ^ j := by
    intro Y hY j
    have hb := ha0 (j + 1)
    have h3 := hC _ hb.ne' (by rw [abs_of_pos hb]; exact haδ (j + 1)) Y hY
    have h4 : q j Y - q (j + 1) Y = (2 * a (j + 1))⁻¹ • Change F 2 (a (j + 1)) Y := by
      have h5 : (a (j + 1))⁻¹ = (2 * a (j + 1))⁻¹ * 2 := by field_simp
      simp only [q, hhalf j, Change, Function.iterate_succ, Function.iterate_zero, Function.comp, id, fwdDiff]
      rw [h5, mul_smul _ (2 : ℝ), ← smul_sub, two_smul, show Y + 2 * a (j + 1) = Y + a (j + 1) + a (j + 1) by ring]
      congr 1; abel
    rw [dist_eq_norm, h4, norm_smul, norm_inv, Real.norm_of_nonneg (by positivity)]
    calc (2 * a (j + 1))⁻¹ * ‖Change F 2 (a (j + 1)) Y‖
        ≤ (2 * a (j + 1))⁻¹ * (C * |a (j + 1)| ^ 2) := by gcongr
      _ = C * a (j + 1) / 2 := by rw [abs_of_pos hb]; field_simp
      _ = C * a 1 / 2 * (2⁻¹ : ℝ) ^ j := by simp only [a, pow_add, pow_succ]; ring
  have hlim : ∀ Y : ℝ, ∃ D : E, |Y| ≤ R → Tendsto (fun j => q j Y) atTop (𝓝 D) := fun Y => by
    by_cases hY : |Y| ≤ R
    · obtain ⟨D, hD⟩ := cauchySeq_tendsto_of_complete
        (cauchySeq_of_le_geometric _ _ (by norm_num) (hstep Y hY))
      exact ⟨D, fun _ => hD⟩
    · exact ⟨0, fun h => absurd h hY⟩
  choose D hD using hlim
  have hs : ∀ Y ∈ Set.Ioo (-R) R, |Y| ≤ R := fun Y hY => (abs_lt.mpr hY).le
  have hunif : TendstoUniformlyOn q D atTop (Set.Ioo (-R) R) := by
    refine Metric.tendstoUniformlyOn_iff.mpr fun ε hε => ?_
    have h0 : Tendsto (fun j : ℕ => C * a 1 / 2 * (2⁻¹ : ℝ) ^ j / (1 - 2⁻¹)) atTop (𝓝 0) := by
      simpa using ((tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 2⁻¹)
        (by norm_num)).const_mul (C * a 1 / 2)).div_const (1 - 2⁻¹)
    filter_upwards [h0.eventually_lt_const hε] with j hj Y hY
    rw [dist_comm]
    exact (dist_le_of_le_geometric_of_tendsto _ _ (by norm_num) (hstep Y (hs Y hY)) (hD Y (hs Y hY)) j).trans_lt hj
  let Φ : ℝ → E := fun Y => ∫ y in (0 : ℝ)..Y, F y
  have hΦ : ∀ Y, HasDerivAt Φ (F Y) Y := fun Y => hF.integral_hasStrictDerivAt 0 Y |>.hasDerivAt
  have ha : Tendsto a atTop (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_, Eventually.of_forall fun j => (ha0 j).ne'⟩
    simpa [a, pow_add] using (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 2⁻¹)
      (by norm_num)).const_mul ((2 : ℝ)⁻¹ ^ K)
  exact (hasDerivAt_of_tendstoUniformlyOn (f := fun j Y => (a j)⁻¹ • (Φ (Y + a j) - Φ Y)) isOpen_Ioo hunif
    (Eventually.of_forall fun j Y _ => (((hΦ (Y + a j)).comp_add_const Y (a j)).sub (hΦ Y)).const_smul _)
    (fun Y _ => (hΦ Y).tendsto_slope_zero.comp ha)
    (abs_lt.mp (by rw [hR]; linarith))).differentiableAt

/-! ## A derivative takes one away from the order -/

omit [NormedSpace ℝ E] in
theorem change_commute (h k : ℝ) : Function.Commute (fwdDiff h : (ℝ → E) → ℝ → E) (fwdDiff k) := by
  intro F; funext Y
  simp only [fwdDiff, add_right_comm Y k h]; abel

omit [NormedSpace ℝ E] in
/-- A step made of `m` finer steps: the `r`-th change is at most `m^r` times the largest fine one. -/
theorem fine_steps (k : ℝ) (m r : ℕ) : ∀ (B : ℝ) (G : ℝ → E) (Y : ℝ),
    (∀ Z : ℝ, |Z| ≤ |Y| + r * (m * |k|) → ‖Change G r k Z‖ ≤ B) → ‖Change G r (m * k) Y‖ ≤ m ^ r * B := by
  induction r with
  | zero => intro B G Y h; simpa [Change] using h Y (by simp)
  | succ r ih =>
    intro B G Y h
    have h1 := ih (m * B) (fwdDiff (m * k) G) Y fun Z hZ => by
      have h2 : Change (fwdDiff (m * k) G) r k Z = ∑ j ∈ Finset.range m, Change G (r + 1) k (Z + j * k) := by
        simp only [Change, Function.iterate_succ_apply']
        rw [((change_commute k (m * k)).iterate_left r) G]
        have := Finset.sum_range_sub (fun j : ℕ => (fwdDiff k)^[r] G (Z + j * k)) m
        simp only [Nat.cast_zero, zero_mul, add_zero, Nat.cast_add, Nat.cast_one, add_mul, one_mul,
          ← add_assoc] at this
        exact this.symm
      rw [h2]
      refine (norm_sum_le _ _).trans ((Finset.sum_le_sum fun j hj => h _ ?_).trans_eq (by simp))
      have hj' : (j : ℝ) ≤ m := by exact_mod_cast (Finset.mem_range.mp hj).le
      calc |Z + j * k| ≤ |Z| + j * |k| := by simpa [abs_mul] using abs_add_le Z (j * k)
        _ ≤ |Y| + r * (m * |k|) + m * |k| := by gcongr
        _ = |Y| + (r + 1 : ℕ) * (m * |k|) := by push_cast; ring
    simpa only [Change, Function.iterate_succ_apply, pow_succ, mul_assoc] using h1

omit [NormedSpace ℝ E] in
theorem change_tendsto {G : ℕ → ℝ → E} {G₀ : ℝ → E} (h : ℝ)
    (hG : ∀ Z, Tendsto (fun m => G m Z) atTop (𝓝 (G₀ Z))) (n : ℕ) :
    ∀ Y, Tendsto (fun m => Change (G m) n h Y) atTop (𝓝 (Change G₀ n h Y)) := by
  induction n with
  | zero => exact hG
  | succ n ih =>
    intro Y
    simp only [Change, Function.iterate_succ_apply', fwdDiff]
    exact (ih (Y + h)).sub (ih Y)

/-- Order `n + 1` of `F` limited: order `n` of the derivative is limited. -/
theorem order_of_derivative {F : ℝ → E} (hF : Differentiable ℝ F) {n : ℕ} (h : OrderLimited F (n + 1)) :
    OrderLimited (deriv F) n := by
  intro R
  obtain ⟨C, hC⟩ := h (R + n)
  obtain ⟨δ, hδ, hC⟩ := eventually_step hC
  refine ⟨C, step_eventually one_pos fun h hh hh1 Y hY => ?_⟩
  let k : ℕ → ℝ := fun m => h / (m + 1 : ℕ)
  have hm0 : ∀ m : ℕ, ((m + 1 : ℕ) : ℝ) ≠ 0 := fun m => by positivity
  have hk0 : ∀ m, k m ≠ 0 := fun m => div_ne_zero hh (hm0 m)
  have hk : Tendsto k atTop (𝓝 0) := by
    simpa [k, div_eq_mul_inv] using (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul h
  have hmk : ∀ m, ((m + 1 : ℕ) : ℝ) * k m = h := fun m => mul_div_cancel₀ h (hm0 m)
  have habs : ∀ m, ((m + 1 : ℕ) : ℝ) * |k m| = |h| := fun m => by
    have h1 := congrArg abs (hmk m)
    rwa [abs_mul, Nat.abs_cast] at h1
  have hlim : ∀ Z, Tendsto (fun m => (k m)⁻¹ • fwdDiff (k m) F Z) atTop (𝓝 (deriv F Z)) := fun Z =>
    (hF Z).hasDerivAt.tendsto_slope_zero.comp
      (tendsto_nhdsWithin_iff.mpr ⟨hk, Eventually.of_forall hk0⟩)
  refine le_of_tendsto (change_tendsto (G := fun m Z => (k m)⁻¹ • fwdDiff (k m) F Z) h hlim n Y).norm ?_
  filter_upwards [(by simpa using hk.abs : Tendsto (fun m => |k m|) atTop (𝓝 0)).eventually_lt_const hδ] with m hm
  have h1 : ‖Change (fwdDiff (k m) F) n ((m + 1 : ℕ) * k m) Y‖ ≤ (m + 1 : ℕ) ^ n * (C * |k m| ^ (n + 1)) := by
    refine fine_steps (k m) (m + 1) n _ _ Y fun Z hZ => ?_
    refine hC (k m) (hk0 m) hm Z (hZ.trans ?_)
    rw [habs m]
    nlinarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  rw [hmk m] at h1
  have h3 : Change (fun Z => (k m)⁻¹ • fwdDiff (k m) F Z) n h Y = (k m)⁻¹ • Change (fwdDiff (k m) F) n h Y :=
    congrFun (fwdDiff_iter_const_smul h (k m)⁻¹ (fwdDiff (k m) F) n) Y
  have hpos : 0 < |k m| := abs_pos.mpr (hk0 m)
  rw [h3, norm_smul, norm_inv, Real.norm_eq_abs]
  calc |k m|⁻¹ * ‖Change (fwdDiff (k m) F) n h Y‖
      ≤ |k m|⁻¹ * ((m + 1 : ℕ) ^ n * (C * |k m| ^ (n + 1))) := by gcongr
    _ = C * (((m + 1 : ℕ) : ℝ) * |k m|) ^ n := by rw [mul_pow, pow_succ]; field_simp
    _ = C * |h| ^ n := by rw [habs m]

/-- Order `n` of the derivative limited: order `n + 1` of `F` is limited. -/
theorem order_from_derivative {F : ℝ → E} (hF : Differentiable ℝ F) {n : ℕ} (h : OrderLimited (deriv F) n) :
    OrderLimited F (n + 1) := by
  have hd : ∀ (h : ℝ) (n : ℕ) (Y : ℝ), HasDerivAt (Change F n h) (Change (deriv F) n h Y) Y := by
    intro h n
    induction n with
    | zero => exact fun Y => (hF Y).hasDerivAt
    | succ n ih =>
      intro Y
      have h1 := ((ih (Y + h)).comp_add_const Y h).sub (ih Y)
      have h2 : ∀ G : ℝ → E, Change G (n + 1) h = fun Z => Change G n h (Z + h) - Change G n h Z :=
        fun G => Function.iterate_succ_apply' _ _ _
      rw [h2, h2]
      exact h1
  intro R
  obtain ⟨C, hC⟩ := h (R + 1)
  obtain ⟨δ, hδ, hC⟩ := eventually_step hC
  refine ⟨C, step_eventually (lt_min hδ one_pos) fun h hh hh1 Y hY => ?_⟩
  have h1 := (convex_Icc (-(R + 1)) (R + 1)).norm_image_sub_le_of_norm_hasDerivWithin_le
    (f := Change F n h) (x := Y) (y := Y + h)
    (fun Z _ => (hd h n Z).hasDerivWithinAt)
    (fun Z hZ => hC h hh (hh1.trans_le (min_le_left _ _)) Z (abs_le.mpr hZ))
    (abs_le.mp (by linarith)) (abs_le.mp ((abs_add_le Y h).trans (by linarith [min_le_right δ 1])))
  have h2 : Change F (n + 1) h Y = Change F n h (Y + h) - Change F n h Y := by
    simp only [Change, Function.iterate_succ_apply', fwdDiff]
  rw [h2, pow_succ, ← mul_assoc]
  simpa using h1

/-! ## Order by order -/

theorem differentiate_of_orders [CompleteSpace E] (n : ℕ) : ∀ F : ℝ → E,
    (∀ m : ℕ, 1 ≤ m → m ≤ n + 1 → OrderLimited F m) → ContDiff ℝ n F := by
  induction n with
  | zero => exact fun F h => contDiff_zero.mpr (no_jumps (h 1 le_rfl le_rfl))
  | succ n ih =>
    intro F h
    have hF := one_derivative (h 1 le_rfl (by omega)) (h 2 (by omega) (by omega))
    refine contDiff_succ_iff_deriv.mpr ⟨hF, fun h => absurd h (by simp), ih _ fun m h1 h2 => ?_⟩
    exact order_of_derivative hF (h (m + 1) (by omega) (by omega))

theorem order_of_differentiate (n : ℕ) : ∀ F : ℝ → E, ContDiff ℝ n F → OrderLimited F n := by
  induction n with
  | zero =>
    intro F h R
    obtain ⟨C, hC⟩ := (isCompact_Icc (a := -R) (b := R)).exists_bound_of_continuousOn h.continuous.continuousOn
    exact ⟨C, Eventually.of_forall fun h Y hY => by simpa [Change] using hC Y (abs_le.mp hY)⟩
  | succ n ih =>
    intro F h
    obtain ⟨hF, -, h1⟩ := contDiff_succ_iff_deriv.mp (by exact_mod_cast h : ContDiff ℝ ((n : WithTop ℕ∞) + 1) F)
    exact order_from_derivative hF (ih _ h1)

theorem rule_iff [CompleteSpace E] (F : ℝ → E) : ContDiff ℝ ∞ F ↔ FollowsRule F :=
  ⟨fun h n _ => order_of_differentiate n F (contDiff_infty.mp h n),
    fun h => contDiff_infty.mpr fun n => differentiate_of_orders n F fun m hm _ => h m hm⟩

/-! ## With constraints 1 and 3 -/

theorem rule_iff_whole_power [CompleteSpace E] {F : ℝ → E} {c : ℝ → ℝ} (h0 : F ≠ 0) (hF : Continuous F)
    (h : ComesOutInFront F c) : FollowsRule F ↔ ∃ p : ℕ, ∀ N : ℝ, N ≠ 0 → c N = N ^ p := by
  rw [← rule_iff]
  constructor
  · intro hs
    obtain ⟨p, U, hU, hp⟩ := powers_of_constraints h0 hs h
    refine ⟨p, fun N hN => smul_left_injective ℝ hU ?_⟩
    simpa [hp] using (h N hN 1).symm
  · rintro ⟨p, hp⟩
    have : F = fun Y : ℝ => Y ^ p • F 1 := Continuous.ext_on (dense_compl_singleton (0 : ℝ)) hF (by fun_prop)
      fun N hN => by simpa [hp N hN] using h N hN 1
    rw [this]; fun_prop

/-! ## The main theorem -/

/-- **The rule for differentiating as often as you like.** -/
theorem infinitely_differentiable [CompleteSpace E] (F : ℝ → E) :
    (ContDiff ℝ ∞ F ↔ FollowsRule F) ∧
    (∀ n : ℕ, ((∀ m : ℕ, 1 ≤ m → m ≤ n + 1 → OrderLimited F m) → ContDiff ℝ n F) ∧
      (ContDiff ℝ n F → OrderLimited F n)) ∧
    (Differentiable ℝ F → ∀ n : ℕ, OrderLimited F (n + 1) ↔ OrderLimited (deriv F) n) ∧
    (F ≠ 0 → Continuous F → ∀ c : ℝ → ℝ, ComesOutInFront F c →
      (FollowsRule F ↔ ∃ p : ℕ, ∀ N : ℝ, N ≠ 0 → c N = N ^ p)) ∧
    (FollowsRule F → (∀ G : ℝ → E, FollowsRule G → FollowsRule (fun Y => F Y + G Y)) ∧
      (∀ g : ℝ → ℝ, FollowsRule g → FollowsRule (fun Y => g Y • F Y)) ∧ FollowsRule (Integral F)) := by
  refine ⟨rule_iff F, fun n => ⟨differentiate_of_orders n F, order_of_differentiate n F⟩,
    fun hF n => ⟨order_of_derivative hF, order_from_derivative hF⟩,
    fun h0 hF c h => rule_iff_whole_power h0 hF h, fun h => ?_⟩
  have hF := (rule_iff F).mpr h
  refine ⟨fun G hG => (rule_iff _).mp (hF.add ((rule_iff G).mpr hG)),
    fun g hg => (rule_iff _).mp (((rule_iff g).mpr hg).smul hF), (rule_iff _).mp ?_⟩
  have hd : ∀ Y, HasDerivAt (Integral F) (F Y) Y := fun Y =>
    (hF.continuous.integral_hasStrictDerivAt 0 Y).hasDerivAt
  exact contDiff_infty_iff_deriv.mpr ⟨fun Y => (hd Y).differentiableAt, by rwa [funext fun Y => (hd Y).deriv]⟩

end InfinitelyDifferentiable
