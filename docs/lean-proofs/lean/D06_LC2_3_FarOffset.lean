import Mathlib.Analysis.Calculus.LineDeriv.Basic
import Mathlib.Analysis.Calculus.Deriv.Slope
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring

/-!
# D06.LC-2.3 farOffset

One function of the chain map of the gravity-from-overlaps chain, proved from its card alone.
Changed by the physics lead (Claude) on 21 December 2026, after unit G6: the factor has to have a slope at zero
only. The proof is the prover's of 07:21 the same day (unit LP-A6), which used nothing else of the factor.
The statement is the card's Lean statement, character for character. It is a lemma of
mathematics: its hypotheses are the card's inputs `ng`, `ns`, `fk`, `hC`, `fi`, `hf`, `h0`, `hD`
and `hQ`, and nothing else. It holds for any finite type of other waves and any finite type of
outcomes.

The route:
1. for `r` above zero each value at `r • u k - x i` is `r⁻¹` times the value at
   `u k + (-r⁻¹) • x i`;
2. the line derivative along `x i`, read along `-r⁻¹`: `r ^ 2` times the difference between an
   outcome's total and one reference total, `∑ k, C k (r • u k)`, tends to `-∑ k, D k i`;
3. `f` has the slope `f₁` at zero in the strict sense: `r ^ 2` times the difference of `f` at the two
   totals tends to that limit times the slope at zero;
4. the total of share times factor tends to the total of the shares, which is not zero;
5. the shares about their own centre add up to zero, so the offset is the sum over the outcomes
   of share times factor difference over the total, times the place from the centre; its limit is
   taken term by term.
-/

namespace D06.LC2_3

/-- The shares taken about their own centre add up to zero. Algebra only. -/
private theorem centred {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {ι : Type} [Fintype ι]
    (q : ι → ℝ) (x : ι → E) (hQ : ∑ i, q i ≠ 0) :
    ∑ i, q i • (x i - (∑ j, q j)⁻¹ • ∑ j, q j • x j) = 0 := by
  simp only [smul_sub, Finset.sum_sub_distrib, ← Finset.sum_smul]
  rw [smul_smul, mul_inv_cancel₀ hQ, one_smul, sub_self]

/-- The offset from a point `c` about which the shares add up to zero, written against any one
reference value `w₀`. Algebra only. -/
private theorem offset_eq {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {ι : Type}
    [Fintype ι] (q w : ι → ℝ) (x : ι → E) (c : E) (w₀ s : ℝ) (hZ : ∑ j, q j * w j ≠ 0)
    (hc : ∑ i, q i • (x i - c) = 0) :
    s • (∑ i, (q i * w i / ∑ j, q j * w j) • x i - c)
      = ∑ i, (q i * (s * (w i - w₀)) / ∑ j, q j * w j) • (x i - c) := by
  have h1 : ∑ i, q i * w i / ∑ j, q j * w j = 1 := by
    simp only [div_eq_mul_inv]
    rw [← Finset.sum_mul, mul_inv_cancel₀ hZ]
  have h3 : ∀ i, (q i * (s * (w i - w₀)) / ∑ j, q j * w j) • (x i - c)
      = s • ((q i * w i / ∑ j, q j * w j) • x i) - s • ((q i * w i / ∑ j, q j * w j) • c)
        - (s * w₀ / ∑ j, q j * w j) • (q i • (x i - c)) := fun i => by module
  rw [Finset.sum_congr rfl fun i _ => h3 i, Finset.sum_sub_distrib, Finset.sum_sub_distrib,
    ← Finset.smul_sum, ← Finset.smul_sum, ← Finset.smul_sum, ← Finset.sum_smul, h1, hc,
    one_smul, smul_zero, sub_zero, smul_sub]

/-- The limit, for any totals `a i` and any one reference total `b` that tends to zero. -/
private theorem tendsto_offset {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {ι : Type}
    [Fintype ι] (f : ℝ → ℝ) (f₁ : ℝ) (hf : HasStrictDerivAt f f₁ 0) (h0 : f 0 = 1) (q : ι → ℝ) (x : ι → E)
    (hQ : ∑ i, q i ≠ 0) (a : ι → ℝ → ℝ) (b : ℝ → ℝ) (d : ι → ℝ)
    (hb : Filter.Tendsto b Filter.atTop (nhds 0))
    (hT : ∀ i, Filter.Tendsto (fun r : ℝ => r ^ 2 * (a i r - b r)) Filter.atTop (nhds (d i))) :
    Filter.Tendsto (fun r : ℝ => r ^ 2 • (∑ i, (q i * f (a i r) / ∑ j, q j * f (a j r)) • x i
        - (∑ i, q i)⁻¹ • ∑ i, q i • x i)) Filter.atTop
      (nhds (∑ i, (q i * (d i * f₁) / ∑ j, q j) • (x i - (∑ j, q j)⁻¹ • ∑ j, q j • x j))) := by
  -- Each total tends to zero: it is the reference plus `(r ^ 2)⁻¹` times a function with a limit.
  have hsq : Filter.Tendsto (fun r : ℝ => (r ^ 2)⁻¹) Filter.atTop (nhds 0) :=
    tendsto_inv_atTop_zero.comp (Filter.tendsto_pow_atTop two_ne_zero)
  have ha : ∀ i, Filter.Tendsto (a i) Filter.atTop (nhds 0) := by
    intro i
    have h := (hsq.mul (hT i)).add hb
    rw [zero_mul, zero_add] at h
    refine h.congr' ?_
    filter_upwards [Filter.eventually_gt_atTop (0 : ℝ)] with r hr
    rw [← mul_assoc, inv_mul_cancel₀ (pow_ne_zero 2 hr.ne'), one_mul, sub_add_cancel]
  -- The strict derivative of `f` at zero, read along each total and the reference.
  have hw : ∀ i, Filter.Tendsto (fun r : ℝ => r ^ 2 * (f (a i r) - f (b r))) Filter.atTop
      (nhds (d i * f₁)) := by
    intro i
    have hlo := (hasDerivAtFilter_iff_isLittleO.mp hf).comp_tendsto ((ha i).prodMk_nhds hb)
    have hN : Asymptotics.IsLittleO Filter.atTop
        (fun r : ℝ => f (a i r) - f (b r) - (a i r - b r) * f₁)
        (fun r : ℝ => a i r - b r) := hlo
    have hR : Filter.Tendsto
        (fun r : ℝ => r ^ 2 * (f (a i r) - f (b r) - (a i r - b r) * f₁))
        Filter.atTop (nhds 0) :=
      (Asymptotics.isLittleO_one_iff ℝ).mp
        (((Asymptotics.isBigO_refl (fun r : ℝ => r ^ 2) Filter.atTop).mul_isLittleO hN).trans_isBigO
          ((hT i).isBigO_one ℝ))
    have h := hR.add ((hT i).mul_const (f₁))
    rw [zero_add] at h
    exact h.congr fun r => by ring
  -- The factor tends to one: it has a slope at zero, so it is continuous there.
  have hc : Filter.Tendsto f (nhds 0) (nhds 1) := by
    have h := hf.hasDerivAt.continuousAt.tendsto
    rwa [h0] at h
  -- The total of share times factor tends to the total of the shares.
  have hZ : Filter.Tendsto (fun r : ℝ => ∑ j, q j * f (a j r)) Filter.atTop (nhds (∑ j, q j)) := by
    have h := tendsto_finsetSum Finset.univ fun j (_ : j ∈ Finset.univ) =>
      (hc.comp (ha j)).const_mul (q j)
    simpa only [mul_one, Function.comp_apply] using h
  -- The offset as a sum over the outcomes, and its limit term by term.
  have hmain : Filter.Tendsto (fun r : ℝ => ∑ i,
        (q i * (r ^ 2 * (f (a i r) - f (b r))) / ∑ j, q j * f (a j r))
          • (x i - (∑ j, q j)⁻¹ • ∑ j, q j • x j)) Filter.atTop
      (nhds (∑ i, (q i * (d i * f₁) / ∑ j, q j) • (x i - (∑ j, q j)⁻¹ • ∑ j, q j • x j))) :=
    tendsto_finsetSum Finset.univ fun i _ =>
      ((((hw i).const_mul (q i)).div hZ hQ).smul_const _)
  refine hmain.congr' ?_
  filter_upwards [hZ.eventually_ne hQ] with r hr
  exact (offset_eq q (fun i => f (a i r)) x _ (f (b r)) (r ^ 2) hr (centred q x hQ)).symm

theorem farOffset {E : Type} [ng : NormedAddCommGroup E] [ns : NormedSpace ℝ E] {κ : Type} [fk : Fintype κ] (C : κ → E → ℝ) (hC : ∀ (k : κ) (u : E) (t : ℝ), 0 < t → C k (t • u) = t⁻¹ * C k u) (f : ℝ → ℝ) (f₁ : ℝ) (u : κ → E) (ι : Type) [fi : Fintype ι] (q : ι → ℝ) (x : ι → E) (D : κ → ι → ℝ) (hf : HasStrictDerivAt f f₁ 0) (h0 : f 0 = 1) (hD : ∀ (k : κ) (i : ι), HasLineDerivAt ℝ (C k) (D k i) (u k) (x i)) (hQ : ∑ i, q i ≠ 0) : Filter.Tendsto (fun r : ℝ => r ^ 2 • (∑ i, (q i * f (∑ k, C k (r • u k - x i)) / ∑ j, q j * f (∑ k, C k (r • u k - x j))) • x i - (∑ i, q i)⁻¹ • ∑ i, q i • x i)) Filter.atTop (nhds (-f₁ • ∑ i, ((∑ j, q j)⁻¹ * q i * ∑ k, D k i) • (x i - (∑ j, q j)⁻¹ • ∑ j, q j • x j))) := by
  -- For `r` above zero, each value at `r • u k - x i` is `r⁻¹` times the value at
  -- `u k + (-r⁻¹) • x i`.
  have hscale : ∀ (k : κ) (i : ι) (r : ℝ), 0 < r →
      C k (r • u k - x i) = r⁻¹ * C k (u k + (-r⁻¹) • x i) := by
    intro k i r hr
    rw [← hC k _ r hr, smul_add, smul_smul, mul_neg, mul_inv_cancel₀ hr.ne', neg_one_smul,
      sub_eq_add_neg]
  -- The line derivative along `x i`, read along `-r⁻¹`.
  have hslope : ∀ (k : κ) (i : ι), Filter.Tendsto
      (fun r : ℝ => r ^ 2 * (C k (r • u k - x i) - C k (r • u k))) Filter.atTop
      (nhds (-D k i)) := by
    intro k i
    have hm : Filter.Tendsto (fun r : ℝ => -r⁻¹) Filter.atTop (nhdsWithin 0 {0}ᶜ) := by
      refine tendsto_nhdsWithin_iff.mpr ⟨?_, ?_⟩
      · have h : Filter.Tendsto (fun r : ℝ => -r⁻¹) Filter.atTop (nhds (-0)) :=
          tendsto_inv_atTop_zero.neg
        rwa [neg_zero] at h
      · filter_upwards [Filter.eventually_gt_atTop (0 : ℝ)] with r hr
        simpa using hr.ne'
    have h := ((hasDerivAt_iff_tendsto_slope.mp (hD k i)).comp hm).neg
    refine h.congr' ?_
    filter_upwards [Filter.eventually_gt_atTop (0 : ℝ)] with r hr
    have e : r * r⁻¹ = 1 := mul_inv_cancel₀ hr.ne'
    simp only [Function.comp_apply, slope, vsub_eq_sub, sub_zero, zero_smul, add_zero,
      smul_eq_mul, inv_neg, inv_inv]
    rw [hscale k i r hr, hC k (u k) r hr]
    linear_combination (-(r * (C k (u k + (-r⁻¹) • x i) - C k (u k)))) * e
  -- Summed over the other waves.
  have hT : ∀ i : ι, Filter.Tendsto
      (fun r : ℝ => r ^ 2 * (∑ k, C k (r • u k - x i) - ∑ k, C k (r • u k))) Filter.atTop
      (nhds (-∑ k, D k i)) := by
    intro i
    have h := tendsto_finsetSum Finset.univ fun k (_ : k ∈ Finset.univ) => hslope k i
    rw [Finset.sum_neg_distrib] at h
    refine h.congr fun r => ?_
    rw [← Finset.sum_sub_distrib, Finset.mul_sum]
  -- The reference total tends to zero.
  have hb : Filter.Tendsto (fun r : ℝ => ∑ k, C k (r • u k)) Filter.atTop (nhds 0) := by
    have h := tendsto_inv_atTop_zero.mul_const (∑ k, C k (u k))
    rw [zero_mul] at h
    refine h.congr' ?_
    filter_upwards [Filter.eventually_gt_atTop (0 : ℝ)] with r hr
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun k _ => (hC k (u k) r hr).symm
  -- The limit of the general lemma, and its value written as the statement writes it.
  have h := tendsto_offset f f₁ hf h0 q x hQ (fun i r => ∑ k, C k (r • u k - x i))
    (fun r => ∑ k, C k (r • u k)) (fun i => -∑ k, D k i) hb hT
  have e : (∑ i, (q i * ((-∑ k, D k i) * f₁) / ∑ j, q j)
        • (x i - (∑ j, q j)⁻¹ • ∑ j, q j • x j))
      = -f₁ • ∑ i, ((∑ j, q j)⁻¹ * q i * ∑ k, D k i)
        • (x i - (∑ j, q j)⁻¹ • ∑ j, q j • x j) := by
    refine (Finset.sum_congr rfl fun i _ => ?_).trans Finset.smul_sum.symm
    rw [smul_smul]
    congr 1
    ring
  rw [← e]
  exact h

end D06.LC2_3

#print axioms D06.LC2_3.farOffset
