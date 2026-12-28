import Shared.FrameDomain

/-! Total-wave readout for a fixed joint instrument. The compiler checks
representation independence, independently of the choice of transport. -/
noncomputable section
namespace TotalReceiver
open FrameDomain

structure Domain where
  Party : Type
  time : ℝ
  region : Region
  support : Set (Joint Party time region)
  Channel : Type

abbrev Site (d : Domain) := Allowed d.support
/-- Include value, rate and all independently prepared physical components.
Channels are fixed physical coordinates, never summand identifiers. -/
abbrev Wave (d : Domain) := Site d → d.Channel → ℂ
variable {d : Domain} {R : Type} {n k : ℕ}

/-- The only boundary where an encoding is used. -/
def combine {m : ℕ} (parts : Fin m → Wave d) : Wave d :=
  fun x c => ∑ i, parts i x c

/-- n distinct joint endpoints, k indistinguishable paths per endpoint.
The gate checks the joint constraints. Unknown is distinct from rejection.
The physical maps are inputs to this theorem. -/
structure Instrument (d : Domain) (R : Type) (n k : ℕ) where
  endpoint : Fin n ↪ Site d
  record : Site d → Option R
  gate : Wave d → Site d → Option Bool
  volume : Wave d → Site d → ℝ
  nonneg : ∀ w x, 0 ≤ volume w x
  path : Wave d → Site d → Fin k → ℂ

namespace Instrument
variable (a : Instrument d R n k)

def weight (w : Wave d) (j : Fin n) : ℝ :=
  let x := a.endpoint j
  if a.gate w x = some true then
    a.volume w x * ‖∑ i, a.path w x i‖ ^ 2
  else 0

theorem weight_nonneg (w : Wave d) (j : Fin n) : 0 ≤ a.weight w j := by
  unfold weight
  dsimp only
  split
  · exact mul_nonneg (a.nonneg _ _) (sq_nonneg _)
  · exact le_rfl

def mass (w : Wave d) : ℝ := ∑ j, a.weight w j

def ready (w : Wave d) : Prop :=
  (∀ j, a.gate w (a.endpoint j) ≠ none) ∧ 0 < a.mass w

/-- Outer none means no distribution. Inner none is a valid silent record. -/
def odds (w : Wave d) (event : Option R → Prop) : Option ℝ := by
  classical
  exact if a.ready w then
    some ((∑ j, if event (a.record (a.endpoint j)) then a.weight w j else 0) / a.mass w)
  else none

theorem normalized (w : Wave d) (h : a.ready w) :
    a.odds w (fun _ => True) = some 1 := by
  classical
  simp [odds, h, show ∑ j, a.weight w j = a.mass w from rfl, h.2.ne']

theorem zero_mass (w : Wave d) (h : a.mass w = 0) (e : Option R → Prop) :
    a.odds w e = none := by
  have hn : ¬ a.ready w := fun hr => (ne_of_gt hr.2) h
  simp [odds, hn]

theorem missing_gate (w : Wave d) (j : Fin n) (h : a.gate w (a.endpoint j) = none)
    (e : Option R → Prop) : a.odds w e = none := by
  have hn : ¬ a.ready w := fun hr => hr.1 j h
  simp [odds, hn]

/-- Equality of the entire event law, even across different numbers of pieces.
There is no assumption on equality of paths, gates, weights or odds. -/
theorem same_total {m l : ℕ} (u : Fin m → Wave d) (v : Fin l → Wave d)
    (h : ∀ x c, (∑ i, u i x c) = ∑ i, v i x c) :
    a.odds (combine u) = a.odds (combine v) := by
  have hw : combine u = combine v := funext fun x => funext (h x)
  rw [hw]

theorem repartition (u v change : Wave d) :
    a.odds ((u + change) + (v - change)) = a.odds (u + v) := by
  have hw : (u + change) + (v - change) = u + v := by
    abel
  rw [hw]

theorem halves (w : Wave d) :
    a.odds (w + 0) = a.odds ((fun x c => w x c / 2 : Wave d) +
      (fun x c => w x c / 2 : Wave d)) := by
  apply congrArg a.odds
  funext x c
  simp only [Pi.add_apply, Pi.zero_apply, add_zero]
  ring

theorem silence {m l : ℕ} (u : Fin m → Wave d) (v : Fin l → Wave d)
    (h : ∀ x c, (∑ i, u i x c) = ∑ i, v i x c) :
    a.odds (combine u) (· = none) = a.odds (combine v) (· = none) :=
  congrFun (a.same_total u v h) _

end Instrument
end TotalReceiver

#print axioms TotalReceiver.Instrument.same_total
#print axioms TotalReceiver.Instrument.repartition
#print axioms TotalReceiver.Instrument.halves
#print axioms TotalReceiver.Instrument.silence
#print axioms TotalReceiver.Instrument.normalized
#print axioms TotalReceiver.Instrument.zero_mass
#print axioms TotalReceiver.Instrument.missing_gate
#print axioms TotalReceiver.Instrument.weight_nonneg

