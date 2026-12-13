import Std

/-!
Exact integer checks for the two introductory guides.
Run with lean +leanprover/lean4:v4.37.0-rc1 -j1 GeometryLinks.lean

In 2.1 we assume the stated family of returns and the chosen cost.
In 3.1 we start after reducing the two frequencies and writing k = 4d
for an integer k, where d is the delay as a fraction of a common period.
-/

namespace GeometryLinks

namespace ColourPair

def C (m : Int) : Int := m^2 + (m+1)^2
def R (r : Int) : Int := 6*r

theorem cost_difference (r : Int) : C r - C (r-1) = 4*r := by
  unfold C
  grind

/-- The cast of the natural absolute value is the integer |R|. -/
theorem maximum_excess (r : Int) :
    18 * (max (C r) (C (r-1)) - 1) =
    (R r)^2 + 6 * ((R r).natAbs : Int) := by
  have hd := cost_difference r
  by_cases hr : 0 ≤ r
  · have h : 0 ≤ R r := by unfold R; omega
    rw [Int.max_eq_left (by omega), Int.natAbs_of_nonneg h]
    unfold C R
    grind
  · have h : 0 ≤ -R r := by unfold R; omega
    rw [Int.max_eq_right (by omega), ← Int.natAbs_neg (R r), Int.natAbs_of_nonneg h]
    unfold C R
    grind

theorem simultaneous_minimum (r : Int) :
    (C r = 1 ∧ C (r-1) = 1) ↔ R r = 0 := by
  have hd := cost_difference r
  unfold R
  constructor
  · omega
  · intro h
    have : r = 0 := by omega
    subst r
    decide

end ColourPair

namespace TwoTones

/-- Eliminate the delay by cross multiplication, keeping signed differences. -/
theorem difference (p q k a b : Int) (hp : p*k = 4*a+1) (hq : q*k = 4*b+1) :
    p-q = 4*(q*a-p*b) := by
  have eq : q*(4*a+1) = p*(4*b+1) := by
    rw [← hp, ← hq]
    grind
  grind

theorem obstruction (p q k a b : Int) (hp : p*k = 4*a+1) (hq : q*k = 4*b+1) :
    p%4 = q%4 := by
  have hd := difference p q k a b hp hq
  omega

theorem converse (p q : Int)
    (h : (p%4 = 1 ∧ q%4 = 1) ∨ (p%4 = 3 ∧ q%4 = 3)) :
    ∃ k a b : Int, p*k = 4*a+1 ∧ q*k = 4*b+1 := by
  rcases h with h | h
  · exact ⟨1, p/4, q/4, by omega⟩
  · exact ⟨3, (3*p)/4, (3*q)/4, by omega⟩

theorem delay_iff (p q : Int) :
    (∃ k a b : Int, p*k = 4*a+1 ∧ q*k = 4*b+1) ↔
    ((p%4 = 1 ∧ q%4 = 1) ∨ (p%4 = 3 ∧ q%4 = 3)) := by
  constructor
  · rintro ⟨k, a, b, hp, hq⟩
    have he := obstruction p q k a b hp hq
    have ho : (p%2 * (k%2)) % 2 = 1 := by
      rw [← Int.mul_emod, hp]
      omega
    have hk : k%2 = 0 ∨ k%2 = 1 := by omega
    rcases hk with hk | hk <;> rw [hk] at ho <;> omega
  · exact converse p q

end TwoTones
end GeometryLinks
