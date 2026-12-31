import InfinitelyDivisiblyRequirement

/-!
# The set of infinitely divisible relationships

`X = F(Y)`, `N` is any real number except 0. The set is found from four constraints:

1. There is something to divide: `F` is not 0 everywhere.
2. `F` can be differentiated as many times as you like.
3. `N` comes out in front: `F(N Y) = c(N) F(Y)`, where the factor `c(N)` does not depend on `Y`.
   Nothing more is asked of `c`.
4. The dividing goes on forever.

The main theorem, `infinitely_divisible_relationships`, says:

* The set is exactly `X = Y^p U`, with `U ≠ 0` and `p` one of 1, 2, 3, ... So the factor is `N^p`.
* Differentiate or integrate both sides of constraint 3 as often as you like: it still holds. Each
  derivative takes one `N` away from the factor and each integral, taken from 0, adds one.
* The integral of a member is a member. The derivative of a member is a member too, unless the member
  is the same at every `N`, `X = U Y`: its derivative is `U` alone, which is left over.
* The members that are the same at every `N` are `X = U Y`.
* If a relationship and its derivative are both the same at every `N`, with the factor `N` each time,
  then `X` is 0 everywhere. So the factor has to move by one `N` at each step.

Nothing in this file is taken from physics.
-/

open Filter Topology InfinitelyDivisiblyRequirement
open scoped ContDiff

namespace InfinitelyDivisibleRelationships

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-! ## The definitions -/

/-- Constraint 3. `N` comes out in front as the factor `c(N)`. -/
def ComesOutInFront (F : ℝ → E) (c : ℝ → ℝ) : Prop :=
  ∀ N : ℝ, N ≠ 0 → ∀ Y : ℝ, F (N * Y) = c N • F Y

/-- The set, by its four constraints. -/
def TheSet (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] : Set (ℝ → E) :=
  {F | F ≠ 0 ∧ ContDiff ℝ ∞ F ∧ (∃ c, ComesOutInFront F c) ∧ DividesForever F}

/-- The integral of `F` from 0 to `Y`. -/
noncomputable def Integral (F : ℝ → E) : ℝ → E := fun Y => ∫ y in (0 : ℝ)..Y, F y

/-! ## Differentiate and integrate both sides -/

theorem derivatives {F : ℝ → E} {c : ℝ → ℝ} (hF : ContDiff ℝ ∞ F) (h : ComesOutInFront F c) (n : ℕ)
    {N : ℝ} (hN : N ≠ 0) (Y : ℝ) :
    N ^ n • iteratedDeriv n F (N * Y) = c N • iteratedDeriv n F Y := by
  have h1 := congrFun (iteratedDeriv_comp_const_smul (hF.of_le (by exact_mod_cast le_top)) N (n := n)) Y
  have h2 : (fun x => F (N * x)) = c N • F := funext fun x => h N hN x
  rw [h2, iteratedDeriv_const_smul_field] at h1
  exact h1.symm

theorem integral_once {F : ℝ → E} {c : ℝ → ℝ} (h : ComesOutInFront F c) :
    ComesOutInFront (Integral F) (fun N => N * c N) := by
  intro N hN Y
  have h1 := intervalIntegral.smul_integral_comp_mul_left (a := 0) (b := Y) F N
  simp only [mul_zero, h N hN, intervalIntegral.integral_smul] at h1
  simp only [Integral, ← h1, mul_smul]

theorem integrals {F : ℝ → E} {c : ℝ → ℝ} (h : ComesOutInFront F c) (n : ℕ) :
    ComesOutInFront (Integral^[n] F) (fun N => N ^ n * c N) := by
  induction n with
  | zero => simpa using h
  | succ n ih =>
    rw [Function.iterate_succ_apply']
    have h1 := integral_once ih
    intro N hN Y
    rw [h1 N hN Y]
    ring_nf

/-! ## The constraints give whole powers and nothing else -/

/-- After enough derivatives nothing is left. -/
theorem some_derivative_zero {F : ℝ → E} {c : ℝ → ℝ} (hF : ContDiff ℝ ∞ F) (h : ComesOutInFront F c)
    (h1 : F 1 ≠ 0) : ∃ n : ℕ, iteratedDeriv n F = 0 := by
  have hc : c 2⁻¹ ≠ 0 := by
    intro h0
    have := h 2⁻¹ (by norm_num) 2
    rw [h0, zero_smul, inv_mul_cancel₀ two_ne_zero] at this
    exact h1 this
  obtain ⟨n, hn⟩ := pow_unbounded_of_one_lt |c 2⁻¹|⁻¹ (one_lt_two (α := ℝ))
  refine ⟨n, funext fun Y => ?_⟩
  set r : ℝ := 2 ^ n * c 2⁻¹ with hr
  have hr1 : 1 < |r| := by
    rw [hr, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 ^ n)]
    calc (1 : ℝ) = |c 2⁻¹|⁻¹ * |c 2⁻¹| := (inv_mul_cancel₀ (abs_ne_zero.mpr hc)).symm
      _ < 2 ^ n * |c 2⁻¹| := by gcongr
  have hstep : ∀ Z : ℝ, iteratedDeriv n F (2⁻¹ * Z) = r • iteratedDeriv n F Z := fun Z => by
    have := congrArg (fun v => (2 : ℝ) ^ n • v) (derivatives hF h n (by norm_num : (2 : ℝ)⁻¹ ≠ 0) Z)
    simpa [smul_smul, ← mul_pow, hr] using this
  have hk : ∀ k : ℕ, iteratedDeriv n F (Y / 2 ^ k) = r ^ k • iteratedDeriv n F Y := fun k => by
    induction k with
    | zero => simp
    | succ k ih =>
      rw [show Y / 2 ^ (k + 1) = 2⁻¹ * (Y / 2 ^ k) by ring, hstep, ih, smul_smul, pow_succ']
  by_contra hY
  have hlim : Tendsto (fun k : ℕ => Y / (2 : ℝ) ^ k) atTop (𝓝 0) := by
    simpa [div_eq_mul_inv] using
      (tendsto_pow_atTop_nhds_zero_of_lt_one (by norm_num : (0 : ℝ) ≤ 2⁻¹) (by norm_num)).const_mul Y
  have h2 := (((hF.continuous_iteratedDeriv n (by exact_mod_cast le_top)).tendsto 0).comp hlim).norm
  have h3 : Tendsto (fun k : ℕ => |r| ^ k * ‖iteratedDeriv n F Y‖) atTop atTop :=
    (tendsto_pow_atTop_atTop_of_one_lt hr1).atTop_mul_const (norm_pos_iff.mpr hY)
  refine not_tendsto_atTop_of_tendsto_nhds h2 (h3.congr fun k => ?_)
  simp [hk, norm_smul]

theorem powers_of_constraints {F : ℝ → E} {c : ℝ → ℝ} (h0 : F ≠ 0) (hF : ContDiff ℝ ∞ F)
    (h : ComesOutInFront F c) : ∃ p : ℕ, ∃ U : E, U ≠ 0 ∧ ∀ Y : ℝ, F Y = Y ^ p • U := by
  have hdense : Dense ({0}ᶜ : Set ℝ) := dense_compl_singleton 0
  have h1 : F 1 ≠ 0 := by
    intro h1
    refine h0 (Continuous.ext_on hdense hF.continuous continuous_const fun N hN => ?_)
    simpa [h1] using h N hN 1
  have hex := some_derivative_zero hF h h1
  classical
  obtain ⟨p, hp⟩ : ∃ p, Nat.find hex = p + 1 := Nat.exists_eq_succ_of_ne_zero fun hz =>
    h0 (by simpa [hz] using Nat.find_spec hex)
  have hzero : iteratedDeriv (p + 1) F = 0 := hp ▸ Nat.find_spec hex
  have hne : iteratedDeriv p F ≠ 0 := Nat.find_min hex (by omega)
  have hconst : ∀ x y, iteratedDeriv p F x = iteratedDeriv p F y :=
    is_const_of_deriv_eq_zero (hF.differentiable_iteratedDeriv p (by exact_mod_cast WithTop.coe_lt_top p))
      fun x => by rw [← iteratedDeriv_succ, hzero]; rfl
  have hK : iteratedDeriv p F 1 ≠ 0 := fun hK => hne (funext fun x => (hconst x 1).trans hK)
  have hc : ∀ N : ℝ, N ≠ 0 → c N = N ^ p := fun N hN => by
    have := derivatives hF h p hN 1
    rw [hconst (N * 1) 1] at this
    exact (smul_left_injective ℝ hK this).symm
  refine ⟨p, F 1, h1, fun Y => ?_⟩
  have hcont : Continuous fun Y : ℝ => Y ^ p • F 1 := by fun_prop
  refine congrFun (Continuous.ext_on hdense hF.continuous hcont fun N hN => ?_) Y
  simpa [hc N hN] using h N hN 1

theorem mem_iff (F : ℝ → E) :
    F ∈ TheSet E ↔ ∃ p : ℕ, p ≠ 0 ∧ ∃ U : E, U ≠ 0 ∧ ∀ Y : ℝ, F Y = Y ^ p • U := by
  constructor
  · rintro ⟨h0, hF, ⟨c, hc⟩, hd⟩
    obtain ⟨p, U, hU, h⟩ := powers_of_constraints h0 hF hc
    obtain rfl : F = fun Y => Y ^ p • U := funext h
    exact ⟨p, (power_divides_forever hU p).mp hd, U, hU, fun _ => rfl⟩
  · rintro ⟨p, hp, U, hU, h⟩
    obtain rfl : F = fun Y => Y ^ p • U := funext h
    refine ⟨fun h0 => hU (by simpa using congrFun h0 1), by fun_prop,
      ⟨fun N => N ^ p, fun N _ Y => by simp only [mul_pow, mul_smul]⟩, (power_divides_forever hU p).mpr hp⟩

/-! ## Inside the set -/

theorem integral_mem [CompleteSpace E] {F : ℝ → E} (h : F ∈ TheSet E) : Integral F ∈ TheSet E := by
  obtain ⟨p, -, U, hU, hF⟩ := (mem_iff F).mp h
  have hp : ((p : ℝ) + 1)⁻¹ ≠ 0 := inv_ne_zero (by positivity)
  refine (mem_iff _).mpr ⟨p + 1, by omega, ((p : ℝ) + 1)⁻¹ • U, smul_ne_zero hp hU, fun Y => ?_⟩
  simp only [Integral, hF]
  rw [intervalIntegral.integral_smul_const, integral_pow, smul_smul]
  simp [div_eq_mul_inv]

theorem deriv_mem_iff {F : ℝ → E} (h : F ∈ TheSet E) : deriv F ∈ TheSet E ↔ ¬ SameAtEveryN F := by
  obtain ⟨p, hp, U, hU, hF⟩ := (mem_iff F).mp h
  obtain ⟨q, rfl⟩ := Nat.exists_eq_succ_of_ne_zero hp
  obtain rfl : F = fun Y => Y ^ (q + 1) • U := funext hF
  have hq : ((q : ℝ) + 1) ≠ 0 := by positivity
  have hV : ((q : ℝ) + 1) • U ≠ 0 := smul_ne_zero hq hU
  have hd : deriv (fun Y : ℝ => Y ^ (q + 1) • U) = fun Y => Y ^ q • (((q : ℝ) + 1) • U) := by
    funext Y
    have := ((hasDerivAt_pow (q + 1) Y).smul_const U).deriv
    simpa [smul_smul, mul_comm] using this
  rw [hd, power_same_iff hU (q + 1)]
  constructor
  · rintro ⟨-, -, -, hf⟩ h1
    exact (power_divides_forever hV q).mp hf (by omega)
  · intro h1
    exact (mem_iff _).mpr ⟨q, by omega, _, hV, fun _ => rfl⟩

theorem same_and_mem_iff (F : ℝ → E) :
    (F ∈ TheSet E ∧ SameAtEveryN F) ↔ ∃ U : E, U ≠ 0 ∧ ∀ Y : ℝ, F Y = Y • U := by
  constructor
  · rintro ⟨h, hs⟩
    obtain ⟨p, -, U, hU, hF⟩ := (mem_iff F).mp h
    obtain rfl : F = fun Y => Y ^ p • U := funext hF
    obtain rfl := (power_same_iff hU p).mp hs
    exact ⟨U, hU, fun Y => by simp⟩
  · rintro ⟨U, hU, hF⟩
    have hF1 : ∀ Y : ℝ, F Y = Y ^ 1 • U := fun Y => by simp [hF]
    refine ⟨(mem_iff F).mpr ⟨1, one_ne_zero, U, hU, hF1⟩, ?_⟩
    obtain rfl : F = fun Y => Y ^ 1 • U := funext hF1
    exact (power_same_iff hU 1).mpr rfl

theorem both_same_zero {F : ℝ → E} (h : SameAtEveryN F) (hd : SameAtEveryN (deriv F)) (Y : ℝ) :
    F Y = 0 := by
  obtain ⟨U, hU, -⟩ := (same_iff_ratio F).mp h
  obtain rfl : F = fun Y => Y • U := funext hU
  have h1 : deriv (fun Y : ℝ => Y • U) = fun _ => U := by
    funext Z; simpa using ((hasDerivAt_id Z).smul_const U).deriv
  rw [h1] at hd
  have h2 : U = 0 := by
    by_contra hU0
    exact not_forever hU0 (tendsto_const_nhds) (divides_forever hd)
  simp [h2]

/-! ## The main theorem -/

/-- **The set of infinitely divisible relationships.** -/
theorem infinitely_divisible_relationships [CompleteSpace E] (F : ℝ → E) :
    (F ∈ TheSet E ↔ ∃ p : ℕ, p ≠ 0 ∧ ∃ U : E, U ≠ 0 ∧ ∀ Y : ℝ, F Y = Y ^ p • U) ∧
    (∀ c : ℝ → ℝ, ContDiff ℝ ∞ F → ComesOutInFront F c → ∀ n : ℕ, ∀ N : ℝ, N ≠ 0 → ∀ Y : ℝ,
      N ^ n • iteratedDeriv n F (N * Y) = c N • iteratedDeriv n F Y ∧
      (Integral^[n] F) (N * Y) = (N ^ n * c N) • (Integral^[n] F) Y) ∧
    (F ∈ TheSet E → Integral F ∈ TheSet E ∧ (deriv F ∈ TheSet E ↔ ¬ SameAtEveryN F)) ∧
    ((F ∈ TheSet E ∧ SameAtEveryN F) ↔ ∃ U : E, U ≠ 0 ∧ ∀ Y : ℝ, F Y = Y • U) ∧
    (SameAtEveryN F → SameAtEveryN (deriv F) → ∀ Y : ℝ, F Y = 0) :=
  ⟨mem_iff F,
    fun _ hF hc n _ hN Y => ⟨derivatives hF hc n hN Y, integrals hc n _ hN Y⟩,
    fun h => ⟨integral_mem h, deriv_mem_iff h⟩,
    same_and_mem_iff F,
    both_same_zero⟩

end InfinitelyDivisibleRelationships
