import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/- Dimensionless squared frequencies. The representation theory supplies
   the unweighted contributions (off-diagonal, diagonal) as follows.
   Triplet (1, 1/3), diagonal adjoint (3, 0), other adjoint (2, 1).
   This file checks the arithmetic conditional on those inputs. -/
namespace ColourFrequencies

def cost (ε x y : ℝ) : ℝ := ε * x + (4 - 3 * ε) * y

theorem metric (ε : ℝ) (h : 0 < ε) (hu : ε ≤ 1) :
    0 < 4 - 3 * ε ∧ ε ≤ 4 - 3 * ε ∧
    6 * ε + 2 * (4 - 3 * ε) = 8 ∧ cost ε 1 (1/3) = 4/3 := by
  unfold cost
  constructor
  · exact lt_of_lt_of_le h (by linarith)
  constructor
  · linarith
  constructor <;> ring

theorem adjoint (ε : ℝ) :
    cost ε 3 0 = 3 * ε ∧ cost ε 2 1 = 4 - ε ∧
    2 * cost ε 3 0 + 6 * cost ε 2 1 = 8 * 3 := by
  unfold cost
  constructor
  · ring
  constructor <;> ring

/-- Triality zero and nonconstant colour force three times the ordinary
    Casimir to be at least nine. -/
theorem neutralCasimir (a b : Nat) (active : 0 < a + b)
    (neutral : ((b : Int) - a) % 3 = 0) :
    9 ≤ a*a + a*b + b*b + 3*a + 3*b := by
  by_cases h : 3 ≤ a + b
  · omega
  have small : a = 0 ∨ a = 1 ∨ a = 2 := by omega
  rcases small with rfl | rfl | rfl
  · omega
  · have hb : b = 1 := by omega
    rw [hb]
  · omega

/-- For a unit profile with ordinary cost at least three, the diagonal
    adjoint attains the comparison bound. -/
theorem sharp (ε : ℝ) (h : 0 < ε) (hu : ε ≤ 1) :
    cost ε 3 0 = 3 * ε ∧
    ∀ x y : ℝ, 0 ≤ y → 3 ≤ x + y → 3 * ε ≤ cost ε x y := by
  refine ⟨(adjoint ε).1, ?_⟩
  intro x y hy hxy
  unfold cost
  linarith [mul_le_mul_of_nonneg_left hxy h.le,
    mul_le_mul_of_nonneg_right (metric ε h hu).2.1 hy]

/-- No positive floor for the diagonal adjoint works across this family. -/
theorem arbitrarilySmall (δ : ℝ) (h : 0 < δ) :
    ∃ ε : ℝ, 0 < ε ∧ ε ≤ 1 ∧ cost ε 3 0 < δ := by
  refine ⟨min 1 (δ/6), lt_min (by norm_num) (by linarith), min_le_left _ _, ?_⟩
  rw [(adjoint _).1]
  linarith [min_le_right (1 : ℝ) (δ/6)]

#print axioms metric
#print axioms adjoint
#print axioms neutralCasimir
#print axioms sharp
#print axioms arbitrarilySmall
end ColourFrequencies
