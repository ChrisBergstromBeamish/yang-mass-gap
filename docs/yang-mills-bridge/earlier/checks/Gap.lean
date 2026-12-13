import Std

/-!
# A finite form certificate and its limit criterion

Run with Lean 4.37.0-rc1, using only Std.  The scalar field is arbitrary,
subject to the ordered field laws below.  Pairs are real and imaginary
coordinates.  All energy readings are relative to a specified vacuum.
No continuum gauge field or spectral representation is postulated here.
-/
namespace Gap
open Lean.Grind

variable {R : Type} [Field R] [LE R] [LT R] [Std.IsLinearOrder R]
    [Std.LawfulOrderLT R] [OrderedRing R]

theorem sq (x : R) : 0 ≤ x*x := by
  by_cases hx : 0 ≤ x
  · exact OrderedRing.mul_nonneg hx hx
  · have hn : 0 ≤ -x := by grind
    have h := OrderedRing.mul_nonneg hn hn
    grind

theorem sq_pos {x : R} (h : x ≠ 0) : 0 < x*x := by
  by_cases hx : 0 < x
  · exact OrderedRing.mul_pos hx hx
  · have hn : 0 < -x := by grind
    have hp := OrderedRing.mul_pos hn hn
    grind

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem link_cost (g q s : R) :
    let a := q+s
    let b := q-s
    g*(a*a-b*b)*(a*a-b*b) = 16*g*s*s*q*q := by
  dsimp
  grind

theorem clock_floor {g e e₀ w w₀ : R}
    (hg : 0 < g) (hmin : 0 < e₀) (he : e₀ ≤ e)
    (hw : 0 ≤ w) (hw₀ : 0 ≤ w₀)
    (hd : 4*g*e ≤ w*w) (h0 : w₀*w₀ = 4*g*e₀) :
    0 < w₀ ∧ w₀ ≤ w := by
  have hp : 0 < 4*g := by grind
  have hpos := OrderedRing.mul_pos hp hmin
  have hm := OrderedRing.mul_le_mul_of_nonneg_left he (show 0 ≤ 4*g by grind)
  constructor
  · grind
  · apply Std.not_lt.mp
    intro h
    have hx := OrderedRing.mul_pos (show 0 < w₀-w by grind)
        (show 0 < w₀+w by grind)
    grind

/-- Every positive candidate uniform bound fails if all positive background
densities are available and the limiting rest law holds with fixed g. -/
theorem variable_density {g b : R} (hg : 0 < g) (hb : 0 < b) :
    ∃ e w : R, 0 < e ∧ 0 < w ∧ w < b ∧ w*w = 4*g*e := by
  let w := b/2
  have hw : 0 < w ∧ w < b := by
    have h : w * 2 = b := Field.div_mul_cancel (by grind)
    grind
  let e := (w*w)/(4*g)
  have hc : e * (4*g) = w*w := Field.div_mul_cancel (by grind)
  have he : 0 < e := by
    apply Std.not_le.mp
    intro hn
    have hm := OrderedRing.mul_le_mul_of_nonneg_right hn (show 0 ≤ 4*g by grind)
    have hpos := OrderedRing.mul_pos hw.1 hw.1
    grind
  exact ⟨e,w,he,hw.1,hw.2,by grind⟩

/-- z=x+iy, t=p+iq and the off-diagonal entry is u+iv.
    The cross term is 2 Re(conj(z) (u+iv) t). -/
def Q (a b u v x y p q : R) : R :=
  a*(x*x+y*y) + b*(p*p+q*q) + 2*(u*(x*p+y*q)+v*(y*p-x*q))

omit [LE R] [LT R] [Std.IsLinearOrder R] [Std.LawfulOrderLT R] [OrderedRing R] in
theorem complete (a b u v x y p q : R) :
    a*Q a b u v x y p q =
      (a*x+u*p-v*q)*(a*x+u*p-v*q) +
      (a*y+u*q+v*p)*(a*y+u*q+v*p) +
      (a*b-u*u-v*v)*(p*p+q*q) := by
  unfold Q
  grind

theorem block_nonneg {a b u v : R}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hd : u*u+v*v ≤ a*b)
    (x y p q : R) : 0 ≤ Q a b u v x y p q := by
  by_cases ha0 : a = 0
  · have hu : u = 0 := by
      apply Classical.byContradiction
      intro hh
      have h := sq_pos hh
      have k := sq v
      grind
    have hv : v = 0 := by
      apply Classical.byContradiction
      intro hh
      have h := sq_pos hh
      have k := sq u
      grind
    have hp := sq p
    have hq := sq q
    have hm := OrderedRing.mul_nonneg hb (show 0 ≤ p*p+q*q by grind)
    subst a
    subst u
    subst v
    unfold Q
    grind
  · have h1 := sq (a*x+u*p-v*q)
    have h2 := sq (a*y+u*q+v*p)
    have hp := sq p
    have hq := sq q
    have h3 := OrderedRing.mul_nonneg (show 0 ≤ a*b-u*u-v*v by grind)
        (show 0 ≤ p*p+q*q by grind)
    have h4 := complete a b u v x y p q
    apply Std.not_lt.mp
    intro ht
    have hn := OrderedRing.mul_lt_mul_of_pos_left ht (show 0 < a by grind)
    grind

theorem block_iff (a b u v : R) :
    (∀ x y p q, 0 ≤ Q a b u v x y p q) ↔
    0 ≤ a ∧ 0 ≤ b ∧ u*u+v*v ≤ a*b := by
  constructor
  · intro h
    have ha : 0 ≤ a := by
      have hh := h 1 0 0 0
      unfold Q at hh
      clear h
      grind
    have hb : 0 ≤ b := by
      have hh := h 0 0 1 0
      unfold Q at hh
      clear h
      grind
    refine ⟨ha,hb,?_⟩
    apply Std.not_lt.mp
    intro hbad
    by_cases haz : a = 0
    · have ht := h (-(b+1)) 0 u (-v)
      clear h
      subst a
      unfold Q at ht
      have hp := OrderedRing.mul_pos (show 0 < b+2 by grind)
          (show 0 < u*u+v*v by grind)
      grind
    · have ht := h (-u) (-v) a 0
      clear h
      unfold Q at ht
      have hn := OrderedRing.mul_lt_mul_of_pos_left hbad (show 0 < a by grind)
      grind
  · rintro ⟨ha,hb,hd⟩
    exact block_nonneg ha hb hd

/-- All two-channel thresholds, including degenerate endpoint cases. -/
theorem block_floor_iff (A B u v D : R) :
    (∀ x y p q, D*(x*x+y*y+p*p+q*q) ≤ Q A B u v x y p q) ↔
      D ≤ A ∧ D ≤ B ∧ u*u+v*v ≤ (A-D)*(B-D) := by
  have h := block_iff (A-D) (B-D) u v
  constructor
  · intro hq
    have hr : ∀ x y p q, 0 ≤ Q (A-D) (B-D) u v x y p q := by
      intro x y p q
      have h0 := hq x y p q
      unfold Q at h0 ⊢
      clear h hq
      grind
    have hp := h.mp hr
    clear h hr hq
    grind
  · rintro ⟨ha,hb,hd⟩ x y p q
    have h0 := h.mpr ⟨by grind,by grind,hd⟩ x y p q
    unfold Q at h0 ⊢
    clear h
    grind

/-! ## Finite occupations, coherent mixing and binding -/

def total {A : Type} (f : A → R) : List A → R
  | [] => 0
  | x :: xs => f x + total f xs

theorem weighted_bound {A : Type} (rows : List A) (w s : A → R) (d : R)
    (each : ∀ a ∈ rows, d*w a ≤ s a) :
    d * total w rows ≤ total s rows := by
  induction rows with
  | nil => simp only [total]; grind
  | cons x xs ih =>
    have hx := each x (by simp)
    have hr := ih (fun z hz => each z (by simp [hz]))
    simp only [total]
    clear each ih
    grind

theorem modes_nonneg (ms : List R) (d : R) (hd : 0 < d)
    (ok : ∀ m ∈ ms, d ≤ m) : 0 ≤ total id ms := by
  induction ms with
  | nil => simp only [total]; grind
  | cons x xs ih =>
    have hx := ok x (by simp)
    have hr := ih (fun z hz => ok z (by simp [hz]))
    simp only [total,id]
    clear ok ih
    grind

/-- The list contains one energy per occupied quantum, with repetitions.
An empty list stands for a vacuum coordinate. -/
structure Branch (F : Type) where
  w : F
  quanta : List F

def bare (r : Branch R) : R := r.w * total id r.quanta

def Admitted (d : R) (r : Branch R) : Prop :=
  0 ≤ r.w ∧ (r.quanta = [] → r.w = 0) ∧ (∀ m ∈ r.quanta, d ≤ m)

theorem one_branch (d : R) (hd : 0 < d) (r : Branch R)
    (ok : Admitted d r) : d*r.w ≤ bare r := by
  obtain ⟨w,ms⟩ := r
  unfold bare
  unfold Admitted at ok
  simp only at ok ⊢
  obtain ⟨hw,hv,hq⟩ := ok
  cases ms with
  | nil =>
    have h := hv rfl
    subst w
    grind
  | cons x xs =>
    have hx := hq x (by simp)
    have hr := modes_nonneg xs d hd (fun z hz => hq z (by simp [hz]))
    have hm := OrderedRing.mul_le_mul_of_nonneg_right
        (show d ≤ x + total id xs by grind) hw
    simp only [total,id]
    clear hv hq
    grind

theorem bare_floor (rows : List (Branch R)) (d : R) (hd : 0 < d)
    (norm : total Branch.w rows = 1) (ok : ∀ r ∈ rows, Admitted d r) :
    d ≤ total bare rows := by
  have h := weighted_bound rows Branch.w bare d
      (fun r hr => one_branch d hd r (ok r hr))
  rw [norm] at h
  grind

/-- An edge has endpoint allocations a and b, complex coupling u+iv and
complex endpoint amplitudes x+iy and p+iq. The scalar list theorem is valid
for arbitrary choices. Graph consistency remains a modelling requirement. -/
structure Edge (F : Type) where
  a : F
  b : F
  u : F
  v : F
  x : F
  y : F
  p : F
  q : F

def charge (t : Edge R) : R :=
  t.a*(t.x*t.x+t.y*t.y) + t.b*(t.p*t.p+t.q*t.q)

def interference (t : Edge R) : R :=
  2*(t.u*(t.x*t.p+t.y*t.q)+t.v*(t.y*t.p-t.x*t.q))

def Safe (t : Edge R) : Prop :=
  0 ≤ t.a ∧ 0 ≤ t.b ∧ t.u*t.u+t.v*t.v ≤ t.a*t.b

theorem funded_edges (es : List (Edge R)) (ok : ∀ t ∈ es, Safe t) :
    -total charge es ≤ total interference es := by
  have h := weighted_bound es charge interference (-1) (by
    intro t ht
    have hs := ok t ht
    have hq := (block_iff t.a t.b t.u t.v).mpr hs t.x t.y t.p t.q
    unfold Q at hq
    unfold charge interference
    clear ok
    grind)
  grind

/-- The complete remainder outside the listed mixing edges is bnd.
A negative bnd consumes part of the available budget. -/
theorem finite_gap (rows : List (Branch R)) (es : List (Edge R))
    (d β bnd : R) (hd : 0 < d) (hβ : 0 ≤ β ∧ β < 1)
    (norm : total Branch.w rows = 1)
    (admit : ∀ r ∈ rows, Admitted d r) (ok : ∀ t ∈ es, Safe t)
    (budget : total charge es - bnd ≤ β * total bare rows) :
    0 < (1-β)*d ∧
      (1-β)*d ≤ total bare rows + total interference es + bnd := by
  have hs := bare_floor rows d hd norm admit
  have hb := funded_edges es ok
  have hp : 0 < 1-β := by grind
  have hh := OrderedRing.mul_le_mul_of_nonneg_left hs (show 0 ≤ 1-β by grind)
  clear admit ok
  exact ⟨OrderedRing.mul_pos hp hd,by grind⟩

/-- A common floor passes to a target energy approximable from above.
No existence of such approximants or Hilbert-space convergence is claimed. -/
theorem pass_to_limit {A : Type} (E : A → R) (D target : R)
    (bound : ∀ a, D ≤ E a)
    (approx : ∀ ε : R, 0 < ε → ∃ a, E a ≤ target + ε) :
    D ≤ target := by
  apply Std.not_lt.mp
  intro h
  let ε := (D-target)/2
  have he : ε*2 = D-target := Field.div_mul_cancel (by grind)
  obtain ⟨a,ha⟩ := approx ε (by grind)
  have hb := bound a
  clear bound approx
  grind

/-- Equal unit diagonal energies allow arbitrarily small positive floors
if the off-diagonal approaches one. A test in the antisymmetric direction
makes the bound sharp. -/
theorem closing_family (δ : R) (hd : 0 < δ) (hu : δ ≤ 1) :
    0 < δ ∧ (∀ x y p q, δ*(x*x+y*y+p*p+q*q) ≤ Q 1 1 (1-δ) 0 x y p q) ∧
    Q 1 1 (1-δ) 0 1 0 (-1) 0 = 2*δ := by
  refine ⟨hd, ?_, ?_⟩
  · apply (block_floor_iff 1 1 (1-δ) 0 δ).mpr
    grind
  · unfold Q
    grind

/-! ## An exact coefficient-only certificate for an arbitrary finite star

The hub has energy A and amplitude x+iy. Leaf i has energy B i, complex
coupling u i + i v i, and amplitude p i + i q i. Vertices are indexed by I.
An independent channel for every leaf is obtained by choosing distinct indices.
-/
namespace Star
variable {I : Type}

def cost (B u v : I → R) (D : R) (i : I) : R :=
  (u i * u i + v i * v i) / (B i-D)

def leaf (B u v : I → R) (D x y : R) (p q : I → R) (i : I) : R :=
  Q 0 (B i-D) (u i) (v i) x y (p i) (q i)

def shifted (is : List I) (B u v : I → R) (A D x y : R) (p q : I → R) : R :=
  (A-D)*(x*x+y*y) + total (leaf B u v D x y p q) is

theorem one_leaf {b u v a p q : R} (ha : a*b = u*u+v*v)
    (hp : p*b = -u) (hq : q*b = v) (hb : 0 < b) :
    Q 0 b u v 1 0 p q = -a := by
  have hh : (Q 0 b u v 1 0 p q + a)*b = 0 := by
    have hu : u = -(p*b) := by grind
    subst u
    subst v
    unfold Q
    grind
  by_cases h : 0 < Q 0 b u v 1 0 p q + a
  · have he := OrderedRing.mul_pos h hb
    grind
  · by_cases h' : Q 0 b u v 1 0 p q + a < 0
    · have he := OrderedRing.mul_lt_mul_of_pos_right h' hb
      grind
    grind

theorem optimal (is : List I) (B u v : I → R) (D : R)
    (hb : ∀ i ∈ is, D < B i) :
    total (leaf B u v D 1 0 (fun i => -u i / (B i-D)) (fun i => v i / (B i-D))) is
    = -total (cost B u v D) is := by
  induction is with
  | nil => simp only [total]; grind
  | cons i is ih =>
    have hd := hb i (by simp)
    have hn : B i - D ≠ 0 := by grind
    have ht := ih (fun j hj => hb j (by simp [hj]))
    have hs : leaf B u v D 1 0 (fun j => -u j / (B j-D))
        (fun j => v j / (B j-D)) i = -cost B u v D i := by
      unfold leaf cost
      apply one_leaf (Field.div_mul_cancel hn) (Field.div_mul_cancel hn)
          (Field.div_mul_cancel hn) (by grind)
    simp only [total,hs,ht]
    grind

theorem threshold_iff (is : List I) (B u v : I → R) (A D : R)
    (hb : ∀ i ∈ is, D < B i) :
    (∀ x y p q, 0 ≤ shifted is B u v A D x y p q) ↔
      total (cost B u v D) is ≤ A-D := by
  constructor
  · intro h
    have ht := h 1 0 (fun i => -u i / (B i-D)) (fun i => v i / (B i-D))
    unfold shifted at ht
    rw [optimal is B u v D hb] at ht
    clear h hb
    grind
  · intro hc x y p q
    have hm := weighted_bound is (cost B u v D) (leaf B u v D x y p q)
        (-(x*x+y*y)) (by
      intro i hi
      have hd := hb i hi
      have hpos : 0 < B i - D := by grind
      have hz : cost B u v D i * (B i-D) = u i*u i+v i*v i :=
        Field.div_mul_cancel (by grind)
      have ha : 0 ≤ cost B u v D i := by
        apply Std.not_lt.mp
        intro hn
        have h0 := OrderedRing.mul_lt_mul_of_pos_right hn hpos
        have h1 := sq (u i)
        have h2 := sq (v i)
        grind
      have hsq := block_nonneg ha (show 0 ≤ B i-D by grind)
          (show u i*u i+v i*v i ≤ cost B u v D i*(B i-D) by grind) x y (p i) (q i)
      unfold leaf
      unfold Q at hsq ⊢
      clear hb
      grind)
    have hx := sq x
    have hy := sq y
    have ht := OrderedRing.mul_le_mul_of_nonneg_right hc (show 0 ≤ x*x+y*y by grind)
    unfold shifted
    clear hb
    grind

end Star

end Gap


#print axioms Gap.sq
#print axioms Gap.sq_pos
#print axioms Gap.link_cost
#print axioms Gap.clock_floor
#print axioms Gap.variable_density
#print axioms Gap.complete
#print axioms Gap.block_nonneg
#print axioms Gap.block_iff
#print axioms Gap.block_floor_iff
#print axioms Gap.weighted_bound
#print axioms Gap.modes_nonneg
#print axioms Gap.one_branch
#print axioms Gap.bare_floor
#print axioms Gap.funded_edges
#print axioms Gap.finite_gap
#print axioms Gap.pass_to_limit
#print axioms Gap.closing_family
#print axioms Gap.Star.one_leaf
#print axioms Gap.Star.optimal
#print axioms Gap.Star.threshold_iff

