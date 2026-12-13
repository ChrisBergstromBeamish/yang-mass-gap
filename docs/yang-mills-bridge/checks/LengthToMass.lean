import Mathlib.Analysis.Normed.Lp.ProdLp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/- Conditional kinematics. The wave equation, the positive branch of the
   mass shell and the assignment of a frequency to each mode are inputs.
   The packet result is for finite sums. No interacting spectrum is assumed. -/
namespace LengthToMass

/-- Eliminate the spatial wave number between the free dispersion relation
    and the mass shell. Here h denotes reduced Planck's constant. -/
theorem dispersion (h c k Ω ω m : ℝ) (hh : 0 ≤ h) (hw : 0 ≤ ω)
    (hm : 0 ≤ m) (wave : Ω^2 = (c*k)^2 + ω^2)
    (shell : (h*Ω)^2 - (c*(h*k))^2 = (m*c^2)^2) :
    m*c^2 = h*ω := by
  apply (sq_eq_sq₀ (mul_nonneg hm (sq_nonneg c)) (mul_nonneg hh hw)).mp
  rw [← shell, mul_pow h Ω, wave]
  ring

/-- Positive colour radius. Here g represents the mode factor times the
    internal speed. Doubling the radius halves the rest frequency. -/
theorem scale (g R : ℝ) (hg : 0 < g) (hR : 0 < R) :
    0 < g/R ∧ g/(2*R) = (g/R)/2 := by
  exact ⟨div_pos hg hR, by field_simp⟩

/-- Packet bound in arbitrary spatial dimension. Each u i is the vector
    (qᵢ c Kᵢ, qᵢ ωᵢ) with nonnegative action qᵢ. Its norm is the individual
    energy qᵢ Ωᵢ. The two projections of the sum are c P and ∑ qᵢ ωᵢ. -/
theorem packet {ι V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (s : Finset ι) (u : ι → WithLp 2 (V × ℝ)) (q : ι → ℝ) (w : ℝ)
    (hw : 0 ≤ w) (hq : ∀ i ∈ s, 0 ≤ q i)
    (floor : ∀ i ∈ s, w * q i ≤ (u i).snd) :
    (w * ∑ i ∈ s, q i)^2 ≤ (∑ i ∈ s, u i).snd ^ 2 ∧
    (∑ i ∈ s, u i).snd ^ 2 ≤
      (∑ i ∈ s, ‖u i‖)^2 - ‖(∑ i ∈ s, u i).fst‖^2 := by
  have h : w * ∑ i ∈ s, q i ≤ (∑ i ∈ s, u i).snd := by
    change _ ≤ (WithLp.sndₗ 2 ℝ V ℝ) (∑ i ∈ s, u i)
    rw [map_sum, Finset.mul_sum]
    exact Finset.sum_le_sum floor
  have h0 := mul_nonneg hw (Finset.sum_nonneg hq)
  refine ⟨(sq_le_sq₀ h0 (h0.trans h)).mpr h, ?_⟩
  have hn := norm_sum_le s u
  have hs := (sq_le_sq₀ (norm_nonneg _) ((norm_nonneg _).trans hn)).mpr hn
  rw [WithLp.prod_norm_sq_eq_of_L2, Real.norm_eq_abs, sq_abs] at hs
  linarith

#print axioms dispersion
#print axioms scale
#print axioms packet
end LengthToMass
