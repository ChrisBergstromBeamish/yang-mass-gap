import TheMissingLaw

/-!
# A smallest size

`√(K/E)` is the typical size of a flow. The letters are those of `TheMissingLaw`: `K` is twice the energy, `E` the total
squared spin, `D` one level finer than `E`, `S` the stretching. Three theorems:

1. `a_smallest_size`: if the typical size never falls below `l`, the energy balance alone limits the total of `E²`. It
   never passes `K(0)²/(4νl²)`. No top speed is used.
2. `the_size_law_at_each_moment`: with `V(t)` the largest speed at the time `t` and `G(t)` the total of `V²` up to
   then, `E/K` grows at most like `exp(G(t)/(2ν))`. No top speed is assumed.
3. `the_size_law`: with a top speed `C`, `E/K` grows at most like `exp(C²t/(2ν))`. So the typical size shrinks at most
   like `exp(-C²t/(4ν))`, and it stays above a positive length up to every finite time. It is 2 with `C` for `V`.

In 2 the speed comes in through one hypothesis: the stretching is at most `V √(E (D - E²/K))`. That a flow with largest
speed `V` meets it is on paper, and so are the two balances, `E² ≤ D K` and `K > 0`.
-/

open Set

namespace ASmallestSize

open TheMissingLaw

/-- **A smallest size.** If the typical size `√(K/E)` never falls below `l`, the energy balance alone limits the total of
`E²` over all time. -/
theorem a_smallest_size {ν l T : ℝ} (hν : 0 < ν) (hl : 0 < l) {K E Q : ℝ → ℝ} (hE0 : ∀ t ∈ Ico 0 T, 0 ≤ E t)
    (hK : ∀ t ∈ Ico 0 T, HasDerivAt K (-2 * ν * E t) t) (hsize : ∀ t ∈ Ico 0 T, l ^ 2 * E t ≤ K t)
    (hQ : ∀ t ∈ Ico 0 T, HasDerivAt Q (E t ^ 2) t) (hQ0 : Q 0 = 0) :
    ∀ t ∈ Ico 0 T, Q t ≤ K 0 ^ 2 / (4 * ν * l ^ 2) := fun t ht => by
  have h1 : AntitoneOn (fun t => Q t + 1 / (4 * ν * l ^ 2) * K t ^ 2) (Ico 0 T) :=
    never_goes_up (fun t ht => (hQ t ht).add (((hK t ht).pow 2).const_mul (1 / (4 * ν * l ^ 2)))) fun t ht => by
      have h' : 1 / (4 * ν * l ^ 2) * (((2 : ℕ) : ℝ) * K t ^ (2 - 1) * (-2 * ν * E t)) = -(K t * E t / l ^ 2) := by
        field_simp
        push_cast
        ring
      have h2 : E t ^ 2 ≤ K t * E t / l ^ 2 := by
        rw [le_div_iff₀ (by positivity)]
        nlinarith [mul_le_mul_of_nonneg_right (hsize t ht) (hE0 t ht)]
      linarith
  have h2 := h1 ⟨le_rfl, ht.1.trans_lt ht.2⟩ ht ht.1
  have h3 : 0 ≤ 1 / (4 * ν * l ^ 2) * K t ^ 2 := by positivity
  simp only [hQ0, zero_add] at h2
  calc Q t ≤ 1 / (4 * ν * l ^ 2) * K 0 ^ 2 := by linarith
    _ = K 0 ^ 2 / (4 * ν * l ^ 2) := by ring

/-- **The size law, with the largest speed of each moment.** `V t` is the largest speed at the time `t`, and `G` is the
total of `V²` up to then. `E/K` never passes `E(0)/K(0)` times `exp(G(t)/(2ν))`. So the typical size `√(K/E)` shrinks at
most like `exp(-G(t)/(4ν))`. No top speed is assumed. -/
theorem the_size_law_at_each_moment {ν T : ℝ} (hν : 0 < ν) {K E D S V G : ℝ → ℝ} (hKpos : ∀ t ∈ Ico 0 T, 0 < K t)
    (hE0 : ∀ t ∈ Ico 0 T, 0 ≤ E t) (hDK : ∀ t ∈ Ico 0 T, E t ^ 2 ≤ D t * K t)
    (hK : ∀ t ∈ Ico 0 T, HasDerivAt K (-2 * ν * E t) t)
    (hE : ∀ t ∈ Ico 0 T, HasDerivAt E (-2 * ν * D t + 2 * S t) t)
    (hS : ∀ t ∈ Ico 0 T, S t ≤ V t * √(E t * (D t - E t ^ 2 / K t)))
    (hG : ∀ t ∈ Ico 0 T, HasDerivAt G (V t ^ 2) t) (hG0 : G 0 = 0) :
    ∀ t ∈ Ico 0 T, E t / K t ≤ E 0 / K 0 * Real.exp (1 / (2 * ν) * G t) := fun t ht => by
  have h1 : AntitoneOn (fun t => E t / K t * Real.exp (-(1 / (2 * ν)) * G t)) (Ico 0 T) :=
    never_goes_up (fun t ht =>
      ((hE t ht).div (hK t ht) (hKpos t ht).ne').mul (((hG t ht).const_mul (-(1 / (2 * ν)))).exp))
      fun t ht => by
        simp only [Pi.div_apply]
        have hK' := hKpos t ht
        have hW : 0 ≤ D t - E t ^ 2 / K t := by
          rw [sub_nonneg, div_le_iff₀ hK']
          exact hDK t ht
        have h := stretching_against_friction hν (hE0 t ht) hW (hS t ht)
        have h2 : ((-2 * ν * D t + 2 * S t) * K t - E t * (-2 * ν * E t)) / K t ^ 2
            = (-2 * ν * (D t - E t ^ 2 / K t) + 2 * S t) / K t := by
          field_simp
          ring
        have h3 : ((-2 * ν * D t + 2 * S t) * K t - E t * (-2 * ν * E t)) / K t ^ 2
            ≤ V t ^ 2 / (2 * ν) * E t / K t := by
          rw [h2, div_le_iff₀ hK', div_mul_cancel₀ _ hK'.ne']
          exact h
        have h4 := Real.exp_pos (-(1 / (2 * ν)) * G t)
        have h5 := mul_le_mul_of_nonneg_right h3 h4.le
        have h6 : V t ^ 2 / (2 * ν) * E t / K t * Real.exp (-(1 / (2 * ν)) * G t)
            = -(E t / K t * (Real.exp (-(1 / (2 * ν)) * G t) * (-(1 / (2 * ν)) * V t ^ 2))) := by ring
        linarith
  have h2 := h1 ⟨le_rfl, ht.1.trans_lt ht.2⟩ ht ht.1
  simp only [hG0, mul_zero, Real.exp_zero, mul_one] at h2
  have h3 : -(1 / (2 * ν)) * G t + 1 / (2 * ν) * G t = 0 := by ring
  calc E t / K t = E t / K t * Real.exp (-(1 / (2 * ν)) * G t) * Real.exp (1 / (2 * ν) * G t) := by
        rw [mul_assoc, ← Real.exp_add, h3, Real.exp_zero, mul_one]
    _ ≤ E 0 / K 0 * Real.exp (1 / (2 * ν) * G t) := mul_le_mul_of_nonneg_right h2 (Real.exp_pos _).le

/-- **The size law.** With a top speed `C`, the typical size `√(K/E)` shrinks at most like `exp(-C²t/(4ν))`: `E/K` never
passes `E(0)/K(0)` times `exp(C²t/(2ν))`. It is the law above with `C` for the largest speed of every moment. -/
theorem the_size_law {ν C T : ℝ} (hν : 0 < ν) {K E D S : ℝ → ℝ} (hKpos : ∀ t ∈ Ico 0 T, 0 < K t)
    (hE0 : ∀ t ∈ Ico 0 T, 0 ≤ E t) (hDK : ∀ t ∈ Ico 0 T, E t ^ 2 ≤ D t * K t)
    (hK : ∀ t ∈ Ico 0 T, HasDerivAt K (-2 * ν * E t) t)
    (hE : ∀ t ∈ Ico 0 T, HasDerivAt E (-2 * ν * D t + 2 * S t) t)
    (hS : ∀ t ∈ Ico 0 T, S t ≤ C * √(E t * (D t - E t ^ 2 / K t))) :
    ∀ t ∈ Ico 0 T, E t / K t ≤ E 0 / K 0 * Real.exp (C ^ 2 / (2 * ν) * t) := fun t ht => by
  have h := the_size_law_at_each_moment (V := fun _ => C) (G := fun t => C ^ 2 * t) hν hKpos hE0 hDK hK hE hS
    (fun t _ => by simpa using (hasDerivAt_id' t).const_mul (C ^ 2)) (by simp) t ht
  have h2 : 1 / (2 * ν) * (C ^ 2 * t) = C ^ 2 / (2 * ν) * t := by ring
  rwa [h2] at h

end ASmallestSize
