import Std

/- Arithmetic of the ordinary scalar quotient rows in Articles 4.3 and 4.4.
   The return conditions, integer labels and Casimir formula are inputs.
   No statement here derives the wave equation, the action rule, a physical
   radius or the spectrum of a quantum gauge field. -/
namespace ColourRows

/-- d = 2j. The row index r runs from 0 to d. -/
def Returns (d r a b : Nat) (n k : Int) : Prop :=
  r ≤ d ∧ k = -(d : Int) + 2 * r ∧
  k % 3 = n % 3 ∧ n % 3 = ((b : Int) - a) % 3

/-- Three times the colour Casimir. -/
def C3 (a b : Nat) : Nat := a*a + a*b + b*b + 3*a + 3*b

theorem degreeTwoOrMore (a b : Nat) (h : 2 ≤ a + b) : 9 ≤ C3 a b := by
  unfold C3
  by_cases ha : 2 ≤ a
  · have := Nat.mul_le_mul ha ha
    omega
  by_cases hb : 2 ≤ b
  · have := Nat.mul_le_mul hb hb
    omega
  have h₁ : a = 1 := by omega
  have h₂ : b = 1 := by omega
  subst a b
  decide

/-- The two smallest nonconstant colour options. -/
theorem colour (d r a b : Nat) (n k : Int) (h : Returns d r a b n k)
    (hc : 0 < a + b) :
    (2 ≤ a + b ∧ 9 ≤ C3 a b) ∨
    (a + b = 1 ∧ C3 a b = 4 ∧ 1 ≤ n.natAbs ∧ 1 ≤ d) := by
  by_cases h₂ : 2 ≤ a + b
  · exact Or.inl ⟨h₂, degreeTwoOrMore a b h₂⟩
  have pair : (a = 0 ∧ b = 1) ∨ (a = 1 ∧ b = 0) := by omega
  unfold Returns at h
  right
  rcases pair with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;>
    exact ⟨rfl, rfl, by omega, by omega⟩

/-- Any internally nonconstant row dominates a spin, electric, colour,
    or mixed minimum. The spin coefficient d(d+2)/4 increases with d. -/
theorem fourCases (d r a b : Nat) (n k : Int) (h : Returns d r a b n k)
    (active : d ≠ 0 ∨ n ≠ 0 ∨ a + b ≠ 0) :
    2 ≤ d ∨ 3 ≤ n.natAbs ∨ 9 ≤ C3 a b ∨
    (1 ≤ d ∧ 1 ≤ n.natAbs ∧ 4 ≤ C3 a b) := by
  by_cases hc : 0 < a + b
  · have := colour d r a b n k h hc
    omega
  unfold Returns at h
  omega

/-- The four rows realise the coefficient triples (spin, electric, colour)
    (2,0,0), (0,9,0), (0,0,3) and (3/4,1,4/3) in the supplied formula. -/
theorem witnesses :
    Returns 2 1 0 0 0 0 ∧ Returns 0 0 0 0 3 0 ∧
    Returns 0 0 1 1 0 0 ∧ Returns 1 0 1 0 (-1) (-1) ∧
    C3 0 0 = 0 ∧ C3 1 1 = 9 ∧ C3 1 0 = 4 := by
  unfold Returns C3
  decide

#print axioms degreeTwoOrMore
#print axioms colour
#print axioms fourCases
#print axioms witnesses
end ColourRows
