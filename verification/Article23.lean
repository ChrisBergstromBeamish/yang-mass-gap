import Std

/-!
# Finite algebra for The Second Internal Space — Spin and the Weak Interaction

Check with  lean +leanprover/lean4:v4.37.0-rc1 SpinChecks.lean

The group example is SU(2), z = -I. Complex numbers are intended for V.
We quantify over just the algebraic laws used in each lemma. In particular,
noFixed is the absence of nonzero v satisfying v = -v. The calculation does
not construct SU(2), choose a particle representation, or prove a dynamical law.
-/

namespace SpinChecks

section Pullbacks
variable {G V : Type} [Mul G]

/-- For the usual left action take a to be the inverse of the acting element. -/
def left (a : G) (f : G → V) : G → V := fun x => f (a * x)
def right (b : G) (f : G → V) : G → V := fun x => f (x * b)

theorem commute (assoc : ∀ u v w : G, (u * v) * w = u * (v * w))
    (a b : G) (f : G → V) : left a (right b f) = right b (left a f) := by
  funext x
  exact congrArg f (assoc a x b)

theorem diagonalCenter [One G]
    (assoc : ∀ u v w : G, (u * v) * w = u * (v * w))
    (unitR : ∀ x : G, x * 1 = x)
    (z : G) (central : ∀ x, z * x = x * z) (square : z * z = 1)
    (f : G → V) : left z (right z f) = f := by
  funext x
  change f ((z * x) * z) = f x
  rw [central x, assoc x z z, square, unitR]

/-- Right invariance under the centre alone already suffices.
Both actions here are pure pullbacks, with no action on the values. -/
theorem noWeakSinglet [Zero V] [Neg V]
    (noFixed : ∀ v : V, v = -v → v = 0)
    (z : G) (central : ∀ x, z * x = x * z) (f : G → V)
    (odd : ∀ x, f (z * x) = -f x) (singlet : ∀ x, f (x * z) = f x) :
    f = fun _ => 0 := by
  funext x
  apply noFixed
  exact (singlet x).symm.trans ((congrArg f (central x).symm).trans (odd x))

end Pullbacks

/-- Row-major entries of a 2 by 2 matrix, in the order a,b,c,d. -/
structure Entries (V : Type) where
  a : V
  b : V
  c : V
  d : V

section Matrices
variable {V : Type} [Zero V] [Neg V]

/-- Products by the Pauli X and Z matrices written out entry by entry. -/
def xLeft (m : Entries V) : Entries V := ⟨m.c, m.d, m.a, m.b⟩
def xRight (m : Entries V) : Entries V := ⟨m.b, m.a, m.d, m.c⟩
def zLeft (m : Entries V) : Entries V := ⟨m.a, m.b, -m.c, -m.d⟩
def zRight (m : Entries V) : Entries V := ⟨m.a, -m.b, m.c, -m.d⟩

theorem scalarCommutant (noFixed : ∀ v : V, v = -v → v = 0)
    (m : Entries V) (hx : xLeft m = xRight m) (hz : zLeft m = zRight m) :
    m = ⟨m.a, 0, 0, m.a⟩ := by
  cases m with
  | mk a b c d =>
    have hb : b = -b := congrArg Entries.b hz
    have hc : c = -c := (congrArg Entries.c hz).symm
    have hd : d = a := congrArg Entries.b hx
    change Entries.mk a b c d = Entries.mk a 0 0 a
    rw [noFixed b hb, noFixed c hc, hd]

variable [Add V]

/-- Values of tr(Cᵀg) at I, iX, iY, iZ, respectively, with J(v) = iv.
The four scalar evaluation formulas are the starting data. -/
def probes (J : V → V) (m : Entries V) : Entries V :=
  ⟨m.a + m.d, J (m.b + m.c), m.b + -m.c, J (m.a + -m.d)⟩

/-- A trivial kernel for the four evaluations. Over the complex numbers
linearity then identifies all four coefficients uniquely. -/
theorem probeKernel (noFixed : ∀ v : V, v = -v → v = 0)
    (cancel : ∀ u v : V, u + v = 0 → u = -v)
    (negneg : ∀ v : V, - -v = v) (J : V → V) (jker : ∀ v, J v = 0 → v = 0)
    (m : Entries V) (hp : probes J m = ⟨0, 0, 0, 0⟩) : m = ⟨0, 0, 0, 0⟩ := by
  have pair : ∀ u v : V, u + v = 0 → u + -v = 0 → u = 0 ∧ v = 0 := by
    intro u v hsum hdiff
    have heq := (cancel u (-v) hdiff).trans (negneg v)
    have hv := noFixed v (heq.symm.trans (cancel u v hsum))
    exact ⟨heq.trans hv, hv⟩
  cases m with
  | mk a b c d =>
    have had := pair a d (congrArg Entries.a hp) (jker _ (congrArg Entries.d hp))
    have hbc := pair b c (jker _ (congrArg Entries.b hp)) (congrArg Entries.c hp)
    rw [had.1, hbc.1, hbc.2, had.2]

end Matrices

section Alignment
open Lean.Grind Std

/-- Squared modulus for complex conjugation s. -/
def absSq {K : Type} [CommRing K] (s : K → K) (x : K) : K := x * s x

/-- The two-row determinant identity over a commutative ring with involution.
Positivity is unnecessary for the identity. Over ℂ each term on the right
is a nonnegative real squared modulus. -/
theorem alignmentIdentity {K : Type} [CommRing K] (s : K → K)
    (sAdd : ∀ u v, s (u + v) = s u + s v)
    (sSub : ∀ u v, s (u - v) = s u - s v)
    (sMul : ∀ u v, s (u * v) = s u * s v)
    (sInv : ∀ u, s (s u) = u)
    (m : Entries K) (x y : K) :
    (absSq s m.a + absSq s m.b + absSq s m.c + absSq s m.d) *
        (absSq s x + absSq s y) -
        (absSq s (m.a * x + m.b * y) + absSq s (m.c * x + m.d * y)) =
      absSq s (m.a * s y - m.b * s x) + absSq s (m.c * s y - m.d * s x) := by
  simp only [absSq, sAdd, sSub, sMul, sInv]
  grind

/-- For nonnegative weights a and b and positive total source norm 2(a+b),
the retained fraction is at most one half, with equality exactly at b = 0. -/
theorem sourceFraction {R : Type} [Field R] [LE R] [LT R] [LawfulOrderLT R]
    [IsLinearOrder R] [OrderedRing R]
    (a b : R) (ha : 0 ≤ a) (hb : 0 ≤ b) (hn : 0 < a + b) :
    0 ≤ a / (2 * (a + b)) ∧ a / (2 * (a + b)) ≤ 1 / 2 ∧
      (a / (2 * (a + b)) = 1 / 2 ↔ b = 0) := by
  have hd : 0 < 2 * (a + b) := by grind
  have hret : a / (2 * (a + b)) * (2 * (a + b)) = a :=
    Field.div_mul_cancel (by grind)
  have hhalf : (1 / 2 : R) * (2 * (a + b)) = a + b := by
    rw [← Semiring.mul_assoc, Field.div_mul_cancel (by grind), Semiring.one_mul]
  have hlo : 0 ≤ a / (2 * (a + b)) := by
    rw [← Field.IsOrdered.mul_le_mul_iff_of_pos_right hd, Semiring.zero_mul, hret]
    exact ha
  have hhi : a / (2 * (a + b)) ≤ 1 / 2 := by
    rw [← Field.IsOrdered.mul_le_mul_iff_of_pos_right hd, hret, hhalf]
    grind
  refine ⟨hlo, hhi, ?_⟩
  constructor
  · intro heq
    rw [heq, hhalf] at hret
    grind
  · intro heq
    apply Std.le_antisymm hhi
    rw [← Field.IsOrdered.mul_le_mul_iff_of_pos_right hd, hret, hhalf, heq, Semiring.add_zero]
    exact Std.le_refl _

end Alignment

/-- Integer charge labels t = 2 T₃, y = 3 Y, n = 3 Q/e,
in the convention Q/e = T₃ + Y/2. -/
def readout (t y n : Int) : Prop := 2 * n = 3 * t + y

theorem doubletStep (y upper lower : Int)
    (hu : readout 1 y upper) (hl : readout (-1) y lower) :
    upper - lower = 3 := by
  unfold readout at *
  omega

/-- d → u + electron + electron antineutrino and the corresponding
neutron → proton transition. This checks electric charge only. -/
theorem betaCharge (u d electron antiNu : Int)
    (hu : readout 1 1 u) (hd : readout (-1) 1 d)
    (he : readout (-1) (-3) electron) (hn : antiNu = 0) :
    d = u + electron + antiNu ∧
    u + 2 * d = 2 * u + d + electron + antiNu := by
  unfold readout at *
  omega

#print axioms commute
#print axioms diagonalCenter
#print axioms noWeakSinglet
#print axioms scalarCommutant
#print axioms probeKernel
#print axioms alignmentIdentity
#print axioms sourceFraction
#print axioms doubletStep
#print axioms betaCharge

end SpinChecks
