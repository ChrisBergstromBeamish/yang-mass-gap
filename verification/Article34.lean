import Std

/- Exact finite algebra over the rationals. The continuum limit, spectral
   theorem, branch choice and interpretation of measurements are separate. -/
namespace RealWaveEnvelope

-- W is the positive total mode energy in the article. The polynomial
-- identity itself holds on either branch, with e the rest energy.
theorem energyRemainder (e W u : Rat) (h : W^2 = e^2 + 2*e*u) :
    2*e*(u - (W-e)) = (W-e)^2 := by
  grind

theorem energyRemainderFactored (e W u : Rat) (h : W^2 = e^2 + 2*e*u) :
    (u - (W-e))*(W+e)^2 = 2*e*u^2 := by
  grind

-- A pair of real quadratures. In lattice units the Hamiltonian has
-- diagonal d and nearest-neighbour entries -g. The time unit sets hbar = 1.
structure Pair where
  x : Rat
  y : Rat

-- Travelling-wave numerators from cosine and sine coefficients.
-- The common 1/sqrt(2) is cleared before squaring.
def rightward (c s : Pair) : Pair := ⟨c.x+s.y, c.y-s.x⟩
def leftward (c s : Pair) : Pair := ⟨c.x-s.y, c.y+s.x⟩
def normSq (a : Pair) : Rat := a.x^2 + a.y^2

theorem travellingNorm (c s : Pair) :
    normSq (rightward c s) + normSq (leftward c s) =
      2*(normSq c + normSq s) := by
  simp only [normSq, rightward, leftward]
  grind

theorem travellingDirection (c s : Pair) :
    leftward c s = ⟨0,0⟩ ↔ s = ⟨-c.y,c.x⟩ := by
  cases c
  cases s
  simp only [leftward, Pair.mk.injEq]
  grind

def flow (d g : Rat) (l a r : Pair) : Pair :=
  ⟨d*a.y - g*(l.y+r.y), -d*a.x + g*(l.x+r.x)⟩

def flux (g : Rat) (a b : Pair) : Rat :=
  2*g*(a.x*b.y - a.y*b.x)

theorem siteBalance (d g : Rat) (l a r : Pair) :
    2*(a.x*(flow d g l a r).x + a.y*(flow d g l a r).y) =
      flux g l a - flux g a r := by
  simp only [flow, flux]
  grind

def mul (a b : Pair) : Pair :=
  ⟨a.x*b.x - a.y*b.y, a.x*b.y + a.y*b.x⟩

-- Every product state has zero determinant in its 2 by 2 amplitude table.
theorem productConstraint (a b c d : Pair) :
    mul (mul a c) (mul b d) = mul (mul a d) (mul b c) := by
  unfold mul
  congr 1 <;> grind

-- The four amplitudes at a phase shift of pi, scaled by 2.
theorem conditionalSign :
    ¬ ∃ a b c d : Pair, mul a c = ⟨1,0⟩ ∧ mul a d = ⟨1,0⟩ ∧
      mul b c = ⟨1,0⟩ ∧ mul b d = ⟨-1,0⟩ := by
  rintro ⟨a, b, c, d, hac, had, hbc, hbd⟩
  have eq := productConstraint a b c d
  rw [hac, had, hbc, hbd] at eq
  have bad := congrArg Pair.x eq
  simp only [mul] at bad
  grind

-- z = x + i y has modulus 1. The measured fringe visibility squared
-- plus four times the squared determinant of [[1,1],[1,z]] / 2 is 1.
theorem visibility (x y : Rat) (h : x^2 + y^2 = 1) :
    ((1+x)^2 + y^2)/4 + 4*((x-1)^2 + y^2)/16 = 1 := by
  grind

end RealWaveEnvelope
