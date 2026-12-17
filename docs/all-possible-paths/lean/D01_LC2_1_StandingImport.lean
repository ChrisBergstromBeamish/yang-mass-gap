import D01_LC1_5_StandingSurvival
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Ring

/-! D01.LC-2.1 [SW-SURVIVAL import] -/

/-! D01.LC-2.1. The explicitly imported SW-SURVIVAL theorem refers to the
    exchange boundary rule in D01.LC1_5. Its even output has a fixed spatial shape. -/
noncomputable section
namespace D01.LC2_1
open D01.LC1_2 D01.LC1_5

def profile (q ν s t : ℝ) : ℝ := Real.cos (q*s) * Real.cos (ν*t)

theorem counterpropagating (q ν s t : ℝ) :
    Real.cos (q*s - ν*t) + Real.cos (q*s + ν*t) = 2 * profile q ν s t := by
  rw [Real.cos_sub, Real.cos_add, profile]
  ring

def field (v : Pair) (q ν s t : ℝ) : ℂ :=
  v.1 * (Real.cos (q*s - ν*t) : ℂ) + v.2 * (Real.cos (q*s + ν*t) : ℂ)

def Standing (v : Pair) : Prop :=
  ∃ A : ℂ, A ≠ 0 ∧ ∀ q ν s t : ℝ, field v q ν s t = A * (profile q ν s t : ℂ)

/-- Reconstruct the selected wave from the two directional components.
    The result factors into a fixed spatial cosine and a temporal cosine. -/
theorem import_sw_survival {L w : ℝ} {v u : Pair} (hL : 0 < L) (hw : 0 < w)
    (cl : Closes L w) (obs : Observable (phase w L) v u) :
    balanced u ∧ Standing u := by
  obtain ⟨eq, ne⟩ := closed_survival hL hw cl obs
  refine ⟨sw_survival (phase_unit _ _) obs, 2*u.1, mul_ne_zero (by norm_num) ne, ?_⟩
  intro q ν s t
  unfold field
  rw [← eq, ← mul_add, ← Complex.ofReal_add, counterpropagating]
  push_cast
  ring

end D01.LC2_1
end
