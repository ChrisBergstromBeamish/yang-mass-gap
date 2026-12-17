import Mathlib.Logic.Function.Basic

/-!
# D02.LC-2.1 · Missing-state premise

A deterministic local update can have different visible outcomes at the
same observed input. This exhibits a possibility. It does not identify
the cause of any particular experimental distribution.
-/

namespace D02.LC2_1

/-- The target is constant on each fibre of the observation map. -/
def Sufficient {S O Y : Type*} (observe : S → O) (target : S → Y) : Prop :=
  ∀ x y, observe x = observe y → target x = target y

/-- An observation-only prediction exists exactly when the observation
determines the target. Nonemptiness provides values on unused observations. -/
theorem factors_iff {S O Y : Type*} [Nonempty Y] (observe : S → O) (target : S → Y) :
    (∃ f : O → Y, ∀ x, f (observe x) = target x) ↔ Sufficient observe target := by
  constructor
  · rintro ⟨f, hf⟩ x y h
    exact (hf x).symm.trans ((congrArg f h).trans (hf y))
  · intro h
    have exists_output : ∀ o : O, ∃ y : Y, ∀ x, observe x = o → y = target x := by
      intro o
      by_cases hit : ∃ s, observe s = o
      · obtain ⟨s, hs⟩ := hit
        exact ⟨target s, fun x hx => h s x (hs.trans hx.symm)⟩
      · exact ⟨Classical.ofNonempty, fun x hx => (hit ⟨x, hx⟩).elim⟩
    exact ⟨fun o => Classical.choose (exists_output o),
      fun x => Classical.choose_spec (exists_output (observe x)) x rfl⟩

theorem missing_iff {S O Y : Type*} (observe : S → O) (target : S → Y) :
    ¬ Sufficient observe target ↔ ∃ x y, observe x = observe y ∧ target x ≠ target y := by
  constructor
  · intro h
    exact Classical.byContradiction fun no =>
      h fun x y he => Classical.byContradiction fun hn => no ⟨x, y, he, hn⟩
  · rintro ⟨x, y, he, hn⟩ h
    exact hn (h x y he)

theorem joint_sufficient {S O H Y : Type*} (observe : S → O) (hidden : S → H)
    (target : S → Y) (h : Function.Injective (fun x => (observe x, hidden x))) :
    Sufficient (fun x => (observe x, hidden x)) target :=
  fun _ _ heq => congrArg target (h heq)

/-- A local impulse at an event. E may be a time-position pair. -/
structure State (E : Type*) where
  event : E
  velocity : Int
  contact : Bool

variable {E : Type*}

def visible (s : State E) : E × Int := (s.event, s.velocity)

def update (s : State E) : State E :=
  ⟨s.event, s.velocity + (if s.contact then 1 else 0), false⟩

theorem same_event (s : State E) : (update s).event = s.event := rfl

/-- At any chosen event the two possible contacts give different outcomes
for the same visible input. The enriched observation predicts both. -/
theorem local_example (e : E) :
    (∃ x y : State E, x.event = e ∧ y.event = e ∧ visible x = visible y ∧
      visible (update x) ≠ visible (update y)) ∧
    (¬ ∃ f : E × Int → E × Int, ∀ x : State E, f (visible x) = visible (update x)) ∧
    (∃ g : (E × Int) × Bool → E × Int, ∀ x : State E,
      g (visible x, x.contact) = visible (update x)) := by
  let x : State E := ⟨e, 0, false⟩
  let y : State E := ⟨e, 0, true⟩
  have diff : visible (update x) ≠ visible (update y) := by
    simp [x, y, visible, update]
  refine ⟨⟨x, y, rfl, rfl, rfl, diff⟩, ?_, ?_⟩
  · rintro ⟨f, hf⟩
    exact diff ((hf x).symm.trans (hf y))
  · exact ⟨fun p => (p.1.1, p.1.2 + (if p.2 then 1 else 0)), fun _ => rfl⟩

end D02.LC2_1
