import Std

/- Exact rational checks of finite identities in the five companion articles.
   A continuous trajectory, global admission law and detection model are inputs.
   No physical hypothesis is introduced as an axiom. -/
namespace StandingBridges

-- Where, when and what. Use y = p/(Mω), c = cos α, s = sin α.
theorem recover_initial (q y c s : Rat) (unit : c^2+s^2=1) :
    (q*c+y*s)*c - (y*c-q*s)*s = q ∧
    (q*c+y*s)*s + (y*c-q*s)*c = y := by
  grind

-- Curvature. A unitary two-cell mixing with common width calibration.
-- X and Y are real quadratures labelled by cell, u and v those of cell two.
theorem cells (X Y u v c s : Rat) (unit : c^2+s^2=1) :
    (c*X+s*u)^2+(c*Y+s*v)^2+(c*u-s*X)^2+(c*v-s*Y)^2 =
      X^2+Y^2+u^2+v^2 := by grind

theorem unequal_rulers :
    ((4:Rat)*2)/(1+4*2+4)=8/13 ∧ ((4:Rat)*1)/(1+4+4)=4/9 := by grind

-- Charge. With M=ω=1 the modal actions are a sum and difference.
-- x,y are the displacements, u,v their rates.
def plus (x y u v : Rat) := ((x+v)^2+(u-y)^2)/4
def minus (x y u v : Rat) := ((x-v)^2+(u+y)^2)/4
theorem energy_charge (x y u v : Rat) :
    plus x y u v + minus x y u v = (x^2+y^2+u^2+v^2)/2 ∧
    plus x y u v - minus x y u v = x*v-y*u := by
  unfold plus minus
  grind
theorem reflected (x y u v : Rat) :
    plus x (-y) u (-v) = minus x y u v := by
  unfold plus minus
  grind

-- Schrödinger test. E0 is the rest energy, W the positive total energy.
theorem kinetic_gap (E0 W pc : Rat) (h : W^2 = E0^2+pc^2) (e : E0 ≠ 0) :
    pc^2/(2*E0)-(W-E0)=(W-E0)^2/(2*E0) := by grind

-- Granularity. f is the share of the second mode, a,b the frequencies.
theorem packet (Q f a b : Rat) :
    Q*(1-f)+Q*f=Q ∧ a*(Q*(1-f))+b*(Q*f)=Q*(a+(b-a)*f) := by
  grind
theorem common_frequency (Q f a : Rat) :
    a*(Q*(1-f))+a*(Q*f)=a*Q := by grind

end StandingBridges
