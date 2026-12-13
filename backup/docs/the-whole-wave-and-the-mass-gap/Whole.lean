import Mathlib.MeasureTheory.Integral.Bochner.Set
import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-! Conditional statements about the whole wave and the energy test.
No existence or identification of a Yang--Mills object is assumed by the file. -/
open MeasureTheory
namespace Whole

variable {U V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]

/-- Path amplitudes are arbitrary. Normalize the assembled wave. -/
theorem gram (assemble : U → V) (E : V → ℝ) (w : ℝ)
    (lower : ∀ b, w * ‖b‖^2 ≤ E b) (c : U) :
    w * inner ℝ (assemble c) (assemble c) ≤ E (assemble c) := by
  rw [real_inner_self_eq_norm_sq]
  exact lower (assemble c)

/-- Exact cancellation in the action of a real pair. -/
theorem difference_action (x y : V) (hx : ‖x‖ = 1) (hy : ‖y‖ = 1) :
    ‖x - y‖^2 / 2 = 1 - inner ℝ x y := by
  rw [norm_sub_sq_real, hx, hy]
  ring

/-- The relative variation bound and a full cost inequality suffice. -/
theorem contrast (h η Q D E w : ℝ) (hh : 0 < h) (he : 0 < η) (hw : 0 < w)
    (grain : h ≤ Q) (change : η * Q ≤ D) (cost : w * D ≤ E) :
    0 < w * (η * h) ∧ w * (η * h) ≤ E := by
  exact ⟨mul_pos hw (mul_pos he hh), (mul_le_mul_of_nonneg_left
    ((mul_le_mul_of_nonneg_left grain he.le).trans change) hw.le).trans cost⟩

/-- Mean-square variation gives the energy estimate on a unit vector. -/
theorem comparison (C D q : ℝ) (hc : 0 < C)
    (path : 2 ≤ D) (sensitivity : D ≤ C * q) : 2 / C ≤ q := by
  rw [div_le_iff₀ hc, mul_comm]
  exact path.trans sensitivity

/-- Any finite sequence of intermediate readings obeys the path inequality. -/
theorem steps (n : ℕ) (x : ℕ → ℝ) :
    (x n - x 0)^2 ≤ (n : ℝ) * ∑ k ∈ Finset.range n, (x (k+1) - x k)^2 := by
  have h := Finset.sum_mul_sq_le_sq_mul_sq (Finset.range n) (fun _ => (1:ℝ))
    (fun k => x (k+1) - x k)
  simp only [one_mul, one_pow, Finset.sum_const, Finset.card_range,
    nsmul_eq_mul, mul_one] at h
  rw [Finset.sum_range_sub] at h
  exact h

end Whole
#print axioms Whole.gram
#print axioms Whole.difference_action
#print axioms Whole.contrast
#print axioms Whole.comparison
#print axioms Whole.steps
