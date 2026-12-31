import NavierStokesWorkedExample

/-!
# Two more relationships: the flows are connected, and the flow is continuous

This goes on from the worked example and carries nothing in the general proofs. The change by `N` is the one
the law fixes: speed times `N`, size over `N`, time over `N^2`, pressure times `N^2`.

The main theorem, `connected_and_continuous`, says:

1. Any flow is joined to any other. Take the flows without jumps that obey the law at every time after the
   start. From any one of them you can go to any other without lifting the pencil, and every flow on the way
   is one of them too. The road is the change by `N` itself: `N` from 1 down to 0 takes a flow to rest.
2. Each flow is one unbroken line from its start: speed now - speed at the start - all the change in between
   = 0. The left side meets the four constraints, with `N^1`. It is 0 for every flow whose speed changes at a
   rate that can be added up. Two flows with the same start still have the same start after the change.
3. The flow is continuous: speed there - speed here goes to 0 as the two places close up. The difference
   meets the four constraints, with `N^1`. The changed flow has no jumps exactly when the flow has none.

In 2 and 3 the constraints are met by the relationship whatever the flow does, so they do not show that a
flow has no jumps. In 1 "obey the law at every time after the start, without jumps" is what the flows are
taken to do; whether every start leads to such a flow is the open question, and it is not answered here.
-/

open Filter Topology MeasureTheory InfinitelyDivisibleOwnPowers NavierStokesWorkedExample

namespace NavierStokesConnected

variable {d : ℕ}

/-! ## Any flow is joined to any other -/

/-- The flows without jumps that obey the law at every time after the start, time 0. -/
def Lasting (d : ℕ) (ν : ℝ) : Set (Fin (d + 1) → C(Place d, ℝ)) :=
  {f | ∀ x : Place d, 0 < x 0 → (∀ i, law ν i (fun j => f j, x) = 0) ∧ made (fun j => f j, x) = 0}

theorem changed_apply (N : ℝ) (f : Flow d) (j : Fin (d + 1)) (x : Place d) :
    changedFlow 1 1 2 2 N f j x = N ^ (if j = 0 then 2 else 1) *
      f j fun k => N ^ (if k = 0 then 2 else 1) * x k := by
  have h1 : N ^ flowPower (d := d) 1 2 j = N ^ (if j = 0 then 2 else 1) := by
    refine Fin.cases ?_ (fun i => ?_) j
    · simp only [flowPower, Fin.cons_zero, ite_true]; exact zpow_natCast N 2
    · simp [flowPower]
  have h2 : ∀ k, N⁻¹ ^ placePower (d := d) 1 2 k = N ^ (if k = 0 then 2 else 1) := fun k => by
    refine Fin.cases ?_ (fun i => ?_) k
    · simp only [placePower, Fin.cons_zero, ite_true, zpow_neg, inv_zpow, inv_inv]; exact zpow_natCast N 2
    · simp [placePower]
  have h3 : moved (placePower (d := d) 1 2) N⁻¹ x = fun k => N ^ (if k = 0 then 2 else 1) * x k :=
    funext fun k => by rw [moved, h2]
  simp only [changedFlow, zoomed, h1, h3, smul_eq_mul]

theorem changed_continuous (f : Fin (d + 1) → C(Place d, ℝ)) (j : Fin (d + 1)) :
    Continuous fun Y : ℝ × Place d => changedFlow 1 1 2 2 Y.1 (fun j => f j) j Y.2 := by
  simp only [changed_apply]
  fun_prop

/-- The road from rest, `N = 0`, to the flow itself, `N = 1`. -/
noncomputable def road (f : Fin (d + 1) → C(Place d, ℝ)) (N : ℝ) : Fin (d + 1) → C(Place d, ℝ) := fun j =>
  ⟨changedFlow 1 1 2 2 N (fun j => f j) j, (changed_continuous f j).comp (by fun_prop : Continuous fun x => (N, x))⟩

theorem rest_lasting (ν : ℝ) : (0 : Fin (d + 1) → C(Place d, ℝ)) ∈ Lasting d ν := fun x _ => by
  simp [law, made, inTime, byFlow, byPressure, byFriction, D, speed, pressure]

theorem road_lasting {ν : ℝ} {f : Fin (d + 1) → C(Place d, ℝ)} (hf : f ∈ Lasting d ν) {N : ℝ} (hN : N ≠ 0) :
    road f N ∈ Lasting d ν := by
  intro x hx
  have hN' := inv_ne_zero hN
  have h3 := moved_back (placePower (d := d) 1 2) hN' x
  rw [inv_inv] at h3
  have ht : 0 < moved (placePower (d := d) 1 2) N⁻¹ x 0 := by
    simp only [moved, placePower, Fin.cons_zero]
    exact mul_pos (Even.zpow_pos (by decide) hN') hx
  obtain ⟨h1, h2⟩ := hf _ ht
  have h4 : ∀ {R : Flow d × Place d → ℝ} {m : ℤ}, HasPower zoom R m →
      R (fun j => f j, moved (placePower 1 2) N⁻¹ x) = 0 → R (fun j => road f N j, x) = 0 := fun {R m} hR h0 => by
    have h5 := (law_kept hR hN (fun j => f j, moved (placePower 1 2) N⁻¹ x)).mpr h0
    simp only [change, together, h3] at h5
    exact h5
  exact ⟨fun i => h4 (law_power ν i) (h1 i), h4 made_power h2⟩

theorem flows_connected (d : ℕ) (ν : ℝ) : IsPathConnected (Lasting d ν) := by
  refine ⟨0, rest_lasting ν, fun f hf => JoinedIn.ofLine (f := road f) ?_ ?_ ?_ ?_⟩
  · refine (continuous_pi fun j => ContinuousMap.continuous_of_continuous_uncurry _ ?_).continuousOn
    exact changed_continuous f j
  · funext j; ext x
    show changedFlow 1 1 2 2 0 (fun j => f j) j x = 0
    rw [changed_apply]; split <;> simp
  · funext j; ext x
    show changedFlow 1 1 2 2 1 (fun j => f j) j x = f j x
    rw [changed_apply]; simp
  · rintro _ ⟨N, -, rfl⟩
    by_cases hN : N = 0
    · subst hN
      convert rest_lasting ν
      funext j; ext x
      show changedFlow 1 1 2 2 0 (fun j => f j) j x = 0
      rw [changed_apply]; split <;> simp
    · exact road_lasting hf hN

/-! ## Each flow is one unbroken line from its start -/

/-- Speed `i` now, less the speed at the start, less all the change in between. -/
noncomputable def fromStart (i : Fin d) (Y : Flow d × Place d) : ℝ :=
  speed i Y - speed i (Y.1, Function.update Y.2 0 0) - I 0 (inTime i) Y

theorem fromStart_power (i : Fin d) : HasPower zoom (fromStart i) 1 := by
  intro N hN Y
  have h1 := speed_power 1 1 2 2 i N hN Y
  have h2 := speed_power 1 1 2 2 i N hN (Y.1, Function.update Y.2 0 0)
  have h3 := power_of_integral (inTime_power 1 1 2 2 i) 0 N hN Y
  have h4 : change (d := d) 1 1 2 2 N (Y.1, Function.update Y.2 0 0) =
      ((zoom N Y).1, Function.update (zoom N Y).2 0 0) := by
    have h5 := update_moved (placePower (d := d) 1 2) N Y.2 0 0
    rw [mul_zero] at h5
    simp only [change, together, h5]
  rw [h4] at h2
  have h6 : (1 + 2 + placePower (d := d) 1 2 0 : ℤ) = 1 := by simp [placePower]
  simp only [h6] at h3
  simp only [fromStart, smul_sub]
  exact congrArg₂ _ (congrArg₂ _ h1 h2) h3

theorem fromStart_zero (i : Fin d) (f : Flow d) (x : Place d)
    (hd : ∀ s ∈ Set.uIcc 0 (x 0), DifferentiableAt ℝ (fun s => f i.succ (Function.update x 0 s)) s)
    (hi : IntervalIntegrable (deriv fun s => f i.succ (Function.update x 0 s)) volume 0 (x 0)) :
    fromStart i (f, x) = 0 := by
  have h1 := intervalIntegral.integral_deriv_eq_sub hd hi
  simp only [fromStart, I, inTime, D, speed, Function.update_idem, Function.update_self]
  rw [h1, Function.update_eq_self, sub_self]

/-- It is not 0 for every flow: a speed that jumps after the start leaves the jump over. -/
theorem fromStart_not_zero (i : Fin d) : ∃ Y, fromStart i Y ≠ 0 := by
  refine ⟨(fun _ x => if 0 < x 0 then 1 else 0, fun _ => 1), ?_⟩
  have h1 : I 0 (inTime i) ((fun _ x => if 0 < x 0 then 1 else 0 : Flow d), fun _ => 1) = 0 := by
    refine intervalIntegral.integral_zero_ae (Eventually.of_forall fun s hs => ?_)
    have hs0 : 0 < s := by
      rw [Set.uIoc_of_le zero_le_one] at hs; exact hs.1
    simp only [inTime, D, speed, Function.update_self]
    refine (((hasDerivAt_const s (1 : ℝ)).congr_of_eventuallyEq ?_)).deriv
    filter_upwards [Ioi_mem_nhds hs0] with r hr
    simp [Set.mem_Ioi.mp hr]
  simp [fromStart, h1, speed]

theorem same_start (N : ℝ) (f g : Flow d) (h : ∀ j x, x 0 = 0 → f j x = g j x) (j : Fin (d + 1)) (x : Place d)
    (hx : x 0 = 0) : changedFlow 1 1 2 2 N f j x = changedFlow 1 1 2 2 N g j x := by
  rw [changed_apply, changed_apply, h j _ (by simp [hx])]

/-! ## The flow is continuous -/

/-- Speed `i` there, less speed `i` here. -/
def difference (i : Fin d) (Y : Flow d × Place d × Place d) : ℝ := Y.1 i.succ Y.2.2 - Y.1 i.succ Y.2.1

/-- The flow and both places change together. -/
noncomputable def zoomTwo (N : ℝ) (Y : Flow d × Place d × Place d) : Flow d × Place d × Place d :=
  (changedFlow 1 1 2 2 N Y.1, moved (placePower 1 2) N Y.2.1, moved (placePower 1 2) N Y.2.2)

theorem difference_power (i : Fin d) : HasPower zoomTwo (difference i) 1 := fun N hN Y => by
  have h1 := speed_power 1 1 2 2 i N hN (Y.1, Y.2.1)
  have h2 := speed_power 1 1 2 2 i N hN (Y.1, Y.2.2)
  simp only [difference, smul_sub]
  exact congrArg₂ _ h2 h1

theorem difference_not_zero (i : Fin d) : ∃ Y, difference i Y ≠ 0 :=
  ⟨(fun _ x => x 0, 0, fun _ => 1), by simp [difference]⟩

theorem no_jumps_kept {N : ℝ} (hN : N ≠ 0) (f : Flow d) :
    (∀ j, Continuous (changedFlow 1 1 2 2 N f j)) ↔ ∀ j, Continuous (f j) := by
  have h1 : ∀ (M : ℝ) (g : Flow d), (∀ j, Continuous (g j)) → ∀ j, Continuous (changedFlow 1 1 2 2 M g j) :=
    fun M g hg j => (changed_continuous (fun j => ⟨g j, hg j⟩) j).comp (by fun_prop : Continuous fun x => (M, x))
  refine ⟨fun h => ?_, h1 N f⟩
  have h2 : changedFlow 1 1 2 2 N⁻¹ (changedFlow 1 1 2 2 N f) = f := by
    funext j x
    simp only [changed_apply, ← mul_assoc, ← mul_pow, inv_mul_cancel₀ hN, mul_inv_cancel₀ hN, one_pow, one_mul]
  rw [← h2]
  exact h1 _ _ h

/-! ## The main theorem -/

/-- **The flows are connected, and the flow is continuous.** -/
theorem connected_and_continuous (ν : ℝ) (i : Fin d) :
    IsPathConnected (Lasting d ν) ∧
    ((MeetsFour zoom (fromStart i) ∧ HasPower zoom (fromStart i) 1) ∧
      (∀ (f : Flow d) (x : Place d),
        (∀ s ∈ Set.uIcc 0 (x 0), DifferentiableAt ℝ (fun s => f i.succ (Function.update x 0 s)) s) →
        IntervalIntegrable (deriv fun s => f i.succ (Function.update x 0 s)) volume 0 (x 0) →
        fromStart i (f, x) = 0) ∧
      (∀ (N : ℝ) (f g : Flow d), (∀ j x, x 0 = 0 → f j x = g j x) →
        ∀ j x, x 0 = 0 → changedFlow 1 1 2 2 N f j x = changedFlow 1 1 2 2 N g j x)) ∧
    ((MeetsFour zoomTwo (difference i) ∧ HasPower zoomTwo (difference i) 1) ∧
      (∀ N : ℝ, N ≠ 0 → ∀ f : Flow d,
        (∀ j, Continuous (changedFlow 1 1 2 2 N f j)) ↔ ∀ j, Continuous (f j))) :=
  ⟨flows_connected d ν,
    ⟨⟨meets_of_power (p := 1) one_ne_zero (fromStart_not_zero i) (fromStart_power i), fromStart_power i⟩,
      fromStart_zero i, same_start⟩,
    ⟨⟨(meets_four_iff fun Y => by simpa using difference_power i 1 one_ne_zero Y).mpr
        ⟨difference_not_zero i, 1, one_ne_zero, difference_power i⟩, difference_power i⟩,
      fun _ hN f => no_jumps_kept hN f⟩⟩

end NavierStokesConnected
