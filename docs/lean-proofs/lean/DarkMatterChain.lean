import Mathlib
import GravityChain

/-!
# Dark matter can't be observed, but it provides gravitational force

`Level2.darkMatter` is the main statement: his formula (msg_2216), by the three steps of his yes (msg_2307). It takes
one hypothesis, `inM31`. What gravity is comes from the short gravity chain, `GravityChain`, imported and not copied;
the premises are its three (his yes, msg_2292). Written by Claude, 21 December 2026.
-/

open MeasureTheory

universe u

noncomputable section

namespace DarkMatterChain

namespace Level1

section

variable {Thing : Type u}

/-- **Target 1. Dark matter.** Dark matter lacks what observing takes, and has what gravity takes.

Rests on: nothing on this level; level 2 fills the blanks. -/
def DarkMatterTarget (IsDarkMatter HasWhatObservingTakes HasWhatGravityTakes : Thing → Prop) : Prop :=
  ∀ x, IsDarkMatter x → ¬ HasWhatObservingTakes x ∧ HasWhatGravityTakes x

/-- **Target 2. ___ is required to be observed.** Whatever can be observed has what observing takes.

Rests on: nothing on this level; level 2 fills the blanks. -/
def ObservingTarget (CanBeObserved HasWhatObservingTakes : Thing → Prop) : Prop :=
  ∀ x, CanBeObserved x → HasWhatObservingTakes x

/-- **Target 3. ___ is required for gravity.** Whatever has what gravity takes provides gravity.

Rests on: nothing on this level; level 2 fills the blanks. -/
def GravityTarget (HasWhatGravityTakes ProvidesGravity : Thing → Prop) : Prop :=
  ∀ x, HasWhatGravityTakes x → ProvidesGravity x

/-- **The join.** Dark matter can't be observed, and it provides gravity: his formula of msg_2216.

Rests on: the three targets, by logic alone. -/
theorem darkMatter
    (IsDarkMatter CanBeObserved ProvidesGravity HasWhatObservingTakes HasWhatGravityTakes : Thing → Prop)
    (target1 : DarkMatterTarget IsDarkMatter HasWhatObservingTakes HasWhatGravityTakes)
    (target2 : ObservingTarget CanBeObserved HasWhatObservingTakes)
    (target3 : GravityTarget HasWhatGravityTakes ProvidesGravity) :
    ∀ x, IsDarkMatter x → ¬ CanBeObserved x ∧ ProvidesGravity x :=
  fun x h => ⟨fun ho => (target1 x h).1 (target2 x ho), target3 x (target1 x h).2⟩

end

end Level1

namespace Level2

section

variable {Fluctuation Site Response : Type} {Route : Response → Type}

/-- **What observing takes: a shared frequency.** Some route of some response sends the thing a wave that isn't zero
at a place `u` of an internal space, and the thing's own wave isn't zero there either.

Rests on: his word "frequencing" (msg_2298). Writing a frequency as a place where the wave isn't zero is ours, on the
model of the shared place in the Observation file he gave (`sharedSite`, msg_2293). -/
def SharesAFrequency (sent : ∀ j, Route j → Site → ℂ) (wave : Fluctuation → Site → ℂ) (x : Fluctuation) : Prop :=
  ∃ (j : Response) (r : Route j) (u : Site), sent j r u ≠ 0 ∧ wave x u ≠ 0

/-- **Definition 1. What dark matter is.** It has none of the frequencies that observing uses.

Rests on: his sentence of msg_2298, read as "none" on his yes (msg_2307); `SharesAFrequency`. -/
def IsDarkMatter (sent : ∀ j, Route j → Site → ℂ) (wave : Fluctuation → Site → ℂ) (x : Fluctuation) : Prop :=
  ¬ SharesAFrequency sent wave x

/-- **Definition 2. What it is to be observed.** Some response to the thing has odds above zero: its volume times the
square of the size of the sum over its routes. Each route is its earlier steps, times the overlap at the receiver,
times the overlap at the thing.

Rests on: premise 3 (msg_2292) and the form of the Observation file he gave (msg_2293); the step at the thing is ours,
in the same form. Neither form is shown yet from the Geometry, Granularity and the Collapse. -/
def CanBeObserved [∀ j, MeasurableSpace (Route j)] [MeasurableSpace Site] (ρ : ∀ j, Measure (Route j))
    (ν : Measure Site) (volume : Response → Fluctuation → ℝ) (earlier : ∀ j, Fluctuation → Route j → ℂ)
    (receiver : ∀ j, Route j → Site → ℂ) (incident : ∀ j, Fluctuation → Route j → Site → ℂ)
    (sent : ∀ j, Route j → Site → ℂ) (wave : Fluctuation → Site → ℂ) (x : Fluctuation) : Prop :=
  ∃ j, 0 < volume j x * ‖∫ r, earlier j x r * (∫ u, (starRingEnd ℂ) (receiver j r u) * incident j x r u ∂ν)
      * (∫ u, (starRingEnd ℂ) (wave x u) * sent j r u ∂ν) ∂ρ j‖ ^ 2

/-- **Target 2 with the blanks filled in.** Whatever can be observed shares a frequency with a wave that observing
sends. With no place shared, the overlap at the thing is zero on every route, so the odds are zero.

Rests on: definition 2, and mathematics. -/
theorem target2 [∀ j, MeasurableSpace (Route j)] [MeasurableSpace Site] (ρ : ∀ j, Measure (Route j))
    (ν : Measure Site) (volume : Response → Fluctuation → ℝ) (earlier : ∀ j, Fluctuation → Route j → ℂ)
    (receiver : ∀ j, Route j → Site → ℂ) (incident : ∀ j, Fluctuation → Route j → Site → ℂ)
    (sent : ∀ j, Route j → Site → ℂ) (wave : Fluctuation → Site → ℂ) :
    Level1.ObservingTarget (CanBeObserved ρ ν volume earlier receiver incident sent wave)
      (SharesAFrequency sent wave) :=
  by
    rintro x ⟨j, hj⟩
    by_contra hno
    have none : ∀ r u, (starRingEnd ℂ) (wave x u) * sent j r u = 0 := fun r u => by
      by_cases hs : sent j r u = 0
      · rw [hs, mul_zero]
      · rw [not_not.mp fun hw => hno ⟨j, r, u, hs, hw⟩, map_zero, zero_mul]
    simp [none] at hj

end

section

variable {Fluctuation E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E] [BorelSpace E]

/-- **What gravity takes: an overlap in M3,1.** With every other wave `y`, the wave of `x` has an overlap in M3,1 of
the kind the gravity chain is about.

Rests on: his words "every particle's wave function overlaps every other particles wave function in m3,1" (msg_2253);
which waves is the gravity chain's `IsOverlap`, from the calculation he pasted (msg_2294). -/
def OverlapsInM31 (μ : Measure E) (τ : ℝ) (chance : Fluctuation → ℝ → E → ℝ) (x : Fluctuation) : Prop :=
  ∀ y, y ≠ x → GravityChain.Level2.IsOverlap (GravityChain.Level2.overlapAt μ (chance y) (chance x) τ)

/-- **Definition 3. What it is to provide gravity.** To its overlaps with every other wave `y`, alone or together with
any finite number of others in M3,1, the gravity chain's two definitions apply: the offset falls as the inverse square
far apart, and it is zero at a shared centre.

Rests on: the gravity chain's definitions 2 and 3, brought in and not copied; "every other" is his (msg_2253). -/
def ProvidesGravity (μ : Measure E) (τ : ℝ) (chance : Fluctuation → ℝ → E → ℝ) (x : Fluctuation) : Prop :=
  ∀ y, y ≠ x → ∀ (κ : Type) [Fintype κ] (others : κ → Fluctuation),
    (∀ k, others k ≠ y) → (∀ k, OverlapsInM31 μ τ chance (others k)) →
    GravityChain.Level2.OffsetFallsAsTheInverseSquare
        (fun k : Option κ => GravityChain.Level2.overlapAt μ (chance y) (chance (k.elim x others)) τ) ∧
      GravityChain.Level2.ZeroAtASharedCentre
        (fun k : Option κ => GravityChain.Level2.overlapAt μ (chance y) (chance (k.elim x others)) τ)

/-- **Target 3 with the blanks filled in.** Whatever overlaps every other wave in M3,1 provides gravity.

Rests on: the gravity chain's main statement, used with the family of `x` and the others. -/
theorem target3 (μ : Measure E) (τ : ℝ) (chance : Fluctuation → ℝ → E → ℝ) :
    Level1.GravityTarget (OverlapsInM31 μ τ chance) (ProvidesGravity μ τ chance) :=
  fun x hx y hy _ _ others hne ho => GravityChain.Level2.gravityFromTheOverlap _ fun k => by
    cases k with
    | none => exact hx y hy
    | some j => exact ho j y (hne j).symm

variable {Site Response : Type} {Route : Response → Type}

/-- **Target 1 with the blanks filled in.** Dark matter shares no frequency, and it overlaps every other wave in M3,1.

Rests on: definition 1 for the first half; the hypothesis `inM31` for the second. -/
theorem target1 (μ : Measure E) (τ : ℝ) (chance : Fluctuation → ℝ → E → ℝ) (sent : ∀ j, Route j → Site → ℂ)
    (wave : Fluctuation → Site → ℂ) (inM31 : ∀ x, OverlapsInM31 μ τ chance x) :
    Level1.DarkMatterTarget (IsDarkMatter sent wave) (SharesAFrequency sent wave) (OverlapsInM31 μ τ chance) :=
  fun x h => ⟨h, inM31 x⟩

/-- **The main statement.** Dark matter can't be observed, but it provides gravitational force.

Rests on: the definitions above; the gravity chain; and one hypothesis, `inM31`: every wave overlaps every other in
M3,1 (his line, msg_2253), each overlap of the gravity chain's kind (msg_2294). -/
theorem darkMatter [∀ j, MeasurableSpace (Route j)] [MeasurableSpace Site] (μ : Measure E) (τ : ℝ)
    (chance : Fluctuation → ℝ → E → ℝ) (ρ : ∀ j, Measure (Route j)) (ν : Measure Site)
    (volume : Response → Fluctuation → ℝ) (earlier : ∀ j, Fluctuation → Route j → ℂ)
    (receiver : ∀ j, Route j → Site → ℂ) (incident : ∀ j, Fluctuation → Route j → Site → ℂ)
    (sent : ∀ j, Route j → Site → ℂ) (wave : Fluctuation → Site → ℂ)
    (inM31 : ∀ x, OverlapsInM31 μ τ chance x) :
    ∀ x, IsDarkMatter sent wave x →
      ¬ CanBeObserved ρ ν volume earlier receiver incident sent wave x ∧ ProvidesGravity μ τ chance x :=
  Level1.darkMatter (IsDarkMatter sent wave) (CanBeObserved ρ ν volume earlier receiver incident sent wave)
    (ProvidesGravity μ τ chance) (SharesAFrequency sent wave) (OverlapsInM31 μ τ chance)
    (target1 μ τ chance sent wave inM31) (target2 ρ ν volume earlier receiver incident sent wave)
    (target3 μ τ chance)

end

end Level2

end DarkMatterChain

#print axioms DarkMatterChain.Level2.darkMatter
