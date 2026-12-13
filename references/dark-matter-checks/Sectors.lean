import Std

/-!
Exact algebra for the sector comparison and the even two-state example.

    lean +leanprover/lean4:v4.37.0-rc1 -j1 Sectors.lean

The scalars in this file are rational. The component norm and energy
inequalities in the product estimate are hypotheses. The file does not
construct an operator on an infinite dimensional space or prove any
statement about the existence of Yang–Mills theory.
-/

namespace Sectors

/- The three non-vacuum components are Y only, D only and Y with D.
The n's are squared norms. The q's are values of quadratic forms. -/
theorem product_floor (Y D nY nD nYD qY qD qYD : Rat)
    (hy : 0 ≤ Y) (hd : 0 ≤ D)
    (ny : 0 ≤ nY) (nd : 0 ≤ nD) (nb : 0 ≤ nYD)
    (ey : Y*nY ≤ qY) (ed : D*nD ≤ qD) (eb : (Y+D)*nYD ≤ qYD) :
    0 ≤ min Y D ∧ min Y D * (nY + nD + nYD) ≤ qY + qD + qYD := by
  have my : min Y D ≤ Y := by grind
  have md : min Y D ≤ D := by grind
  have mb : min Y D ≤ Y+D := by grind
  have h₁ := Rat.mul_le_mul_of_nonneg_right my ny
  have h₂ := Rat.mul_le_mul_of_nonneg_right md nd
  have h₃ := Rat.mul_le_mul_of_nonneg_right mb nb
  constructor
  · grind
  grind

/-- Combine a starting floor with a relative lower bound on the interaction. -/
theorem comparison (gap η n q₀ w : Rat) (hη : η < 1)
    (href : gap*n ≤ q₀) (hint : -η*q₀ ≤ w) :
    (1 - η)*gap*n ≤ q₀ + w := by
  have h : 0 ≤ 1 - η := by grind
  have hm := Rat.mul_le_mul_of_nonneg_left href h
  grind

namespace Block

abbrev V := Rat × Rat

def T (g : Rat) (v : V) : V :=
  (5*v.1 + g*v.2, g*v.1 + 2*v.2)

def dot (u v : V) : Rat := u.1*v.1 + u.2*v.2
def Q (g x y : Rat) : Rat := dot (x,y) (T g (x,y))
def det (g E : Rat) : Rat := (5-E)*(2-E) - g*g

theorem characteristic (g E : Rat) :
    det g E = E*E - 7*E + (10 - g*g) ∧
    4 * det g E = (2*E - 7)*(2*E - 7) - (9 + 4*g*g) := by
  unfold det
  grind

theorem visible_invariant_iff (g : Rat) :
    (∀ x : Rat, (T g (x,0)).2 = 0) ↔ g = 0 := by
  constructor
  · intro h
    have h₁ := h 1
    simp only [T] at h₁
    grind
  · intro hg x
    simp only [T]
    grind

private theorem square_nonneg (x : Rat) : 0 ≤ x*x := by
  rcases Rat.le_total (a:=0) (b:=x) with h | h
  · exact Rat.mul_nonneg h h
  · have hn : 0 ≤ -x := by grind
    have hnn := Rat.mul_nonneg hn hn
    grind

private theorem square_pos (x : Rat) (h : x ≠ 0) : 0 < x*x := by
  have h₀ := square_nonneg x
  have hz := Rat.mul_eq_zero (a:=x) (b:=x)
  grind

theorem complete_square (g x y : Rat) :
    5*Q g x y = (5*x + g*y)*(5*x + g*y) + (10 - g*g)*(y*y) := by
  simp only [Q, dot, T]
  grind

/-- The positive-definite region. The trial vector (g,-5) tests necessity. -/
theorem positive_iff (g : Rat) :
    (∀ x y : Rat, (x ≠ 0 ∨ y ≠ 0) → 0 < Q g x y) ↔ g*g < 10 := by
  constructor
  · intro h
    have hq := h g (-5) (Or.inr (by decide))
    have hc := complete_square g g (-5)
    grind
  · intro hg x y hxy
    have hc := complete_square g x y
    by_cases hy : y = 0
    · have hx : x ≠ 0 := by grind
      have hp := square_pos x hx
      subst y
      simp only [Q, dot, T]
      grind
    · have hp := Rat.mul_pos (show 0 < 10-g*g by grind) (square_pos y hy)
      have hn := square_nonneg (5*x+g*y)
      grind

/-- A small determinant produces a trial direction with small energy
relative to its norm, without solving for either irrational root. -/
theorem trial_direction (g : Rat) :
    Q g g (-5) = 5*(10 - g*g) ∧ dot (g,-5) (g,-5) = g*g + 25 := by
  simp only [Q, dot, T]
  grind

/-- Rational version of the relative bound. For positive η, squaring
the coefficient condition gives g² ≤ 10η² without a square root. -/
theorem relative_bound (g η x y : Rat) (hη : 0 < η) (hg : g*g ≤ 10*η*η) :
    -η * Q 0 x y ≤ Q g x y - Q 0 x y := by
  have hd : 0 ≤ 10*η*η - g*g := by grind
  have h₁ := square_nonneg (5*η*x + g*y)
  have h₂ := Rat.mul_nonneg hd (square_nonneg y)
  apply Rat.le_of_mul_le_mul_left _ (Rat.mul_pos (show (0:Rat) < 5 by decide) hη)
  simp only [Q, dot, T]
  grind

theorem reference_floor (x y : Rat) : 2*(x*x+y*y) ≤ Q 0 x y := by
  have hx := square_nonneg x
  simp only [Q, dot, T]
  grind

theorem coupled_floor (g η x y : Rat) (hη : 0 < η) (hl : η < 1)
    (hg : g*g ≤ 10*η*η) :
    (1-η)*2*(x*x+y*y) ≤ Q g x y := by
  have he := comparison 2 η (x*x+y*y) (Q 0 x y) (Q g x y - Q 0 x y)
    hl (reference_floor x y) (relative_bound g η x y hη hg)
  grind

/-- A rational upper estimate 253/400 on 2/√10 gives a certified 0.735. -/
theorem worked_bound (x y : Rat) :
    (147/200:Rat)*(x*x+y*y) ≤ Q 2 x y := by
  have h := coupled_floor 2 (253/400) x y (by grind) (by grind) (by grind)
  have hc : (1-(253/400:Rat))*2 = 147/200 := by grind
  rw [hc] at h
  exact h

/-- Exact optimum at g = 2. Equality holds on the line y = -2x. -/
theorem sharp_floor (x y : Rat) :
    x*x + y*y ≤ Q 2 x y ∧ (Q 2 x y = x*x + y*y ↔ y = -2*x) := by
  have hn := square_nonneg (2*x+y)
  have hz := Rat.mul_eq_zero (a:=2*x+y) (b:=2*x+y)
  simp only [Q, dot, T]
  grind

def visible : V := (1,0)
def low : V := (1,-2)
def high : V := (2,1)

theorem eigenpairs :
    T 2 low = low ∧ T 2 high = (6*high.1,6*high.2) ∧
    dot low high = 0 ∧ dot low low = 5 ∧ dot high high = 5 := by
  decide +kernel

/-- Squared overlaps divided by squared norms give the two weights. -/
theorem spectral_weights :
    dot visible low * dot visible low / dot low low = 1/5 ∧
    dot visible high * dot visible high / dot high high = 4/5 ∧
    visible = (low.1/5 + 2*high.1/5, low.2/5 + 2*high.2/5) := by
  decide +kernel

/-- The zeroth and first moments independently determine these weights. -/
theorem weight_uniqueness (u v : Rat) (hn : u + v = 1) (he : u + 6*v = 5) :
    u = 1/5 ∧ v = 4/5 := by
  grind

end Block
end Sectors

#print axioms Sectors.product_floor
#print axioms Sectors.comparison
#print axioms Sectors.Block.characteristic
#print axioms Sectors.Block.visible_invariant_iff
#print axioms Sectors.Block.complete_square
#print axioms Sectors.Block.positive_iff
#print axioms Sectors.Block.trial_direction
#print axioms Sectors.Block.relative_bound
#print axioms Sectors.Block.reference_floor
#print axioms Sectors.Block.coupled_floor
#print axioms Sectors.Block.worked_bound
#print axioms Sectors.Block.sharp_floor
#print axioms Sectors.Block.eigenpairs
#print axioms Sectors.Block.spectral_weights
#print axioms Sectors.Block.weight_uniqueness
