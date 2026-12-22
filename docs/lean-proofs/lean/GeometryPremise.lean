import Mathlib

/-!
# The Geometry (A1 and A2): the definitions in Lean

Written by a Claude helper for the lead, 18 December 2026. This file writes in Lean the objects of section 0 and of
the items N1a to N12 of `premise_geometry/GEOMETRY_MATH_UNDER_EACH_SENTENCE_v0.4.md`. Each definition and each
theorem carries the number of the item it writes. The mathematics is what carries; every docstring is narrative only.

Nothing is taken as given in this file. A statement of the document that is not proved here is written as
`def Statement_<item> : Prop`: it names the proposition and claims nothing.

## Objects of the mathematics library used, and why they are the document's objects

* E = ℝ × ℝ³ (N1a): the type `ℝ × (Fin 3 → ℝ)`, the type the author's article page writes in Lean
  (`abbrev Event := ℝ × (Fin 3 → ℝ)`, his article page, line 448). The first number is the time t, the other three
  are the place x, y, z. The site's four coordinates (x, y, z, ct) are `siteCoords c`, with values in
  `Fin 4 → ℝ`, that is ℝ⁴.
* SU(n) (section 0, N6a): `Matrix.specialUnitaryGroup (Fin n) ℂ`, the complex n × n matrices A with
  star A * A = 1, A * star A = 1 and det A = 1. For complex matrices `star A` is the conjugate transpose A†, so this
  set is the document's SU(n) = {A : A†A = I, det A = 1}, with the product of matrices.
* U(1) = {u ∈ ℂ : |u| = 1} (section 0): `Circle`, the sphere of radius 1 about 0 in ℂ, with the product of complex
  numbers; the norm of a complex number is its modulus |u|.
* G = SU(2) × SU(3) × U(1) (section 0): the product type `SU2 × SU3 × U1`. The library multiplies its elements
  factor by factor, as the document does, and its identity is (I₂, I₃, 1).
* H = ⟨h₁, h₂⟩ (N9a): `Subgroup.closure {h₁, h₂}`, the least subgroup of G that holds h₁ and h₂.
* G/H and π (N9a): `G ⧸ H`, the library's quotient of G by the relation g ~ g' when g⁻¹ g' ∈ H, that is g' = g h
  for some h ∈ H (`QuotientGroup.leftRel`); its classes are the sets gH. `QuotientGroup.mk` is π.
* A path (section 0): `Path x y`, a continuous map from the unit interval [0, 1] of ℝ with the two given ends. The
  topology of G is the product of the subspace topology of the matrices (entry by entry) and that of the circle;
  on G ⧸ H it is the quotient topology (N9f).
* su(n) and iℝ (section 0): real subspaces (`Submodule ℝ _`) of the complex matrices and of ℂ.

## What is not written here, and why

The library has no smooth structure on `Matrix.specialUnitaryGroup`, so the items that speak of G and G/H as smooth
manifolds are not written: the dimension of E × G/H (N3b, N5b), that G/H is a smooth manifold of dimension 12 and
π a local diffeomorphism (N9f), the diffeomorphism of N9h(c), and 𝔤 as the tangent space of G at e (section 0).
The real dimensions 3, 8 and 1 are stated for the subspaces su(2), su(3) and iℝ (N6a), the route of the document's
own proof of N6a.

## What is proved and what is only stated

Proved: N4b; N9a′ and N9a (the classes of ~ are the points of G/H); N9b (h₁, h₂ ∈ G); N9c (h₁h₂ = h₂h₁,
h₁³ = h₂³ = e, the formula for h₁^a h₂^b for all whole numbers a, b, and h₁^a h₂^b = e exactly when 3 divides a and
b); N9d (the nine elements, their distinctness, |H| = 9, the isomorphism from ℤ/3 × ℤ/3); N9e; N9h (the main
statement); N9i (left multiplication passes to G/H, the action is transitive, H is not normal); N11c (the first
claim); N11d (no h ≠ e needs only one factor, and its form factor by factor); N11e (k³ = e, the order of k ≠ e);
N12. Stated only, as `Statement_` propositions: N5a, N5c, N6a, N9f (the covering part), N9g, N9h(b), N11b(i),
N11c (the second claim), N11d (the list of eight), N11e (joining paths, and the test of the generators).
-/

namespace Premise.Geometry

noncomputable section

/-! ## The events: N1a, N1b, N4a, N4b -/

/-- N1a. The events E = ℝ × ℝ³: one real number of time and three of place. -/
abbrev Event : Type := ℝ × (Fin 3 → ℝ)

/-- N1b. The coordinate of time, t. -/
def coordT (X : Event) : ℝ := X.1

/-- N1b. The first coordinate of place, x. -/
def coordX (X : Event) : ℝ := X.2 0

/-- N1b. The second coordinate of place, y. -/
def coordY (X : Event) : ℝ := X.2 1

/-- N1b. The third coordinate of place, z. -/
def coordZ (X : Event) : ℝ := X.2 2

/-- N4a. The site's four coordinates of an event: X = (x, y, z, s) ∈ ℝ⁴ with s = c t. -/
def siteCoords (c : ℝ) (X : Event) : Fin 4 → ℝ := ![coordX X, coordY X, coordZ X, c * coordT X]

/-- N4b. For every real c ≠ 0 the map (x, y, z, t) ↦ (x, y, z, c t) is one to one and onto ℝ⁴: naming the events
by t or by s = c t names the same set E. -/
theorem N4b (c : ℝ) (hc : c ≠ 0) : Function.Bijective (siteCoords c) := by
  constructor
  · intro X Y hXY
    have h0 : X.2 0 = Y.2 0 := congrFun hXY 0
    have h1 : X.2 1 = Y.2 1 := congrFun hXY 1
    have h2 : X.2 2 = Y.2 2 := congrFun hXY 2
    have h3 : c * X.1 = c * Y.1 := congrFun hXY 3
    refine Prod.ext (mul_left_cancel₀ hc h3) (funext fun i => ?_)
    fin_cases i
    · exact h0
    · exact h1
    · exact h2
  · intro v
    refine ⟨(v 3 / c, ![v 0, v 1, v 2]), ?_⟩
    funext i
    fin_cases i
    all_goals
      first
        | rfl
        | exact mul_div_cancel₀ (v 3) hc

/-- N4a. ℝ⁴, where the site's four coordinates take their values, has real dimension 4. -/
theorem N4a_four : Module.finrank ℝ (Fin 4 → ℝ) = 4 := by
  simp

/-! ## Section 0: G and ζ -/

/-- Section 0. SU(2), the spin factor. -/
abbrev SU2 : Type := ↥(Matrix.specialUnitaryGroup (Fin 2) ℂ)

/-- Section 0. SU(3), the colour factor. -/
abbrev SU3 : Type := ↥(Matrix.specialUnitaryGroup (Fin 3) ℂ)

/-- Section 0. U(1) = {u ∈ ℂ : |u| = 1}, the electric factor. -/
abbrev U1 : Type := Circle

/-- Section 0. G = SU(2) × SU(3) × U(1), in the site's order (spin, colour, electric). An element is g = (S, U, u);
products are taken factor by factor; the identity is e = (I₂, I₃, 1). -/
abbrev G : Type := SU2 × SU3 × U1

/-- Section 0. ζ = exp(2πi/3). -/
def zeta : ℂ := Complex.exp (2 * Real.pi * Complex.I / 3)

/-- Section 0. ζ is a primitive cube root of 1. -/
theorem zeta_isPrimitiveRoot : IsPrimitiveRoot zeta 3 := by
  have h := Complex.isPrimitiveRoot_exp 3 (by norm_num)
  rw [Nat.cast_ofNat] at h
  exact h

/-- Section 0. ζ³ = 1. -/
theorem zeta_pow_three : zeta ^ 3 = 1 := zeta_isPrimitiveRoot.pow_eq_one

/-- Section 0. ζ ≠ 0. -/
theorem zeta_ne_zero : zeta ≠ 0 := zeta_isPrimitiveRoot.ne_zero (by norm_num)

/-- Section 0 and N9b. |ζ| = 1. -/
theorem norm_zeta : ‖zeta‖ = 1 := zeta_isPrimitiveRoot.norm'_eq_one (by norm_num)

/-- Section 0. For every whole number k, positive, negative or 0: ζ^k = 1 exactly when 3 divides k. -/
theorem zeta_zpow_eq_one_iff (k : ℤ) : zeta ^ k = 1 ↔ (3 : ℤ) ∣ k := by
  have h := zeta_isPrimitiveRoot.zpow_eq_one_iff_dvd k
  exact_mod_cast h

/-- Section 0 and N9b. ζ as an element of U(1), since |ζ| = 1. -/
def zetaU1 : U1 := ⟨zeta, mem_sphere_zero_iff_norm.2 norm_zeta⟩

@[simp] theorem coe_zetaU1 : (zetaU1 : ℂ) = zeta := rfl

/-- Section 0. ζ³ = 1 in U(1). -/
theorem zetaU1_pow_three : zetaU1 ^ 3 = 1 := by
  apply Circle.ext
  rw [Circle.coe_pow, coe_zetaU1, Circle.coe_one]
  exact zeta_pow_three

/-- Section 0, in U(1): for every whole number k, ζ^k = 1 exactly when 3 divides k. -/
theorem zetaU1_zpow_eq_one_iff (k : ℤ) : zetaU1 ^ k = 1 ↔ (3 : ℤ) ∣ k := by
  rw [← zeta_zpow_eq_one_iff]
  constructor
  · intro h
    have e := congrArg (fun u : U1 => (u : ℂ)) h
    simpa using e
  · intro h
    apply Circle.ext
    simpa using h

/-! ## The spin factor: diag(u, u⁻¹) for u ∈ U(1) -/

/-- For u ∈ U(1): (star u) u = 1, that is |u|² = 1. -/
theorem star_mul_self_U1 (u : U1) : star (u : ℂ) * (u : ℂ) = 1 := by
  rw [← starRingEnd_apply, ← Circle.coe_inv_eq_conj, ← Circle.coe_mul, inv_mul_cancel, Circle.coe_one]

/-- A diagonal matrix whose diagonal entries lie in U(1) is unitary. -/
theorem diagonal_U1_mem_unitaryGroup {n : Type} [Fintype n] [DecidableEq n] (w : n → U1) :
    Matrix.diagonal (fun i => ((w i : U1) : ℂ)) ∈ Matrix.unitaryGroup n ℂ := by
  rw [Matrix.mem_unitaryGroup_iff', Matrix.star_eq_conjTranspose, Matrix.diagonal_conjTranspose,
    Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
  congr 1
  funext i
  exact star_mul_self_U1 (w i)

/-- N9b, for every u ∈ U(1): diag(u, u⁻¹) ∈ SU(2). -/
theorem spin_mem (u : U1) :
    Matrix.diagonal ![(u : ℂ), (u : ℂ)⁻¹] ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ := by
  rw [Matrix.mem_specialUnitaryGroup_iff]
  refine ⟨?_, ?_⟩
  · rw [Matrix.mem_unitaryGroup_iff', Matrix.star_eq_conjTranspose, Matrix.diagonal_conjTranspose,
      Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]
    congr 1
    funext i
    fin_cases i
    exacts [star_mul_self_U1 u, star_mul_self_U1 u⁻¹]
  · rw [Matrix.det_diagonal, Fin.prod_univ_two]
    simp

/-- The map u ↦ diag(u, u⁻¹) from U(1) to SU(2); it keeps products. The spin factor of h₁ is its value at ζ. -/
def spinOf : U1 →* SU2 where
  toFun u := ⟨Matrix.diagonal ![(u : ℂ), (u : ℂ)⁻¹], spin_mem u⟩
  map_one' := by
    apply Subtype.ext
    show Matrix.diagonal ![((1 : U1) : ℂ), ((1 : U1) : ℂ)⁻¹] = (1 : Matrix (Fin 2) (Fin 2) ℂ)
    rw [Circle.coe_one, inv_one, ← Matrix.diagonal_one]
    congr 1
    funext i
    fin_cases i <;> rfl
  map_mul' := by
    intro u v
    apply Subtype.ext
    show Matrix.diagonal ![((u * v : U1) : ℂ), ((u * v : U1) : ℂ)⁻¹] =
      Matrix.diagonal ![(u : ℂ), (u : ℂ)⁻¹] * Matrix.diagonal ![(v : ℂ), (v : ℂ)⁻¹]
    rw [Matrix.diagonal_mul_diagonal, Circle.coe_mul, mul_inv]
    congr 1
    funext i
    fin_cases i <;> rfl

@[simp] theorem spinOf_val (u : U1) :
    ((spinOf u : SU2) : Matrix (Fin 2) (Fin 2) ℂ) = Matrix.diagonal ![(u : ℂ), (u : ℂ)⁻¹] := rfl

/-- u ↦ diag(u, u⁻¹) is one to one. -/
theorem spinOf_injective : Function.Injective spinOf := by
  intro u v huv
  have e := congrArg (fun s : SU2 => (s : Matrix (Fin 2) (Fin 2) ℂ) 0 0) huv
  apply Circle.ext
  simpa using e

theorem spinOf_eq_one_iff (u : U1) : spinOf u = 1 ↔ u = 1 := by
  rw [← map_one spinOf]
  exact spinOf_injective.eq_iff

/-! ## The colour factor: u I₃ for u ∈ U(1) with u³ = 1 -/

/-- The cube roots of 1 in U(1). -/
def cubeRoots : Subgroup U1 where
  carrier := {u | u ^ 3 = 1}
  mul_mem' := by
    intro a b ha hb
    have ha' : a ^ 3 = 1 := ha
    have hb' : b ^ 3 = 1 := hb
    show (a * b) ^ 3 = 1
    rw [mul_pow, ha', hb', one_mul]
  one_mem' := by
    show (1 : U1) ^ 3 = 1
    exact one_pow 3
  inv_mem' := by
    intro a ha
    have ha' : a ^ 3 = 1 := ha
    show a⁻¹ ^ 3 = 1
    rw [inv_pow, ha', inv_one]

theorem mem_cubeRoots (u : U1) : u ∈ cubeRoots ↔ u ^ 3 = 1 := Iff.rfl

/-- ζ as a cube root of 1 in U(1). -/
def zeta3 : cubeRoots := ⟨zetaU1, (mem_cubeRoots _).2 zetaU1_pow_three⟩

@[simp] theorem coe_zeta3 : (zeta3 : U1) = zetaU1 := rfl

theorem zeta3_pow_three : zeta3 ^ 3 = 1 := Subtype.ext zetaU1_pow_three

theorem zeta3_zpow_eq_one_iff (k : ℤ) : zeta3 ^ k = 1 ↔ (3 : ℤ) ∣ k := by
  rw [← zetaU1_zpow_eq_one_iff]
  constructor
  · intro h
    have e := congrArg Subtype.val h
    simpa using e
  · intro h
    apply Subtype.ext
    simpa using h

/-- N9b, for every cube root u of 1 in U(1): u I₃ ∈ SU(3). -/
theorem colour_mem (w : cubeRoots) :
    ((w : U1) : ℂ) • (1 : Matrix (Fin 3) (Fin 3) ℂ) ∈ Matrix.specialUnitaryGroup (Fin 3) ℂ := by
  have hw : ((w : U1) : ℂ) ^ 3 = 1 := by
    have hw' : (w : U1) ^ 3 = 1 := (mem_cubeRoots _).1 w.2
    rw [← Circle.coe_pow, hw', Circle.coe_one]
  rw [Matrix.smul_one_eq_diagonal, Matrix.mem_specialUnitaryGroup_iff]
  refine ⟨diagonal_U1_mem_unitaryGroup (fun _ => (w : U1)), ?_⟩
  simp only [Matrix.det_diagonal, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  exact hw

/-- The map u ↦ u I₃ from the cube roots of 1 in U(1) to SU(3); it keeps products. The colour factor of h₁ and of
h₂ is its value at ζ. -/
def colourOf : cubeRoots →* SU3 where
  toFun w := ⟨((w : U1) : ℂ) • (1 : Matrix (Fin 3) (Fin 3) ℂ), colour_mem w⟩
  map_one' := by
    apply Subtype.ext
    show (((1 : cubeRoots) : U1) : ℂ) • (1 : Matrix (Fin 3) (Fin 3) ℂ) = (1 : Matrix (Fin 3) (Fin 3) ℂ)
    rw [OneMemClass.coe_one, Circle.coe_one, one_smul]
  map_mul' := by
    intro v w
    apply Subtype.ext
    show (((v * w : cubeRoots) : U1) : ℂ) • (1 : Matrix (Fin 3) (Fin 3) ℂ) =
      ((((v : U1) : ℂ) • (1 : Matrix (Fin 3) (Fin 3) ℂ)) * (((w : U1) : ℂ) • (1 : Matrix (Fin 3) (Fin 3) ℂ)))
    rw [MulMemClass.coe_mul, Circle.coe_mul]
    simp only [Matrix.smul_one_eq_diagonal, Matrix.diagonal_mul_diagonal]

@[simp] theorem colourOf_val (w : cubeRoots) :
    ((colourOf w : SU3) : Matrix (Fin 3) (Fin 3) ℂ) = ((w : U1) : ℂ) • (1 : Matrix (Fin 3) (Fin 3) ℂ) := rfl

/-- u ↦ u I₃ is one to one. -/
theorem colourOf_injective : Function.Injective colourOf := by
  intro v w hvw
  have e := congrArg (fun s : SU3 => (s : Matrix (Fin 3) (Fin 3) ℂ) 0 0) hvw
  apply Subtype.ext
  apply Circle.ext
  simpa using e

theorem colourOf_eq_one_iff (w : cubeRoots) : colourOf w = 1 ↔ w = 1 := by
  rw [← map_one colourOf]
  exact colourOf_injective.eq_iff

/-! ## N9a, N9b: h₁ and h₂ -/

/-- N9b. diag(ζ, ζ⁻¹) ∈ SU(2). -/
theorem N9b_spin : Matrix.diagonal ![zeta, zeta⁻¹] ∈ Matrix.specialUnitaryGroup (Fin 2) ℂ :=
  spin_mem zetaU1

/-- N9b. ζ I₃ ∈ SU(3). -/
theorem N9b_colour : zeta • (1 : Matrix (Fin 3) (Fin 3) ℂ) ∈ Matrix.specialUnitaryGroup (Fin 3) ℂ :=
  colour_mem zeta3

/-- N9b. ζ ∈ U(1): |ζ| = 1. -/
theorem N9b_U1 : ‖zeta‖ = 1 := norm_zeta

/-- N9a, N9b. h₁ = (diag(ζ, ζ⁻¹), ζ I₃, 1) ∈ G. -/
def h₁ : G :=
  (⟨Matrix.diagonal ![zeta, zeta⁻¹], N9b_spin⟩, ⟨zeta • (1 : Matrix (Fin 3) (Fin 3) ℂ), N9b_colour⟩, 1)

/-- N9a, N9b. h₂ = (I₂, ζ I₃, ζ) ∈ G. -/
def h₂ : G := (1, ⟨zeta • (1 : Matrix (Fin 3) (Fin 3) ℂ), N9b_colour⟩, zetaU1)

theorem h₁_spin : h₁.1 = spinOf zetaU1 := rfl

theorem h₁_colour : h₁.2.1 = colourOf zeta3 := rfl

theorem h₁_electric : h₁.2.2 = 1 := rfl

theorem h₂_spin : h₂.1 = 1 := rfl

theorem h₂_colour : h₂.2.1 = colourOf zeta3 := rfl

theorem h₂_electric : h₂.2.2 = zetaU1 := rfl

/-! ## N9c -/

/-- N9c. h₁ h₂ = h₂ h₁. -/
theorem N9c_comm : h₁ * h₂ = h₂ * h₁ := by
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · show h₁.1 * h₂.1 = h₂.1 * h₁.1
    rw [h₂_spin, mul_one, one_mul]
  · show h₁.2.1 * h₂.2.1 = h₂.2.1 * h₁.2.1
    rw [h₁_colour, h₂_colour]
  · show h₁.2.2 * h₂.2.2 = h₂.2.2 * h₁.2.2
    exact mul_comm _ _

/-- N9c. h₁³ = e. -/
theorem N9c_h₁_cube : h₁ ^ 3 = 1 := by
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · show h₁.1 ^ 3 = 1
    rw [h₁_spin, ← map_pow, zetaU1_pow_three, map_one]
  · show h₁.2.1 ^ 3 = 1
    rw [h₁_colour, ← map_pow, zeta3_pow_three, map_one]
  · show h₁.2.2 ^ 3 = 1
    rw [h₁_electric, one_pow]

/-- N9c. h₂³ = e. -/
theorem N9c_h₂_cube : h₂ ^ 3 = 1 := by
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · show h₂.1 ^ 3 = 1
    rw [h₂_spin, one_pow]
  · show h₂.2.1 ^ 3 = 1
    rw [h₂_colour, ← map_pow, zeta3_pow_three, map_one]
  · show h₂.2.2 ^ 3 = 1
    rw [h₂_electric, zetaU1_pow_three]

/-- N9c, the spin factor of h₁^a h₂^b, for all whole numbers a, b. -/
theorem spin_pows (a b : ℤ) : (h₁ ^ a * h₂ ^ b).1 = spinOf (zetaU1 ^ a) := by
  show h₁.1 ^ a * h₂.1 ^ b = spinOf (zetaU1 ^ a)
  rw [h₁_spin, h₂_spin, one_zpow, mul_one, map_zpow]

/-- N9c, the colour factor of h₁^a h₂^b, for all whole numbers a, b. -/
theorem colour_pows (a b : ℤ) : (h₁ ^ a * h₂ ^ b).2.1 = colourOf (zeta3 ^ (a + b)) := by
  show h₁.2.1 ^ a * h₂.2.1 ^ b = colourOf (zeta3 ^ (a + b))
  rw [h₁_colour, h₂_colour, zpow_add, map_mul, map_zpow, map_zpow]

/-- N9c, the electric factor of h₁^a h₂^b, for all whole numbers a, b. -/
theorem electric_pows (a b : ℤ) : (h₁ ^ a * h₂ ^ b).2.2 = zetaU1 ^ b := by
  show h₁.2.2 ^ a * h₂.2.2 ^ b = zetaU1 ^ b
  rw [h₁_electric, h₂_electric, one_zpow, one_mul]

/-- N9c. For all whole numbers a, b, positive, negative or 0:
h₁^a h₂^b = (diag(ζ^a, ζ^{−a}), ζ^{a+b} I₃, ζ^b). -/
theorem N9c_formula (a b : ℤ) :
    ((h₁ ^ a * h₂ ^ b).1 : Matrix (Fin 2) (Fin 2) ℂ) = Matrix.diagonal ![zeta ^ a, zeta ^ (-a)] ∧
    ((h₁ ^ a * h₂ ^ b).2.1 : Matrix (Fin 3) (Fin 3) ℂ) = zeta ^ (a + b) • (1 : Matrix (Fin 3) (Fin 3) ℂ) ∧
    ((h₁ ^ a * h₂ ^ b).2.2 : ℂ) = zeta ^ b := by
  refine ⟨?_, ?_, ?_⟩
  · rw [spin_pows, spinOf_val, Circle.coe_zpow, coe_zetaU1, zpow_neg]
  · rw [colour_pows, colourOf_val, SubgroupClass.coe_zpow, coe_zeta3, Circle.coe_zpow, coe_zetaU1]
  · rw [electric_pows, Circle.coe_zpow, coe_zetaU1]

/-- N9c, factor by factor: the spin factor of h₁^a h₂^b is I₂ exactly when 3 divides a. -/
theorem spin_pows_eq_one_iff (a b : ℤ) : (h₁ ^ a * h₂ ^ b).1 = 1 ↔ (3 : ℤ) ∣ a := by
  rw [spin_pows, spinOf_eq_one_iff, zetaU1_zpow_eq_one_iff]

/-- N9c, factor by factor: the colour factor of h₁^a h₂^b is I₃ exactly when 3 divides a + b. -/
theorem colour_pows_eq_one_iff (a b : ℤ) : (h₁ ^ a * h₂ ^ b).2.1 = 1 ↔ (3 : ℤ) ∣ (a + b) := by
  rw [colour_pows, colourOf_eq_one_iff, zeta3_zpow_eq_one_iff]

/-- N9c, factor by factor: the electric factor of h₁^a h₂^b is 1 exactly when 3 divides b. -/
theorem electric_pows_eq_one_iff (a b : ℤ) : (h₁ ^ a * h₂ ^ b).2.2 = 1 ↔ (3 : ℤ) ∣ b := by
  rw [electric_pows, zetaU1_zpow_eq_one_iff]

/-- N9c with section 0: for all whole numbers a, b, h₁^a h₂^b = e exactly when 3 divides a and 3 divides b. -/
theorem N9c_prod_eq_one_iff (a b : ℤ) : h₁ ^ a * h₂ ^ b = 1 ↔ (3 : ℤ) ∣ a ∧ (3 : ℤ) ∣ b := by
  constructor
  · intro h
    have e1 : (h₁ ^ a * h₂ ^ b).1 = 1 := congrArg Prod.fst h
    have e3 : (h₁ ^ a * h₂ ^ b).2.2 = 1 := congrArg (fun x : G => x.2.2) h
    exact ⟨(spin_pows_eq_one_iff a b).1 e1, (electric_pows_eq_one_iff a b).1 e3⟩
  · rintro ⟨ha, hb⟩
    exact Prod.ext ((spin_pows_eq_one_iff a b).2 ha)
      (Prod.ext ((colour_pows_eq_one_iff a b).2 (dvd_add ha hb)) ((electric_pows_eq_one_iff a b).2 hb))

/-! ## N9a, N9d: the subgroup H -/

/-- N9a. H = ⟨h₁, h₂⟩, the subgroup of G that h₁ and h₂ generate. -/
def H : Subgroup G := Subgroup.closure {h₁, h₂}

theorem h₁_mem_H : h₁ ∈ H := Subgroup.subset_closure (Set.mem_insert h₁ {h₂})

theorem h₂_mem_H : h₂ ∈ H := Subgroup.subset_closure (Set.mem_insert_of_mem h₁ (Set.mem_singleton h₂))

/-- N9c, N9d: products of powers multiply exponent by exponent, since h₁ h₂ = h₂ h₁. -/
theorem pows_mul (a b c d : ℤ) : h₁ ^ a * h₂ ^ b * (h₁ ^ c * h₂ ^ d) = h₁ ^ (a + c) * h₂ ^ (b + d) := by
  have hc : Commute h₁ h₂ := N9c_comm
  rw [zpow_add, zpow_add]
  calc h₁ ^ a * h₂ ^ b * (h₁ ^ c * h₂ ^ d) = h₁ ^ a * (h₂ ^ b * h₁ ^ c) * h₂ ^ d := by
        simp only [mul_assoc]
    _ = h₁ ^ a * (h₁ ^ c * h₂ ^ b) * h₂ ^ d := by rw [← (hc.zpow_zpow c b).eq]
    _ = h₁ ^ a * h₁ ^ c * (h₂ ^ b * h₂ ^ d) := by simp only [mul_assoc]

/-- N9c, N9d: the inverse of a product of powers. -/
theorem pows_inv (a b : ℤ) : (h₁ ^ a * h₂ ^ b)⁻¹ = h₁ ^ (-a) * h₂ ^ (-b) := by
  have hc : Commute h₁ h₂ := N9c_comm
  rw [mul_inv_rev, ← zpow_neg, ← zpow_neg]
  exact (hc.zpow_zpow (-a) (-b)).eq.symm

/-- N9d, first step of its proof: the subgroup generated by h₁ and h₂ is {h₁^a h₂^b : a, b whole numbers}. -/
theorem mem_H_iff_int (g : G) : g ∈ H ↔ ∃ a b : ℤ, g = h₁ ^ a * h₂ ^ b := by
  constructor
  · intro hg
    have hg' : g ∈ Subgroup.closure ({h₁, h₂} : Set G) := hg
    refine Subgroup.closure_induction (p := fun x _ => ∃ a b : ℤ, x = h₁ ^ a * h₂ ^ b) ?_ ?_ ?_ ?_ hg'
    · intro x hx
      rcases hx with rfl | rfl
      · exact ⟨1, 0, by simp⟩
      · exact ⟨0, 1, by simp⟩
    · exact ⟨0, 0, by simp⟩
    · rintro x y _ _ ⟨a, b, rfl⟩ ⟨c, d, rfl⟩
      exact ⟨a + c, b + d, pows_mul a b c d⟩
    · rintro x _ ⟨a, b, rfl⟩
      exact ⟨-a, -b, pows_inv a b⟩
  · rintro ⟨a, b, rfl⟩
    exact mul_mem (zpow_mem h₁_mem_H a) (zpow_mem h₂_mem_H b)

/-- In any group, an element x with x³ = 1 has x^a = x^k for some k ∈ {0, 1, 2}, for every whole number a. -/
theorem zpow_eq_pow_lt3 {K : Type*} [Group K] (x : K) (hx : x ^ 3 = 1) (a : ℤ) :
    ∃ k : ℕ, k < 3 ∧ x ^ a = x ^ k := by
  have h3 : x ^ (3 : ℤ) = 1 := by
    exact_mod_cast hx
  have key : x ^ a = x ^ (a % 3) := zpow_eq_zpow_emod a h3
  have hr : a % 3 = 0 ∨ a % 3 = 1 ∨ a % 3 = 2 := by omega
  rcases hr with hr | hr | hr
  · exact ⟨0, by norm_num, by rw [key, hr, zpow_zero, pow_zero]⟩
  · exact ⟨1, by norm_num, by rw [key, hr, zpow_one, pow_one]⟩
  · exact ⟨2, by norm_num, by rw [key, hr, zpow_two, pow_two]⟩

/-- N9d. H = {h₁^a h₂^b : a, b ∈ {0, 1, 2}}. -/
theorem N9d_set (g : G) : g ∈ H ↔ ∃ a b : ℕ, a < 3 ∧ b < 3 ∧ g = h₁ ^ a * h₂ ^ b := by
  rw [mem_H_iff_int]
  constructor
  · rintro ⟨a, b, rfl⟩
    obtain ⟨a', ha', ea⟩ := zpow_eq_pow_lt3 h₁ N9c_h₁_cube a
    obtain ⟨b', hb', eb⟩ := zpow_eq_pow_lt3 h₂ N9c_h₂_cube b
    exact ⟨a', b', ha', hb', by rw [ea, eb]⟩
  · rintro ⟨a, b, _, _, rfl⟩
    exact ⟨a, b, by simp⟩

/-- N9d, as an equality of sets. -/
theorem N9d_set_eq : (H : Set G) = {g | ∃ a b : ℕ, a < 3 ∧ b < 3 ∧ g = h₁ ^ a * h₂ ^ b} :=
  Set.ext fun g => N9d_set g

/-- N9d. The nine elements h₁^a h₂^b, a, b ∈ {0, 1, 2}, are distinct. -/
theorem N9d_distinct {a b a' b' : ℕ} (ha : a < 3) (hb : b < 3) (ha' : a' < 3) (hb' : b' < 3)
    (h : h₁ ^ a * h₂ ^ b = h₁ ^ a' * h₂ ^ b') : a = a' ∧ b = b' := by
  have hz : h₁ ^ (a : ℤ) * h₂ ^ (b : ℤ) = h₁ ^ (a' : ℤ) * h₂ ^ (b' : ℤ) := by
    simpa only [zpow_natCast] using h
  have s1 : (h₁ ^ (a : ℤ) * h₂ ^ (b : ℤ)).1 = (h₁ ^ (a' : ℤ) * h₂ ^ (b' : ℤ)).1 := by rw [hz]
  have s3 : (h₁ ^ (a : ℤ) * h₂ ^ (b : ℤ)).2.2 = (h₁ ^ (a' : ℤ) * h₂ ^ (b' : ℤ)).2.2 := by rw [hz]
  rw [spin_pows, spin_pows] at s1
  rw [electric_pows, electric_pows] at s3
  have f1 : zeta ^ a = zeta ^ a' := by
    have := congrArg (fun u : U1 => (u : ℂ)) (spinOf_injective s1)
    simpa using this
  have f2 : zeta ^ b = zeta ^ b' := by
    have := congrArg (fun u : U1 => (u : ℂ)) s3
    simpa using this
  exact ⟨zeta_isPrimitiveRoot.pow_inj ha ha' f1, zeta_isPrimitiveRoot.pow_inj hb hb' f2⟩

/-- The map (a, b) ↦ h₁^a h₂^b from {0, 1, 2} × {0, 1, 2} to H. -/
def nineMap (p : Fin 3 × Fin 3) : H :=
  ⟨h₁ ^ (p.1 : ℕ) * h₂ ^ (p.2 : ℕ), (N9d_set _).2 ⟨(p.1 : ℕ), (p.2 : ℕ), p.1.isLt, p.2.isLt, rfl⟩⟩

theorem nineMap_bijective : Function.Bijective nineMap := by
  constructor
  · rintro ⟨a, b⟩ ⟨a', b'⟩ hab
    have e : h₁ ^ (a : ℕ) * h₂ ^ (b : ℕ) = h₁ ^ (a' : ℕ) * h₂ ^ (b' : ℕ) := congrArg Subtype.val hab
    obtain ⟨ea, eb⟩ := N9d_distinct a.isLt b.isLt a'.isLt b'.isLt e
    exact Prod.ext (Fin.ext ea) (Fin.ext eb)
  · rintro ⟨g, hg⟩
    obtain ⟨a, b, ha, hb, rfl⟩ := (N9d_set g).1 hg
    exact ⟨(⟨a, ha⟩, ⟨b, hb⟩), rfl⟩

/-- N9d. H has exactly nine elements. -/
theorem N9d_card : Nat.card H = 9 := by
  rw [← Nat.card_eq_of_bijective nineMap nineMap_bijective]
  simp

/-- N9d: for all whole numbers, h₁^a h₂^b = h₁^a' h₂^b' exactly when 3 divides a − a' and b − b'. -/
theorem N9d_eq_iff (a b a' b' : ℤ) :
    h₁ ^ a * h₂ ^ b = h₁ ^ a' * h₂ ^ b' ↔ (3 : ℤ) ∣ (a - a') ∧ (3 : ℤ) ∣ (b - b') := by
  rw [← mul_inv_eq_one, pows_inv, pows_mul, N9c_prod_eq_one_iff, sub_eq_add_neg, sub_eq_add_neg]

/-- N9d. The map (a mod 3, b mod 3) ↦ h₁^a h₂^b is an isomorphism from ℤ/3 × ℤ/3 onto H. -/
def Statement_N9d_iso : Prop :=
  ∃ e : Multiplicative (ZMod 3 × ZMod 3) ≃* H,
    ∀ a b : ℤ, ((e (Multiplicative.ofAdd ((a : ZMod 3), (b : ZMod 3))) : H) : G) = h₁ ^ a * h₂ ^ b

/-- The map of N9d: x = (a mod 3, b mod 3) ↦ h₁^a h₂^b, a and b taken in {0, 1, 2}. -/
def isoMap (x : Multiplicative (ZMod 3 × ZMod 3)) : H :=
  ⟨h₁ ^ ((Multiplicative.toAdd x).1.val : ℤ) * h₂ ^ ((Multiplicative.toAdd x).2.val : ℤ),
    (mem_H_iff_int _).2 ⟨_, _, rfl⟩⟩

theorem isoMap_intCast (a b : ℤ) :
    ((isoMap (Multiplicative.ofAdd ((a : ZMod 3), (b : ZMod 3))) : H) : G) = h₁ ^ a * h₂ ^ b := by
  show h₁ ^ (((a : ZMod 3)).val : ℤ) * h₂ ^ (((b : ZMod 3)).val : ℤ) = h₁ ^ a * h₂ ^ b
  rw [N9d_eq_iff, ZMod.val_intCast, ZMod.val_intCast]
  constructor <;> omega

/-- The map of N9d keeps products. -/
def isoHom : Multiplicative (ZMod 3 × ZMod 3) →* H where
  toFun := isoMap
  map_one' := by
    apply Subtype.ext
    show h₁ ^ (((0 : ZMod 3)).val : ℤ) * h₂ ^ (((0 : ZMod 3)).val : ℤ) = 1
    simp
  map_mul' := by
    intro x y
    apply Subtype.ext
    show h₁ ^ (((Multiplicative.toAdd x).1 + (Multiplicative.toAdd y).1).val : ℤ) *
        h₂ ^ (((Multiplicative.toAdd x).2 + (Multiplicative.toAdd y).2).val : ℤ) =
      h₁ ^ ((Multiplicative.toAdd x).1.val : ℤ) * h₂ ^ ((Multiplicative.toAdd x).2.val : ℤ) *
        (h₁ ^ ((Multiplicative.toAdd y).1.val : ℤ) * h₂ ^ ((Multiplicative.toAdd y).2.val : ℤ))
    rw [pows_mul, N9d_eq_iff, ZMod.val_add, ZMod.val_add]
    push_cast
    constructor <;> omega

theorem isoMap_injective : Function.Injective isoMap := by
  intro x y hxy
  have e : h₁ ^ ((Multiplicative.toAdd x).1.val : ℤ) * h₂ ^ ((Multiplicative.toAdd x).2.val : ℤ) =
      h₁ ^ ((Multiplicative.toAdd y).1.val : ℤ) * h₂ ^ ((Multiplicative.toAdd y).2.val : ℤ) :=
    congrArg Subtype.val hxy
  rw [N9d_eq_iff] at e
  have hx1 := ZMod.val_lt (Multiplicative.toAdd x).1
  have hx2 := ZMod.val_lt (Multiplicative.toAdd x).2
  have hy1 := ZMod.val_lt (Multiplicative.toAdd y).1
  have hy2 := ZMod.val_lt (Multiplicative.toAdd y).2
  have e1 : (Multiplicative.toAdd x).1.val = (Multiplicative.toAdd y).1.val := by omega
  have e2 : (Multiplicative.toAdd x).2.val = (Multiplicative.toAdd y).2.val := by omega
  apply Multiplicative.toAdd.injective
  exact Prod.ext (ZMod.val_injective 3 e1) (ZMod.val_injective 3 e2)

theorem isoMap_surjective : Function.Surjective isoMap := by
  rintro ⟨g, hg⟩
  obtain ⟨a, b, rfl⟩ := (mem_H_iff_int g).1 hg
  exact ⟨Multiplicative.ofAdd ((a : ZMod 3), (b : ZMod 3)), Subtype.ext (isoMap_intCast a b)⟩

/-- N9d. The isomorphism from ℤ/3 × ℤ/3 onto H. -/
theorem N9d_iso : Statement_N9d_iso :=
  ⟨MulEquiv.ofBijective isoHom ⟨isoMap_injective, isoMap_surjective⟩, fun a b => isoMap_intCast a b⟩

/-! ## N9a, N3a, N7: the internal space G/H, the map π and the Geometry -/

/-- N9a. The internal space G/H: the classes gH = {gh : h ∈ H}. -/
abbrev InternalSpace : Type := G ⧸ H

/-- N9a. π : G → G/H, π(g) = gH. -/
def proj (g : G) : InternalSpace := QuotientGroup.mk g

/-- N3a, N7. The Geometry E × G/H: its points are the pairs (X, ξ) of an event and an internal point; over every
event the internal space is the one set G/H. -/
abbrev TheGeometry : Type := Event × InternalSpace

/-- N9a. The identification: g ~ g' when g' = g h for some h ∈ H. -/
def Identified (g g' : G) : Prop := ∃ h ∈ H, g' = g * h

/-- N9a′. ~ is an equivalence relation. -/
theorem N9a'_equivalence : Equivalence Identified := by
  refine ⟨fun g => ⟨1, one_mem H, (mul_one g).symm⟩, ?_, ?_⟩
  · rintro g g' ⟨h, hh, rfl⟩
    exact ⟨h⁻¹, inv_mem hh, by rw [mul_inv_cancel_right]⟩
  · rintro g g' g'' ⟨h, hh, rfl⟩ ⟨h', hh', rfl⟩
    exact ⟨h * h', mul_mem hh hh', by rw [mul_assoc]⟩

/-- N9a. The classes of ~ are the points of G/H: π(g) = π(g') exactly when g ~ g'. -/
theorem N9a_classes (g g' : G) : proj g = proj g' ↔ Identified g g' := by
  unfold proj Identified
  rw [QuotientGroup.eq]
  constructor
  · intro h
    exact ⟨g⁻¹ * g', h, by rw [mul_inv_cancel_left]⟩
  · rintro ⟨h, hh, rfl⟩
    rwa [inv_mul_cancel_left]

/-- N9a. Every point of G/H is π(g) for some g ∈ G. -/
theorem proj_surjective : Function.Surjective proj := QuotientGroup.mk_surjective

/-! ## N9e -/

/-- N9e. H acts on G by g ↦ g h without fixed points: g h = g gives h = e. -/
theorem N9e_free (g h : G) (hgh : g * h = g) : h = 1 := mul_eq_left.mp hgh

/-- N9e. Every point π(g) of G/H has exactly nine representatives. -/
theorem N9e_nine (g : G) : Nat.card {g' : G // proj g' = proj g} = 9 := by
  rw [← N9d_card]
  symm
  apply Nat.card_congr
  exact
    { toFun := fun h => ⟨g * h, QuotientGroup.mk_mul_of_mem g h.2⟩
      invFun := fun g' => ⟨g⁻¹ * g', QuotientGroup.eq.1 g'.2.symm⟩
      left_inv := fun h => Subtype.ext (inv_mul_cancel_left g h)
      right_inv := fun g' => Subtype.ext (mul_inv_cancel_left g g') }

/-! ## N9f, N9g: stated -/

/-- N9f, the part about coverings: π is a covering map. (That G/H is a smooth manifold of dimension 12 and π a
local diffeomorphism is not written: the library has no smooth structure on SU(n).) -/
def Statement_N9f : Prop := IsCoveringMap proj

/-- N9g. G/H is compact and connected. -/
def Statement_N9g : Prop := CompactSpace InternalSpace ∧ ConnectedSpace InternalSpace

/-! ## N9h -/

/-- N9h. There are no subgroups H_S ⊂ SU(2), H_C ⊂ SU(3), H_U ⊂ U(1) with H = H_S × H_C × H_U. -/
theorem N9h :
    ¬ ∃ (HS : Subgroup SU2) (HC : Subgroup SU3) (HU : Subgroup U1), H = HS.prod (HC.prod HU) := by
  rintro ⟨HS, HC, HU, hH⟩
  have h1 : h₁ ∈ HS.prod (HC.prod HU) := by
    rw [← hH]
    exact h₁_mem_H
  have hS : h₁.1 ∈ HS := (Subgroup.mem_prod.1 h1).1
  have hx : ((h₁.1, 1, 1) : G) ∈ H := by
    rw [hH]
    exact Subgroup.mem_prod.2 ⟨hS, Subgroup.mem_prod.2 ⟨one_mem HC, one_mem HU⟩⟩
  obtain ⟨a, b, hab⟩ := (mem_H_iff_int _).1 hx
  have c0 := congrArg Prod.fst hab
  rw [spin_pows] at c0
  have c1 : spinOf zetaU1 = spinOf (zetaU1 ^ a) := c0
  have c2 : (1 : SU3) = (h₁ ^ a * h₂ ^ b).2.1 := congrArg (fun x : G => x.2.1) hab
  have c3 : (1 : U1) = (h₁ ^ a * h₂ ^ b).2.2 := congrArg (fun x : G => x.2.2) hab
  have d3 : (3 : ℤ) ∣ b := (electric_pows_eq_one_iff a b).1 c3.symm
  have d2 : (3 : ℤ) ∣ (a + b) := (colour_pows_eq_one_iff a b).1 c2.symm
  have d1 : (3 : ℤ) ∣ (a - 1) := by
    have e : zetaU1 ^ a = zetaU1 := (spinOf_injective c1).symm
    rw [← zetaU1_zpow_eq_one_iff, zpow_sub_one, e, mul_inv_cancel]
  omega

/-- N9h(b). For no subgroups H_S, H_C, H_U is there a one-to-one map f from G/H into
(SU(2)/H_S) × (SU(3)/H_C) × (U(1)/H_U) with f(k·ξ) = k·f(ξ) for every k ∈ G. -/
def Statement_N9h_b : Prop :=
  ∀ (HS : Subgroup SU2) (HC : Subgroup SU3) (HU : Subgroup U1)
    (f : InternalSpace → (SU2 ⧸ HS) × (SU3 ⧸ HC) × (U1 ⧸ HU)),
    Function.Injective f →
      ¬ ∀ (k : G) (ξ : InternalSpace), f (k • ξ) = (k.1 • (f ξ).1, k.2.1 • (f ξ).2.1, k.2.2 • (f ξ).2.2)

/-! ## N9i -/

/-- N9i. Left multiplication passes to G/H: π(g) = π(g') gives π(k g) = π(k g'), for every k ∈ G. -/
theorem N9i_left (k g g' : G) (h : proj g = proj g') : proj (k * g) = proj (k * g') := by
  unfold proj at *
  rw [QuotientGroup.eq] at h ⊢
  rwa [mul_inv_rev, mul_assoc, inv_mul_cancel_left]

/-- N9i. The library's left action of G on G/H is k·π(g) = π(k g). -/
theorem N9i_action (k g : G) : (k • proj g : InternalSpace) = proj (k * g) := rfl

/-- N9i. The action is transitive: π(g) = g·π(e). -/
theorem N9i_transitive (g : G) : proj g = g • proj (1 : G) := by
  rw [N9i_action, mul_one]

/-- The element iσ₂ = [[0, 1], [−1, 0]] of SU(2), used in N9i. -/
def iSigma2 : SU2 :=
  ⟨Matrix.of ![![0, 1], ![-1, 0]], by
    rw [Matrix.mem_specialUnitaryGroup_iff, Matrix.mem_unitaryGroup_iff']
    refine ⟨?_, ?_⟩
    · ext i j
      fin_cases i <;> fin_cases j <;>
        simp [Matrix.mul_apply, Fin.sum_univ_two, Matrix.star_eq_conjTranspose]
    · simp [Matrix.det_fin_two]⟩

/-- The element k = (iσ₂, I₃, 1) of G, used in N9i. -/
def kSigma : G := (iSigma2, 1, 1)

/-- N9i. H is not a normal subgroup of G. -/
theorem N9i_not_normal : ¬ H.Normal := by
  intro hn
  have hmem : kSigma * h₁ * kSigma⁻¹ ∈ H := hn.conj_mem h₁ h₁_mem_H kSigma
  obtain ⟨a, b, hab⟩ := (mem_H_iff_int _).1 hmem
  have e3 : (kSigma * h₁ * kSigma⁻¹).2.2 = 1 := by
    show (1 : U1) * h₁.2.2 * (1 : U1)⁻¹ = 1
    rw [h₁_electric]
    simp
  have e2 : (kSigma * h₁ * kSigma⁻¹).2.1 = colourOf zeta3 := by
    show (1 : SU3) * h₁.2.1 * (1 : SU3)⁻¹ = colourOf zeta3
    rw [h₁_colour]
    simp
  have e1 : ((kSigma * h₁ * kSigma⁻¹).1 : Matrix (Fin 2) (Fin 2) ℂ) 0 0 = zeta⁻¹ := by
    show ((iSigma2 : Matrix (Fin 2) (Fin 2) ℂ) * Matrix.diagonal ![zeta, zeta⁻¹] *
      star (iSigma2 : Matrix (Fin 2) (Fin 2) ℂ)) 0 0 = zeta⁻¹
    simp [iSigma2, Matrix.mul_apply, Fin.sum_univ_two, Matrix.star_eq_conjTranspose]
    simp [Matrix.vecMul_diagonal]
  rw [hab] at e1 e2 e3
  have d3 : (3 : ℤ) ∣ b := (electric_pows_eq_one_iff a b).1 e3
  have d2 : (3 : ℤ) ∣ (a + b - 1) := by
    rw [colour_pows] at e2
    have c2' : zeta3 ^ (a + b) = zeta3 := colourOf_injective e2
    rw [← zeta3_zpow_eq_one_iff, zpow_sub_one, c2', mul_inv_cancel]
  have d1 : (3 : ℤ) ∣ (a + 1) := by
    rw [spin_pows, spinOf_val] at e1
    have f1 : zeta ^ a = zeta⁻¹ := by
      simpa using e1
    rw [← zeta_zpow_eq_one_iff, zpow_add_one₀ zeta_ne_zero, f1, inv_mul_cancel₀ zeta_ne_zero]
  omega

/-! ## N11a, N11c, N11d: closed paths through more than one factor -/

/-- N11a. A path γ = (γ_S, γ_C, γ_U) in G moves in the spin factor when γ_S is not constant. -/
def MovesInSpin {x y : G} (γ : Path x y) : Prop := ¬ ∀ s t, (γ s).1 = (γ t).1

/-- N11a. A path in G moves in the colour factor when γ_C is not constant. -/
def MovesInColour {x y : G} (γ : Path x y) : Prop := ¬ ∀ s t, (γ s).2.1 = (γ t).2.1

/-- N11a. A path in G moves in the electric factor when γ_U is not constant. -/
def MovesInElectric {x y : G} (γ : Path x y) : Prop := ¬ ∀ s t, (γ s).2.2 = (γ t).2.2

/-- N11c. h needs the spin factor: every path in G from e to h moves in it. -/
def NeedsSpin (h : G) : Prop := ∀ γ : Path (1 : G) h, MovesInSpin γ

/-- N11c. h needs the colour factor: every path in G from e to h moves in it. -/
def NeedsColour (h : G) : Prop := ∀ γ : Path (1 : G) h, MovesInColour γ

/-- N11c. h needs the electric factor: every path in G from e to h moves in it. -/
def NeedsElectric (h : G) : Prop := ∀ γ : Path (1 : G) h, MovesInElectric γ

/-- N11c, first claim. Let h = h₁^a h₂^b. Every path in G from e to h moves in the spin factor if 3 does not
divide a, in the colour factor if 3 does not divide a + b, and in the electric factor if 3 does not divide b. -/
theorem N11c_needs (a b : ℤ) :
    (¬ (3 : ℤ) ∣ a → NeedsSpin (h₁ ^ a * h₂ ^ b)) ∧
    (¬ (3 : ℤ) ∣ (a + b) → NeedsColour (h₁ ^ a * h₂ ^ b)) ∧
    (¬ (3 : ℤ) ∣ b → NeedsElectric (h₁ ^ a * h₂ ^ b)) := by
  refine ⟨fun hna γ hc => hna ?_, fun hnab γ hc => hnab ?_, fun hnb γ hc => hnb ?_⟩
  · have e := hc 0 1
    rw [γ.source, γ.target] at e
    exact (spin_pows_eq_one_iff a b).1 e.symm
  · have e := hc 0 1
    rw [γ.source, γ.target] at e
    exact (colour_pows_eq_one_iff a b).1 e.symm
  · have e := hc 0 1
    rw [γ.source, γ.target] at e
    exact (electric_pows_eq_one_iff a b).1 e.symm

/-- N11c, second claim. Let h = h₁^a h₂^b. There is a path in G from e to h that moves in no other factor than
those the first claim names: it rests in the spin factor if 3 divides a, in the colour factor if 3 divides a + b,
and in the electric factor if 3 divides b. -/
def Statement_N11c_rest : Prop :=
  ∀ a b : ℤ, ∃ γ : Path (1 : G) (h₁ ^ a * h₂ ^ b),
    ((3 : ℤ) ∣ a → ¬ MovesInSpin γ) ∧ ((3 : ℤ) ∣ (a + b) → ¬ MovesInColour γ) ∧
      ((3 : ℤ) ∣ b → ¬ MovesInElectric γ)

/-- N11d, factor by factor: every element h ≠ e of H differs from e in at least two of the three factors. -/
theorem N11d_factors (h : G) (hH : h ∈ H) (hne : h ≠ 1) :
    (h.1 ≠ 1 ∧ h.2.1 ≠ 1) ∨ (h.2.1 ≠ 1 ∧ h.2.2 ≠ 1) ∨ (h.1 ≠ 1 ∧ h.2.2 ≠ 1) := by
  obtain ⟨a, b, rfl⟩ := (mem_H_iff_int h).1 hH
  have hn : ¬ ((3 : ℤ) ∣ a ∧ (3 : ℤ) ∣ b) := fun hd => hne ((N9c_prod_eq_one_iff a b).2 hd)
  simp only [ne_eq]
  rw [spin_pows_eq_one_iff, colour_pows_eq_one_iff, electric_pows_eq_one_iff]
  omega

/-- N11d, factor by factor: no element h ≠ e of H differs from e in exactly one factor. -/
theorem N11d_factors_not_one (h : G) (hH : h ∈ H) (hne : h ≠ 1) :
    ¬ ((h.1 ≠ 1 ∧ h.2.1 = 1 ∧ h.2.2 = 1) ∨ (h.1 = 1 ∧ h.2.1 ≠ 1 ∧ h.2.2 = 1) ∨
      (h.1 = 1 ∧ h.2.1 = 1 ∧ h.2.2 ≠ 1)) := by
  have := N11d_factors h hH hne
  tauto

/-- N11d. Every element h ≠ e of H needs at least two of the three factors. -/
theorem N11d (h : G) (hH : h ∈ H) (hne : h ≠ 1) :
    (NeedsSpin h ∧ NeedsColour h) ∨ (NeedsColour h ∧ NeedsElectric h) ∨ (NeedsSpin h ∧ NeedsElectric h) := by
  obtain ⟨a, b, rfl⟩ := (mem_H_iff_int h).1 hH
  have hn : ¬ ((3 : ℤ) ∣ a ∧ (3 : ℤ) ∣ b) := fun hd => hne ((N9c_prod_eq_one_iff a b).2 hd)
  obtain ⟨n1, n2, n3⟩ := N11c_needs a b
  have hcases : (¬ (3 : ℤ) ∣ a ∧ ¬ (3 : ℤ) ∣ (a + b)) ∨ (¬ (3 : ℤ) ∣ (a + b) ∧ ¬ (3 : ℤ) ∣ b) ∨
      (¬ (3 : ℤ) ∣ a ∧ ¬ (3 : ℤ) ∣ b) := by omega
  rcases hcases with ⟨p, q⟩ | ⟨p, q⟩ | ⟨p, q⟩
  · exact Or.inl ⟨n1 p, n2 q⟩
  · exact Or.inr (Or.inl ⟨n2 p, n3 q⟩)
  · exact Or.inr (Or.inr ⟨n1 p, n3 q⟩)

/-- N11d, the document's sentence: no element h ≠ e of H needs only one factor. -/
theorem N11d_not_only_one (h : G) (hH : h ∈ H) (hne : h ≠ 1) :
    ¬ ((NeedsSpin h ∧ ¬ NeedsColour h ∧ ¬ NeedsElectric h) ∨
      (¬ NeedsSpin h ∧ NeedsColour h ∧ ¬ NeedsElectric h) ∨
      (¬ NeedsSpin h ∧ ¬ NeedsColour h ∧ NeedsElectric h)) := by
  have := N11d h hH hne
  tauto

/-- N11d, the list: of the eight elements h ≠ e, two need exactly spin and colour (h₁, h₁²), two exactly colour
and the electric factor (h₂, h₂²), two exactly spin and the electric factor (h₁h₂², h₁²h₂), and two all three
(h₁h₂, h₁²h₂²). -/
def Statement_N11d_list : Prop :=
  (NeedsSpin h₁ ∧ NeedsColour h₁ ∧ ¬ NeedsElectric h₁) ∧
  (NeedsSpin (h₁ ^ 2) ∧ NeedsColour (h₁ ^ 2) ∧ ¬ NeedsElectric (h₁ ^ 2)) ∧
  (¬ NeedsSpin h₂ ∧ NeedsColour h₂ ∧ NeedsElectric h₂) ∧
  (¬ NeedsSpin (h₂ ^ 2) ∧ NeedsColour (h₂ ^ 2) ∧ NeedsElectric (h₂ ^ 2)) ∧
  (NeedsSpin (h₁ * h₂ ^ 2) ∧ ¬ NeedsColour (h₁ * h₂ ^ 2) ∧ NeedsElectric (h₁ * h₂ ^ 2)) ∧
  (NeedsSpin (h₁ ^ 2 * h₂) ∧ ¬ NeedsColour (h₁ ^ 2 * h₂) ∧ NeedsElectric (h₁ ^ 2 * h₂)) ∧
  (NeedsSpin (h₁ * h₂) ∧ NeedsColour (h₁ * h₂) ∧ NeedsElectric (h₁ * h₂)) ∧
  (NeedsSpin (h₁ ^ 2 * h₂ ^ 2) ∧ NeedsColour (h₁ ^ 2 * h₂ ^ 2) ∧ NeedsElectric (h₁ ^ 2 * h₂ ^ 2))

/-! ## N11a, N11b, N11e: returns -/

/-- N11a. The closed path c of G/H at π(g) has return h when a lift of c that starts at g ends at g h. -/
def HasReturn (g : G) (c : Path (proj g) (proj g)) (h : G) : Prop :=
  ∃ c' : Path g (g * h), ∀ t, proj (c' t) = c t

/-- N11b(i). For a closed path c in G/H at π(g) there is exactly one path c̃ in G with c̃(0) = g and π∘c̃ = c, and
exactly one h ∈ H for which c has return h. -/
def Statement_N11b : Prop :=
  ∀ (g : G) (c : Path (proj g) (proj g)),
    (∃! c' : C(unitInterval, G), c' 0 = g ∧ ∀ t, proj (c' t) = c t) ∧
    ∃! h : G, h ∈ H ∧ HasReturn g c h

/-- N11e. If closed paths c₁ and c₂ at the same point have returns k₁ and k₂, then c₁ followed by c₂ has return
k₁k₂. -/
def Statement_N11e : Prop :=
  ∀ (g k₁ k₂ : G) (c₁ c₂ : Path (proj g) (proj g)),
    HasReturn g c₁ k₁ → HasReturn g c₂ k₂ → HasReturn g (c₁.trans c₂) (k₁ * k₂)

/-- N11e. k³ = e for every k ∈ H. -/
theorem N11e_cube (k : G) (hk : k ∈ H) : k ^ 3 = 1 := by
  obtain ⟨a, b, _, _, rfl⟩ := (N9d_set k).1 hk
  have hc : Commute h₁ h₂ := N9c_comm
  rw [(hc.pow_pow a b).mul_pow, pow_right_comm h₁ a 3, pow_right_comm h₂ b 3, N9c_h₁_cube, N9c_h₂_cube,
    one_pow, one_pow, one_mul]

/-- N11e. For k ∈ H with k ≠ e, and every whole number m ≥ 0: k^m = e exactly when 3 divides m. -/
theorem N11e_order (k : G) (hk : k ∈ H) (hne : k ≠ 1) (m : ℕ) : k ^ m = 1 ↔ 3 ∣ m := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  rw [← orderOf_dvd_iff_pow_eq_one, orderOf_eq_prime (N11e_cube k hk) hne]

/-- N11e, what checking the generators settles: for a map F from G to a complex vector space and a homomorphism
χ : H → U(1), if F(g h₁) = χ(h₁) F(g) and F(g h₂) = χ(h₂) F(g) for all g, then F(g h) = χ(h) F(g) for every
h ∈ H and every g. -/
def Statement_N11e_generators : Prop :=
  ∀ (V : Type) [AddCommGroup V] [Module ℂ V] (F : G → V) (χ : H →* U1),
    (∀ g, F (g * h₁) = ((χ ⟨h₁, h₁_mem_H⟩ : U1) : ℂ) • F g) →
    (∀ g, F (g * h₂) = ((χ ⟨h₂, h₂_mem_H⟩ : U1) : ℂ) • F g) →
    ∀ (h : H) (g : G), F (g * h) = ((χ h : U1) : ℂ) • F g

/-! ## N12: the legs -/

/-- N12. Let a lift run through the points g₀ = g, g₁, …, g_m = g h of G, and put d_k = g_{k−1}⁻¹ g_k. Then
d₁ d₂ ⋯ d_m = h, the product taken in this order. (The document's h is a return, in H; the proof holds for every h
in G.) -/
theorem N12 (m : ℕ) (pts : ℕ → G) (g h : G) (h0 : pts 0 = g) (hm : pts m = g * h) :
    ((List.range m).map (fun k => (pts k)⁻¹ * pts (k + 1))).prod = h := by
  have key : ∀ n : ℕ, ((List.range n).map (fun k => (pts k)⁻¹ * pts (k + 1))).prod = (pts 0)⁻¹ * pts n := by
    intro n
    induction n with
    | zero => simp
    | succ n ih =>
      rw [List.range_succ, List.map_append, List.prod_append, ih]
      simp [mul_assoc]
  rw [key, h0, hm, inv_mul_cancel_left]

/-! ## N5, N6a: the numbers of directions -/

/-- Section 0 and N6a. su(n) = {X : X† = −X, tr X = 0}, a real subspace of the complex n × n matrices. -/
def su (n : ℕ) : Submodule ℝ (Matrix (Fin n) (Fin n) ℂ) where
  carrier := {X | Matrix.conjTranspose X = -X ∧ Matrix.trace X = 0}
  add_mem' := by
    intro A B hA hB
    obtain ⟨hA1, hA2⟩ := hA
    obtain ⟨hB1, hB2⟩ := hB
    show Matrix.conjTranspose (A + B) = -(A + B) ∧ Matrix.trace (A + B) = 0
    exact ⟨by rw [Matrix.conjTranspose_add, hA1, hB1, neg_add], by rw [Matrix.trace_add, hA2, hB2, add_zero]⟩
  zero_mem' := by
    show Matrix.conjTranspose (0 : Matrix (Fin n) (Fin n) ℂ) = -0 ∧ Matrix.trace (0 : Matrix (Fin n) (Fin n) ℂ) = 0
    exact ⟨by simp, by simp⟩
  smul_mem' := by
    intro r A hA
    obtain ⟨hA1, hA2⟩ := hA
    show Matrix.conjTranspose (r • A) = -(r • A) ∧ Matrix.trace (r • A) = 0
    exact ⟨by rw [Matrix.conjTranspose_smul, hA1, star_trivial, smul_neg],
      by rw [Matrix.trace_smul, hA2, smul_zero]⟩

/-- Section 0 and N6a. iℝ = {z ∈ ℂ : Re z = 0}, a real subspace of ℂ. -/
def iR : Submodule ℝ ℂ := LinearMap.ker Complex.reLm

theorem mem_iR (z : ℂ) : z ∈ iR ↔ z.re = 0 := LinearMap.mem_ker

/-- N6a. dim su(2) = 3, dim su(3) = 8, dim iℝ = 1, as real dimensions. -/
def Statement_N6a : Prop :=
  Module.finrank ℝ (su 2) = 3 ∧ Module.finrank ℝ (su 3) = 8 ∧ Module.finrank ℝ iR = 1

/-- N5a. The real dimension of 𝔤 = su(2) ⊕ su(3) ⊕ iℝ is 12. -/
def Statement_N5a : Prop :=
  Module.finrank ℝ (↥(su 2) × ↥(su 3) × ↥iR) = 12

/-- N5a, N5b, S5: the numbers 1 + 3 + 8 = 12 internal directions, 4 + 12 = 16 arguments, and 1 + 12 = 13 at a
fixed place. -/
theorem N5_numbers : 1 + 3 + 8 = 12 ∧ 4 + 12 = 16 ∧ 1 + 12 = 13 := by
  norm_num

/-- N5c. There is no homeomorphism from G/H onto an open subset of ℝ¹². -/
def Statement_N5c : Prop :=
  ¬ ∃ U : Set (EuclideanSpace ℝ (Fin 12)), IsOpen U ∧ Nonempty (InternalSpace ≃ₜ U)

end

end Premise.Geometry
