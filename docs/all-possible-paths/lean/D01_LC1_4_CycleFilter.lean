import D01_LC1_2_LoopClosure
import Mathlib.Algebra.Field.GeomSum
import Mathlib.Analysis.Complex.Basic
import Mathlib.Analysis.SpecificLimits.Basic

/-! D01.LC-1.4 -/

/-! D01.LC-1.4. The readout is the coherent average over completed cycles.
The multiplier z is the phase advance relative to the chosen reference.
A zero limit concerns this average. Each unit-phase iterate retains its norm. -/

noncomputable section
namespace D01.LC1_4
open Filter Topology

def mean (z : ℂ) (N : ℕ) : ℂ :=
  (∑ n ∈ Finset.range N, z ^ n) / (N : ℂ)

theorem mean_one (N : ℕ) (hN : 0 < N) : mean 1 N = 1 := by
  have h : (N : ℂ) ≠ 0 := Nat.cast_ne_zero.mpr hN.ne'
  simp [mean, div_self h]

theorem mean_of_drift {z : ℂ} (hne : z ≠ 1) (N : ℕ) :
    mean z N = (z ^ N - 1) / (z - 1) / (N : ℂ) := by
  rw [mean, geom_sum_eq hne]

/-- A nontrivial root of unity cancels exactly after a full phase period. -/
theorem exact_cancellation {z : ℂ} {N : ℕ} (hne : z ≠ 1) (h : z ^ N = 1) :
    mean z N = 0 := by
  rw [mean_of_drift hne, h, sub_self, zero_div, zero_div]

theorem drift_bound {z : ℂ} (hz : ‖z‖ = 1) (hne : z ≠ 1) (N : ℕ) :
    ‖mean z N‖ ≤ (2 / ‖z - 1‖) / (N : ℝ) := by
  rw [mean_of_drift hne, Complex.norm_div, Complex.norm_div, Complex.norm_natCast]
  refine div_le_div_of_nonneg_right ?_ (Nat.cast_nonneg N)
  refine div_le_div_of_nonneg_right ?_ (norm_nonneg _)
  refine (norm_sub_le _ _).trans ?_
  rw [Complex.norm_pow, hz, one_pow, norm_one, one_add_one_eq_two]

theorem drift_limit {z : ℂ} (hz : ‖z‖ = 1) (hne : z ≠ 1) :
    Tendsto (mean z) atTop (𝓝 0) := by
  rw [tendsto_zero_iff_norm_tendsto_zero]
  exact squeeze_zero (fun _ => norm_nonneg _) (drift_bound hz hne)
    (tendsto_const_div_atTop_nhds_zero_nat _)

theorem mean_limit {z : ℂ} (hz : ‖z‖ = 1) :
    Tendsto (mean z) atTop (𝓝 (if z = 1 then 1 else 0)) := by
  by_cases h : z = 1
  · subst z
    rw [ite_eq_left rfl]
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_gt_atTop 0] with n hn
    exact (mean_one n hn).symm
  · rw [ite_eq_right h]
    exact drift_limit hz h

theorem iterate_norm (a : ℂ) {z : ℂ} (hz : ‖z‖ = 1) (n : ℕ) :
    ‖a * z ^ n‖ = ‖a‖ := by
  rw [Complex.norm_mul, Complex.norm_pow, hz, one_pow, mul_one]

variable {J : Type*} [Fintype J]

def sample (a z : J → ℂ) (N : ℕ) : ℂ := ∑ j, a j * mean (z j) N

def retained (a z : J → ℂ) : ℂ := ∑ j, if z j = 1 then a j else 0

/-- Equivalence to averaging the total field over N cycles. -/
theorem sample_eq_average (a z : J → ℂ) (N : ℕ) :
    sample a z N = (∑ n ∈ Finset.range N, ∑ j, a j * (z j) ^ n) / (N : ℂ) := by
  rw [Finset.sum_comm]
  simp only [sample, mean, div_eq_mul_inv, Finset.sum_mul, Finset.mul_sum, mul_assoc]

theorem sample_limit (a z : J → ℂ) (hz : ∀ j, ‖z j‖ = 1) :
    Tendsto (sample a z) atTop (𝓝 (retained a z)) := by
  unfold sample retained
  apply tendsto_finsetSum
  intro j _
  simpa only [mul_ite, mul_one, mul_zero] using (mean_limit (hz j)).const_mul (a j)

open D01.LC1_2

/-- A mismatch which closes on the q-th lap cancels in a q-lap coherent average. -/
theorem q_lap_cancel {L w : ℝ} (hL : 0 < L) (hw : 0 < w)
    {q : ℕ} (hq : 0 < q) (miss : ¬ Closes L w) (fit : Fits ((q : ℝ)*L) w) :
    D01.LC1_4.mean (phase w L) q = 0 := by
  have h : phase w L ≠ 1 :=
    fun he => miss ((closes_iff hL hw).mpr ((seam_iff hL hw).mp he))
  exact D01.LC1_4.exact_cancellation h ((laps_iff hL hw hq).mpr fit)

end D01.LC1_4
end
