import Std

/-!
Two real amplitudes. Exact rational checks for Article 6, with no extra libraries.
Here x,y are q₁,q₂ and u,v their rates in the free theory. The two residual
identities are polynomial and the text proves the real inequalities directly.
This file checks the algebra of the mode, the proposed coupling and the example.
Dynamics, quantisation and the physical assignments are inputs.
-/

namespace InternalRotation

def energy (M w x y u v : Rat) : Rat :=
  M * (u*u + v*v + w*w*(x*x + y*y)) / 2

def turn (M x y u v : Rat) : Rat := M * (x*v - y*u)

def sumSq (a b : Rat) : Rat := a*a + b*b

private theorem square_nonneg (a : Rat) : 0 ≤ a*a := by
  rcases Rat.nonneg_total a with ha | ha
  · exact Rat.mul_nonneg ha ha
  · have heq : a*a = (-a)*(-a) := by grind
    rw [heq]
    exact Rat.mul_nonneg ha ha

private theorem sumSq_nonneg (a b : Rat) : 0 ≤ sumSq a b :=
  Rat.add_nonneg (square_nonneg a) (square_nonneg b)

private theorem sumSq_zero (a b : Rat) : sumSq a b = 0 ↔ a = 0 ∧ b = 0 := by
  unfold sumSq
  have ha := square_nonneg a
  have hb := square_nonneg b
  have h1 := Rat.mul_eq_zero (a := a) (b := a)
  have h2 := Rat.mul_eq_zero (a := b) (b := b)
  grind

theorem reflection (M w x y u v : Rat) :
    energy M w x (-y) u (-v) = energy M w x y u v ∧
    turn M x (-y) u (-v) = -turn M x y u v := by
  unfold energy turn
  grind

/-- Angular momentum rate after substitution of the two restoring accelerations. -/
theorem turn_rate (M w₁ w₂ x y u v : Rat) :
    M * ((u*v + x*(-w₂*w₂*y)) - (v*u + y*(-w₁*w₁*x))) =
      M * (w₁*w₁ - w₂*w₂) * x*y := by
  grind

theorem residual_plus (M w x y u v : Rat) :
    energy M w x y u v - w * turn M x y u v =
      (M / 2) * sumSq (u + w*y) (v - w*x) := by
  unfold energy turn sumSq
  grind

theorem residual_minus (M w x y u v : Rat) :
    energy M w x y u v + w * turn M x y u v =
      (M / 2) * sumSq (u - w*y) (v + w*x) := by
  unfold energy turn sumSq
  grind

/-- The pair is E ≥ ω|L| for positive ω, stated without an absolute value. -/
theorem energy_bound (M w x y u v : Rat) (hM : 0 < M) :
    w * turn M x y u v ≤ energy M w x y u v ∧
    -(w * turn M x y u v) ≤ energy M w x y u v := by
  have hm : 0 ≤ M / 2 := by grind
  have hp := Rat.mul_nonneg hm (sumSq_nonneg (u + w*y) (v - w*x))
  have hn := Rat.mul_nonneg hm (sumSq_nonneg (u - w*y) (v + w*x))
  rw [← residual_plus] at hp
  rw [← residual_minus] at hn
  grind

theorem equality_plus (M w x y u v : Rat) (hM : 0 < M) :
    energy M w x y u v = w * turn M x y u v ↔
      u = -(w*y) ∧ v = w*x := by
  have hm : M / 2 ≠ 0 := by grind
  have h := residual_plus M w x y u v
  have hz := Rat.mul_eq_zero (a := M / 2) (b := sumSq (u + w*y) (v - w*x))
  have hs := sumSq_zero (u + w*y) (v - w*x)
  grind

theorem equality_minus (M w x y u v : Rat) (hM : 0 < M) :
    energy M w x y u v = -(w * turn M x y u v) ↔
      u = w*y ∧ v = -(w*x) := by
  have hm : M / 2 ≠ 0 := by grind
  have h := residual_minus M w x y u v
  have hz := Rat.mul_eq_zero (a := M / 2) (b := sumSq (u - w*y) (v + w*x))
  have hs := sumSq_zero (u - w*y) (v + w*x)
  grind

/-- A real 2×2 infinitesimal generator preserving every squared norm has
the single form kJ. Periodicity of the group is a separate argument. -/
theorem generator_form (a b c d : Rat)
    (hp : ∀ x y : Rat, x*(a*x+b*y) + y*(c*x+d*y) = 0) :
    a = 0 ∧ d = 0 ∧ b = -c := by
  have hx := hp 1 0
  have hy := hp 0 1
  have hxy := hp 1 1
  grind

/-- r = β̇. Express primed velocities in the old frame by undoing the
instantaneous orthogonal rotation. The connection A is q★ V / ℏ. -/
theorem local_reference (k A r x y u v : Rat) :
    ((u - k*r*y) + k*(A+r)*y, (v + k*r*x) - k*(A+r)*x) =
    (u + k*A*y, v - k*A*x) := by
  apply Prod.ext <;> dsimp <;> grind

/- In the coupled case u,v are coordinate velocities. Mechanical velocities
are u+κVy and v−κVx. Here k denotes the full factor κ including units.
The source is minus the partial derivative of the matter Lagrangian in V. -/
theorem source_factor (M k V x y u v : Rat) :
    -(M * ((u + k*V*y)*(k*y) + (v - k*V*x)*(-k*x))) =
      k * turn M x y (u + k*V*y) (v - k*V*x) := by
  unfold turn
  grind

theorem voltage_hamiltonian (M w k V x y u v : Rat) :
    let a := u + k*V*y
    let b := v - k*V*x
    M*(a*u+b*v) - M*(a*a+b*b-w*w*(x*x+y*y))/2 =
      energy M w x y a b + k*V*turn M x y a b := by
  unfold energy turn
  grind

theorem worked_example :
    energy 2 3 2 0 0 3 = 45 ∧ turn 2 2 0 0 3 = 12 ∧
    ((45 : Rat) + 3*12)/(2*45) = 9/10 ∧
    ((45 : Rat) - 3*12)/(2*45) = 1/10 := by
  unfold energy turn
  grind

theorem neutron_labels :
    ((2 : Int) - 1 - 1, (1 : Int) + 1 + 1) = (0,3) ∧
    ((-2 : Int) + 1 + 1, (-1 : Int) - 1 - 1) = (0,-3) := by decide

end InternalRotation
