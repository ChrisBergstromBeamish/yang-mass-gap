import Mathlib.Analysis.Normed.Lp.ProdLp
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/- Conditional kinematics. The wave equation, the positive branch of the
   mass shell and the assignment of a frequency to each mode are inputs.
   The packet result is for finite sums. No interacting spectrum is assumed. -/
namespace LengthToMass

/-- Eliminate the spatial wave number between the free dispersion relation
    and the mass shell. Here h denotes reduced Planck's constant. -/
theorem dispersion (h c k Ω ω m : ℝ) (hh : 0 ≤ h) (hw : 0 ≤ ω)
    (hm : 0 ≤ m) (wave : Ω^2 = (c*k)^2 + ω^2)
    (shell : (h*Ω)^2 - (c*(h*k))^2 = (m*c^2)^2) :
    m*c^2 = h*ω := by
  apply (sq_eq_sq₀ (mul_nonneg hm (sq_nonneg c)) (mul_nonneg hh hw)).mp
  rw [← shell, mul_pow h Ω, wave]
  ring

/-- Positive colour radius. Here g represents the mode factor times the
    internal speed. Doubling the radius halves the rest frequency. -/
theorem scale (g R : ℝ) (hg : 0 < g) (hR : 0 < R) :
    0 < g/R ∧ g/(2*R) = (g/R)/2 := by
  exact ⟨div_pos hg hR, by field_simp⟩

/-- Packet bound in arbitrary spatial dimension. Each u i is the vector
    (qᵢ c Kᵢ, qᵢ ωᵢ) with nonnegative action qᵢ. Its norm is the individual
    energy qᵢ Ωᵢ. The two projections of the sum are c P and ∑ qᵢ ωᵢ. -/
theorem packet {ι V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (s : Finset ι) (u : ι → WithLp 2 (V × ℝ)) (q : ι → ℝ) (w : ℝ)
    (hw : 0 ≤ w) (hq : ∀ i ∈ s, 0 ≤ q i)
    (floor : ∀ i ∈ s, w * q i ≤ (u i).snd) :
    (w * ∑ i ∈ s, q i)^2 ≤ (∑ i ∈ s, u i).snd ^ 2 ∧
    (∑ i ∈ s, u i).snd ^ 2 ≤
      (∑ i ∈ s, ‖u i‖)^2 - ‖(∑ i ∈ s, u i).fst‖^2 := by
  have h : w * ∑ i ∈ s, q i ≤ (∑ i ∈ s, u i).snd := by
    change _ ≤ (WithLp.sndₗ 2 ℝ V ℝ) (∑ i ∈ s, u i)
    rw [map_sum, Finset.mul_sum]
    exact Finset.sum_le_sum floor
  have h0 := mul_nonneg hw (Finset.sum_nonneg hq)
  refine ⟨(sq_le_sq₀ h0 (h0.trans h)).mpr h, ?_⟩
  have hn := norm_sum_le s u
  have hs := (sq_le_sq₀ (norm_nonneg _) ((norm_nonneg _).trans hn)).mpr hn
  rw [WithLp.prod_norm_sq_eq_of_L2, Real.norm_eq_abs, sq_abs] at hs
  linarith

noncomputable section

/- Finite neutral sector (n = 0). The harmonic labels, the triality rule
   and the eigenvalue formula are inputs. ν = v/R_C. The scalar σ is the
   spin frequency. The real coefficients below are in an orthonormal
   internal basis, with spatial waves of the same harmonic combined first. -/

structure Harmonic where
  a : ℕ
  b : ℕ
  neutral : ((b : ℤ) - a) % 3 = 0
  σ : ℝ

def Harmonic.cost (r : Harmonic) (ν : ℝ) : ℝ :=
  r.σ^2 + ((↑(r.a*r.a + r.a*r.b + r.b*r.b + 3*r.a + 3*r.b) : ℝ) / 3) * ν^2

/-- In the neutral sector every colour-changing harmonic costs at least
    3ν² in squared frequency. The integer step follows ColourFrequencies. -/
theorem colourCost (r : Harmonic) (ν : ℝ) (active : 0 < r.a + r.b) :
    3 * ν^2 ≤ r.cost ν := by
  obtain ⟨a,b,neutral,σ⟩ := r
  change 0 < a + b at active
  have h : 9 ≤ a*a + a*b + b*b + 3*a + 3*b := by
    by_cases h : 3 ≤ a + b
    · omega
    have small : a = 0 ∨ a = 1 ∨ a = 2 := by omega
    rcases small with rfl | rfl | rfl
    · omega
    · have hb : b = 1 := by omega
      rw [hb]
    · omega
  have h' : (9 : ℝ) ≤ ↑(a*a + a*b + b*b + 3*a + 3*b) := Nat.ofNat_le_cast.mpr h
  apply le_add_of_nonneg_of_le (sq_nonneg σ)
  exact mul_le_mul_of_nonneg_right (by dsimp; linarith) (sq_nonneg ν)

structure Event where
  x : ℝ
  y : ℝ
  z : ℝ
  ct : ℝ

/-- Pointwise bound after diagonalising the internal Dirichlet form.
    At a node the lower bound may vanish. -/
theorem localStrain {ι : Type*} (s : Finset ι) (r : ι → Harmonic)
    (φ : ι → Event → ℝ) (X : Event) (ν : ℝ) :
    (3 * ν^2 / 2) * (∑ i ∈ s with 0 < (r i).a + (r i).b, (φ i X)^2)
      ≤ (1/2 : ℝ) * ∑ i ∈ s, (r i).cost ν * (φ i X)^2 := by
  rw [Finset.sum_filter, Finset.mul_sum, Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  split
  · next hi =>
      linarith [mul_le_mul_of_nonneg_right (colourCost (r i) ν hi) (sq_nonneg (φ i X))]
  · rw [mul_zero]
    unfold Harmonic.cost
    positivity

structure Mode where
  kx : ℝ
  ky : ℝ
  kz : ℝ
  Ω : ℝ
  r : Harmonic

def Mode.phase (m : Mode) (c : ℝ) (X : Event) : ℝ :=
  m.kx*X.x + m.ky*X.y + m.kz*X.z - (m.Ω/c)*X.ct

def cis (θ : ℝ) : ℂ := Complex.exp ((θ : ℂ) * Complex.I)

def Mode.factor (m : Mode) (c : ℝ) (X : Event) : ℂ := cis (m.phase c X)

/-- Inverse length Ω/c multiplies ct. The resulting phase is dimensionless. -/
theorem phaseCT (m : Mode) (x y z t c : ℝ) (hc : 0 < c) :
    m.phase c ⟨x,y,z,c*t⟩ = m.kx*x + m.ky*y + m.kz*z - m.Ω*t := by
  simp only [Mode.phase, ← mul_assoc (m.Ω/c), div_mul_cancel₀ _ hc.ne']

/-- The 4D Fourier symbol is supplied by the separated wave equation. -/
def Mode.wave (m : Mode) (c ν : ℝ) : Prop :=
  (m.Ω/c)^2 - (m.kx^2 + m.ky^2 + m.kz^2) = m.r.cost ν / c^2

theorem dispersionXYZ (m : Mode) (c ν : ℝ) (hc : 0 < c) (h : m.wave c ν) :
    m.Ω^2 = (c*m.kx)^2 + (c*m.ky)^2 + (c*m.kz)^2 + m.r.cost ν := by
  unfold Mode.wave at h
  field_simp at h
  linarith

/-- Agreement at all positions on a line determines the phase slope.
    If the slopes differ, a half turn of relative phase distinguishes them. -/
theorem slope (a b : ℝ) (h : ∀ t : ℝ, cis (a*t) = cis (b*t)) : a = b := by
  by_contra hne
  let t := Real.pi/(a-b)
  have hp : a*t - b*t = Real.pi := by
    rw [← sub_mul, mul_div_cancel₀ _ (sub_ne_zero.mpr hne)]
  have he : cis (a*t - b*t) = 1 := by
    unfold cis at *
    rw [Complex.ofReal_sub, sub_mul, Complex.exp_sub, h t, div_self (Complex.exp_ne_zero _)]
  rw [hp, cis, Complex.exp_pi_mul_I] at he
  norm_num at he

/-- Translation characters on all four axes determine the internal cost.
    Equal laboratory frequencies alone would leave the spatial terms free. -/
theorem sameCost (m n : Mode) (c ν : ℝ) (hc : 0 < c)
    (hm : m.wave c ν) (hn : n.wave c ν)
    (same : ∀ X : Event, m.factor c X = n.factor c X) :
    m.r.cost ν = n.r.cost ν := by
  have hx : m.kx = n.kx := slope _ _ (fun t => by
    simpa [Mode.factor, Mode.phase] using same ⟨t,0,0,0⟩)
  have hy : m.ky = n.ky := slope _ _ (fun t => by
    simpa [Mode.factor, Mode.phase] using same ⟨0,t,0,0⟩)
  have hz : m.kz = n.kz := slope _ _ (fun t => by
    simpa [Mode.factor, Mode.phase] using same ⟨0,0,t,0⟩)
  have ht : -m.Ω = -n.Ω := slope _ _ (fun t => by
    simpa [Mode.factor, phaseCT _ _ _ _ _ _ hc] using same ⟨0,0,0,c*t⟩)
  have he := dispersionXYZ m c ν hc hm
  rw [hx, hy, hz, neg_inj.mp ht] at he
  linarith [dispersionXYZ n c ν hc hn]

variable {ι : Type*}

def shift (m : ι → Mode) (c : ℝ) (X : Event) (b : ι → ℂ) (i : ι) : ℂ :=
  (m i).factor c X * b i

/-- Translation changes individual phases, preserving modal action.
    This norm is taken before summing modes, never on the local field. -/
theorem actionAt (m : ι → Mode) (c : ℝ) (X : Event) (b : ι → ℂ) (i : ι) :
    ‖shift m c X b i‖^2 = ‖b i‖^2 := by
  simp [shift, Mode.factor, cis, Complex.norm_exp_ofReal_mul_I]

/-- A finite substitute for the joint spectral projection argument.
    To preserve component i while killing a colour-changing component j,
    subtract its multiple from a translate on which their phases differ.
    If i were below the threshold, this would leave a nonzero vector in S
    with every colour-changing component zero, violating detection. -/
theorem finiteFilter [Fintype ι] (m : ι → Mode) (c ν : ℝ) (hc : 0 < c)
    (law : ∀ i, (m i).wave c ν) (S : Submodule ℂ (ι → ℂ))
    (stable : ∀ X b, b ∈ S → shift m c X b ∈ S)
    (detect : ∀ b ∈ S, (∀ j, 0 < (m j).r.a + (m j).r.b → b j = 0) → b = 0)
    (b : ι → ℂ) (hb : b ∈ S) (i : ι) (hi : b i ≠ 0) :
    3 * ν^2 ≤ (m i).r.cost ν := by
  classical
  by_contra! low
  let active := fun j => 0 < (m j).r.a + (m j).r.b
  have remove (s : Finset ι) :
      ∃ f ∈ S, f i ≠ 0 ∧ ∀ j ∈ s, active j → f j = 0 := by
    induction s using Finset.induction_on with
    | empty => exact ⟨b, hb, hi, by simp⟩
    | @insert j s _ ih =>
      obtain ⟨f,hf,hfi,hzero⟩ := ih
      by_cases hj : active j
      · have sep : ∃ X, (m i).factor c X ≠ (m j).factor c X := by
          by_contra! same
          have eq := sameCost (m i) (m j) c ν hc (law i) (law j) same
          exact low.not_ge (eq.symm ▸ colourCost (m j).r ν hj)
        obtain ⟨X,hX⟩ := sep
        refine ⟨shift m c X f - (m j).factor c X • f,
          S.sub_mem (stable X f hf) (S.smul_mem _ hf), ?_, ?_⟩
        · simp only [Pi.sub_apply, shift, Pi.smul_apply, smul_eq_mul, ← sub_mul]
          exact mul_ne_zero (sub_ne_zero.mpr hX) hfi
        · intro k hk ha
          rcases Finset.mem_insert.mp hk with rfl | hk
          · simp [shift]
          · simp [shift, hzero k hk ha]
      · refine ⟨f,hf,hfi,?_⟩
        intro k hk ha
        rcases Finset.mem_insert.mp hk with rfl | hk
        · exact (hj ha).elim
        · exact hzero k hk ha
  obtain ⟨f,hf,hfi,hzero⟩ := remove Finset.univ
  have he := detect f hf (fun j => hzero j (Finset.mem_univ j))
  exact hfi (congrFun he i)

/-- Total energy on each translated slice for the nonnegative branch
    with an action quantum h = ℏ. The threshold is independent of X.
    The sum runs over spectral energies integrated over the whole slice. -/
theorem sliceEnergy [Fintype ι] (m : ι → Mode) (c v R h : ℝ)
    (hc : 0 < c) (hv : 0 < v) (hR : 0 < R) (hh : 0 < h)
    (law : ∀ i, (m i).wave c (v/R)) (branch : ∀ i, 0 ≤ (m i).Ω)
    (S : Submodule ℂ (ι → ℂ)) (stable : ∀ X b, b ∈ S → shift m c X b ∈ S)
    (detect : ∀ b ∈ S, (∀ j, 0 < (m j).r.a + (m j).r.b → b j = 0) → b = 0)
    (b : ι → ℂ) (hb : b ∈ S) (quantum : h ≤ ∑ i, ‖b i‖^2) :
    0 < √3 * (v/R) * h ∧
    ∀ X, √3 * (v/R) * h ≤ ∑ i, (m i).Ω * ‖shift m c X b i‖^2 := by
  have hw : 0 < √3 * (v/R) := by positivity
  refine ⟨mul_pos hw hh, ?_⟩
  intro X
  refine (mul_le_mul_of_nonneg_left quantum hw.le).trans ?_
  rw [Finset.mul_sum]
  apply Finset.sum_le_sum
  intro i _
  rw [actionAt]
  by_cases hi : b i = 0
  · simp [hi]
  apply mul_le_mul_of_nonneg_right _ (sq_nonneg _)
  apply (sq_le_sq₀ hw.le (branch i)).mp
  rw [mul_pow, Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3), dispersionXYZ _ _ _ hc (law i)]
  exact le_add_of_nonneg_of_le (by positivity)
    (finiteFilter m c (v/R) hc law S stable detect b hb i hi)

/-- A neutral adjoint at rest realizes the frequency in a periodic box
    admitting the zero spatial mode. -/
theorem restMode (c ν : ℝ) :
    (Mode.mk 0 0 0 (√3 * ν) ⟨1,1,by decide,0⟩).wave c ν := by
  simp only [Mode.wave, Harmonic.cost, div_pow, mul_pow, Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3)]
  norm_num

/-- With unrestricted wave numbers the constant harmonic has a positive
    frequency low enough to beat any proposed positive energy threshold.
    This gives a spectral label or a mode in a suitably chosen box. -/
theorem softMode (c ν h δ : ℝ) (hc : 0 < c) (hh : 0 < h) (hd : 0 < δ) :
    ∃ k Ω : ℝ, 0 < k ∧ 0 < Ω ∧ h*Ω < δ ∧
      (Mode.mk k 0 0 Ω ⟨0,0,by decide,0⟩).wave c ν := by
  let Ω := δ/(2*h)
  have hp : 0 < Ω := by unfold Ω; positivity
  refine ⟨Ω/c, Ω, div_pos hp hc, hp, ?_, ?_⟩
  · unfold Ω
    field_simp
    linarith
  · simp [Mode.wave, Harmonic.cost]

end

#print axioms dispersion
#print axioms scale
#print axioms packet
#print axioms colourCost
#print axioms localStrain
#print axioms phaseCT
#print axioms dispersionXYZ
#print axioms slope
#print axioms sameCost
#print axioms actionAt
#print axioms finiteFilter
#print axioms sliceEnergy
#print axioms restMode
#print axioms softMode
end LengthToMass
