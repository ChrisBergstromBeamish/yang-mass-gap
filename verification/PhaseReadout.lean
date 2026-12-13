import Std

/-!
Articles 2.7 and 3.1. Finite algebra of a four-phase measurement.
A and B are calibrated single contributions and the measured offsets
are x and y. Use exact rational readings in these checks. The first
and third phase steps have opposite signs in the imaginary component.
A stable two-path law, calibration and a physical interpretation for
the overlap are inputs. Statistical uncertainty is outside these identities.
-/

namespace PhaseReadout

theorem recover (A B x y : Rat) :
    let n0 := A + B + x
    let n1 := A + B - y
    let n2 := A + B - x
    let n3 := A + B + y
    (n0 + n2 = 2*(A+B)) ∧ (n1 + n3 = 2*(A+B)) ∧
    (n0 - n2 = 2*x) ∧ (n3 - n1 = 2*y) := by
  dsimp
  grind

/-- If v2 is the squared record overlap, this is the visibility
    identity before dividing by the squared total intensity. -/
theorem visibility (A B x y v2 : Rat)
    (h : x*x + y*y = 4*A*B*v2) :
    x*x + y*y = ((A+B)^2 - (A-B)^2)*v2 := by
  rw [h]
  grind

/-- For a total of 50 and a modulation amplitude of 25, equal
    contributions force an overlap of squared magnitude one quarter. -/
theorem equalContributions (v2 : Rat)
    (h : 25*25 = 4*25*25*v2) : 4*v2 = 1 := by
  grind

/-- The total squared is 2500. For the balanced and unbalanced
    preparations the squared imbalances are 0 and 1875, respectively.
    Multiply both predictions by four to clear the denominator of 1/4.
    Keeping squared quantities avoids irrational individual amplitudes. -/
theorem twoPreparations :
    (2500 - 0 : Int)*1 = (2500 - 1875)*4 ∧
    (2500 - 1875 : Int)*4 = 4*25*25 := by
  decide

end PhaseReadout
