import Mathlib.Analysis.Complex.Circle
import Mathlib.Analysis.Normed.Algebra.MatrixExponential
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.RingTheory.RootsOfUnity.Complex
import Mathlib.Tactic.FinCases

/-!
Mathematical inputs of IS1

* P1 gives the four factors of Point16. Each turn multiplies one group
  coordinate on the right and preserves the other three coordinates.
* IS1 specifies ζ, S3, C8, the three group elements, the linked angles
  and the scale e/3 in chargeOf. The two centre powers are independent integers.
* The three labels and OnGeometry express the stated equalities on functions
  on the entire product. No restriction is placed on the first coordinate.
-/

noncomputable section

open scoped Real
open Complex (I)

/-- P1 as a product (ℝ⁴, Circle, SU(2), SU(3)). -/
structure Point16 where
  whereWhen : Fin 4 → ℝ
  charge : Circle
  spin : Matrix.specialUnitaryGroup (Fin 2) ℂ
  colour : Matrix.specialUnitaryGroup (Fin 3) ℂ

/-- ζ = exp(2πi/3). -/
def ζ : ℂ := Complex.exp (2 * π * I / 3)

/-- S3 = diag(1/2, -1/2). -/
def S3 : Matrix (Fin 2) (Fin 2) ℂ := Matrix.diagonal ![1/2, -1/2]

/-- spinTurn β = diag(exp(iβ/2), exp(-iβ/2)). -/
def spinTurn (β : ℝ) : Matrix (Fin 2) (Fin 2) ℂ :=
  Matrix.diagonal ![Complex.exp (I * β / 2), Complex.exp (-I * β / 2)]

/-- C8 = (1/(2√3)) • diag(1, 1, -2). -/
def C8 : Matrix (Fin 3) (Fin 3) ℂ :=
  (1 / (2 * Real.sqrt 3) : ℂ) • Matrix.diagonal ![1, 1, -2]

theorem F4 : ζ ^ 3 = 1 ∧ ζ ≠ 1 ∧ ∀ k : ℤ, ζ ^ k = 1 ↔ (3 : ℤ) ∣ k := by
  have h : IsPrimitiveRoot ζ 3 := by
    simpa [ζ] using Complex.isPrimitiveRoot_exp 3 (by decide)
  exact ⟨h.pow_eq_one, h.ne_one (by decide), fun k => by
    simpa using h.zpow_eq_one_iff_dvd k⟩

private lemma ζ_ne_zero : ζ ≠ 0 := Complex.exp_ne_zero _

private lemma diagonal_unitary {ι : Type} [Fintype ι] [DecidableEq ι] {d : ι → ℂ}
    (hd : ∀ i, ‖d i‖ = 1) : Matrix.diagonal d ∈ Matrix.unitaryGroup ι ℂ := by
  apply Matrix.diagonal_mem_unitary.mpr
  apply Pi.mem_unitary_iff.mpr
  intro i
  rw [Unitary.mem_iff, Complex.star_def, Complex.conj_mul', Complex.mul_conj', hd]
  simp

/-- spinTurnSU β has matrix spinTurn β and determinant 1. -/
def spinTurnSU (β : ℝ) : Matrix.specialUnitaryGroup (Fin 2) ℂ := by
  refine ⟨spinTurn β, Matrix.mem_specialUnitaryGroup_iff.mpr ⟨?_, ?_⟩⟩
  · apply diagonal_unitary
    intro i
    fin_cases i <;> simp [Complex.norm_exp]
  · rw [spinTurn, Matrix.det_diagonal, Fin.prod_univ_two]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, ← Complex.exp_add]
    convert Complex.exp_zero using 2
    ring

/-- colourCentre s has matrix ζ^s • 1 in SU(3). -/
def colourCentre (s : ℤ) : Matrix.specialUnitaryGroup (Fin 3) ℂ := by
  refine ⟨ζ ^ s • 1, ?_⟩
  rw [Matrix.smul_one_eq_diagonal, Matrix.mem_specialUnitaryGroup_iff]
  constructor
  · apply diagonal_unitary
    intro i
    rw [norm_zpow, Complex.norm_eq_one_of_pow_eq_one F4.1 (by decide), one_zpow]
  · rw [Matrix.det_diagonal, Finset.prod_const, Finset.card_univ, Fintype.card_fin,
      ← zpow_natCast, ← zpow_mul, mul_comm]
    exact (F4.2.2 _).mpr (by simp)

/-- chargeTurn α = Circle.exp α. -/
def chargeTurn (α : ℝ) : Circle := Circle.exp α

/-- (x, q, u, v) ↦ (x, q * chargeTurn α, u, v). -/
def turnCharge (α : ℝ) (p : Point16) : Point16 :=
  { p with charge := p.charge * chargeTurn α }

/-- (x, q, u, v) ↦ (x, q, u * spinTurnSU β, v). -/
def turnSpin (β : ℝ) (p : Point16) : Point16 :=
  { p with spin := p.spin * spinTurnSU β }

/-- (x, q, u, v) ↦ (x, q, u, v * colourCentre s). -/
def turnColour (s : ℤ) (p : Point16) : Point16 :=
  { p with colour := p.colour * colourCentre s }

/-- For all p and α, ψ(turnCharge α p) = exp(-i n α) * ψ(p). -/
def HasCharge (ψ : Point16 → ℂ) (n : ℤ) : Prop :=
  ∀ p α, ψ (turnCharge α p) = Complex.exp (-I * n * α) * ψ p

/-- For all p and β, ψ(turnSpin β p) = exp(-i κ β/2) * ψ(p). -/
def HasSpinLabel (ψ : Point16 → ℂ) (κ : ℤ) : Prop :=
  ∀ p β, ψ (turnSpin β p) = Complex.exp (-I * κ * β / 2) * ψ p

/-- For all p, ψ(turnColour 1 p) = ζ^τ * ψ(p). -/
def HasTriality (ψ : Point16 → ℂ) (τ : ℤ) : Prop :=
  ∀ p, ψ (turnColour 1 p) = ζ ^ τ * ψ p

/-- linkE s p = turnColour s (turnCharge (2π/3) p). -/
def linkE (s : ℤ) (p : Point16) : Point16 :=
  turnColour s (turnCharge (2 * π / 3) p)

/-- linkS s' p = turnColour s' (turnSpin (4π/3) p). -/
def linkS (s' : ℤ) (p : Point16) : Point16 :=
  turnColour s' (turnSpin (4 * π / 3) p)

/-- ψ(linkE s p) = ψ(p) and ψ(linkS s' p) = ψ(p) for every p. -/
def OnGeometry (s s' : ℤ) (ψ : Point16 → ℂ) : Prop :=
  (∀ p, ψ (linkE s p) = ψ p) ∧ (∀ p, ψ (linkS s' p) = ψ p)

/-- chargeOf e n = n * (e/3). -/
def chargeOf (e : ℝ) (n : ℤ) : ℝ := n * (e / 3)

theorem F1 (β : ℝ) : NormedSpace.exp ((I * β) • S3) = spinTurn β := by
  rw [S3, ← Matrix.diagonal_smul, Matrix.exp_diagonal, spinTurn,
    Matrix.diagonal_eq_diagonal_iff]
  intro i
  rw [Pi.coe_exp, ← Complex.exp_eq_exp_ℂ, Pi.smul_apply, smul_eq_mul]
  fin_cases i <;> simp <;> congr 1
  ring

private lemma spinTurn_pair (β : ℝ) (z : ℂ) (hz : Complex.exp (I * β / 2) = z) :
    spinTurn β = Matrix.diagonal ![z, z⁻¹] := by
  rw [spinTurn, neg_mul, neg_div, Complex.exp_neg, hz]

theorem F2 :
    spinTurn (2 * π) = -1 ∧ spinTurn (4 * π) = 1 ∧
    spinTurn (4 * π / 3) = Matrix.diagonal ![ζ, ζ⁻¹] := by
  have h₂ : Complex.exp (I * ((2 * π : ℝ) : ℂ) / 2) = -1 := by
    convert Complex.exp_pi_mul_I using 2
    push_cast
    ring
  have h₄ : Complex.exp (I * ((4 * π : ℝ) : ℂ) / 2) = 1 := by
    convert Complex.exp_two_pi_mul_I using 2
    push_cast
    ring
  refine ⟨?_, ?_, spinTurn_pair _ _ ?_⟩
  · rw [spinTurn_pair _ _ h₂, inv_neg, inv_one, ← Matrix.diagonal_one,
      Matrix.diagonal_neg, Matrix.diagonal_eq_diagonal_iff]
    intro i
    fin_cases i <;> rfl
  · rw [spinTurn_pair _ _ h₄, inv_one, Matrix.diagonal_eq_one]
    funext i
    fin_cases i <;> rfl
  · unfold ζ
    push_cast
    congr 1
    ring

theorem F3 :
    NormedSpace.exp ((I * (4 * π * Real.sqrt 3 / 3 : ℝ)) • C8) =
      ζ • (1 : Matrix (Fin 3) (Fin 3) ℂ) := by
  have hs : (Real.sqrt 3 : ℂ) ≠ 0 := by
    exact_mod_cast (show Real.sqrt 3 ≠ 0 by positivity)
  have scale : I * (4 * π * Real.sqrt 3 / 3 : ℝ) * (1 / (2 * Real.sqrt 3) : ℂ) =
      2 * π * I / 3 := by
    push_cast
    field_simp
    ring
  have last : Complex.exp (2 * π * I / 3 * (-2)) = ζ := by
    rw [show 2 * π * I / 3 * (-2) = 2 * π * I / 3 - 2 * π * I by ring,
      Complex.exp_sub, Complex.exp_two_pi_mul_I, div_one]
    rfl
  rw [C8, smul_smul, scale, ← Matrix.diagonal_smul, Matrix.exp_diagonal,
    Matrix.smul_one_eq_diagonal, Matrix.diagonal_eq_diagonal_iff]
  intro i
  rw [Pi.coe_exp, ← Complex.exp_eq_exp_ℂ, Pi.smul_apply, smul_eq_mul]
  fin_cases i
  · exact congrArg Complex.exp (mul_one _)
  · exact congrArg Complex.exp (mul_one _)
  · exact last

theorem W0 (n κ τ : ℤ) :
    ∃ ψ : Point16 → ℂ, HasCharge ψ n ∧ HasSpinLabel ψ κ ∧ HasTriality ψ τ ∧
      ∃ p, ψ p ≠ 0 := by
  -- Right multiplication scales the first column of each matrix by its first
  -- diagonal multiplier. At the identity both selected entries are 1.
  let ψ : Point16 → ℂ := fun p =>
    (p.charge : ℂ) ^ (-n) * (p.spin.val 0 0) ^ (-κ) * (p.colour.val 0 0) ^ τ
  refine ⟨ψ, ?_, ?_, ?_, ?_⟩
  · intro p α
    dsimp only [ψ, turnCharge, chargeTurn]
    rw [Circle.coe_mul, Circle.coe_exp, mul_zpow, ← Complex.exp_intCast_mul, Int.cast_neg,
      show -(n : ℂ) * (α * I) = -I * n * α by ring]
    ring
  · intro p β
    have entry : (turnSpin β p).spin.val 0 0 =
        p.spin.val 0 0 * Complex.exp (I * β / 2) := by
      change (p.spin.val * spinTurn β) 0 0 = _
      rw [spinTurn, Matrix.mul_diagonal]
      rfl
    dsimp only [ψ]
    rw [entry, mul_zpow, ← Complex.exp_intCast_mul, Int.cast_neg,
      show -(κ : ℂ) * (I * β / 2) = -I * κ * β / 2 by ring]
    dsimp only [turnSpin]
    ring
  · intro p
    have entry : (turnColour 1 p).colour.val 0 0 = ζ * p.colour.val 0 0 := by
      change (p.colour.val * (ζ ^ (1 : ℤ) • 1)) 0 0 = _
      rw [Matrix.mul_smul, mul_one, Matrix.smul_apply, smul_eq_mul, zpow_one]
    dsimp only [ψ]
    rw [entry, mul_zpow]
    dsimp only [turnColour]
    ring
  · refine ⟨⟨0, 1, 1, 1⟩, ?_⟩
    simp [ψ]

private lemma turnColour_zero (p : Point16) : turnColour 0 p = p := by
  have h : colourCentre 0 = 1 := by
    apply Subtype.ext
    change ζ ^ (0 : ℤ) • (1 : Matrix (Fin 3) (Fin 3) ℂ) = 1
    rw [zpow_zero, one_smul]
  simp [turnColour, h]

private lemma turnColour_step (s : ℤ) (p : Point16) :
    turnColour (s + 1) p = turnColour 1 (turnColour s p) := by
  have h : colourCentre (s + 1) = colourCentre s * colourCentre 1 := by
    apply Subtype.ext
    change ζ ^ (s + 1) • (1 : Matrix (Fin 3) (Fin 3) ℂ) =
      (ζ ^ s • 1) * (ζ ^ (1 : ℤ) • 1)
    rw [zpow_add₀ ζ_ne_zero, Matrix.mul_smul, mul_one, smul_smul, mul_comm]
  simp only [turnColour, h, mul_assoc]

private lemma triality_pow {ψ : Point16 → ℂ} {τ : ℤ} (ht : HasTriality ψ τ)
    (s : ℤ) (p : Point16) : ψ (turnColour s p) = ζ ^ (s * τ) * ψ p := by
  have step (k : ℤ) :
      ψ (turnColour (k + 1) p) = ζ ^ τ * ψ (turnColour k p) := by
    rw [turnColour_step, ht]
  have factor (k : ℤ) :
      ζ ^ ((k + 1) * τ) * ψ p = ζ ^ τ * (ζ ^ (k * τ) * ψ p) := by
    rw [add_mul, one_mul, add_comm, zpow_add₀ ζ_ne_zero, mul_assoc]
  induction s using Int.induction_on with
  | zero => simp [turnColour_zero]
  | succ i ih => rw [step, factor, ih]
  | pred i ih =>
    -- The same forward step proves the backward step by cancellation.
    apply mul_left_cancel₀ (zpow_ne_zero τ ζ_ne_zero)
    rw [← step, ← factor, sub_add_cancel, ih]

private lemma return_iff {ψ : Point16 → ℂ} (hψ : ∃ p₀, ψ p₀ ≠ 0)
    {g : Point16 → Point16} {a b : ℤ}
    (h : ∀ p, ψ (g p) = ζ ^ a * (ζ ^ (-b) * ψ p)) :
    (∀ p, ψ (g p) = ψ p) ↔ (3 : ℤ) ∣ b - a := by
  have eq (p : Point16) : ψ (g p) = ζ ^ (a - b) * ψ p := by
    rw [h, sub_eq_add_neg, zpow_add₀ ζ_ne_zero, mul_assoc]
  rw [← neg_sub a b, dvd_neg, ← F4.2.2]
  constructor
  · intro hret
    obtain ⟨p, hp⟩ := hψ
    apply mul_right_cancel₀ hp
    rw [← eq, hret, one_mul]
  · intro hroot p
    rw [eq, hroot, one_mul]

theorem T1 (s s' n κ τ : ℤ) (ψ : Point16 → ℂ)
    (hn : HasCharge ψ n) (hκ : HasSpinLabel ψ κ) (hτ : HasTriality ψ τ)
    (hψ : ∃ p₀, ψ p₀ ≠ 0) :
    OnGeometry s s' ψ ↔ ((3 : ℤ) ∣ (n - s * τ) ∧ (3 : ℤ) ∣ (κ - s' * τ)) := by
  apply and_congr
  · apply return_iff hψ
    intro p
    rw [linkE, triality_pow hτ, hn]
    congr 2
    rw [ζ, ← Complex.exp_intCast_mul]
    push_cast
    congr 1
    ring
  · apply return_iff hψ
    intro p
    rw [linkS, triality_pow hτ, hκ]
    congr 2
    rw [ζ, ← Complex.exp_intCast_mul]
    push_cast
    congr 1
    ring

theorem T2 (s s' n κ τ : ℤ) (e : ℝ) (ψ : Point16 → ℂ)
    (hn : HasCharge ψ n) (hκ : HasSpinLabel ψ κ) (hτ : HasTriality ψ τ)
    (hψ : ∃ p₀, ψ p₀ ≠ 0) (hOn : OnGeometry s s' ψ) :
    ((3 : ℤ) ∣ τ → ∃ m : ℤ, chargeOf e n = m * e) ∧
    (∃ m : ℤ, chargeOf e n = (s * τ : ℤ) * (e / 3) + m * e) := by
  have hd := ((T1 s s' n κ τ ψ hn hκ hτ hψ).mp hOn).1
  constructor
  · intro ht
    have h3n : (3 : ℤ) ∣ n := (dvd_sub_left (dvd_mul_of_dvd_right ht s)).mp hd
    obtain ⟨m, hm⟩ := h3n
    refine ⟨m, ?_⟩
    rw [chargeOf, hm]
    push_cast
    ring
  · obtain ⟨m, hm⟩ := hd
    refine ⟨m, ?_⟩
    rw [chargeOf, sub_eq_iff_eq_add.mp hm]
    push_cast
    ring

theorem T3 (Ω f N h E : ℝ) (_hh : h ≠ 0) (hΩ : Ω = 2 * π * f)
    (hE : E = Ω * (N * (h / (2 * π)))) : E = N * h * f := by
  rw [hE, hΩ]
  field_simp [Real.pi_ne_zero]

end

#print axioms F1
#print axioms F2
#print axioms F3
#print axioms F4
#print axioms W0
#print axioms T1
#print axioms T2
#print axioms T3
