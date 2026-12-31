import Mathlib

/-!
# The missing law, from the energy balance and a top speed

Four amounts change with the time `t`: `K` (twice the energy), `E` (the total squared spin), `D` (one level finer than
`E`) and `S` (the stretching). Two exact balances hold, `K' = -2νE` and `E' = -2νD + 2S`. The top speed `C` comes in at
one place only: the stretching is at most `C √(E D)`. The main theorem, `the_missing_law`, says:

1. `E + (C²/4ν²) K` never goes up.
2. So `E` never passes `E(0) + (C²/4ν²) K(0)`, at any time.
3. The total of `E²` over the time never passes `(E(0) + (C²/4ν²) K(0)) K(0)/(2ν)`, however long the time is.

The second theorem, `from_any_moment_on`, needs only `K(0)` of the start: from any moment `δ > 0` on, the total of `E²`
never passes `(K(0)²/4ν²) (1/δ + C²/(2ν))`.

That a flow with top speed `C` meets the hypothesis on `S` is on paper. So are the two balances.
-/

open Set

namespace TheMissingLaw

/-- An amount whose rate of change is never above 0 never goes up. -/
theorem never_goes_up {a T : ℝ} {x x' : ℝ → ℝ} (hx : ∀ t ∈ Ico a T, HasDerivAt x (x' t) t)
    (h : ∀ t ∈ Ico a T, x' t ≤ 0) : AntitoneOn x (Ico a T) := by
  refine antitoneOn_of_deriv_nonpos (convex_Ico a T) (fun t ht => (hx t ht).continuousAt.continuousWithinAt)
    (fun t ht => (hx t (interior_subset ht)).differentiableAt.differentiableWithinAt) fun t ht => ?_
  rw [(hx t (interior_subset ht)).deriv]
  exact h t (interior_subset ht)

/-- Friction against stretching: with a top speed `C`, what stretching adds beyond friction is at most `C²E/(2ν)`. -/
theorem stretching_against_friction {ν C e d s : ℝ} (hν : 0 < ν) (he : 0 ≤ e) (hd : 0 ≤ d) (hs : s ≤ C * √(e * d)) :
    -2 * ν * d + 2 * s ≤ C ^ 2 / (2 * ν) * e := by
  rw [Real.sqrt_mul he] at hs
  have h1 : 0 ≤ (2 * ν * √d - C * √e) ^ 2 / (2 * ν) := by positivity
  have h2 : (2 * ν * √d - C * √e) ^ 2 / (2 * ν)
      = 2 * ν * √d ^ 2 - 2 * (C * (√e * √d)) + C ^ 2 / (2 * ν) * √e ^ 2 := by
    field_simp
    ring
  rw [h2, Real.sq_sqrt he, Real.sq_sqrt hd] at h1
  linarith

/-- **The missing law.** The energy balance and a top speed limit the total of `E²` over all time. -/
theorem the_missing_law {ν C T : ℝ} (hν : 0 < ν) {K E D S Q : ℝ → ℝ} (hK0 : ∀ t ∈ Ico 0 T, 0 ≤ K t)
    (hE0 : ∀ t ∈ Ico 0 T, 0 ≤ E t) (hD0 : ∀ t ∈ Ico 0 T, 0 ≤ D t)
    (hK : ∀ t ∈ Ico 0 T, HasDerivAt K (-2 * ν * E t) t)
    (hE : ∀ t ∈ Ico 0 T, HasDerivAt E (-2 * ν * D t + 2 * S t) t)
    (hS : ∀ t ∈ Ico 0 T, S t ≤ C * √(E t * D t))
    (hQ : ∀ t ∈ Ico 0 T, HasDerivAt Q (E t ^ 2) t) (hQ0 : Q 0 = 0) :
    AntitoneOn (fun t => E t + C ^ 2 / (4 * ν ^ 2) * K t) (Ico 0 T) ∧
    (∀ t ∈ Ico 0 T, E t ≤ E 0 + C ^ 2 / (4 * ν ^ 2) * K 0) ∧
    ∀ t ∈ Ico 0 T, Q t ≤ (E 0 + C ^ 2 / (4 * ν ^ 2) * K 0) * (K 0 / (2 * ν)) := by
  have h1 : AntitoneOn (fun t => E t + C ^ 2 / (4 * ν ^ 2) * K t) (Ico 0 T) :=
    never_goes_up (fun t ht => (hE t ht).add ((hK t ht).const_mul (C ^ 2 / (4 * ν ^ 2)))) fun t ht => by
      have h := stretching_against_friction hν (hE0 t ht) (hD0 t ht) (hS t ht)
      have h' : C ^ 2 / (4 * ν ^ 2) * (-2 * ν * E t) = -(C ^ 2 / (2 * ν) * E t) := by
        field_simp
        ring
      linarith
  have h2 : ∀ t ∈ Ico 0 T, E t ≤ E 0 + C ^ 2 / (4 * ν ^ 2) * K 0 := fun t ht => by
    have h := h1 ⟨le_rfl, ht.1.trans_lt ht.2⟩ ht ht.1
    have h' : 0 ≤ C ^ 2 / (4 * ν ^ 2) * K t := mul_nonneg (by positivity) (hK0 t ht)
    simp only at h
    linarith
  refine ⟨h1, h2, fun t ht => ?_⟩
  have h0 : (0 : ℝ) ∈ Ico 0 T := ⟨le_rfl, ht.1.trans_lt ht.2⟩
  set M := E 0 + C ^ 2 / (4 * ν ^ 2) * K 0 with hM
  have h3 : AntitoneOn (fun t => Q t + M / (2 * ν) * K t) (Ico 0 T) :=
    never_goes_up (fun t ht => (hQ t ht).add ((hK t ht).const_mul (M / (2 * ν)))) fun t ht => by
      have h' : M / (2 * ν) * (-2 * ν * E t) = -(M * E t) := by
        field_simp
      nlinarith [mul_le_mul_of_nonneg_right (h2 t ht) (hE0 t ht)]
  have h4 := h3 h0 ht ht.1
  have hM0 : 0 ≤ M := (hE0 0 h0).trans (h2 0 h0)
  have h5 : 0 ≤ M / (2 * ν) * K t := mul_nonneg (by positivity) (hK0 t ht)
  simp only [hQ0, zero_add] at h4
  calc Q t ≤ M / (2 * ν) * K 0 := by linarith
    _ = M * (K 0 / (2 * ν)) := by ring

/-- **From any moment on.** With a top speed, the energy at the start alone limits `E` and the total of `E²` from any
moment `δ > 0` on. -/
theorem from_any_moment_on {ν C T δ : ℝ} (hν : 0 < ν) (hδ : 0 < δ) (hδT : δ < T) {K E D S Q : ℝ → ℝ}
    (hK0 : ∀ t ∈ Ico 0 T, 0 ≤ K t) (hE0 : ∀ t ∈ Ico 0 T, 0 ≤ E t) (hD0 : ∀ t ∈ Ico 0 T, 0 ≤ D t)
    (hK : ∀ t ∈ Ico 0 T, HasDerivAt K (-2 * ν * E t) t)
    (hE : ∀ t ∈ Ico 0 T, HasDerivAt E (-2 * ν * D t + 2 * S t) t)
    (hS : ∀ t ∈ Ico 0 T, S t ≤ C * √(E t * D t))
    (hQ : ∀ t ∈ Ico 0 T, HasDerivAt Q (E t ^ 2) t) (hQ0 : Q 0 = 0) :
    (∀ t ∈ Ico δ T, E t ≤ K 0 / (2 * ν) * (1 / δ + C ^ 2 / (2 * ν))) ∧
    ∀ t ∈ Ico δ T, Q t - Q δ ≤ K 0 ^ 2 / (4 * ν ^ 2) * (1 / δ + C ^ 2 / (2 * ν)) := by
  have h0 : (0 : ℝ) ∈ Ico 0 T := ⟨le_rfl, hδ.trans hδT⟩
  have hsub : ∀ t ∈ Ico δ T, t ∈ Ico 0 T := fun t ht => ⟨hδ.le.trans ht.1, ht.2⟩
  have hKdown : AntitoneOn K (Ico 0 T) := never_goes_up hK fun t ht => by nlinarith [mul_nonneg hν.le (hE0 t ht)]
  have h1 := (the_missing_law hν hK0 hE0 hD0 hK hE hS hQ hQ0).1
  -- somewhere before `δ` the amount `E` is at most its average there
  obtain ⟨c, hc, hc'⟩ := exists_hasDerivAt_eq_slope K (fun t => -2 * ν * E t) hδ
    (fun t ht => (hK t ⟨ht.1, ht.2.trans_lt hδT⟩).continuousAt.continuousWithinAt)
    fun t ht => hK t ⟨ht.1.le, ht.2.trans hδT⟩
  have hcT : c ∈ Ico 0 T := ⟨hc.1.le, hc.2.trans hδT⟩
  have hEc : E c ≤ K 0 / (2 * ν) * (1 / δ) := by
    have h2 : E c = (K 0 - K δ) / (2 * ν) * (1 / δ) := by
      rw [sub_zero, eq_div_iff hδ.ne'] at hc'
      field_simp
      linarith
    rw [h2]
    have h3 := hK0 δ ⟨hδ.le, hδT⟩
    gcongr
    linarith
  have h2 : ∀ t ∈ Ico δ T, E t ≤ K 0 / (2 * ν) * (1 / δ + C ^ 2 / (2 * ν)) := fun t ht => by
    have h := h1 hcT (hsub t ht) (hc.2.le.trans ht.1)
    simp only at h
    have h3 : 0 ≤ C ^ 2 / (4 * ν ^ 2) * K t := mul_nonneg (by positivity) (hK0 t (hsub t ht))
    have h4 : C ^ 2 / (4 * ν ^ 2) * K c ≤ C ^ 2 / (4 * ν ^ 2) * K 0 :=
      mul_le_mul_of_nonneg_left (hKdown h0 hcT hc.1.le) (by positivity)
    have h5 : K 0 / (2 * ν) * (1 / δ + C ^ 2 / (2 * ν)) = K 0 / (2 * ν) * (1 / δ) + C ^ 2 / (4 * ν ^ 2) * K 0 := by
      field_simp
      ring
    linarith
  refine ⟨h2, fun t ht => ?_⟩
  set M := K 0 / (2 * ν) * (1 / δ + C ^ 2 / (2 * ν)) with hM
  have h3 : AntitoneOn (fun t => Q t + M / (2 * ν) * K t) (Ico δ T) :=
    never_goes_up (fun t ht => (hQ t (hsub t ht)).add ((hK t (hsub t ht)).const_mul (M / (2 * ν)))) fun t ht => by
      have h' : M / (2 * ν) * (-2 * ν * E t) = -(M * E t) := by
        field_simp
      nlinarith [mul_le_mul_of_nonneg_right (h2 t ht) (hE0 t (hsub t ht))]
  have h4 := h3 ⟨le_rfl, hδT⟩ ht ht.1
  simp only at h4
  have hM0 : 0 ≤ M := (hE0 δ ⟨hδ.le, hδT⟩).trans (h2 δ ⟨le_rfl, hδT⟩)
  have h5 : 0 ≤ M / (2 * ν) * K t := mul_nonneg (by positivity) (hK0 t (hsub t ht))
  have h6 : M / (2 * ν) * K δ ≤ M / (2 * ν) * K 0 :=
    mul_le_mul_of_nonneg_left (hKdown h0 ⟨hδ.le, hδT⟩ hδ.le) (by positivity)
  calc Q t - Q δ ≤ M / (2 * ν) * K 0 := by linarith
    _ = K 0 ^ 2 / (4 * ν ^ 2) * (1 / δ + C ^ 2 / (2 * ν)) := by
      rw [hM]
      field_simp
      ring

end TheMissingLaw
