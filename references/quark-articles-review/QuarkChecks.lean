import Std

/-!
Integer checks for the singlet response, charge routes and spin–flavour model.
Check with lean +leanprover/lean4:v4.37.0-rc1 -j1 QuarkChecks.lean
The anomaly formulae and the choice of circuits are inputs.
-/
namespace QuarkChecks

def electric (t y n : Int) : Prop := 2*n = 3*t + y

theorem parity (t y : Int) : (∃ n, electric t y n) ↔ (t + y) % 2 = 0 := by
  constructor
  · rintro ⟨n,h⟩
    unfold electric at h
    omega
  · intro h
    exact ⟨(3*t+y)/2, by unfold electric; omega⟩

theorem step (y u d : Int) (hu : electric 1 y u) (hd : electric (-1) y d) :
    u - d = 3 := by
  unfold electric at hu hd
  omega

theorem wholeFamily (k : Int) :
    electric 1 (1+2*k) (2+k) ∧ electric (-1) (1+2*k) (-1+k) := by
  unfold electric
  omega

theorem anchor (l q u d : Int) (hnu : electric 1 l 0)
    (hA : 3*q+l=0) (hu : electric 1 q u) (hd : electric (-1) q d) :
    l = -3 ∧ q = 1 ∧ u = 2 ∧ d = -1 := by
  unfold electric at *
  omega

theorem matchingRight (y u d : Int)
    (hu : electric 1 y u) (hd : electric (-1) y d) :
    electric 0 (y+3) u ∧ electric 0 (y-3) d := by
  unfold electric at *
  omega

theorem compositeCharges (q l u d : Int) (hnu : electric 1 l 0)
    (hA : 3*q+l=0) (hu : electric 1 q u) (hd : electric (-1) q d) :
    2*u+d=3 ∧ u+2*d=0 ∧ d=u-3 := by
  have h := anchor l q u d hnu hA hu hd
  omega

theorem anomalyArithmetic (q l u d e : Int) (hq : q=1) (hl : l= -3)
    (hu : u=q+3) (hd : d=q-3) (he : e=l-3) :
    2*q-u-d=0 ∧ 6*q-3*u-3*d+2*l-e=0 ∧
    6*q^3-3*u^3-3*d^3+2*l^3-e^3=0 := by
  subst u d e q l
  decide

/-- In units 2*Nc for Nc=2*k+1, the respective weights are Nc+1 and 1-Nc. -/
theorem oddColours (k : Nat) :
    let N : Int := 2*(k:Int)+1
    ((k:Int)+1)*(N+1)+k*(1-N)=2*N ∧
    (k:Int)*(N+1)+(k+1:Int)*(1-N)=0 := by
  dsimp
  constructor <;> grind

/-- j is the position of the distinct flavour, k the position of spin down. -/
def coeff (j k : Fin 3) : Int := if j=k then 2 else -1

theorem symmetric (p : Fin 3 → Fin 3) (inj : Function.Injective p) (j k : Fin 3) :
    coeff (p j) (p k) = coeff j k := by
  simp [coeff, inj.eq_iff]

theorem raisingZero : ∀ j : Fin 3, coeff j 0 + coeff j 1 + coeff j 2 = 0 := by decide

def rowNorm (i : Fin 3) : Int := coeff i 0 ^ 2 + coeff i 1 ^ 2 + coeff i 2 ^ 2
theorem norm18 : rowNorm 0 + rowNorm 1 + rowNorm 2 = 18 := by decide

/-- Multiply the three diagonal squared amplitudes by 12.
    b and c are integer numerators on any common rational scale. -/
theorem singletResponse (b c : Int) :
    (2*b+c)^2 + (2*b-c)^2 + (2*b)^2 = 12*b^2 + 2*c^2 := by grind

/-- Use the Yukawa weights q ± 3, −6 and the anchored lepton weight −3. -/
theorem cubicResidual (q : Int) :
    6*q^3 - 3*(q+3)^3 - 3*(q-3)^3 + 2*(-3)^3 - (-6)^3 =
      -54*(3*q-3) := by grind

/-- All odd weights, before cancellation. Composite charges are in thirds. -/
theorem shiftedBaryons (k : Int) :
    2*(2+k)+(-1+k) = 3*(1+k) ∧ (2+k)+2*(-1+k) = 3*k ∧
    3*(1+2*k)-3 = 6*k := by omega

/-- In a spin-half triplet, the only possible right spin weight is −1.
    The second circuit must close for both electric weights. -/
theorem tripletReturns (s k : Int) (h : s = -1 ∨ s = 1) :
    ((s+1)%3=0 ∧ ((-1+k)+1)%3=0 ∧ ((2+k)+1)%3=0) ↔
      (s = -1 ∧ k%3=0) := by omega

def pairCost (r : Int) : Int := 2*(r^2 + (r+1)^2) + ((r-1)^2 + r^2)

/-- Restrict to the triplet with k = 3r. -/
theorem tripletPolynomial (r : Int) :
    pairCost r = 3 + 2*r*(3*r+1) := by unfold pairCost; grind

theorem tripletMinimum (r : Int) :
    3 ≤ pairCost r ∧ (pairCost r = 3 ↔ r = 0) := by
  rw [tripletPolynomial]
  by_cases hz : r = 0
  · simp [hz]
  have hpos : 0 < 2*r*(3*r+1) := by
    by_cases hp : 0 < r
    · exact Int.mul_pos (by omega) (by omega)
    · have h : 0 < (-(2*r))*(-(3*r+1)) := Int.mul_pos (by omega) (by omega)
      rw [show 2*r*(3*r+1) = (-(2*r))*(-(3*r+1)) by grind]
      exact h
  omega

#print axioms parity
#print axioms step
#print axioms wholeFamily
#print axioms anchor
#print axioms matchingRight
#print axioms compositeCharges
#print axioms anomalyArithmetic
#print axioms oddColours
#print axioms symmetric
#print axioms raisingZero
#print axioms norm18
#print axioms singletResponse
#print axioms cubicResidual
#print axioms shiftedBaryons
#print axioms tripletReturns
#print axioms tripletPolynomial
#print axioms tripletMinimum
end QuarkChecks
