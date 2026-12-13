import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.NormNum

/- Recovery means logical determination, with no continuity or algorithm
   required. The comparison theorem assumes the estimates for a given map.
   It does not construct a physical map or establish its estimates. -/
namespace Information

variable {X Y : Type*}

def Recovers (read : X → Y) (P : X → Prop) : Prop :=
  ∃ test : Y → Prop, ∀ x, test (read x) ↔ P x

/-- The decoder can ask whether any compatible state has the property. -/
theorem fibreCriterion (read : X → Y) (P : X → Prop) :
    Recovers read P ↔ ∀ x y, read x = read y → (P x ↔ P y) := by
  constructor
  · rintro ⟨test, h⟩ x y eq
    exact (h x).symm.trans (eq.symm ▸ h y)
  · intro h
    refine ⟨fun z => ∃ x, read x = z ∧ P x, ?_⟩
    intro y
    constructor
    · rintro ⟨x, eq, hx⟩
      exact (h x y eq).mp hx
    · exact fun hy => ⟨y, rfl, hy⟩

theorem collision {read : X → Y} {P : X → Prop} {x y : X}
    (eq : read x = read y) (hx : P x) (hy : ¬ P y) : ¬ Recovers read P :=
  fun h => hy (((fibreCriterion read P).mp h x y eq).mp hx)

/-- Even the two separate intensities together cannot detect cancellation.
    Both pairs have unit squared amplitude in each channel. -/
theorem lostSign :
    ¬ Recovers (fun z : ℝ × ℝ => (z.1^2, z.2^2)) (fun z => z.1 + z.2 = 0) := by
  apply collision (x := ((1 : ℝ), (-1 : ℝ))) (y := ((1 : ℝ), (1 : ℝ)))
  all_goals norm_num

/-- X and Y are the allowed source and comparison states. Q and W measure
    their weights, E and D their energies. A lower weight bound and an
    energy comparison transfer the target floor without an inverse map. -/
theorem transfer (read : X → Y) (Q E : X → ℝ) (W D : Y → ℝ)
    (a b g : ℝ) (ha : 0 < a) (hb : 0 < b) (hg : 0 < g)
    (weight : ∀ x, a * Q x ≤ W (read x))
    (cost : ∀ x, b * D (read x) ≤ E x)
    (floor : ∀ y, g * W y ≤ D y) :
    0 < b * (g * a) ∧ ∀ x, b * (g * a) * Q x ≤ E x := by
  refine ⟨mul_pos hb (mul_pos hg ha), ?_⟩
  intro x
  rw [mul_assoc, mul_assoc]
  have h := (mul_le_mul_of_nonneg_left (weight x) hg.le).trans (floor (read x))
  exact (mul_le_mul_of_nonneg_left h hb.le).trans (cost x)

#print axioms fibreCriterion
#print axioms collision
#print axioms lostSign
#print axioms transfer
end Information
