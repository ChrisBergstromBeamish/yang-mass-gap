import AnyNumberOfZeros

/-!
# One start, with zeros and without

`AnyNumberOfZeros.any_set_of_zeros` goes on from one past to every allowed set of zeros `Z`. Each of those has at least
one zero. This file adds the case with no zero, from the same start: the same `m` and the same `λ` at the time 0, and so
the same amounts `H 0, H 1, H 2, …`. It goes on without a zero up to any time `T0`.

It was written by a reader who took no part in `AnyNumberOfZeros`. Nothing in it is taken from physics.
-/

open Set Filter Topology MeasureTheory

namespace WithAndWithoutZeros

open AnyNumberOfZeros NoSmallerPower AtMostAtLeast WhatTwoFactsPermit

/-- One start: every allowed set of zeros `Z`, and also no zero, up to any time `T0`. -/
theorem with_and_without {ν s M : ℝ} (hν : 0 < ν) (hs : 0 < s) {c P Q : ℕ → ℝ}
    (h0 : ∀ x, 0 ≤ x → x ≤ 1 / 4 → 0 < Q 0 + P 0 * x) (hP : ∀ n, 1 ≤ n → 0 < P n)
    (hhalf : ∀ n, 1 ≤ n → ∀ l, 4 ≤ l → 1 / 2 * (P n * l ^ (2 * (n : ℤ) - 1)) ≤ Amount P Q n l)
    (hM : ∀ n : ℕ, 1 ≤ n → ∀ l, 4 ≤ l → Amount P Q (n + 1) l ≤ M * ((n : ℝ) + 1) ^ 8 * l ^ 2 * Amount P Q n l)
    (hc : ∀ n : ℕ, 1 ≤ n → ((n : ℝ) + 1) ^ 8 ≤ M * c n) {z1 T1 S T0 : ℝ} (hz1 : 0 < z1) (hT1 : z1 ≤ T1) (hS : 0 ≤ S)
    (hT0 : 0 < T0) :
    ∃ m0 lam0 : ℝ → ℝ, (∀ Z : Set ℝ, IsClosed Z → volume Z = 0 → z1 ∈ Z → (∀ z ∈ Z, z1 ≤ z ∧ z ≤ T1) →
      RootsAtMost S Z → ∃ (T : ℝ) (m lam : ℝ → ℝ), (∀ t ∈ Ico 0 z1, m t = m0 t ∧ lam t = lam0 t) ∧
        HistoryWithZeros ν s c P Q Z T m lam) ∧
      ∃ m lam : ℝ → ℝ, m 0 = m0 0 ∧ lam 0 = lam0 0 ∧ HistoryWithZeros ν s c P Q ∅ T0 m lam := by
  obtain ⟨I, lam0, hI, h1⟩ := timing_exists hz1 T1 S
  -- `λ` at the start is at least 4: read it off the timing for one zero
  have hl0 : 4 ≤ lam0 0 := by
    have hG : Gaps {z1} = ∅ := by
      ext p
      simp only [Gaps, mem_ofPred_eq, mem_singleton_iff, mem_empty_iff_false, iff_false]
      rintro ⟨h2, h3, h4, -⟩
      linarith
    obtain ⟨T, lam, h2, h3⟩ := h1 {z1} isClosed_singleton (measure_singleton _) rfl
      (fun z hz => by rw [mem_singleton_iff.mp hz]; exact ⟨le_rfl, hT1⟩) fun F hF => by
        have : F = ∅ := by
          rw [hG] at hF
          exact Finset.coe_eq_empty.mp (subset_empty_iff.mp hF)
        simpa [this] using hS
    rw [← h2 0 ⟨le_rfl, hz1⟩]
    exact (h3.2.2.1 0 ⟨⟨by norm_num, by linarith [h3.2.1]⟩, fun h => hz1.ne (mem_singleton_iff.mp h)⟩).1
  obtain ⟨A, -, h2⟩ := one_scale (I := I + lam0 0 * T0) hν (by positivity) hs h0 hP hhalf hM hc
  refine ⟨fun t => A * √(SizeSq ν P Q lam0 t), lam0, fun Z hZ hZ0 hz1Z hZT hS' => ?_, ?_⟩
  · obtain ⟨T, lam, hsame, h3, h4, h5, h6, h7⟩ := h1 Z hZ hZ0 hz1Z hZT hS'
    have hT : Timing (I + lam0 0 * T0) T Z lam :=
      ⟨h3, h4, h5, h6, h7.trans (ENNReal.ofReal_le_ofReal (by nlinarith))⟩
    obtain ⟨h8, h9, h10, h11⟩ := h2 T Z lam hT
    refine ⟨T, fun t => A * √(SizeSq ν P Q lam t), lam, fun t ht => ⟨?_, hsame t ht⟩, h8, h9,
      fun t ht => h5 t ⟨⟨by linarith [ht.1.1], by linarith [ht.1.2]⟩, ht.2⟩, h6, h10, h11⟩
    simp only [size_same ht.1 fun s hs => hsame s ⟨hs.1, hs.2.trans_lt ht.2⟩]
  · have hT : Timing (I + lam0 0 * T0) T0 ∅ fun _ => lam0 0 := by
      refine ⟨⟨isClosed_empty, measure_empty, fun z hz => hz.elim⟩, hT0,
        fun t _ => ⟨hl0, 0, hasDerivAt_const t _, by rw [abs_zero]; positivity⟩, fun z hz => hz.elim, ?_⟩
      rw [setLIntegral_const, Real.volume_Ioc, sub_zero, ← ENNReal.ofReal_mul (by linarith)]
      exact ENNReal.ofReal_le_ofReal (by linarith)
    obtain ⟨h8, h9, h10, h11⟩ := h2 T0 ∅ _ hT
    refine ⟨fun t => A * √(SizeSq ν P Q (fun _ => lam0 0) t), fun _ => lam0 0, ?_, rfl, h8, h9,
      fun t ht => hT.2.2.1 t ⟨⟨by linarith [ht.1.1], by linarith [ht.1.2]⟩, ht.2⟩, hT.2.2.2.1, h10, h11⟩
    have h12 : SizeSq ν P Q (fun _ => lam0 0) 0 = SizeSq ν P Q lam0 0 :=
      size_same le_rfl fun s hs => by rw [le_antisymm hs.2 hs.1]
    change A * √(SizeSq ν P Q (fun _ => lam0 0) 0) = A * √(SizeSq ν P Q lam0 0)
    rw [h12]

end WithAndWithoutZeros
