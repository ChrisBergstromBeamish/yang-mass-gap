import Std

/-!
# Article 7 · Annihilation and pair production

Exact checks over rational components. The invariant is in energy squared
units, and momentum components already include c. The photons obey the null
condition. The centre-of-momentum pair has relative momentum magnitude p.
Here d is the cosine of the angle between incident photons.

The last section checks the linear-polarisation algebra with rational Stokes
components. Its inputs are the singlet amplitudes and the Compton response.
The file does not derive QED, prove the continuous angular integral or
implement a dynamical collapse theory.
-/

namespace GeometryOfI.Pairs

def neutralWeight (n m : Int) : Nat := if n + m = 0 then 1 else 0

theorem opposite (n : Int) : neutralWeight n (-n) = 1 := by
  simp [neutralWeight]
  omega

theorem sameNonzero (n : Int) (h : n ≠ 0) : neutralWeight n n = 0 := by
  unfold neutralWeight
  split <;> omega

def inv (E x y z : Rat) : Rat := E*E - (x*x + y*y + z*z)
def twoLight (E F d : Rat) : Rat := 2*E*F*(1-d)
def pair (m p : Rat) : Rat := 4*(m*m + p*p)

theorem addNull (E x y z F u v w d : Rat)
    (a : inv E x y z = 0) (b : inv F u v w = 0)
    (c : x*u + y*v + z*w = E*F*d) :
    inv (E+F) (x+u) (y+v) (z+w) = twoLight E F d := by
  unfold inv at a b ⊢
  unfold twoLight
  grind

theorem threshold (E F d m p : Rat) (h : twoLight E F d = pair m p) :
    2*m*m ≤ E*F*(1-d) := by
  have hp : 0 ≤ p*p := by
    rcases Rat.nonneg_total p with hp | hp
    · exact Rat.mul_nonneg hp hp
    · have hpp := Rat.mul_nonneg hp hp
      grind
  unfold twoLight pair at h
  have eq : E*F*(1-d) = 2*m*m + 2*(p*p) := by grind
  grind

theorem oneRealPhotonExcluded (E x y z m p : Rat)
    (a : inv E x y z = 0) (hm : 0 < m) :
    inv E x y z ≠ pair m p := by
  intro h
  have h0 : twoLight 0 0 1 = pair m p := by
    rw [← h, a]
    unfold twoLight
    grind
  have ht := threshold 0 0 1 m p h0
  have hm2 := Rat.mul_pos hm hm
  grind

theorem parallel (E F : Rat) : twoLight E F 1 = 0 := by
  unfold twoLight
  grind

theorem headOn (E F : Rat) : twoLight E F (-1) = 4*E*F := by
  unfold twoLight
  grind

theorem thresholdEquality (E F d m p : Rat)
    (h : twoLight E F d = pair m p) :
    E*F*(1-d) = 2*m*m ↔ p = 0 := by
  unfold twoLight pair at h
  constructor
  · intro eq
    have hz : p*p = 0 := by grind
    grind
  · intro hp
    grind

-- Equal photon energies of 600 keV, rounded rest energy of 511 keV.
theorem angleChangesOutcome :
    twoLight 600 600 0 < pair 511 0 ∧
    pair 511 0 < twoLight 600 600 (-1) := by
  unfold pair twoLight
  grind

-- Transverse polarisation components in a common pair of axes.
def area (a b c d : Rat) : Rat := a*d - b*c
def dot (a b c d : Rat) : Rat := a*c + b*d

theorem twoLinearOutcomes (a b c d : Rat)
    (h : a*a+b*b = 1) (k : c*c+d*d = 1) :
    area a b c d * area a b c d + dot a b c d * dot a b c d = 1 := by
  unfold area dot
  grind

theorem doubleAngle (a b c d : Rat)
    (h : a*a+b*b = 1) (k : c*c+d*d = 1) :
    2 * area a b c d * area a b c d =
      1 - ((a*a-b*b)*(c*c-d*d) + (2*a*b)*(2*c*d)) := by
  unfold area
  grind

-- A,B are analysing powers. (x,y),(u,v) are the cosine and sine
-- of twice each scattering-plane azimuth. (r,s) represents a
-- prescribed linear polarisation in the same doubled-angle convention.
def productResponse (A B x y u v r s : Rat) : Rat :=
  (1 - A*(x*r + y*s))*(1 + B*(u*r + v*s))

def averageFour (A B x y u v : Rat) : Rat :=
  (productResponse A B x y u v 1 0 + productResponse A B x y u v 0 1 +
   productResponse A B x y u v (-1) 0 + productResponse A B x y u v 0 (-1))/4

theorem averageProduct (A B x y u v : Rat) :
    averageFour A B x y u v = 1 - A*B*(x*u+y*v)/2 := by
  unfold averageFour productResponse
  grind

def singlet (A B x y u v : Rat) : Rat := 1 - A*B*(x*u+y*v)
def response (f A B D : Rat) : Rat := 1 - A*B*(1-f/2)*D

-- S and C are the squared sine and cosine of the angle difference.
-- Each equal-sign outcome has weight S/2. Each opposite-sign one has C/2.
theorem jointResponse (A B S C D : Rat) (h : S+C = 1) (d : D = C-S) :
    S/2*((1-A)*(1-B)+(1+A)*(1+B)) +
    C/2*((1-A)*(1+B)+(1+A)*(1-B)) = 1 - A*B*D := by
  grind

theorem mixture (f A B x y u v : Rat) :
    (1-f)*singlet A B x y u v + f*averageFour A B x y u v =
      response f A B (x*u+y*v) := by
  rw [averageProduct]
  unfold singlet response
  grind

def ratio90 (f : Rat) : Rat :=
  response f (2/3) (2/3) (-1) / response f (2/3) (2/3) 1

theorem rightAngleCheck :
    ratio90 0 = 13/5 ∧ ratio90 1 = 11/7 ∧ ratio90 (1/2) = 2 := by
  unfold ratio90 response
  grind

end GeometryOfI.Pairs
