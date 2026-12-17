import D01_LC2_3_ModeEnergy

/-! D01 · Standing-wave survival and mode energy -/

/-!
# D01.LC-1 and D01.LC-2

Main declarations
* D01.Chain.full_chain uses an untwisted loop, the direction-exchanging return
  of D01.LC1_5.Readout, a nonzero coherent readout and the scalar product wave law.
* D01.Chain.localized_chain also requires a normalized compactly supported
  density for the ordinary position.
* D01.LC1_5.compact_counterexample and D01.LC2_3.rest_plane_wave_does_not_decay
  show why these extra physical inputs matter.
* D01.Chain.witness rules out a vacuous selection with no admissible state.

The directional labels are internal. Complex linearity, the phase versus
length law, the readout, c and the energy calibration ℏ are model inputs.
No claim of literal occupation of continuous paths is used.
-/

noncomputable section
namespace D01.Chain
open D01.LC1_2 D01.LC1_5 D01.LC2_1 D01.LC2_2 D01.LC1_5.Readout

/-- D01.LC-1.1 through D01.LC-2.3 on a periodic loop. -/
def Result (L w c ℏ : ℝ) (u : Pair) : Prop :=
  CompactSpace (AddCircle L) ∧
  (∃ n : ℕ, 0 < n ∧ L = n*w ∧ omega c w = harmonic c L n) ∧
  (∀ (m : ℕ) (r : Fin m → ℝ) (n : Fin m → ℕ) (s : ℝ),
    (∀ j, 0 ≤ r j) →
    ‖D01.LC1_3.total r (fun j => phase w (s + n j * L))‖ = ∑ j, r j) ∧
  (∀ q : ℕ, 0 < q → D01.LC1_4.mean (phase w L) q = 1) ∧
  (u ≠ 0 ∧ balanced u ∧ Standing u) ∧
  (∀ t, Function.Periodic (fun s => field u (k w) (omega c w) s t) L) ∧
  WaveLaw c (standing c w) ∧
  (0 < harmonic c L 1 ∧ harmonic c L 1 ≤ omega c w) ∧
  (∀ p ω, D01.LC2_3.Dispersion.Free c (D01.LC2_3.Dispersion.wave w p ω) ↔
    ω^2 = (omega c w)^2 + c^2*p^2) ∧
  (∀ p ω, 0 ≤ ω → D01.LC2_3.Dispersion.Free c (D01.LC2_3.Dispersion.wave w p ω) →
    ℏ*ω = D01.LC2_3.energy c ℏ (omega c w) p) ∧
  D01.LC2_3.Result c ℏ (omega c w)

theorem full_chain {L w c ℏ : ℝ} {v u : Pair}
    (hL : 0 < L) (hw : 0 < w) (hc : 0 < c) (hh : 0 < ℏ)
    (cl : Closes L w) (measured : Seen (phase w L) v u) :
    Result L w c ℏ u := by
  have obs := (seen_iff _ _ _).mp measured
  obtain ⟨n, hn, fit⟩ := (closes_iff hL hw).mp cl
  have hz := (seam_iff hL hw).mpr ⟨n, hn, fit⟩
  refine ⟨compact_loop hL, ⟨n, hn, fit, quantized hL hw fit⟩,
    fun _ r j s hr => D01.LC1_3.Paths.lap_cluster hL hw cl s j r hr,
    fun q hq => ?_, ⟨obs.1, import_sw_survival hL hw cl obs⟩,
    periodic_state hL hw cl obs c, standing_law c w,
    fundamental_bound hc hL hw fit, D01.LC2_3.Dispersion.dispersion c w,
    fun _ _ hω h => D01.LC2_3.Dispersion.calibrated_energy h hω ℏ,
    D01.LC2_3.mode_energy hc hh (omega_pos hc hw)⟩
  rw [hz]
  exact D01.LC1_4.mean_one q hq

theorem witness {L w c ℏ : ℝ}
    (hL : 0 < L) (hw : 0 < w) (hc : 0 < c) (hh : 0 < ℏ)
    (fit : Fits L w) :
    Seen (phase w L) (1,1) (1,1) ∧ Result L w c ℏ (1,1) := by
  have h := (seen_iff _ _ _).mpr (survives_even hL hw fit)
  exact ⟨h, full_chain hL hw hc hh ((closes_iff hL hw).mpr fit) h⟩

/-- A single-valued nonzero phase field along a closed internal path
    supplies the circumference condition used by the loop theorem. -/
theorem from_internal_loop {K : Type*} {L w c ℏ : ℝ} {v u : Pair}
    (hL : 0 < L) (hw : 0 < w) (hc : 0 < c) (hh : 0 < ℏ)
    (γ : ℝ → K) (F : K → ℂ) (loop : γ L = γ 0) {a : ℂ} (ha : a ≠ 0)
    (law : ∀ s, F (γ s) = a * phase w s)
    (measured : Seen (phase w L) v u) :
    Result L w c ℏ u :=
  full_chain hL hw hc hh ((closes_iff hL hw).mpr (along_loop hL hw γ F loop ha law)) measured

open MeasureTheory

/-- Support of the rest-energy distribution comes from its prepared density. -/
theorem localized_chain {X : Type*} [MeasurableSpace X] [TopologicalSpace X] [T2Space X]
    {μ : Measure X} {S : Set X} {ρ : X → ℝ}
    {L w c ℏ : ℝ} {v u : Pair}
    (hL : 0 < L) (hw : 0 < w) (hc : 0 < c) (hh : 0 < ℏ)
    (cl : Closes L w) (measured : Seen (phase w L) v u)
    (hS : IsCompact S) (hp : ∀ x, 0 ≤ ρ x) (hi : Integrable ρ μ)
    (hn : (∫ x, ρ x ∂μ) = 1) (hs : ∀ x, x ∉ S → ρ x = 0) :
    Result L w c ℏ u ∧ D01.LC2_3.Local.Result μ S ρ c ℏ (omega c w) :=
  ⟨full_chain hL hw hc hh cl measured,
    D01.LC2_3.Local.localized_rest_energy hc hh (omega_pos hc hw) hS hp hi hn hs⟩

end D01.Chain
end
