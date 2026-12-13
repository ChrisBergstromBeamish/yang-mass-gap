import Std

/-!
# The geometry of a quarter turn

Exact algebra on rational coordinate pairs. The theorems with variables
hold for every rational input in their hypotheses. The matrix F below
represents the proposed quarter-period map. Identifying F with an elapsed
time, solving the real differential equation and summing the exponential
series are analytic steps in the accompanying article. No experimental
assumption or probability law is encoded here.
-/

namespace QuarterTurn

structure Plane where
  x : Rat
  y : Rat
  deriving DecidableEq, Repr

def J (v : Plane) : Plane := ⟨-v.y, v.x⟩
def F (v : Plane) : Plane := ⟨v.y, -v.x⟩
def mirror (v : Plane) : Plane := ⟨v.x, -v.y⟩
def scale (a : Rat) (v : Plane) : Plane := ⟨a*v.x, a*v.y⟩
def add (u v : Plane) : Plane := ⟨u.x + v.x, u.y + v.y⟩
def dot (u v : Plane) : Rat := u.x*v.x + u.y*v.y
def area (u v : Plane) : Rat := u.x*v.y - u.y*v.x
def normSq (v : Plane) : Rat := dot v v
def mul (u v : Plane) : Plane :=
  ⟨u.x*v.x - u.y*v.y, u.y*v.x + u.x*v.y⟩
def act (a b c d : Rat) (v : Plane) : Plane :=
  ⟨a*v.x + b*v.y, c*v.x + d*v.y⟩

theorem square (v : Plane) : J (J v) = scale (-1) v := by
  unfold J scale
  congr 1 <;> grind

theorem quarterInverse (v : Plane) : F (J v) = v ∧ J (F v) = v := by
  cases v
  simp [J, F]

theorem twoReadings (v : Plane) : (⟨v.x, (F v).x⟩ : Plane) = v := rfl

theorem tangent (w : Rat) (v : Plane) :
    dot v (scale (-w) (J v)) = 0 := by
  simp only [dot, scale, J]
  grind

/-- Three samples suffice to identify every entry except angular speed. -/
theorem skewFromConservation (a b c d : Rat)
    (h : ∀ v : Plane, dot v (act a b c d v) = 0) :
    a = 0 ∧ d = 0 ∧ b = -c := by
  have hx := h ⟨1, 0⟩
  have hy := h ⟨0, 1⟩
  have hs := h ⟨1, 1⟩
  simp only [dot, act] at hx hy hs
  grind

/-- A linear map respects quarter turns exactly when it is multiplication
by the coordinate pair which is its first column. -/
theorem commutesIff (a b c d : Rat) :
    (∀ v : Plane, act a b c d (J v) = J (act a b c d v)) ↔
    (∀ v : Plane, act a b c d v = mul ⟨a, c⟩ v) := by
  constructor
  · intro h v
    have e := h ⟨1, 0⟩
    simp only [J, act, Plane.mk.injEq] at e
    simp only [act, mul, Plane.mk.injEq]
    grind
  · intro h v
    rw [h (J v), h v]
    simp only [mul, J, Plane.mk.injEq]
    grind

theorem composition (u v w : Plane) :
    mul u (mul v w) = mul (mul u v) w := by
  simp only [mul, Plane.mk.injEq]
  grind

theorem normProduct (u v : Plane) :
    normSq (mul u v) = normSq u * normSq v := by
  simp only [normSq, dot, mul]
  grind

theorem reflectionReverses (v : Plane) :
    mirror (F v) = J (mirror v) := by
  simp [mirror, J, F]

theorem relativePair (u v : Plane) :
    mul (mirror u) v = ⟨dot u v, area u v⟩ := by
  simp only [mirror, mul, dot, area, Plane.mk.injEq]
  grind

theorem commonTurn (r u v : Plane) (h : normSq r = 1) :
    dot (mul r u) (mul r v) = dot u v ∧
    area (mul r u) (mul r v) = area u v := by
  simp only [normSq, dot, area, mul] at *
  grind

/-- The second recombination uses the forward quarter turn F = -J. -/
theorem twoRecombinations (u v : Plane) :
    normSq (add u v) = normSq u + normSq v + 2 * dot u v ∧
    normSq (add u (F v)) = normSq u + normSq v + 2 * area u v := by
  simp only [normSq, dot, area, add, F]
  grind

theorem exampleReadings :
    let u : Plane := ⟨3,4⟩
    let v : Plane := ⟨4,-3⟩
    F u = v ∧ normSq u = 25 ∧ normSq v = 25 ∧
    normSq (add u v) = 50 ∧ normSq (add u (F v)) = 0 := by
  simp only [normSq, dot, add, F]
  grind

end QuarterTurn
