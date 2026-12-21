import Mathlib.Analysis.Normed.Module.Basic

/-
D06.LC-3.1 zeroAtSharedCentre, of the chain `gravity-overlap`.
The statement is the frozen one of the chain map, character for character.
Every input is mathematics: no register row and no other function of the chain is used.
-/

set_option autoImplicit false

namespace D06.LC3_1

/-- In a real normed space, a vector that equals its own opposite is zero. -/
private theorem zero_of_eq_opposite {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {a : E}
    (h : a = -a) : a = 0 := by
  have h2 : (2 : ℝ) • a = 0 := by rw [two_smul]; exact add_eq_zero_iff_eq_neg.mpr h
  rw [← inv_smul_smul₀ (two_ne_zero : (2 : ℝ) ≠ 0) a, h2, smul_zero]

/-- A finite sum of places, each taken with a real coefficient, is zero when a permutation of the
outcomes sends every place to its opposite and leaves every coefficient as it is. -/
private theorem mirroredSum_eq_zero {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {ι : Type}
    [Fintype ι] (w : ι → ℝ) (x : ι → E) (σ : Equiv.Perm ι) (hx : ∀ i, x (σ i) = -x i)
    (hw : ∀ i, w (σ i) = w i) : ∑ i, w i • x i = 0 := by
  refine zero_of_eq_opposite ?_
  calc ∑ i, w i • x i = ∑ i, w (σ i) • x (σ i) := (Equiv.sum_comp σ fun i => w i • x i).symm
    _ = ∑ i, -(w i • x i) := Finset.sum_congr rfl fun i _ => by rw [hw i, hx i, smul_neg]
    _ = -∑ i, w i • x i := Finset.sum_neg_distrib _

theorem zeroAtSharedCentre {E : Type} [ng : NormedAddCommGroup E] [ns : NormedSpace ℝ E] (C : E → ℝ) (hC : ∀ R : E, C (-R) = C R) (f : ℝ → ℝ) (ι : Type) [fi : Fintype ι] (q : ι → ℝ) (x : ι → E) (σ : Equiv.Perm ι) (hx : ∀ i, x (σ i) = -x i) (hq : ∀ i, q (σ i) = q i) : ∑ i, (q i * f (C (x i)) / ∑ j, q j * f (C (x j))) • x i - (∑ i, q i)⁻¹ • ∑ i, q i • x i = 0
    := by
  -- the factor is the same at mirrored outcomes, so the first sum is a mirrored sum
  have h1 : ∑ i, (q i * f (C (x i)) / ∑ j, q j * f (C (x j))) • x i = 0 :=
    mirroredSum_eq_zero (fun i => q i * f (C (x i)) / ∑ j, q j * f (C (x j))) x σ hx
      fun i => by simp only [hq i, hx i, hC]
  -- the second sum is a mirrored sum as it stands
  have h2 : ∑ i, q i • x i = 0 := mirroredSum_eq_zero q x σ hx hq
  rw [h1, h2, smul_zero, sub_self]

end D06.LC3_1

#print axioms D06.LC3_1.zeroAtSharedCentre
