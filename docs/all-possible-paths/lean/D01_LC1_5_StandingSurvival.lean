import D01_LC1_3_Interference
import D01_LC1_4_CycleFilter

/-! D01.LC-1.5 [SW-SURVIVAL] -/

/-! D01.LC-1.4 and D01.LC-1.5. The two amplitudes multiply counterpropagating modes
    at one frequency. A common temporal phase has been removed.

    The first model is free transport on a ring. The second imposes a
    direction-exchanging return, an additional boundary or readout rule.
    "Observable" here means a nonzero limiting coherent readout in that model.
    This is a conditional selection theorem, not a universal measurement law. -/
noncomputable section
namespace D01.LC1_5
open D01.LC1_2 D01.LC1_4 Filter Topology

abbrev Pair := ℂ × ℂ

def balanced (v : Pair) : Prop := ‖v.1‖ = ‖v.2‖

/-- A single travelling component is phase locked on any matching ring. -/
theorem travelling_survives {L w : ℝ} (hL : 0 < L) (hw : 0 < w)
    (closed : Closes L w) :
    ¬ balanced (1, 0) ∧ Function.Periodic (phase w) L ∧
    ∀ N : ℕ, 0 < N → mean (phase w L) N = 1 := by
  have e := (seam_iff hL hw).mpr ((closes_iff hL hw).mp closed)
  refine ⟨by simp [balanced], (periodic_iff L w).mpr e, ?_⟩
  rw [e]
  exact mean_one

/-- Counterexample to deducing standing-wave selection from closure alone. -/
theorem compact_counterexample :
    CompactSpace (AddCircle (1 : ℝ)) ∧ Closes 1 1 ∧
    ¬ balanced (1, 0) ∧ ∀ N : ℕ, 0 < N → mean (phase 1 1) N = 1 := by
  have h : (0 : ℝ) < 1 := zero_lt_one
  have cl : Closes 1 1 := (closes_iff h h).mpr ⟨1, by decide, by simp⟩
  have ex := travelling_survives h h cl
  exact ⟨compact_loop h, cl, ex.1, ex.2.2⟩

/-- Amplitudes with a nonintegral relative lap phase wash out in the mean. -/
theorem rejected_lap {L w : ℝ} (hL : 0 < L) (hw : 0 < w)
    (h : ¬ Fits L w) : Tendsto (mean (phase w L)) atTop (𝓝 0) :=
  drift_limit (phase_unit _ _) (mt (seam_iff hL hw).mp h)

def symmetric (v : Pair) : ℂ := (v.1 + v.2) / 2
def antisymmetric (v : Pair) : ℂ := (v.1 - v.2) / 2

/-- A separate mixing law. One cycle exchanges the two directions. -/
def step (z : ℂ) (v : Pair) : Pair := (z * v.2, z * v.1)

def cycle (z : ℂ) (v : Pair) : ℕ → Pair
  | 0 => v
  | n+1 => step z (cycle z v n)

theorem cycle_formula (z : ℂ) (v : Pair) (n : ℕ) :
    cycle z v n =
      (symmetric v * z^n + antisymmetric v * (-z)^n,
       symmetric v * z^n - antisymmetric v * (-z)^n) := by
  induction n with
  | zero =>
    rw [cycle]
    ext <;> simp [symmetric, antisymmetric] <;> ring
  | succ n ih =>
    rw [cycle, ih, step]
    simp only [pow_succ, Prod.mk.injEq]
    constructor <;> ring

def average (z : ℂ) (v : Pair) (N : ℕ) : Pair :=
  ((∑ n ∈ Finset.range N, (cycle z v n).1) / (N : ℂ),
   (∑ n ∈ Finset.range N, (cycle z v n).2) / (N : ℂ))

theorem average_formula (z : ℂ) (v : Pair) (N : ℕ) :
    average z v N =
      (symmetric v * mean z N + antisymmetric v * mean (-z) N,
       symmetric v * mean z N - antisymmetric v * mean (-z) N) := by
  simp only [average, cycle_formula, mean, Finset.sum_add_distrib,
    Finset.sum_sub_distrib, ← Finset.mul_sum, add_div, sub_div, mul_div_assoc]

/-- A scalar cycle locks the even component at z = 1 or the odd one at z = -1. -/
def output (z : ℂ) (v : Pair) : Pair :=
  if z = 1 then (symmetric v, symmetric v)
  else if z = -1 then (antisymmetric v, -antisymmetric v) else 0

theorem average_limit {z : ℂ} (hz : ‖z‖ = 1) (v : Pair) :
    Tendsto (average z v) atTop (𝓝 (output z v)) := by
  have h₁ := (mean_limit hz).const_mul (symmetric v)
  have h₂ := (mean_limit (z := -z) (by rwa [norm_neg])).const_mul (antisymmetric v)
  have hh := (h₁.add h₂).prodMk_nhds (h₁.sub h₂)
  have eq : average z v = fun N =>
      (symmetric v * mean z N + antisymmetric v * mean (-z) N,
       symmetric v * mean z N - antisymmetric v * mean (-z) N) :=
    funext (average_formula z v)
  rw [eq]
  by_cases h : z = 1
  · subst z
    norm_num [output] at hh ⊢
    exact hh
  · by_cases h' : z = -1
    · subst z
      norm_num [output] at hh ⊢
      exact hh
    · have hn : -z ≠ 1 := fun h₀ => h' (neg_eq_iff_eq_neg.mp h₀)
      simp only [output, ite_eq_right h, ite_eq_right h']
      change Tendsto _ _ (𝓝 ((0 : ℂ), (0 : ℂ)))
      simpa [h, hn] using hh

def Observable (z : ℂ) (input state : Pair) : Prop :=
  state ≠ 0 ∧ Tendsto (average z input) atTop (𝓝 state)

theorem selection {z : ℂ} {v u : Pair} (hz : ‖z‖ = 1) (obs : Observable z v u) :
    (z = 1 ∧ u = (symmetric v, symmetric v)) ∨
    (z = -1 ∧ u = (antisymmetric v, -antisymmetric v)) := by
  have e := tendsto_nhds_unique obs.2 (average_limit hz v)
  by_cases h : z = 1
  · exact Or.inl ⟨h, by simpa [output, h] using e⟩
  · by_cases h' : z = -1
    · exact Or.inr ⟨h', by simpa only [output, ite_eq_right h, ite_eq_left h'] using e⟩
    · exact (obs.1 (by simpa [output, h, h'] using e)).elim

/-- SW-SURVIVAL for an observable output of the exchange law. -/
theorem sw_survival {z : ℂ} {v u : Pair} (hz : ‖z‖ = 1) (obs : Observable z v u) :
    balanced u := by
  rcases selection hz obs with ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> simp [balanced]

/-- An ordinary untwisted loop admits only the even output in this model. -/
theorem closed_survival {L w : ℝ} {v u : Pair} (hL : 0 < L) (hw : 0 < w)
    (cl : Closes L w) (obs : Observable (phase w L) v u) :
    u.1 = u.2 ∧ u.1 ≠ 0 := by
  have he := (seam_iff hL hw).mpr ((closes_iff hL hw).mp cl)
  have e := tendsto_nhds_unique obs.2 (average_limit (phase_unit _ _) v)
  rw [he, output, ite_eq_left rfl] at e
  subst u
  refine ⟨rfl, ?_⟩
  intro h
  exact obs.1 (Prod.ext h h)

/-- Existence, so the selection result has nonzero witnesses on every fitting loop. -/
theorem survives_even {L w : ℝ} (hL : 0 < L) (hw : 0 < w)
    (fit : Fits L w) : Observable (phase w L) (1,1) (1,1) := by
  rw [(seam_iff hL hw).mpr fit]
  refine ⟨by simp [Prod.mk_eq_zero], ?_⟩
  have h := average_limit (z := 1) norm_one (1,1)
  norm_num [output, symmetric] at h
  exact h

end D01.LC1_5
end

/-! Relate the D01.LC-1.1 histories to the actual D01.LC-1.5 cycle readout.
    Direction exchange is a physical assumption at a return, independent
    of scalar phase matching around the loop. -/
noncomputable section
namespace D01.LC1_5.Readout
open D01.LC1_2 D01.LC1_5 StandingAppendix.WavePaths Filter Topology

def encode (v : Pair) : Vec Bool
  | true => v.1
  | false => v.2

def exchange (z : ℂ) : Step Bool where
  toFun f b := z * f (!b)
  map_add' f g := by funext b; simp [mul_add]
  map_smul' a f := by funext b; simp [mul_left_comm]

theorem evolution (z : ℂ) (v : Pair) (n : ℕ) :
    run (fun _ => exchange z) (encode v) n = encode (cycle z v n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    rw [run, ih, cycle, step]
    funext b
    cases b <;> rfl

/-- Coherent summation over all discrete histories and then over cycle counts. -/
def amplitude (z : ℂ) (v : Pair) (n : ℕ) (b : Bool) : ℂ :=
  ∑ h, D01.LC1_1.contribution (fun _ => exchange z) (encode v) n b h

def readout (z : ℂ) (v : Pair) (N : ℕ) : Pair :=
  ((∑ n ∈ Finset.range N, amplitude z v n true) / (N : ℂ),
   (∑ n ∈ Finset.range N, amplitude z v n false) / (N : ℂ))

theorem amplitude_eq (z : ℂ) (v : Pair) (n : ℕ) (b : Bool) :
    amplitude z v n b = encode (cycle z v n) b := by
  rw [amplitude, ← D01.LC1_1.all_paths, evolution]

theorem readout_eq (z : ℂ) (v : Pair) : readout z v = average z v := by
  funext N
  simp only [readout, amplitude_eq, encode, average]

/-- No standing-wave condition occurs in the definition of observation. -/
def Seen (z : ℂ) (v u : Pair) : Prop :=
  u ≠ 0 ∧ Tendsto (readout z v) atTop (𝓝 u)

theorem seen_iff (z : ℂ) (v u : Pair) : Seen z v u ↔ Observable z v u := by
  rw [Seen, readout_eq, Observable]

theorem classified {z : ℂ} (hz : ‖z‖ = 1) (v u : Pair) :
    Seen z v u ↔ u ≠ 0 ∧ u = output z v := by
  rw [seen_iff, Observable]
  exact and_congr_right fun _ => ⟨fun h => tendsto_nhds_unique h (average_limit hz v),
    fun h => h.symm ▸ average_limit hz v⟩

/-- A pure directional input may have a nonzero standing projection. -/
theorem travelling_input : Seen 1 (1,0) ((1/2 : ℂ), (1/2 : ℂ)) := by
  rw [classified norm_one]
  norm_num [output, symmetric, Prod.mk_eq_zero]

/-- On a matching loop the odd component cancels exactly on every even window. -/
theorem odd_cancels (a : ℂ) (n : ℕ) :
    readout 1 (a,-a) (2*n) = 0 := by
  have he := D01.LC1_4.exact_cancellation (z := (-1 : ℂ)) (N := 2*n) (by norm_num)
    (by rw [pow_mul]; norm_num)
  rw [readout_eq, average_formula]
  simp only [he, symmetric, add_neg_cancel, zero_div, zero_mul, mul_zero,
    add_zero, sub_zero]
  rfl

end D01.LC1_5.Readout
end

/-! The distinction between the survival of an input unchanged and the
    survival of a component of it. This criterion is for the direction-
    exchanging return and the coherent average defined in D01.LC1_5.Readout. -/
noncomputable section
namespace D01.LC1_5
open D01.LC1_2 D01.LC1_5.Readout

theorem unchanged_iff {L w : ℝ} (hL : 0 < L) (hw : 0 < w)
    (closed : Closes L w) (v : Pair) :
    Seen (phase w L) v v ↔ v ≠ 0 ∧ v.1 = v.2 := by
  have hz := (seam_iff hL hw).mpr ((closes_iff hL hw).mp closed)
  rw [classified (phase_unit _ _), hz, output, ite_eq_left rfl]
  refine and_congr_right fun _ => ⟨?_, ?_⟩
  · intro h
    exact (congrArg Prod.fst h).trans (congrArg Prod.snd h).symm
  · intro h
    apply Prod.ext
    · change v.1 = (v.1 + v.2) / 2
      rw [h]
      ring
    · change v.2 = (v.1 + v.2) / 2
      rw [h]
      ring

theorem nonstanding_cannot_persist_unchanged {L w : ℝ} (hL : 0 < L) (hw : 0 < w)
    (closed : Closes L w) {v : Pair} (hne : ¬ balanced v) :
    ¬ Seen (phase w L) v v := by
  intro obs
  exact hne (congrArg (fun a : ℂ => ‖a‖) ((unchanged_iff hL hw closed v).mp obs).2)

end D01.LC1_5
end
