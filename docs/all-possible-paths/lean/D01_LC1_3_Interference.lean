import D01_LC1_1_PathAmplitudes
import D01_LC1_2_LoopClosure
import Mathlib.Analysis.Complex.Norm
import Mathlib.Basic.Complex.BigOperators
import Mathlib.Algebra.BigOperators.Group.Finset.Sigma
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Analysis.Complex.Basic
import Mathlib.Topology.Sequences
import Mathlib.Topology.MetricSpace.ProperSpace.Lemmas

/-! D01.LC-1.3 -/

/-!
# D01.LC-1.3 · Phase classes and interference

The input is a finite set of paths with real strengths and complex phases.
The geometry enters through the phases. The statements below quantify
what follows from actual phase relations, without assuming they are typical.
-/
noncomputable section
namespace D01.LC1_3
open scoped ComplexConjugate

variable {J : Type*} [Fintype J]

def total (w : J → ℝ) (p : J → ℂ) : ℂ := ∑ j, (w j : ℂ) * p j

/-- Partition by phase. Each class contributes its total strength times
    the common phase. No path is dropped or counted twice. -/
theorem grouped (w : J → ℝ) (p : J → ℂ) :
    total w p = ∑ u ∈ Finset.univ.image p,
      ((∑ j ∈ Finset.univ with p j = u, w j : ℝ) : ℂ) * u := by
  unfold total
  rw [← Finset.sum_fiberwise_of_maps_to
    (s := Finset.univ) (t := Finset.univ.image p) (g := p)
    (fun i hi => Finset.mem_image_of_mem p hi)]
  apply Finset.sum_congr rfl
  intro u _
  rw [Complex.ofReal_sum, Finset.sum_mul]
  apply Finset.sum_congr rfl
  intro j hj
  rw [(Finset.mem_filter.mp hj).2]

theorem aligned (w : J → ℝ) (p : J → ℂ) (u : ℂ) (h : ∀ j, p j = u) :
    total w p = ((∑ j, w j : ℝ) : ℂ) * u := by
  simp only [total, h, Complex.ofReal_sum, Finset.sum_mul]

/-- Constructive interference attains the triangle-inequality bound. -/
theorem reinforced (w : J → ℝ) (p : J → ℂ) (u : ℂ)
    (hw : ∀ j, 0 ≤ w j) (hu : ‖u‖ = 1) (h : ∀ j, p j = u) :
    ‖total w p‖ = ∑ j, w j := by
  rw [aligned w p u h, Complex.norm_mul, hu, mul_one, Complex.norm_real, Real.norm_eq_abs,
    abs_of_nonneg (Finset.sum_nonneg (fun j _ => hw j))]

theorem upper_bound (w : J → ℝ) (p : J → ℂ) (hw : ∀ j, 0 ≤ w j)
    (hp : ∀ j, ‖p j‖ = 1) : ‖total w p‖ ≤ ∑ j, w j := by
  apply norm_sum_le_of_le
  intro j _
  rw [Complex.norm_mul, hp j, mul_one, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hw j)]

/-- If every phase projects at least ρ onto one unit axis, the final
    amplitude is at least ρ times the total strength. -/
theorem clustered (w : J → ℝ) (p : J → ℂ) (u : ℂ) (ρ : ℝ)
    (hw : ∀ j, 0 ≤ w j) (hu : ‖u‖ = 1) (h : ∀ j, ρ ≤ (p j * conj u).re) :
    ρ * (∑ j, w j) ≤ ‖total w p‖ := by
  calc
    ρ * (∑ j, w j) ≤ (total w p * conj u).re := by
      rw [total, Finset.sum_mul, Complex.re_sum, Finset.mul_sum]
      apply Finset.sum_le_sum
      intro j _
      rw [mul_assoc, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
        zero_mul, sub_zero, mul_comm ρ]
      exact mul_le_mul_of_nonneg_left (h j) (hw j)
    _ ≤ ‖total w p * conj u‖ := Complex.re_le_norm _
    _ = ‖total w p‖ := by rw [Complex.norm_mul, Complex.norm_conj, hu, mul_one]

/-- A nonempty positive cluster with ρ > 0 cannot vanish. -/
theorem cluster_nonzero (w : J → ℝ) (p : J → ℂ) (u : ℂ) (ρ : ℝ)
    (hw : ∀ j, 0 ≤ w j) (hpos : ∃ j, 0 < w j) (hu : ‖u‖ = 1)
    (hr : 0 < ρ) (h : ∀ j, ρ ≤ (p j * conj u).re) : total w p ≠ 0 := by
  obtain ⟨k, hk⟩ := hpos
  have hs : 0 < ∑ j, w j := Finset.sum_pos' (fun j _ => hw j) ⟨k, Finset.mem_univ _, hk⟩
  exact norm_pos_iff.mp ((mul_pos hr hs).trans_le (clustered w p u ρ hw hu h))

/-- Two opposite clusters leave the absolute difference of their strengths. -/
theorem opposite (a b : ℝ) (u : ℂ) (hu : ‖u‖ = 1) :
    ‖(a : ℂ) * u + (b : ℂ) * (-u)‖ = |a - b| := by
  rw [mul_neg, ← sub_eq_add_neg, ← sub_mul, ← Complex.ofReal_sub,
    Complex.norm_mul, hu, mul_one, Complex.norm_real, Real.norm_eq_abs]

/-- Pairing equal weights with opposite phases cancels their sum. -/
theorem paired_cancel (w : J → ℝ) (p : J → ℂ) :
    total w p + total w (fun j => -p j) = 0 := by
  simp [total, Finset.sum_neg_distrib]

/-- A bound on each pair's departure from opposition bounds the remainder. -/
theorem near_opposite (w : J → ℝ) (p q : J → ℂ) (δ : ℝ)
    (hw : ∀ j, 0 ≤ w j) (h : ∀ j, ‖p j + q j‖ ≤ δ) :
    ‖total w p + total w q‖ ≤ (∑ j, w j) * δ := by
  rw [total, total, ← Finset.sum_add_distrib, Finset.sum_mul]
  apply norm_sum_le_of_le
  intro j _
  rw [← mul_add, Complex.norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_nonneg (hw j)]
  exact mul_le_mul_of_nonneg_left (h j) (hw j)

end D01.LC1_3
end

/-!
# D01.LC-1.3 · Existence of clusters and reinforcement on their tails

Take a sequence of allowed paths with lengths in [0,B] and unit phases.
A common bound B is an explicit hypothesis. Even on a compact loop the
lengths of repeated traversals can be unbounded. The result selects one
subsequence. Other paths can interfere with its contribution.
-/
namespace D01.LC1_3.Cluster
open Filter Topology
open scoped ComplexConjugate

/-- Length and phase converge along the same strictly increasing subsequence. -/
theorem subsequence (L : ℕ → ℝ) (p : ℕ → ℂ) {B : ℝ}
    (hb : ∀ n, L n ∈ Set.Icc 0 B) (hp : ∀ n, ‖p n‖ = 1) :
    ∃ (ℓ : ℝ) (u : ℂ) (s : ℕ → ℕ), ℓ ∈ Set.Icc 0 B ∧ ‖u‖ = 1 ∧ StrictMono s ∧
        Tendsto (L ∘ s) atTop (𝓝 ℓ) ∧ Tendsto (p ∘ s) atTop (𝓝 u) := by
  have hc := (isCompact_Icc (a := (0 : ℝ)) (b := B)).prod (isCompact_sphere (0 : ℂ) 1)
  obtain ⟨⟨ℓ, u⟩, h, s, hs, ht⟩ :=
    hc.tendsto_subseq (x := fun n => (L n, p n))
      (fun n => ⟨hb n, Metric.mem_sphere.mpr (by rw [dist_zero_right, hp])⟩)
  have hu : u ∈ Metric.sphere (0 : ℂ) 1 := h.2
  rw [Metric.mem_sphere, dist_zero_right] at hu
  rw [nhds_prod_eq] at ht
  exact ⟨ℓ, u, s, h.1, hu, hs, ht.fst, ht.snd⟩

/-- Any positive length tolerance and projection threshold below one hold
    throughout a sufficiently late tail of the selected subsequence. -/
theorem eventual_cluster {L : ℕ → ℝ} {p : ℕ → ℂ} {ℓ : ℝ} {u : ℂ}
    (hu : ‖u‖ = 1) (hL : Tendsto L atTop (𝓝 ℓ)) (hp : Tendsto p atTop (𝓝 u))
    {ε ρ : ℝ} (hε : 0 < ε) (hρ : ρ < 1) :
    ∃ N : ℕ, ∀ n ≥ N, |L n - ℓ| < ε ∧ ρ ≤ (p n * conj u).re := by
  have ht : Tendsto (fun n => (p n * conj u).re) atTop (𝓝 1) := by
    have h := (Complex.continuous_re.tendsto (u * conj u)).comp (hp.mul_const (conj u))
    simpa only [Function.comp_def, Complex.mul_conj, Complex.ofReal_re, ← Complex.sq_norm,
      hu, one_pow] using h
  apply eventually_atTop.mp
  filter_upwards [Metric.tendsto_nhds.mp hL ε hε, ht.eventually_const_lt hρ] with n h1 h2
  exact ⟨by simpa only [Real.dist_eq] using h1, h2.le⟩

/-- Every finite weighted selection from that tail obeys the coherence bound.
    The bound becomes arbitrarily close to full alignment as ρ tends to 1. -/
theorem reinforcement (L : ℕ → ℝ) (p : ℕ → ℂ) {B : ℝ}
    (hb : ∀ n, L n ∈ Set.Icc 0 B) (hp : ∀ n, ‖p n‖ = 1) :
    ∃ (ℓ : ℝ) (u : ℂ) (s : ℕ → ℕ), ℓ ∈ Set.Icc 0 B ∧ ‖u‖ = 1 ∧ StrictMono s ∧
      ∀ ε ρ : ℝ, 0 < ε → ρ < 1 → ∃ N : ℕ,
        (∀ n ≥ N, |L (s n) - ℓ| < ε ∧ ρ ≤ (p (s n) * conj u).re) ∧
        ∀ (m : ℕ) (i : Fin m → ℕ) (w : Fin m → ℝ), (∀ j, N ≤ i j) →
        (∀ j, 0 ≤ w j) → ρ * (∑ j, w j) ≤ ‖D01.LC1_3.total w (fun j => p (s (i j)))‖ := by
  obtain ⟨ℓ, u, s, hl, hu, hs, hL, hP⟩ := subsequence L p hb hp
  refine ⟨ℓ, u, s, hl, hu, hs, ?_⟩
  intro ε ρ hε hρ
  obtain ⟨N, h⟩ := eventual_cluster hu hL hP hε hρ
  refine ⟨N, h, ?_⟩
  intro m i w hi hw
  exact D01.LC1_3.clustered _ _ u ρ hw hu (fun j => (h (i j) (hi j)).2)

end D01.LC1_3.Cluster

/-! D01.LC-1.1 to D01.LC-1.4. Applying a phase proportional to length is the geometric
    propagation input. Path multiplicities and strengths need separate data. -/
noncomputable section
namespace D01.LC1_3.Paths
open D01.LC1_2 D01.LC1_3 StandingAppendix.WavePaths

/-- Adding any number of full laps preserves the phase on a fitted loop. -/
theorem lap_class {L w : ℝ} (hL : 0 < L) (hw : 0 < w)
    (cl : Closes L w) (s : ℝ) (n : ℕ) :
    phase w (s + n * L) = phase w s := by
  have h := (periodic_iff L w).mpr ((seam_iff hL hw).mpr ((closes_iff hL hw).mp cl))
  simpa only [nsmul_eq_mul] using (h.nsmul n) s

variable {J : Type*} [Fintype J]

/-- Exact reinforcement for paths differing by whole loops. -/
theorem lap_cluster {L w : ℝ} (hL : 0 < L) (hw : 0 < w)
    (cl : Closes L w) (s : ℝ) (n : J → ℕ) (r : J → ℝ) (hr : ∀ j, 0 ≤ r j) :
    ‖total r (fun j => phase w (s + n j * L))‖ = ∑ j, r j :=
  reinforced r _ (phase w s) hr (phase_unit _ _) (fun j => lap_class hL hw cl s (n j))

/-- Equal-strength histories shifted by half a wavelength cancel pairwise. -/
theorem half_shift {w : ℝ} (hw : 0 < w) (s r : J → ℝ) :
    total r (fun j => phase w (s j)) + total r (fun j => phase w (s j + w/2)) = 0 := by
  simp_rw [phase_add, phase_half hw, mul_neg_one]
  exact paired_cancel r _

variable [DecidableEq J]

/-- Link the actual linear-history expansion to the length rule. -/
theorem history_cluster {L w : ℝ} (hL : 0 < L) (hw : 0 < w)
    (cl : Closes L w) (F : ℕ → Step J) (v : Vec J) (N : ℕ) (b : J)
    (s : ℝ) (n : (Fin N → J) → ℕ)
    (geometry : ∀ h, D01.LC1_1.contribution F v N b h =
      (‖D01.LC1_1.contribution F v N b h‖ : ℂ) * phase w (s + n h * L)) :
    ‖run F v N b‖ = ∑ h, ‖D01.LC1_1.contribution F v N b h‖ := by
  let r := fun h => ‖D01.LC1_1.contribution F v N b h‖
  have he : run F v N b = total r (fun h => phase w (s + n h * L)) := by
    rw [D01.LC1_1.all_paths, total]
    exact Finset.sum_congr rfl fun h _ => geometry h
  rw [he]
  exact lap_cluster hL hw cl s n r fun _ => norm_nonneg _

end D01.LC1_3.Paths
end
