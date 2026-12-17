import D01_LC2_1_StandingImport
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-! D01.LC-2.2 -/

/-! D01.LC-2.2. A positive wavelength on a one-dimensional periodic loop.
    The real cosine profile is an equal counterpropagating pair.
    Spatial periodicity alone does not require this pairing. -/

noncomputable section
namespace D01.LC2_2
open D01.LC2_1

def k (w : ℝ) := 2 * Real.pi / w
def omega (c w : ℝ) := c * k w
def harmonic (c L : ℝ) (n : ℕ) := c * (2 * Real.pi * n / L)

def standing (c w : ℝ) := profile (k w) (omega c w)

def WaveLaw (c : ℝ) (F : ℝ → ℝ → ℝ) : Prop :=
  ∀ s t, deriv (deriv (F s)) t =
    c^2 * deriv (deriv (fun x => F x t)) s

private theorem cos_second (a q s : ℝ) :
    deriv (deriv (fun x => a * Real.cos (q*x))) s =
      -q^2 * (a * Real.cos (q*s)) := by
  have linear (x : ℝ) : HasDerivAt (fun y => q*y) q x := by
    simpa only [mul_one] using (hasDerivAt_id' x).const_mul q
  have first : deriv (fun x => a * Real.cos (q*x)) =
      fun x => a * (-Real.sin (q*x) * q) :=
    funext fun x => ((linear x).cos.const_mul a).deriv
  rw [first]
  refine ((((linear s).sin.neg).mul_const q).const_mul a).deriv.trans ?_
  ring

theorem profile_law_iff (c q ν : ℝ) :
    WaveLaw c (profile q ν) ↔ ν^2 = c^2 * q^2 := by
  have space (s t : ℝ) :
      deriv (deriv (fun x => profile q ν x t)) s =
        -q^2 * profile q ν s t := by
    unfold profile
    simp_rw [mul_comm _ (Real.cos (ν*t))]
    exact cos_second _ _ _
  have time (s t : ℝ) :
      deriv (deriv (profile q ν s)) t = -ν^2 * profile q ν s t :=
    cos_second _ _ _
  constructor
  · intro h
    specialize h 0 0
    rw [time, space] at h
    simpa [profile] using h
  · intro h s t
    rw [time, space, h]
    ring

theorem omega_pos {c w : ℝ} (hc : 0 < c) (hw : 0 < w) : 0 < omega c w := by
  unfold omega k
  positivity

theorem positive_frequency {c w ν : ℝ} (hc : 0 < c) (hw : 0 < w) (hν : 0 < ν) :
    WaveLaw c (profile (k w) ν) ↔ ν = omega c w := by
  rw [profile_law_iff, ← mul_pow, sq_eq_sq_iff_eq_or_eq_neg]
  exact or_iff_left (ne_of_gt (lt_trans (neg_lt_zero.mpr (omega_pos hc hw)) hν))

theorem standing_law (c w : ℝ) : WaveLaw c (standing c w) :=
  (profile_law_iff _ _ _).2 (mul_pow _ _ _)

theorem quantized {c L w : ℝ} {n : ℕ} (hL : 0 < L) (hw : 0 < w)
    (fit : L = (n : ℝ)*w) : omega c w = harmonic c L n := by
  unfold omega k harmonic
  field_simp
  rw [fit]
  ring

theorem harmonic_succ (c L : ℝ) (n : ℕ) :
    harmonic c L (n+1) = harmonic c L n + harmonic c L 1 := by
  simp only [harmonic, Nat.cast_add, Nat.cast_one]
  ring

theorem harmonic_strict {c L : ℝ} (hc : 0 < c) (hL : 0 < L) :
    StrictMono (harmonic c L) := by
  intro n m h
  exact mul_lt_mul_of_pos_left (div_lt_div_of_pos_right
    (mul_lt_mul_of_pos_left (Nat.cast_lt.mpr h) (by positivity)) hL) hc

/-- A lower bound for positive modes of this loop. The constant mode
    has n = 0 and is not covered. -/
theorem fundamental_bound {c L w : ℝ} {n : ℕ}
    (hc : 0 < c) (hL : 0 < L) (hw : 0 < w) (fit : L = (n : ℝ)*w) :
    0 < harmonic c L 1 ∧ harmonic c L 1 ≤ omega c w := by
  have hn : n ≠ 0 := by
    intro h
    subst n
    simp only [Nat.cast_zero, zero_mul] at fit
    exact hL.ne' fit
  rw [quantized hL hw fit]
  exact ⟨by unfold harmonic; positivity,
    (harmonic_strict hc hL).monotone (Nat.pos_of_ne_zero hn)⟩

theorem standing_periodic {L w : ℝ} {n : ℕ} (hw : 0 < w)
    (fit : L = (n : ℝ)*w) (c t : ℝ) :
    Function.Periodic (fun s => standing c w s t) L := by
  intro s
  have period : k w * L = n * (2 * Real.pi) := by
    rw [fit, k]
    field_simp
  simp only [standing, profile, mul_add, period, Real.cos_add_nat_mul_two_pi]

/-- All positive frequencies compatible with the standing profile and a
    specified number of full wavelengths on this loop. -/
theorem confined_iff {c L w ν : ℝ} {n : ℕ}
    (hc : 0 < c) (hL : 0 < L) (hw : 0 < w) (hν : 0 < ν)
    (fit : L = (n : ℝ)*w) :
    WaveLaw c (profile (k w) ν) ↔ ν = harmonic c L n := by
  rw [positive_frequency hc hw hν, quantized hL hw fit]

open D01.LC1_2 D01.LC1_5

theorem periodic_state {L w : ℝ} {v u : Pair} (hL : 0 < L) (hw : 0 < w)
    (cl : Closes L w) (obs : Observable (phase w L) v u) (c t : ℝ) :
    Function.Periodic (fun s => field u (k w) (omega c w) s t) L := by
  obtain ⟨A, _, h⟩ := (import_sw_survival hL hw cl obs).2
  obtain ⟨n, _, fit⟩ := (closes_iff hL hw).mp cl
  intro s
  simp only [h]
  rw [show profile (k w) (omega c w) (s+L) t = profile (k w) (omega c w) s t from
      standing_periodic hw fit c t s]

end D01.LC2_2
end
