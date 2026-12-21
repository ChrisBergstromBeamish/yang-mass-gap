import Mathlib
import GravityChain
import DarkMatterChain

/-!
# The wave from all possible paths

His sentence (msg_2311): "The standing waves from each particle are the interference pattern of it taking all possible
paths." Four steps, then the main statement and the two joins: the sum over all paths (step 1), Schrödinger's
equation with the energy (step 2), the standing waves (step 3), the extra space and the joins to the gravity and dark
matter chains (step 4). Each step was accepted by Lean on its own first (W1 to W4); then they were put together, the
joins rewritten into level 2, and the whole file accepted again. Written by Claude, 21 December 2026.
-/

noncomputable section

/-!
# Step 1. The wave is all the paths added up, and what conservation of energy does to that sum

A path is a chain of short steps, each to a next place or none. What a path adds is the product of its steps. The
wave at a place is the sum over every path that gets there. Written by Claude, 21 December 2026.
-/

section

open Filter Topology

namespace WaveChain

/-- **A step.** Stay, or go to a next place along one of the directions `D`, either way.

Rests on: his words (all possible paths, msg_2311); short steps between next places are the writer's. -/
abbrev Step (D : Type) : Type := Option (D × Bool)

section

variable {G D : Type} [AddCommGroup G] [Fintype D]

/-- Where a step leads: `e d` is the way to the next place along the direction `d`.

Rests on: premise 1 (the places). -/
def move (e : D → G) : Step D → G
  | none => 0
  | some (d, true) => e d
  | some (d, false) => -e d

/-- **Definition 1. The sum over all possible paths.** Every path of `N` steps that ends at `x` adds the product of
its steps' factors `A`, times the wave `φ` where the path starts.

Rests on: premise 2 (a particle takes all possible paths), in his words of msg_2311. -/
def allPaths (e : D → G) (A : Step D → ℂ) (N : ℕ) (φ : G → ℂ) (x : G) : ℂ :=
  ∑ p : Fin N → Step D, (∏ n, A (p n)) * φ (x - ∑ n, move e (p n))

/-- One step's sum: every step that ends at `x`. Rests on: definition 1 with one step (`oneStepNTimes`). -/
def oneStep (e : D → G) (A : Step D → ℂ) (φ : G → ℂ) (x : G) : ℂ :=
  ∑ s, A s * φ (x - move e s)

/-- **Step 1.** The sum over all paths of `N` steps is one step's sum used `N` times.

Rests on: definition 1, and mathematics. -/
theorem oneStepNTimes (e : D → G) (A : Step D → ℂ) (φ : G → ℂ) (N : ℕ) :
    allPaths e A N φ = (oneStep e A)^[N] φ :=
  by
  induction N with
  | zero => funext x; simp [allPaths]
  | succ N ih =>
    rw [Function.iterate_succ_apply', ← ih]
    funext x
    rw [allPaths, ← (Fin.consEquiv fun _ => Step D).sum_comp, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun s _ => ?_
    rw [allPaths, Finset.mul_sum]
    refine Finset.sum_congr rfl fun p _ => ?_
    simp [Fin.consEquiv, Fin.prod_univ_succ, Fin.sum_univ_succ, mul_assoc, sub_sub]

/-- **Short steps.** In no time at all the wave stays where it is. In a short time `s`, a step to a next place gets the
same factor `c·s` whatever its direction, and staying gets the rest, `b` in all.

Rests on: x, y and z are alike (premise 1); that a step is the same at every place and moment is in definition 1. -/
structure ShortSteps (A : ℝ → Step D → ℂ) (b c : ℂ) : Prop where
  staysAtOnce : A 0 none = 1
  noneAtOnce : ∀ p, A 0 (some p) = 0
  stay : HasDerivAt (fun s => A s none) (b - 2 * Fintype.card D * c) 0
  next : ∀ p, HasDerivAt (fun s => A s (some p)) c 0

/-- The six next places against the place itself: the sum of the differences.

Rests on: mathematics only. -/
def around (e : D → G) (φ : G → ℂ) (x : G) : ℂ :=
  ∑ d, (φ (x + e d) + φ (x - e d) - 2 * φ x)

/-- **The rule of the sum.** How fast the sum over all paths changes the wave, for short steps in t.

Rests on: `ShortSteps`, and mathematics. -/
theorem theRule {A : ℝ → Step D → ℂ} {b c : ℂ} (h : ShortSteps A b c) (e : D → G) (φ : G → ℂ) (x : G) :
    HasDerivAt (fun s => allPaths e (A s) 1 φ x) (b * φ x + c * around e φ x) 0 :=
  by
  have key : HasDerivAt (fun s => ∑ q, A s q * φ (x - move e q))
      ((b - 2 * Fintype.card D * c) * φ x + ∑ p : D × Bool, c * φ (x - move e (some p))) 0 := by
    simp only [Fintype.sum_option]
    refine HasDerivAt.add (by simpa [move] using h.stay.mul_const (φ x)) ?_
    exact HasDerivAt.fun_sum fun p _ => (h.next p).mul_const _
  simp only [oneStepNTimes, Function.iterate_one, oneStep]
  convert key using 1
  simp only [around, Fintype.sum_prod_type, Fintype.sum_bool, move, sub_neg_eq_add,
    Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  simp only [mul_add, mul_sub, Finset.mul_sum]
  ring

/-- A wave that changes by the rule, at every moment and place. Rests on: `theRule`. -/
def FollowsTheRule (e : D → G) (b c : ℂ) (ψ : ℝ → G → ℂ) : Prop :=
  ∀ t x, HasDerivAt (fun s => ψ s x) (b * ψ t x + c * around e (ψ t) x) t

/-- A wave with one beat, whose size could still change: `l` is any complex number.

Rests on: his words on standing waves (msg_2311), and mathematics. -/
def HasOneBeat (ψ : ℝ → G → ℂ) : Prop :=
  ∃ (l : ℂ) (g : G → ℂ), ψ = fun (t : ℝ) x => Complex.exp (l * t) * g x

variable [Fintype G]

/-- How much of the wave there is in a closed box: the wave squared, added up over every place.

Rests on: premise 3 (the wave squared). -/
def howMuch (φ : G → ℂ) : ℝ := ∑ x, ‖φ x‖ ^ 2

/-- What the next places do to how much of the wave there is. Rests on: mathematics only. -/
theorem sum_around (e : D → G) (φ : G → ℂ) :
    ∑ x, (starRingEnd ℂ) (φ x) * around e φ x = -((∑ d, ∑ x, ‖φ (x + e d) - φ x‖ ^ 2 : ℝ) : ℂ) := by
  simp only [around, Finset.mul_sum]
  rw [Finset.sum_comm]
  push_cast
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun d _ => ?_
  have h1 : ∑ x, (starRingEnd ℂ) (φ x) * φ (x - e d) = ∑ x, (starRingEnd ℂ) (φ (x + e d)) * φ x := by
    rw [← Equiv.sum_comp (Equiv.addRight (e d))]; simp
  have h2 : ∑ x, (starRingEnd ℂ) (φ x) * φ x = ∑ x, (starRingEnd ℂ) (φ (x + e d)) * φ (x + e d) := by
    rw [← Equiv.sum_comp (Equiv.addRight (e d))]; simp
  have h3 : ∀ x, ((‖φ (x + e d) - φ x‖ : ℂ)) ^ 2
      = (starRingEnd ℂ) (φ (x + e d)) * φ (x + e d) + (starRingEnd ℂ) (φ x) * φ x
        - (starRingEnd ℂ) (φ (x + e d)) * φ x - (starRingEnd ℂ) (φ x) * φ (x + e d) := fun x => by
    rw [← Complex.conj_mul']; simp only [map_sub]; ring
  simp only [h3, mul_sub, mul_add, Finset.sum_add_distrib, Finset.sum_sub_distrib, h1, ← h2,
    mul_left_comm _ (2 : ℂ), ← Finset.mul_sum]
  ring

/-- How fast that amount changes for a wave that follows the rule. Rests on: `sum_around`, and mathematics. -/
theorem howMuch_changes {e : D → G} {b c : ℂ} {ψ : ℝ → G → ℂ} (h : FollowsTheRule e b c ψ) (t : ℝ) :
    HasDerivAt (fun s => howMuch (ψ s))
      (2 * b.re * howMuch (ψ t) - 2 * c.re * ∑ d, ∑ x, ‖ψ t (x + e d) - ψ t x‖ ^ 2) t := by
  have key : HasDerivAt (fun s => howMuch (ψ s))
      (∑ x, 2 * inner ℝ (ψ t x) (b * ψ t x + c * around e (ψ t) x)) t :=
    HasDerivAt.fun_sum fun x _ => (h t x).norm_sq
  convert key using 1
  have hz : ∑ x, (starRingEnd ℂ) (ψ t x) * (b * ψ t x + c * around e (ψ t) x)
      = b * (howMuch (ψ t) : ℂ) + c * ∑ x, (starRingEnd ℂ) (ψ t x) * around e (ψ t) x := by
    simp only [howMuch, Complex.ofReal_sum, Complex.ofReal_pow, ← Complex.conj_mul', Finset.mul_sum,
      ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun x _ => by ring
  rw [← Finset.mul_sum]
  have hre : ∑ x, inner ℝ (ψ t x) (b * ψ t x + c * around e (ψ t) x)
      = (∑ x, (starRingEnd ℂ) (ψ t x) * (b * ψ t x + c * around e (ψ t) x)).re := by
    rw [Complex.re_sum]
    exact Finset.sum_congr rfl fun x _ => by rw [Complex.inner, mul_comm]
  rw [hre, hz, sum_around, mul_neg, ← sub_eq_add_neg, Complex.sub_re, Complex.re_mul_ofReal, Complex.re_mul_ofReal]
  ring

/-- **Conservation of energy fixes the rule.** In a closed box, the energy of a wave with one beat goes with how much
of the wave there is, and energy cannot be created or destroyed. Then both numbers of the rule are i times a real
number: without the i, some of the wave would be lost or added.

Rests on: his sentence on energy (msg_1692), `conserved`; the first bold sentence of the page he approved (msg_2314),
`energyGoesWithHowMuch`; and mathematics. -/
theorem conservationFixesTheRule {e : D → G} (he : ∃ d, e d ≠ 0) {b c : ℂ} (energy : (ℝ → G → ℂ) → ℝ → ℝ)
    (energyGoesWithHowMuch : ∀ ψ, HasOneBeat ψ → ∃ u : ℝ, u ≠ 0 ∧ ∀ t, energy ψ t = u * howMuch (ψ t))
    (conserved : ∀ ψ, FollowsTheRule e b c ψ → ∀ t, energy ψ t = energy ψ 0) : b.re = 0 ∧ c.re = 0 :=
  by
  have wave : ∀ χ : AddChar G ℂ, b.re - (∑ d, ‖χ (e d) - 1‖ ^ 2) * c.re = 0 := fun χ => by
    set μ : ℝ := ∑ d, ‖χ (e d) - 1‖ ^ 2 with hμ
    have hnext : ∀ x, around e χ x = -(μ : ℂ) * χ x := fun x => by
      rw [hμ]; push_cast
      rw [around, ← Finset.sum_neg_distrib, Finset.sum_mul]
      refine Finset.sum_congr rfl fun d _ => ?_
      have h1 : (starRingEnd ℂ) (χ (e d)) * χ (e d) = 1 := by rw [Complex.conj_mul', χ.norm_apply]; simp
      rw [sub_eq_add_neg x, χ.map_add_eq_mul, χ.map_add_eq_mul, χ.map_neg_eq_conj, ← Complex.conj_mul', map_sub,
        map_one]
      linear_combination (χ x) * h1
    let ψ : ℝ → G → ℂ := fun t x => Complex.exp ((b - c * μ) * t) * χ x
    obtain ⟨u, hu, hE⟩ := energyGoesWithHowMuch ψ ⟨_, χ, rfl⟩
    have hc := conserved ψ (fun t x => by
      have hd := (((hasDerivAt_id (t : ℂ)).const_mul (b - c * μ)).cexp.comp_ofReal).mul_const (χ x)
      simp only [id, mul_one] at hd
      have h2 : around e (ψ t) x = Complex.exp ((b - c * μ) * t) * around e χ x := by
        simp only [ψ, around, Finset.mul_sum]; exact Finset.sum_congr rfl fun d _ => by ring
      rw [h2, hnext]; convert hd using 1; simp only [ψ]; ring) 1
    have hm : ∀ t : ℝ, howMuch (ψ t) = Real.exp ((b - c * μ).re * t) ^ 2 * Fintype.card G := fun t => by
      simp only [ψ, howMuch, norm_mul, χ.norm_apply, mul_one, Complex.norm_exp, Finset.sum_const, Finset.card_univ,
        nsmul_eq_mul, Complex.re_mul_ofReal]
      ring
    rw [hE, hE, mul_right_inj' hu, hm, hm, mul_zero, Real.exp_zero, one_pow, one_mul, mul_one] at hc
    have hG : (0 : ℝ) < Fintype.card G := Nat.cast_pos.2 Fintype.card_pos
    have h1 : Real.exp (b - c * μ).re ^ 2 = 1 := mul_right_cancel₀ hG.ne' (hc.trans (one_mul _).symm)
    have h2 := (pow_eq_one_iff_of_nonneg (Real.exp_pos _).le two_ne_zero).1 h1
    rw [Real.exp_eq_one_iff, Complex.sub_re, Complex.re_mul_ofReal] at h2
    linarith
  have hb : b.re = 0 := by simpa using wave 1
  obtain ⟨d, hd⟩ := he
  obtain ⟨χ, hχ⟩ := AddChar.exists_apply_ne_zero.2 hd
  have hpos : 0 < ∑ d, ‖χ (e d) - 1‖ ^ 2 :=
    Finset.sum_pos' (fun _ _ => sq_nonneg _) ⟨d, Finset.mem_univ _, by
      have := norm_pos_iff.2 (sub_ne_zero.2 hχ); positivity⟩
  have := wave χ
  rw [hb, zero_sub, neg_eq_zero, mul_eq_zero] at this
  exact ⟨hb, this.resolve_left hpos.ne'⟩

/-- **Nothing of the wave is lost.** With those two numbers, every wave that follows the rule keeps how much of it
there is, whatever its beats.

Rests on: `conservationFixesTheRule` for its two hypotheses, and mathematics. -/
theorem nothingIsLost {e : D → G} {b c : ℂ} (hb : b.re = 0) (hc : c.re = 0) {ψ : ℝ → G → ℂ}
    (h : FollowsTheRule e b c ψ) (t : ℝ) : howMuch (ψ t) = howMuch (ψ 0) :=
  is_const_of_deriv_eq_zero (fun s => (howMuch_changes h s).differentiableAt)
    (fun s => by rw [(howMuch_changes h s).deriv, hb, hc]; ring) t 0

end

end WaveChain

end

/-!
# Step 2. The sum over all paths follows Schrödinger's equation

As the steps get short, the rule of the sum over all paths becomes Schrödinger's equation. The number in front of
the second changes is the particle's energy: a photon has energy, and that's enough (his words, msg_2315).
Written by Claude, 21 December 2026.
-/

section

open Filter Topology Asymptotics Laplacian

namespace WaveChain

/-- The second difference along a line, over the step squared, tends to the second change along that line.

Rests on: mathematics only (the mean value inequality). -/
theorem secondDifference {h h' : ℝ → ℂ} {L : ℂ} (hd : ∀ᶠ s in 𝓝 (0 : ℝ), HasDerivAt h (h' s) s)
    (h2 : HasDerivAt h' L 0) :
    Tendsto (fun a : ℝ => ((a : ℂ) ^ 2)⁻¹ * (h a + h (-a) - 2 * h 0)) (𝓝[≠] 0) (𝓝 L) := by
  set q : ℝ → ℂ := fun a => h a + h (-a) - 2 * h 0 - L * (a : ℂ) ^ 2 with hq
  have hneg : ∀ᶠ s in 𝓝 (0 : ℝ), HasDerivAt h (h' (-s)) (-s) :=
    (continuous_neg.tendsto' (0 : ℝ) 0 neg_zero).eventually hd
  have hdq : ∀ᶠ s in 𝓝 (0 : ℝ), HasDerivAt q (h' s - h' (-s) - 2 * L * s) s := by
    filter_upwards [hd, hneg] with s h1 h3
    have h4 : HasDerivAt (fun a => h (-a)) (-h' (-s)) s := by
      simpa [Function.comp_def] using h3.scomp s (hasDerivAt_neg s)
    have h5 : HasDerivAt (fun a : ℝ => L * (a : ℂ) ^ 2) (2 * L * s) s := by
      convert ((hasDerivAt_pow 2 (s : ℂ)).const_mul L).comp_ofReal using 1; (try push_cast); (try ring)
    convert ((h1.add h4).sub_const (2 * h 0)).sub h5 using 1; (try ring)
  have hsmall : ∀ c : ℝ, 0 < c → ∀ᶠ s in 𝓝 (0 : ℝ), ‖h' s - h' (-s) - 2 * L * s‖ ≤ 2 * c * ‖s‖ := by
    intro c hc
    have h6 := isLittleO_iff.1 (hasDerivAt_iff_isLittleO.1 h2) hc
    filter_upwards [h6, (continuous_neg.tendsto' (0 : ℝ) 0 neg_zero).eventually h6] with s h7 h8
    simp only [sub_zero, norm_neg, RCLike.real_smul_eq_coe_mul] at h7 h8
    calc ‖h' s - h' (-s) - 2 * L * s‖ = ‖(h' s - h' 0 - s * L) - (h' (-s) - h' 0 - ((-s : ℝ) : ℂ) * L)‖ := by
          congr 1; push_cast; ring
      _ ≤ c * ‖s‖ + c * ‖s‖ := (norm_sub_le _ _).trans (add_le_add h7 h8)
      _ = 2 * c * ‖s‖ := by ring
  rw [Metric.tendsto_nhdsWithin_nhds]
  intro ε hε
  obtain ⟨δ, hδ, hball⟩ := Metric.eventually_nhds_iff.1 ((hdq.and (hsmall (ε / 4) (by positivity))))
  refine ⟨δ, hδ, fun a ha hda => ?_⟩
  have ha0 : (a : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 ha
  have hbound : ‖q a - q 0‖ ≤ 2 * (ε / 4) * ‖a‖ * ‖a - 0‖ := by
    refine (convex_closedBall (0 : ℝ) ‖a‖).norm_image_sub_le_of_norm_hasDerivWithin_le
      (f' := fun s => h' s - h' (-s) - 2 * L * s) (fun s hs => ?_) (fun s hs => ?_)
      (Metric.mem_closedBall_self (norm_nonneg a)) (by simp [Metric.mem_closedBall])
    · refine ((hball ?_).1).hasDerivWithinAt
      exact lt_of_le_of_lt (by simpa [Metric.mem_closedBall] using hs) hda
    · refine ((hball ?_).2).trans (by gcongr; simpa [Metric.mem_closedBall] using hs)
      exact lt_of_le_of_lt (by simpa [Metric.mem_closedBall] using hs) hda
  have hq0 : q 0 = 0 := by simp only [hq]; push_cast; ring
  rw [hq0, sub_zero, sub_zero] at hbound
  rw [dist_eq_norm]
  have : ((a : ℂ) ^ 2)⁻¹ * (h a + h (-a) - 2 * h 0) - L = ((a : ℂ) ^ 2)⁻¹ * q a := by
    simp only [hq]; linear_combination L * mul_inv_cancel₀ (pow_ne_zero 2 ha0)
  rw [this, norm_mul, norm_inv, norm_pow, Complex.norm_real]
  have ha' : 0 < ‖a‖ := norm_pos_iff.2 ha
  calc (‖a‖ ^ 2)⁻¹ * ‖q a‖ ≤ (‖a‖ ^ 2)⁻¹ * (2 * (ε / 4) * ‖a‖ * ‖a‖) := by gcongr
    _ = ε / 2 := by linear_combination (ε / 2) * mul_inv_cancel₀ (pow_ne_zero 2 ha'.ne')
    _ < ε := by linarith

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- Along the line through `x` in the direction `v`: the first change near `x`, and the second change at `x`.

Rests on: mathematics only. -/
theorem alongALine {φ : E → ℂ} {x : E} (v : E) (hφ : ContDiffAt ℝ 2 φ x) :
    (∀ᶠ s in 𝓝 (0 : ℝ), HasDerivAt (fun s : ℝ => φ (x + s • v)) (fderiv ℝ φ (x + s • v) v) s) ∧
      HasDerivAt (fun s : ℝ => fderiv ℝ φ (x + s • v) v) (iteratedFDeriv ℝ 2 φ x ![v, v]) 0 := by
  have hline : ∀ s : ℝ, HasDerivAt (fun s : ℝ => x + s • v) v s := fun s => by
    simpa using ((hasDerivAt_id s).smul_const v).const_add x
  have hto : Tendsto (fun s : ℝ => x + s • v) (𝓝 0) (𝓝 x) := by
    have := (hline 0).continuousAt.tendsto
    rwa [zero_smul, add_zero] at this
  refine ⟨?_, ?_⟩
  · filter_upwards [hto.eventually (hφ.eventually (by simp))] with s hs
    exact ((hs.differentiableAt (by norm_num)).hasFDerivAt).comp_hasDerivAt s (hline s)
  · have h1 : ContDiffAt ℝ 1 (fderiv ℝ φ) x := hφ.fderiv_right (m := 1) (by norm_num)
    have hf : HasFDerivAt (fderiv ℝ φ) (fderiv ℝ (fderiv ℝ φ) x) (x + (0 : ℝ) • v) := by
      rw [zero_smul, add_zero]; exact (h1.differentiableAt one_ne_zero).hasFDerivAt
    have h3 : HasDerivAt (fun s : ℝ => fderiv ℝ φ (x + s • v)) (fderiv ℝ (fderiv ℝ φ) x v) 0 :=
      hf.comp_hasDerivAt (0 : ℝ) (hline 0)
    have h4 := (ContinuousLinearMap.apply ℝ ℂ v).hasFDerivAt.comp_hasDerivAt (0 : ℝ) h3
    rw [iteratedFDeriv_two_apply]
    exact h4

/-- **The next places, as the steps get short.** Along every direction of an orthonormal basis, the second differences
over the step squared add up to the Laplacian.

Rests on: `secondDifference`, `alongALine`, and mathematics. -/
theorem aroundTends {D : Type} [Fintype D] (v : OrthonormalBasis D ℝ E) {φ : E → ℂ} {x : E}
    (hφ : ContDiffAt ℝ 2 φ x) :
    Tendsto (fun a : ℝ => ((a : ℂ) ^ 2)⁻¹ * around (fun d => a • v d) φ x) (𝓝[>] 0) (𝓝 (Δ φ x)) := by
  rw [congrFun (InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis φ v) x]
  simp only [around, Finset.mul_sum]
  refine tendsto_finsetSum _ fun d _ => ?_
  have h := secondDifference (alongALine (v d) hφ).1 (alongALine (v d) hφ).2
  refine (h.mono_left (nhdsWithin_mono (0 : ℝ) fun a (ha : a ∈ Set.Ioi (0 : ℝ)) =>
    Set.mem_compl_singleton_iff.2 (ne_of_gt ha))).congr fun a => ?_
  simp [neg_smul, sub_eq_add_neg]

/-- **Schrödinger's equation, written with the energy.** At every moment and every place away from the particle's own:
iħ ∂ψ/∂t = `shared`·ψ − ((ħC)²/(2·`energy`))·Δψ.

Rests on: `schrodinger` derives this form. Writing the number in front of Δψ as (ħC)²/(2·`energy`) is energy in place
of the other word (his msg_2315); that this number is the particle's energy is on his list to check (definition 4). -/
def Schrodinger (ħ C shared energy : ℝ) (ψ : ℝ → E → ℂ) : Prop :=
  ∀ t x, x ≠ 0 → ∃ w : ℂ, HasDerivAt (fun s => ψ s x) w t ∧
    Complex.I * ħ * w = shared * ψ t x - ((ħ * C) ^ 2 / (2 * energy) : ℝ) * Δ (ψ t) x

/-- **Definition 2. The wave is the sum over all its paths, as the steps get short.** Away from the particle's own
place, the wave changes as the sum over all paths of one short step does, with the steps in t going to zero first,
and then the steps `a` between next places.

Rests on: definition 1 (`allPaths`); premise 1 (the places of M3,1, here a space with an orthonormal basis); "the steps
in t first" is the writer's, and the reader of the plan named it. -/
def IsSumOfAllPaths {D : Type} [Fintype D] (v : OrthonormalBasis D ℝ E) (A : ℝ → ℝ → Step D → ℂ)
    (ψ : ℝ → E → ℂ) : Prop :=
  ∀ t x, x ≠ 0 → ∃ R : ℝ → ℂ, (∀ a : ℝ, 0 < a → HasDerivAt (fun s => allPaths (fun d => a • v d) (A a s) 1 (ψ t) x)
    (R a) 0) ∧ ∃ w, Tendsto R (𝓝[>] 0) (𝓝 w) ∧ HasDerivAt (fun s => ψ s x) w t

/-- With the energy ħ·C²/(2·k), the number (ħC)²/(2·energy) is ħ·k. Rests on: mathematics only. -/
theorem energyForm {ħ C k : ℝ} (hħ : ħ ≠ 0) (hC : C ≠ 0) (hk : k ≠ 0) :
    (ħ * C) ^ 2 / (2 * (ħ * C ^ 2 / (2 * k))) = ħ * k := by
  rw [div_eq_iff (mul_ne_zero two_ne_zero (div_ne_zero (mul_ne_zero hħ (pow_ne_zero 2 hC))
    (mul_ne_zero two_ne_zero hk)))]
  linear_combination (-(ħ * C) ^ 2) * mul_inv_cancel₀ hk

/-- **Step 2.** A wave that is the sum over all its paths follows Schrödinger's equation. `b` and `c a` are the two
numbers of the rule at the step `a`; conservation of energy has made them i times a real number (`hb`, `hc`, from
`conservationFixesTheRule`). As the steps get short, `c a · a²` settles to `κ`. The beat all places share is
`−ħ·b.im`. The energy is ħ·C²/(2·κ.im): one number, fixed by measurement.

Rests on: definition 2, `theRule`, `aroundTends`, and mathematics. -/
theorem schrodinger {D : Type} [Fintype D] (v : OrthonormalBasis D ℝ E) {ħ C : ℝ} (hħ : ħ ≠ 0) (hC : C ≠ 0)
    {A : ℝ → ℝ → Step D → ℂ} {b κ : ℂ} {c : ℝ → ℂ} (steps : ∀ a, 0 < a → ShortSteps (A a) b (c a))
    (hb : b.re = 0) (hc : ∀ a, 0 < a → (c a).re = 0) (hκ : Tendsto (fun a : ℝ => c a * (a : ℂ) ^ 2) (𝓝[>] 0) (𝓝 κ))
    {ψ : ℝ → E → ℂ} (paths : IsSumOfAllPaths v A ψ) (smooth : ∀ t x, x ≠ 0 → ContDiffAt ℝ 2 (ψ t) x) :
    Schrodinger ħ C (-ħ * b.im) (ħ * C ^ 2 / (2 * κ.im)) ψ :=
  by
  intro t x hx
  obtain ⟨R, hR, w, hw, hψ⟩ := paths t x hx
  refine ⟨w, hψ, ?_⟩
  have hRa : ∀ᶠ a in 𝓝[>] (0 : ℝ),
      b * ψ t x + (c a * (a : ℂ) ^ 2) * (((a : ℂ) ^ 2)⁻¹ * around (fun d => a • v d) (ψ t) x) = R a := by
    filter_upwards [self_mem_nhdsWithin] with a (ha : 0 < a)
    rw [(hR a ha).unique (theRule (steps a ha) _ _ _)]
    have : (a : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 ha.ne'
    linear_combination (c a * around (fun d => a • v d) (ψ t) x) * mul_inv_cancel₀ (pow_ne_zero 2 this)
  have hlim := (tendsto_const_nhds.add (hκ.mul (aroundTends v (smooth t x hx)))).congr' hRa
  have hwv := tendsto_nhds_unique hlim hw
  have hκre : κ.re = 0 := by
    have h1 : Tendsto (fun a : ℝ => (c a * (a : ℂ) ^ 2).re) (𝓝[>] 0) (𝓝 κ.re) :=
      (Complex.continuous_re.tendsto κ).comp hκ
    refine tendsto_nhds_unique h1 (tendsto_const_nhds.congr' ?_)
    filter_upwards [self_mem_nhdsWithin] with a (ha : 0 < a)
    rw [← Complex.ofReal_pow, Complex.re_mul_ofReal, hc a ha, zero_mul]
  rw [← hwv]
  have hb' : b = (b.im : ℂ) * Complex.I := by rw [← Complex.re_add_im b, hb]; simp
  have hκ' : κ = (κ.im : ℂ) * Complex.I := by rw [← Complex.re_add_im κ, hκre]; simp
  conv_lhs => rw [hb', hκ']
  by_cases hk : κ.im = 0
  · simp [hk] <;> ring_nf <;> simp [Complex.I_sq]
  · have : ((ħ * C) ^ 2 / (2 * (ħ * C ^ 2 / (2 * κ.im))) : ℝ) = ħ * κ.im := energyForm hħ hC hk
    rw [this]; push_cast
    linear_combination (↑ħ * ↑b.im * ψ t x + ↑ħ * ↑κ.im * Δ (ψ t) x) * Complex.I_sq

end WaveChain

end

/-!
# Step 3. The standing waves of that equation fall as one over the distance

A standing wave with one beat, the same on all sides, away from the particle's own place, can only be two halves: one
going out and one coming in. With three distances each half falls as one over the distance; at rest, so does the
whole wave. Written by Claude, 21 December 2026.
-/

section

open Filter Topology Laplacian Set

namespace WaveChain

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- How the distance from the centre changes along a line. Rests on: mathematics only. -/
theorem distanceAlongALine {x u : E} (hu : ‖u‖ = 1) {s : ℝ} (hs : x + s • u ≠ 0) :
    HasDerivAt (fun s : ℝ => ‖x + s • u‖) ((inner ℝ x u + s) / ‖x + s • u‖) s := by
  have hl : HasDerivAt (fun s : ℝ => x + s • u) u s := by simpa using ((hasDerivAt_id s).smul_const u).const_add x
  have h2 := hl.norm_sq.sqrt (pow_ne_zero 2 (norm_ne_zero_iff.2 hs))
  simp only [Real.sqrt_sq (norm_nonneg _)] at h2
  convert h2 using 1
  rw [inner_add_left, real_inner_smul_left, real_inner_self_eq_norm_sq, hu]; ring

/-- A function on the distances that is twice differentiable: its first and second changes. Rests on: mathematics. -/
theorem changesOf {g : ℝ → ℂ} (hc : ContDiffOn ℝ 2 g (Ioi 0)) {r : ℝ} (hr : 0 < r) :
    HasDerivAt g (deriv g r) r ∧ HasDerivAt (deriv g) (deriv (deriv g) r) r :=
  ⟨((hc.contDiffAt (Ioi_mem_nhds hr)).differentiableAt (by norm_num)).hasDerivAt,
    (((hc.deriv_of_isOpen isOpen_Ioi (m := 1) (by norm_num)).contDiffAt (Ioi_mem_nhds hr)).differentiableAt
      (by norm_num)).hasDerivAt⟩

/-- **The Laplacian of a wave that is the same on all sides**, away from its centre: g'' + (n − 1)·g'/r, with n the
number of distances.

Rests on: `alongALine`, and mathematics. -/
theorem roundLaplacian {g : ℝ → ℂ} (hc : ContDiffOn ℝ 2 g (Ioi 0)) {x : E} (hx : x ≠ 0) :
    Δ (fun y : E => g ‖y‖) x
      = deriv (deriv g) ‖x‖ + ((Module.finrank ℝ E : ℂ) - 1) / (‖x‖ : ℂ) * deriv g ‖x‖ := by
  have hr : 0 < ‖x‖ := norm_pos_iff.2 hx
  have hφ : ContDiffAt ℝ 2 (fun y : E => g ‖y‖) x := (hc.contDiffAt (Ioi_mem_nhds hr)).comp x (contDiffAt_norm ℝ hx)
  let b := stdOrthonormalBasis ℝ E
  rw [congrFun (InnerProductSpace.laplacian_eq_iteratedFDeriv_orthonormalBasis _ b) x]
  have each : ∀ i, iteratedFDeriv ℝ 2 (fun y : E => g ‖y‖) x ![b i, b i]
      = deriv (deriv g) ‖x‖ * ((inner ℝ x (b i) / ‖x‖ : ℝ) : ℂ) ^ 2
        + deriv g ‖x‖ * ((1 / ‖x‖ - inner ℝ x (b i) ^ 2 / ‖x‖ ^ 3 : ℝ) : ℂ) := fun i => by
    have hu : ‖b i‖ = 1 := b.orthonormal.1 i
    obtain ⟨hline, hsecond⟩ := alongALine (b i) hφ
    have hnear : ∀ᶠ s in 𝓝 (0 : ℝ), 0 < ‖x + s • b i‖ := by
      have : ContinuousAt (fun s : ℝ => ‖x + s • b i‖) 0 := by fun_prop
      exact this.eventually (lt_mem_nhds (by simpa using hr))
    let k : ℝ → ℂ := fun s => deriv g ‖x + s • b i‖ * (((inner ℝ x (b i) + s) / ‖x + s • b i‖ : ℝ) : ℂ)
    have hk : ∀ s, 0 < ‖x + s • b i‖ → HasDerivAt (fun s : ℝ => g ‖x + s • b i‖) (k s) s := fun s hs => by
      have := (changesOf hc hs).1.scomp s (distanceAlongALine hu (norm_pos_iff.1 hs))
      simpa [k, Complex.real_smul, mul_comm, Function.comp_def] using this
    have heq : (fun s => fderiv ℝ (fun y : E => g ‖y‖) (x + s • b i) (b i)) =ᶠ[𝓝 0] k := by
      filter_upwards [hline, hnear] with s h1 h2
      exact h1.unique (hk s h2)
    have hN := distanceAlongALine hu (s := 0) (by simpa using hx)
    simp only [zero_smul, add_zero] at hN
    have hg2 : HasDerivAt (deriv g) (deriv (deriv g) ‖x‖) ‖x + (0 : ℝ) • b i‖ := by
      simpa using (changesOf hc hr).2
    have h1 := hg2.scomp (0 : ℝ) hN
    have h2 := ((hasDerivAt_id (0 : ℝ)).const_add (inner ℝ x (b i))).div hN (by simpa using hr.ne')
    have hk0 : HasDerivAt k (deriv (deriv g) ‖x‖ * ((inner ℝ x (b i) / ‖x‖ : ℝ) : ℂ) ^ 2
        + deriv g ‖x‖ * ((1 / ‖x‖ - inner ℝ x (b i) ^ 2 / ‖x‖ ^ 3 : ℝ) : ℂ)) 0 := by
      convert h1.mul h2.ofReal_comp using 1
      · funext s; simp [k, Function.comp_def]
      · simp only [Complex.real_smul, zero_smul, add_zero, id, Function.comp_def, Pi.div_apply]
        push_cast; grind
    exact (hsecond.congr_of_eventuallyEq heq.symm).unique hk0
  simp only [each, Finset.sum_add_distrib, ← Finset.mul_sum]
  have hsq : ∑ i, inner ℝ x (b i) ^ 2 = ‖x‖ ^ 2 := by
    simpa [real_inner_comm] using b.sum_sq_inner_right x
  have h1 : ∑ i, (inner ℝ x (b i) / ‖x‖) ^ 2 = 1 := by
    simp only [div_pow, ← Finset.sum_div, hsq]; grind
  have h2 : ∑ i, (1 / ‖x‖ - inner ℝ x (b i) ^ 2 / ‖x‖ ^ 3) = ((Module.finrank ℝ E : ℝ) - 1) / ‖x‖ := by
    rw [Finset.sum_sub_distrib, Finset.sum_const, ← Finset.sum_div, hsq, Finset.card_univ, Fintype.card_fin,
      nsmul_eq_mul]
    grind
  have h1' : ∑ i, ((inner ℝ x (b i) / ‖x‖ : ℝ) : ℂ) ^ 2 = 1 := by exact_mod_cast h1
  have h2' : ∑ i, ((1 / ‖x‖ - inner ℝ x (b i) ^ 2 / ‖x‖ ^ 3 : ℝ) : ℂ)
      = ((Module.finrank ℝ E : ℂ) - 1) / (‖x‖ : ℂ) := by exact_mod_cast h2
  rw [h1', h2']; ring

/-- **The solutions that are the same on all sides.** Away from its centre, a wave with (r·g)'' = −k²·(r·g) is two
halves, e^(ikr)/r and e^(−ikr)/r; with k = 0 it is a/r + b.

Rests on: mathematics only. -/
theorem roundSolutions {g : ℝ → ℂ} (hc : ContDiffOn ℝ 2 g (Ioi 0)) {k : ℂ}
    (heq : ∀ r : ℝ, 0 < r → r * deriv (deriv g) r + 2 * deriv g r = -k ^ 2 * (r * g r)) :
    ∃ A B : ℂ, ∀ r : ℝ, 0 < r →
      (k ≠ 0 → g r = (A * Complex.exp (Complex.I * k * r) + B * Complex.exp (-Complex.I * k * r)) / r) ∧
      (k = 0 → g r = A / r + B) :=
  by
  let u : ℝ → ℂ := fun r => r * g r
  let u' : ℝ → ℂ := fun r => g r + r * deriv g r
  have hid : ∀ r : ℝ, HasDerivAt (fun y : ℝ => (y : ℂ)) 1 r := fun r => by
    simpa using (hasDerivAt_id r).ofReal_comp
  have hu : ∀ r, 0 < r → HasDerivAt u (u' r) r := fun r hr => by
    have := (hid r).mul (changesOf hc hr).1
    simp only [one_mul] at this
    exact this
  have hu' : ∀ r, 0 < r → HasDerivAt u' (-k ^ 2 * u r) r := fun r hr =>
    ((changesOf hc hr).1.add ((hid r).mul (changesOf hc hr).2)).congr_deriv (by
      simp only [u]; linear_combination heq r hr)
  have const : ∀ (F F' : ℝ → ℂ), (∀ r, 0 < r → HasDerivAt F (F' r) r) → (∀ r, 0 < r → F' r = 0) →
      ∃ a, ∀ r, 0 < r → F r = a := fun F F' hF h0 =>
    (isOpen_Ioi (a := (0 : ℝ))).exists_is_const_of_deriv_eq_zero isPreconnected_Ioi
      (fun r (hr : 0 < r) => (hF r hr).differentiableAt.differentiableWithinAt)
      (fun r (hr : 0 < r) => by rw [(hF r hr).deriv, h0 r hr]; rfl)
  by_cases hk : k = 0
  · subst hk
    obtain ⟨a, ha⟩ := const u' (fun r => -0 ^ 2 * u r) hu' (fun r _ => by simp)
    obtain ⟨c, hc'⟩ := const (fun r => u r - a * r) (fun r => u' r - a)
      (fun r hr => by
        have := (hu r hr).sub ((hid r).const_mul a)
        simp only [mul_one] at this
        exact this)
      (fun r hr => by simp [ha r hr])
    refine ⟨c, a, fun r hr => ⟨fun h => absurd rfl h, fun _ => ?_⟩⟩
    have h := hc' r hr
    have hr0 : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hr.ne'
    simp only [u] at h
    rw [← h]; grind
  · have hP : ∀ σ : ℂ, σ ^ 2 = 1 → ∃ a, ∀ r, 0 < r →
        (u' r + σ * Complex.I * k * u r) * Complex.exp (-σ * Complex.I * k * r) = a := fun σ hσ =>
      const (fun r => (u' r + σ * Complex.I * k * u r) * Complex.exp (-σ * Complex.I * k * r)) (fun _ => 0)
        (fun r hr => by
          have h1 := ((hu' r hr).add ((hu r hr).const_mul (σ * Complex.I * k))).mul
            (((hasDerivAt_id (r : ℂ)).const_mul (-σ * Complex.I * k)).cexp.comp_ofReal)
          refine h1.congr_deriv ?_
          simp only [id, mul_one, Pi.add_apply]
          linear_combination (Complex.exp (-σ * Complex.I * k * r) * k ^ 2 * u r) * hσ
            + (-Complex.exp (-σ * Complex.I * k * r) * σ ^ 2 * k ^ 2 * u r) * Complex.I_sq)
        (fun _ _ => rfl)
    obtain ⟨p, hp⟩ := hP 1 (by norm_num)
    obtain ⟨q, hq⟩ := hP (-1) (by norm_num)
    refine ⟨p / (2 * Complex.I * k), -q / (2 * Complex.I * k), fun r hr => ⟨fun _ => ?_, fun h => absurd h hk⟩⟩
    have hr0 : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hr.ne'
    have h2k : 2 * Complex.I * k ≠ 0 := by simp [hk, Complex.I_ne_zero]
    have e1 : Complex.exp (-1 * Complex.I * k * r) * Complex.exp (Complex.I * k * r) = 1 := by
      rw [← Complex.exp_add]; ring_nf; exact Complex.exp_zero
    have e2 : Complex.exp (-(-1) * Complex.I * k * r) * Complex.exp (-Complex.I * k * r) = 1 := by
      rw [← Complex.exp_add]; ring_nf; exact Complex.exp_zero
    have hp' : p * Complex.exp (Complex.I * k * r) = u' r + Complex.I * k * u r := by
      rw [← hp r hr, mul_assoc, e1, mul_one]; ring
    have hq' : q * Complex.exp (-Complex.I * k * r) = u' r - Complex.I * k * u r := by
      rw [← hq r hr, mul_assoc, e2, mul_one]; ring
    simp only [u, u'] at hp' hq'
    rw [eq_div_iff hr0, div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, eq_div_iff h2k]
    linear_combination (-1 : ℂ) * hp' + hq'

/-- **A wave with one beat that is the same on all sides**: away from its centre, at every time, its size `g` at the
distance, times one beat at the rate W/ħ.

Rests on: his words on standing waves (msg_2311); the same on all sides is the writer's (the plan, step 3). -/
def IsRoundWithOneBeat (ħ W : ℝ) (g : ℝ → ℂ) (ψ : ℝ → E → ℂ) : Prop :=
  ContDiffOn ℝ 2 g (Ioi 0) ∧ ∀ t x, x ≠ 0 → ψ t x = g ‖x‖ * Complex.exp (-Complex.I * W * t / ħ)

/-- **Step 3.** A round wave with one beat that follows Schrödinger's equation, in three distances, has
(r·g)'' = −k²·(r·g), with ((ħC)²/(2·energy))·k² = W − shared.

Rests on: `Schrodinger`, `roundLaplacian`, and mathematics. -/
theorem roundWaveEquation (h3 : Module.finrank ℝ E = 3) {ħ C shared energy W : ℝ} (hħ : ħ ≠ 0)
    (hK : (ħ * C) ^ 2 / (2 * energy) ≠ 0) {g : ℝ → ℂ} {ψ : ℝ → E → ℂ} (hS : Schrodinger ħ C shared energy ψ)
    (hR : IsRoundWithOneBeat ħ W g ψ) {k : ℂ} (hk : (((ħ * C) ^ 2 / (2 * energy) : ℝ) : ℂ) * k ^ 2 = W - shared)
    (r : ℝ) (hr : 0 < r) : r * deriv (deriv g) r + 2 * deriv g r = -k ^ 2 * (r * g r) :=
  by
  have : Nontrivial E := Module.finrank_pos_iff.1 (by rw [h3]; norm_num)
  obtain ⟨x₀, hx₀⟩ := exists_ne (0 : E)
  set x : E := (r / ‖x₀‖) • x₀ with hx
  have hxr : ‖x‖ = r := by
    rw [hx, norm_smul, Real.norm_eq_abs, abs_div, abs_of_pos hr, abs_norm]
    exact div_mul_cancel₀ r (norm_ne_zero_iff.2 hx₀)
  have hx0 : x ≠ 0 := by rw [← norm_ne_zero_iff, hxr]; exact hr.ne'
  obtain ⟨w, hw, hsch⟩ := hS 0 x hx0
  have hnear : ψ 0 =ᶠ[𝓝 x] fun y => g ‖y‖ := by
    filter_upwards [isOpen_ne.mem_nhds hx0] with y hy
    simp [hR.2 0 y hy]
  have hΔ : Δ (ψ 0) x = deriv (deriv g) r + 2 / (r : ℂ) * deriv g r := by
    rw [(InnerProductSpace.laplacian_congr_nhds hnear).eq_of_nhds, roundLaplacian hR.1 hx0, hxr, h3]
    norm_num
  have hd : HasDerivAt (fun s => ψ s x) (-Complex.I * W / ħ * g r) 0 := by
    have h := ((((hasDerivAt_id ((0 : ℝ) : ℂ)).const_mul (-Complex.I * W / ħ)).cexp).comp_ofReal).const_mul (g r)
    refine (h.congr_of_eventuallyEq (Eventually.of_forall fun s => ?_)).congr_deriv ?_
    · rw [hR.2 s x hx0, hxr]; simp only [id]; congr 2; (try ring)
    · simp only [id, Complex.ofReal_zero, mul_zero, Complex.exp_zero, one_mul, mul_one]; ring
  rw [hw.unique hd, hΔ, hR.2 0 x hx0, hxr] at hsch
  simp only [Complex.ofReal_zero, mul_zero, zero_div, Complex.exp_zero, mul_one] at hsch
  have hr0 : (r : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hr.ne'
  have hħ0 : (ħ : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hħ
  have hK0 : (((ħ * C) ^ 2 / (2 * energy) : ℝ) : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hK
  have hIW : Complex.I * ↑ħ * (-Complex.I * ↑W / ↑ħ * g r) = ↑W * g r := by
    rw [show Complex.I * ↑ħ * (-Complex.I * ↑W / ↑ħ * g r)
        = -(Complex.I * Complex.I) * (↑ħ / ↑ħ) * ↑W * g r by ring, div_self hħ0, Complex.I_mul_I]
    ring
  rw [hIW] at hsch
  have hrr : (r : ℂ) * (r : ℂ)⁻¹ = 1 := mul_inv_cancel₀ hr0
  apply mul_left_cancel₀ hK0
  linear_combination (r : ℂ) * hsch + ((r : ℂ) * g r) * hk
    + (-2 * (((ħ * C) ^ 2 / (2 * energy) : ℝ) : ℂ) * deriv g r) * hrr

end WaveChain

end

/-!
# Step 4, and the joins: what the gravity and dark matter chains took as given

Each particle's wave falls as one over the distance (steps 1 to 3), so its overlap with every other is of the kind the
gravity chain is about; the extra space gives the volume of an outcome as 1 + η·(the whole overlap). Written by
Claude, 21 December 2026.
-/

section

open Filter Topology MeasureTheory Set

namespace WaveChain

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- **On its way.** Of the two halves of a round wave (`roundSolutions`), it has only one: only the half going out,
or only the half coming in.

Rests on: `roundSolutions`; that a wave on its way is one half is the writer's, after his words that a photon has
energy and that's enough (msg_2315). The plan (msg_2314) left light as given. -/
def OneWay (k : ℝ) (g : ℝ → ℂ) : Prop :=
  ∀ A B : ℂ, (∀ r : ℝ, 0 < r →
    g r = (A * Complex.exp (Complex.I * k * r) + B * Complex.exp (-Complex.I * k * r)) / r) → A = 0 ∨ B = 0

/-- **Definition 3. The wave of a particle.** It follows Schrödinger's equation with its energy; it has one beat and
is the same on all sides; and it is at rest and fades far away, or it is on its way. A photon is a wave of this kind:
it has energy, and that's enough (his words, msg_2315).

Rests on: `Schrodinger` (step 2), `IsRoundWithOneBeat` and `OneWay` (step 3); "at rest" is W = the shared beat. -/
def IsWaveOfAParticle (ħ C shared energy : ℝ) (ψ : ℝ → E → ℂ) : Prop :=
  Schrodinger ħ C shared energy ψ ∧ ∃ (W : ℝ) (g : ℝ → ℂ), IsRoundWithOneBeat ħ W g ψ ∧
    ((W = shared ∧ Tendsto g atTop (𝓝 0)) ∨
      ∃ k : ℝ, k ≠ 0 ∧ (ħ * C) ^ 2 / (2 * energy) * k ^ 2 = W - shared ∧ OneWay k g)

/-- **The chance is the square of the size of the wave.** Rests on: the definition he pasted (msg_2288). -/
def chanceOf (ψ : ℝ → E → ℂ) : ℝ → E → ℝ := fun s x => ‖ψ s x‖ ^ 2

/-- **Each wave falls as one over the distance**, exactly, at every time and every distance from its centre.

Rests on: `roundWaveEquation` and `roundSolutions` (steps 2 and 3), and mathematics. -/
theorem fallsAsOneOverR (h3 : Module.finrank ℝ E = 3) {ħ C shared energy : ℝ} (hħ : ħ ≠ 0)
    (hK : (ħ * C) ^ 2 / (2 * energy) ≠ 0) {ψ : ℝ → E → ℂ} (h : IsWaveOfAParticle ħ C shared energy ψ) :
    ∃ a : ℝ, ∀ t (x : E), x ≠ 0 → ‖ψ t x‖ = a / ‖x‖ :=
  by
  obtain ⟨hS, W, g, hR, hcase⟩ := h
  have hbeat : ∀ t : ℝ, ‖Complex.exp (-Complex.I * W * t / ħ)‖ = 1 := fun t => by
    rw [show -Complex.I * W * t / ħ = ((-W * t / ħ : ℝ) : ℂ) * Complex.I by push_cast; ring]
    exact Complex.norm_exp_ofReal_mul_I _
  rcases hcase with hrest | ⟨k, hk0, hk, hway⟩
  · obtain ⟨A, B, hAB⟩ := roundSolutions hR.1 (k := 0)
      (roundWaveEquation h3 hħ hK hS hR (k := 0) (by simp [hrest.1]))
    have hB : B = 0 := by
      have hinv : Tendsto (fun r : ℝ => A / (r : ℂ)) atTop (𝓝 0) := by
        have := ((Complex.continuous_ofReal.tendsto 0).comp tendsto_inv_atTop_zero).const_mul A
        simpa [Function.comp_def, div_eq_mul_inv] using this
      have h1 : Tendsto (fun r : ℝ => g r - A / r) atTop (𝓝 B) :=
        tendsto_const_nhds.congr' (by
          filter_upwards [eventually_gt_atTop 0] with r hr
          rw [(hAB r hr).2 rfl]; ring)
      have h2 := hrest.2.sub hinv
      rw [sub_zero] at h2
      exact tendsto_nhds_unique h1 h2
    refine ⟨‖A‖, fun t x hx => ?_⟩
    rw [hR.2 t x hx, (hAB _ (norm_pos_iff.2 hx)).2 rfl, hB, add_zero, norm_mul, hbeat, mul_one, norm_div,
      Complex.norm_real, norm_norm]
  · have hout : ∀ r : ℝ, ‖Complex.exp (Complex.I * k * r)‖ = 1 := fun r => by
      rw [show Complex.I * k * r = ((k * r : ℝ) : ℂ) * Complex.I by push_cast; ring]
      exact Complex.norm_exp_ofReal_mul_I _
    have hin : ∀ r : ℝ, ‖Complex.exp (-Complex.I * k * r)‖ = 1 := fun r => by
      rw [show -Complex.I * k * r = ((-k * r : ℝ) : ℂ) * Complex.I by push_cast; ring]
      exact Complex.norm_exp_ofReal_mul_I _
    obtain ⟨A, B, hAB⟩ := roundSolutions hR.1 (k := k)
      (roundWaveEquation h3 hħ hK hS hR (k := k) (by exact_mod_cast hk))
    have hk' : (k : ℂ) ≠ 0 := Complex.ofReal_ne_zero.2 hk0
    have hform : ∀ r : ℝ, 0 < r →
        g r = (A * Complex.exp (Complex.I * k * r) + B * Complex.exp (-Complex.I * k * r)) / r :=
      fun r hr => (hAB r hr).1 hk'
    rcases hway A B hform with hA | hB
    · refine ⟨‖B‖, fun t x hx => ?_⟩
      rw [hR.2 t x hx, hform _ (norm_pos_iff.2 hx), hA]
      simp only [zero_mul, zero_add, norm_mul, norm_div, hbeat, hin, mul_one, Complex.norm_real, norm_norm]
    · refine ⟨‖A‖, fun t x hx => ?_⟩
      rw [hR.2 t x hx, hform _ (norm_pos_iff.2 hx), hB]
      simp only [zero_mul, add_zero, norm_mul, norm_div, hbeat, hout, mul_one, Complex.norm_real, norm_norm]

variable [MeasurableSpace E] [BorelSpace E]

/-- **The join for gravity.** The overlap of the chances of two particles' waves, in uncurved volume, is an overlap of
the kind the gravity chain is about (`IsOverlap`): the gravity chain's given closes.

Rests on: `fallsAsOneOverR`, `IsOverlap` (the gravity chain), and mathematics (no single place has a volume above
zero; the volume scales as the cube in three distances). -/
theorem overlapOfParticles (h3 : Module.finrank ℝ E = 3) (μ : Measure E) [μ.IsAddHaarMeasure] {ħ C : ℝ} (hħ : ħ ≠ 0)
    {s₁ e₁ s₂ e₂ : ℝ} (hK₁ : (ħ * C) ^ 2 / (2 * e₁) ≠ 0) (hK₂ : (ħ * C) ^ 2 / (2 * e₂) ≠ 0) {ψ₁ ψ₂ : ℝ → E → ℂ}
    (h₁ : IsWaveOfAParticle ħ C s₁ e₁ ψ₁) (h₂ : IsWaveOfAParticle ħ C s₂ e₂ ψ₂) (τ : ℝ) :
    GravityChain.Level2.IsOverlap (GravityChain.Level2.overlapAt μ (chanceOf ψ₁) (chanceOf ψ₂) τ) :=
  by
  have : Nontrivial E := Module.finrank_pos_iff.1 (by rw [h3]; norm_num)
  obtain ⟨a₁, ha₁⟩ := fallsAsOneOverR h3 hħ hK₁ h₁
  obtain ⟨a₂, ha₂⟩ := fallsAsOneOverR h3 hħ hK₂ h₂
  -- the same sizes, with the value 0 at the centre itself: a single place, of no volume
  let φ₁ : ℝ → E → ℂ := fun _ x => ((a₁ / ‖x‖ : ℝ) : ℂ)
  let φ₂ : ℝ → E → ℂ := fun _ x => ((a₂ / ‖x‖ : ℝ) : ℂ)
  have hsc : ∀ (a t : ℝ) (x : E), 0 < t → ‖((a / ‖t • x‖ : ℝ) : ℂ)‖ = t⁻¹ * ‖((a / ‖x‖ : ℝ) : ℂ)‖ :=
    fun a t x ht => by
      rw [norm_smul, Real.norm_of_nonneg ht.le]
      simp only [Complex.norm_real, Real.norm_eq_abs, abs_div, abs_mul, abs_norm, abs_of_pos ht]
      ring
  refine ⟨μ, φ₁, φ₂, τ, fun t ht => ?_, ?_, fun t x ht => hsc a₁ t x ht, fun t x ht => hsc a₂ t x ht,
    fun x => by simp [φ₁], fun x => by simp [φ₂], ?_⟩
  · rw [Measure.map_addHaar_smul μ ht.ne', h3, abs_of_pos (inv_pos.2 (pow_pos ht 3))]
  · simp
  · funext R
    simp only [GravityChain.Level2.overlapAt, GravityChain.Level2.overlap, chanceOf]
    refine integral_congr_ae ?_
    filter_upwards [compl_mem_ae_iff.2 (measure_singleton (μ := μ) (0 : E)),
      compl_mem_ae_iff.2 (measure_singleton (μ := μ) R)] with x h0 hR
    have hx : x ≠ 0 := h0
    have hxR : x - R ≠ 0 := sub_ne_zero.2 hR
    simp only [φ₁, φ₂, ha₁ τ x hx, ha₂ τ (x - R) hxR, Complex.norm_real, Real.norm_eq_abs, sq_abs]

omit [InnerProductSpace ℝ E] [FiniteDimensional ℝ E] in
/-- **Step 4. The extra space gives the whole overlap.** The extra space at a place goes with the other objects'
chances there, `η` times their total (the plan he said yes to, msg_2314; "It's just the curvature", msg_2296). The
first wave's chance `p`, added up over that space, is its own total plus η times its overlap with each of the
others; when its own total is 1, that is the gravity chain's volume factor of an outcome, with f(s) = 1 + η·s.
It is written `η`, not to mix it with the `κ` of definition 1; η is zero or more.

Rests on: premise 3 (the Collapse picks by the chance times the volume), the extra space as just said, and
mathematics. That the extra spaces of several others add up is the writer's (the plan has one 2nd object). -/
theorem extraSpace (μ : Measure E) {ι : Type} [Fintype ι] (p : ℝ → E → ℝ) (others : ι → ℝ → E → ℝ) (y : ι → E)
    (τ : ℝ) {η : ℝ} (hη : 0 ≤ η) (hp : Integrable (p τ) μ) (hm : ∀ i, Measurable (others i τ))
    (hpos : ∀ i x, 0 ≤ others i τ x)
    (hpq : ∀ i, Integrable (fun x => p τ x * others i τ (x - y i)) μ) (hone : ∫ x, p τ x ∂μ = 1) :
    ∫ x, p τ x ∂(μ.withDensity fun x => ENNReal.ofReal (1 + η * ∑ i, others i τ (x - y i)))
      = GravityChain.Level2.volumeFactor (fun s => 1 + η * s)
          (fun i R => GravityChain.Level2.overlapAt μ p (others i) τ R) y :=
  by
  have hnn : ∀ x, 0 ≤ 1 + η * ∑ i, others i τ (x - y i) := fun x =>
    add_nonneg zero_le_one (mul_nonneg hη (Finset.sum_nonneg fun i _ => hpos i _))
  have hmeas : Measurable fun x => ENNReal.ofReal (1 + η * ∑ i, others i τ (x - y i)) :=
    ENNReal.measurable_ofReal.comp
      (((Finset.measurable_sum Finset.univ fun i _ => (hm i).comp (measurable_id.sub_const (y i))).const_mul
        η).const_add 1)
  have hpt : ∀ x, (ENNReal.ofReal (1 + η * ∑ i, others i τ (x - y i))).toReal • p τ x
      = p τ x + ∑ i, η * (p τ x * others i τ (x - y i)) := fun x => by
    have : ∑ i, η * (p τ x * others i τ (x - y i)) = η * (∑ i, others i τ (x - y i)) * p τ x := by
      rw [Finset.mul_sum, Finset.sum_mul]; exact Finset.sum_congr rfl fun i _ => by ring
    rw [ENNReal.toReal_ofReal (hnn x), smul_eq_mul, this]; ring
  have hint : ∀ i ∈ Finset.univ, Integrable (fun x => η * (p τ x * others i τ (x - y i))) μ :=
    fun i _ => (hpq i).const_mul η
  rw [integral_withDensity_eq_integral_toReal_smul hmeas (ae_of_all _ fun _ => ENNReal.ofReal_lt_top),
    integral_congr_ae (ae_of_all _ hpt), integral_add hp (integrable_finsetSum _ hint),
    integral_finsetSum _ hint, hone]
  simp only [GravityChain.Level2.volumeFactor, GravityChain.Level2.overlapAt, GravityChain.Level2.overlap,
    integral_const_mul, Finset.mul_sum]

end WaveChain

end

/-!
# The main statement

His sentence (msg_2311): "The standing waves from each particle are the interference pattern of it taking all possible
paths." Level 1 is the logic of the claim, with blanks; level 2 fills them from steps 1 to 4, and closes what the
gravity and dark matter chains took as given.
-/

section

open Filter Topology MeasureTheory

namespace WaveChain

namespace Level1

/-- **Target 1. The wave of a particle.** A wave that is the sum over all its paths is the wave of a particle.

Rests on: nothing on this level; level 2 fills the blanks. -/
def ParticleTarget {Wave : Type} (IsSumOfAllItsPaths IsTheWaveOfAParticle : Wave → Prop) : Prop :=
  ∀ ψ, IsSumOfAllItsPaths ψ → IsTheWaveOfAParticle ψ

/-- **Target 2. What gravity's overlap takes.** Any two waves of particles overlap the way gravity needs.

Rests on: nothing on this level; level 2 fills the blanks. -/
def OverlapTarget {Wave : Type} (IsTheWaveOfAParticle : Wave → Prop) (OverlapForGravity : Wave → Wave → Prop) :
    Prop :=
  ∀ ψ₁ ψ₂, IsTheWaveOfAParticle ψ₁ → IsTheWaveOfAParticle ψ₂ → OverlapForGravity ψ₁ ψ₂

/-- **The join.** Every two waves that are each the sum over all their paths overlap the way gravity needs.

Rests on: the two targets, by logic alone. -/
theorem interference {Wave : Type} (IsSumOfAllItsPaths IsTheWaveOfAParticle : Wave → Prop)
    (OverlapForGravity : Wave → Wave → Prop) (target1 : ParticleTarget IsSumOfAllItsPaths IsTheWaveOfAParticle)
    (target2 : OverlapTarget IsTheWaveOfAParticle OverlapForGravity) :
    ∀ ψ₁ ψ₂, IsSumOfAllItsPaths ψ₁ → IsSumOfAllItsPaths ψ₂ → OverlapForGravity ψ₁ ψ₂ :=
  fun ψ₁ ψ₂ h₁ h₂ => target2 ψ₁ ψ₂ (target1 ψ₁ h₁) (target1 ψ₂ h₂)

end Level1

namespace Level2

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]

/-- **Definition 1. The sum over all its paths.** The wave is the sum over all its paths (`IsSumOfAllPaths`), for
some short steps whose rule keeps the energy in a closed box with the same directions (nothing is lost, msg_2312); as
the steps get short, `c a · a²` settles to `κ`, with `κ.im ≠ 0`. Away from its centre it is smooth, and it stands:
round with one beat, at rest and fading or on its way.

Rests on: `allPaths`, `ShortSteps`, `IsSumOfAllPaths`, the box of `conservationFixesTheRule`, `IsRoundWithOneBeat`,
`OneWay`. -/
def IsSumOfAllItsPaths {D G : Type} [Fintype D] [AddCommGroup G] [Fintype G] (v : OrthonormalBasis D ℝ E) (e : D → G)
    (ħ C : ℝ) (ψ : ℝ → E → ℂ) : Prop :=
  ∃ (A : ℝ → ℝ → Step D → ℂ) (b κ : ℂ) (c : ℝ → ℂ) (energy : ℝ → (ℝ → G → ℂ) → ℝ → ℝ),
    (∀ a, 0 < a → ShortSteps (A a) b (c a)) ∧
    (∀ a φ, HasOneBeat φ → ∃ u : ℝ, u ≠ 0 ∧ ∀ t, energy a φ t = u * howMuch (φ t)) ∧
    (∀ a, 0 < a → ∀ φ, FollowsTheRule e b (c a) φ → ∀ t, energy a φ t = energy a φ 0) ∧
    Tendsto (fun a : ℝ => c a * (a : ℂ) ^ 2) (𝓝[>] 0) (𝓝 κ) ∧ κ.im ≠ 0 ∧
    IsSumOfAllPaths v A ψ ∧ (∀ t x, x ≠ 0 → ContDiffAt ℝ 2 (ψ t) x) ∧
    ∃ (W : ℝ) (g : ℝ → ℂ), IsRoundWithOneBeat ħ W g ψ ∧ ((W = -ħ * b.im ∧ Tendsto g atTop (𝓝 0)) ∨
      ∃ k : ℝ, k ≠ 0 ∧ ħ * κ.im * k ^ 2 = W + ħ * b.im ∧ OneWay k g)

/-- **Definition 2. What gravity's overlap takes: the wave of a particle.** For some shared beat and some energy, it
is the wave of a particle (`IsWaveOfAParticle`), and the number in front of its second changes isn't zero.

Rests on: `IsWaveOfAParticle`. -/
def IsTheWaveOfAParticle (ħ C : ℝ) (ψ : ℝ → E → ℂ) : Prop :=
  ∃ shared energy : ℝ, (ħ * C) ^ 2 / (2 * energy) ≠ 0 ∧ IsWaveOfAParticle ħ C shared energy ψ

/-- **Target 1 with the blanks filled in: the Schrödinger derivation.** Conservation fixes the rule (nothing is lost),
the rule becomes Schrödinger's equation with the shared beat −ħ·b.im and the energy ħ·C²/(2·κ.im), and the wave is
the wave of a particle.

Rests on: `conservationFixesTheRule`, `schrodinger`, and mathematics. -/
theorem target1 {D G : Type} [Fintype D] [AddCommGroup G] [Fintype G] (v : OrthonormalBasis D ℝ E) (e : D → G)
    (he : ∃ d, e d ≠ 0) {ħ C : ℝ} (hħ : ħ ≠ 0) (hC : C ≠ 0) :
    Level1.ParticleTarget (IsSumOfAllItsPaths v e ħ C) (IsTheWaveOfAParticle ħ C) :=
  by
  rintro ψ ⟨A, b, κ, c, energy, steps, goes, conserved, hκ, hκ0, paths, smooth, W, g, hR, hcase⟩
  have hb := (conservationFixesTheRule he (energy 1) (goes 1) (conserved 1 one_pos)).1
  have hc : ∀ a, 0 < a → (c a).re = 0 := fun a ha =>
    (conservationFixesTheRule he (energy a) (goes a) (conserved a ha)).2
  have hK : (ħ * C) ^ 2 / (2 * (ħ * C ^ 2 / (2 * κ.im))) = ħ * κ.im := energyForm hħ hC hκ0
  refine ⟨-ħ * b.im, ħ * C ^ 2 / (2 * κ.im), by rw [hK]; exact mul_ne_zero hħ hκ0,
    schrodinger v hħ hC steps hb hc hκ paths smooth, W, g, hR, ?_⟩
  rcases hcase with hrest | ⟨k, hk0, hk, hway⟩
  · exact Or.inl hrest
  · exact Or.inr ⟨k, hk0, by linear_combination hk + k ^ 2 * hK, hway⟩

variable [MeasurableSpace E] [BorelSpace E]

/-- **What gravity's overlap is.** The overlap of the two chances is of the gravity chain's kind.

Rests on: the gravity chain's `IsOverlap` and `overlapAt`, brought in and not copied; `chanceOf`. -/
def OverlapForGravity (μ : Measure E) (τ : ℝ) (ψ₁ ψ₂ : ℝ → E → ℂ) : Prop :=
  GravityChain.Level2.IsOverlap (GravityChain.Level2.overlapAt μ (chanceOf ψ₁) (chanceOf ψ₂) τ)

/-- **Target 2 with the blanks filled in.** Any two waves of particles overlap the way gravity needs.

Rests on: `overlapOfParticles`. -/
theorem target2 (h3 : Module.finrank ℝ E = 3) (μ : Measure E) [μ.IsAddHaarMeasure] {ħ C : ℝ} (hħ : ħ ≠ 0) (τ : ℝ) :
    Level1.OverlapTarget (IsTheWaveOfAParticle (E := E) ħ C) (OverlapForGravity μ τ) :=
  fun _ _ ⟨_, _, hK₁, h₁⟩ ⟨_, _, hK₂, h₂⟩ => overlapOfParticles h3 μ hħ hK₁ hK₂ h₁ h₂ τ

/-- **The main statement.** The standing wave of each particle is the interference pattern of it taking all possible
paths (his sentence, msg_2311); so every two of them overlap the way gravity needs.

Rests on: the definitions above, the two targets, and the join. -/
theorem interference (h3 : Module.finrank ℝ E = 3) (μ : Measure E) [μ.IsAddHaarMeasure] {D G : Type} [Fintype D]
    [AddCommGroup G] [Fintype G] (v : OrthonormalBasis D ℝ E) (e : D → G) (he : ∃ d, e d ≠ 0) {ħ C : ℝ}
    (hħ : ħ ≠ 0) (hC : C ≠ 0) (τ : ℝ) :
    ∀ ψ₁ ψ₂, IsSumOfAllItsPaths v e ħ C ψ₁ → IsSumOfAllItsPaths v e ħ C ψ₂ → OverlapForGravity μ τ ψ₁ ψ₂ :=
  Level1.interference _ _ _ (target1 v e he hħ hC) (target2 h3 μ hħ τ)

/-- **The gravity chain, with its given closed.** For one particle (`none`) and any finite number of others, each the
sum over all its paths, light included: the offset falls as the inverse square far apart, and it is zero at a shared
centre.

Rests on: `interference`, and the gravity chain's main statement. -/
theorem gravityFromAllPaths (h3 : Module.finrank ℝ E = 3) (μ : Measure E) [μ.IsAddHaarMeasure] {D G : Type}
    [Fintype D] [AddCommGroup G] [Fintype G] (v : OrthonormalBasis D ℝ E) (e : D → G) (he : ∃ d, e d ≠ 0) {ħ C : ℝ}
    (hħ : ħ ≠ 0) (hC : C ≠ 0) {Others : Type} [Fintype Others] {ψ : Option Others → ℝ → E → ℂ}
    (h : ∀ j, IsSumOfAllItsPaths v e ħ C (ψ j)) (τ : ℝ) :
    GravityChain.Level2.OffsetFallsAsTheInverseSquare
        (fun k => GravityChain.Level2.overlapAt μ (chanceOf (ψ none)) (chanceOf (ψ (some k))) τ) ∧
      GravityChain.Level2.ZeroAtASharedCentre
        (fun k => GravityChain.Level2.overlapAt μ (chanceOf (ψ none)) (chanceOf (ψ (some k))) τ) :=
  GravityChain.Level2.gravityFromTheOverlap _ fun k =>
    interference h3 μ v e he hħ hC τ _ _ (h none) (h (some k))

/-- **The dark matter chain, with its given closed.** Dark matter can't be observed, but it provides gravitational
force: his formula (msg_2216), with no hypothesis on the overlaps. Every fluctuation is the sum over all its paths,
with its own steps and its own energy.

Rests on: `interference`, and the dark matter chain's main statement. -/
theorem darkMatterFromAllPaths (h3 : Module.finrank ℝ E = 3) (μ : Measure E) [μ.IsAddHaarMeasure] {D G : Type}
    [Fintype D] [AddCommGroup G] [Fintype G] (v : OrthonormalBasis D ℝ E) (e : D → G) (he : ∃ d, e d ≠ 0) {ħ C : ℝ}
    (hħ : ħ ≠ 0) (hC : C ≠ 0) {Fluctuation Site Response : Type} {Route : Response → Type}
    [∀ j, MeasurableSpace (Route j)] [MeasurableSpace Site] {ψ : Fluctuation → ℝ → E → ℂ}
    (h : ∀ x, IsSumOfAllItsPaths v e ħ C (ψ x)) (τ : ℝ) (ρ : ∀ j, Measure (Route j)) (ν : Measure Site)
    (volume : Response → Fluctuation → ℝ) (earlier : ∀ j, Fluctuation → Route j → ℂ)
    (receiver : ∀ j, Route j → Site → ℂ) (incident : ∀ j, Fluctuation → Route j → Site → ℂ)
    (sent : ∀ j, Route j → Site → ℂ) (wave : Fluctuation → Site → ℂ) :
    ∀ x, DarkMatterChain.Level2.IsDarkMatter sent wave x →
      ¬ DarkMatterChain.Level2.CanBeObserved ρ ν volume earlier receiver incident sent wave x ∧
        DarkMatterChain.Level2.ProvidesGravity μ τ (fun x => chanceOf (ψ x)) x :=
  DarkMatterChain.Level2.darkMatter μ τ _ ρ ν volume earlier receiver incident sent wave
    fun x y _ => interference h3 μ v e he hħ hC τ _ _ (h y) (h x)

end Level2

end WaveChain

end

#print axioms WaveChain.conservationFixesTheRule
#print axioms WaveChain.nothingIsLost
#print axioms WaveChain.schrodinger
#print axioms WaveChain.fallsAsOneOverR
#print axioms WaveChain.overlapOfParticles
#print axioms WaveChain.extraSpace
#print axioms WaveChain.Level2.interference
#print axioms WaveChain.Level2.gravityFromAllPaths
#print axioms WaveChain.Level2.darkMatterFromAllPaths
