/-
D06.LC-1.1 overlapScaling: the proof of the frozen statement of the chain map
(gravity_overlap_chain_msg2291, chain.json sha256 ff3ee49d1cc73ae4c48d5d75bcc16eb8cd04dc56423ad101068bb690511289c5).

The statement below is the card's Lean statement, character for character, under the card's Lean name
`D06.LC1_1.overlapScaling`. Every input is of type MATHEMATICS on the card; the proof uses the mathematics
library only. No measurability and no integrability of the two functions is used: the stretch by t is a
measurable embedding, so the change of variable holds for every function.

The route (the card's pseudo code):
  take the integral at the displacement t times u
  change the variable x to t times y
  the volume gives the cube of t, each function gives one over the square of t
  return one over t times the integral at the displacement u
-/
import Mathlib.MeasureTheory.Integral.Bochner.Basic
import Mathlib.MeasureTheory.Constructions.BorelSpace.Basic

namespace D06.LC1_1

theorem overlapScaling {E : Type} [ng : NormedAddCommGroup E] [ns : NormedSpace ℝ E] [ms : MeasurableSpace E] [bs : BorelSpace E] (μ : MeasureTheory.Measure E) (p₁ p₂ : ℝ → E → ℝ) (τ : ℝ) (hμ : ∀ t : ℝ, 0 < t → MeasureTheory.Measure.map (fun x : E => t • x) μ = ENNReal.ofReal ((t ^ 3)⁻¹) • μ) (h1 : ∀ (t : ℝ) (x : E), 0 < t → p₁ τ (t • x) = (t ^ 2)⁻¹ * p₁ τ x) (h2 : ∀ (t : ℝ) (x : E), 0 < t → p₂ τ (t • x) = (t ^ 2)⁻¹ * p₂ τ x) : ∀ (u : E) (t : ℝ), 0 < t → ∫ x, p₁ τ x * p₂ τ (x - t • u) ∂μ = t⁻¹ * ∫ x, p₁ τ x * p₂ τ (x - u) ∂μ := by
  intro u t ht
  have hne : t ≠ 0 := ne_of_gt ht
  have h3 : (t ^ 3 : ℝ) ≠ 0 := pow_ne_zero 3 hne
  -- the stretch by t is a homeomorphism of a Borel space, so a measurable embedding
  have hemb : MeasurableEmbedding (fun x : E => t • x) :=
    (Homeomorph.smulOfNeZero t hne).measurableEmbedding
  -- change the variable x to t times y (it holds for every function, by the embedding)
  have hmap : ∫ x, p₁ τ x * p₂ τ (x - t • u) ∂(MeasureTheory.Measure.map (fun x : E => t • x) μ)
      = ∫ y, p₁ τ (t • y) * p₂ τ (t • y - t • u) ∂μ :=
    hemb.integral_map (fun x => p₁ τ x * p₂ τ (x - t • u))
  -- the volume: hμ turns the stretched volume into one over the cube of t times the volume
  have hvol : ∫ x, p₁ τ x * p₂ τ (x - t • u) ∂(MeasureTheory.Measure.map (fun x : E => t • x) μ)
      = (t ^ 3)⁻¹ * ∫ x, p₁ τ x * p₂ τ (x - t • u) ∂μ := by
    rw [hμ t ht, MeasureTheory.integral_smul_measure,
      ENNReal.toReal_ofReal (inv_nonneg.mpr (pow_nonneg ht.le 3)), smul_eq_mul]
  -- each function gives one over the square of t (h1 and h2)
  have hpt : ∀ y : E, p₁ τ (t • y) * p₂ τ (t • y - t • u)
      = (t ^ 2)⁻¹ * (t ^ 2)⁻¹ * (p₁ τ y * p₂ τ (y - u)) := by
    intro y
    rw [← smul_sub, h1 t y ht, h2 t (y - u) ht]
    ring
  have hfun : ∫ y, p₁ τ (t • y) * p₂ τ (t • y - t • u) ∂μ
      = (t ^ 2)⁻¹ * (t ^ 2)⁻¹ * ∫ y, p₁ τ y * p₂ τ (y - u) ∂μ :=
    calc ∫ y, p₁ τ (t • y) * p₂ τ (t • y - t • u) ∂μ
        = ∫ y, (t ^ 2)⁻¹ * (t ^ 2)⁻¹ * (p₁ τ y * p₂ τ (y - u)) ∂μ :=
          congrArg (fun f : E → ℝ => ∫ y, f y ∂μ) (funext hpt)
      _ = (t ^ 2)⁻¹ * (t ^ 2)⁻¹ * ∫ y, p₁ τ y * p₂ τ (y - u) ∂μ :=
          MeasureTheory.integral_const_mul _ _
  -- put the three together: the cube of t over the fourth power of t is one over t
  calc ∫ x, p₁ τ x * p₂ τ (x - t • u) ∂μ
      = t ^ 3 * ((t ^ 3)⁻¹ * ∫ x, p₁ τ x * p₂ τ (x - t • u) ∂μ) := by
        rw [← mul_assoc, mul_inv_cancel₀ h3, one_mul]
    _ = t ^ 3 * ((t ^ 2)⁻¹ * (t ^ 2)⁻¹ * ∫ y, p₁ τ y * p₂ τ (y - u) ∂μ) := by
        rw [← hvol, hmap, hfun]
    _ = (t * t⁻¹) ^ 3 * (t⁻¹ * ∫ y, p₁ τ y * p₂ τ (y - u) ∂μ) := by ring
    _ = t⁻¹ * ∫ x, p₁ τ x * p₂ τ (x - u) ∂μ := by
        rw [mul_inv_cancel₀ hne, one_pow, one_mul]

end D06.LC1_1

#print axioms D06.LC1_1.overlapScaling
