import D02_LC2_3_StandingPersistence
import D02_LC2_4_Channels

/-!
# Appendix C · D02.LC-2.5 · WHAT-STRUCTURED

Each of three named channels carries one candidate internal mode. Their
circumferences can differ. The fibre is the product of their compact loops.
The orthogonal coordinates are a representation of three scalar strengths.
Interactions, aggregation rules and the dynamics of a non-Abelian charge
require separate data. No specific particle spectrum is assumed.
-/
noncomputable section
namespace D02.LC2_5
open D02.LC2_1 D02.LC2_2 D02.LC2_3 D02.LC2_4

abbrev Modes := Fin 3 → Mode
abbrev Internal (m : Modes) := (j : Fin 3) → AddCircle (m j).length
def strengths (m : Modes) : Channels :=
  WithLp.toLp 2 (fun j => ‖(m j).state.1‖)

/-- A shared event and three possibly different internal circumferences. -/
theorem compact_internal (m : Modes) (e : Event) :
    IsCompact (fibre (Internal m) e) := by
  let _ : ∀ j, CompactSpace (AddCircle (m j).length) :=
    fun j => D01.LC1_2.compact_loop (m j).length_pos
  exact compact_fibre _ e

/-- At fixed time, the component fields define a continuous joint field
    on the fibre, independent of the choice of arclength representatives. -/
def JointField (m : Modes) : Prop :=
  ∀ (ν : Fin 3 → ℝ) (t : ℝ),
    ∃ Ψ : Internal m → (Fin 3 → ℂ), Continuous Ψ ∧
      ∀ (s : Fin 3 → ℝ) (j : Fin 3),
        Ψ (fun i => (s i : AddCircle (m i).length)) j =
          D01.LC2_1.field (m j).state (waveNumber (m j)) (ν j) (s j) t

theorem joint_field {m : Modes} (h : ∀ j, Persistent (m j)) : JointField m := by
  intro ν t
  have ex := fun j => descends (h j) (ν j) t
  let F := fun j => Classical.choose (ex j)
  have cert := fun j => Classical.choose_spec (ex j)
  refine ⟨fun x j => F j (x j), ?_, ?_⟩
  · exact continuous_pi fun j => (cert j).1.comp (continuous_apply j)
  · exact fun s j => (cert j).2 (s j)

/-- Independent dynamics is exactly the extra condition that each output
    coordinate is determined by its own input coordinate. -/
theorem separate_iff (update : Channels → Channels) :
    (∃ f, update = separate f) ↔
    ∀ i, Sufficient (fun x : Channels => x i) (fun x => update x i) := by
  constructor
  · rintro ⟨f, rfl⟩
    exact no_cross_talk f
  · intro h
    have ex := fun i => (factors_iff (fun x : Channels => x i)
      (fun x => update x i)).mpr (h i)
    refine ⟨fun i => Classical.choose (ex i), ?_⟩
    funext x
    ext i
    exact ((Classical.choose_spec (ex i)) x).symm

/-- A norm-preserving mixing of two axes can still require a coupling. -/
theorem coupled_example :
    ¬ ∃ f, permute (Equiv.swap 0 1) = separate f := by
  intro h
  have hs := (separate_iff _).mp h 0
  have eq := hs (spin 1) (spin 0) (by simp [spin])
  norm_num [permute, spin, Equiv.swap_apply_def, PiLp.single_apply] at eq

abbrev Parts := Channels × Channels
def individual (x : Parts) : ℝ × ℝ := (‖x.1‖^2, ‖x.2‖^2)
def overlap (x : Parts) : ℝ := inner ℝ x.1 x.2
def aggregate (x : Parts) : ℝ := ‖x.1 + x.2‖^2

/-- This composite example uses a specified squared-norm rule. -/
theorem whole_rule (x : Parts) :
    aggregate x = (individual x).1 + (individual x).2 + 2 * overlap x := by
  simp only [aggregate, individual, overlap, norm_add_sq_real]
  ring

/-- Same part strengths, different whole. The deterministic response
    cannot be reconstructed from the two part strengths alone. -/
theorem missing_relation : ¬ Sufficient individual aggregate := by
  apply (missing_iff _ _).mpr
  refine ⟨(charge 1, charge 1), (charge 1, -charge 1), ?_, ?_⟩
  · simp [individual]
  · simp only [aggregate, add_neg_cancel, norm_zero]
    rw [norm_sq]
    norm_num [charge, PiLp.single_apply]

/-- Exactly the unresolved relation must be recoverable. Any extra record
    that suffices for the whole also suffices for the overlap, and conversely. -/
theorem composite_iff {H : Type*} (record : Parts → H) :
    Sufficient (fun x => (individual x, record x)) aggregate ↔
    Sufficient (fun x => (individual x, record x)) overlap := by
  constructor
  · intro h x y e
    have he := h x y e
    have p : individual x = individual y := congrArg Prod.fst e
    rw [whole_rule, whole_rule, p] at he
    linarith
  · intro h x y e
    have p : individual x = individual y := congrArg Prod.fst e
    rw [whole_rule, whole_rule, p, h x y e]

theorem overlap_suffices :
    Sufficient (fun x => (individual x, overlap x)) aggregate :=
  (composite_iff overlap).mpr (fun _ _ e => congrArg Prod.snd e)

/-- WHAT-STRUCTURED. State geometry and observables remain separate from
    the choices of an evolution map, a composite rule and a detector. -/
def Structured (e : Event) (m : Modes) : Prop :=
  IsCompact (fibre (Internal m) e) ∧
  (∀ (f : Internal m → Internal m) (p : Event × Internal m),
    p ∈ fibre (Internal m) e → vertical f p ∈ fibre (Internal m) e) ∧
  (∀ j, (m j).state ≠ 0 ∧ D01.LC1_5.balanced (m j).state ∧
    D01.LC2_1.Standing (m j).state ∧
    ∃! n : ℕ, 0 < n ∧ (m j).length = n * (m j).wavelength) ∧
  JointField m ∧
  (let a := strengths m
   a = charge (a 0) + spin (a 1) + colour (a 2) ∧
   ‖a‖^2 = (a 0)^2 + (a 1)^2 + (a 2)^2) ∧
  (∀ U : Channels → Channels, (∃ f, U = separate f) ↔
    ∀ i, Sufficient (fun x : Channels => x i) (fun x => U x i)) ∧
  (¬ Sufficient individual aggregate) ∧
  Sufficient (fun x => (individual x, overlap x)) aggregate

theorem what_structured (e : Event) (m : Modes) (h : ∀ j, Persistent (m j)) :
    Structured e m := by
  refine ⟨compact_internal m e, fun f _ hp => vertical_preserves f hp, ?_,
    joint_field h, ⟨decomposition _, norm_sq _⟩, separate_iff,
    missing_relation, overlap_suffices⟩
  intro j
  obtain ⟨hn, hb, hs⟩ := sw_survival (h j)
  exact ⟨hn, hb, hs, unique_winding (h j)⟩

/-- Non-vacuity on three unit loops, at any event. -/
theorem witness (e : Event) :
    ∃ m : Modes, (∀ j, Persistent (m j)) ∧ Structured e m :=
  ⟨fun _ => fundamental, fun _ => fundamental_persists,
    what_structured e (fun _ => fundamental) (fun _ => fundamental_persists)⟩

/-- An explicit loss of information at one event. A sign reversal of a
    standing wave leaves its strength unchanged but changes its field. -/
def reversed : Mode := { fundamental with input := (-1,-1), state := (-1,-1) }

theorem reversed_persists : Persistent reversed := by
  apply (persistent_iff _).mpr
  refine ⟨⟨1, Nat.zero_lt_one, by simp [reversed, fundamental]⟩, ?_, ?_⟩
  · norm_num [reversed, fundamental, Prod.mk_eq_zero]
  · norm_num [reversed, fundamental, D01.LC1_5.symmetric]

def originField (m : Modes) : ℂ :=
  D01.LC2_1.field (m 0).state (waveNumber (m 0)) 1 0 0

theorem strength_loses_phase (e : Event) :
    ∃ a b : Modes, Structured e a ∧ Structured e b ∧
      strengths a = strengths b ∧ originField a ≠ originField b := by
  refine ⟨fun _ => fundamental, fun _ => reversed,
    what_structured e _ (fun _ => fundamental_persists),
    what_structured e _ (fun _ => reversed_persists), ?_, ?_⟩
  · ext i
    simp [strengths, reversed, fundamental]
  · norm_num [originField, D01.LC2_1.field, reversed, fundamental]

end D02.LC2_5
end
