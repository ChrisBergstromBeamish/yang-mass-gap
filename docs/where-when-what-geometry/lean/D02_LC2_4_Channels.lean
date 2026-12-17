import D02_LC2_1_MissingState
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Ring

/-!
# D02.LC-2.4 · Orthogonal decoupling and necessity

The axes below encode three distinguishable attributes. Orthogonality
is a choice of representation. Independence requires a condition on the
update. The necessity test is relative to a specified target observable.
-/

noncomputable section
namespace D02.LC2_4
open D02.LC2_1

theorem pythagorean {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℝ V]
    (q s c : V) (hqs : inner ℝ q s = 0) (hqc : inner ℝ q c = 0)
    (hsc : inner ℝ s c = 0) :
    ‖q + s + c‖^2 = ‖q‖^2 + ‖s‖^2 + ‖c‖^2 := by
  rw [norm_add_sq_real, inner_add_left, hqc, hsc, norm_add_sq_real, hqs]
  ring

abbrev Channels := EuclideanSpace ℝ (Fin 3)

def charge (a : ℝ) : Channels := EuclideanSpace.single 0 a
def spin (a : ℝ) : Channels := EuclideanSpace.single 1 a
def colour (a : ℝ) : Channels := EuclideanSpace.single 2 a

theorem orthogonal (q s c : ℝ) :
    inner ℝ (charge q) (spin s) = 0 ∧
    inner ℝ (charge q) (colour c) = 0 ∧
    inner ℝ (spin s) (colour c) = 0 := by
  simp [charge, spin, colour, EuclideanSpace.inner_single_left]

theorem decomposition (x : Channels) :
    x = charge (x 0) + spin (x 1) + colour (x 2) := by
  ext i
  fin_cases i <;> simp [charge, spin, colour]

theorem norm_sq (x : Channels) :
    ‖x‖^2 = (x 0)^2 + (x 1)^2 + (x 2)^2 := by
  simp [EuclideanSpace.norm_sq_eq, Fin.sum_univ_succ, Real.norm_eq_abs, add_assoc]

def separate (f : Fin 3 → ℝ → ℝ) (x : Channels) : Channels :=
  WithLp.toLp 2 (fun i => f i (x i))

theorem no_cross_talk (f : Fin 3 → ℝ → ℝ) (i : Fin 3) :
    Sufficient (fun x : Channels => x i) (fun x => separate f x i) :=
  fun _ _ h => congrArg (f i) h

/-- Orthogonal coordinates still admit explicit mixing. Coordinate
permutations preserve the quadratic total and can depend on their order. -/
def permute (σ : Equiv.Perm (Fin 3)) (x : Channels) : Channels :=
  WithLp.toLp 2 (fun i => x (σ i))

theorem permute_conserves (σ : Equiv.Perm (Fin 3)) (x : Channels) :
    ‖permute σ x‖^2 = ‖x‖^2 := by
  rw [EuclideanSpace.norm_sq_eq, EuclideanSpace.norm_sq_eq]
  exact Equiv.sum_comp σ (fun i => ‖x i‖^2)

theorem order_matters :
    let a := permute (Equiv.swap 0 1)
    let b := permute (Equiv.swap 1 2)
    a (b (charge 1)) ≠ b (a (charge 1)) := by
  intro a b h
  have e := congrArg (fun x : Channels => x 1) h
  norm_num [a, b, permute, charge, Equiv.swap_apply_def, PiLp.single_apply] at e

/-- An additive two-part quantity is conserved under opposite transfers. -/
theorem transfer_conserves (a b δ : ℝ) : (a - δ) + (b + δ) = a + b := by ring

variable {S O H Y : Type*}

/-- A whole-system output computed from the existing description needs no
additional coordinate. Failure produces a pair that the description merges. -/
theorem no_extra_iff [Nonempty Y] (observe : S → O) (target : S → Y) :
    (∃ f : O → Y, ∀ x, f (observe x) = target x) ↔
      ¬ ∃ x y, observe x = observe y ∧ target x ≠ target y := by
  rw [factors_iff, ← missing_iff, not_not]

/-- An extension suffices exactly when it separates every unresolved pair.
The theorem leaves the physical interpretation of such an extension open. -/
theorem need_extra_iff (observe : S → O) (extra : S → H) (target : S → Y) :
    Sufficient (fun x => (observe x, extra x)) target ↔
      ∀ x y, observe x = observe y → target x ≠ target y → extra x ≠ extra y := by
  constructor
  · intro h x y ho ht he
    exact ht (h x y (Prod.ext ho he))
  · intro h x y hxy
    by_contra he
    exact h x y (congrArg Prod.fst hxy) he (congrArg Prod.snd hxy)

end D02.LC2_4
end
