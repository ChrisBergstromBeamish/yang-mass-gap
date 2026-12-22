import Mathlib

/-!
# Premise 2, "a particle takes all possible paths": the definitions

Written by Claude (the lead), 18 December 2026. Definitions only, and three statements written as propositions.
Nothing is proved in this file, and nothing in it is an axiom. Each definition carries the number of the item of
`PREMISE_2_MATH_UNDER_EACH_SENTENCE_v0.1.md` it writes in Lean. The mathematics is what carries; every docstring is
narrative only.

General case: every finite set of points `Ω`, every number of steps `n`, every finite set of coordinates `ι`.
-/

namespace Premise.AllPossiblePaths

open Finset

universe u v

section Setting

variable {Ω : Type u}

/-- M1. A path of `n` steps: one point for each step number `0, …, n`. The step number is the path's own index. -/
abbrev Path (Ω : Type u) (n : ℕ) : Type u := Fin (n + 1) → Ω

/-- Section 0. The step table: `U ω' ω` is what one step from `ω` to `ω'` adds. -/
abbrev StepTable (Ω : Type u) : Type u := Ω → Ω → ℂ

/-- Section 0. The signed step in one coordinate from `ω` to `ω'`, written `δ ω' ω`. -/
structure SignedStep (Ω : Type u) where
  /-- the signed step from the second point to the first -/
  δ : Ω → Ω → ℝ
  self : ∀ ω, δ ω ω = 0
  anti : ∀ ω ω', δ ω ω' = -δ ω' ω

/-- M2a. Forward only in a coordinate: every step the table allows goes up in it. -/
def ForwardOnly (U : StepTable Ω) (c : SignedStep Ω) : Prop :=
  ∀ ω ω', U ω' ω ≠ 0 → 0 < c.δ ω' ω

/-- M2a. Both ways in a coordinate: the table allows a step up and a step down in it. -/
def GoesBothWays (U : StepTable Ω) (c : SignedStep Ω) : Prop :=
  (∃ ω ω', U ω' ω ≠ 0 ∧ 0 < c.δ ω' ω) ∧ (∃ ω ω', U ω' ω ≠ 0 ∧ c.δ ω' ω < 0)

/-- M2b. THE MODEL PREMISE: the table goes both ways in every coordinate (the coordinate `t` included). -/
def BothWaysInEveryCoordinate {ι : Type v} (U : StepTable Ω) (coord : ι → SignedStep Ω) : Prop :=
  ∀ i, GoesBothWays U (coord i)

/-- M3a. What a path adds: the product of its steps. For `n = 0` it is `1`. -/
def pathAmp (U : StepTable Ω) {n : ℕ} (γ : Path Ω n) : ℂ :=
  ∏ k : Fin n, U (γ k.succ) (γ k.castSucc)

/-- `+1`, `0` or `-1`. -/
noncomputable def sgn (x : ℝ) : ℤ := if 0 < x then 1 else if x < 0 then -1 else 0

/-- The signs of those steps of `γ` that move in the coordinate `c`, in order. -/
noncomputable def stepSigns (c : SignedStep Ω) {n : ℕ} (γ : Path Ω n) : List ℤ :=
  (List.ofFn fun k : Fin n => sgn (c.δ (γ k.succ) (γ k.castSucc))).filter fun s => decide (s ≠ 0)

/-- The number of neighbours in a list that differ. -/
def changes (l : List ℤ) : ℕ :=
  ((l.zip l.tail).filter fun p => decide (p.1 ≠ p.2)).length

/-- M4. The number of turns of `γ` in the coordinate `c`. -/
noncomputable def turns (c : SignedStep Ω) {n : ℕ} (γ : Path Ω n) : ℕ :=
  changes (stepSigns c γ)

/-- M5a. What a path adds, with one factor `τ i` for each turn in the coordinate `i`. -/
noncomputable def pathAmpWithTurns {ι : Type v} [Fintype ι] (U : StepTable Ω) (coord : ι → SignedStep Ω)
    (τ : ι → ℂ) {n : ℕ} (γ : Path Ω n) : ℂ :=
  pathAmp U γ * ∏ i, τ i ^ turns (coord i) γ

/-- M7a. A closed path: it ends where it starts. -/
def Closed {n : ℕ} (γ : Path Ω n) : Prop := γ 0 = γ (Fin.last n)

/-- M7a. A closed path closes in step when what it adds is `1`. -/
def ClosesInStep (U : StepTable Ω) {n : ℕ} (γ : Path Ω n) : Prop :=
  Closed γ ∧ pathAmp U γ = 1

/-- M8. A collapse is one point. -/
abbrev Collapse (Ω : Type u) : Type u := Ω

variable [Fintype Ω] [DecidableEq Ω]

/-- M3b. All possible paths of `n` steps from `a` to `b`: the sum of what each adds. None is left out. -/
def sumOverPaths (U : StepTable Ω) (n : ℕ) (b a : Ω) : ℂ :=
  ∑ γ : Path Ω n, if γ 0 = a ∧ γ (Fin.last n) = b then pathAmp U γ else 0

/-- M3d. The odds of the end `b` for the start `a`, after `n` steps. -/
noncomputable def odds (U : StepTable Ω) (n : ℕ) (a b : Ω) : ℝ :=
  ‖sumOverPaths U n b a‖ ^ 2 / ∑ b', ‖sumOverPaths U n b' a‖ ^ 2

/-- M5a. The sum over all paths of `n` steps from `a` to `b`, with the turn factors. -/
noncomputable def sumOverPathsWithTurns {ι : Type v} [Fintype ι] (U : StepTable Ω)
    (coord : ι → SignedStep Ω) (τ : ι → ℂ) (n : ℕ) (b a : Ω) : ℂ :=
  ∑ γ : Path Ω n, if γ 0 = a ∧ γ (Fin.last n) = b then pathAmpWithTurns U coord τ γ else 0

/-- M8. The wave from a collapse `o` after `n` steps. -/
noncomputable def waveFrom {ι : Type v} [Fintype ι] (U : StepTable Ω) (coord : ι → SignedStep Ω)
    (τ : ι → ℂ) (o : Collapse Ω) (n : ℕ) : Ω → ℂ :=
  fun b => sumOverPathsWithTurns U coord τ n b o

end Setting

section Standing

variable {X : Type u} [Fintype X] [DecidableEq X]

/-- M7d. A vector is standing for the trip `C` when one trip leaves it as it is. -/
def StandingFor (C : Matrix X X ℂ) (ψ : X → ℂ) : Prop := C.mulVec ψ = ψ

/-- M9b. A family over the steps of `t` is standing in `t` about step `0`. -/
def StandingInT (Φ : ℤ → X → ℂ) : Prop := ∀ n, Φ (-n) = Φ n

/-- Level 1, the tested formula: the points are the pairs (place, time index), and the table steps only from one
time index to the next, by the table `K k` of that step. -/
def levelOneTable {M : ℕ} (K : Fin M → X → X → ℂ) : StepTable (X × Fin (M + 1)) :=
  fun p' p =>
    if h : p.2.val + 1 = p'.2.val then K ⟨p.2.val, by have := p'.2.isLt; omega⟩ p'.1 p.1 else 0

end Standing

section Stable

variable {X : Type u} [Fintype X] [DecidableEq X]

/-- M17a (version 0.4). A vector is stable for the trip `C` when one trip leaves the whole of it as it is. -/
def Stable (C : Matrix X X ℂ) (ψ : X → ℂ) : Prop := C.mulVec ψ = ψ

/-- M17b, M18. A vector closes over `k` trips. -/
def ClosesOver (C : Matrix X X ℂ) (k : ℕ) (ψ : X → ℂ) : Prop := (C ^ k).mulVec ψ = ψ

end Stable

/-- M19a. What one trip round a closed direction of length `L` multiplies a part of wavelength `lam` by. -/
noncomputable def tripFactor (L lam : ℝ) : ℂ :=
  Complex.exp (2 * (Real.pi : ℂ) * Complex.I * ((L / lam : ℝ) : ℂ))

/-! ## Three statements, written as propositions. They are not proved here. -/

/-- M3c. The sum over all paths is step-by-step composition. -/
def Statement_M3c : Prop :=
  ∀ (Ω : Type) [Fintype Ω] [DecidableEq Ω] (U : StepTable Ω) (n : ℕ) (a b : Ω),
    sumOverPaths U n b a = (Matrix.of U ^ n) b a

/-- M7c. The cancelling over the cycles. -/
def Statement_M7c : Prop :=
  ∀ (z : ℂ) (R : ℕ), ‖z‖ = 1 → 1 ≤ R →
    (z = 1 → ∑ r ∈ Finset.range R, z ^ r = (R : ℂ)) ∧
    (z ≠ 1 → ‖∑ r ∈ Finset.range R, z ^ r‖ ≤ 2 / ‖1 - z‖)

/-- M9a. Both directions in `t` at equal size give a real table. -/
def Statement_M9a : Prop :=
  ∀ (X : Type) [Fintype X] [DecidableEq X] (V : Matrix X X ℂ),
    V.conjTranspose * V = 1 → V.transpose = V →
    ∀ (n : ℕ) (x y : X), ((1 / 2 : ℂ) • (V ^ n + V⁻¹ ^ n)) x y = (((V ^ n) x y).re : ℂ)

end Premise.AllPossiblePaths
