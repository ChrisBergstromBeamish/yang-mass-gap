import Std

/- Exact checks over the rationals. The oscillator equations, the meaning of
   a quantum and the measurement rule are physical inputs. No integration,
   differential equations or real analysis are formalized here. -/
namespace StandingAction

def radiusSq (x y : Rat) : Rat := x^2 + y^2

def energy (m w q p : Rat) : Rat := p^2/(2*m) + m*w^2*q^2/2

def weight (m w h q p : Rat) : Rat :=
  (m*w/(2*h)) * radiusSq q (p/(m*w))

-- h denotes reduced Planck's constant. The square root has been squared.
theorem action_weight (m w h q p : Rat) (hm : m ≠ 0) (hw : w ≠ 0) (hh : h ≠ 0) :
    energy m w q p / w = h * weight m w h q p := by
  unfold energy weight radiusSq
  grind

-- c and s represent the cosine and sine of a finite forward phase advance.
theorem rotation (x y c s : Rat) (h : c^2 + s^2 = 1) :
    radiusSq (c*x + s*y) (c*y - s*x) = radiusSq x y := by
  unfold radiusSq
  grind

-- A quadratic generator G = A q²/2 + B qp + C p²/2 has Hamiltonian
-- vector field (B q + C p, -(A q + B p)). Unit phase speed fixes it.
theorem unique_generator (m w A B C : Rat)
    (flow : ∀ q p : Rat,
      B*q + C*p = p/(m*w) ∧ -(A*q + B*p) = -(m*w*q)) :
    A = m*w ∧ B = 0 ∧ C = 1/(m*w) := by
  have hx := flow 1 0
  have hy := flow 0 1
  grind

-- x,y are the two actions. u,v are their respective frequencies.
theorem share_gap (x y u v : Rat) (hi : x+y ≠ 0) (he : u*x+v*y ≠ 0) :
    x/(x+y) - u*x/(u*x+v*y) = (v-u)*x*y/((x+y)*(u*x+v*y)) := by
  grind

-- x,y are now the actions in units of h, with frequencies w and 2w.
theorem equal_energies (x y w : Rat) (hw : w ≠ 0)
    (unit : x+y = 1) (equal : w*x = (2*w)*y) :
    x = 2/3 ∧ y = 1/3 ∧ w*x + (2*w)*y = 4*w/3 := by
  grind

-- For a balanced coherent analyser, the lhs is twice the plus weight.
theorem coherent_readout (x y u v : Rat) :
    radiusSq (x+u) (y+v) =
      radiusSq x y + radiusSq u v + 2*(x*u+y*v) := by
  unfold radiusSq
  grind

-- d represents the fractional rate of change of frequency, w'/w.
-- Substitution into the chain rule for the squared radius.
theorem drift (x y w d : Rat) :
    2*x*(w*y + d*x/2) + 2*y*(-w*x - d*y/2) = d*(x^2-y^2) := by
  grind

-- The new frequency is r times the initial frequency. Coordinates and
-- momentum stay continuous across the idealized change in stiffness.
theorem sudden_change (m w r q p : Rat) (hm : m ≠ 0) (hw : w ≠ 0) (hr : r ≠ 0) :
    energy m (r*w) q p / (r*w) =
      r*(m*w*q^2/2) + (1/r)*(p^2/(2*m*w)) := by
  unfold energy
  grind

end StandingAction
