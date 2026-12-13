import Std

/-! Algebraic checks over an ordered field. No analytic operator is encoded.
The link energy in these identities is twice its value in the article. -/
namespace Overlap
open Lean.Grind
variable {R : Type} [Field R]

def link (g a b : R) : R := (a-b)^2 + g*(a^2-b^2)^2

theorem squared_mismatch (q s : R) :
    (q+s)^2-(q-s)^2 = 4*q*s := by grind

theorem stiffness (g a b q : R) :
    link g (a+q) (b+q) + link g (a-q) (b-q) - 2*link g a b =
      8*g*q^2*(a-b)^2 := by
  unfold link
  grind

theorem positive_shift [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]
    (g s q : R) (hg : 0 < g) (hs : 0 < s) (hq : 0 < q) :
    link g 0 0 = link g q q ∧ link g s (-s) < link g (q+s) (q-s) := by
  have a := OrderedRing.mul_pos hg (OrderedRing.mul_pos hq hq)
  have b := OrderedRing.mul_pos a (OrderedRing.mul_pos hs hs)
  unfold link
  grind

/-- With a sum over BOTH orientations a spatial mean second difference
is insensitive to reversing an edge. Here each entry represents one edge. -/
def total (g q : R) : List (R × R) → R
 | [] => 0
 | (a,b) :: rest => link g (a+q) (b+q) + total g q rest

def strain : List (R × R) → R
 | [] => 0
 | (a,b) :: rest => (a-b)^2 + strain rest

theorem graph_stiffness (g q : R) (edges : List (R × R)) :
  total g q edges + total g (-q) edges - 2*total g 0 edges =
    8*g*q^2*strain edges := by
  induction edges with
  | nil => simp only [total, strain]; grind
  | cons head rest ih =>
    obtain ⟨a,b⟩ := head
    simp only [total, strain]
    have edge := stiffness g a b q
    have n1 : a + -q = a-q := by grind
    have n2 : b + -q = b-q := by grind
    have n3 : a + 0 = a := by grind
    have n4 : b + 0 = b := by grind
    rw [n1,n2,n3,n4]
    grind

/-- Norm square of the su(2) bracket in an orthonormal cross-product basis. -/
theorem su2_bracket (x y z a b c : R) :
  (y*c-z*b)^2 + (z*a-x*c)^2 + (x*b-y*a)^2 =
  (x^2+y^2+z^2)*(a^2+b^2+c^2) - (x*a+y*b+z*c)^2 := by grind

/-- Any positive candidate bound d fails for some positive length if the gap scales C/L.
C, d, lengths are in fixed reference units. -/
theorem inverse_length_obstruction [LE R] [LT R]
  [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R]
    (C d : R) (hc : 0 < C) (hd : 0 < d) :
    ∃ L : R, 0 < L ∧ C/L < d := by
  let l := C/d
  have de : d ≠ 0 := by grind
  have hdv : l*d = C := Field.div_mul_cancel de
  have hp : 0 < l := by
    apply Std.not_le.mp
    intro h
    have hx := OrderedRing.mul_le_mul_of_nonneg_right h (show 0 ≤ d by grind)
    grind
  have hL : 0 < l+l := by grind
  refine ⟨l+l, hL, ?_⟩
  have he : C/(l+l)*(l+l) = C := Field.div_mul_cancel (show l+l ≠ 0 by grind)
  apply Std.not_le.mp
  intro h
  have hx := OrderedRing.mul_le_mul_of_nonneg_right h (show 0 ≤ l+l by grind)
  grind
end Overlap

#print axioms Overlap.squared_mismatch
#print axioms Overlap.stiffness
#print axioms Overlap.positive_shift
#print axioms Overlap.graph_stiffness
#print axioms Overlap.su2_bracket
#print axioms Overlap.inverse_length_obstruction
