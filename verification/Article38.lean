import Std

/-!
Article 8. Exact checks of the comparison of two clocks.
All quantities in these lemmas are rational. R is the signed trap ratio
with the conventional leading minus sign. The reduced masses enter through
their reciprocals measured in units of 1/m_p. The kinetic response, unchanged
Coulomb coupling and treatment of experimental corrections are hypotheses.
The data checks below use published rounded numbers as rational inputs.
-/

namespace GeometryOfI.AntimatterTest

private theorem divide (a b z : Rat) (hb : b ≠ 0) (h : z*b = a) :
    z = a/b := by
  rw [← h, Rat.mul_div_cancel hb]

theorem trapDegeneracy (x : Rat) (hx : 1+x ≠ 0) :
    (1+x)/(1+x) = 1 := by
  symm
  exact divide _ _ _ hx (by grind)

theorem oppositeSources (e : Rat) : (-e)*e = e*(-e) ∧ e + (-e) = 0 := by
  grind

theorem uniformShift (upper lower constant : Rat) :
    (upper+constant) - (lower+constant) = upper-lower := by
  grind

-- In each charge sector the coefficient of the kinetic term is 1 ± λ.
theorem recoverCoupling (R l : Rat) (hR : 0 < R)
    (h : R*(1-l) = 1+l) : l = (R-1)/(R+1) := by
  apply divide <;> grind

theorem reciprocalMassRatios (R U l : Rat)
    (hp : R*(1-l) = 1+l) (he : U*(1+l) = 1-l) :
    R*U = 1 := by
  have hz : (R*U-1)*(1-l) = 0 := by grind
  have h := Rat.mul_eq_zero.mp hz
  grind

def shift (R rho : Rat) : Rat := (R-1)*(1-rho*R)/(1+rho*R*R)
def slope (rho : Rat) : Rat := (rho-1)/(rho+1)

private theorem denPos {R rho : Rat} (hr : 0 < R) (hp : 0 < rho) :
    0 < 1+rho*R*R := by
  have h := Rat.mul_pos (Rat.mul_pos hp hr) hr
  grind

-- Y = frequency ratio, so Y times the inverse reduced mass of
-- antihydrogen equals the inverse reduced mass of hydrogen.
theorem opticalResidual (R rho Y : Rat) (hr : 0 < R) (hp : 0 < rho)
    (h : Y*(1/R + rho*R) = 1+rho) :
    Y-1 = shift R rho := by
  have h1 := Rat.div_mul_cancel (a := 1) (Rat.ne_of_gt hr)
  have h2 : Y*(1+rho*R*R) = (1+rho)*R := by
    calc
      _ = Y*((1/R)*R+rho*R*R) := by rw [h1]
      _ = (Y*(1/R+rho*R))*R := by grind
      _ = _ := by rw [h]
  unfold shift
  apply divide _ _ _ (Rat.ne_of_gt (denPos hr hp))
  grind

theorem nullShift (rho : Rat) (hp : 0 < rho) : shift 1 rho = 0 := by
  unfold shift
  symm
  apply divide <;> grind

theorem bareConvention (R rho rho0 : Rat) (h : rho0 = R*rho) :
    shift R rho = (R-1)*(1-rho0)/(1+rho0*R) := by
  unfold shift
  rw [h, Rat.mul_comm R rho]

-- These identities display the exact quadratic remainders.
theorem equalMasses (R : Rat) :
    shift R 1 = -((R-1)*(R-1))/(1+R*R) := by
  unfold shift
  rw [show (R-1)*(1-1*R) = -((R-1)*(R-1)) by grind]
  simp

theorem linearRemainder (R rho : Rat) (hr : 0 < R) (hp : 0 < rho) :
    shift R rho + slope rho * (R-1) =
      rho*(R-1)*(R-1)*((rho-1)*R-2)/((1+rho*R*R)*(rho+1)) := by
  have hq := denPos hr hp
  have hs : 0 < rho+1 := by grind
  have hd : shift R rho * (1+rho*R*R) = (R-1)*(1-rho*R) :=
    Rat.div_mul_cancel (Rat.ne_of_gt hq)
  have hk : slope rho * (rho+1) = rho-1 :=
    Rat.div_mul_cancel (Rat.ne_of_gt hs)
  apply divide _ _ _ (Rat.ne_of_gt (Rat.mul_pos hq hs))
  calc
    _ = shift R rho * (1+rho*R*R) * (rho+1) +
        (slope rho * (rho+1)) * (R-1) * (1+rho*R*R) := by grind
    _ = _ := by rw [hd, hk]; grind

theorem protonOnly (R rho Y : Rat) (hr : 0 < R) (hp : 0 < rho)
    (h : Y*(1/R + rho) = 1+rho) :
    Y-1 = (R-1)/(1+rho*R) := by
  have h1 := Rat.div_mul_cancel (a := 1) (Rat.ne_of_gt hr)
  have h2 : Y*(1+rho*R) = (1+rho)*R := by
    calc
      _ = Y*((1/R)*R+rho*R) := by rw [h1]
      _ = (Y*(1/R+rho))*R := by grind
      _ = _ := by rw [h]
  have h3 := Rat.mul_pos hp hr
  apply divide <;> grind

def trillion : Rat := 1000000000000
def referenceHz : Rat := 2466061103080300
def signalPpt : Rat := (2466061103079400-referenceHz)*trillion/referenceHz
def scalePpt : Rat := 5400*trillion/referenceHz
def massRatio : Rat := 1836152673426/1000000000

theorem opticalCheck :
    -366/1000 < signalPpt ∧ signalPpt < -364/1000 ∧
    2189/1000 < scalePpt ∧ scalePpt < 2191/1000 := by
  unfold signalPpt scalePpt trillion referenceHz
  grind

theorem modelCheck :
    -7391 < referenceHz * shift (1+3/trillion) massRatio ∧
    referenceHz * shift (1+3/trillion) massRatio < -7390 := by
  unfold referenceHz shift trillion massRatio
  grind

theorem nullComparison :
    263/100 < signalPpt + 3*slope massRatio ∧
    signalPpt + 3*slope massRatio < 264/100 := by
  unfold signalPpt slope massRatio trillion referenceHz
  grind

end GeometryOfI.AntimatterTest
