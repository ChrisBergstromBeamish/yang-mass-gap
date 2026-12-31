import InfinitelyDivisibleRelationships

/-!
# Several things at once, each with its own power of N

`X = R(Y)`, and `Y` is now everything the relationship depends on: any number of things, numbers or whole
functions. The change by `N` gives each thing its own power of `N`: one may take `N`, another `N^2`,
another `N^(-1)`. `N` is any real number except 0.

A part of the relationship has the power `m` when the change by `N` multiplies it by `N^m`.

The main theorem, `own_powers`, says:

1. The set. A relationship meets the four constraints exactly when it is not 0 everywhere and `N` comes
   out in front as `N^p`, with one `p` from 1, 2, 3, ...
2. How to find the power of a part. A thing has its own power. Multiply two parts: the powers add.
   Differentiate by a thing: its power is taken away. Integrate over a thing, from 0: its power is added.
3. The test. When `X` is a sum of parts, `N` comes out in front exactly when all the parts that do not
   cancel have the same power. When it does, that power is the `p` of 1.
4. Two parts with different powers, neither of them 0 everywhere: `N` does not come out in front, with any
   factor at all. Something left over is such a part: its power is 0.
5. The law `R(Y) = 0` is kept by the change: `Y` obeys it exactly when the changed `Y` does.

Nothing in this file is taken from physics.
-/

open Filter Topology InfinitelyDivisiblyRequirement InfinitelyDivisibleRelationships

namespace InfinitelyDivisibleOwnPowers

variable {V W E ι J κ : Type} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-! ## The definitions -/

/-- Constraint 3 for several things at once. `S N` is the change by `N`. `N` comes out in front of `R` as
the factor `c(N)`, the same for every `Y`. -/
def ComesOut (S : ℝ → V → V) (R : V → E) (c : ℝ → ℝ) : Prop :=
  ∀ N : ℝ, N ≠ 0 → ∀ Y : V, R (S N Y) = c N • R Y

/-- The part `T` has the power `m`: the change by `N` multiplies it by `N^m`. -/
def HasPower (S : ℝ → V → V) (T : V → E) (m : ℤ) : Prop := ComesOut S T fun N => N ^ m

/-- The four constraints: `R` is not 0 everywhere; `N` comes out in front with one factor for every `Y`;
and from every `Y` where `R` is not 0, `X` as a relationship in the one number `N` is in the set, so it can
be differentiated as often as you like and the dividing goes on forever. -/
def MeetsFour (S : ℝ → V → V) (R : V → E) : Prop :=
  (∃ Y, R Y ≠ 0) ∧ ∃ c, ComesOut S R c ∧
    ∀ Y, R Y ≠ 0 → ∃ F ∈ TheSet E, ∀ N : ℝ, N ≠ 0 → R (S N Y) = F N

/-- Numbers `x i`, each with its own power `q i`. -/
noncomputable def moved (q : ι → ℤ) (N : ℝ) (x : ι → ℝ) : ι → ℝ := fun i => N ^ q i * x i

/-- A function of those numbers, changed: its value has the power `a`, and it is read at the place that was
moved. -/
noncomputable def zoomed (q : ι → ℤ) (a : ℤ) (N : ℝ) (f : (ι → ℝ) → E) : (ι → ℝ) → E :=
  fun x => N ^ a • f (moved q N⁻¹ x)

/-- Everything changes together: `w` by `S`, and the numbers `x i` each by its own power. -/
noncomputable def together (S : ℝ → W → W) (q : ι → ℤ) (N : ℝ) (Y : W × (ι → ℝ)) : W × (ι → ℝ) :=
  (S N Y.1, moved q N Y.2)

/-- The derivative by the thing `x i`, the others held fixed. -/
noncomputable def D [DecidableEq ι] (i : ι) (T : W × (ι → ℝ) → E) : W × (ι → ℝ) → E :=
  fun Y => deriv (fun s => T (Y.1, Function.update Y.2 i s)) (Y.2 i)

/-- The integral over the thing `x i` from 0, the others held fixed. -/
noncomputable def I [DecidableEq ι] (i : ι) (T : W × (ι → ℝ) → E) : W × (ι → ℝ) → E :=
  fun Y => ∫ s in (0 : ℝ)..Y.2 i, T (Y.1, Function.update Y.2 i s)

/-! ## The set -/

theorem meets_four_iff {S : ℝ → V → V} {R : V → E} (h1 : ∀ Y, R (S 1 Y) = R Y) :
    MeetsFour S R ↔ (∃ Y, R Y ≠ 0) ∧ ∃ p : ℕ, p ≠ 0 ∧ HasPower S R p := by
  constructor
  · rintro ⟨⟨Y, hY⟩, c, hc, hset⟩
    obtain ⟨F, hF, hN⟩ := hset Y hY
    obtain ⟨p, hp, U, -, hU⟩ := (mem_iff F).mp hF
    refine ⟨⟨Y, hY⟩, p, hp, fun N hN0 Z => ?_⟩
    have h2 : U = R Y := by simpa [hU, h1] using (hN 1 one_ne_zero).symm
    have h3 : c N = N ^ p := smul_left_injective ℝ hY (by
      show c N • R Y = N ^ p • R Y
      rw [← hc N hN0 Y, hN N hN0, hU, h2])
    simp only [hc N hN0 Z, h3, zpow_natCast]
  · rintro ⟨h0, p, hp, hR⟩
    refine ⟨h0, _, hR, fun Y hY => ⟨fun N => N ^ p • R Y, ?_, fun N hN => by simpa using hR N hN Y⟩⟩
    exact (mem_iff _).mpr ⟨p, hp, R Y, hY, fun _ => rfl⟩

/-! ## The power of a part -/

theorem moved_back (q : ι → ℤ) {N : ℝ} (hN : N ≠ 0) (x : ι → ℝ) : moved q N⁻¹ (moved q N x) = x := by
  funext i
  simp only [moved, inv_zpow]
  exact inv_mul_cancel_left₀ (zpow_ne_zero _ hN) _

theorem power_of_number (S : ℝ → W → W) (q : ι → ℤ) (i : ι) :
    HasPower (together S q) (fun Y : W × (ι → ℝ) => Y.2 i) (q i) := fun _ _ _ => rfl

theorem power_of_value (q : ι → ℤ) (a : κ → ℤ) (k : κ) :
    HasPower (together (fun N (f : κ → (ι → ℝ) → E) j => zoomed q (a j) N (f j)) q)
      (fun Y => Y.1 k Y.2) (a k) := fun N hN Y => by
  simp only [together, zoomed, moved_back q hN]

theorem power_of_product {S : ℝ → V → V} {g : V → ℝ} {T : V → E} {k m : ℤ} (hg : HasPower S g k)
    (hT : HasPower S T m) : HasPower S (fun Y => g Y • T Y) (k + m) := fun N hN Y => by
  simp only [hg N hN Y, hT N hN Y, zpow_add₀ hN, smul_smul, smul_eq_mul]
  congr 1; ring

theorem update_moved [DecidableEq ι] (q : ι → ℤ) (N : ℝ) (x : ι → ℝ) (i : ι) (s : ℝ) :
    Function.update (moved q N x) i (N ^ q i * s) = moved q N (Function.update x i s) := by
  funext j
  by_cases hj : j = i
  · subst hj; simp [moved]
  · simp [moved, hj]

theorem power_of_derivative [DecidableEq ι] {S : ℝ → W → W} {q : ι → ℤ} {T : W × (ι → ℝ) → E} {m : ℤ}
    (hT : HasPower (together S q) T m) (i : ι) : HasPower (together S q) (D i T) (m - q i) := by
  intro N hN Y
  have ha : N ^ q i ≠ 0 := zpow_ne_zero _ hN
  have h1 := deriv_comp_mul_left (N ^ q i)
    (fun s => T (S N Y.1, Function.update (moved q N Y.2) i s)) (Y.2 i)
  have h2 : (fun s => T (S N Y.1, Function.update (moved q N Y.2) i (N ^ q i * s))) =
      N ^ m • fun s => T (Y.1, Function.update Y.2 i s) := by
    funext s
    rw [update_moved]
    exact hT N hN (Y.1, Function.update Y.2 i s)
  rw [h2, deriv_const_smul_field] at h1
  show deriv (fun s => T (S N Y.1, Function.update (moved q N Y.2) i s)) (N ^ q i * Y.2 i) =
    N ^ (m - q i) • D i T Y
  rw [← inv_smul_smul₀ ha (deriv _ (N ^ q i * Y.2 i)), ← h1, smul_smul, zpow_sub₀ hN, div_eq_inv_mul]
  rfl

theorem power_of_integral [DecidableEq ι] {S : ℝ → W → W} {q : ι → ℤ} {T : W × (ι → ℝ) → E} {m : ℤ}
    (hT : HasPower (together S q) T m) (i : ι) : HasPower (together S q) (I i T) (m + q i) := by
  intro N hN Y
  have h1 := intervalIntegral.smul_integral_comp_mul_left (a := 0) (b := Y.2 i)
    (fun s => T (S N Y.1, Function.update (moved q N Y.2) i s)) (N ^ q i)
  have h2 : ∀ s, T (S N Y.1, Function.update (moved q N Y.2) i (N ^ q i * s)) =
      N ^ m • T (Y.1, Function.update Y.2 i s) := fun s => by
    rw [update_moved]
    exact hT N hN (Y.1, Function.update Y.2 i s)
  simp only [h2, mul_zero, intervalIntegral.integral_smul] at h1
  show ∫ s in (0 : ℝ)..N ^ q i * Y.2 i, T (S N Y.1, Function.update (moved q N Y.2) i s) =
    N ^ (m + q i) • I i T Y
  rw [← h1, smul_smul, zpow_add₀ hN, mul_comm]
  rfl

/-! ## The test for a sum of parts -/

/-- Change by 2 again and again: parts with different powers grow apart, so they cannot cancel. -/
theorem no_cancelling (S : ℝ → V → V) (K : Finset ℤ) (G : ℤ → V → E)
    (hG : ∀ k ∈ K, ∀ Y, G k (S 2 Y) = (2 : ℝ) ^ k • G k Y) (h : ∑ k ∈ K, G k = 0) : ∀ k ∈ K, G k = 0 := by
  have h2 : Function.Injective fun k : ℤ => (2 : ℝ) ^ k := zpow_right_injective₀ two_pos (by norm_num)
  have hind := (Module.End.eigenspaces_iSupIndep (LinearMap.funLeft ℝ E (S 2))).comp h2
  exact (iSupIndep_iff_finsetSum_eq_zero_imp_eq_zero _).mp hind K G
    (fun k hk => Module.End.mem_eigenspace_iff.mpr (funext (hG k hk))) h

/-- If the change by 2 only multiplies the sum by a number `b`, the parts with any power `k` for which `2^k`
is not `b` cancel among themselves. -/
theorem other_powers_cancel {S : ℝ → V → V} {s : Finset J} {T : J → V → E} {m : J → ℤ}
    (hT : ∀ j ∈ s, HasPower S (T j) (m j)) {b : ℝ}
    (h : ∀ Y, ∑ j ∈ s, T j (S 2 Y) = b • ∑ j ∈ s, T j Y) {k : ℤ} (hk : (2 : ℝ) ^ k ≠ b) (Y : V) :
    ∑ j ∈ s with m j = k, T j Y = 0 := by
  classical
  let G : ℤ → V → E := fun k Y => ∑ j ∈ s with m j = k, T j Y
  have hG : ∀ k Y, G k (S 2 Y) = (2 : ℝ) ^ k • G k Y := fun k Y => by
    simp only [G, Finset.smul_sum]
    refine Finset.sum_congr rfl fun j hj => ?_
    obtain ⟨hj1, rfl⟩ := Finset.mem_filter.mp hj
    exact hT j hj1 2 two_ne_zero Y
  have hsum : ∀ Y, ∑ k ∈ s.image m, G k Y = ∑ j ∈ s, T j Y := fun Y =>
    Finset.sum_fiberwise_of_maps_to (fun j hj => Finset.mem_image_of_mem m hj) fun j => T j Y
  by_cases hkK : k ∈ s.image m
  · have h1 := no_cancelling S (s.image m) (fun k => ((2 : ℝ) ^ k - b) • G k)
      (fun k _ Y => by rw [Pi.smul_apply, Pi.smul_apply, hG]; exact smul_comm _ _ _) (by
        funext Y
        have h1 : ∀ k, (((2 : ℝ) ^ k - b) • G k) Y = G k (S 2 Y) - b • G k Y := fun k => by
          rw [Pi.smul_apply, sub_smul, hG]
        simp only [Finset.sum_apply, h1, Finset.sum_sub_distrib, ← Finset.smul_sum, hsum, h, sub_self,
          Pi.zero_apply]) k hkK
    exact (smul_eq_zero.mp (congrFun h1 Y)).resolve_left (sub_ne_zero.mpr hk)
  · refine Finset.sum_eq_zero fun j hj => absurd ?_ hkK
    obtain ⟨hj1, rfl⟩ := Finset.mem_filter.mp hj
    exact Finset.mem_image_of_mem m hj1

theorem power_two_injective {k p : ℤ} (h : k ≠ p) : (2 : ℝ) ^ k ≠ 2 ^ p :=
  (zpow_right_injective₀ two_pos (by norm_num)).ne h

theorem sum_power_iff {S : ℝ → V → V} {s : Finset J} {T : J → V → E} {m : J → ℤ}
    (hT : ∀ j ∈ s, HasPower S (T j) (m j)) (p : ℤ) :
    HasPower S (fun Y => ∑ j ∈ s, T j Y) p ↔ ∀ k : ℤ, k ≠ p → ∀ Y, ∑ j ∈ s with m j = k, T j Y = 0 := by
  classical
  constructor
  · exact fun h k hk Y => other_powers_cancel hT (h 2 two_ne_zero) (power_two_injective hk) Y
  · intro h
    have hR : ∀ Y, ∑ j ∈ s, T j Y = ∑ j ∈ s with m j = p, T j Y := fun Y => by
      rw [← Finset.sum_fiberwise_of_maps_to (t := insert p (s.image m))
        (fun j hj => Finset.mem_insert_of_mem (Finset.mem_image_of_mem m hj)) fun j => T j Y]
      exact Finset.sum_eq_single p (fun k _ hk => h k hk Y) fun hp => absurd (Finset.mem_insert_self _ _) hp
    intro N hN Y
    simp only [hR, Finset.smul_sum]
    refine Finset.sum_congr rfl fun j hj => ?_
    obtain ⟨hj1, rfl⟩ := Finset.mem_filter.mp hj
    exact hT j hj1 N hN Y

theorem sum_comes_out_iff {S : ℝ → V → V} {s : Finset J} {T : J → V → E} {m : J → ℤ}
    (hT : ∀ j ∈ s, HasPower S (T j) (m j)) :
    (∃ c, ComesOut S (fun Y => ∑ j ∈ s, T j Y) c) ↔
      ∃ p : ℤ, ∀ k : ℤ, k ≠ p → ∀ Y, ∑ j ∈ s with m j = k, T j Y = 0 := by
  constructor
  · rintro ⟨c, hc⟩
    by_cases h : ∃ p : ℤ, (2 : ℝ) ^ p = c 2
    · obtain ⟨p, hp⟩ := h
      exact ⟨p, fun k hk Y => other_powers_cancel hT (hc 2 two_ne_zero) (hp ▸ power_two_injective hk) Y⟩
    · exact ⟨0, fun k _ Y => other_powers_cancel hT (hc 2 two_ne_zero) (fun hk => h ⟨k, hk⟩) Y⟩
  · exact fun ⟨p, hp⟩ => ⟨_, (sum_power_iff hT p).mpr hp⟩

theorem sum_meets_four_iff {S : ℝ → V → V} {s : Finset J} {T : J → V → E} {m : J → ℤ}
    (hT : ∀ j ∈ s, HasPower S (T j) (m j)) :
    MeetsFour S (fun Y => ∑ j ∈ s, T j Y) ↔ (∃ Y, ∑ j ∈ s, T j Y ≠ 0) ∧
      ∃ p : ℕ, p ≠ 0 ∧ ∀ k : ℤ, k ≠ p → ∀ Y, ∑ j ∈ s with m j = k, T j Y = 0 := by
  have h1 : ∀ Y, ∑ j ∈ s, T j (S 1 Y) = ∑ j ∈ s, T j Y := fun Y =>
    Finset.sum_congr rfl fun j hj => by simpa using hT j hj 1 one_ne_zero Y
  refine (meets_four_iff (R := fun Y => ∑ j ∈ s, T j Y) h1).trans ?_
  simp only [sum_power_iff hT]

/-- Two parts with different powers, neither of them 0 everywhere: no factor at all comes out. -/
theorem two_powers {S : ℝ → V → V} {T B : V → E} {k m : ℤ} (hkm : k ≠ m) (hT : HasPower S T k)
    (hB : HasPower S B m) (hT0 : ∃ Y, T Y ≠ 0) (hB0 : ∃ Y, B Y ≠ 0) :
    ¬ ∃ c, ComesOut S (fun Y => T Y + B Y) c := by
  rintro ⟨c, hc⟩
  have hP : ∀ j ∈ (Finset.univ : Finset Bool), HasPower S (bif j then T else B) (bif j then k else m) := by
    rintro (_ | _) _
    exacts [hB, hT]
  have h2 : ∀ Y, ∑ j : Bool, (bif j then T else B) (S 2 Y) = c 2 • ∑ j : Bool, (bif j then T else B) Y := by
    simpa using hc 2 two_ne_zero
  by_cases hk : (2 : ℝ) ^ k = c 2
  · obtain ⟨Y, hY⟩ := hB0
    have := other_powers_cancel hP h2 (hk ▸ power_two_injective hkm.symm) Y
    exact hY (by simpa [Finset.sum_filter, hkm] using this)
  · obtain ⟨Y, hY⟩ := hT0
    have := other_powers_cancel hP h2 hk Y
    exact hY (by simpa [Finset.sum_filter, hkm.symm] using this)

/-- The law `R(Y) = 0` is kept by the change. -/
theorem law_kept {S : ℝ → V → V} {R : V → E} {m : ℤ} (h : HasPower S R m) {N : ℝ} (hN : N ≠ 0) (Y : V) :
    R (S N Y) = 0 ↔ R Y = 0 := by
  rw [h N hN Y, smul_eq_zero_iff_right (zpow_ne_zero m hN)]

/-! ## The main theorem -/

/-- **Several things at once, each with its own power of `N`.** -/
theorem own_powers [DecidableEq ι] (S : ℝ → V → V) (S' : ℝ → W → W) (q : ι → ℤ) :
    (∀ R : V → E, (∀ Y, R (S 1 Y) = R Y) →
      (MeetsFour S R ↔ (∃ Y, R Y ≠ 0) ∧ ∃ p : ℕ, p ≠ 0 ∧ HasPower S R p)) ∧
    ((∀ i : ι, HasPower (together S' q) (fun Y => Y.2 i) (q i)) ∧
      (∀ (a : κ → ℤ) (k : κ),
        HasPower (together (fun N (f : κ → (ι → ℝ) → E) j => zoomed q (a j) N (f j)) q)
          (fun Y => Y.1 k Y.2) (a k)) ∧
      (∀ (g : V → ℝ) (T : V → E) (k m : ℤ), HasPower S g k → HasPower S T m →
        HasPower S (fun Y => g Y • T Y) (k + m)) ∧
      (∀ (T : W × (ι → ℝ) → E) (m : ℤ), HasPower (together S' q) T m → ∀ i : ι,
        HasPower (together S' q) (D i T) (m - q i) ∧ HasPower (together S' q) (I i T) (m + q i))) ∧
    (∀ (s : Finset J) (T : J → V → E) (m : J → ℤ), (∀ j ∈ s, HasPower S (T j) (m j)) →
      ((∃ c, ComesOut S (fun Y => ∑ j ∈ s, T j Y) c) ↔
        ∃ p : ℤ, ∀ k : ℤ, k ≠ p → ∀ Y, ∑ j ∈ s with m j = k, T j Y = 0) ∧
      (MeetsFour S (fun Y => ∑ j ∈ s, T j Y) ↔ (∃ Y, ∑ j ∈ s, T j Y ≠ 0) ∧
        ∃ p : ℕ, p ≠ 0 ∧ ∀ k : ℤ, k ≠ p → ∀ Y, ∑ j ∈ s with m j = k, T j Y = 0)) ∧
    (∀ (T B : V → E) (k m : ℤ), k ≠ m → HasPower S T k → HasPower S B m → (∃ Y, T Y ≠ 0) → (∃ Y, B Y ≠ 0) →
      ¬ ∃ c, ComesOut S (fun Y => T Y + B Y) c) ∧
    (∀ (R : V → E) (m : ℤ), HasPower S R m → ∀ N : ℝ, N ≠ 0 → ∀ Y, R (S N Y) = 0 ↔ R Y = 0) :=
  ⟨fun _ h1 => meets_four_iff h1,
    ⟨power_of_number S' q, power_of_value q, fun _ _ _ _ => power_of_product,
      fun _ _ hT i => ⟨power_of_derivative hT i, power_of_integral hT i⟩⟩,
    fun _ _ _ hT => ⟨sum_comes_out_iff hT, sum_meets_four_iff hT⟩,
    fun _ _ _ _ h hT hB => two_powers h hT hB,
    fun _ _ h _ hN => law_kept h hN⟩

end InfinitelyDivisibleOwnPowers
