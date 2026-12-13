import CollapseFromObservation.TripsColour
import Patterns.Round2.SpaceColour

set_option linter.style.header false
set_option linter.style.longLine false

/-!
# The colour floor `ν s/2 ≤ E` and the closings that give it

The colour Form of `TripsColour` (I-col (2) and (7); CC-P01, CC-P02, **UNTRACED** as the
identification with physical colour): a marked loop whose waves change sign on one circuit, with
harmonics `m = b + 1/2` (`band`), coefficients `c b`, line actions `|c b|²` (`lineActions`), and the
readings `J_C = colourJ`, `I_C = colourI`, `E_C = colourE` (with `ω_m = ν|m|`). The frozen colour core
(`Patterns/Round2/SpaceColour.lean`, `Round2.SpaceColour`) carries the same readings on every loop
with half-shift `ε`: `harm ε b = b + ε`, `readJ`, `readE` (that is `E/ν`) and `Wave` (nonnegative
actions on lines with nonzero harmonic). On the twisted loop the two agree (`band_eq_harm`,
`colourJ_eq_readJ`, `colourE_eq_readE`, `colourI_eq_sum`, `colour_wave`).

**Where the cone is.** No file of `CollapseFromObservation` states the cone `ν|J_C| ≤ E_C`. The
source's cone is the field `bound` of `Round2.SpaceColour.ColourTargets`, `|readJ ε S n| ≤ readE ε S n`
for every finite wave, given for every half-shift with `2ε ∈ ℤ` by `select_form_colour`
(`Patterns/Round2/SpaceColour.lean`). `colour_cone_form` carries it to the readings of `TripsColour`.
(`Patterns.Finite.Algebra.colour_cone` is the same cone in its other form: the directional energies
`(E ± νJ)/2` are nonnegative exactly when `ν|J| ≤ E`.)

**What is derived (mathematics on the Form).**
* `signed_circuit_floor`: the cone and the signed closing `J ∈ s(ℤ + 1/2)` give `s/2 ≤ |J|` and
  `ν s/2 ≤ E`.
* `common_phase_floor`: on every loop with half-shift `k/2`, every line of a finite wave has
  `|m| ≥ 1/2` (twisted, `k` odd) or `|m| ≥ 1` (untwisted, `k` even), hence `ν·d·I ≤ E` with that
  least `d`; with an occupied line and `I ∈ sℤ`, `ν·d·s ≤ E`.
* `free_return_floor`: `E > 0` and `2E/ν ∈ sℤ` give `ν s/2 ≤ E`.
* `neutral_member`: for every `e > 0` there is a wave on the lines `m = ±1/2` with `J = 0` and
  `E = e`; the circuit without its sign and the double circuit then close at every unit, so neither
  gives a floor.
* `route_factors_with_and_without_return`: the route definitions alone do not decide whether a turn's
  return multiplies each trip (TRIP-SIGN): both route families exist for every action.
* `colour_floor`: on a wave with `E > 0`, each of the three closings gives `ν s/2 ≤ E`.

**Which closing a colour wave must pass is not derived here.** Each closing is DERIVED from TRIP-PHASE
(AXIOM, the standing-wave axiom, msg_1047) on its own cycle by `colour_closings`; which cycle is the
colour wave's required trip is UNTRACED: READ-TURN and TRIP-SIGN for the signed circuit, K-X.7 (the
colour reading of the common-phase comparison, C-LIFT's comparison carried to colour) for the common
phase, and the selection of the free temporal return for the free return.
-/

open Finset Real

namespace CollapseFromObservation.Trips

open CollapseFromObservation
open Round2.SpaceColour (harm readJ readE Wave ColourTargets select_form_colour)

/-! ### The two forms of the colour readings agree on the twisted loop -/

/-- The line actions `q_m = |b_m|²` of a coefficient family. DEFINITION. -/
noncomputable def lineActions (c : ℤ → ℂ) : ℤ → ℝ := fun b => Complex.normSq (c b)

/-- The harmonic of `TripsColour` is the source's harmonic at the half-shift `1/2`. -/
theorem band_eq_harm (b : ℤ) : band b = harm (1 / 2) b := rfl

theorem colourJ_eq_readJ (S : Finset ℤ) (c : ℤ → ℂ) :
    colourJ S c = readJ (1 / 2) S (lineActions c) := rfl

theorem colourI_eq_sum (S : Finset ℤ) (c : ℤ → ℂ) :
    colourI S c = ∑ b ∈ S, lineActions c b := rfl

theorem colourE_eq_readE (ν : ℝ) (S : Finset ℤ) (c : ℤ → ℂ) :
    colourE ν S c = ν * readE (1 / 2) S (lineActions c) := by
  unfold colourE readE
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun b _ => ?_
  rw [band_eq_harm]
  unfold lineActions
  ring

/-- `|n + 1/2| ≥ 1/2` for every integer `n`. -/
theorem half_le_abs_int_add_half (n : ℤ) : (1 : ℝ) / 2 ≤ |(n : ℝ) + 1 / 2| := by
  rcases le_or_gt 0 n with h | h
  · have h' : (0 : ℝ) ≤ n := by exact_mod_cast h
    rw [abs_of_pos (by linarith)]
    linarith
  · have h' : (n : ℝ) ≤ -1 := by exact_mod_cast (by omega : n ≤ -1)
    rw [abs_of_neg (by linarith)]
    linarith

/-- No harmonic of the twisted loop is zero. -/
theorem band_ne_zero (b : ℤ) : band b ≠ 0 := by
  have h := half_le_abs_int_add_half b
  intro h0
  unfold band at h0
  rw [h0, abs_zero] at h
  linarith

/-- Every coefficient family on `TripsColour`'s Form is a finite wave of the source at `ε = 1/2`. -/
theorem colour_wave (S : Finset ℤ) (c : ℤ → ℂ) : Wave (1 / 2) S (lineActions c) :=
  fun b _ => ⟨Complex.normSq_nonneg _, band_ne_zero b⟩

/-- **The cone `ν|J_C| ≤ E_C` on `TripsColour`'s Form**, for every `ν ≥ 0`, every finite set of
lines and every coefficient family. DERIVED: the source's bound `|readJ| ≤ readE`
(`ColourTargets.bound`, by `select_form_colour` at `ε = 1/2`), times `ν`. -/
theorem colour_cone_form {ν : ℝ} (hν : 0 ≤ ν) (S : Finset ℤ) (c : ℤ → ℂ) :
    ν * |colourJ S c| ≤ colourE ν S c := by
  rw [colourJ_eq_readJ, colourE_eq_readE]
  exact mul_le_mul_of_nonneg_left
    ((select_form_colour.1 (1 / 2) ⟨1, by norm_num⟩).bound S _ (colour_wave S c)) hν

/-! ### 1. The signed circuit -/

/-- **The signed circuit floor.** From the cone `ν|J| ≤ E` and the signed closing `J ∈ s(ℤ + 1/2)`:
`s/2 ≤ |J|` and `ν s/2 ≤ E`. Mathematics; general in `ν ≥ 0`, `s`, `J`, `E` (no sign of `s` is
needed: for `s ≤ 0` both bounds hold already).

Hypotheses:
* `hν : 0 ≤ ν`, DEFINITION: the rate of the Form, `ω_m = ν|m|`, is nonnegative.
* `hcone : ν * |J| ≤ E`, DERIVED: the cone on the Form (`colour_cone_form`, from the source's
  `ColourTargets.bound`).
* `hclose`, the signed circuit closing, UNTRACED (READ-TURN and TRIP-SIGN): given that the circuit
  through `2π` is the turn and that its return `−1` multiplies each trip, `colour_closings` (first
  line) DERIVES it from TRIP-PHASE (AXIOM). -/
theorem signed_circuit_floor {ν s E J : ℝ} (hν : 0 ≤ ν) (hcone : ν * |J| ≤ E)
    (hclose : ∃ n : ℤ, J = ((n : ℝ) + 1 / 2) * s) :
    s / 2 ≤ |J| ∧ ν * s / 2 ≤ E := by
  obtain ⟨n, hn⟩ := hclose
  have h1 : |s| / 2 ≤ |J| := by
    rw [hn, abs_mul]
    have h := half_le_abs_int_add_half n
    nlinarith [abs_nonneg s]
  have h2 : s / 2 ≤ |J| := le_trans (by linarith [le_abs_self s]) h1
  refine ⟨h2, ?_⟩
  calc ν * s / 2 = ν * (s / 2) := by ring
    _ ≤ ν * |J| := mul_le_mul_of_nonneg_left h2 hν
    _ ≤ E := hcone

/-! ### 2. The common phase -/

/-- The least `|m|` on the loop with half-shift `k/2`: `1` on the untwisted loop (`k` even, the zero
harmonic excluded by `Wave`), `1/2` on the twisted loop (`k` odd). DEFINITION. -/
noncomputable def leastHarmonic (k : ℤ) : ℝ := if k % 2 = 0 then 1 else 1 / 2

theorem leastHarmonic_pos (k : ℤ) : 0 < leastHarmonic k := by
  unfold leastHarmonic
  split_ifs <;> norm_num

theorem leastHarmonic_one : leastHarmonic 1 = 1 / 2 := by
  unfold leastHarmonic
  norm_num

/-- Every nonzero harmonic of the loop with half-shift `k/2` has `|m| ≥ leastHarmonic k`. -/
theorem leastHarmonic_le (k b : ℤ) (hb : harm ((k : ℝ) / 2) b ≠ 0) :
    leastHarmonic k ≤ |harm ((k : ℝ) / 2) b| := by
  unfold leastHarmonic
  split_ifs with hk
  · obtain ⟨m, hm⟩ : ∃ m : ℤ, k = 2 * m := ⟨k / 2, by omega⟩
    have e : harm ((k : ℝ) / 2) b = ((b + m : ℤ) : ℝ) := by
      unfold harm; rw [hm]; push_cast; ring
    rw [e] at hb ⊢
    have hne : b + m ≠ 0 := fun h => hb (by rw [h]; simp)
    rw [← Int.cast_abs]
    exact_mod_cast Int.one_le_abs hne
  · obtain ⟨m, hm⟩ : ∃ m : ℤ, k = 2 * m + 1 := ⟨k / 2, by omega⟩
    have e : harm ((k : ℝ) / 2) b = ((b + m : ℤ) : ℝ) + 1 / 2 := by
      unfold harm; rw [hm]; push_cast; ring
    rw [e]
    exact half_le_abs_int_add_half _

/-- **The common-phase floor**, on every loop with half-shift `k/2` (twisted for `k` odd, untwisted
for `k` even), with the source's `harm`, `readE` (`E/ν`) and `Wave`, and `I = ∑ q`:
* every line has `|m| ≥ d`, with `d = leastHarmonic k` (`1/2` twisted, `1` untwisted);
* hence `ν·d·I ≤ E`, before any closing;
* if some line is occupied and the common-phase closing `I ∈ sℤ` holds, `ν·d·s ≤ E`.
On the twisted loop (`k` odd) this is `ν·(1/2)·I ≤ E` and `ν s/2 ≤ E`; on the untwisted loop it is
`ν I ≤ E` and `ν s ≤ E`. Mathematics; general in every finite set of lines and every unit `s` (no sign
of `s` is needed: for `s ≤ 0` the bound holds already).

Hypotheses:
* `k`, DEFINITION: the half-shift `k/2` of the loop (every loop with a real return, `2ε ∈ ℤ`).
* `hν : 0 ≤ ν`, DEFINITION: the rate of the Form is nonnegative.
* `hw : Wave (k/2) S q`, DEFINITION: nonnegative line actions on finitely many lines, none with zero
  harmonic.
* In the third part, the occupation `∃ j ∈ S, 0 < q j`, DEFINITION (an occupied line); and the
  closing `∃ l, ∑ q = l s`, UNTRACED (K-X.7: the colour reading of the common-phase comparison,
  C-LIFT's comparison carried to colour): given that comparison as the required trip,
  `colour_closings` (third line) DERIVES it from TRIP-PHASE (AXIOM). -/
theorem common_phase_floor {ν : ℝ} (k : ℤ) (S : Finset ℤ) (q : ℤ → ℝ) (hν : 0 ≤ ν)
    (hw : Wave ((k : ℝ) / 2) S q) :
    (∀ j ∈ S, leastHarmonic k ≤ |harm ((k : ℝ) / 2) j|) ∧
    ν * leastHarmonic k * (∑ j ∈ S, q j) ≤ ν * readE ((k : ℝ) / 2) S q ∧
    (∀ s : ℝ, (∃ j ∈ S, 0 < q j) → (∃ l : ℤ, (∑ j ∈ S, q j) = (l : ℝ) * s) →
      ν * leastHarmonic k * s ≤ ν * readE ((k : ℝ) / 2) S q) := by
  have h1 : ∀ j ∈ S, leastHarmonic k ≤ |harm ((k : ℝ) / 2) j| :=
    fun j hj => leastHarmonic_le k j (hw j hj).2
  have hI : leastHarmonic k * (∑ j ∈ S, q j) ≤ readE ((k : ℝ) / 2) S q := by
    unfold readE
    rw [Finset.mul_sum]
    exact Finset.sum_le_sum fun j hj => mul_le_mul_of_nonneg_right (h1 j hj) (hw j hj).1
  have h2 : ν * leastHarmonic k * (∑ j ∈ S, q j) ≤ ν * readE ((k : ℝ) / 2) S q := by
    rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left hI hν
  refine ⟨h1, h2, ?_⟩
  intro s hocc hclose
  obtain ⟨l, hl⟩ := hclose
  have hd := leastHarmonic_pos k
  have hE0 : 0 ≤ readE ((k : ℝ) / 2) S q :=
    Finset.sum_nonneg fun j hj => mul_nonneg (abs_nonneg _) (hw j hj).1
  rcases le_or_gt s 0 with hs | hs
  · have h3 : ν * leastHarmonic k * s ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (mul_nonneg hν hd.le) hs
    linarith [mul_nonneg hν hE0]
  · have hIpos : 0 < ∑ j ∈ S, q j := Finset.sum_pos' (fun j hj => (hw j hj).1) hocc
    rw [hl] at hIpos
    have hl0 : (0 : ℝ) < l := by
      by_contra h
      push Not at h
      nlinarith
    have hl1 : (1 : ℝ) ≤ l := by
      have h0 : (0 : ℤ) < l := by exact_mod_cast hl0
      exact_mod_cast (by omega : (1 : ℤ) ≤ l)
    have hsI : s ≤ ∑ j ∈ S, q j := by
      rw [hl]
      nlinarith
    calc ν * leastHarmonic k * s ≤ ν * leastHarmonic k * (∑ j ∈ S, q j) :=
          mul_le_mul_of_nonneg_left hsI (mul_nonneg hν hd.le)
      _ ≤ ν * readE ((k : ℝ) / 2) S q := h2

/-! ### 3. The free return -/

/-- **The free-return floor.** `E > 0` and the free-return closing `2E/ν ∈ sℤ` give `ν s/2 ≤ E`.
Mathematics; general in every real `ν` and `s` (no sign of either is needed), and independent of the
number of lines.

Hypotheses:
* `hE : 0 < E`, DEFINITION: the positive branch (an occupied wave, on the Form with `ν > 0`).
* `hclose`, the free-return closing, UNTRACED (the selection of the full free temporal return through
  `4π/ν` as the required trip): given that selection, `colour_closings` (fourth line) DERIVES it from
  TRIP-PHASE (AXIOM). -/
theorem free_return_floor {ν s E : ℝ} (hE : 0 < E)
    (hclose : ∃ k : ℤ, 2 * E / ν = (k : ℝ) * s) :
    ν * s / 2 ≤ E := by
  obtain ⟨k, hk⟩ := hclose
  rcases eq_or_ne ν 0 with h0 | h0
  · rw [h0]
    linarith
  · rw [div_eq_iff h0] at hk
    rcases le_or_gt (ν * s) 0 with h | h
    · linarith
    · have hk0 : (0 : ℝ) < k := by
        by_contra hc
        push Not at hc
        nlinarith
      have hk1 : (1 : ℝ) ≤ k := by
        have h0' : (0 : ℤ) < k := by exact_mod_cast hk0
        exact_mod_cast (by omega : (1 : ℤ) ≤ k)
      nlinarith

/-! ### 4. The neutral member: no floor from the circuit without its sign or the double circuit -/

/-- **A neutral wave at every positive energy.** For every `ν > 0` and `e > 0` there are line
actions on the two lines `m = 1/2` and `m = −1/2` (`neutralBands = {0, −1}`), each `e/ν`, with
`J_C = 0` and `E_C = e`. So `J_C ∈ sℤ` and `2J_C ∈ sℤ` for every unit `s`, and on TRIP-PHASE the
trips round the circuit through `2π` without its sign (T1) and round the double circuit through `4π`
(T3) leave a wave at every unit `s`: neither closing gives a floor. Mathematics on the Form, with the
route definitions of `TripsWholeTurn`.

Hypotheses:
* `hν : 0 < ν`, DEFINITION: the rate of the Form is positive.
* `he : 0 < e`, DEFINITION: the prescribed energy is positive.
* In the last two parts, `TripPhase s A R`, AXIOM (TRIP-PHASE, the standing-wave axiom, msg_1047),
  for the route family `R` of that cycle; `TripRoutes` and `WaveExists` carry ANCHOR-EXT (OBSERVED,
  provisional), ROUTE-TURN and EXIST-READING (AXIOM). -/
theorem neutral_member {ν e : ℝ} (hν : 0 < ν) (he : 0 < e) :
    ∃ c : ℤ → ℂ,
      Complex.normSq (c 0) = e / ν ∧ Complex.normSq (c (-1)) = e / ν ∧
      colourJ neutralBands c = 0 ∧ colourE ν neutralBands c = e ∧
      (∀ s : ℝ, ∃ n : ℤ, colourJ neutralBands c = (n : ℝ) * s) ∧
      (∀ s : ℝ, ∃ n : ℤ, 2 * colourJ neutralBands c = (n : ℝ) * s) ∧
      (∀ (s : ℝ) (R : TripRoutes),
        TripPhase s (∫ t in (0 : ℝ)..(2 * π),
          orbitOneForm (translationRates neutralBands) (onBands neutralBands c) t) R →
        R.WaveExists) ∧
      (∀ (s : ℝ) (R : TripRoutes),
        TripPhase s (∫ t in (0 : ℝ)..(4 * π),
          orbitOneForm (translationRates neutralBands) (onBands neutralBands c) t) R →
        R.WaveExists) := by
  set c : ℤ → ℂ := fun _ => ((Real.sqrt (e / ν) : ℝ) : ℂ) with hc
  have hq : ∀ b, Complex.normSq (c b) = e / ν := fun b => normSq_sqrt_ofReal (div_nonneg he.le hν.le)
  have hpair : (0 : ℤ) ∉ ({-1} : Finset ℤ) := by simp
  have hJ : colourJ neutralBands c = 0 := by
    rw [colourJ, neutralBands, Finset.sum_insert hpair, Finset.sum_singleton]
    simp only [hq]
    rw [band_zero, band_neg_one]
    ring
  have hE : colourE ν neutralBands c = e := by
    rw [colourE, neutralBands, Finset.sum_insert hpair, Finset.sum_singleton]
    simp only [hq]
    rw [band_zero, band_neg_one, abs_neg, abs_of_pos (by norm_num : (0 : ℝ) < 1 / 2)]
    field_simp
    ring
  have hzero : ∀ (s : ℝ) (R : TripRoutes), TripPhase s 0 R → R.WaveExists := by
    intro s R hR
    unfold TripPhase at hR
    rw [zero_div, Complex.ofReal_zero, zero_mul, Complex.exp_zero] at hR
    exact (R.waveExists_iff (by simp) hR).mpr rfl
  obtain ⟨a₁, a₂, -, -⟩ := colour_cycle_actions hν.ne' neutralBands c
  refine ⟨c, hq 0, hq (-1), hJ, hE, fun s => ⟨0, by rw [hJ]; simp⟩,
    fun s => ⟨0, by rw [hJ]; simp⟩, ?_, ?_⟩
  · intro s R hR
    rw [a₁, hJ, mul_zero] at hR
    exact hzero s R hR
  · intro s R hR
    rw [a₂, hJ, mul_zero, mul_zero] at hR
    exact hzero s R hR

/-! ### 5. The route definitions do not decide TRIP-SIGN -/

/-- **Route families with and without the return factor.** For every unit `s`, action `A`, open first
contribution `z ≠ 0` and return factor `σ ≠ 0`, there are route families `R` and `T`, both starting
at `z`, with `R` on TRIP-PHASE (each trip multiplies by `e^{iA/s}`) and `T` on TRIP-PHASE with the
return (each trip multiplies by `σ e^{iA/s}`); `R` satisfies the return form exactly when `σ = 1`, and
`T`'s `n`-th contribution is `σⁿ` times `R`'s. So `TripRoutes` alone does not decide whether a turn's
return `σ ≠ 1` multiplies each trip (TRIP-SIGN). At `σ = −1` the two agree on every even trip.
Mathematics on the route definitions.

Hypotheses:
* `hz : z ≠ 0`, DEFINITION: an open first route.
* `hσ : σ ≠ 0`, DEFINITION: a nonzero return factor (every lossless return, `‖σ‖ = 1`, is one). -/
theorem route_factors_with_and_without_return (s A : ℝ) {z σ : ℂ} (hz : z ≠ 0) (hσ : σ ≠ 0) :
    ∃ R T : TripRoutes,
      R.amp 0 = z ∧ T.amp 0 = z ∧
      TripPhase s A R ∧ TripPhaseReturn s A σ T ∧
      (TripPhaseReturn s A σ R ↔ σ = 1) ∧
      (∀ n : ℕ, T.amp n = σ ^ n * R.amp n) := by
  set v : ℂ := Complex.exp (((A / s : ℝ) : ℂ) * Complex.I) with hv
  have hv0 : v ≠ 0 := Complex.exp_ne_zero _
  let R : TripRoutes := ⟨fun n => z * v ^ n, fun n => mul_ne_zero hz (pow_ne_zero _ hv0)⟩
  let T : TripRoutes :=
    ⟨fun n => z * (σ * v) ^ n, fun n => mul_ne_zero hz (pow_ne_zero _ (mul_ne_zero hσ hv0))⟩
  refine ⟨R, T, by simp [R], by simp [T], ?_, ?_, ?_, ?_⟩
  · intro n
    change z * v ^ (n + 1) = v * (z * v ^ n)
    ring
  · intro n
    change z * (σ * v) ^ (n + 1) = σ * v * (z * (σ * v) ^ n)
    ring
  · constructor
    · intro h
      have h0 : z * v ^ (0 + 1) = σ * v * (z * v ^ 0) := h 0
      have h1 : (σ - 1) * (z * v) = 0 := by linear_combination -h0
      rcases mul_eq_zero.mp h1 with h2 | h2
      · exact sub_eq_zero.mp h2
      · exact absurd h2 (mul_ne_zero hz hv0)
    · rintro rfl n
      change z * v ^ (n + 1) = 1 * v * (z * v ^ n)
      ring
  · intro n
    change z * (σ * v) ^ n = σ ^ n * (z * v ^ n)
    ring

/-! ### 6. The chain: each of the three closings gives the floor -/

/-- **The signed circuit closing** on the colour Form, `J_C ∈ s(ℤ + 1/2)`. Status as a requirement on
a colour wave: **UNTRACED** (READ-TURN: the circuit through `2π` is the colour wave's turn; TRIP-SIGN:
the circuit's return `−1` multiplies each trip). Given both, `colour_closings` (first line) DERIVES it
from TRIP-PHASE (AXIOM). -/
def SignedCircuitClosing (s : ℝ) (S : Finset ℤ) (c : ℤ → ℂ) : Prop :=
  ∃ n : ℤ, colourJ S c = ((n : ℝ) + 1 / 2) * s

/-- **The common-phase closing** on the colour Form, `I_C ∈ sℤ`: the colour reading of the
common-phase comparison (K-X.7 / C-LIFT). Status as a requirement on a colour wave: **UNTRACED**
(K-X.7, that this comparison, whose period `2πI_C` is DERIVED, `colour_cycle_actions`, applies to a
complete colour wave; C-LIFT is the AXIOM of that comparison in the spin bridge's words). Given it,
`colour_closings` (third line) DERIVES the closing from TRIP-PHASE (AXIOM). -/
def CommonPhaseClosing (s : ℝ) (S : Finset ℤ) (c : ℤ → ℂ) : Prop :=
  ∃ n : ℤ, colourI S c = (n : ℝ) * s

/-- **The free-return closing** on the colour Form, `2E_C/ν ∈ sℤ`. Status as a requirement on a colour
wave: **UNTRACED** (the full free temporal return through `4π/ν` is the required trip). Given it,
`colour_closings` (fourth line) DERIVES the closing from TRIP-PHASE (AXIOM). -/
def FreeReturnClosing (ν s : ℝ) (S : Finset ℤ) (c : ℤ → ℂ) : Prop :=
  ∃ n : ℤ, 2 * colourE ν S c / ν = (n : ℝ) * s

/-- **The colour floor.** For every colour wave on the Form with `E_C > 0`, if it satisfies at least
one of the three closings (signed circuit, common phase, free return), then `ν s/2 ≤ E_C`.
Mathematics on the Form; general in every finite set of lines, every coefficient family, every `ν`
and every unit `s` (`E_C > 0` already forces `ν > 0` and an occupied line; no sign of `s` is needed).

Hypotheses:
* `S`, `c`, DEFINITION: a finite set of lines and coefficients on the colour Form of `TripsColour`
  (its identification with physical colour, CC-P01 and CC-P02, is UNTRACED).
* `hE : 0 < colourE ν S c`, DEFINITION: the positive branch.
* `hclose`, the disjunction of the three closings, each UNTRACED as a requirement, with its own
  label: `SignedCircuitClosing` (signed circuit, UNTRACED: READ-TURN and TRIP-SIGN),
  `CommonPhaseClosing` (the colour reading of the common-phase comparison, K-X.7 / C-LIFT,
  UNTRACED), `FreeReturnClosing` (free return, UNTRACED). Each is DERIVED from TRIP-PHASE (AXIOM) on
  its own cycle once that cycle is selected (`colour_closings`). -/
theorem colour_floor {ν s : ℝ} (S : Finset ℤ) (c : ℤ → ℂ) (hE : 0 < colourE ν S c)
    (hclose : SignedCircuitClosing s S c ∨ CommonPhaseClosing s S c ∨ FreeReturnClosing ν s S c) :
    ν * s / 2 ≤ colourE ν S c := by
  have hw := colour_wave S c
  have hR0 : 0 ≤ readE (1 / 2) S (lineActions c) :=
    Finset.sum_nonneg fun j hj => mul_nonneg (abs_nonneg _) (hw j hj).1
  have hE' := hE
  rw [colourE_eq_readE] at hE'
  have hν : 0 < ν := by
    by_contra h
    push Not at h
    nlinarith
  have hocc : ∃ j ∈ S, 0 < lineActions c j := by
    by_contra h
    push Not at h
    have h0 : readE (1 / 2) S (lineActions c) = 0 :=
      Finset.sum_eq_zero fun j hj => by
        rw [le_antisymm (h j hj) (hw j hj).1, mul_zero]
    rw [h0, mul_zero] at hE'
    exact lt_irrefl 0 hE'
  rcases hclose with h | h | h
  · exact (signed_circuit_floor hν.le (colour_cone_form hν.le S c) h).2
  · have e : ((1 : ℤ) : ℝ) / 2 = 1 / 2 := by norm_num
    have hw1 : Wave (((1 : ℤ) : ℝ) / 2) S (lineActions c) := by rw [e]; exact hw
    have key := (common_phase_floor 1 S (lineActions c) hν.le hw1).2.2 s hocc
      (by rw [← colourI_eq_sum]; exact h)
    rw [leastHarmonic_one, e, ← colourE_eq_readE] at key
    linarith
  · exact free_return_floor hE h

end CollapseFromObservation.Trips

#print axioms CollapseFromObservation.Trips.signed_circuit_floor
#print axioms CollapseFromObservation.Trips.common_phase_floor
#print axioms CollapseFromObservation.Trips.free_return_floor
#print axioms CollapseFromObservation.Trips.neutral_member
#print axioms CollapseFromObservation.Trips.route_factors_with_and_without_return
#print axioms CollapseFromObservation.Trips.colour_floor
