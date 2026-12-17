import D01_LC2_1_StandingImport
import D02_LC2_2_EventFibres

/-!
# Appendix C · D02.LC-2.3 · Standing-wave persistence [SW-SURVIVAL]

Use D01.LC-1.5 with the same exchange return and coherent cycle average.
An admissible carrier must also be single-valued around the untwisted loop.
The standing shape is a conclusion. Compactness alone permits travelling
waves, as proved by D01.LC1_5.compact_counterexample.
-/
noncomputable section
namespace D02.LC2_3
open D01.LC1_2 D01.LC1_5 D01.LC1_5.Readout D01.LC2_1
open D02.LC2_2

/-- A candidate mode on one internal loop. No standing condition is included. -/
structure Mode where
  length : ℝ
  wavelength : ℝ
  length_pos : 0 < length
  wavelength_pos : 0 < wavelength
  input : Pair
  state : Pair

def Persistent (m : Mode) : Prop :=
  Closes m.length m.wavelength ∧
    Seen (phase m.wavelength m.length) m.input m.state

def waveNumber (m : Mode) : ℝ := 2 * Real.pi / m.wavelength

/-- The imported selection theorem, with the closed carrier and the
    unmeasured intermediate histories made explicit. -/
theorem sw_survival {m : Mode} (h : Persistent m) :
    m.state ≠ 0 ∧ balanced m.state ∧ Standing m.state := by
  have obs := (seen_iff _ _ _).mp h.2
  exact ⟨obs.1, import_sw_survival m.length_pos m.wavelength_pos h.1 obs⟩

/-- Recover the allowed winding and the component which actually survives.
    In particular, a nonzero antisymmetric input can yield a zero readout. -/
theorem persistent_iff (m : Mode) :
    Persistent m ↔ Fits m.length m.wavelength ∧ m.state ≠ 0 ∧
      m.state = (symmetric m.input, symmetric m.input) := by
  unfold Persistent
  rw [closes_iff m.length_pos m.wavelength_pos, classified (phase_unit _ _)]
  refine and_congr_right fun fit => ?_
  rw [(seam_iff m.length_pos m.wavelength_pos).mpr fit, output, ite_eq_left rfl]

theorem unique_winding {m : Mode} (h : Persistent m) :
    ∃! n : ℕ, 0 < n ∧ m.length = n * m.wavelength := by
  obtain ⟨n, hn, fit⟩ := ((persistent_iff m).mp h).1
  refine ⟨n, ⟨hn, fit⟩, ?_⟩
  intro k hk
  exact Nat.cast_injective (R := ℝ)
    (mul_right_cancel₀ m.wavelength_pos.ne' (hk.2.symm.trans fit))

/-- At any fixed time the selected wave descends to a continuous field
    on the actual compact quotient. ν is an independently supplied frequency. -/
theorem descends {m : Mode} (h : Persistent m) (ν t : ℝ) :
    ∃ F : AddCircle m.length → ℂ, Continuous F ∧
      ∀ s : ℝ, F (s : AddCircle m.length) = field m.state (waveNumber m) ν s t := by
  obtain ⟨A, _, hA⟩ := (sw_survival h).2.2
  obtain ⟨g, hg, rep⟩ := h.1
  refine ⟨fun y => A * ((g y).re * Real.cos (ν*t) : ℝ), by fun_prop, ?_⟩
  intro s
  dsimp only
  rw [hA, rep, profile, waveNumber, phase, Complex.exp_ofReal_mul_I_re]
  rw [div_mul_eq_mul_div]

/-- The compact carrier at e lies entirely over e. -/
theorem attached (m : Mode) (e : Event) :
    IsCompact (fibre (AddCircle m.length) e) := by
  let _ : Fact (0 < m.length) := ⟨m.length_pos⟩
  exact compact_fibre _ _

/-- A full-wavelength state provides a concrete witness. -/
def fundamental : Mode := ⟨1, 1, zero_lt_one, zero_lt_one, (1,1), (1,1)⟩

theorem fundamental_persists : Persistent fundamental := by
  have h : Fits 1 1 := ⟨1, Nat.zero_lt_one, by simp⟩
  exact ⟨(closes_iff zero_lt_one zero_lt_one).mpr h,
    (seen_iff _ _ _).mpr (survives_even zero_lt_one zero_lt_one h)⟩

end D02.LC2_3
end
