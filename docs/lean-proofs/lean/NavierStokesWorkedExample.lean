import InfinitelyDivisibleOwnPowers

/-!
# Worked example: the Navier–Stokes law

This is a worked example of `InfinitelyDivisibleOwnPowers`, and it carries nothing in the general proofs.

The fluid has a speed with one part for each direction, and a pressure. `d` is the number of directions, any
number; three is the usual one. `ν` is the friction. The law is, for each direction `i`,

  change of speed `i` in time + the flow moving speed `i` along + the push of the pressure - friction = 0,

and nothing is made or lost: the rates of change of each speed along its own direction add up to 0.
There is no outside force, and there are no walls.

The main theorem, `navier_stokes_worked_example`, says:

1. Give the speed the power `α`, the size `-β`, the time `-γ`, the pressure `π`, and leave the friction
   alone. The four terms have the powers `α + γ`, `2α + β`, `π + β` and `α + 2β`. They are the same exactly
   when `α = β`, `γ = 2β` and `π = 2β`. So the change is not chosen: the law fixes it, apart from writing
   `N^β` as a new `N`. With `β = 1` it is: speed times `N`, size over `N`, time over `N^2`, pressure times `N^2`.
2. With that change the law meets all four constraints, for every direction, and `N` comes out in front as
   `N^3`. The other line of the law meets them too, with `N^2`.
3. A flow obeys the law exactly when the changed flow does.
4. Add something left over, a number `B` that `N` does not change: then no factor at all comes out.

It says nothing about whether one flow, once started, can be differentiated as often as you like for all
time. That is the open question, and it is not answered here.
-/

open InfinitelyDivisibleOwnPowers

namespace NavierStokesWorkedExample

variable {d : ℕ}

/-! ## The fluid -/

/-- When and where: number 0 is the time, the numbers after it are the distances along each direction. -/
abbrev Place (d : ℕ) := Fin (d + 1) → ℝ

/-- A flow: number 0 is the pressure, the numbers after it are the speeds along each direction. -/
abbrev Flow (d : ℕ) := Fin (d + 1) → Place d → ℝ

def speed (i : Fin d) (Y : Flow d × Place d) : ℝ := Y.1 i.succ Y.2

def pressure (Y : Flow d × Place d) : ℝ := Y.1 0 Y.2

/-- The change of speed `i` in time. -/
noncomputable def inTime (i : Fin d) : Flow d × Place d → ℝ := D 0 (speed i)

/-- The flow moving speed `i` along. -/
noncomputable def byFlow (i : Fin d) (Y : Flow d × Place d) : ℝ := ∑ j : Fin d, speed j Y * D j.succ (speed i) Y

/-- The push of the pressure. -/
noncomputable def byPressure (i : Fin d) : Flow d × Place d → ℝ := D i.succ pressure

/-- Friction. -/
noncomputable def byFriction (ν : ℝ) (i : Fin d) (Y : Flow d × Place d) : ℝ :=
  -ν * ∑ j : Fin d, D j.succ (D j.succ (speed i)) Y

/-- The law for direction `i` reads `law ν i = 0`. -/
noncomputable def law (ν : ℝ) (i : Fin d) (Y : Flow d × Place d) : ℝ :=
  inTime i Y + byFlow i Y + byPressure i Y + byFriction ν i Y

/-- Nothing made or lost reads `made = 0`. -/
noncomputable def made (Y : Flow d × Place d) : ℝ := ∑ j : Fin d, D j.succ (speed j) Y

/-- A flow that obeys the law everywhere and at every time. -/
def Obeys (ν : ℝ) (f : Flow d) : Prop := ∀ x, (∀ i, law ν i (f, x) = 0) ∧ made (f, x) = 0

/-! ## The change by N -/

/-- Time has the power `-γ`, every distance `-β`. -/
def placePower (β γ : ℤ) : Fin (d + 1) → ℤ := Fin.cons (-γ) fun _ => -β

/-- The pressure has the power `π`, every speed `α`. -/
def flowPower (α π : ℤ) : Fin (d + 1) → ℤ := Fin.cons π fun _ => α

/-- The changed flow. -/
noncomputable def changedFlow (α β γ π : ℤ) (N : ℝ) (f : Flow d) : Flow d :=
  fun j => zoomed (placePower β γ) (flowPower α π j) N (f j)

/-- The flow and the place change together. -/
noncomputable def change (α β γ π : ℤ) : ℝ → Flow d × Place d → Flow d × Place d :=
  together (changedFlow α β γ π) (placePower β γ)

/-! ## The power of each term -/

theorem same_power {V J : Type} {S : ℝ → V → V} {s : Finset J} {T : J → V → ℝ} {m : ℤ}
    (h : ∀ j ∈ s, HasPower S (T j) m) : HasPower S (fun Y => ∑ j ∈ s, T j Y) m := fun N hN Y => by
  simp only [Finset.smul_sum]
  exact Finset.sum_congr rfl fun j hj => h j hj N hN Y

theorem add_power {V : Type} {S : ℝ → V → V} {T B : V → ℝ} {m : ℤ} (hT : HasPower S T m)
    (hB : HasPower S B m) : HasPower S (fun Y => T Y + B Y) m := fun N hN Y => by
  simp only [hT N hN Y, hB N hN Y, smul_add]

theorem number_power {V : Type} (S : ℝ → V → V) (B : ℝ) : HasPower S (fun _ => B) 0 := fun N _ _ => by simp

section Powers

variable (α β γ π : ℤ)

theorem speed_power (i : Fin d) : HasPower (change α β γ π) (speed i) α :=
  power_of_value (placePower β γ) (flowPower α π) i.succ

theorem pressure_power : HasPower (change (d := d) α β γ π) pressure π :=
  power_of_value (placePower β γ) (flowPower α π) 0

theorem along_power {T : Flow d × Place d → ℝ} {m : ℤ} (h : HasPower (change α β γ π) T m) (j : Fin d) :
    HasPower (change α β γ π) (D j.succ T) (m + β) := by
  rw [show m + β = m - placePower β γ j.succ by simp [placePower]]
  exact power_of_derivative h j.succ

theorem inTime_power (i : Fin d) : HasPower (change α β γ π) (inTime i) (α + γ) := by
  rw [show α + γ = α - placePower (d := d) β γ 0 by simp [placePower]]
  exact power_of_derivative (speed_power α β γ π i) 0

theorem byFlow_power (i : Fin d) : HasPower (change α β γ π) (byFlow i) (2 * α + β) :=
  same_power fun j _ => by
    have := power_of_product (speed_power α β γ π j) (along_power α β γ π (speed_power α β γ π i) j)
    rwa [← add_assoc, ← two_mul] at this

theorem byPressure_power (i : Fin d) : HasPower (change α β γ π) (byPressure i) (π + β) :=
  along_power α β γ π (pressure_power α β γ π) i

theorem byFriction_power (ν : ℝ) (i : Fin d) : HasPower (change α β γ π) (byFriction ν i) (α + 2 * β) := by
  have h1 := power_of_product (number_power (change (d := d) α β γ π) (-ν)) (same_power (s := Finset.univ)
    fun j _ => along_power α β γ π (along_power α β γ π (speed_power α β γ π i) j) j)
  rwa [zero_add, add_assoc, ← two_mul] at h1

end Powers

/-! ## The law -/

/-- Speed times `N`, size over `N`, time over `N^2`, pressure times `N^2`. -/
noncomputable abbrev zoom : ℝ → Flow d × Place d → Flow d × Place d := change 1 1 2 2

theorem law_power (ν : ℝ) (i : Fin d) : HasPower zoom (law ν i) 3 :=
  add_power (add_power (add_power (inTime_power 1 1 2 2 i) (byFlow_power 1 1 2 2 i))
    (byPressure_power 1 1 2 2 i)) (byFriction_power 1 1 2 2 ν i)

theorem made_power : HasPower (zoom (d := d)) made 2 :=
  same_power fun j _ => along_power 1 1 2 2 (speed_power 1 1 2 2 j) j

/-- The law is not 0 for every flow: a pressure that grows along direction `i`, with no speed. -/
theorem law_not_zero (ν : ℝ) (i : Fin d) : ∃ Y, law ν i Y ≠ 0 := by
  refine ⟨(fun j x => if j = 0 then x i.succ else 0, 0), ?_⟩
  simp [law, inTime, byFlow, byPressure, byFriction, D, speed, pressure]

/-- Nor is the other line: a speed that grows along its own direction. -/
theorem made_not_zero (i : Fin d) : ∃ Y : Flow d × Place d, made Y ≠ 0 := by
  refine ⟨(fun j x => if j = i.succ then x i.succ else 0, 0), ?_⟩
  have : ∀ j : Fin d, D j.succ (speed j) ((fun j x => if j = i.succ then x i.succ else 0 : Flow d), 0) =
      if j = i then 1 else 0 := fun j => by
    by_cases h : j = i
    · subst h; simp [D, speed]
    · simp [D, speed, h]
  simp [made, this]

theorem meets_of_power {R : Flow d × Place d → ℝ} {p : ℕ} (hp : p ≠ 0) (h0 : ∃ Y, R Y ≠ 0)
    (h : HasPower zoom R p) : MeetsFour zoom R :=
  (meets_four_iff fun Y => by simpa using h 1 one_ne_zero Y).mpr ⟨h0, p, hp, h⟩

theorem obeys_iff (ν : ℝ) {N : ℝ} (hN : N ≠ 0) (f : Flow d) :
    Obeys ν (changedFlow 1 1 2 2 N f) ↔ Obeys ν f := by
  have h1 : ∀ x : Place d, ((∀ i, law ν i (changedFlow 1 1 2 2 N f, moved (placePower 1 2) N x) = 0) ∧
      made (changedFlow 1 1 2 2 N f, moved (placePower 1 2) N x) = 0) ↔
      ((∀ i, law ν i (f, x) = 0) ∧ made (f, x) = 0) := fun x =>
    and_congr (forall_congr' fun i => law_kept (law_power ν i) hN (f, x)) (law_kept made_power hN (f, x))
  constructor
  · exact fun h x => (h1 x).mp (h _)
  · intro h x
    have h2 := (h1 (moved (placePower 1 2) N⁻¹ x)).mpr (h _)
    have h3 := moved_back (placePower 1 2) (inv_ne_zero hN) x
    rw [inv_inv] at h3
    rwa [h3] at h2

/-! ## The main theorem -/

/-- **The Navier–Stokes law meets the four constraints.** -/
theorem navier_stokes_worked_example (ν : ℝ) (i : Fin d) :
    (∀ α β γ π : ℤ,
      HasPower (change α β γ π) (inTime i) (α + γ) ∧
      HasPower (change α β γ π) (byFlow i) (2 * α + β) ∧
      HasPower (change α β γ π) (byPressure i) (π + β) ∧
      HasPower (change α β γ π) (byFriction ν i) (α + 2 * β) ∧
      ((α + γ = α + 2 * β ∧ 2 * α + β = α + 2 * β ∧ π + β = α + 2 * β) ↔
        (α = β ∧ γ = 2 * β ∧ π = 2 * β))) ∧
    (MeetsFour zoom (law ν i) ∧ HasPower zoom (law ν i) 3 ∧
      MeetsFour (zoom (d := d)) made ∧ HasPower (zoom (d := d)) made 2) ∧
    (∀ N : ℝ, N ≠ 0 → ∀ f : Flow d, Obeys ν (changedFlow 1 1 2 2 N f) ↔ Obeys ν f) ∧
    (∀ B : ℝ, B ≠ 0 → ¬ ∃ c, ComesOut zoom (fun Y => law ν i Y + B) c) :=
  ⟨fun α β γ π => ⟨inTime_power α β γ π i, byFlow_power α β γ π i, byPressure_power α β γ π i,
      byFriction_power α β γ π ν i, by omega⟩,
    ⟨meets_of_power (p := 3) (by norm_num) (law_not_zero ν i) (law_power ν i), law_power ν i,
      meets_of_power (p := 2) (by norm_num) (made_not_zero i) made_power, made_power⟩,
    fun _ hN f => obeys_iff ν hN f,
    fun B hB => two_powers (by norm_num) (law_power ν i) (number_power _ B) (law_not_zero ν i)
      ⟨(0, 0), hB⟩⟩

end NavierStokesWorkedExample
