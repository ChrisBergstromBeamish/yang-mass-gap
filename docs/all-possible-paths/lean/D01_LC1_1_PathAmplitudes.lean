import StandingWaveAppendix
import Mathlib.Analysis.SpecialFunctions.Complex.Arg

/-! D01.LC-1.1 -/

/-! D01.LC-1.1. Complex-linear propagation on a finite resolution.
    The empirical tests in StandingAppendix.PhaseTests take the measured
    contrast as input. The identity below counts histories, not worldlines. -/
noncomputable section
namespace D01.LC1_1
open StandingAppendix StandingAppendix.WavePaths

variable {J : Type*} [Fintype J] [DecidableEq J]

def contribution (F : ℕ → Step J) (v : Vec J) (N : ℕ) (b : J)
    (h : Fin N → J) : ℂ := VaryingSteps.weight (kernel F) v N h b

theorem all_paths (F : ℕ → Step J) (v : Vec J) (N : ℕ) (b : J) :
    run F v N b = ∑ h, contribution F v N b h :=
  congrFun (all_histories F v N) b

theorem polar_sum (F : ℕ → Step J) (v : Vec J) (N : ℕ) (b : J) :
    let A := contribution F v N b
    run F v N b = ∑ h, (‖A h‖ : ℂ) *
      Complex.exp (((A h).arg : ℂ) * Complex.I) := by
  dsimp only
  simp_rw [Complex.norm_mul_exp_arg_mul_I]
  exact all_paths F v N b

theorem nonzero_iff (F : ℕ → Step J) (v : Vec J) (N : ℕ) (b : J) (h : Fin N → J) :
    contribution F v N b h ≠ 0 ↔ VaryingSteps.allowed (kernel F) v N h b :=
  VaryingSteps.weight_ne_zero_iff _ _ _ _ _

end D01.LC1_1
end
