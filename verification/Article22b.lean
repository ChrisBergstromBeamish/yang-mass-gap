import Std

/- Integer checks for Charge and Light. All charge readouts, particle
   content and linear constraints are hypotheses of the calculation.
   No statement here derives a field equation or transition amplitude. -/
namespace ChargeChecks

-- y = 3Y, t = 2T3, n = 3Q/e. Avoid division with rounding.
def Readout (t y n : Int) : Prop := 2*n = 3*t + y

theorem parity (t y : Int) :
    (∃ n, Readout t y n) ↔ t % 2 = y % 2 := by
  unfold Readout
  constructor
  · rintro ⟨n, hn⟩
    omega
  · intro h
    exact ⟨(3*t + y) / 2, by omega⟩

theorem unique_readout {t y n m : Int}
    (hn : Readout t y n) (hm : Readout t y m) : n = m := by
  unfold Readout at *
  omega

-- The two members of a weak doublet differ by one unit of e.
theorem doublet_step {y a b : Int}
    (ha : Readout 1 y a) (hb : Readout (-1) y b) : a - b = 3 := by
  unfold Readout at *
  omega

-- One generation. q and l label the left doublets, u, d, r the
-- right up, down and charged lepton singlets. h labels the Higgs.
-- Assume the three Yukawa relations, the SU(2)^2 U(1) condition
-- and the mixed gravitational condition, with no extra singlets.
def Constraints (q l u d r h : Int) : Prop :=
  u = q+h ∧ d = q-h ∧ r = l-h ∧ 3*q+l = 0 ∧
  6*q-3*u-3*d+2*l-r = 0

-- The common scale q is free until the Higgs label is fixed.
theorem ratios (q l u d r h : Int) :
    Constraints q l u d r h ↔
    l = -3*q ∧ u = 4*q ∧ d = -2*q ∧ r = -6*q ∧ h = 3*q := by
  unfold Constraints
  omega

theorem assignment (q l u d r : Int) :
    Constraints q l u d r 3 ↔
    q = 1 ∧ l = -3 ∧ u = 4 ∧ d = -2 ∧ r = -6 := by
  rw [ratios]
  omega

theorem worked_charges :
    Readout 1 1 2 ∧ Readout (-1) 1 (-1) ∧
    Readout 1 (-3) 0 ∧ Readout (-1) (-3) (-3) ∧
    Readout 0 4 2 ∧ Readout 0 (-2) (-1) ∧ Readout 0 (-6) (-3) := by
  unfold Readout
  omega

-- Including a right-handed neutrino with unconstrained label s
-- leaves q free in these linear equations, even at h = 3.
theorem extra_singlet (q l u d r s : Int) :
    (u = q+3 ∧ d = q-3 ∧ r = l-3 ∧ s = l+3 ∧ 3*q+l = 0 ∧
     6*q-3*u-3*d+2*l-r-s = 0) ↔
    (l = -3*q ∧ u = q+3 ∧ d = q-3 ∧ r = -3*q-3 ∧ s = -3*q+3) := by
  omega

-- Arithmetic of the Fourier exponent after multiplying by mode k.
-- The condition of zero total exponent comes from the circle integral.
theorem mode_match (initial final k : Int) :
    -final + k + initial = 0 ↔ final = initial + k := by
  omega

end ChargeChecks

#print axioms ChargeChecks.parity
#print axioms ChargeChecks.unique_readout
#print axioms ChargeChecks.doublet_step
#print axioms ChargeChecks.ratios
#print axioms ChargeChecks.assignment
#print axioms ChargeChecks.worked_charges
#print axioms ChargeChecks.extra_singlet
#print axioms ChargeChecks.mode_match
