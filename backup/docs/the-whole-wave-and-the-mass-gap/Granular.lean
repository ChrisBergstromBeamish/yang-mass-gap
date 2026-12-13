import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Analysis.SpecialFunctions.Exp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp

/-!
# A patchwise lower bound for a real scalar wave

The patches may be subsets of continuous space. Each is represented by a
finite measure, such as volume restricted to one cube. The supplied gradient
integral must control the variance. No gauge-field dynamics are assumed.
-/

namespace Granular
open MeasureTheory Set

variable {X : Type*} [MeasurableSpace X]
variable {μ : Measure X} [IsFiniteMeasure μ] {u W : X → ℝ}
variable {θ w P a G c : ℝ}

/-- The local hypotheses for a single test function. The parameter a is
its mean, and G is intended to be the integral of the squared gradient. -/
structure Patch (μ : Measure X) (u W : X → ℝ) (θ w P a G : ℝ) : Prop where
  first : Integrable u μ
  second : Integrable (fun x ↦ u x ^ 2) μ
  potential : Integrable (fun x ↦ W x * u x ^ 2) μ
  mean : (∫ x, u x ∂μ) = μ.real univ * a
  poincare : (∫ x, (u x - a) ^ 2 ∂μ) ≤ P * G
  gradient : 0 ≤ G
  nonneg : ∀ᵐ x ∂μ, 0 ≤ W x
  trapped : ∃ s : Set X, MeasurableSet s ∧ θ * μ.real univ ≤ μ.real s ∧
    (∀ᵐ x ∂μ, x ∈ s → w ≤ W x)

/-- The exact variance decomposition retains the coefficient one. -/
theorem variance (h : Patch μ u W θ w P a G) :
    Integrable (fun x ↦ (u x - a) ^ 2) μ ∧
    (∫ x, u x ^ 2 ∂μ) = (∫ x, (u x - a) ^ 2 ∂μ) + μ.real univ * a ^ 2 := by
  have e : (fun x ↦ (u x - a) ^ 2) =
      (fun x ↦ u x ^ 2 - (2 * a) * u x + a ^ 2) := by
    funext x
    ring
  have hi : Integrable (fun x ↦ u x ^ 2 - (2 * a) * u x) μ := h.second.sub (h.first.const_mul (2 * a))
  rw [e]
  refine ⟨hi.add (integrable_const _), ?_⟩
  rw [integral_add hi (integrable_const _),
      integral_sub h.second (h.first.const_mul (2 * a)),
      integral_const_mul, h.mean, integral_const, smul_eq_mul]
  ring

/-- Integration of the mean estimate on the trapped part of each patch. -/
theorem trapped_mean (h : Patch μ u W θ w P a G) (hw : 0 < w) :
    θ * μ.real univ * a ^ 2 ≤ 2 * (∫ x, (u x - a) ^ 2 ∂μ) +
      2 * (∫ x, W x * u x ^ 2 ∂μ) / w := by
  obtain ⟨s, hs, hsize, hlower⟩ := h.trapped
  have hi := (variance h).1
  have hp :
      (∫ x, s.indicator (fun _ ↦ w * a ^ 2) x ∂μ) ≤
      ∫ x, (2 * w) * (u x - a) ^ 2 + 2 * (W x * u x ^ 2) ∂μ := by
    apply integral_mono_ae ((integrable_const _).indicator hs)
      ((hi.const_mul (2 * w)).add (h.potential.const_mul 2))
    filter_upwards [hlower, h.nonneg] with x hx hW
    change s.indicator (fun _ ↦ w * a ^ 2) x ≤
      (2 * w) * (u x - a) ^ 2 + 2 * (W x * u x ^ 2)
    by_cases hxs : x ∈ s
    · rw [indicator_of_mem hxs]
      have hsquare := mul_nonneg hw.le (sq_nonneg (2 * u x - a))
      have hcomp := mul_le_mul_of_nonneg_right (hx hxs) (sq_nonneg (u x))
      nlinarith only [hsquare, hcomp]
    · rw [indicator_of_notMem hxs]
      positivity
  rw [integral_indicator hs, setIntegral_const, smul_eq_mul,
      integral_add (hi.const_mul (2 * w)) (h.potential.const_mul 2),
      integral_const_mul, integral_const_mul] at hp
  have hv := mul_le_mul_of_nonneg_right hsize (show 0 ≤ w * a ^ 2 by positivity)
  rw [← sub_le_iff_le_add', le_div_iff₀ hw]
  nlinarith only [hv, hp]

/-- Scalar inequalities shared by scalar and matrix-valued trapping. -/
theorem variance_bound {m F B T α M : ℝ}
    (hα : 0 < α) (hM : 0 ≤ M)
    (hsplit : m = F + B) (hobs : α * B ≤ 2 * M * F + 2 * T)
    (hp : F ≤ P * G) :
    m ≤ (1 + 2 * M / α) * P * G + (2 / α) * T := by
  have hc : 0 ≤ 1 + 2 * M / α := by positivity
  have hmul := mul_le_mul_of_nonneg_left hp hc
  calc
    m ≤ (1 + 2 * M / α) * F + (2 / α) * T := by
      rw [hsplit]
      field_simp
      linarith
    _ ≤ (1 + 2 * M / α) * P * G + (2 / α) * T := by
      linarith only [hmul]

/-- Exact variance and partial coverage suffice. -/
theorem patch_bound (h : Patch μ u W θ w P a G) (hθ : 0 < θ) (hw : 0 < w) :
    (∫ x, u x ^ 2 ∂μ) ≤ (1 + 2 / θ) * P * G +
      (2 / (θ * w)) * (∫ x, W x * u x ^ 2 ∂μ) := by
  have t := trapped_mean h hw
  rw [mul_div_assoc] at t
  have k := variance_bound (G := G) hθ (show (0 : ℝ) ≤ 1 by norm_num)
    (T := (∫ x, W x * u x ^ 2 ∂μ) / w) (variance h).2 (by linarith only [t]) h.poincare
  rw [mul_one] at k
  exact k.trans_eq (by ring)

/-- Lower bound for squared frequency. -/
noncomputable def floorSq (θ w P c : ℝ) : ℝ :=
  min (c ^ 2 / ((1 + 2 / θ) * P)) (θ * w / 2)

theorem floor_pos (hθ : 0 < θ) (hw : 0 < w) (hP : 0 < P) (hc : 0 < c) :
    0 < floorSq θ w P c := by
  unfold floorSq
  positivity

theorem patch_floor (h : Patch μ u W θ w P a G) (hθ : 0 < θ) (hw : 0 < w)
    (hP : 0 < P) (hc : 0 < c) :
    floorSq θ w P c * (∫ x, u x ^ 2 ∂μ) ≤
      c ^ 2 * G + ∫ x, W x * u x ^ 2 ∂μ := by
  have d := floor_pos hθ hw hP hc
  have b := mul_le_mul_of_nonneg_left (patch_bound h hθ hw) d.le
  have t : 0 ≤ ∫ x, W x * u x ^ 2 ∂μ :=
    integral_nonneg_of_ae (by
      filter_upwards [h.nonneg] with x hx
      exact mul_nonneg hx (sq_nonneg _))
  have left : floorSq θ w P c * ((1 + 2 / θ) * P) ≤ c ^ 2 :=
    (le_div_iff₀ (by positivity)).mp (min_le_left _ _)
  have right : floorSq θ w P c * (2 / (θ * w)) ≤ 1 := by
    rw [← mul_div_assoc, div_le_iff₀ (by positivity)]
    have e : floorSq θ w P c ≤ θ * w / 2 := min_le_right _ _
    linarith only [e]
  have l := mul_le_mul_of_nonneg_right left h.gradient
  have r := mul_le_mul_of_nonneg_right right t
  linarith only [b, l, r]

section Sums

variable {ι : Type*} {ν : ι → Measure X} [∀ i, IsFiniteMeasure (ν i)]
    {b g : ι → ℝ}

/-- The same positive constant controls any finite sum of patches. -/
theorem finite_floor (s : Finset ι)
    (h : ∀ i ∈ s, Patch (ν i) u W θ w P (b i) (g i))
    (hθ : 0 < θ) (hw : 0 < w) (hP : 0 < P) (hc : 0 < c) :
    floorSq θ w P c * (∑ i ∈ s, ∫ x, u x ^ 2 ∂ν i) ≤
      ∑ i ∈ s, (c ^ 2 * g i + ∫ x, W x * u x ^ 2 ∂ν i) := by
  rw [Finset.mul_sum]
  exact Finset.sum_le_sum (fun i hi ↦ patch_floor (h i hi) hθ hw hP hc)

/-- The bound persists for summable masses and energies. -/
theorem summable_floor (h : ∀ i, Patch (ν i) u W θ w P (b i) (g i))
    (hθ : 0 < θ) (hw : 0 < w) (hP : 0 < P) (hc : 0 < c)
    (hm : Summable fun i ↦ ∫ x, u x ^ 2 ∂ν i)
    (he : Summable fun i ↦ c ^ 2 * g i + ∫ x, W x * u x ^ 2 ∂ν i) :
    floorSq θ w P c * (∑' i, ∫ x, u x ^ 2 ∂ν i) ≤
      ∑' i, (c ^ 2 * g i + ∫ x, W x * u x ^ 2 ∂ν i) := by
  rw [← tsum_mul_left]
  exact (hm.mul_left _).tsum_le_tsum (fun i ↦ patch_floor (h i) hθ hw hP hc) he

/-- A countable partition represented as a sum of finite measures. The
overall measure can have infinite volume. D is the gradient density. -/
theorem global_floor [Countable ι] {D : X → ℝ}
    (h : ∀ i, Patch (ν i) u W θ w P (b i) (∫ x, D x ∂ν i))
    (hθ : 0 < θ) (hw : 0 < w) (hP : 0 < P) (hc : 0 < c)
    (hm : Integrable (fun x ↦ u x ^ 2) (Measure.sum ν))
    (hg : Integrable D (Measure.sum ν))
    (ht : Integrable (fun x ↦ W x * u x ^ 2) (Measure.sum ν)) :
    floorSq θ w P c * (∫ x, u x ^ 2 ∂Measure.sum ν) ≤
      c ^ 2 * (∫ x, D x ∂Measure.sum ν) + ∫ x, W x * u x ^ 2 ∂Measure.sum ν := by
  have sm := hasSum_integral_measure hm
  have se := ((hasSum_integral_measure hg).mul_left (c ^ 2)).add (hasSum_integral_measure ht)
  rw [← sm.tsum_eq, ← se.tsum_eq]
  exact summable_floor h hθ hw hP hc sm.summable se.summable

end Sums

/-- A nonzero mode obeying the dispersion relation and carrying an integral
positive number of action quanta has a strictly positive energy threshold. -/
theorem quantum_floor {m q d ω ℏ : ℝ} {n : ℕ} (hd : 0 < d) (hm : 0 < m)
    (hform : d * m ≤ q) (hmode : q = ω ^ 2 * m) (hω : 0 ≤ ω)
    (hn : 1 ≤ n) (hh : 0 < ℏ) :
    0 < ℏ * Real.sqrt d ∧ ℏ * Real.sqrt d ≤ n * ℏ * ω := by
  have hω' : Real.sqrt d ≤ ω :=
    Real.sqrt_le_iff.mpr ⟨hω, (le_of_mul_le_mul_right (hform.trans_eq hmode) hm)⟩
  have hnum : (1 : ℝ) ≤ n := by exact_mod_cast hn
  refine ⟨by positivity, ?_⟩
  calc
    ℏ * Real.sqrt d ≤ ℏ * ω := mul_le_mul_of_nonneg_left hω' hh.le
    _ ≤ n * ℏ * ω := by
      have k := mul_le_mul_of_nonneg_right hnum (mul_nonneg hh.le hω)
      linarith only [k]

omit [IsFiniteMeasure μ] in
/-- Arbitrarily small shares of the action are allowed. A frequency
bound is needed only on the occupied part of mode space. -/
theorem packet_floor {A ω : X → ℝ} {ℏ d : ℝ}
    (hd : 0 < d) (hh : 0 < ℏ) (ha : Integrable A μ)
    (he : Integrable (fun x ↦ ω x * A x) μ)
    (hn : ∀ᵐ x ∂μ, 0 ≤ A x) (ht : ℏ ≤ ∫ x, A x ∂μ)
    (hf : ∀ᵐ x ∂μ, 0 < A x → Real.sqrt d ≤ ω x) :
    0 < ℏ * Real.sqrt d ∧ ℏ * Real.sqrt d ≤ ∫ x, ω x * A x ∂μ := by
  refine ⟨by positivity, ?_⟩
  calc
    ℏ * Real.sqrt d ≤ (∫ x, A x ∂μ) * Real.sqrt d :=
      mul_le_mul_of_nonneg_right ht (Real.sqrt_nonneg d)
    _ = ∫ x, Real.sqrt d * A x ∂μ := by rw [integral_const_mul, mul_comm]
    _ ≤ ∫ x, ω x * A x ∂μ := by
      apply integral_mono_ae (ha.const_mul _) he
      filter_upwards [hn, hf] with x hx hf'
      rcases hx.eq_or_lt with hz | hp
      · simp [← hz]
      · exact mul_le_mul_of_nonneg_right (hf' hp) hx

omit [IsFiniteMeasure μ] in
/-- A quadratic-form version. Take Q x z = zᵀ W(x) z for real matrices.
The averaged lower bound is tested on constant vectors. The variance identity
and Poincaré bound for the vector field are inputs. -/
theorem quadratic_patch {E : Type*} [NormedAddCommGroup E]
    {Q : X → E → ℝ} {v : X → E} {z : E} {α M : ℝ}
    (hα : 0 < α) (hM : 0 ≤ M)
    (hquad : ∀ᵐ x ∂μ, ∀ y t, Q x (y + t) + Q x (y - t) = 2 * Q x y + 2 * Q x t)
    (hlo : ∀ᵐ x ∂μ, ∀ y, 0 ≤ Q x y)
    (hhi : ∀ᵐ x ∂μ, ∀ y, Q x y ≤ M * ‖y‖ ^ 2)
    (havg : ∀ y, α * (μ.real univ * ‖y‖ ^ 2) ≤ ∫ x, Q x y ∂μ)
    (hconst : Integrable (fun x ↦ Q x z) μ)
    (hpot : Integrable (fun x ↦ Q x (v x)) μ)
    (hfluct : Integrable (fun x ↦ ‖v x - z‖ ^ 2) μ)
    (hvar : (∫ x, ‖v x‖ ^ 2 ∂μ) =
      (∫ x, ‖v x - z‖ ^ 2 ∂μ) + μ.real univ * ‖z‖ ^ 2)
    (hp : (∫ x, ‖v x - z‖ ^ 2 ∂μ) ≤ P * G) :
    (∫ x, ‖v x‖ ^ 2 ∂μ) ≤ (1 + 2 * M / α) * P * G +
      (2 / α) * (∫ x, Q x (v x) ∂μ) := by
  have cmp : (∫ x, Q x z ∂μ) ≤
      ∫ x, 2 * M * ‖v x - z‖ ^ 2 + 2 * Q x (v x) ∂μ := by
    apply integral_mono_ae hconst ((hfluct.const_mul (2 * M)).add (hpot.const_mul 2))
    filter_upwards [hquad, hlo, hhi] with x hq hl hu
    change Q x z ≤ 2 * M * ‖v x - z‖ ^ 2 + 2 * Q x (v x)
    have he := hq (v x) (v x - z)
    rw [sub_sub_cancel] at he
    linarith only [he, hl (v x + (v x - z)), hu (v x - z)]
  rw [integral_add (hfluct.const_mul (2 * M)) (hpot.const_mul 2),
      integral_const_mul, integral_const_mul] at cmp
  exact variance_bound hα hM hvar ((havg z).trans cmp) hp

/-- The pointwise localization and overlap estimate in the closed-circuit
model. The independent analytic localization inequality is a separate step. -/
theorem overlap_floor {E J s : ℝ} (he : 0 < E) (hj : 0 < J) (hs : 0 ≤ s) :
    (2 / 3 : ℝ) * min (4 * E) J ≤
      4 * E / (1 + 4 * s) + J * (1 - Real.exp (-s)) := by
  have hx : s / (1 + s) ≤ 1 - Real.exp (-s) := by
    rw [Real.exp_neg, le_sub_comm, ← one_div]
    calc
      1 / Real.exp s ≤ 1 / (1 + s) :=
        one_div_le_one_div_of_le (by positivity) (by linarith [Real.add_one_le_exp s])
      _ = 1 - s / (1 + s) := by field_simp; ring
  have hy : (2 / 3 : ℝ) ≤ 1 / (1 + 4 * s) + s / (1 + s) := by
    field_simp
    nlinarith only [sq_nonneg (1 - 2 * s)]
  let d := min (4 * E) J
  have hd : 0 ≤ d := by unfold d; positivity
  have ha : d / (1 + 4 * s) ≤ 4 * E / (1 + 4 * s) :=
    div_le_div_of_nonneg_right (min_le_left _ _) (by positivity)
  have hb := mul_le_mul (show d ≤ J from min_le_right _ _) hx
    (by positivity) hj.le
  have hc := mul_le_mul_of_nonneg_left hy hd
  rw [mul_add, ← mul_div_assoc d 1, mul_one] at hc
  change (2 / 3 : ℝ) * d ≤ _
  linarith only [ha, hb, hc]

end Granular

#print axioms Granular.variance
#print axioms Granular.trapped_mean
#print axioms Granular.variance_bound
#print axioms Granular.patch_bound
#print axioms Granular.floor_pos
#print axioms Granular.patch_floor
#print axioms Granular.finite_floor
#print axioms Granular.summable_floor
#print axioms Granular.global_floor
#print axioms Granular.quantum_floor
#print axioms Granular.packet_floor
#print axioms Granular.quadratic_patch
#print axioms Granular.overlap_floor
