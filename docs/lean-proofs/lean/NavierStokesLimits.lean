import CannotGrowWithoutLimit
import NavierStokesConnected

/-!
# Worked example: what could hold the speed back in Navier–Stokes?

This applies `CannotGrowWithoutLimit` to the worked example and carries nothing in the general proofs. `X` is
the speed, with the power 1 under the change by `N` that the law fixes: speed times `N`, size over `N`, time
over `N^2`. `d` is the number of directions, any number.

The main theorem, `navier_stokes_limits`, says:

1. The power of an amount. Take a part of the flow with the power `m`. Added up over all of space it has the
   power `m - d`. Added up over all of space and over the time since the start: `m - d - 2`.
2. So the energy has the power `2 - d`, and so has all the energy lost to friction since the start (both
   without their fixed factors). The rates of change of the speed, squared and added up over space, have the
   power `4 - d`.
3. With two directions or more, neither the energy nor the energy lost holds the speed back alone. From any
   flow, at any place where a speed is not 0, the change by `N` gives a flow that obeys the law if the first
   one does, with no more energy and no more energy lost, and with a speed there above any number you name.
4. The start. The energy at the start times the largest speed at the start to the power `d - 2` is a number
   that `N` does not change. Take any class of flows that the change by `N` keeps. The start holds the speed
   back, for each value of that number, exactly when the speed is never more than `C` times the largest speed
   at the start, with one `C` for each value of that number.
5. A speed limit. If every flow of a class kept by the change by `N` has its speeds under one fixed number,
   then all its speeds are 0. So a law with a speed limit does not let `N` come out in front this way.

It does not say whether the `C` of 4 exists. That is the open question, and it is not answered here. Where an
amount cannot be added up, Lean gives it the value 0; 3 and 4 are about flows where it can be.
-/

open Filter Topology MeasureTheory InfinitelyDivisibleOwnPowers CannotGrowWithoutLimit
open NavierStokesWorkedExample NavierStokesConnected

namespace NavierStokesLimits

variable {d : ℕ}

/-! ## The amounts -/

/-- Added up over all of space, at the time of the place. -/
noncomputable def overSpace (T : Flow d × Place d → ℝ) (Y : Flow d × Place d) : ℝ :=
  ∫ y : Fin d → ℝ, T (Y.1, Fin.cons (Y.2 0) y)

/-- Added up over the time since the start. -/
noncomputable def sinceStart (T : Flow d × Place d → ℝ) : Flow d × Place d → ℝ := I 0 T

/-- All speeds, squared and added. -/
noncomputable def squares (Y : Flow d × Place d) : ℝ := ∑ i : Fin d, speed i Y ^ 2

/-- All rates of change of the speeds along the directions, squared and added. -/
noncomputable def rates (Y : Flow d × Place d) : ℝ := ∑ i : Fin d, ∑ j : Fin d, D j.succ (speed i) Y ^ 2

/-- The energy, without its fixed factor. -/
noncomputable def energy : Flow d × Place d → ℝ := overSpace squares

/-- The energy lost to friction since the start, without its fixed factor. -/
noncomputable def lost : Flow d × Place d → ℝ := sinceStart (overSpace rates)

/-- The largest speed at the start. -/
noncomputable def startSpeed (Y : Flow d × Place d) : ℝ :=
  ⨆ y : Fin d → ℝ, ‖fun i : Fin d => Y.1 i.succ (Fin.cons 0 y)‖

/-- The energy at the start. -/
noncomputable def startEnergy (Y : Flow d × Place d) : ℝ := energy (Y.1, 0)

/-! ## Their powers -/

theorem moved_cons {N : ℝ} (t : ℝ) (y : Fin d → ℝ) :
    moved (placePower 1 2) N (Fin.cons t y : Place d) = Fin.cons (N ^ (-2 : ℤ) * t) (N⁻¹ • y) := by
  funext k
  refine Fin.cases ?_ (fun j => ?_) k
  · simp [moved, placePower]
  · simp [moved, placePower]

theorem overSpace_grows {T : Flow d × Place d → ℝ} {m : ℤ} (hT : HasPower zoom T m) :
    GrowsAs zoom (overSpace T) (m - d) := by
  intro N hN Y
  let g : (Fin d → ℝ) → ℝ := fun y => T (changedFlow 1 1 2 2 N Y.1, Fin.cons (N ^ (-2 : ℤ) * Y.2 0) y)
  have h1 : ∀ y, g (N⁻¹ • y) = N ^ m * T (Y.1, Fin.cons (Y.2 0) y) := fun y => by
    have h2 := hT N hN.ne' (Y.1, Fin.cons (Y.2 0) y)
    simp only [change, together, moved_cons] at h2
    exact h2
  have h3 := Measure.integral_comp_smul (volume : Measure (Fin d → ℝ)) g N⁻¹
  simp only [h1, integral_const_mul, Module.finrank_fin_fun, inv_pow, inv_inv, smul_eq_mul,
    abs_of_pos (pow_pos hN d)] at h3
  have h4 : overSpace T (zoom N Y) = ∫ y, g y := by
    have h5 : (zoom N Y).2 0 = N ^ (-2 : ℤ) * Y.2 0 := by simp [change, together, moved, placePower]
    simp only [overSpace, h5]; rfl
  rw [h4, zpow_sub₀ hN.ne', zpow_natCast, smul_eq_mul, div_mul_eq_mul_div, eq_div_iff (pow_pos hN d).ne', mul_comm]
  exact h3.symm

theorem sinceStart_grows {T : Flow d × Place d → ℝ} {m : ℤ} (hT : GrowsAs zoom T m) :
    GrowsAs zoom (sinceStart T) (m - 2) := by
  intro N hN Y
  have h1 := intervalIntegral.smul_integral_comp_mul_left (a := 0) (b := Y.2 0)
    (fun s => T (changedFlow 1 1 2 2 N Y.1, Function.update (moved (placePower 1 2) N Y.2) 0 s))
    (N ^ placePower (d := d) 1 2 0)
  have h2 : ∀ s, T (changedFlow 1 1 2 2 N Y.1,
      Function.update (moved (placePower 1 2) N Y.2) 0 (N ^ placePower (d := d) 1 2 0 * s)) =
      N ^ m • T (Y.1, Function.update Y.2 0 s) := fun s => by
    rw [update_moved]
    exact hT N hN (Y.1, Function.update Y.2 0 s)
  simp only [h2, mul_zero, intervalIntegral.integral_smul] at h1
  have h3 : N ^ (m - 2) = N ^ placePower (d := d) 1 2 0 * N ^ m := by
    rw [← zpow_add₀ hN.ne']; congr 1; simp [placePower]; ring
  rw [h3, mul_smul]
  exact h1.symm

theorem square_power {T : Flow d × Place d → ℝ} {m : ℤ} (hT : HasPower zoom T m) :
    HasPower zoom (fun Y => T Y ^ 2) (2 * m) := by
  have := power_of_product hT hT
  simpa only [smul_eq_mul, ← sq, ← two_mul] using this

theorem energy_grows : GrowsAs zoom (energy (d := d)) (2 - d) :=
  overSpace_grows (same_power fun i _ => square_power (speed_power 1 1 2 2 i))

theorem rates_power : HasPower zoom (rates (d := d)) 4 :=
  same_power fun i _ => same_power fun j _ => square_power (along_power 1 1 2 2 (speed_power 1 1 2 2 i) j)

theorem lost_grows : GrowsAs zoom (lost (d := d)) (2 - d) := by
  have h := sinceStart_grows (overSpace_grows (rates_power (d := d)))
  rwa [show (4 - d - 2 : ℤ) = 2 - d by ring] at h

theorem overSpace_nonneg {T : Flow d × Place d → ℝ} (h : ∀ Y, 0 ≤ T Y) (Y : Flow d × Place d) :
    0 ≤ overSpace T Y := integral_nonneg fun _ => h _

theorem energy_nonneg (Y : Flow d × Place d) : 0 ≤ energy Y :=
  overSpace_nonneg (fun _ => Finset.sum_nonneg fun _ _ => sq_nonneg _) Y

theorem lost_nonneg {Y : Flow d × Place d} (hY : 0 ≤ Y.2 0) : 0 ≤ lost Y :=
  intervalIntegral.integral_nonneg hY fun _ _ =>
    overSpace_nonneg (fun _ => Finset.sum_nonneg fun _ _ => Finset.sum_nonneg fun _ _ => sq_nonneg _) _

theorem startSpeed_grows : GrowsAs zoom (startSpeed (d := d)) 1 := by
  intro N hN Y
  have h1 : ∀ y : Fin d → ℝ, ‖fun i : Fin d => (zoom N Y).1 i.succ (Fin.cons 0 y)‖ =
      N * ‖fun i : Fin d => Y.1 i.succ (Fin.cons 0 (N • y))‖ := fun y => by
    rw [← Real.norm_of_nonneg hN.le, ← norm_smul, Real.norm_of_nonneg hN.le]
    congr 1; funext i
    show changedFlow 1 1 2 2 N Y.1 i.succ (Fin.cons 0 y) = _
    rw [changed_apply]
    have h2 : (fun k => N ^ (if k = 0 then 2 else 1) * (Fin.cons 0 y : Place d) k) = Fin.cons 0 (N • y) := by
      funext k
      refine Fin.cases ?_ (fun j => ?_) k <;> simp
    rw [h2, ite_eq_right (Fin.succ_ne_zero i), pow_one]
    rfl
  have h3 : Function.Surjective fun y : Fin d → ℝ => N • y := fun y => ⟨N⁻¹ • y, smul_inv_smul₀ hN.ne' y⟩
  simp only [startSpeed, h1, zpow_one, smul_eq_mul]
  rw [← Real.mul_iSup_of_nonneg hN.le, h3.iSup_comp (g := fun y => ‖fun i : Fin d => Y.1 i.succ (Fin.cons 0 y)‖)]

theorem startEnergy_grows : GrowsAs zoom (startEnergy (d := d)) (2 - d) := by
  intro N hN Y
  have h1 := energy_grows N hN (Y.1, 0)
  have h2 : (zoom N (Y.1, 0) : Flow d × Place d) = ((zoom N Y).1, 0) := by
    simp only [change, together]
    congr 1; funext k; simp [moved]
  rw [h2] at h1
  exact h1

/-- The number that `N` does not change. -/
noncomputable def startNumber (Y : Flow d × Place d) : ℝ := startEnergy Y * startSpeed Y ^ ((d : ℤ) - 2)

theorem startNumber_kept {N : ℝ} (hN : 0 < N) (Y : Flow d × Place d) :
    startNumber (zoom N Y) = startNumber Y := by
  have h1 : N ^ (2 - d : ℤ) * N ^ (d - 2 : ℤ) = 1 := by rw [← zpow_add₀ hN.ne']; simp
  simp only [startNumber, startEnergy_grows N hN Y, startSpeed_grows N hN Y, smul_eq_mul, zpow_one, mul_zpow]
  linear_combination (startEnergy Y * startSpeed Y ^ (d - 2 : ℤ)) * h1

/-! ## The main theorem -/

/-- **What could hold the speed back in Navier–Stokes.** -/
theorem navier_stokes_limits (ν : ℝ) (i : Fin d) :
    (∀ (T : Flow d × Place d → ℝ) (m : ℤ), HasPower zoom T m →
      GrowsAs zoom (overSpace T) (m - d) ∧ GrowsAs zoom (sinceStart (overSpace T)) (m - d - 2)) ∧
    (GrowsAs zoom (energy (d := d)) (2 - d) ∧ GrowsAs zoom (lost (d := d)) (2 - d) ∧
      GrowsAs zoom (overSpace (rates (d := d))) (4 - d)) ∧
    (2 ≤ d → ∀ Y : Flow d × Place d, 0 ≤ Y.2 0 → speed i Y ≠ 0 → ∀ M : ℝ, ∃ N : ℝ, 0 < N ∧
      (Obeys ν Y.1 → Obeys ν (zoom N Y).1) ∧ energy (zoom N Y) ≤ energy Y ∧ lost (zoom N Y) ≤ lost Y ∧
      M < |speed i (zoom N Y)|) ∧
    (∀ P : Flow d → Prop, (∀ N : ℝ, 0 < N → ∀ f, P (changedFlow 1 1 2 2 N f) ↔ P f) →
      (Held (speed i) startSpeed (fun Y => (P Y.1, startNumber Y)) ↔
        ∀ z, ∃ C : ℝ, ∀ Y, (P Y.1, startNumber Y) = z → |speed i Y| ≤ C * startSpeed Y)) ∧
    (∀ P : Flow d → Prop, (∀ N : ℝ, 0 < N → ∀ f, P f → P (changedFlow 1 1 2 2 N f)) →
      ∀ c : ℝ, (∀ f, P f → ∀ x, |speed i (f, x)| ≤ c) → ∀ f, P f → ∀ x, speed i (f, x) = 0) := by
  have hspeed : GrowsAs zoom (speed i) (1 : ℕ) := grows_as_of_power (speed_power 1 1 2 2 i)
  refine ⟨fun T m hT => ⟨overSpace_grows hT, sinceStart_grows (overSpace_grows hT)⟩,
    ⟨energy_grows, lost_grows, overSpace_grows rates_power⟩, fun hd Y ht hY M => ?_, fun P hP => ?_,
    fun P hP c hc f hf x => ?_⟩
  · have hk : (2 - d : ℤ) ≤ 0 := by omega
    obtain ⟨N, hN1, hNM⟩ := ((eventually_ge_atTop (1 : ℝ)).and
      ((grows one_ne_zero hspeed hY).eventually_gt_atTop M)).exists
    have hN : 0 < N := by linarith
    refine ⟨N, hN, (obeys_iff ν hN.ne' Y.1).mpr, ?_, ?_, hNM⟩
    · rw [energy_grows N hN Y]
      exact mul_le_of_le_one_left (energy_nonneg Y) (zpow_le_one_of_nonpos₀ hN1 hk)
    · rw [lost_grows N hN Y]
      exact mul_le_of_le_one_left (lost_nonneg ht) (zpow_le_one_of_nonpos₀ hN1 hk)
  · exact held_by_start_iff one_ne_zero hspeed (fun Y => Real.iSup_nonneg fun _ => norm_nonneg _)
      startSpeed_grows fun N hN Y => Prod.ext (propext (hP N hN Y.1)) (startNumber_kept hN Y)
  · by_contra hY
    obtain ⟨N, hN, hNM⟩ := ((eventually_gt_atTop (0 : ℝ)).and
      ((grows one_ne_zero hspeed (Y := (f, x)) hY).eventually_gt_atTop c)).exists
    exact absurd (hc _ (hP N hN f hf) _) (not_le.mpr hNM)

end NavierStokesLimits
