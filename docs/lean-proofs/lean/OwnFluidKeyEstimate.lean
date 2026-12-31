import Mathlib

/- The inequalities between numbers behind the key estimate (5.1) of the page "Our Own Fluid Stays Smooth: The Proof"
   (docs/tensors/navier-stokes-own-fluid.html, section 5). What the letters stand for in the fluid, and the sums over
   all particles that give the hypotheses, are on paper, on that page. This file does not contain Theorem R. -/

theorem R3.sublevel
    (T b r : ℝ)
    (hT : 0 < T)
    (hb : 1 ≤ b)
    (hr : 1 ≤ r)
    (hs : 1 + (r - 1) / T ≤ b) :
    r ^ 2 - 1 ≤ b ^ 2 * (T * (2 + T)) := by
  have ht : r - 1 ≤ (b - 1) * T :=
    (div_le_iff₀ hT).mp (by linarith only [hs])
  have hrt : r ≤ 1 + b * T := by linarith only [ht, hT]
  have hbt : 0 ≤ b * T := mul_nonneg (by linarith only [hb]) hT.le
  have hsq := mul_self_le_mul_self (show 0 ≤ r by linarith only [hr]) hrt
  have hmul := mul_le_mul_of_nonneg_right hb hbt
  nlinarith only [hsq, hmul]

theorem R3.return_estimate
    (k T m μ A L X G β J I W Z P τ ν : ℝ)
    (hk : 4 < k)
    (hT : 0 < T)
    (hm : 0 < m)
    (hμ : 1 < μ)
    (hG : 1 ≤ G)
    (hβ : 0 ≤ β ∧ β < 1)
    (hP : 0 ≤ P)
    (hZ : 0 < Z)
    (hτ : 0 < τ)
    (hν : 0 ≤ ν ∧ ν ≤ 1 / τ)
    (hInv : 0 < A ∧ A ≤ 1)
    (hIBP : μ - A = 3 * T)
    (hMean : T * (L - 1) = μ - 1)
    (hFlow : X = G * μ)
    (hHolder : X ^ k ≤ L ^ (k - 1) * J)
    (hEnvelope : m * J ≤ P * I)
    (hLayers : I ≤ ((k - 1) / (k - 4)) * W)
    (hBall : W ≤ Real.exp 1 * Z) :
    let c : ℝ :=
      (8 : ℝ) ^ (k - 1) * k ^ k *
        Real.exp (2 - k) * ((k - 1) / (k - 4))
    let gain := fun s u : ℝ =>
      let r := 1 + T * s
      let x := G * (r + β * u)
      x ^ k * (r / x) * (m / Z * Real.exp (-s))
    let S : Set ℝ :=
      {z | ∃ s u : ℝ,
        0 ≤ s ∧
        u ^ 2 ≤ (1 + T * s) ^ 2 - 1 ∧
        z = gain s u}
    0 < c ∧
    (∀ s u : ℝ, 0 ≤ s → u ^ 2 ≤ (1 + T * s) ^ 2 - 1 →
      gain s u ≤ c * P ∧ ν * gain s u ≤ c * P / τ) ∧
    sSup S ≤ c * P ∧
    sSup ((fun z : ℝ => ν * z) '' S) ≤ c * P / τ := by
  intro c gain S
  have hk0 : 0 < k := by linarith only [hk]
  have hk1 : 0 < k - 1 := by linarith only [hk]
  have hk4 : 0 < k - 4 := by linarith only [hk]
  have hμ0 : 0 < μ := by linarith only [hμ]
  have hG0 : 0 < G := by linarith only [hG]
  have hc : 0 < c := by unfold c; positivity
  have hTμ : T ≤ μ := by linarith only [hInv.1, hIBP, hT]
  have hLbounds : 1 ≤ L ∧ L ≤ 4 := by
    constructor
    · apply le_of_mul_le_mul_left _ hT
      linarith only [hMean, hμ]
    · apply le_of_mul_le_mul_left _ hT
      linarith only [hMean, hIBP, hInv.2]
  have hL0 : 0 ≤ L := by linarith only [hLbounds.1]

  -- Normalize the population using the eight paper inputs.
  have hScale : m / Z * (G * μ) ^ k ≤
      (4 : ℝ) ^ (k - 1) * Real.exp 1 * ((k - 1) / (k - 4)) * P := by
    have hI := hLayers.trans (mul_le_mul_of_nonneg_left hBall (div_pos hk1 hk4).le)
    have hPJ := hEnvelope.trans (mul_le_mul_of_nonneg_left hI hP)
    have hLpow := Real.rpow_le_rpow hL0 hLbounds.2 hk1.le
    rw [div_mul_eq_mul_div]
    apply (div_le_iff₀ hZ).mpr
    rw [hFlow] at hHolder
    calc
      m * (G * μ) ^ k ≤ m * (L ^ (k - 1) * J) :=
        mul_le_mul_of_nonneg_left hHolder hm.le
      _ = L ^ (k - 1) * (m * J) := by ring
      _ ≤ L ^ (k - 1) * (P * ((k - 1) / (k - 4) * (Real.exp 1 * Z))) :=
        mul_le_mul_of_nonneg_left hPJ (Real.rpow_nonneg hL0 _)
      _ ≤ (4 : ℝ) ^ (k - 1) * (P * ((k - 1) / (k - 4) * (Real.exp 1 * Z))) :=
        mul_le_mul_of_nonneg_right hLpow (by positivity)
      _ = _ := by ring

  have hDecay (s : ℝ) (hs : 0 ≤ s) :
      (1 + s) ^ k * Real.exp (-s) ≤ k ^ k * Real.exp (1 - k) := by
    let a := (1 + s) / k - 1
    have ha : 1 + s ≤ k * Real.exp a := by
      rw [mul_comm k, ← div_le_iff₀ hk0]
      simpa [a] using Real.add_one_le_exp a
    calc
      _ ≤ (k * Real.exp a) ^ k * Real.exp (-s) :=
        mul_le_mul_of_nonneg_right (Real.rpow_le_rpow (by positivity) ha hk0.le)
          (Real.exp_pos _).le
      _ = _ := by
        rw [Real.mul_rpow hk0.le (Real.exp_pos _).le, ← Real.exp_mul,
          mul_assoc, ← Real.exp_add]
        have he : a * k + -s = 1 - k := by unfold a; field_simp; ring
        rw [he]

  have hPoint (s u : ℝ) (hs : 0 ≤ s) (hu : u ^ 2 ≤ (1 + T * s) ^ 2 - 1) :
      0 ≤ gain s u ∧ gain s u ≤ c * P := by
    let r := 1 + T * s
    let x := G * (r + β * u)
    let d := G * μ * (1 + s)
    have hr : 0 < r := by unfold r; positivity
    have hd : 0 < d := by unfold d; positivity
    have hFrame : 0 < x ∧ x ≤ 2 * (G * r) := by
      change u ^ 2 ≤ r ^ 2 - 1 at hu
      have hu' : |u| < r := by
        apply lt_of_pow_lt_pow_left₀ 2 hr.le
        rw [sq_abs]
        linarith only [hu]
      have hbu : |β * u| < r := by
        rw [abs_mul, abs_of_nonneg hβ.1]
        exact (mul_le_of_le_one_left (abs_nonneg u) hβ.2.le).trans_lt hu'
      obtain ⟨lo, hi⟩ := abs_lt.mp hbu
      constructor
      · exact mul_pos hG0 (by linarith only [lo])
      · calc
          x ≤ G * (2 * r) := mul_le_mul_of_nonneg_left (by linarith only [hi]) hG0.le
          _ = _ := by ring
    have hx := hFrame.1
    have hRμ : r ≤ μ * (1 + s) := by
      unfold r
      linarith only [hμ, mul_le_mul_of_nonneg_right hTμ hs]
    have hGrd : G * r ≤ d := by
      unfold d
      rw [mul_assoc]
      exact mul_le_mul_of_nonneg_left hRμ hG0.le
    have hrd : r ≤ d := by
      apply le_trans _ hGrd
      simpa only [one_mul] using mul_le_mul_of_nonneg_right hG hr.le
    have hxd : x ≤ 2 * d :=
      hFrame.2.trans (mul_le_mul_of_nonneg_left hGrd (by norm_num))
    have hpow : x ^ k * (r / x) ≤ (2 : ℝ) ^ (k - 1) * d ^ k := by
      calc
        _ = x ^ (k - 1) * r := by rw [Real.rpow_sub hx, Real.rpow_one]; ring
        _ ≤ (2 * d) ^ (k - 1) * d :=
          mul_le_mul (Real.rpow_le_rpow hx.le hxd hk1.le) hrd hr.le (by positivity)
        _ = _ := by
          rw [Real.mul_rpow (by norm_num : (0 : ℝ) ≤ 2) hd.le,
            Real.rpow_sub hd, Real.rpow_one]
          field_simp
    change 0 ≤ x ^ k * (r / x) * (m / Z * Real.exp (-s)) ∧
      x ^ k * (r / x) * (m / Z * Real.exp (-s)) ≤ c * P
    constructor
    · positivity
    calc
      _ ≤ (2 : ℝ) ^ (k - 1) * d ^ k * (m / Z * Real.exp (-s)) :=
        mul_le_mul_of_nonneg_right hpow (by positivity)
      _ = (2 : ℝ) ^ (k - 1) * (m / Z * (G * μ) ^ k) *
          ((1 + s) ^ k * Real.exp (-s)) := by
        unfold d
        rw [Real.mul_rpow (mul_pos hG0 hμ0).le (show 0 ≤ 1 + s by positivity)]
        ring
      _ ≤ (2 : ℝ) ^ (k - 1) *
          ((4 : ℝ) ^ (k - 1) * Real.exp 1 * ((k - 1) / (k - 4)) * P) *
          (k ^ k * Real.exp (1 - k)) :=
        mul_le_mul (mul_le_mul_of_nonneg_left hScale (by positivity))
          (hDecay s hs) (by positivity) (by positivity)
      _ = c * P := by
        have h24 : (8 : ℝ) ^ (k - 1) = (2 : ℝ) ^ (k - 1) * (4 : ℝ) ^ (k - 1) := by
          rw [← Real.mul_rpow (by norm_num : (0 : ℝ) ≤ 2) (by norm_num : (0 : ℝ) ≤ 4)]
          norm_num
        have he : Real.exp (2 - k) = Real.exp 1 * Real.exp (1 - k) := by
          rw [← Real.exp_add]
          congr 1
          ring
        unfold c
        rw [h24, he]
        ring

  have hRatePoint (s u : ℝ) (hs : 0 ≤ s) (hu : u ^ 2 ≤ (1 + T * s) ^ 2 - 1) :
      gain s u ≤ c * P ∧ ν * gain s u ≤ c * P / τ := by
    obtain ⟨hn, hb⟩ := hPoint s u hs hu
    refine ⟨hb, ?_⟩
    calc
      _ ≤ (1 / τ) * (c * P) := mul_le_mul hν.2 hb hn (by positivity)
      _ = _ := by ring
  have ne : S.Nonempty := ⟨gain 0 0, 0, 0, le_rfl, by norm_num, rfl⟩
  refine ⟨hc, hRatePoint, csSup_le ne ?_, csSup_le (ne.image (fun z : ℝ => ν * z)) ?_⟩
  · rintro z ⟨s, u, hs, hu, rfl⟩
    exact (hRatePoint s u hs hu).1
  · rintro z ⟨w, ⟨s, u, hs, hu, rfl⟩, rfl⟩
    exact (hRatePoint s u hs hu).2

#print axioms R3.sublevel
#print axioms R3.return_estimate
