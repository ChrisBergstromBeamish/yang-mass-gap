import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic
import Mathlib.MeasureTheory.Group.MeasurableEquiv

/-
D06.LC-1.2 overlapSameOnBothSides.
The statement is the card's, character for character
(CARD_2_D06.LC-1.2_overlapSameOnBothSides.md, made from chain.json,
sha256 ff3ee49d1cc73ae4c48d5d75bcc16eb8cd04dc56423ad101068bb690511289c5).
Mathematics only: the change of variable x to -x, then `e1` and `e2`.
-/

namespace D06.LC1_2

theorem overlapSameOnBothSides {E : Type} [ng : NormedAddCommGroup E] [ns : NormedSpace ℝ E] [ms : MeasurableSpace E] [bs : BorelSpace E] (μ : MeasureTheory.Measure E) (p₁ p₂ : ℝ → E → ℝ) (τ : ℝ) (hneg : MeasureTheory.Measure.map (fun x : E => -x) μ = μ) (e1 : ∀ x : E, p₁ τ (-x) = p₁ τ x) (e2 : ∀ x : E, p₂ τ (-x) = p₂ τ x) : ∀ R : E, ∫ x, p₁ τ x * p₂ τ (x - -R) ∂μ = ∫ x, p₁ τ x * p₂ τ (x - R) ∂μ := by
  intro R
  -- change the variable x to -x in the integral at the displacement R
  have hmap : ∫ x, p₁ τ x * p₂ τ (x - R) ∂(MeasureTheory.Measure.map (fun x : E => -x) μ)
      = ∫ x, p₁ τ (-x) * p₂ τ (-x - R) ∂μ :=
    MeasureTheory.integral_map_equiv (MeasurableEquiv.neg E) (fun x => p₁ τ x * p₂ τ (x - R))
  rw [hneg] at hmap
  rw [hmap]
  -- each function is the same at opposite places
  congr 1
  funext x
  rw [e1 x, sub_neg_eq_add, ← e2 (x + R), neg_add']

end D06.LC1_2

#print axioms D06.LC1_2.overlapSameOnBothSides
