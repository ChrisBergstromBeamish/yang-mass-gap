import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.Analysis.Calculus.Deriv.Prod

/-! D02.LC-2.2 · Event-attached compact fibres.
The model uses a product bundle. The base projection records spacetime.
A vertical update changes the internal coordinate at a fixed event.
Compactness of the fibres follows from the supplied internal topology. -/

noncomputable section
namespace D02.LC2_2

abbrev Event := ℝ × (Fin 3 → ℝ)

def fibre (K : Type*) (e : Event) : Set (Event × K) := {p | p.1 = e}

theorem fibre_range (K : Type*) (e : Event) :
    fibre K e = Set.range (fun y : K => (e, y)) := by
  ext p
  constructor
  · intro hp
    exact ⟨p.2, Prod.ext (Eq.symm hp) rfl⟩
  · rintro ⟨y, rfl⟩
    rfl

theorem compact_fibre (K : Type*) [TopologicalSpace K] [CompactSpace K] (e : Event) :
    IsCompact (fibre K e) := by
  rw [fibre_range]
  exact isCompact_range (continuous_const.prodMk continuous_id)

theorem compact_three (Q S C : Type*)
    [TopologicalSpace Q] [TopologicalSpace S] [TopologicalSpace C]
    [CompactSpace Q] [CompactSpace S] [CompactSpace C] (e : Event) :
    IsCompact (fibre (Q × S × C) e) :=
  compact_fibre _ e

/-- n circle coordinates at the same event, including n = 1, 2 and 8. -/
theorem compact_torus (n : ℕ) {L : ℝ} (hL : 0 < L) (e : Event) :
    IsCompact (fibre (Fin n → AddCircle L) e) := by
  let _ : Fact (0 < L) := ⟨hL⟩
  exact compact_fibre _ e

variable {K : Type*}

def vertical (f : K → K) (p : Event × K) : Event × K := (p.1, f p.2)

theorem vertical_base (f : K → K) (p : Event × K) : (vertical f p).1 = p.1 := rfl

theorem vertical_preserves (f : K → K) {e : Event} {p : Event × K} (hp : p ∈ fibre K e) :
    vertical f p ∈ fibre K e := hp

theorem distinct_events {e e' : Event} (h : e ≠ e') :
    Disjoint (fibre K e) (fibre K e') := by
  apply Set.disjoint_left.mpr
  intro p hp hq
  exact h ((show p.1 = e from hp).symm.trans hq)

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Represent a fibre curve in a normed space. Its derivative is taken in
this representation, so no vector space structure on K is required.
The curve parameter describes a vertical variation at one fixed event. -/
theorem vertical_rate (e : Event) (represent : K → V) (γ : ℝ → K)
    {s : ℝ} {v : V} (h : HasDerivAt (fun r => represent (γ r)) v s) :
    (e, γ s) ∈ fibre K e ∧
    HasDerivAt (fun r => (e, represent (γ r))) ((0 : Event), v) s :=
  ⟨rfl, (hasDerivAt_const s e).prodMk h⟩

/-- Along a moving event, the joint rate has separate base and internal entries. -/
theorem joint_rate (base : ℝ → Event) (represent : K → V) (γ : ℝ → K)
    {s : ℝ} {b : Event} {v : V} (hb : HasDerivAt base b s)
    (hv : HasDerivAt (fun r => represent (γ r)) v s) :
    HasDerivAt (fun r => (base r, represent (γ r))) (b, v) s :=
  hb.prodMk hv

end D02.LC2_2
end
