import D01_LC2_2_ModeConfinement
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.Topology.Algebra.Support

/-! D01.LC-2.3 [MODE-ENERGY] -/

/-!
# D01.LC-2.3 — Rest energy and inertial response

The inputs are a positive rest frequency Ω of a confined internal mode,
the positive free dispersion branch ω² = Ω² + c²k², and the calibrations
E = ℏω and p = ℏk. Here k is a signed ordinary wavenumber. The result is
conditional on those physical inputs. Spatial localization in the ordinary
coordinate would require a separate preparation or confinement hypothesis.
-/

noncomputable section
namespace D01.LC2_3
open Filter Topology

def energy (c ℏ Ω k : ℝ) : ℝ := ℏ * Real.sqrt (Ω^2 + c^2*k^2)

def mass (c ℏ Ω : ℝ) : ℝ := ℏ*Ω/c^2

variable {c ℏ Ω : ℝ}

/-- Convert the positive dispersion branch into the calibrated energy. -/
theorem from_dispersion {ω k : ℝ} (hw : 0 ≤ ω)
    (hd : ω^2 = Ω^2 + c^2*k^2) (ℏ : ℝ) :
    ℏ * ω = energy c ℏ Ω k := by
  rw [energy, ← hd, Real.sqrt_sq hw]

theorem rest_energy (hc : 0 < c) (ho : 0 < Ω) (ℏ : ℝ) :
    energy c ℏ Ω 0 = ℏ * Ω ∧ ℏ * Ω = mass c ℏ Ω * c^2 := by
  constructor
  · simp [energy, Real.sqrt_sq ho.le]
  · exact (div_mul_cancel₀ _ (pow_ne_zero 2 hc.ne')).symm

theorem mass_shell (hc : 0 < c) (ℏ Ω k : ℝ) :
    energy c ℏ Ω k ^ 2 = (mass c ℏ Ω * c^2)^2 + c^2 * (ℏ*k)^2 := by
  unfold energy mass
  rw [mul_pow, Real.sq_sqrt (by positivity), div_mul_cancel₀ _ (pow_ne_zero 2 hc.ne')]
  ring

theorem strict_minimum (hc : 0 < c) (hh : 0 < ℏ) (ho : 0 < Ω)
    {k : ℝ} (hk : k ≠ 0) :
    energy c ℏ Ω 0 < energy c ℏ Ω k := by
  rw [(rest_energy hc ho ℏ).1]
  unfold energy
  apply mul_lt_mul_of_pos_left _ hh
  have hp : 0 < c^2*k^2 := by positivity
  exact (Real.lt_sqrt ho.le).mpr (lt_add_of_pos_right _ hp)

/-- Vanishing group velocity at zero ordinary wavenumber. -/
theorem zero_group_velocity (c : ℝ) (ho : 0 < Ω) :
    HasDerivAt (fun k : ℝ => Real.sqrt (Ω^2 + c^2*k^2)) 0 0 := by
  have h := (((hasDerivAt_id' (0 : ℝ)).pow 2).const_mul (c^2)).const_add (Ω^2)
  have hn : Ω^2 + c^2*(0 : ℝ)^2 ≠ 0 := by positivity
  simpa using h.sqrt hn

theorem kinetic_quotient (hc : 0 < c) (hh : 0 < ℏ) (ho : 0 < Ω)
    {p : ℝ} (hp : p ≠ 0) :
    (energy c ℏ Ω (p/ℏ) - energy c ℏ Ω 0)/p^2 =
      c^2 / (energy c ℏ Ω (p/ℏ) + energy c ℏ Ω 0) := by
  have hs := mass_shell hc ℏ Ω (p/ℏ)
  have hr := rest_energy hc ho ℏ
  rw [mul_div_cancel₀ _ hh.ne', ← hr.2, ← hr.1] at hs
  have hpos : 0 < energy c ℏ Ω (p/ℏ) + energy c ℏ Ω 0 := by
    rw [hr.1]
    unfold energy
    positivity
  rw [div_eq_div_iff (pow_ne_zero 2 hp) hpos.ne']
  nlinarith only [hs]

/-- The rest-energy mass also determines the leading kinetic-energy cost. -/
theorem inertia (hc : 0 < c) (hh : 0 < ℏ) (ho : 0 < Ω) :
    Tendsto (fun p : ℝ => (energy c ℏ Ω (p/ℏ) - energy c ℏ Ω 0)/p^2)
      (𝓝[≠] 0) (𝓝 (1/(2*mass c ℏ Ω))) := by
  let f := fun p => c^2 / (energy c ℏ Ω (p/ℏ) + energy c ℏ Ω 0)
  have hr := (rest_energy hc ho ℏ).1
  have hd : Continuous (fun p => energy c ℏ Ω (p/ℏ) + energy c ℏ Ω 0) := by
    unfold energy
    fun_prop
  have hn : energy c ℏ Ω (0/ℏ) + energy c ℏ Ω 0 ≠ 0 := by
    rw [zero_div, hr]
    positivity
  have hf : ContinuousAt f 0 := continuousAt_const.div hd.continuousAt hn
  have hv : f 0 = 1/(2*mass c ℏ Ω) := by
    unfold f mass
    rw [zero_div, hr]
    field_simp
    ring
  rw [← hv]
  apply (hf.tendsto.mono_left nhdsWithin_le_nhds).congr'
  filter_upwards [self_mem_nhdsWithin] with p hp
  exact (kinetic_quotient hc hh ho hp).symm

/-- Consequences of an internal rest frequency for the ordinary dispersion. -/
def Result (c ℏ Ω : ℝ) : Prop :=
  0 < mass c ℏ Ω ∧
  energy c ℏ Ω 0 = ℏ * Ω ∧
  ℏ * Ω = mass c ℏ Ω * c^2 ∧
  (∀ k, energy c ℏ Ω k ^ 2 = (mass c ℏ Ω * c^2)^2 + c^2 * (ℏ*k)^2) ∧
  (∀ k : ℝ, k ≠ 0 → energy c ℏ Ω 0 < energy c ℏ Ω k) ∧
  HasDerivAt (fun k : ℝ => Real.sqrt (Ω^2 + c^2*k^2)) 0 0 ∧
  Tendsto (fun p : ℝ => (energy c ℏ Ω (p/ℏ) - energy c ℏ Ω 0)/p^2)
    (𝓝[≠] 0) (𝓝 (1/(2*mass c ℏ Ω)))

theorem mode_energy (hc : 0 < c) (hh : 0 < ℏ) (ho : 0 < Ω) :
    Result c ℏ Ω := by
  obtain ⟨h₀, hm⟩ := rest_energy hc ho ℏ
  exact ⟨by unfold mass; positivity, h₀, hm, mass_shell hc ℏ Ω,
    fun _ hk => strict_minimum hc hh ho hk, zero_group_velocity c ho,
    inertia hc hh ho⟩

/-- At k = 0 a nonzero plane wave has a spatially constant profile at
    each fixed time. Its amplitude does not decay at positive infinity. -/
theorem rest_plane_wave_does_not_decay {A : ℂ} (ha : A ≠ 0) (Ω t : ℝ) :
    ¬ Tendsto (fun x : ℝ => A * Complex.exp (Complex.I *
      (((0 : ℝ) * x - Ω * t : ℝ) : ℂ))) atTop (𝓝 0) := by
  intro h
  simp only [zero_mul, zero_sub] at h
  exact mul_ne_zero ha (Complex.exp_ne_zero _) (tendsto_nhds_unique tendsto_const_nhds h)

end D01.LC2_3
end

/-! The external axis x can be chosen parallel to the ordinary wave vector.
    On the product with the internal loop coordinate s, the parent equation
    contains no explicit mass term. -/
noncomputable section
namespace D01.LC2_3.Dispersion
open D01.LC2_1 D01.LC2_2

def wave (w p ω s x t : ℝ) : ℝ :=
  Real.cos (k w * s) * Real.cos (p * x - ω * t)

def Free (c : ℝ) (F : ℝ → ℝ → ℝ → ℝ) : Prop :=
  ∀ s x t, deriv (deriv (F s x)) t =
    c^2 * (deriv (deriv (fun u => F u x t)) s +
           deriv (deriv (fun u => F s u t)) x)

private theorem second (a b d t : ℝ) :
    deriv (deriv (fun x => a * Real.cos (b*x + d))) t =
      -b^2 * (a * Real.cos (b*t + d)) := by
  have linear (x : ℝ) : HasDerivAt (fun y => b*y + d) b x := by
    simpa only [mul_one] using ((hasDerivAt_id' x).const_mul b).add_const d
  have first : deriv (fun x => a * Real.cos (b*x + d)) =
      fun x => a * (-Real.sin (b*x + d) * b) :=
    funext fun x => ((linear x).cos.const_mul a).deriv
  rw [first]
  refine ((((linear t).sin.neg).mul_const b).const_mul a).deriv.trans ?_
  ring

theorem wave_at_rest (w ω s x t : ℝ) :
    wave w 0 ω s x t = profile (k w) ω s t := by simp [wave, profile]

theorem dispersion (c w p ω : ℝ) :
    Free c (wave w p ω) ↔ ω^2 = (omega c w)^2 + c^2*p^2 := by
  have htime (s x t : ℝ) : deriv (deriv (wave w p ω s x)) t =
      -ω^2 * wave w p ω s x t := by
    unfold wave
    simpa only [neg_mul, neg_sq, sub_eq_add_neg, add_comm] using
      second (Real.cos (k w*s)) (-ω) (p*x) t
  have hloop (s x t : ℝ) : deriv (deriv (fun u => wave w p ω u x t)) s =
      -(k w)^2 * wave w p ω s x t := by
    simpa only [wave, add_zero, mul_comm (Real.cos (p*x - ω*t))] using
      second (Real.cos (p*x - ω*t)) (k w) 0 s
  have hx (s x t : ℝ) : deriv (deriv (fun u => wave w p ω s u t)) x =
      -p^2 * wave w p ω s x t := by
    simpa only [wave, sub_eq_add_neg] using second (Real.cos (k w*s)) p (-(ω*t)) x
  constructor
  · intro h
    specialize h 0 0 0
    rw [htime, hloop, hx] at h
    simp [wave] at h
    unfold omega
    linear_combination -h
  · intro h s x t
    rw [htime, hloop, hx, h, omega]
    ring

theorem calibrated_energy {c w p ω : ℝ} (h : Free c (wave w p ω))
    (hw : 0 ≤ ω) (ℏ : ℝ) : ℏ*ω = D01.LC2_3.energy c ℏ (omega c w) p :=
  D01.LC2_3.from_dispersion hw ((dispersion _ _ _ _).mp h) ℏ

end D01.LC2_3.Dispersion
end

/-!
# D01.LC-2.3 — Conditional ordinary-space localization

The normalized spatial density and its compact region of support are
additional inputs. They describe a distribution of the calibrated rest
energy and mass. They do not assert a compactly supported plane wave.
Internal periodicity alone supplies no such ordinary-space density.
-/

noncomputable section
namespace D01.LC2_3.Local
open MeasureTheory

variable {X : Type*}

def restDensity (ρ : X → ℝ) (c ℏ Ω : ℝ) (x : X) : ℝ :=
  ρ x * D01.LC2_3.energy c ℏ Ω 0

def massDensity (ρ : X → ℝ) (c ℏ Ω : ℝ) (x : X) : ℝ :=
  ρ x * D01.LC2_3.mass c ℏ Ω

variable [MeasurableSpace X] [TopologicalSpace X]

def Result (μ : Measure X) (S : Set X) (ρ : X → ℝ) (c ℏ Ω : ℝ) : Prop :=
  let e := restDensity ρ c ℏ Ω
  let m := massDensity ρ c ℏ Ω
  (∀ x, 0 ≤ e x ∧ 0 ≤ m x) ∧
  (∀ x, x ∉ S → e x = 0 ∧ m x = 0) ∧
  HasCompactSupport e ∧ HasCompactSupport m ∧
  (∀ x, e x = m x * c^2) ∧
  Integrable e μ ∧ Integrable m μ ∧
  (∫ x, e x ∂μ) = D01.LC2_3.energy c ℏ Ω 0 ∧
  (∫ x, m x ∂μ) = D01.LC2_3.mass c ℏ Ω

theorem localized_rest_energy [T2Space X]
    {μ : Measure X} {S : Set X} {ρ : X → ℝ} {c ℏ Ω : ℝ}
    (hc : 0 < c) (hh : 0 < ℏ) (ho : 0 < Ω)
    (hS : IsCompact S) (hp : ∀ x, 0 ≤ ρ x)
    (hi : Integrable ρ μ) (hn : (∫ x, ρ x ∂μ) = 1)
    (hs : ∀ x, x ∉ S → ρ x = 0) :
    Result μ S ρ c ℏ Ω := by
  obtain ⟨he, hm⟩ := D01.LC2_3.rest_energy hc ho ℏ
  have pos : 0 < D01.LC2_3.mass c ℏ Ω := by unfold D01.LC2_3.mass; positivity
  have outside : ∀ x, x ∉ S →
      restDensity ρ c ℏ Ω x = 0 ∧ massDensity ρ c ℏ Ω x = 0 := by
    intro x hx
    simp [restDensity, massDensity, hs x hx]
  refine ⟨?_, outside, HasCompactSupport.intro hS (fun x hx => (outside x hx).1),
    HasCompactSupport.intro hS (fun x hx => (outside x hx).2), ?_,
    hi.mul_const _, hi.mul_const _, ?_, ?_⟩
  · intro x
    have hE : 0 < D01.LC2_3.energy c ℏ Ω 0 := he.symm ▸ mul_pos hh ho
    exact ⟨mul_nonneg (hp x) hE.le, mul_nonneg (hp x) pos.le⟩
  · intro x
    rw [restDensity, massDensity, he, hm, mul_assoc]
  · simp only [restDensity, integral_mul_const, hn, one_mul]
  · simp only [massDensity, integral_mul_const, hn, one_mul]

end D01.LC2_3.Local
end
