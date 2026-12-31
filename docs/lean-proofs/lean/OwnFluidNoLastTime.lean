import Mathlib

open Set MeasureTheory

/- Two steps of the page "Our Own Fluid Stays Smooth: The Proof" (docs/tensors/navier-stokes-own-fluid.html): the growth
   lemma, and the step that rules out a last time. The second one takes the facts about the fluid as hypotheses; they are
   proved on paper, on that page. This file does not contain Theorem R. -/

theorem R6.growth
    (T : WithTop ℝ) (P : ℝ → ℝ) (c : ℝ)
    (hc : 0 ≤ c)
    (hn : ∀ t : ℝ, 0 ≤ t → (t : WithTop ℝ) < T → 0 ≤ P t)
    (hm : Measurable
      ({t : ℝ | 0 ≤ t ∧ (t : WithTop ℝ) < T}.indicator P))
    (hb : ∀ b : ℝ, 0 ≤ b → (b : WithTop ℝ) < T →
      ∃ M : ℝ, ∀ s ∈ Icc 0 b, P s ≤ M)
    (hi : ∀ t : ℝ, 0 ≤ t → (t : WithTop ℝ) < T →
      P t ≤ P 0 + c * ∫ s in (0 : ℝ)..t, P s) :
    ∀ t : ℝ, 0 ≤ t → (t : WithTop ℝ) < T →
      P t ≤ P 0 * Real.exp (c * t) := by
  intro b hb0 hbT
  obtain ⟨M, hM⟩ := hb b hb0 hbT
  have before (x : ℝ) (hx : x ∈ Icc 0 b) : (x : WithTop ℝ) < T :=
    lt_of_le_of_lt (WithTop.coe_le_coe.mpr hx.2) hbT
  have hmeas : AEStronglyMeasurable P (volume.restrict (Icc 0 b)) := by
    apply hm.aestronglyMeasurable.congr
    filter_upwards [ae_restrict_mem measurableSet_Icc] with x hx
    have hxT : x ∈ {s : ℝ | 0 ≤ s ∧ (s : WithTop ℝ) < T} := ⟨hx.1, before x hx⟩
    exact Set.indicator_of_mem hxT P
  have hP : IntegrableOn P (Icc 0 b) volume := by
    apply IntegrableOn.of_bound isCompact_Icc.measure_lt_top hmeas M
    filter_upwards [ae_restrict_mem measurableSet_Icc] with x hx
    rw [Real.norm_eq_abs, abs_of_nonneg (hn x hx.1 (before x hx))]
    exact hM x hx
  -- Only the primitive needs continuity. Extend it constantly beyond the prefix.
  let A : ℝ → ℝ := fun x => P 0 + c * ∫ s in (0 : ℝ)..x, P s
  have hA : ContinuousOn A (Icc 0 b) := by
    have hI : IntegrableOn P (uIcc 0 b) volume := by
      rwa [uIcc_of_le hb0]
    have hF := intervalIntegral.continuousOn_primitive_interval hI
    rw [uIcc_of_le hb0] at hF
    exact continuousOn_const.add (continuousOn_const.mul hF)
  let F : ℝ → ℝ := fun x => A (max 0 (min x b))
  have hF : Continuous F := by
    exact hA.comp_continuous (continuous_const.max (continuous_id.min continuous_const))
      (fun x => ⟨le_max_left _ _, max_le hb0 (min_le_right x b)⟩)
  have hFA (x : ℝ) (hx : x ∈ Icc 0 b) : F x = A x := by
    dsimp only [F]
    rw [min_eq_left hx.2, max_eq_right hx.1]
  have hPF (x : ℝ) (hx : x ∈ Icc 0 b) : P x ≤ F x := by
    rw [hFA x hx]
    exact hi x hx.1 (before x hx)
  let Z : ℝ → ℝ := fun x => P 0 + c * ∫ s in (0 : ℝ)..x, F s
  have hFZ (x : ℝ) (hx : x ∈ Icc 0 b) : F x ≤ Z x := by
    have sub : Icc 0 x ⊆ Icc 0 b := Icc_subset_Icc_right hx.2
    have hp : IntervalIntegrable P volume 0 x :=
      (intervalIntegrable_iff_integrableOn_Icc_of_le hx.1).mpr (hP.mono_set sub)
    rw [hFA x hx]
    exact add_le_add_right (mul_le_mul_of_nonneg_left
      (intervalIntegral.integral_mono_on hx.1 hp (hF.intervalIntegrable 0 x)
        (fun y hy => hPF y (sub hy))) hc) _
  have hder (x : ℝ) : HasDerivAt Z (c * F x) x := by
    have h := intervalIntegral.integral_hasDerivAt_right
      (hF.intervalIntegrable 0 x) hF.stronglyMeasurable.stronglyMeasurableAtFilter
      hF.continuousAt
    exact (h.const_mul c).const_add (P 0)
  have hZ : Continuous Z := continuous_iff_continuousAt.mpr
    (fun x => (hder x).continuousAt)
  have hinit : ‖Z 0‖ ≤ P 0 := by
    have hp0 := hn 0 le_rfl (before 0 ⟨le_rfl, hb0⟩)
    simp [Z, Real.norm_eq_abs, abs_of_nonneg hp0]
  have hbound (x : ℝ) (hx : x ∈ Ico 0 b) :
      ‖c * F x‖ ≤ c * ‖Z x‖ + 0 := by
    have hx' : x ∈ Icc 0 b := ⟨hx.1, hx.2.le⟩
    have hf0 := (hn x hx.1 (before x hx')).trans (hPF x hx')
    rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg hc hf0), add_zero,
      Real.norm_eq_abs, abs_of_nonneg (hf0.trans (hFZ x hx'))]
    exact mul_le_mul_of_nonneg_left (hFZ x hx') hc
  have hbb : b ∈ Icc 0 b := ⟨hb0, le_rfl⟩
  have hG := norm_le_gronwallBound_of_norm_deriv_right_le
    (f := Z) (f' := fun x => c * F x) (δ := P 0) (K := c) (ε := 0)
    hZ.continuousOn (fun x _ => (hder x).hasDerivWithinAt) hinit hbound b hbb
  rw [gronwallBound_ε0, sub_zero, Real.norm_eq_abs] at hG
  exact (hPF b hbb).trans ((hFZ b hbb).trans ((le_abs_self _).trans hG))

theorem R6.noFiniteLastTime
    (ι : Type)
    (S : WithTop ℝ → (ℝ → ι → ℝ) → Prop)
    (B : ℝ → (ℝ → ι → ℝ) → Prop)
    (ha : ∃ T : ℝ, 0 < T ∧ ∃ g, S (T : WithTop ℝ) g)
    (hb : ∀ T U : WithTop ℝ, 0 < T → 0 < U →
      ∀ g h, S T g → S U h →
        ∀ t : ℝ, 0 ≤ t → (t : WithTop ℝ) < min T U →
          g t = h t)
    (hc : ∀ T : ℝ, 0 < T → ∀ g, S (T : WithTop ℝ) g →
      B T g →
      ∃ U : ℝ, T < U ∧ ∃ h, S (U : WithTop ℝ) h ∧
        ∀ t ∈ Ico 0 T, h t = g t)
    (hjoin : ∀ T : WithTop ℝ, 0 < T → ∀ g,
      (∀ b : ℝ, 0 < b → (b : WithTop ℝ) < T →
        S (b : WithTop ℝ) g) → S T g)
    (hcut : ∀ T : WithTop ℝ, 0 < T → ∀ b : ℝ,
      0 < b → (b : WithTop ℝ) < T →
        ∀ g, S T g → S (b : WithTop ℝ) g)
    (hr4 : ∀ T : ℝ, 0 < T → ∀ g,
      S (T : WithTop ℝ) g → B T g)
    (hloc : ∀ T : WithTop ℝ, 0 < T → ∀ g h, S T g →
      (∀ t : ℝ, 0 ≤ t → (t : WithTop ℝ) < T →
        h t = g t) → S T h) :
    ∃ g, S ⊤ g ∧ ∀ h, S ⊤ h →
      ∀ t : ℝ, 0 ≤ t → h t = g t := by
  classical
  let A : Set ℝ := {r | 0 < r ∧ ∃ u, S (r : WithTop ℝ) u}
  obtain ⟨r₀, hr₀, hu₀⟩ := ha
  have h₀ : r₀ ∈ A := ⟨hr₀, hu₀⟩
  -- Pick one whole profile at each covered time. Uniqueness makes it consistent.
  have slice (t : ℝ) : ∃ v : ι → ℝ, ∀ r : ℝ, 0 < r → ∀ u,
      S (r : WithTop ℝ) u → 0 ≤ t → t < r → v = u t := by
    by_cases he : 0 ≤ t ∧ ∃ s ∈ A, t < s
    · obtain ⟨_, s, ⟨hs, w, hw⟩, hts⟩ := he
      refine ⟨w t, ?_⟩
      intro r hr u hu ht htr
      exact hb s r (WithTop.coe_pos.mpr hs) (WithTop.coe_pos.mpr hr)
        w u hw hu t ht
        (lt_min (WithTop.coe_lt_coe.mpr hts) (WithTop.coe_lt_coe.mpr htr))
    · refine ⟨0, ?_⟩
      intro r hr u hu ht htr
      exact (he ⟨ht, r, ⟨hr, u, hu⟩, htr⟩).elim
  choose g hg using slice
  have reached (r : ℝ) (hr : r ∈ A) : S (r : WithTop ℝ) g := by
    obtain ⟨hr0, u, hu⟩ := hr
    apply hloc r (WithTop.coe_pos.mpr hr0) u g hu
    exact fun t ht htr => hg t r hr0 u hu ht (WithTop.coe_lt_coe.mp htr)
  have shorter (b : ℝ) (hb0 : 0 < b) (he : ∃ r ∈ A, b < r) :
      S (b : WithTop ℝ) g := by
    obtain ⟨r, hr, hbr⟩ := he
    exact hcut r (WithTop.coe_pos.mpr hr.1) b hb0
      (WithTop.coe_lt_coe.mpr hbr) g (reached r hr)
  -- At a finite supremum, join first, then bound and continue.
  have unbounded : ¬ BddAbove A := by
    intro hA
    let T : ℝ := sSup A
    have hp : 0 < T := hr₀.trans_le (le_csSup hA h₀)
    have hsup : S (T : WithTop ℝ) g := by
      apply hjoin T (WithTop.coe_pos.mpr hp) g
      intro b hb0 hbt
      exact shorter b hb0 (exists_lt_of_lt_csSup ⟨r₀, h₀⟩ (WithTop.coe_lt_coe.mp hbt))
    obtain ⟨U, hU, h, hh, _⟩ := hc T hp g hsup (hr4 T hp g hsup)
    have hu : U ∈ A := ⟨hp.trans hU, h, hh⟩
    exact (not_lt_of_ge (le_csSup hA hu)) hU
  have htop : (0 : WithTop ℝ) < ⊤ := WithTop.coe_lt_top (0 : ℝ)
  have hall : S ⊤ g := by
    apply hjoin ⊤ htop g
    exact fun b hb0 _ => shorter b hb0 (not_bddAbove_iff.mp unbounded b)
  refine ⟨g, hall, ?_⟩
  intro h hh t ht
  exact hb ⊤ ⊤ htop htop h g hh hall t ht
    (lt_min (WithTop.coe_lt_top t) (WithTop.coe_lt_top t))

#print axioms R6.growth
#print axioms R6.noFiniteLastTime
