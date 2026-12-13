import Std

/-!
Article 5 · The Meaning of Negative Energy

Exact algebra on rational samples, in the units
  x = q₁, y = q₂, u = q̇₁ / ω, v = q̇₂ / ω,
  h = 2 E / (M ω²), ell = 2 L / (M ω).
These finite identities presuppose the displayed classical energy and
orientation. They make no claim to derive dynamics or quantisation.
-/

namespace NegativeEnergy

def J (s : Rat × Rat) : Rat × Rat := (-s.2, s.1)
def sizeSq (s : Rat × Rat) : Rat := s.1*s.1 + s.2*s.2

theorem half_turn (x y : Rat) :
    J (J (x,y)) = (-x,-y) ∧ sizeSq (J (J (x,y))) = sizeSq (x,y) := by
  simp [J, sizeSq]
  grind

def h (x y u v : Rat) : Rat := x*x + y*y + u*u + v*v
def ell (x y u v : Rat) : Rat := 2*(x*v - y*u)

theorem square_ge_zero (a : Rat) : 0 ≤ a*a := by
  rcases Rat.nonneg_total a with ha | ha
  · exact Rat.mul_nonneg ha ha
  · have hneg := Rat.mul_nonneg ha ha
    grind

theorem upper_gap (x y u v : Rat) :
    h x y u v - ell x y u v = (u+y)*(u+y) + (v-x)*(v-x) := by
  unfold h ell
  grind

theorem lower_gap (x y u v : Rat) :
    h x y u v + ell x y u v = (u-y)*(u-y) + (v+x)*(v+x) := by
  unfold h ell
  grind

theorem orientation_bound (x y u v : Rat) :
    -h x y u v ≤ ell x y u v ∧ ell x y u v ≤ h x y u v := by
  have hu := upper_gap x y u v
  have hl := lower_gap x y u v
  have ha := square_ge_zero (u+y)
  have hb := square_ge_zero (v-x)
  have hc := square_ge_zero (u-y)
  have hd := square_ge_zero (v+x)
  grind

private theorem zeros (a b : Rat) (hz : a*a + b*b = 0) :
    a = 0 ∧ b = 0 := by
  have ha := square_ge_zero a
  have hb := square_ge_zero b
  have ae : a*a = 0 := by grind
  have be : b*b = 0 := by grind
  exact ⟨(Rat.mul_eq_zero.mp ae).elim id id, (Rat.mul_eq_zero.mp be).elim id id⟩

theorem upper_saturation (x y u v : Rat) :
    h x y u v = ell x y u v ↔ u = -y ∧ v = x := by
  have gap := upper_gap x y u v
  constructor
  · intro he
    have hz := zeros (u+y) (v-x) (by grind)
    grind
  · grind

theorem lower_saturation (x y u v : Rat) :
    h x y u v = -ell x y u v ↔ u = y ∧ v = -x := by
  have gap := lower_gap x y u v
  constructor
  · intro he
    have hz := zeros (u-y) (v+x) (by grind)
    grind
  · grind

-- A reflection of the second real channel.
theorem opposite_orientation (x y u v : Rat) :
    h x (-y) u (-v) = h x y u v ∧
    ell x (-y) u (-v) = -ell x y u v := by
  unfold h ell
  grind

-- w = A exp(-iωt) + B exp(+iωt) at t = 0, A = a+ib, B = c+id.
theorem two_branches (a b c d : Rat) :
    h (a+c) (b+d) (b-d) (c-a) = 2*((a*a + b*b) + (c*c + d*d)) ∧
    ell (a+c) (b+d) (b-d) (c-a) = 2*((c*c + d*d) - (a*a + b*b)) := by
  unfold h ell
  grind

-- The extra angular speed r is measured in units of ω. At coincident axes
-- the raw chart velocity is (u - r y, v + r x).
theorem raw_rate (x y u v r : Rat) :
    ell x y (u-r*y) (v+r*x) = ell x y u v + 2*r*(x*x+y*y) := by
  unfold ell
  grind

theorem corrected_velocity (x y u v r : Rat) :
    (u-r*y+r*y, v+r*x-r*x) = (u,v) := by
  apply Prod.ext <;> simp <;> grind

theorem rotate_axes (x y u v c s : Rat) (unit : c*c + s*s = 1) :
    h (c*x-s*y) (s*x+c*y) (c*u-s*v) (s*u+c*v) = h x y u v ∧
    ell (c*x-s*y) (s*x+c*y) (c*u-s*v) (s*u+c*v) = ell x y u v := by
  unfold h ell
  grind

-- Units of a single excitation. The free occupation formula is an input.
def level (epsilon : Rat) (n m : Nat) : Rat := epsilon * (n + (m : Rat))
theorem both_increments (epsilon : Rat) (n m : Nat) :
    level epsilon (n+1) m - level epsilon n m = epsilon ∧
    level epsilon n (m+1) - level epsilon n m = epsilon := by
  unfold level
  grind

theorem worked_example : h 3 0 0 (-1) = 10 ∧ ell 3 0 0 (-1) = -6 := by
  unfold h ell
  grind

end NegativeEnergy
