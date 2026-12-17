import Mathlib.Analysis.Complex.Norm
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Data.Fin.Tuple.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Matrix.Mul
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Algebra.Module.LinearMap.Basic
import Mathlib.Algebra.Module.Pi
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Tactic.FieldSimp
import Mathlib.Analysis.Calculus.Deriv.Shift
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Analysis.Complex.Trigonometric
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.Tactic.LinearCombination

/-!
# Appendix. The free Schrödinger equation from an internal standing wave
Tested with Lean 4.37.0-rc1 and Mathlib 31ce06eaadf4a200c0e1407c5f10953cf606b8f8.
Run lake env lean StandingWaveAppendix.lean in that Mathlib environment.

Read StandingAppendix.WavePaths.Chain and WavePaths.chart_chain first.
The single statement connects the assumed wave law, its exact finite
solutions, their sum over histories, the slow limit and the final PDE.

PhaseTests treats visibility as a measurement supplied from outside Lean.
PathWeights checks coherent readout with equal and unequal amplitudes.
WavePaths.one_step and all_histories start from linear maps on finite states.
VaryingSteps.weight_ne_zero_iff characterizes allowed histories.
CellPaths.detector proves an analogous finite resolution identity on a
possibly infinite-dimensional state space whenever its operations are defined.
ProductMetric.split derives the spatial split in a product chart.
WavePaths.parent_free verifies the exact superposition before scaling.
WavePaths.carrier recovers that field from the summed and decoded histories.
WavePaths.refinement allows arbitrary finite time slices and coordinates.
spectral_limit separately checks the squared-error limit for L² amplitudes.
from_paths also illustrates a finite preparation on three internal spaces.

Inputs include the metric form, regularity for the classical interpretation,
the free scalar law, a nonzero positive mode, a frequency branch, and the
conversion from frequency to energy. The phase tests additionally assume a
specified detector model. Linear evolution between complete resolutions
suffices for the history identity. Neither worldlines nor a probability
measure on continuous paths are inferred from this identity.
Mathlib derivatives are total. Use sufficiently smooth fields and metrics
when interpreting the coordinate expressions as classical derivatives.
-/

namespace StandingAppendix

noncomputable section
namespace BasisExample

/-- The sum and difference coordinates of a two-component state. -/
def change (x y : ℂ) : ℂ × ℂ :=
  ((x + y) / (Real.sqrt 2 : ℂ), (x - y) / (Real.sqrt 2 : ℂ))

private theorem two : (Real.sqrt 2 : ℂ) * (Real.sqrt 2 : ℂ) = 2 := by
  rw [← Complex.ofReal_mul, Real.mul_self_sqrt (by norm_num)]
  norm_num

theorem invertible (x y : ℂ) :
    change (change x y).1 (change x y).2 = (x, y) := by
  simp only [change, Prod.mk.injEq, ← add_div, ← sub_div, div_div, two]
  constructor <;> ring

/-- For the first mode returning to itself with the common phase removed,
    the two contributions in the new basis are each 1/2. -/
theorem two_contributions :
    (change (change 1 0).1 0).1 = 1/2 ∧
    (change 0 (change 1 0).2).1 = 1/2 ∧
    (change (change 1 0).1 0).1 + (change 0 (change 1 0).2).1 = 1 := by
  simp only [change, add_zero, zero_add, sub_zero, div_div, two]
  norm_num

end BasisExample
end

/-! Phase scans and a multipath consistency test.
Runs, apparatus settings, errors and reported visibilities are external
observations. These theorems concern the predictions of specified models. -/
noncomputable section
namespace PhaseTests

def visibility (hi lo : ℝ) : ℝ := (hi - lo) / (hi + lo)

/-- A mixture with fixed route and response probabilities is phase independent. -/
theorem excludes_fixed_mixture {hi lo : ℝ} (h : visibility hi lo ≠ 0) (p q₁ q₂ : ℝ) :
    ¬ (hi = p*q₁ + (1-p)*q₂ ∧ lo = p*q₁ + (1-p)*q₂) := by
  rintro ⟨h₁, h₂⟩
  apply h
  simp [visibility, h₁, h₂]

/-- Use the reported 94% as a nominal input. The general test only needs V ≠ 0. -/
theorem nominal_visibility {hi lo : ℝ} (h : visibility hi lo = 94/100) (p q₁ q₂ : ℝ) :
    ¬ (hi = p*q₁ + (1-p)*q₂ ∧ lo = p*q₁ + (1-p)*q₂) := by
  apply excludes_fixed_mixture
  rw [h]
  norm_num

/-- Under squared-modulus readout, varying only a relative phase can
    change the intensity only when both amplitudes are present. -/
theorem both_present {a b z w : ℂ} (hz : ‖z‖ = 1) (hw : ‖w‖ = 1)
    (h : ‖a + z*b‖^2 ≠ ‖a + w*b‖^2) : a ≠ 0 ∧ b ≠ 0 := by
  constructor
  · intro ha
    apply h
    simp [ha, hz, hw]
  · intro hb
    apply h
    simp [hb]

/-- Nonzero visibility forces both contributions in this two-amplitude
    model, even with common detector gain and background. -/
theorem visibility_implies_both {a b z w : ℂ} {gain bg : ℝ}
    (hz : ‖z‖ = 1) (hw : ‖w‖ = 1)
    (h : visibility (gain * ‖a + z*b‖^2 + bg) (gain * ‖a + w*b‖^2 + bg) ≠ 0) :
    a ≠ 0 ∧ b ≠ 0 := by
  apply both_present hz hw
  intro he
  apply h
  simp [visibility, he]

/-- The tagged contribution and the sum of the others must both be nonzero.
    All untagged amplitudes are held fixed across the two settings. -/
theorem tagged_present {J : Type*} [Fintype J] [DecidableEq J] (a : J → ℂ)
    (j : J) {z w : ℂ} (hz : ‖z‖ = 1) (hw : ‖w‖ = 1)
    (h : ‖(∑ i ∈ Finset.univ.erase j, a i) + z * a j‖^2 ≠
         ‖(∑ i ∈ Finset.univ.erase j, a i) + w * a j‖^2) :
    a j ≠ 0 ∧ (∑ i ∈ Finset.univ.erase j, a i) ≠ 0 :=
  (both_present hz hw h).symm

/-- Fixed amplitudes, with zero background. The three-way residual
    vanishes even when the pairwise interference terms are nonzero. -/
theorem third_order_zero (a b c : ℂ) :
    ‖a + b + c‖^2 - ‖a + b‖^2 - ‖a + c‖^2 - ‖b + c‖^2 +
      ‖a‖^2 + ‖b‖^2 + ‖c‖^2 = 0 := by
  simp only [Complex.sq_norm, Complex.normSq_apply, Complex.add_re, Complex.add_im]
  ring

end PhaseTests
end

/- Two alternative paths or path families arriving at one detector.
   For the resolved case, orthogonal records distinguish the paths.
   For the coherent case, no record distinguishes them. The squared
   modulus rule is an input. Weights are probabilities after normalization. -/
noncomputable section
namespace PathWeights
open scoped ComplexConjugate

def resolved (a b : ℂ) : ℝ := ‖a‖^2 + ‖b‖^2
def coherent (a b : ℂ) : ℝ := ‖a + b‖^2

theorem interference (a b : ℂ) :
    coherent a b = resolved a b + 2 * (a * conj b).re := by
  simp only [coherent, resolved, Complex.sq_norm, Complex.normSq_add]

theorem bounds (a b : ℂ) :
    (‖a‖ - ‖b‖)^2 ≤ coherent a b ∧ coherent a b ≤ (‖a‖ + ‖b‖)^2 := by
  have h : |‖a‖ - ‖b‖| ≤ ‖a + b‖ := by
    simpa only [norm_neg, sub_neg_eq_add] using abs_norm_sub_norm_le a (-b)
  constructor
  · rw [← sq_abs]
    exact pow_le_pow_left₀ (abs_nonneg _) h 2
  · exact pow_le_pow_left₀ (norm_nonneg _) (norm_add_le a b) 2

/-- Equal magnitudes permit total cancellation or full reinforcement. -/
theorem equal_magnitudes (a : ℂ) :
    resolved a (-a) = resolved a a ∧ coherent a (-a) = 0 ∧
    coherent a a = 4 * ‖a‖^2 := by
  refine ⟨by simp [resolved], by simp [coherent], ?_⟩
  rw [interference, Complex.mul_conj, Complex.ofReal_re, Complex.normSq_eq_norm_sq]
  unfold resolved
  ring

/-- With unequal magnitudes 1/2 and 1/4, reversing the relative sign
    changes the coherent weight from 9/16 to 1/16, leaving 5/16 resolved. -/
theorem unequal_example :
    let a : ℂ := ((1 / 2 : ℝ) : ℂ)
    let b : ℂ := ((1 / 4 : ℝ) : ℂ)
    resolved a b = 5/16 ∧ resolved a (-b) = 5/16 ∧
    coherent a b = 9/16 ∧ coherent a (-b) = 1/16 := by
  simp only [resolved, coherent, Complex.sq_norm, Complex.normSq_apply,
    Complex.ofReal_re, Complex.ofReal_im, Complex.add_re, Complex.add_im,
    Complex.neg_re, Complex.neg_im]
  norm_num

end PathWeights
end

/-!
# A finite sum over histories

K is any finite set of configurations. U b a is the complex amplitude
from a to b in one time step. A forbidden step may be assigned zero.
A history of n + 1 steps between fixed endpoints has n freely summed
intermediate labels. The newest label comes first.

The transfer amplitudes and the one-step eigenmode are hypotheses.
These results do not choose an internal geometry, compute individual
step weights, or take a continuum limit.
-/

namespace PathSum
open Matrix

variable {K : Type*}

/-- Product of the step amplitudes along one complete history. -/
def weight (U : Matrix K K ℂ) : (n : ℕ) → (Fin n → K) → K → K → ℂ
  | 0, _, b, a => U b a
  | n + 1, h, b, a => U b (h 0) * weight U n (Fin.tail h) (h 0) a

variable [Fintype K] [DecidableEq K]

/-- Every sequence of intermediate labels contributes exactly once. -/
theorem histories (U : Matrix K K ℂ) (n : ℕ) (b a : K) :
    (U ^ (n + 1)) b a = ∑ h : Fin n → K, weight U n h b a := by
  induction n generalizing b with
  | zero => simp [weight]
  | succ n ih =>
    rw [pow_succ' U (n + 1), Matrix.mul_apply]
    simp_rw [ih, Finset.mul_sum]
    rw [← Fintype.sum_prod_type']
    refine Fintype.sum_equiv (Fin.consEquiv (fun _ : Fin (n + 1) => K)) _ _ ?_
    intro x
    simp [Fin.consEquiv_apply, weight]

/-- A one-step eigenvalue determines the factor after every step count. -/
theorem mode_power {U : Matrix K K ℂ} {v : K → ℂ} {z : ℂ}
    (h : U *ᵥ v = z • v) (n : ℕ) :
    (U ^ n) *ᵥ v = z ^ n • v := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ' U, ← Matrix.mulVec_mulVec, ih, Matrix.mulVec_smul, h,
        smul_smul, pow_succ]

/-- Sum first over paths with fixed endpoints, then over the prepared
initial amplitudes. A rest phase of -θ per step accumulates coherently. -/
theorem histories_phase {U : Matrix K K ℂ} {v : K → ℂ} (θ : ℝ)
    (h : U *ᵥ v = Complex.exp (-Complex.I * θ) • v) (n : ℕ) (b : K) :
    (∑ a : K, (∑ r : Fin n → K, weight U n r b a) * v a) =
      Complex.exp (↑(n + 1 : ℕ) * (-Complex.I * θ)) * v b := by
  simp_rw [← histories, Complex.exp_natCast_mul]
  exact congrFun (mode_power h (n + 1)) b

end PathSum

namespace VaryingSteps
open Matrix

variable {J : Type*}

/-- For n steps ending at j, h lists all preceding labels in reverse time order,
    starting with the label immediately before j and ending at the initial label.
    U t b a maps a at time t to b at time t+1. -/
def weight (U : ℕ → Matrix J J ℂ) (v : J → ℂ) : (n : ℕ) → (Fin n → J) → J → ℂ
  | 0, _, j => v j
  | n + 1, h, j => U n j (h 0) * weight U v n (Fin.tail h) (h 0)

/-- Nonzero initial amplitude and nonzero transfer on every edge. -/
def allowed (U : ℕ → Matrix J J ℂ) (v : J → ℂ) : (n : ℕ) → (Fin n → J) → J → Prop
  | 0, _, j => v j ≠ 0
  | n + 1, h, j => U n j (h 0) ≠ 0 ∧ allowed U v n (Fin.tail h) (h 0)

theorem weight_ne_zero_iff (U : ℕ → Matrix J J ℂ) (v : J → ℂ)
    (n : ℕ) (h : Fin n → J) (j : J) :
    weight U v n h j ≠ 0 ↔ allowed U v n h j := by
  induction n generalizing j with
  | zero => rfl
  | succ n ih => rw [weight, allowed, mul_ne_zero_iff, ih]

variable [Fintype J]

/-- The evolution rule specifies just one linear step at a time. -/
def evolve (U : ℕ → Matrix J J ℂ) (v : J → ℂ) : ℕ → J → ℂ
  | 0 => v
  | n + 1 => U n *ᵥ evolve U v n

/-- Each history occurs once in the expansion, even when terms cancel. -/
theorem expansion (U : ℕ → Matrix J J ℂ) (v : J → ℂ) (n : ℕ) (j : J) :
    evolve U v n j = ∑ h : Fin n → J, weight U v n h j := by
  induction n generalizing j with
  | zero => simp [evolve, weight]
  | succ n ih =>
    rw [evolve, Matrix.mulVec, dotProduct]
    simp_rw [ih, Finset.mul_sum]
    rw [← Fintype.sum_prod_type']
    refine Fintype.sum_equiv (Fin.consEquiv (fun _ : Fin (n + 1) => J)) _ _ ?_
    intro x
    simp [Fin.consEquiv_apply, weight]

end VaryingSteps

/-! A finite resolution at each of finitely many times. The state space E may
be infinite dimensional. Each map must act on E, including on split states. -/
namespace CellPaths

variable {E J : Type*} [AddCommGroup E] [Module ℂ E]

def run (U : ℕ → E →ₗ[ℂ] E) (v : E) : ℕ → E
  | 0 => v
  | n + 1 => U n (run U v n)

/-- h lists cells in reverse order, with h 0 immediately before the last step. -/
def contribution (U : ℕ → E →ₗ[ℂ] E) (P : ℕ → J → E →ₗ[ℂ] E) (v : E) :
    (n : ℕ) → (Fin n → J) → E
  | 0, _ => v
  | n + 1, h => U n (P n (h 0) (contribution U P v n (Fin.tail h)))

variable [Fintype J]

theorem expansion (U : ℕ → E →ₗ[ℂ] E) (P : ℕ → J → E →ₗ[ℂ] E)
    (resolve : ∀ t w, ∑ j, P t j w = w) (v : E) (n : ℕ) :
    run U v n = ∑ h : Fin n → J, contribution U P v n h := by
  induction n with
  | zero => simp [run, contribution]
  | succ n ih =>
    rw [run, ← resolve n (run U v n), ih]
    simp_rw [map_sum]
    rw [← Fintype.sum_prod_type']
    refine Fintype.sum_equiv (Fin.consEquiv (fun _ : Fin (n + 1) => J)) _ _ ?_
    intro x
    simp [Fin.consEquiv_apply, contribution]

/-- Linear detector amplitude, before squaring. -/
theorem detector (U : ℕ → E →ₗ[ℂ] E) (P : ℕ → J → E →ₗ[ℂ] E)
    (resolve : ∀ t w, ∑ j, P t j w = w) (v : E) (n : ℕ) (D : E →ₗ[ℂ] ℂ) :
    D (run U v n) = ∑ h : Fin n → J, D (contribution U P v n h) := by
  rw [expansion U P resolve, map_sum]

variable {X : Type*} [DecidableEq J]

/-- A cell mask on all complex functions on X. Restrictions to a smaller
    space of states require a separate closure argument. -/
def mask (label : ℕ → X → J) (t : ℕ) (j : J) : (X → ℂ) →ₗ[ℂ] (X → ℂ) where
  toFun f x := if label t x = j then f x else 0
  map_add' f g := by
    funext x
    by_cases h : label t x = j <;> simp [h]
  map_smul' c f := by
    funext x
    by_cases h : label t x = j <;> simp [h]

theorem mask_resolves (label : ℕ → X → J) (t : ℕ) (f : X → ℂ) :
    ∑ j, mask label t j f = f := by
  funext x
  simp [Finset.sum_apply, mask]

theorem cell_detector (U : ℕ → (X → ℂ) →ₗ[ℂ] (X → ℂ)) (label : ℕ → X → J)
    (f : X → ℂ) (n : ℕ) (D : (X → ℂ) →ₗ[ℂ] ℂ) :
    D (run U f n) = ∑ h : Fin n → J, D (contribution U (mask label) f n h) :=
  detector U (mask label) (mask_resolves label) f n D

end CellPaths

/- Spatial Schrödinger equation for any finite Fourier superposition.
   The coefficient D is obtained from the low-frequency dispersion in
   the other proofs. No derivative identities for the waves are assumed. -/
noncomputable section
namespace PlanePDE
open Complex

variable {n : ℕ} {J : Type*} [Fintype J]

def line (A z b : J → ℂ) (s : ℝ) : ℂ :=
  ∑ j, A j * Complex.exp (z j + b j * (s : ℂ))

private theorem line_deriv (A z b : J → ℂ) (s : ℝ) :
    deriv (line A z b) s = line (fun j ↦ b j * A j) z b s := by
  unfold line
  apply HasDerivAt.deriv
  apply HasDerivAt.fun_sum
  intro j _
  have h := (((hasDerivAt_id' (s : ℂ)).const_mul (b j)).const_add (z j)).cexp
  have h' := (h.const_mul (A j)).comp_ofReal (z := s)
  convert h' using 1
  ring

private theorem line_second (A z b : J → ℂ) :
    deriv (deriv (line A z b)) 0 = ∑ j, b j ^ 2 * A j * Complex.exp (z j) := by
  rw [show deriv (line A z b) = line (fun j ↦ b j * A j) z b from
    funext (line_deriv A z b), line_deriv]
  simp only [line, Complex.ofReal_zero, mul_zero, add_zero, sq, mul_assoc]

/-- Displacement by s along coordinate axis i. -/
def shift (x : Fin n → ℝ) (i : Fin n) (s : ℝ) (l : Fin n) : ℝ :=
  x l + if l = i then s else 0

def laplacian (f : (Fin n → ℝ) → ℂ) (x : Fin n → ℝ) : ℂ :=
  ∑ i : Fin n, deriv (deriv (fun s : ℝ ↦ f (shift x i s))) 0

def ksq (k : Fin n → ℝ) : ℝ := ∑ i, (k i)^2

def spatial (k x : Fin n → ℝ) : ℂ :=
  I * ((∑ i, k i * x i : ℝ) : ℂ)

def temporal (D : ℝ) (k : Fin n → ℝ) : ℂ :=
  -I * ((D * ksq k : ℝ) : ℂ)

/-- A_j exp(i k_j · x − i D |k_j|² t), summed over any finite index type. -/
def packet (D : ℝ) (A : J → ℂ) (k : J → Fin n → ℝ) (x : Fin n → ℝ) (t : ℝ) : ℂ :=
  line A (fun j ↦ spatial (k j) x) (fun j ↦ temporal D (k j)) t

private theorem spatial_shift (k x : Fin n → ℝ) (i : Fin n) (s : ℝ) :
    spatial k (shift x i s) = spatial k x + I * (k i : ℂ) * (s : ℂ) := by
  simp only [spatial, shift, mul_add, Finset.sum_add_distrib, mul_ite, mul_zero,
    Finset.sum_ite_eq', Finset.mem_univ, ite_true, Complex.ofReal_add, Complex.ofReal_mul]
  ring

theorem packet_laplacian (D : ℝ) (A : J → ℂ) (k : J → Fin n → ℝ)
    (x : Fin n → ℝ) (t : ℝ) :
    laplacian (fun y ↦ packet D A k y t) x =
    line (fun j ↦ -(ksq (k j) : ℂ) * A j) (fun j ↦ spatial (k j) x)
      (fun j ↦ temporal D (k j)) t := by
  let z := fun j ↦ spatial (k j) x + temporal D (k j) * (t : ℂ)
  have hs (i : Fin n) :
      (fun s ↦ packet D A k (shift x i s) t) =
        line A z (fun j ↦ I * (k j i : ℂ)) := by
    funext s
    unfold packet line
    apply Finset.sum_congr rfl
    intro j _
    dsimp [z]
    rw [spatial_shift]
    ring_nf
  unfold laplacian
  simp only [hs, line_second]
  rw [Finset.sum_comm]
  unfold line
  apply Finset.sum_congr rfl
  intro j _
  simp only [← Finset.sum_mul, z, mul_pow, I_sq, neg_one_mul, Finset.sum_neg_distrib,
    ksq, Complex.ofReal_sum, Complex.ofReal_pow]

theorem schrodinger (D : ℝ) (A : J → ℂ) (k : J → Fin n → ℝ)
    (x : Fin n → ℝ) (t : ℝ) :
    I * deriv (packet D A k x) t =
      -(D : ℂ) * laplacian (fun y ↦ packet D A k y t) x := by
  rw [packet_laplacian]
  unfold packet
  rw [line_deriv]
  simp only [line, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  simp only [temporal, Complex.ofReal_mul, ← mul_assoc, mul_neg, I_mul_I]
  ring

theorem calibrated (c Ω ℏ m : ℝ) (hΩ : 0 < Ω) (hm : 0 < m)
    (h : ℏ * Ω = m * c^2) (A : J → ℂ) (k : J → Fin n → ℝ)
    (x : Fin n → ℝ) (t : ℝ) :
    let ψ := packet (c^2/(2*Ω)) A k
    I * (ℏ : ℂ) * deriv (ψ x) t =
      -((ℏ^2 / (2*m) : ℝ) : ℂ) * laplacian (fun y ↦ ψ y t) x := by
  have hs : ℏ^2 / (2*m) = ℏ * (c^2 / (2*Ω)) := by
    field_simp
    linear_combination ℏ * h
  dsimp only
  rw [hs, Complex.ofReal_mul, mul_comm I, mul_assoc, schrodinger]
  ring

end PlanePDE
end

/-!
Local scalar Laplace–Beltrami calculation. The inverse metric is assumed
to have blocks I₃ and G(y), with no mixed entries. The volume density ρ(y)
is independent of x. For a product metric G = g_K⁻¹ and ρ = √det(g_K).
The algebra works for any such coefficients with ρ(y) > 0. Use a smooth
chart and fields with the indicated derivatives for the classical reading.
-/
noncomputable section
namespace ProductMetric
open PlanePDE

abbrev Coord (d : ℕ) := Fin d → ℝ
abbrev X := Coord 3
variable {d : ℕ}

def axis (i : Fin d) (f : Coord d → ℂ) (y : Coord d) : ℂ :=
  deriv (fun s => f (shift y i s)) 0

def D : Fin 3 ⊕ Fin d → (Coord d → X → ℂ) → Coord d → X → ℂ
  | .inl i, f, y, x => axis i (f y) x
  | .inr i, f, y, x => axis i (fun z => f z x) y

variable (ρ : Coord d → ℝ) (G : Coord d → Fin d → Fin d → ℝ)

def block (y : Coord d) : (Fin 3 ⊕ Fin d) → (Fin 3 ⊕ Fin d) → ℂ
  | .inl i, .inl j => if j = i then 1 else 0
  | .inr i, .inr j => G y i j
  | _, _ => 0

def internal (f : Coord d → ℂ) (y : Coord d) : ℂ :=
  (ρ y : ℂ)⁻¹ * ∑ i, axis i (fun z =>
    (ρ z : ℂ) * ∑ j, (G z i j : ℂ) * axis j f z) y

def total (F : Coord d → X → ℂ) (y : Coord d) (x : X) : ℂ :=
  (ρ y : ℂ)⁻¹ * ∑ i, D i (fun z u =>
    (ρ z : ℂ) * ∑ j, block G z i j * D j F z u) y x

private theorem axis_scale {m : ℕ} (i : Fin m) (a : ℂ) (f : Coord m → ℂ)
    (z : Coord m) : axis i (fun y => a * f y) z = a * axis i f z := by
  simp only [axis, deriv_const_mul_field']

theorem internal_scale (a : ℂ) (f : Coord d → ℂ) :
    internal ρ G (fun y => a * f y) = fun y => a * internal ρ G f y := by
  have step (i : Fin d) (z : Coord d) :
      (ρ z : ℂ) * ∑ j, (G z i j : ℂ) * axis j (fun y => a * f y) z =
        a * ((ρ z : ℂ) * ∑ j, (G z i j : ℂ) * axis j f z) := by
    simp only [axis_scale, Finset.mul_sum]
    apply Finset.sum_congr rfl
    intro j _
    ring
  funext y
  simp only [internal, step]
  simp only [axis_scale, ← Finset.mul_sum]
  ring

private theorem axis_twice (i : Fin 3) (f : X → ℂ) (x : X) :
    axis i (axis i f) x = deriv (deriv (fun s => f (shift x i s))) 0 := by
  have aux (s : ℝ) :
      axis i f (shift x i s) = deriv (fun r => f (shift x i r)) s := by
    have sh (r : ℝ) : shift (shift x i s) i r = shift x i (r + s) := by
      funext j
      by_cases h : j = i <;> simp [shift, h]
      ring
    unfold axis
    simp_rw [sh]
    simpa only [zero_add] using deriv_comp_add_const (fun r => f (shift x i r)) s 0
  exact congrArg (fun h : ℝ → ℂ => deriv h 0) (funext aux)

theorem split (F : Coord d → X → ℂ) (y : Coord d) (x : X) (hp : 0 < ρ y) :
    total ρ G F y x = laplacian (F y) x + internal ρ G (fun z => F z x) y := by
  have hn : (ρ y : ℂ) ≠ 0 := Complex.ofReal_ne_zero.mpr hp.ne'
  simp only [total, Fintype.sum_sum_type, D, block, ite_mul, one_mul, zero_mul,
    Finset.sum_ite_eq', Finset.mem_univ, ite_true, Finset.sum_const_zero,
    add_zero, zero_add, axis_scale, internal, laplacian]
  rw [mul_add]
  congr 1
  rw [← Finset.mul_sum, inv_mul_cancel_left₀ hn]
  exact Finset.sum_congr rfl (fun i _ => axis_twice i (F y) x)

end ProductMetric
end

/- Substitute an internal standing mode into the free equation. -/
noncomputable section
namespace ExactPlane
open Complex PlanePDE

variable {n : ℕ} {K : Type*}

def wave (Y : K → ℂ) (k : Fin n → ℝ) (ω : ℝ) (y : K) (x : Fin n → ℝ) (t : ℝ) : ℂ :=
  Complex.exp (spatial k x + (-I * ω) * (t : ℂ)) * Y y

private theorem second (a z b : ℂ) (t : ℝ) :
    deriv (deriv (fun s : ℝ ↦ Complex.exp (z + b * s) * a)) t =
    b^2 * (Complex.exp (z + b * t) * a) := by
  have h (v : ℂ) (r : ℝ) :
      deriv (fun s : ℝ ↦ Complex.exp (z + b * s) * v) r =
        Complex.exp (z + b * r) * (b * v) := by
    have d := (((hasDerivAt_id' (r : ℂ)).const_mul b).const_add z).cexp
    rw [((d.mul_const v).comp_ofReal (z := r)).deriv]
    ring
  rw [funext (h a), h]
  ring

theorem spatial_eq (Y : K → ℂ) (k : Fin n → ℝ) (ω : ℝ) (y : K)
    (x : Fin n → ℝ) (t : ℝ) :
    laplacian (fun u ↦ wave Y k ω y u t) x =
      -(ksq k : ℂ) * wave Y k ω y x t := by
  simpa [packet, line, wave, Complex.exp_add, mul_assoc, mul_comm, mul_left_comm] using
    packet_laplacian 0 (fun _ : Unit ↦ Complex.exp ((-I * ω) * (t : ℂ)) * Y y)
      (fun _ ↦ k) x 0

/-- Full free PDE, with the sign convention ∂ₜ²Φ − c²ΔΦ + AΦ = 0. -/
def solves (A : (K → ℂ) → K → ℂ) (c : ℝ) (Φ : K → (Fin n → ℝ) → ℝ → ℂ) : Prop :=
  ∀ x t y, deriv (deriv (Φ y x)) t -
    (c : ℂ)^2 * laplacian (fun u ↦ Φ y u t) x + A (fun v ↦ Φ v x t) y = 0

theorem solves_iff (A : (K → ℂ) → K → ℂ) (Y : K → ℂ)
    (k : Fin n → ℝ) (Ω c ω : ℝ)
    (hA : ∀ (a : ℂ) (f : K → ℂ), A (fun y ↦ a * f y) = fun y ↦ a * A f y)
    (hY : ∃ y, Y y ≠ 0) (he : ∀ y, A Y y = (Ω : ℂ)^2 * Y y) :
    solves A c (wave Y k ω) ↔ ω^2 = Ω^2 + c^2 * ksq k := by
  have residual (x : Fin n → ℝ) (t : ℝ) (y : K) :
      deriv (deriv (wave Y k ω y x)) t -
        (c : ℂ)^2 * laplacian (fun u ↦ wave Y k ω y u t) x +
        A (fun v ↦ wave Y k ω v x t) y =
      ((Ω^2 + c^2 * ksq k - ω^2 : ℝ) : ℂ) * wave Y k ω y x t := by
    rw [spatial_eq]
    unfold wave
    rw [second, hA]
    simp only [he, mul_pow, neg_sq, I_sq, ofReal_sub, ofReal_add, ofReal_pow, ofReal_mul]
    ring
  unfold solves
  simp only [residual]
  constructor
  · intro h
    obtain ⟨y, hy⟩ := hY
    have hn : wave Y k ω y 0 0 ≠ 0 := mul_ne_zero (Complex.exp_ne_zero _) hy
    exact (sub_eq_zero.mp (Complex.ofReal_eq_zero.mp
      ((mul_eq_zero.mp (h 0 0 y)).resolve_right hn))).symm
  · intro h x t y
    rw [← h, sub_self, Complex.ofReal_zero, zero_mul]

end ExactPlane
end

/-!
## Convergence of the slow phase and spectral packets

Let e shrink the laboratory wave number and let T be slow time (t = T/e²).
o is the positive rest frequency and u is the unscaled c²|k|².
The spectral space can use any measure, including a product with mode labels.
The theorem proves convergence of the integrated squared error for every
measurable square-integrable amplitude, without a compact support assumption.
-/
open Filter Topology MeasureTheory

noncomputable section
namespace StrongLimit

def slow (e o u : ℝ) : ℝ :=
  u / (Real.sqrt (o^2 + e^2 * u) + o)

theorem slow_eq {e o u : ℝ} (he : e ≠ 0) (ho : 0 < o) (hu : 0 ≤ u) :
    slow e o u = (Real.sqrt (o^2 + e^2 * u) - o) / e^2 := by
  have ht : 0 ≤ o^2 + e^2*u := by positivity
  have hp : 0 < Real.sqrt (o^2 + e^2*u) + o := by positivity
  unfold slow
  rw [div_eq_div_iff hp.ne' (pow_ne_zero 2 he)]
  nlinarith [Real.sq_sqrt ht]

theorem at_zero {o : ℝ} (ho : 0 < o) (u : ℝ) :
    slow 0 o u = u / (2*o) := by
  simp only [slow, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow,
    zero_mul, add_zero, Real.sqrt_sq ho.le, two_mul]

def evolve (a : ℂ) (r T : ℝ) : ℂ :=
  a * Complex.exp (((-(r*T) : ℝ) : ℂ) * Complex.I)

theorem norm_evolve (a : ℂ) (r T : ℝ) : ‖evolve a r T‖ = ‖a‖ := by
  simp [evolve, Complex.norm_exp]

theorem phase_limit (a : ℂ) {o : ℝ} (ho : 0 < o) (u T : ℝ) :
    Tendsto (fun e => evolve a (slow e o u) T) (𝓝 0)
      (𝓝 (evolve a (u/(2*o)) T)) := by
  have hpos : Real.sqrt (o^2+(0:ℝ)^2*u)+o ≠ 0 := by positivity
  have hden : Continuous (fun e : ℝ => Real.sqrt (o^2 + e^2*u) + o) := by fun_prop
  have hc : ContinuousAt (fun e => slow e o u) 0 :=
    continuousAt_const.div hden.continuousAt hpos
  rw [← at_zero ho u]
  have hc' : Continuous (fun r => evolve a r T) := by unfold evolve; fun_prop
  exact hc'.continuousAt.tendsto.comp hc.tendsto

variable {X : Type*} [MeasurableSpace X] {μ : Measure X}

/-- A spectral packet can include a measurable collection of different rest
frequencies. No uniform positive lower bound is needed for this strong limit. -/
theorem packet_limit {o u : X → ℝ} {a : X → ℂ}
    (hm : Measurable o) (hu : Measurable u) (ha : Measurable a)
    (ho : ∀ᵐ x ∂μ, 0 < o x)
    (h2 : Integrable (fun x => ‖a x‖^2) μ) (T : ℝ) :
    Tendsto (fun e : ℝ => ∫ x,
      ‖evolve (a x) (slow e (o x) (u x)) T -
        evolve (a x) (u x / (2*o x)) T‖^2 ∂μ) (𝓝 0) (𝓝 0) := by
  let F : ℝ → X → ℝ := fun e x =>
    ‖evolve (a x) (slow e (o x) (u x)) T -
      evolve (a x) (u x / (2*o x)) T‖^2
  have meas : ∀ e, AEStronglyMeasurable (F e) μ := by
    intro e
    apply Measurable.aestronglyMeasurable
    unfold F evolve slow
    fun_prop
  have bound : ∀ e x, ‖F e x‖ ≤ 4 * ‖a x‖^2 := by
    intro e x
    unfold F
    rw [Real.norm_of_nonneg (sq_nonneg _)]
    have hh := norm_sub_le (evolve (a x) (slow e (o x) (u x)) T)
      (evolve (a x) (u x / (2*o x)) T)
    rw [norm_evolve, norm_evolve] at hh
    exact (pow_le_pow_left₀ (norm_nonneg _) hh 2).trans (by nlinarith)
  have hlim : ∀ᵐ x ∂μ, Tendsto (fun e => F e x) (𝓝 0) (𝓝 0) := by
    filter_upwards [ho] with x hx
    have h := (((phase_limit (a x) hx (u x) T).sub_const
      (evolve (a x) (u x / (2*o x)) T)).norm).pow 2
    simpa [F] using h
  have q := tendsto_integral_filter_of_dominated_convergence
    (μ := μ) (l := 𝓝 (0 : ℝ)) (F := F) (f := fun _ => (0 : ℝ))
    (fun x => 4 * ‖a x‖^2) (Eventually.of_forall meas)
    (Eventually.of_forall fun e => Eventually.of_forall (bound e)) (h2.const_mul 4) hlim
  simpa only [integral_zero] using q

end StrongLimit
end

noncomputable section
open PlanePDE StrongLimit Filter Topology MeasureTheory

variable {n : ℕ} {J : Type*} [Fintype J]

def frequency (Ω c : ℝ) (k : Fin n → ℝ) : ℝ :=
  Real.sqrt (Ω^2 + c^2 * ksq k)

/- Remove the common rest phase and use T = ε²t, X = εx. -/
def residual (Ω c ε : ℝ) (k : Fin n → ℝ) : ℝ :=
  (frequency Ω c (fun i => ε * k i) - Ω) / ε^2

theorem rationalize {Ω ε : ℝ} (hΩ : 0 < Ω) (hε : ε ≠ 0) (c : ℝ) (k : Fin n → ℝ) :
    residual Ω c ε k = slow ε Ω (c^2 * ksq k) := by
  have hk : 0 ≤ ksq k := Finset.sum_nonneg fun i _ => sq_nonneg _
  rw [slow_eq hε hΩ (mul_nonneg (sq_nonneg _) hk)]
  have hscale : ksq (fun i => ε * k i) = ε^2 * ksq k := by
    simp only [ksq, mul_pow, Finset.mul_sum]
  unfold residual frequency
  rw [hscale, mul_left_comm (c^2) (ε^2)]

theorem residual_limit {Ω : ℝ} (hΩ : 0 < Ω) (c : ℝ) (k : Fin n → ℝ) :
    Tendsto (fun ε => residual Ω c ε k) (𝓝[≠] (0 : ℝ))
      (𝓝 (c^2/(2*Ω) * ksq k)) := by
  let u := c^2 * ksq k
  have hd : Continuous (fun ε : ℝ => Real.sqrt (Ω^2 + ε^2*u) + Ω) := by fun_prop
  have hp : Real.sqrt (Ω^2 + (0 : ℝ)^2*u) + Ω ≠ 0 := by positivity
  have ht : ContinuousAt (fun ε => slow ε Ω u) 0 :=
    continuousAt_const.div hd.continuousAt hp
  rw [show c^2/(2*Ω) * ksq k = slow 0 Ω u by rw [at_zero hΩ]; dsimp [u]; ring]
  apply (ht.tendsto.mono_left nhdsWithin_le_nhds).congr'
  filter_upwards [self_mem_nhdsWithin] with ε hε
  exact (rationalize hΩ hε c k).symm

/- Sum the limiting components with the initial amplitudes held fixed. -/
def envelope (Ω c ε : ℝ) (a : J → ℂ) (k : J → Fin n → ℝ) (X : Fin n → ℝ) (T : ℝ) : ℂ :=
  ∑ j, a j * Complex.exp (spatial (k j) X -
    Complex.I * (residual Ω c ε (k j) : ℂ) * (T : ℂ))

theorem finite_limit {Ω : ℝ} (hΩ : 0 < Ω) (c : ℝ)
    (a : J → ℂ) (k : J → Fin n → ℝ) (X : Fin n → ℝ) (T : ℝ) :
    Tendsto (fun ε => envelope Ω c ε a k X T) (𝓝[≠] (0 : ℝ))
      (𝓝 (packet (c^2/(2*Ω)) a k X T)) := by
  unfold envelope packet line
  apply tendsto_finsetSum
  intro j _
  let f := fun r : ℝ => a j * Complex.exp (spatial (k j) X - Complex.I * (r : ℂ) * (T : ℂ))
  have hf : Continuous f := by unfold f; fun_prop
  have last := (hf.tendsto _).comp (residual_limit hΩ c (k j))
  simpa only [Function.comp_def, f, temporal, neg_mul, sub_eq_add_neg] using last

/-- L² extension at fixed T. In the appendix n = 3 and μ is Lebesgue measure. -/
theorem spectral_limit {Ω : ℝ} (hΩ : 0 < Ω) (c T : ℝ)
    {μ : Measure (Fin n → ℝ)} {a : (Fin n → ℝ) → ℂ}
    (ha : Measurable a) (h2 : Integrable (fun k => ‖a k‖^2) μ) :
    Tendsto (fun ε : ℝ => ∫ k, ‖evolve (a k) (residual Ω c ε k) T -
      evolve (a k) (c^2/(2*Ω)*ksq k) T‖^2 ∂μ) (𝓝[≠] (0 : ℝ)) (𝓝 0) := by
  have hu : Measurable (fun k : Fin n → ℝ => c^2 * ksq k) := by
    unfold ksq
    fun_prop
  have lim := packet_limit (o := fun _ => Ω) measurable_const hu ha
    (Eventually.of_forall fun _ => hΩ) h2 T
  apply (lim.mono_left nhdsWithin_le_nhds).congr'
  filter_upwards [self_mem_nhdsWithin] with ε hε
  apply integral_congr_ae
  apply Eventually.of_forall
  intro k
  dsimp only
  rw [rationalize hΩ hε, show c^2 / (2*Ω)*ksq k = c^2*ksq k/(2*Ω) by ring]

end

noncomputable section
open ExactPlane PlanePDE Filter Topology

abbrev Lab := Fin 3 → ℝ
abbrev Internal (K : Type*) := (K → ℂ) → K → ℂ
abbrev Spatial (K : Type*) := (K → Lab → ℂ) → K → Lab → ℂ

variable {K J : Type*}

/-- Product of ordinary space with a joint internal geometry.
    No split of the internal profile into separate factors is assumed. -/
def ProductSplit (L : Spatial K) (ΔK : Internal K) : Prop :=
  ∀ F y x, L F y x = laplacian (F y) x + ΔK (fun z => F z x) y

def RespectsScale (ΔK : Internal K) : Prop :=
  ∀ (b : ℂ) (f : K → ℂ), ΔK (fun y => b * f y) = fun y => b * ΔK f y

/-- The free wave hypothesis, with □ = ∂ₜ² − c² Δtotal.
    No explicit mass term. L is the total spatial Laplacian. -/
def Free (L : Spatial K) (c : ℝ) (Φ : K → Lab → ℝ → ℂ) : Prop :=
  ∀ x t y, deriv (deriv (Φ y x)) t = (c : ℂ)^2 * L (fun z u => Φ z u t) y x

def Aop (ΔK : Internal K) (c : ℝ) : Internal K :=
  fun f y => -(c : ℂ)^2 * ΔK f y

/-- With the product split, the internal term is exactly −AΦ. -/
theorem free_iff {L : Spatial K} {ΔK : Internal K} (hs : ProductSplit L ΔK)
    (c : ℝ) (Φ : K → Lab → ℝ → ℂ) :
    Free L c Φ ↔ solves (Aop ΔK c) c Φ := by
  unfold Free solves Aop
  apply forall_congr'
  intro x
  apply forall_congr'
  intro t
  apply forall_congr'
  intro y
  rw [hs]
  constructor
  · intro h
    rw [h]
    ring
  · intro h
    linear_combination h

/-- A nonzero mode in the positive spectrum of −ΔK supplies Ω = c√lam. -/
theorem rest_eigen {ΔK : Internal K} {Y : K → ℂ} {lam : ℝ}
    (hl : 0 < lam) (he : ∀ y, ΔK Y y = -(lam : ℂ) * Y y) (c : ℝ) :
    ∀ y, Aop ΔK c Y y = ((c * Real.sqrt lam : ℝ) : ℂ)^2 * Y y := by
  intro y
  unfold Aop
  have hsq : ((c * Real.sqrt lam : ℝ) : ℂ)^2 = ((c^2 * lam : ℝ) : ℂ) := by
    rw [← Complex.ofReal_pow, mul_pow, Real.sq_sqrt hl.le]
  rw [he, hsq]
  push_cast
  ring

/-- The positive-frequency solution of the full free PDE is unique
    at each wave vector on this specified internal eigenmode. -/
theorem positive_branch {L : Spatial K} {ΔK : Internal K} {Y : K → ℂ}
    {lam c : ℝ} (hs : ProductSplit L ΔK) (hd : RespectsScale ΔK)
    (hc : 0 < c) (hl : 0 < lam) (hY : ∃ y, Y y ≠ 0)
    (he : ∀ y, ΔK Y y = -(lam : ℂ) * Y y)
    (q : Lab) (ω : ℝ) :
    (0 < ω ∧ Free L c (wave Y q ω)) ↔ ω = frequency (c * Real.sqrt lam) c q := by
  have hA : RespectsScale (Aop ΔK c) := by
    intro b f
    funext y
    unfold Aop
    rw [hd]
    ring
  rw [free_iff hs, solves_iff _ _ _ _ _ _ hA hY (rest_eigen hl he c)]
  have hk : 0 ≤ ksq q := Finset.sum_nonneg fun i _ => sq_nonneg _
  have hp : 0 < (c * Real.sqrt lam)^2 + c^2 * ksq q := by positivity
  unfold frequency
  constructor
  · rintro ⟨hw, h⟩
    rw [← h, Real.sqrt_sq hw.le]
  · rintro rfl
    exact ⟨Real.sqrt_pos.mpr hp, Real.sq_sqrt hp.le⟩

/-- Once −ΔK has eigenvalue lam, both mass and spreading are fixed.
    The conversion from angular frequency to mass uses ℏΩ = m c². -/
theorem coefficients {c lam : ℝ} (ℏ : ℝ) (hc : 0 < c) (hl : 0 < lam) :
    let Ω := c * Real.sqrt lam
    ℏ * Ω / c^2 = ℏ * Real.sqrt lam / c ∧
    c^2 / (2*Ω) = c / (2*Real.sqrt lam) := by
  dsimp only
  have hp : 0 < Real.sqrt lam := Real.sqrt_pos.mpr hl
  constructor <;> field_simp

variable [Fintype J]

/-- One joint rest mode, arbitrary finite Fourier amplitudes.
    m is the calibration ℏΩ/c². D is fixed by geometry and c alone. -/
def Conclusion (L : Spatial K) (Y : K → ℂ) (lam c ℏ : ℝ)
    (a : J → ℂ) (k : J → Lab) : Prop :=
  let Ω := c * Real.sqrt lam
  let m := ℏ * Ω / c^2
  let D := c^2 / (2*Ω)
  let ψ := packet D a k
  (∀ q : Lab, ∀ ω : ℝ, (0 < ω ∧ Free L c (wave Y q ω)) ↔ ω = frequency Ω c q) ∧
    (0 < m ∧ D = ℏ/(2*m)) ∧
    (∀ X T, Tendsto (fun ε => envelope Ω c ε a k X T) (𝓝[≠] (0 : ℝ)) (𝓝 (ψ X T)) ∧
      Complex.I * (ℏ : ℂ) * deriv (ψ X) T =
        -((ℏ^2/(2*m) : ℝ) : ℂ) * laplacian (fun Z => ψ Z T) X)

/-- Main implication for any K, including Q × S × C with internal couplings. -/
theorem appendix {L : Spatial K} {ΔK : Internal K} {Y : K → ℂ} {lam c ℏ : ℝ}
    (hs : ProductSplit L ΔK) (hd : RespectsScale ΔK)
    (hc : 0 < c) (hl : 0 < lam) (hℏ : 0 < ℏ)
    (hY : ∃ y, Y y ≠ 0) (he : ∀ y, ΔK Y y = -(lam : ℂ) * Y y)
    (a : J → ℂ) (k : J → Lab) : Conclusion L Y lam c ℏ a k := by
  let Ω := c * Real.sqrt lam
  let m := ℏ * Ω / c^2
  have ho : 0 < Ω := by unfold Ω; positivity
  have hm : 0 < m := by unfold m; positivity
  have hcal : ℏ * Ω = m * c^2 := (div_mul_cancel₀ _ (by positivity : c^2 ≠ 0)).symm
  have coeff : c^2/(2*Ω) = ℏ/(2*m) := by
    field_simp
    nlinarith [hcal]
  exact ⟨positive_branch hs hd hc hl hY he, ⟨hm, coeff⟩,
    fun X T => ⟨finite_limit ho c a k X T, calibrated c Ω ℏ m ho hm hcal a k X T⟩⟩

end

noncomputable section

open ProductMetric

/-- A scalar product chart. Ordinary space has three Euclidean axes.
    The d internal coordinates may include charge, spin and colour.
    G(y) is the internal inverse metric and ρ(y) its positive volume density.
    The product and divergence forms are used explicitly by ProductMetric. -/
theorem in_product_chart {d : ℕ} {J : Type*} [Fintype J]
    (ρ : Coord d → ℝ) (G : Coord d → Fin d → Fin d → ℝ)
    (hρ : ∀ y, 0 < ρ y) {Y : Coord d → ℂ} {lam c ℏ : ℝ}
    (hc : 0 < c) (hl : 0 < lam) (hℏ : 0 < ℏ)
    (hY : ∃ y, Y y ≠ 0) (he : ∀ y, internal ρ G Y y = -(lam : ℂ) * Y y)
    (a : J → ℂ) (k : J → Lab) : Conclusion (total ρ G) Y lam c ℏ a k := by
  exact appendix (ΔK := internal ρ G)
    (fun F y x => ProductMetric.split ρ G F y x (hρ y))
    (internal_scale ρ G) hc hl hℏ hY he a k

/-- The preparation has N+1 steps with amplitudes U. Sum over initial
    labels and all N intermediate labels to get each Fourier coefficient.
    The propagation law after preparation is a separate physical input. -/
def histories {J : Type*} [Fintype J] (U : Matrix J J ℂ)
    (v : J → ℂ) (N : ℕ) (j : J) : ℂ :=
  ∑ i, (∑ h : Fin N → J, PathSum.weight U N h j i) * v i

theorem from_paths {Q S C J : Type*} [Fintype J] [DecidableEq J]
    {L : Spatial (Q × S × C)} {ΔK : Internal (Q × S × C)}
    {Y : Q × S × C → ℂ} {lam c ℏ : ℝ}
    (hs : ProductSplit L ΔK) (hd : RespectsScale ΔK)
    (hc : 0 < c) (hl : 0 < lam) (hℏ : 0 < ℏ)
    (hY : ∃ y, Y y ≠ 0) (he : ∀ y, ΔK Y y = -(lam : ℂ) * Y y)
    (U : Matrix J J ℂ) (v : J → ℂ) (N : ℕ) (k : J → Lab) :
    histories U v N = (U ^ (N+1)).mulVec v ∧
    Conclusion L Y lam c ℏ (histories U v N) k := by
  refine ⟨?_, appendix hs hd hc hl hℏ hY he _ k⟩
  funext j
  unfold histories
  simp_rw [← PathSum.histories]
  rfl

end

noncomputable section
namespace WavePaths
open PlanePDE ExactPlane Filter Topology

variable {J K : Type*}

abbrev Vec (J : Type*) := J → ℂ
abbrev Step (J : Type*) := Vec J →ₗ[ℂ] Vec J

/-- Start from a sequence of linear maps, without a sum over histories. -/
def run (F : ℕ → Step J) (v : Vec J) : ℕ → Vec J
  | 0 => v
  | n+1 => F n (run F v n)

section Linear
variable [Fintype J] [DecidableEq J]

def kernel (F : ℕ → Step J) (n : ℕ) : Matrix J J ℂ :=
  LinearMap.toMatrix' (F n)

theorem column (F : ℕ → Step J) (n : ℕ) (b a : J) :
    kernel F n b a = F n (Pi.single a 1) b :=
  LinearMap.toMatrix'_apply _ _ _

/-- Linearity and a complete coordinate list fix every matrix entry. -/
theorem one_step (F : ℕ → Step J) (n : ℕ) (v : Vec J) (b : J) :
    F n v b = ∑ a, F n (Pi.single a 1) b * v a := by
  have h := congrFun (LinearMap.toMatrix'_mulVec (F n) v) b
  simpa only [Matrix.mulVec, dotProduct, LinearMap.toMatrix'_apply] using h.symm

def paths (F : ℕ → Step J) (v : Vec J) (n : ℕ) (b : J) : ℂ :=
  ∑ h : Fin n → J, VaryingSteps.weight (kernel F) v n h b

/-- The all-histories representation is a consequence of composing linear maps. -/
theorem all_histories (F : ℕ → Step J) (v : Vec J) (n : ℕ) :
    run F v n = paths F v n := by
  have e : run F v n = VaryingSteps.evolve (kernel F) v n := by
    induction n with
    | zero => rfl
    | succ n ih =>
      rw [run, VaryingSteps.evolve, ← ih]
      exact (LinearMap.toMatrix'_mulVec (F n) _).symm
  rw [e]
  funext b
  exact VaryingSteps.expansion _ _ _ _

end Linear

section Tagged
variable [Fintype J] [DecidableEq J]

/-- An operational witness for one term. A phase tag must change only
    the specified history, keeping all the other amplitudes fixed.
    A tag applied to an entire arm can witness only that group. -/
theorem tagged_history (F : ℕ → Step J) (v : Vec J) (n : ℕ) (b : J)
    (h : Fin n → J) {z w : ℂ} (hz : ‖z‖ = 1) (hw : ‖w‖ = 1)
    (changeInSignal :
      let A := fun r => VaryingSteps.weight (kernel F) v n r b
      let R := ∑ r ∈ Finset.univ.erase h, A r
      ‖R + z * A h‖^2 ≠ ‖R + w * A h‖^2) :
    VaryingSteps.allowed (kernel F) v n h b := by
  apply (VaryingSteps.weight_ne_zero_iff _ _ _ _ _).mp
  exact (PhaseTests.tagged_present
    (fun r => VaryingSteps.weight (kernel F) v n r b) h hz hw changeInSignal).1

end Tagged

/-- Exact multiplication by the free phase for each Fourier component. -/
def phaseStep (r : J → ℝ) (dt : ℝ) : Step J where
  toFun v := fun j => v j * Complex.exp (-Complex.I * (r j : ℂ) * (dt : ℂ))
  map_add' v w := by funext j; simp [add_mul]
  map_smul' z v := by funext j; simp [mul_assoc]

theorem compose_phase (r : J → ℝ) (s t : ℝ) (a : Vec J) :
    phaseStep r (t-s) (phaseStep r s a) = phaseStep r t a := by
  funext j
  change a j * Complex.exp _ * Complex.exp _ = a j * Complex.exp _
  rw [mul_assoc, ← Complex.exp_add]
  push_cast
  congr 2
  ring

/-- Any finite slicing of [0,T]. The identity needs only its endpoints.
    B n gives complete amplitude coordinates on the retained Fourier space.
    These coordinates can vary with the time slice. -/
structure Slices (J : Type*) (T : ℝ) where
  N : ℕ
  t : ℕ → ℝ
  start : t 0 = 0
  finish : t N = T
  B : ℕ → (Vec J ≃ₗ[ℂ] Vec J)

variable {T : ℝ}

def steps (g : Slices J T) (r : J → ℝ) (n : ℕ) : Step J :=
  (g.B (n+1)).toLinearMap.comp
    ((phaseStep r (g.t (n+1) - g.t n)).comp (g.B n).symm.toLinearMap)

theorem intermediate (g : Slices J T) (r : J → ℝ) (a : Vec J) (n : ℕ) :
    run (steps g r) (g.B 0 a) n = g.B n (phaseStep r (g.t n) a) := by
  induction n with
  | zero =>
    rw [run, g.start]
    have hz : phaseStep r 0 a = a := by funext j; simp [phaseStep]
    rw [hz]
  | succ n ih =>
    rw [run, ih]
    change g.B (n+1) (phaseStep r (g.t (n+1) - g.t n)
      ((g.B n).symm (g.B n (phaseStep r (g.t n) a)))) = _
    rw [LinearEquiv.symm_apply_apply, compose_phase]

variable [Fintype J] [DecidableEq J]

/-- Decode the endpoint from the actual history sum, with no intermediate readout. -/
def decoded (g : Slices J T) (r : J → ℝ) (a : Vec J) : Vec J :=
  (g.B g.N).symm (paths (steps g r) (g.B 0 a) g.N)

theorem exact_time (g : Slices J T) (r : J → ℝ) (a : Vec J) :
    decoded g r a = phaseStep r T a := by
  rw [decoded, ← all_histories, intermediate, g.finish, LinearEquiv.symm_apply_apply]

/-- Any two choices of complete coordinates and intermediate times agree
    after all paths are summed and the endpoint is decoded. -/
theorem refinement (g h : Slices J T) (r : J → ℝ) (a : Vec J) :
    decoded g r a = decoded h r a := by
  rw [exact_time, exact_time]

def pathEnvelope (Ω c ε : ℝ) (a : Vec J) (k : J → Lab) (X : Lab) (g : Slices J T) : ℂ :=
  ∑ j, decoded g (fun i => residual Ω c ε (k i)) a j * Complex.exp (spatial (k j) X)

theorem same_envelope (Ω c ε : ℝ) (a : Vec J) (k : J → Lab) (X : Lab) (g : Slices J T) :
    pathEnvelope Ω c ε a k X g = envelope Ω c ε a k X T := by
  unfold pathEnvelope envelope
  rw [exact_time]
  apply Finset.sum_congr rfl
  intro j _
  change a j * Complex.exp _ * Complex.exp _ = a j * Complex.exp _
  rw [mul_assoc, ← Complex.exp_add]
  congr 2
  ring

/-- If the sample maps really are invertible on the chosen Fourier space,
    the labels describe locations at each time slice. The sum at an
    endpoint is the exact value of the envelope at that location. -/
theorem spatial_samples (Ω c ε : ℝ) (a : Vec J) (k : J → Lab) (g : Slices J T)
    (X : ℕ → J → Lab)
    (samples : ∀ n (v : Vec J) i,
      g.B n v i = ∑ j, v j * Complex.exp (spatial (k j) (X n i))) (b : J) :
    paths (steps g (fun j => residual Ω c ε (k j))) (g.B 0 a) g.N b =
      envelope Ω c ε a k (X g.N b) T := by
  rw [← same_envelope Ω c ε a k (X g.N b) g]
  unfold pathEnvelope
  rw [← samples g.N _ b, decoded, LinearEquiv.apply_symm_apply]

/-- The slicing may depend arbitrarily on ε. No measure over continuous
    trajectories is needed for this finite-mode limit. -/
theorem paths_limit {Ω : ℝ} (ho : 0 < Ω) (c : ℝ) (a : Vec J) (k : J → Lab)
    (X : Lab) (g : ℝ → Slices J T) :
    Tendsto (fun ε => pathEnvelope Ω c ε a k X (g ε)) (𝓝[≠] (0 : ℝ))
      (𝓝 (packet (c^2/(2*Ω)) a k X T)) := by
  simp_rw [same_envelope]
  exact finite_limit ho c a k X T

end WavePaths
end

noncomputable section
namespace WavePaths
open PlanePDE ExactPlane Filter Topology

variable {K J : Type*} [Fintype J]

/-- The original finite wave, before removing the rest oscillation. -/
def parent (Y : K → ℂ) (Ω c : ℝ) (a : Vec J) (q : J → Lab) (y : K) (x : Lab) (t : ℝ) : ℂ :=
  line (fun j => a j * Y y) (fun j => spatial (q j) x)
    (fun j => -Complex.I * (frequency Ω c (q j) : ℂ)) t

private theorem parent_lap (Y : K → ℂ) (Ω c : ℝ) (a : Vec J) (q : J → Lab)
    (y : K) (x : Lab) (t : ℝ) :
    laplacian (fun u => parent Y Ω c a q y u t) x =
      ∑ j, -(ksq (q j) : ℂ) * (a j * Y y) *
        Complex.exp (spatial (q j) x + -Complex.I * (frequency Ω c (q j) : ℂ) * t) := by
  let b := fun j => a j * Y y * Complex.exp (-Complex.I * (frequency Ω c (q j) : ℂ) * t)
  simpa [packet, line, temporal, parent, b, Complex.exp_add, mul_assoc, mul_comm,
    mul_left_comm] using packet_laplacian 0 b q x 0

/-- Verify the full wave equation for the entire superposition. -/
theorem parent_free {L : Spatial K} {ΔK : Internal K} {Y : K → ℂ}
    {lam c : ℝ} (hs : ProductSplit L ΔK) (hd : RespectsScale ΔK)
    (hl : 0 < lam) (he : ∀ y, ΔK Y y = -(lam : ℂ) * Y y)
    (a : Vec J) (q : J → Lab) : Free L c (parent Y (c * Real.sqrt lam) c a q) := by
  let Ω := c * Real.sqrt lam
  change Free L c (parent Y Ω c a q)
  intro x t y
  let b := fun j => -Complex.I * (frequency Ω c (q j) : ℂ)
  let s := fun j => spatial (q j) x
  let A := fun j => a j * Complex.exp (s j + b j * t)
  have fac : (fun z => parent Y Ω c a q z x t) = fun z => (∑ j, A j) * Y z := by
    funext z
    unfold parent line
    rw [Finset.sum_mul]
    apply Finset.sum_congr rfl
    intro j _
    dsimp [A, b, s]
    ring
  have time : deriv (deriv (parent Y Ω c a q y x)) t =
      ∑ j, b j * (b j * (a j * Y y)) * Complex.exp (s j + b j * t) := by
    change deriv (deriv (line (fun j => a j * Y y) s b)) t = _
    rw [show deriv (line (fun j => a j * Y y) s b) =
      line (fun j => b j * (a j * Y y)) s b from funext (PlanePDE.line_deriv _ _ _),
      PlanePDE.line_deriv]
    rfl
  rw [time, hs, parent_lap, fac, hd]
  simp only [he, Finset.sum_mul, ← Finset.sum_add_distrib, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  have hk : 0 ≤ ksq (q j) := Finset.sum_nonneg fun i _ => sq_nonneg _
  have hf : (frequency Ω c (q j) : ℂ)^2 =
      (c : ℂ)^2 * lam + (c : ℂ)^2 * ksq (q j) := by
    rw [← Complex.ofReal_pow]
    unfold frequency
    rw [Real.sq_sqrt (by positivity)]
    simp [Ω, mul_pow, Real.sq_sqrt hl.le]
  have hb : (b j)^2 = -((c : ℂ)^2 * lam + (c : ℂ)^2 * ksq (q j)) := by
    simp only [b, mul_pow, neg_sq, Complex.I_sq, hf, neg_one_mul]
  rw [← mul_assoc (b j) (b j), ← pow_two, hb]
  dsimp [A, b, s]
  ring

variable [DecidableEq J]

/-- Exact carrier removal before any limit. The internal profile may have zeros. -/
theorem carrier (Y : K → ℂ) (Ω c : ℝ) {ε : ℝ} (hε : ε ≠ 0) (a : Vec J) (k : J → Lab)
    (y : K) (x : Lab) (t : ℝ) (g : Slices J (ε^2*t)) :
    parent Y Ω c a (fun j i => ε * k j i) y x t =
      Y y * Complex.exp (-Complex.I * (Ω : ℂ) * t) *
        pathEnvelope Ω c ε a k (fun i => ε * x i) g := by
  rw [same_envelope, parent, line, envelope, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro j _
  have sp : spatial (fun i => ε * k j i) x = spatial (k j) (fun i => ε * x i) := by
    simp only [spatial, mul_left_comm, mul_comm]
  have hr : (residual Ω c ε (k j) : ℂ) * (ε : ℂ)^2 =
      (frequency Ω c (fun i => ε * k j i) : ℂ) - Ω := by
    have eq : residual Ω c ε (k j) * ε^2 = frequency Ω c (fun i => ε * k j i) - Ω :=
      div_mul_cancel₀ _ (pow_ne_zero _ hε)
    exact_mod_cast eq
  rw [sp]
  push_cast
  have phase : spatial (k j) (fun i => ε * x i) +
      -Complex.I * (frequency Ω c (fun i => ε * k j i) : ℂ) * t =
      -Complex.I * (Ω : ℂ) * t + (spatial (k j) (fun i => ε * x i) -
        Complex.I * (residual Ω c ε (k j) : ℂ) * ((ε : ℂ)^2 * t)) := by
    linear_combination Complex.I * (t : ℂ) * hr
  rw [phase, Complex.exp_add]
  ring

/-- A single statement joins dispersion, the parent PDE, the finite sum over
    histories, the scaled limit and the spatial Schrödinger equation. -/
def Chain (L : Spatial K) (Y : K → ℂ) (lam c ℏ : ℝ) (a : Vec J) (k : J → Lab) : Prop :=
  let Ω := c * Real.sqrt lam
  let m := ℏ * Ω / c^2
  let ψ := packet (c^2/(2*Ω)) a k
  Conclusion L Y lam c ℏ a k ∧
  (∀ ε : ℝ, Free L c (parent Y Ω c a (fun j i => ε * k j i))) ∧
  (∀ ε : ℝ, ε ≠ 0 → ∀ y x t (g : Slices J (ε^2*t)),
    parent Y Ω c a (fun j i => ε * k j i) y x t =
      Y y * Complex.exp (-Complex.I * (Ω : ℂ) * t) *
        pathEnvelope Ω c ε a k (fun i => ε * x i) g) ∧
  (∀ X T (g : ℝ → Slices J T),
    Tendsto (fun ε => pathEnvelope Ω c ε a k X (g ε)) (𝓝[≠] (0 : ℝ)) (𝓝 (ψ X T)) ∧
    Complex.I * (ℏ : ℂ) * deriv (ψ X) T =
      -((ℏ^2/(2*m) : ℝ) : ℂ) * laplacian (fun Z => ψ Z T) X)

theorem full_chain {L : Spatial K} {ΔK : Internal K} {Y : K → ℂ} {lam c ℏ : ℝ}
    (hs : ProductSplit L ΔK) (hd : RespectsScale ΔK)
    (hc : 0 < c) (hl : 0 < lam) (hℏ : 0 < ℏ)
    (hY : ∃ y, Y y ≠ 0) (he : ∀ y, ΔK Y y = -(lam : ℂ) * Y y)
    (a : Vec J) (k : J → Lab) : Chain L Y lam c ℏ a k := by
  have h := appendix hs hd hc hl hℏ hY he a k
  have ho : 0 < c * Real.sqrt lam := by positivity
  exact ⟨h, fun _ => parent_free hs hd hl he a _,
    fun _ hε y x t g => carrier Y _ c hε a k y x t g,
    fun X T g => ⟨paths_limit ho c a k X g, (h.2.2 X T).2⟩⟩

open ProductMetric

/-- Concrete chart form. The product split is now a theorem. -/
theorem chart_chain {d : ℕ} (ρ : Coord d → ℝ) (G : Coord d → Fin d → Fin d → ℝ)
    (hρ : ∀ y, 0 < ρ y) {Y : Coord d → ℂ} {lam c ℏ : ℝ}
    (hc : 0 < c) (hl : 0 < lam) (hℏ : 0 < ℏ)
    (hY : ∃ y, Y y ≠ 0) (he : ∀ y, internal ρ G Y y = -(lam : ℂ) * Y y)
    (a : Vec J) (k : J → Lab) : Chain (total ρ G) Y lam c ℏ a k := by
  exact full_chain (ΔK := internal ρ G)
    (fun F y x => ProductMetric.split ρ G F y x (hρ y))
    (internal_scale ρ G) hc hl hℏ hY he a k

end WavePaths
end

end StandingAppendix
