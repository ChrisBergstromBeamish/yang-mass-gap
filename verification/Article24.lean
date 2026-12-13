import Std

/-!
# Finite algebra for The Third Internal Space — Colour and the Strong Interaction

Run  lean +leanprover/lean4:v4.37.0-rc1 -j1 ColourChecks.lean

We work with explicit triples and the algebraic hypotheses stated below.
The scalar ring may be instantiated with the complex numbers, with s acting
as complex conjugation. Complex positivity, normalisations of the singlets,
field dynamics and the interpretation of colour factors remain external.
-/

namespace ColourChecks

open Lean.Grind Std

structure Triple (K : Type) where
  a : K
  b : K
  c : K

section Products
variable {K : Type} [CommRing K]

def starVec (s : K → K) (x : Triple K) : Triple K := ⟨s x.a, s x.b, s x.c⟩

def absSq (s : K → K) (x : K) : K := x * s x

def normSq (s : K → K) (x : Triple K) : K :=
  absSq s x.a + absSq s x.b + absSq s x.c

def dot (x y : Triple K) : K := x.a*y.a + x.b*y.b + x.c*y.c

/-- Bilinear cross product, without conjugation. -/
def cross (x y : Triple K) : Triple K :=
  ⟨x.b*y.c - x.c*y.b, x.c*y.a - x.a*y.c, x.a*y.b - x.b*y.a⟩

def det (x y z : Triple K) : K := dot (cross x y) z

/-- Multiplication by the matrix with columns u, v, w. -/
def act (u v w x : Triple K) : Triple K :=
  ⟨u.a*x.a + v.a*x.b + w.a*x.c, u.b*x.a + v.b*x.b + w.b*x.c,
   u.c*x.a + v.c*x.b + w.c*x.c⟩

theorem determinantAlternates (x y z : Triple K) :
    det y x z = -det x y z ∧ det x z y = -det x y z ∧ det x x z = 0 := by
  simp only [det, cross, dot]
  grind

set_option maxHeartbeats 600000 in
/-- A common rotation of all three columns preserves the trilinear
contraction whenever the acting matrix has determinant one. -/
theorem determinantCovariance (u v w x y z : Triple K) :
    det (act u v w x) (act u v w y) (act u v w z) = det u v w * det x y z := by
  simp only [det, dot, cross, act]
  grind

variable (s : K → K)
    (sAdd : ∀ u v, s (u + v) = s u + s v)
    (sSub : ∀ u v, s (u - v) = s u - s v)
    (sMul : ∀ u v, s (u * v) = s u * s v)
    (sInv : ∀ u, s (s u) = u)
include sAdd sSub sMul sInv

/-- The residual after a rank-one pair overlap is the sum of squared
moduli of the three 2 × 2 minors. -/
theorem pairIdentity (x y : Triple K) :
    normSq s x * normSq s y - absSq s (dot x (starVec s y)) =
      normSq s (cross x y) := by
  simp only [normSq, absSq, dot, cross, starVec, sAdd, sSub, sMul, sInv]
  grind

/-- An exact remainder for the determinant bound, obtained by applying
the pair identity twice. The two terms are nonnegative over ℂ. -/
theorem tripleIdentity (x y z : Triple K) :
    normSq s x * normSq s y * normSq s z - absSq s (det x y z) =
      absSq s (dot x (starVec s y)) * normSq s z +
      normSq s (cross (starVec s (cross x y)) z) := by
  have first := pairIdentity s sAdd sSub sMul sInv x y
  let c := cross x y
  have second := pairIdentity s sAdd sSub sMul sInv (starVec s c) z
  have n : normSq s (starVec s c) = normSq s c := by
    simp only [normSq, absSq, starVec, sInv]
    grind
  have a : absSq s (dot (starVec s c) (starVec s z)) = absSq s (det x y z) := by
    change absSq s (dot (starVec s c) (starVec s z)) = absSq s (dot c z)
    simp only [absSq, dot, starVec, sAdd, sMul, sInv]
    grind
  rw [n, a] at second
  change normSq s x * normSq s y - absSq s (dot x (starVec s y)) = normSq s c at first
  change _ = _ + normSq s (cross (starVec s c) z)
  rw [← second, ← first]
  grind

end Products

/-- Normalised product states have overlap square t, with residual b.
Take N = 3 for a meson and N = 6 for a baryon. -/
theorem separableBound {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R] (t b N : R)
    (ht : 0 ≤ t) (hb : 0 ≤ b) (unit : 1 - t = b) (hN : 0 < N) :
    0 ≤ t / N ∧ t / N ≤ 1 / N ∧ (t / N = 1 / N ↔ b = 0) := by
  have h : t / N * N = t := Field.div_mul_cancel (by grind)
  have h1 : 1 / N * N = 1 := Field.div_mul_cancel (by grind)
  have lo : 0 ≤ t / N := by
    rw [← Field.IsOrdered.mul_le_mul_iff_of_pos_right hN, Semiring.zero_mul, h]
    exact ht
  have hi : t / N ≤ 1 / N := by
    rw [← Field.IsOrdered.mul_le_mul_iff_of_pos_right hN, h, h1]
    grind
  refine ⟨lo, hi, ?_⟩
  constructor
  · intro he
    rw [he, h1] at h
    grind
  · intro he
    apply Std.le_antisymm hi
    rw [← Field.IsOrdered.mul_le_mul_iff_of_pos_right hN, h, h1]
    grind

section Fierz

inductive Colour where
  | r | g | b
  deriving DecidableEq
open Colour

def delta (i j : Colour) : Int := if i = j then 1 else 0
def entry (u v i j : Colour) : Int := delta u i * delta v j
def d3 (i j : Colour) : Int := entry r r i j - entry g g i j
def d8 (i j : Colour) : Int := entry r r i j + entry g g i j - 2 * entry b b i j

/-- The symmetric and imaginary antisymmetric generators on a pair of
colours contribute, after scaling by 12, the following real integer.
Here i² = −1 has already been used for the imaginary unit. -/
def pairTerm (u v i j k l : Colour) : Int :=
  3 * ((entry u v i j + entry v u i j) * (entry u v k l + entry v u k l) -
       (entry u v i j - entry v u i j) * (entry u v k l - entry v u k l))

/-- 12 ∑ₐ Tᵃᵢⱼ Tᵃₖₗ, in the conventional basis Tᵃ = λᵃ/2. The
diagonal terms use T³ = d3/2 and T⁸ = d8/(2√3). -/
def basisSum (i j k l : Colour) : Int :=
  pairTerm r g i j k l + pairTerm r b i j k l + pairTerm g b i j k l +
  3 * d3 i j * d3 k l + d8 i j * d8 k l

/-- The completeness relation for all 81 choices of colour indices,
with the square roots and the imaginary unit eliminated as above. -/
theorem fierz12 (i j k l : Colour) :
    basisSum i j k l = 6 * delta i l * delta j k - 2 * delta i j * delta k l := by
  cases i <;> cases j <;> cases k <;> cases l <;> decide

variable {K : Type} [CommRing K]
abbrev Matrix3 (K : Type) := Colour → Colour → K

def trace3 (M : Matrix3 K) : K := M r r + M g g + M b b
def scalar (x : K) : Matrix3 K := fun i j => if i = j then x else 0

/-- Six times the quark-antiquark exchange map after contraction
of the completeness relation and the minus sign on the antiquark. -/
def sixPair (M : Matrix3 K) : Matrix3 K :=
  fun i j => M i j - 3 * scalar (trace3 M) i j

theorem singletFactor (x : K) : sixPair (scalar x) = scalar (-8*x) := by
  funext i j
  simp only [sixPair, scalar, trace3, ↓reduceIte]
  split <;> grind

theorem octetFactor (M : Matrix3 K) (h : trace3 M = 0) : sixPair M = M := by
  funext i j
  simp only [sixPair, scalar, h]
  split <;> grind

/-- Six times the quark-quark exchange map after contraction. -/
def sixQuarks (M : Matrix3 K) : Matrix3 K :=
  fun i j => 3 * M j i - M i j

attribute [local instance] Ring.intCast

/-- Bilinear contraction of a matrix of scaled integer coefficients. -/
def contract (F : Matrix3 Int) (M : Matrix3 K) : K :=
  Int.cast (F r r) * M r r + Int.cast (F r g) * M r g + Int.cast (F r b) * M r b +
  Int.cast (F g r) * M g r + Int.cast (F g g) * M g g + Int.cast (F g b) * M g b +
  Int.cast (F b r) * M b r + Int.cast (F b g) * M b g + Int.cast (F b b) * M b b

set_option maxHeartbeats 800000 in
/-- Quark-antiquark contraction including the negative transpose, then
quark-quark contraction. The generator sum is scaled by twelve. -/
theorem exchangeContractions (M : Matrix3 K) (i j : Colour) :
    -contract (fun k l => basisSum i k l j) M = 2 * sixPair M i j ∧
    contract (fun k l => basisSum i k j l) M = 2 * sixQuarks M i j := by
  simp only [contract, fierz12, sixQuarks, sixPair, scalar, trace3]
  cases i <;> cases j <;> simp [delta] <;> grind

theorem antiTripletFactor (M : Matrix3 K) (h : ∀ i j, M j i = -M i j) :
    sixQuarks M = fun i j => -4 * M i j := by
  funext i j
  rw [sixQuarks, h i j]
  grind

theorem sextetFactor (M : Matrix3 K) (h : ∀ i j, M j i = M i j) :
    sixQuarks M = fun i j => 2 * M i j := by
  funext i j
  rw [sixQuarks, h i j]
  grind

end Fierz

#print axioms determinantAlternates
#print axioms determinantCovariance
#print axioms pairIdentity
#print axioms tripleIdentity
#print axioms separableBound
#print axioms fierz12
#print axioms singletFactor
#print axioms octetFactor
#print axioms exchangeContractions
#print axioms antiTripletFactor
#print axioms sextetFactor

end ColourChecks
