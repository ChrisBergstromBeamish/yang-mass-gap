import Std

/-!
# MassGapCore: finite and rational certificates for Document 4

This file proves algebraic implications and exact counterexamples. It does not
construct a Hilbert space, a closed quadratic form, a continuum field theory or
the Yang--Mills identification. The physical excitation class must be supplied.
In a spectral application that class consists of normalized states orthogonal
to the entire vacuum subspace, not merely states different from one vacuum
vector. Integer action is imposed only on mode/eigenvalue labels below; it is
not asserted for the expectation of action in a general superposition.
-/

namespace MassGapCore

universe u

/- L01. A candidate-history occupancy implication. The kernel and vacuum
   criteria are explicit premises. Strict positivity is not yet a uniform gap. -/
theorem positive_action_from_vacuum_kernel
    {X : Type u} (sector empty vacuum : X -> Prop) (action : X -> Rat)
    (hkernel : forall x, sector x -> (action x = 0 <-> empty x))
    (hzero : forall x, sector x -> (empty x -> vacuum x))
    (x : X) (hs : sector x) (hn : Not (vacuum x)) (ha : 0 <= action x) :
    0 < action x /\ Not (empty x) := by
  have hne : action x ≠ 0 := by
    intro h
    exact hn (hzero x hs ((hkernel x hs).mp h))
  constructor
  · exact Rat.lt_of_le_of_ne ha (Ne.symm hne)
  · intro h
    exact hn (hzero x hs h)

/- L02. A positive mode action quantum and an occupied natural-number label. -/
def quantizedAction (unit : Rat) (n : Nat) : Rat := unit * (n : Rat)

theorem quantized_mode_action_floor (unit : Rat) (n : Nat)
    (hu : 0 < unit) (hn : n ≠ 0) : unit <= quantizedAction unit n := by
  have hn1 : 1 <= n := by omega
  have hcast : (1 : Rat) <= (n : Rat) := Rat.natCast_le_natCast.mpr hn1
  have hdiff : 0 <= (n : Rat) - 1 := by grind
  have hp := Rat.mul_nonneg (Rat.le_of_lt hu) hdiff
  unfold quantizedAction
  grind

theorem zero_label_has_zero_action (unit : Rat) : quantizedAction unit 0 = 0 := by
  simp [quantizedAction]

theorem positive_quantized_action_has_nonzero_label (unit : Rat) (n : Nat)
    (hpos : 0 < quantizedAction unit n) : n ≠ 0 := by
  intro h
  subst n
  simp [quantizedAction] at hpos

theorem signed_labels_can_cancel :
    (1 : Int) ≠ 0 /\ (-1 : Int) ≠ 0 /\ (1 : Int) + (-1) = 0 := by
  decide

/- L03. A fixed upper radius and lower wave speed give a frequency bound.
   omega*radius >= speedMin is the supplied modal relation; positive geometry
   alone does not establish a uniform radius cap. -/
theorem frequency_floor_from_radius_cap
    (omega radius radiusMax speedMin : Rat)
    (hw : 0 <= omega) (hR : 0 < radiusMax)
    (hr : radius <= radiusMax) (hmode : speedMin <= omega * radius) :
    speedMin / radiusMax <= omega := by
  have hdiff : 0 <= radiusMax - radius := by grind
  have hp := Rat.mul_nonneg hw hdiff
  apply Rat.not_lt.mp
  intro hbad
  have bad := (Rat.lt_div_iff hR).mp hbad
  grind

theorem frequency_floor_positive (speedMin radiusMax : Rat)
    (hv : 0 < speedMin) (hR : 0 < radiusMax) : 0 < speedMin / radiusMax := by
  apply (Rat.lt_div_iff hR).mpr
  grind

/- A radius that grows inversely with a proposed bound defeats that bound.
   The relation omega*radius=1 has positive omega below every B>0. -/
theorem unbounded_radius_obstruction (bound : Rat) (hb : 0 < bound) :
    Exists fun omega : Rat => Exists fun radius : Rat =>
      0 < omega /\ 0 < radius /\ omega < bound /\ omega * radius = 1 := by
  refine Exists.intro (bound / 2) (Exists.intro (2 / bound) ?_)
  have hbn : bound ≠ 0 := Rat.ne_of_gt hb
  have hr : 0 < 2 / bound := by
    apply (Rat.lt_div_iff hb).mpr
    grind
  have hc : (2 / bound) * bound = 2 := Rat.div_mul_cancel hbn
  refine And.intro (by grind) (And.intro hr (And.intro (by grind) ?_))
  grind

/- L03/L04. Finite nonnegative modal actions. -/
structure Mode where
  action : Rat
  frequency : Rat

def actionSum : List Mode -> Rat
  | [] => 0
  | m :: ms => m.action + actionSum ms

def energySum : List Mode -> Rat
  | [] => 0
  | m :: ms => m.frequency * m.action + energySum ms

theorem finite_mode_sum_bound (modes : List Mode) (frequencyMin : Rat)
    (hall : forall m, m ∈ modes -> 0 <= m.action /\ frequencyMin <= m.frequency) :
    frequencyMin * actionSum modes <= energySum modes := by
  induction modes with
  | nil => simp [actionSum, energySum]
  | cons m ms ih =>
    have hm := hall m (by simp)
    have hrest : forall a, a ∈ ms -> 0 <= a.action /\ frequencyMin <= a.frequency := by
      intro a ha
      exact hall a (by simp [ha])
    have hi := ih hrest
    have hd : 0 <= m.frequency - frequencyMin := by grind
    have hp := Rat.mul_nonneg hd hm.1
    simp only [actionSum, energySum]
    grind

theorem finite_modes_positive_floor (modes : List Mode) (frequencyMin actionMin : Rat)
    (hw : 0 < frequencyMin) (ha : 0 < actionMin)
    (hall : forall m, m ∈ modes -> 0 <= m.action /\ frequencyMin <= m.frequency)
    (hsum : actionMin <= actionSum modes) :
    frequencyMin * actionMin <= energySum modes /\ 0 < frequencyMin * actionMin := by
  have hbound := finite_mode_sum_bound modes frequencyMin hall
  have hd : 0 <= actionSum modes - actionMin := by grind
  have hp := Rat.mul_nonneg (Rat.le_of_lt hw) hd
  constructor
  · grind
  · exact Rat.mul_pos hw ha

/- L04. A relative lower bound on the complete binding/cross-sector remainder
   preserves a fraction of the positive store. No sign of binding is assumed. -/
theorem complete_energy_with_relative_binding
    (positiveStore binding total beta delta0 : Rat)
    (hd : 0 < delta0) (hs : delta0 <= positiveStore)
    (_hb0 : 0 <= beta) (hb1 : beta < 1)
    (hbind : -(beta * positiveStore) <= binding)
    (htotal : total = positiveStore + binding) :
    (1-beta)*delta0 <= total /\ 0 < (1-beta)*delta0 := by
  have hp : 0 < 1-beta := by grind
  have hdiff : 0 <= positiveStore - delta0 := by grind
  have hm := Rat.mul_nonneg (Rat.le_of_lt hp) hdiff
  constructor
  · grind
  · exact Rat.mul_pos hp hd

theorem assembled_finite_mode_gap
    (modes : List Mode) (frequencyMin actionMin beta binding total : Rat)
    (hw : 0 < frequencyMin) (ha : 0 < actionMin)
    (hall : forall m, m ∈ modes -> 0 <= m.action /\ frequencyMin <= m.frequency)
    (hsum : actionMin <= actionSum modes)
    (hb0 : 0 <= beta) (hb1 : beta < 1)
    (hbind : -(beta * energySum modes) <= binding)
    (htotal : total = energySum modes + binding) :
    (1-beta)*(frequencyMin*actionMin) <= total /\
      0 < (1-beta)*(frequencyMin*actionMin) := by
  have hf := finite_modes_positive_floor modes frequencyMin actionMin hw ha hall hsum
  exact complete_energy_with_relative_binding
    (energySum modes) binding total beta (frequencyMin*actionMin)
    hf.2 hf.1 hb0 hb1 hbind htotal

theorem worked_gap_value :
    (1-(1 : Rat)/4)*(2*1) = 3/2 /\ (0 : Rat) < 3/2 := by
  constructor <;> grind

theorem full_binding_cancellation :
    (1 : Rat) > 0 /\ (1 : Rat) + (-1) = 0 := by
  constructor <;> grind

/- L05. Finite mixtures whose entire support satisfies a lower bound inherit
   it. Here action is probability weight and frequency is support energy.
   This is not a theorem about coherent cross terms or continuum closure. -/
theorem finite_excited_support_mixture_floor (states : List Mode) (delta : Rat)
    (hnorm : actionSum states = 1)
    (hsupport : forall s, s ∈ states -> 0 <= s.action /\ delta <= s.frequency) :
    delta <= energySum states := by
  have h := finite_mode_sum_bound states delta hsupport
  rw [hnorm] at h
  simpa using h

/- In these weighted rows, `action` stores a probability and `frequency`
   stores an action eigenvalue. Thus energySum is the action expectation.
   Its value need not be integral, but excited support gives the same floor. -/
theorem quantized_excited_mixture_action_floor (states : List Mode) (unit : Rat)
    (hu : 0 < unit) (hnorm : actionSum states = 1)
    (hsupport : forall s, s ∈ states -> 0 <= s.action /\
      Exists fun n : Nat => n ≠ 0 /\ s.frequency = quantizedAction unit n) :
    unit <= energySum states := by
  apply finite_excited_support_mixture_floor states unit hnorm
  intro s hs
  obtain ⟨hw, n, hn, heq⟩ := hsupport s hs
  refine And.intro hw ?_
  rw [heq]
  exact quantized_mode_action_floor unit n hu hn

/- Each mode action is unit*n with n>=1, but its mixture expectation need not
   be an integer. This general two-state example has weights p and 1-p. -/
theorem fractional_action_expectation_example :
    (1/2 : Rat)*1 + (1/2 : Rat)*2 = 3/2 /\
      (1 : Rat) <= 3/2 := by
  constructor <;> grind

theorem vacuum_admixture_below_excited_level (p excitedEnergy : Rat)
    (hp0 : 0 < p) (hp1 : p < 1) (he : 0 < excitedEnergy) :
    0 < p*excitedEnergy /\ p*excitedEnergy < excitedEnergy := by
  have hdiff : 0 < 1-p := by grind
  have hprod := Rat.mul_pos hdiff he
  constructor
  · exact Rat.mul_pos hp0 he
  · grind

/- A positive semidefinite quadratic form with both coordinate-basis energies
   equal to one can still vanish on a nonzero coherent combination. The vector
   (1,1) is not normalized here; its nonzero norm and zero energy already refute
   q(v)>=delta*normSq(v) for every positive delta. -/
def coherentEnergy (x y : Rat) : Rat := x*x - 2*x*y + y*y
def coordinateNormSq (x y : Rat) : Rat := x*x + y*y

theorem coherent_form_nonnegative (x y : Rat) : 0 <= coherentEnergy x y := by
  have hs : 0 <= (x-y)*(x-y) := by
    rcases Rat.nonneg_total (x-y) with h | h
    · exact Rat.mul_nonneg h h
    · have hh := Rat.mul_nonneg h h
      grind
  unfold coherentEnergy
  grind

theorem basis_bounds_do_not_control_cross_terms :
    coherentEnergy 1 0 = 1 /\ coherentEnergy 0 1 = 1 /\
    coherentEnergy 1 1 = 0 /\ coordinateNormSq 1 1 = 2 := by
  simp only [coherentEnergy, coordinateNormSq]
  grind

theorem coherent_counterexample_to_positive_form_floor (delta : Rat) (hd : 0 < delta) :
    Not (forall x y : Rat, delta * coordinateNormSq x y <= coherentEnergy x y) := by
  intro h
  have hh := h 1 1
  simp only [coordinateNormSq, coherentEnergy] at hh
  grind

/- L07. Decoupled sum: a common bound works if at least one sector is excited
   and the energy of the other sector is nonnegative. The Hilbert tensor-product
   interpretation and vacuum-space identification are not encoded here. -/
theorem decoupled_two_sector_floor
    (energyA energyB deltaA deltaB delta : Rat) (excitedA excitedB : Prop)
    (ha0 : 0 <= energyA) (hb0 : 0 <= energyB)
    (ha : excitedA -> deltaA <= energyA)
    (hb : excitedB -> deltaB <= energyB)
    (hda : delta <= deltaA) (hdb : delta <= deltaB)
    (hexc : excitedA \/ excitedB) : delta <= energyA + energyB := by
  rcases hexc with h | h
  · have hbound := ha h
    grind
  · have hbound := hb h
    grind

theorem extra_gapless_sector_obstructs_combined_floor (bound : Rat) (hb : 0 < bound) :
    Exists fun darkEnergy : Rat => 0 < darkEnergy /\
      (0 : Rat) + darkEnergy < bound := by
  exact Exists.intro (bound/2) (by constructor <;> grind)

/- Scope is set membership, not the observation predicate. -/
theorem visibility_does_not_remove_sector_obligation
    {X : Type u} (sector observed : X -> Prop) (energy : X -> Rat) (delta : Rat)
    (hgap : forall x, sector x -> delta <= energy x)
    (x : X) (hs : sector x) (_hidden : Not (observed x)) : delta <= energy x := by
  exact hgap x hs

/- Positivity alone admits arbitrarily small positive rational energies. -/
theorem positivity_is_not_a_uniform_floor (bound : Rat) (hb : 0 < bound) :
    Exists fun energy : Rat => 0 < energy /\ energy < bound := by
  exact Exists.intro (bound/2) (by constructor <;> grind)

end MassGapCore

#print axioms MassGapCore.positive_action_from_vacuum_kernel
#print axioms MassGapCore.quantized_mode_action_floor
#print axioms MassGapCore.zero_label_has_zero_action
#print axioms MassGapCore.positive_quantized_action_has_nonzero_label
#print axioms MassGapCore.signed_labels_can_cancel
#print axioms MassGapCore.frequency_floor_from_radius_cap
#print axioms MassGapCore.frequency_floor_positive
#print axioms MassGapCore.unbounded_radius_obstruction
#print axioms MassGapCore.finite_mode_sum_bound
#print axioms MassGapCore.finite_modes_positive_floor
#print axioms MassGapCore.complete_energy_with_relative_binding
#print axioms MassGapCore.assembled_finite_mode_gap
#print axioms MassGapCore.worked_gap_value
#print axioms MassGapCore.full_binding_cancellation
#print axioms MassGapCore.finite_excited_support_mixture_floor
#print axioms MassGapCore.quantized_excited_mixture_action_floor
#print axioms MassGapCore.fractional_action_expectation_example
#print axioms MassGapCore.vacuum_admixture_below_excited_level
#print axioms MassGapCore.coherent_form_nonnegative
#print axioms MassGapCore.basis_bounds_do_not_control_cross_terms
#print axioms MassGapCore.coherent_counterexample_to_positive_form_floor
#print axioms MassGapCore.decoupled_two_sector_floor
#print axioms MassGapCore.extra_gapless_sector_obstructs_combined_floor
#print axioms MassGapCore.visibility_does_not_remove_sector_obligation
#print axioms MassGapCore.positivity_is_not_a_uniform_floor
