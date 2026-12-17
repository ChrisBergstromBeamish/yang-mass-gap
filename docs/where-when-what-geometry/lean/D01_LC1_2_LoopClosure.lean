import Mathlib.Analysis.Complex.Norm
import Mathlib.Topology.UniformSpace.HeineCantor
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.Analysis.SpecialFunctions.Complex.Log
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-! D01.LC-1.2 -/

namespace D01.LC1_2

variable {K : Type*} [MetricSpace K] [CompactSpace K]

/-- For a fixed continuous field and positive amplitude threshold, compactness
gives a uniform lower bound on the length needed for a half-turn in phase.
The bound depends on the field and threshold. -/
theorem compact_half_turn {F : K → ℂ} (hF : Continuous F) {a : ℝ} (ha : 0 < a) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ (γ : ℝ → K) (w : ℝ),
      (∀ s t, dist (γ s) (γ t) ≤ dist s t) → 0 < w →
      a ≤ ‖F (γ 0)‖ → F (γ (w/2)) = -F (γ 0) → 2 * δ ≤ w := by
  obtain ⟨δ, hd, hu⟩ := Metric.uniformContinuous_iff.mp
    (CompactSpace.uniformContinuous_of_continuous hF) a ha
  refine ⟨δ, hd, ?_⟩
  intro γ w hγ hw h0 hflip
  by_contra! h
  have hdist : dist (0 : ℝ) (w/2) < δ := by
    rw [Real.dist_eq, zero_sub, abs_neg, abs_of_pos (half_pos hw)]
    linarith
  have hc := hu (lt_of_le_of_lt (hγ 0 (w/2)) hdist)
  rw [dist_eq_norm, hflip, sub_neg_eq_add, ← two_mul, Complex.norm_mul] at hc
  norm_num at hc
  linarith

/-- If traversal length is also bounded, only bounded winding counts
can be realized by this fixed field above the amplitude threshold. -/
theorem compact_cycle_bound {F : K → ℂ} (hF : Continuous F)
    {a : ℝ} (ha : 0 < a) (B : ℝ) :
    ∃ M : ℝ, ∀ (γ : ℝ → K) (w : ℝ) (n : ℕ),
      (∀ s t, dist (γ s) (γ t) ≤ dist s t) → 0 < w →
      a ≤ ‖F (γ 0)‖ → F (γ (w/2)) = -F (γ 0) →
      (n : ℝ) * w ≤ B → (n : ℝ) ≤ M := by
  obtain ⟨δ, hd, hδ⟩ := compact_half_turn hF ha
  refine ⟨B / (2 * δ), ?_⟩
  intro γ w n hγ hw h0 hflip hB
  apply (le_div_iff₀ (mul_pos (by norm_num : (0 : ℝ) < 2) hd)).mpr
  exact (mul_le_mul_of_nonneg_left (hδ γ w hγ hw h0 hflip) (Nat.cast_nonneg n)).trans hB

end D01.LC1_2

/-! D01.LC-1.2. An untwisted scalar phase, measured in arclength along a loop.
    L is the traversal length, w is wavelength. "Closed" means a single-valued
    field on the quotient, with no imposed direction of propagation. -/
noncomputable section
namespace D01.LC1_2

def phase (w s : ℝ) : ℂ :=
  Complex.exp (((2 * Real.pi * s / w : ℝ) : ℂ) * Complex.I)

def Fits (L w : ℝ) : Prop := ∃ n : ℕ, 0 < n ∧ L = (n : ℝ) * w

def Closes (L w : ℝ) : Prop :=
  ∃ F : AddCircle L → ℂ, Continuous F ∧ ∀ s : ℝ, F (s : AddCircle L) = phase w s

theorem phase_zero (w : ℝ) : phase w 0 = 1 := by simp [phase]

theorem phase_unit (w s : ℝ) : ‖phase w s‖ = 1 :=
  Complex.norm_exp_ofReal_mul_I _

theorem phase_add (w x y : ℝ) : phase w (x + y) = phase w x * phase w y := by
  simp only [phase, mul_add, add_div, Complex.ofReal_add, add_mul, Complex.exp_add]

theorem phase_half {w : ℝ} (hw : 0 < w) : phase w (w/2) = -1 := by
  unfold phase
  rw [show 2 * Real.pi * (w/2) / w = Real.pi by field_simp, Complex.exp_pi_mul_I]

theorem phase_one_iff {w : ℝ} (hw : 0 < w) (s : ℝ) :
    phase w s = 1 ↔ (s : AddCircle w) = 0 := by
  rw [phase, Complex.exp_eq_one_iff, AddCircle.coe_eq_zero_iff]
  apply exists_congr
  intro n
  rw [zsmul_eq_mul]
  have hπ := Real.pi_pos
  constructor
  · intro h
    have eq := congrArg Complex.im h
    simp [Complex.mul_re, Complex.mul_im] at eq
    apply mul_left_cancel₀ (show 2 * Real.pi ≠ 0 by positivity)
    rw [div_eq_iff hw.ne'] at eq
    rw [show 2 * Real.pi * (n * w) = (n * (2 * Real.pi)) * w by ring]
    exact eq.symm
  · intro h
    rw [← h, show 2 * Real.pi * ((n : ℝ) * w) / w = (n : ℝ) * (2 * Real.pi) by
      field_simp]
    push_cast
    ring

theorem phase_eq_iff {w : ℝ} (hw : 0 < w) (s t : ℝ) :
    phase w s = phase w t ↔ ∃ m : ℤ, s - t = (m : ℝ) * w := by
  have he : phase w s = phase w (s - t) * phase w t := by
    rw [← phase_add, sub_add_cancel]
  calc
    _ ↔ phase w (s-t) = 1 := by
      conv_lhs => lhs; rw [he]
      exact mul_eq_right₀ (Complex.exp_ne_zero _)
    _ ↔ _ := by
      rw [phase_one_iff hw, AddCircle.coe_eq_zero_iff]
      exact exists_congr fun m => by rw [zsmul_eq_mul, eq_comm]

theorem seam_iff {L w : ℝ} (hL : 0 < L) (hw : 0 < w) :
    phase w L = 1 ↔ Fits L w := by
  rw [phase_one_iff hw, AddCircle.coe_eq_zero_of_pos_iff w hw hL]
  constructor
  · rintro ⟨n, hn⟩
    rw [nsmul_eq_mul] at hn
    refine ⟨n, Nat.pos_of_ne_zero ?_, hn.symm⟩
    intro h
    subst n
    exact hL.ne (by simpa using hn)
  · rintro ⟨n, _, hn⟩
    exact ⟨n, by rw [nsmul_eq_mul, ← hn]⟩

theorem periodic_iff (L w : ℝ) : Function.Periodic (phase w) L ↔ phase w L = 1 := by
  constructor
  · intro h
    simpa only [zero_add, phase_zero] using h 0
  · intro h x
    rw [phase_add, h, mul_one]

theorem compact_loop {L : ℝ} (hL : 0 < L) : CompactSpace (AddCircle L) := by
  let _ : Fact (0 < L) := ⟨hL⟩
  infer_instance

theorem closes_iff {L w : ℝ} (hL : 0 < L) (hw : 0 < w) :
    Closes L w ↔ Fits L w := by
  rw [← seam_iff hL hw]
  constructor
  · rintro ⟨F, _, hF⟩
    rw [← hF, AddCircle.coe_period, ← AddCircle.coe_zero L, hF, phase_zero]
  · intro hs
    let _ : Fact (0 < L) := ⟨hL⟩
    have per := (periodic_iff L w).mpr hs
    have hc : Continuous (phase w) := by unfold phase; fun_prop
    refine ⟨AddCircle.liftIco L 0 (phase w),
      AddCircle.liftIco_zero_continuous ((phase_zero w).trans hs.symm) hc.continuousOn, ?_⟩
    intro s
    have he := AddCircle.coe_image_Ico_eq L 0
    rw [zero_add] at he
    have mem : (s : AddCircle L) ∈ ((↑) : ℝ → AddCircle L) '' Set.Ico 0 L := by
      rw [he]
      exact Set.mem_univ _
    obtain ⟨x, hx, hxs⟩ := mem
    change (x : AddCircle L) = (s : AddCircle L) at hxs
    rw [← hxs, AddCircle.liftIco_zero_coe_apply hx]
    have hd : ((x - s : ℝ) : AddCircle L) = 0 := by rw [AddCircle.coe_sub, hxs, sub_self]
    obtain ⟨n, hn⟩ := (AddCircle.coe_eq_zero_iff L).mp hd
    simpa only [hn, add_sub_cancel, add_sub_cancel_left] using (per.zsmul n) s

/-- The period test is necessary along every loop in any internal space.
    Coincident points along a self-intersecting loop can impose more equations. -/
theorem along_loop {K : Type*} {L w : ℝ} (hL : 0 < L) (hw : 0 < w)
    (γ : ℝ → K) (F : K → ℂ) (loop : γ L = γ 0) {a : ℂ} (ha : a ≠ 0)
    (profile : ∀ s, F (γ s) = a * phase w s) : Fits L w := by
  apply (seam_iff hL hw).mp
  apply mul_left_cancel₀ ha
  rw [← profile, loop, profile, phase_zero]

/-- Multiple laps can close even when a single circuit fails. -/
theorem laps_iff {L w : ℝ} (hL : 0 < L) (hw : 0 < w) {q : ℕ} (hq : 0 < q) :
    phase w L ^ q = 1 ↔ Fits ((q : ℝ) * L) w := by
  rw [← seam_iff (mul_pos (Nat.cast_pos.mpr hq) hL) hw]
  have eq : phase w ((q : ℝ) * L) = phase w L ^ q := by
    unfold phase
    rw [← Complex.exp_natCast_mul]
    push_cast
    congr 1
    ring
  rw [eq]

/-- Coordinatewise closure covers any product of circles, including three. -/
theorem product_iff {J : Type*} (L w : J → ℝ) (hL : ∀ j, 0 < L j) (hw : ∀ j, 0 < w j) :
    (∀ j, Closes (L j) (w j)) ↔ ∀ j, Fits (L j) (w j) :=
  forall_congr' fun j => closes_iff (hL j) (hw j)

end D01.LC1_2
end
