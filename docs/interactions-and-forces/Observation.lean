import Std

/-!
# Observation by a receiving standing wave

Finite T09–T11 model for a fixed receiver preparation, window and resolution.
S indexes the preparations being compared. Configuration identifiers refer to
whole alternatives, including unshown partners. Mode samples include the
chosen window and internal quadrature. All route amplitudes share an exact
integer grid. Only ratios of weights matter.

Inputs include the standing and receiving tests, permitted couplings, incident
maps, intermediate transfer factors, complete masks, readout resolution and
one supported selection. The model does not derive these inputs.
-/
namespace Observation

/- O1. Four proposed carrier types. Case analysis covers this type only. -/
inductive Carrier where
  | photon | electrostatic | weak | strong
  deriving DecidableEq, Repr

def Listed (c : Carrier) : Prop :=
  c = .photon ∨ c = .electrostatic ∨ c = .weak ∨ c = .strong

theorem fourCases (c : Carrier) : Listed c := by
  cases c <;> simp [Listed]

/-- A separate completeness test for an unrestricted response law.
A visible difference at identical four-channel data would refute sufficiency. -/
def FourDataSuffice {X D : Type} (data : X → Carrier → D) (visible : X → X → Prop) : Prop :=
  ∀ x y, data x = data y → ¬ visible x y

theorem fourData_refuted {X D : Type} {data : X → Carrier → D} {visible : X → X → Prop}
    {x y : X} (same : ∀ c, data x c = data y c) (difference : visible x y) :
    ¬ FourDataSuffice data visible :=
  fun sufficient => sufficient x y (funext same) difference

structure Amp where
  re : Int
  im : Int
  deriving DecidableEq, Repr

namespace Amp
def zero : Amp := ⟨0,0⟩
def one : Amp := ⟨1,0⟩
def add (a b : Amp) : Amp := ⟨a.re+b.re,a.im+b.im⟩
def mul (a b : Amp) : Amp :=
  ⟨a.re*b.re - a.im*b.im, a.re*b.im + a.im*b.re⟩
def conj (a : Amp) : Amp := ⟨a.re,-a.im⟩
def sq (a : Amp) : Nat := a.re.natAbs^2 + a.im.natAbs^2

@[simp] theorem leftZero (a : Amp) : mul zero a = zero := by
  simp [mul,zero]
@[simp] theorem rightZero (a : Amp) : mul a zero = zero := by
  simp [mul,zero]
@[simp] theorem sqZero : sq zero = 0 := by decide

def sum {α : Type} (f : α → Amp) : List α → Amp
  | [] => zero
  | x :: xs => add (f x) (sum f xs)

theorem oneContributes {α : Type} {f : α → Amp} {xs : List α}
    (h : sum f xs ≠ zero) : ∃ x ∈ xs, f x ≠ zero := by
  induction xs with
  | nil => exact False.elim (h rfl)
  | cons x xs ih =>
    by_cases hx : f x = zero
    · have tail : sum f xs ≠ zero := by
        intro he
        apply h
        rw [sum,hx,he]
        rfl
      obtain ⟨y,hy,hn⟩ := ih tail
      exact ⟨y, List.mem_cons_of_mem _ hy, hn⟩
    · exact ⟨x, by simp, hx⟩

def product : List Amp → Amp
  | [] => one
  | x :: xs => mul x (product xs)

theorem everyLink {xs : List Amp} (h : product xs ≠ zero) :
    ∀ x ∈ xs, x ≠ zero := by
  induction xs with
  | nil => simp
  | cons a xs ih =>
    intro x hx
    rcases List.mem_cons.mp hx with rfl | hm
    · intro he
      apply h
      simp [product,he]
    · apply ih _ x hm
      intro he
      apply h
      simp [product,he]
end Amp

/- O2. A receiver state has a resolvable class and finer structure.
The space index identifies the internal “what” space. A receiving role
does not imply that a response occurs on this trial. -/
structure WaveState where
  label : Nat
  fine : Nat
  deriving DecidableEq

structure Mode where
  space : Nat
  samples : List (Nat × Amp)
  standing : Bool
  receiving : Bool
  ready : WaveState
  deriving DecidableEq

def Observer (m : Mode) : Prop := m.standing = true ∧ m.receiving = true

instance (m : Mode) : Decidable (Observer m) := by unfold Observer; infer_instance

/-- The two configurations identify the full change being tested.
The same receiver is compared before and after that change. -/
structure Transition where
  initial : Nat
  final : Nat
  receiver : Mode
  after : WaveState
  deriving DecidableEq

def Resolved (d : Transition) : Prop := d.after.label ≠ d.receiver.ready.label

instance (d : Transition) : Decidable (Resolved d) := by unfold Resolved; infer_instance

theorem resolvedChange {d : Transition} (h : Resolved d) : d.after ≠ d.receiver.ready :=
  fun eq => h (congrArg WaveState.label eq)

/-- Interaction is a permitted coupling between configurations.
The permission rule can be used without a receiver or an observation. -/
def Interaction {X : Type} (permitted : X → X → Bool) (x y : X) : Prop :=
  permitted x y = true

/-- The permission rule checks the route as a whole. Intermediate transfers
are supplied in order. The incident map already acts on the ready wave.
Its final two arguments specify the internal space and site. -/
structure Route (S : Type) where
  carrier : Carrier
  change : Transition
  permits : S → Carrier → Nat → Nat → Bool
  links : S → List Amp
  incident : S → Carrier → Nat → Nat → Amp

variable {S : Type}

def Route.receiver (r : Route S) : Mode := r.change.receiver

def Permitted (s : S) (r : Route S) : Prop :=
  Interaction (r.permits s r.carrier) r.change.initial r.change.final

instance (s : S) (r : Route S) : Decidable (Permitted s r) := by
  unfold Permitted Interaction
  infer_instance

def overlap (s : S) (r : Route S) : Amp :=
  Amp.sum (fun u => Amp.mul (Amp.conj u.2)
    (r.incident s r.carrier r.receiver.space u.1)) r.receiver.samples

def term (s : S) (r : Route S) : Amp :=
  if Observer r.receiver ∧ Permitted s r then
    Amp.mul (Amp.product (r.links s)) (overlap s r)
  else Amp.zero

def Connected (s : S) (r : Route S) : Prop :=
  Listed r.carrier ∧ Observer r.receiver ∧ overlap s r ≠ Amp.zero ∧
    Permitted s r ∧ ∀ z ∈ r.links s, z ≠ Amp.zero

theorem routeGate {s : S} {r : Route S} (h : term s r ≠ Amp.zero) :
    Connected s r := by
  have ok : Observer r.receiver ∧ Permitted s r := by
    by_cases hp : Observer r.receiver ∧ Permitted s r
    · exact hp
    · exact False.elim (h (by simp [term,hp]))
  refine ⟨fourCases _,ok.1,?_,ok.2,Amp.everyLink ?_⟩
  · intro hz
    exact h (by simp [term,ok,hz])
  · intro hz
    exact h (by simp [term,ok,hz])

theorem brokenLink {s : S} {r : Route S} (h : Amp.zero ∈ r.links s) :
    term s r = Amp.zero := by
  by_cases he : term s r = Amp.zero
  · exact he
  · exact False.elim ((routeGate he).2.2.2.2 _ h rfl)

/- O3. Add routes coherently only inside one complete alternative.
A nonzero total needs at least one connected route. -/
def together (s : S) (rs : List (Route S)) : Amp := Amp.sum (term s) rs

theorem connectedRoute {s : S} {rs : List (Route S)}
    (hne : together s rs ≠ Amp.zero) : ∃ r ∈ rs, Connected s r := by
  obtain ⟨r,hr,hw⟩ := Amp.oneContributes (f := term s) (xs := rs) hne
  exact ⟨r,hr,routeGate hw⟩

/- O4. The mask applies to complete outcomes, after interference.
'balanced' supplies the T10 scalar check, f m / γ = ℳ, for the entire
outcome including compensation once. Geometry and compatibility are supplied.
The energy threshold is receiver-specific and can be zero. -/
structure Gate where
  geometry : Bool
  compatible : Bool
  granular : Bool
  balanced : Bool
  stored : Nat
  delivered : Nat
  cost : Nat
  volume : Nat

def Pass (g : Gate) : Prop :=
  (g.geometry = true ∧ g.compatible = true ∧ g.granular = true) ∧ g.balanced = true ∧ g.cost ≤ g.stored + g.delivered

instance (g : Gate) : Decidable (Pass g) := by unfold Pass; infer_instance

/-- One exclusive complete outcome per entry, one final mode per entry.
Separate recoil states can have the same receiver label. The carried branch
is the route model for this transition, including an unresolved transition.
Other outcomes use their own amplitudes even if an unrelated change occurs. -/
structure Outcome (S : Type) where
  change : Transition
  carried : Bool
  paths : List (Route S)
  quiet : S → Amp
  gate : S → Gate

def Outcome.routes (a : Outcome S) : List (Route S) :=
  a.paths.filter (fun r => decide (r.change = a.change))

theorem matchesOutcome {a : Outcome S} {r : Route S} (h : r ∈ a.routes) :
    r.change = a.change :=
  of_decide_eq_true (List.mem_filter.mp h).2

/-- The label follows from the receiver transition. It cannot set the amplitude. -/
def Outcome.report (a : Outcome S) : Option Nat :=
  if a.carried = true ∧ Resolved a.change then some a.change.after.label else none

theorem report_iff {a : Outcome S} :
    a.report.isSome = true ↔ a.carried = true ∧ Resolved a.change := by
  unfold Outcome.report
  split <;> simp_all

def amplitude (s : S) (a : Outcome S) : Amp :=
  if a.carried then together s a.routes else a.quiet s

theorem responseAmplitude {a : Outcome S} {s : S} (h : a.report.isSome = true) :
    amplitude s a = together s a.routes := by
  simp [amplitude,(report_iff.mp h).1]

def weight (s : S) (a : Outcome S) : Nat :=
  if Pass (a.gate s) then (a.gate s).volume * (amplitude s a).sq else 0

theorem admitted_iff {s : S} {a : Outcome S} :
    0 < weight s a ↔ Pass (a.gate s) ∧ 0 < (a.gate s).volume ∧
      0 < (amplitude s a).sq := by
  by_cases hp : Pass (a.gate s)
  · simp only [weight,hp,ite_true]
    constructor
    · intro h
      refine ⟨True.intro, Nat.pos_of_ne_zero ?_, Nat.pos_of_ne_zero ?_⟩
      · intro he
        simp [he] at h
      · intro he
        simp [he] at h
    · exact fun h => Nat.mul_pos h.2.1 h.2.2
  · simp [weight,hp]

theorem belowCost {s : S} {a : Outcome S}
    (h : (a.gate s).stored + (a.gate s).delivered < (a.gate s).cost) :
    weight s a = 0 := by
  have hn : ¬ Pass (a.gate s) := fun g => Nat.not_le.mpr h g.2.2
  simp [weight,hn]

/- O5. Keep all exclusive outcomes, including silence, in the denominator.
The exact probability of a test is count / total. No rounding or division
by zero is needed to compare two such probabilities. -/
abbrev Menu (S : Type) := List (Outcome S)
abbrev Test := Option Nat → Bool

def count (s : S) (t : Test) : Menu S → Nat
  | [] => 0
  | a :: m => (if t a.report then weight s a else 0) + count s t m

def total (s : S) (m : Menu S) := count s (fun _ => true) m

theorem partition (s : S) (m : Menu S) (t : Test) :
    count s t m + count s (fun y => !(t y)) m = total s m := by
  unfold total
  induction m with
  | nil => rfl
  | cons a m ih =>
    cases he : t a.report <;> simp only [count,he,Bool.not_true,Bool.not_false,
      Bool.false_eq_true,ite_false,ite_true] <;> omega

def IsResponse : Test := Option.isSome

def Possible (s : S) (m : Menu S) : Prop := 0 < count s IsResponse m

theorem possible_iff (s : S) (m : Menu S) :
    Possible s m ↔ ∃ a ∈ m, a.report.isSome = true ∧ 0 < weight s a := by
  unfold Possible
  induction m with
  | nil => simp [count]
  | cons a m ih =>
    have plus (x y : Nat) : 0 < x + y ↔ 0 < x ∨ 0 < y := by omega
    cases he : a.report.isSome <;>
      simp [count,IsResponse,he,plus] at ih ⊢ <;> rw [ih]

theorem positive_total {s : S} {m : Menu S} (p : Possible s m) :
    0 < total s m := by
  have h := partition s m IsResponse
  unfold Possible at p
  omega

/- O6. Collapse supplies one supported outcome. It need not be a response. -/
structure Selection (s : S) (m : Menu S) where
  chosen : Outcome S
  member : chosen ∈ m
  supported : 0 < weight s chosen

/-- T11 reads the one complete outcome already supplied by T10. -/
def actualReadout {s : S} {m : Menu S} (q : Selection s m) : Option Nat :=
  q.chosen.report

def Occurs {s : S} {m : Menu S} (q : Selection s m) : Prop :=
  (actualReadout q).isSome = true

theorem oneCollapse_oneReadout {s : S} {m : Menu S} (q : Selection s m)
    {x y : Option Nat} (hx : actualReadout q = x) (hy : actualReadout q = y) : x = y :=
  hx.symm.trans hy

theorem sameSelection {s : S} {m : Menu S} (q : Selection s m)
    (left right : Outcome S → Option Nat) :
    ∃ a ∈ m, 0 < weight s a ∧ left a = left q.chosen ∧ right a = right q.chosen :=
  ⟨q.chosen,q.member,q.supported,rfl,rfl⟩

theorem zeroTotal_noSelection {s : S} {m : Menu S} (hz : total s m = 0) :
    ¬ Nonempty (Selection s m) := by
  have bound (l : Menu S) (a : Outcome S) (ha : a ∈ l) : weight s a ≤ total s l := by
    induction l with
    | nil => simp at ha
    | cons b l ih =>
      have e : total s (b :: l) = weight s b + total s l := by rfl
      rw [e]
      rcases List.mem_cons.mp ha with h | h
      · subst a
        omega
      · have := ih h
        omega
  rintro ⟨q⟩
  exact (Nat.not_le_of_lt q.supported) (hz ▸ bound m q.chosen q.member)

/-- A carrier-induced change uses the matched, coherently combined routes.
A raw permission or a coincidental change cannot supply this evidence. -/
def CarrierInduced (s : S) (a : Outcome S) : Prop :=
  a.carried = true ∧ together s a.routes ≠ Amp.zero

/-- Observation is a distinguishable carrier-induced change in the receiving
standing wave of the one selected configuration. -/
def Observation {s : S} {m : Menu S} (q : Selection s m) : Prop :=
  Observer q.chosen.change.receiver ∧ CarrierInduced s q.chosen ∧ Resolved q.chosen.change

theorem occurs_iff_observation {s : S} {m : Menu S} (q : Selection s m) :
    Occurs q ↔ Observation q := by
  constructor
  · intro h
    have hp : q.chosen.report.isSome = true := h
    obtain ⟨hc,hd⟩ := report_iff.mp hp
    have ha := (admitted_iff.mp q.supported).2.2
    rw [responseAmplitude hp] at ha
    have hn : together s q.chosen.routes ≠ Amp.zero := by
      intro hz
      simp [hz] at ha
    obtain ⟨r,hr,hconn⟩ := connectedRoute hn
    have ho := hconn.2.1
    unfold Route.receiver at ho
    rw [matchesOutcome hr] at ho
    exact ⟨ho,⟨hc,hn⟩,hd⟩
  · rintro ⟨_,⟨hc,_⟩,hd⟩
    exact report_iff.mpr ⟨hc,hd⟩

theorem observation_requires_interaction {s : S} {m : Menu S} (q : Selection s m)
    (h : Observation q) :
    q.chosen.change.after ≠ q.chosen.change.receiver.ready ∧
    ∃ r ∈ q.chosen.routes, Listed r.carrier ∧
      Interaction (r.permits s r.carrier) q.chosen.change.initial q.chosen.change.final := by
  obtain ⟨r,hr,hc⟩ := connectedRoute h.2.1.2
  refine ⟨resolvedChange h.2.2,r,hr,hc.1,?_⟩
  rw [← matchesOutcome hr]
  exact hc.2.2.2.1

theorem canSelect (s : S) (m : Menu S) :
    Possible s m ↔ ∃ q : Selection s m, Occurs q := by
  constructor
  · intro p
    obtain ⟨a,hm,hr,hw⟩ := (possible_iff s m).mp p
    exact ⟨⟨a,hm,hw⟩,hr⟩
  · rintro ⟨q,hq⟩
    exact (possible_iff s m).mpr ⟨q.chosen,q.member,hq,q.supported⟩

theorem observation_chain {s : S} {m : Menu S} (q : Selection s m) (h : Occurs q) :
    Possible s m ∧ Pass (q.chosen.gate s) ∧ 0 < (q.chosen.gate s).volume ∧
    0 < (together s q.chosen.routes).sq ∧
    ∃ r ∈ q.chosen.routes, Connected s r := by
  obtain ⟨hp,hv,ha⟩ := admitted_iff.mp q.supported
  rw [responseAmplitude (a := q.chosen) h] at ha
  refine ⟨(canSelect s m).mpr ⟨q,h⟩, hp,hv,ha,connectedRoute ?_⟩
  intro hz
  simp [hz] at ha

/- O7. Test for a difference a receiver can distinguish, including a change
in its chance of silence. The same menu and test are used on both sides. -/
def Distinguishable (s t : S) (m : Menu S) : Prop :=
  0 < total s m ∧ 0 < total t m ∧
    ∃ b : Test, count s b m * total t m ≠ count t b m * total s m

theorem responseTest {s t : S} {m : Menu S} (h : Distinguishable s t m) :
    ∃ b : Test, b none = false ∧
      count s b m * total t m ≠ count t b m * total s m := by
  obtain ⟨_,_,b,hb⟩ := h
  cases he : b none with
  | false => exact ⟨b,he,hb⟩
  | true =>
    refine ⟨fun y => !(b y), by simp [he], ?_⟩
    intro eq
    have p := congrArg (fun n => n * total t m) (partition s m b)
    have q := congrArg (fun n => n * total s m) (partition t m b)
    simp only [Nat.add_mul] at p q
    rw [Nat.mul_comm (total t m) (total s m)] at q
    omega

theorem differentMember (s t : S) (m : Menu S) (b : Test) (d e : Nat)
    (h : count s b m * d ≠ count t b m * e) :
    ∃ a ∈ m, b a.report = true ∧ weight s a * d ≠ weight t a * e := by
  induction m with
  | nil => simp [count] at h
  | cons a m ih =>
    simp only [count,Nat.add_mul] at h
    by_cases hd : (if b a.report then weight s a else 0) * d =
                 (if b a.report then weight t a else 0) * e
    · obtain ⟨x,hx,hb,hn⟩ := ih (by omega)
      exact ⟨x,List.mem_cons_of_mem _ hx,hb,hn⟩
    · cases hm : b a.report with
      | false => simp [hm] at hd
      | true => exact ⟨a,by simp,hm,by simpa [hm] using hd⟩

def Active (s : S) (a : Outcome S) : Prop :=
  0 < weight s a ∧ ∃ r ∈ a.routes, Connected s r

theorem responseActive {s : S} {a : Outcome S}
    (hw : 0 < weight s a) (hr : a.report.isSome = true) : Active s a := by
  have ha := (admitted_iff.mp hw).2.2
  rw [responseAmplitude hr] at ha
  refine ⟨hw,connectedRoute ?_⟩
  intro hz
  simp [hz] at ha

theorem distinguishable_requires_connection {s t : S} {m : Menu S}
    (h : Distinguishable s t m) :
    ∃ a ∈ m, a.report.isSome = true ∧
      weight s a * total t m ≠ weight t a * total s m ∧ (Active s a ∨ Active t a) := by
  obtain ⟨b,hb,hd⟩ := responseTest h
  obtain ⟨a,hm,hy,hw⟩ := differentMember s t m b _ _ hd
  have hr : a.report.isSome = true := by
    cases he : a.report <;> simp_all
  refine ⟨a,hm,hr,hw,?_⟩
  by_cases hp : 0 < weight s a
  · exact Or.inl (responseActive hp hr)
  · have hz : weight s a = 0 := Nat.eq_zero_of_not_pos hp
    have hp' : 0 < weight t a := by
      apply Nat.pos_of_ne_zero
      intro hx
      rw [hz,hx] at hw
      simp at hw
    exact Or.inr (responseActive hp' hr)

/- O8. Changes in shared geometry are invisible to this setup if they reach
no receiving route, or if all normalized response weights remain unchanged.
This includes indirect paths in the menu, even when a direct link is absent. -/
def NoRoute (s : S) (m : Menu S) : Prop :=
  ∀ a ∈ m, a.report.isSome = true → ∀ r ∈ a.routes, ¬ Connected s r

theorem noRoute_noObservation {s : S} {m : Menu S} (h : NoRoute s m)
    (q : Selection s m) : ¬ Occurs q := by
  intro hit
  obtain ⟨_,_,_,_,r,hr,hc⟩ := observation_chain q hit
  exact h _ q.member hit r hr hc

theorem noRoute_noDistinction {s t : S} {m : Menu S}
    (hs : NoRoute s m) (ht : NoRoute t m) : ¬ Distinguishable s t m := by
  intro hd
  obtain ⟨a,ha,hr,_,h⟩ := distinguishable_requires_connection hd
  rcases h with ⟨_,r,hmem,hc⟩ | ⟨_,r,hmem,hc⟩
  · exact hs _ ha hr r hmem hc
  · exact ht _ ha hr r hmem hc

theorem unchangedShares {s t : S} {m : Menu S}
    (same : ∀ a ∈ m, a.report.isSome = true →
      weight s a * total t m = weight t a * total s m) :
    ¬ Distinguishable s t m := by
  intro hd
  obtain ⟨a,ha,hr,hneq,_⟩ := distinguishable_requires_connection hd
  exact hneq (same a ha hr)

/-- If nothing about a change reaches the incoming contributions, the
geometry used in the weights, the admission tests or the quiet alternatives,
then even a receiver that sees other signals cannot detect this change. -/
def Isolated (s t : S) (m : Menu S) : Prop :=
  ∀ a ∈ m, a.gate s = a.gate t ∧
    (a.carried = false → a.quiet s = a.quiet t) ∧
    (a.carried = true → ∀ r ∈ a.routes, term s r = term t r)

theorem sameSum {α : Type} (f g : α → Amp) (l : List α)
    (h : ∀ x ∈ l, f x = g x) : Amp.sum f l = Amp.sum g l := by
  induction l with
  | nil => rfl
  | cons a l ih =>
    have ha := h a (by simp)
    have hl := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    rw [Amp.sum,Amp.sum,ha,hl]

theorem isolated_same_counts {s t : S} {m : Menu S}
    (h : Isolated s t m) (b : Test) : count s b m = count t b m := by
  induction m with
  | nil => rfl
  | cons a m ih =>
    obtain ⟨hg,hq,hr⟩ := h a (by simp)
    have he : amplitude s a = amplitude t a := by
      cases hl : a.carried with
      | false => simp [amplitude,hl,hq hl]
      | true =>
        have hs := sameSum (term s) (term t) a.routes (hr (by simp [hl]))
        simpa [amplitude,hl,together] using hs
    have hw : weight s a = weight t a := by simp only [weight,hg,he]
    have ih' := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
    rw [count,count,hw,ih']

theorem isolated_invisible {s t : S} {m : Menu S}
    (h : Isolated s t m) : ¬ Distinguishable s t m := by
  rintro ⟨_,_,b,hb⟩
  have ht : total s m = total t m := isolated_same_counts h _
  exact hb (by rw [ht,isolated_same_counts h b])

/-- Quantify separately over every permitted preparation and time window. -/
def DarkFor (s t : S) (allowed : Menu S → Prop) : Prop :=
  ∀ m, allowed m → 0 < total s m → 0 < total t m → ¬ Distinguishable s t m

theorem isolated_for_all {s t : S} {allowed : Menu S → Prop}
    (h : ∀ m, allowed m → Isolated s t m) : DarkFor s t allowed := by
  intro m hm _ _
  exact isolated_invisible (h m hm)

/-- A connected route needs a common internal site with nonzero values
on both sides. A common site alone does not exclude cancellation. -/
theorem sharedSite {s : S} {r : Route S} (h : Connected s r) :
    ∃ u ∈ r.receiver.samples, u.2 ≠ Amp.zero ∧
      r.incident s r.carrier r.receiver.space u.1 ≠ Amp.zero := by
  have hn := h.2.2.1
  unfold overlap at hn
  obtain ⟨u,hu,hp⟩ := Amp.oneContributes hn
  refine ⟨u,hu,?_,?_⟩
  · intro hz
    have cz : Amp.conj u.2 = Amp.zero := by rw [hz]; rfl
    exact hp (by simp [cz])
  · intro hz
    exact hp (by simp [hz])

/-- A uniform change of all weights, silence included, preserves the law.
This applies in particular to a common positive volume factor. -/
theorem common_scale {s t : S} {m : Menu S} (k : Nat)
    (h : ∀ a ∈ m, weight t a = k * weight s a) : ¬ Distinguishable s t m := by
  have scale (b : Test) : count t b m = k * count s b m := by
    induction m with
    | nil => simp [count]
    | cons a m ih =>
      have hm := ih (fun x hx => h x (List.mem_cons_of_mem _ hx))
      have ha := h a (by simp)
      cases hb : b a.report <;> simp [count,hb,ha,hm,Nat.mul_add]
  have ht : total t m = k * total s m := scale _
  apply unchangedShares
  intro a ha _
  rw [ht,h a ha,Nat.mul_left_comm,Nat.mul_assoc]

namespace Checks
/- Exact, finite checks of the chain. Illustrations, not calibrated rates.
Use equal units for two contributions to one response, as in §2.7.
A false/true input indicates whether the second contribution is reversed.
-/
def mode : Mode := ⟨0,[(0,Amp.one)],true,true,⟨0,0⟩⟩
def transition : Transition := ⟨0,1,mode,⟨1,0⟩⟩
def early : Route Bool :=
  ⟨.photon,transition,fun _ _ _ _ => true,fun _ => [],fun _ _ _ _ => Amp.one⟩
def late : Route Bool :=
  { early with incident := fun reversed _ _ _ => if reversed then ⟨-1,0⟩ else Amp.one }
def yes : Gate := ⟨true,true,true,true,2,3,5,1⟩
def pulse : Outcome Bool :=
  ⟨transition,true,[early,late],fun _ => Amp.zero,fun _ => yes⟩
def silence : Outcome Bool :=
  ⟨{transition with final := 2, after := mode.ready},false,[],fun _ => Amp.one,
    fun _ => {yes with delivered := 0,cost := 0}⟩
def trial : Menu Bool := [pulse,silence]

theorem cancellation : term true early ≠ Amp.zero ∧ term true late ≠ Amp.zero ∧
    weight true pulse = 0 ∧ weight false pulse = 4 := by decide

theorem visibleComparison : Distinguishable false true trial := by
  refine ⟨?_,?_,IsResponse,?_⟩ <;> decide

theorem canStillMiss : Possible false trial ∧
    ∃ q : Selection false trial, ¬ Occurs q := by
  refine ⟨?_,⟨silence,?_,?_⟩,?_⟩
  · unfold Possible
    decide
  · exact List.mem_cons_of_mem _ (List.mem_cons_self ..)
  · decide
  · intro h
    exact Bool.noConfusion h

def relayed : Route Bool := { early with links := fun _ => [Amp.one,Amp.one] }
def broken : Route Bool := { early with links := fun _ => [Amp.zero,Amp.one] }
theorem indirect : term true relayed ≠ Amp.zero ∧ term true broken = Amp.zero := by
  decide

def incomplete : Outcome Bool := { pulse with gate := fun _ => {yes with granular := false} }
def unaffordable : Outcome Bool := { pulse with gate := fun _ => {yes with delivered := 2} }
def unbalanced : Outcome Bool := { pulse with gate := fun _ => {yes with balanced := false} }
theorem exclusions : weight false incomplete = 0 ∧ weight false unaffordable = 0 ∧
    weight false unbalanced = 0 := by decide

def noStanding : Route Bool := { early with change := {transition with receiver := {mode with standing := false}} }
def orthogonal : Route Bool := { early with incident := fun _ _ _ _ => Amp.zero }
theorem receiverGate : term true noStanding = Amp.zero ∧ term true orthogonal = Amp.zero := by
  decide

/-- Reversing one isolated amplitude preserves all weights. -/
def single : Outcome Bool := {pulse with paths := [late]}
theorem phaseOnly : ¬ Distinguishable false true [single,silence] := by
  apply unchangedShares
  intro a ha hr
  rcases List.mem_cons.mp ha with ha | ha
  · subst a
    decide
  · have ha' := List.mem_singleton.mp ha
    subst a
    exact False.elim (Bool.noConfusion hr)

/- An unresolved carrier response keeps the weight of its actual route.
An unrelated change also reads as silence, even with a changed class. -/
def smallChange : Transition := {transition with final := 3, after := ⟨0,1⟩}
def smallRoute : Route Bool := {early with change := smallChange}
def unresolved : Outcome Bool := {pulse with change := smallChange, paths := [smallRoute]}
def unrelated : Outcome Bool := {silence with change := {transition with final := 4}}

theorem quietChanges :
    smallChange.after ≠ mode.ready ∧ weight false unresolved = 1 ∧
    unresolved.report = none ∧ Resolved unrelated.change ∧
    weight false unrelated = 1 ∧ unrelated.report = none := by decide

def smallSelection : Selection false [unresolved] :=
  ⟨unresolved, List.mem_cons_self .., by decide⟩

theorem interactionWithoutObservation :
    Permitted false smallRoute ∧ CarrierInduced false smallSelection.chosen ∧
    ¬ Observation smallSelection := by
  refine ⟨by decide, ⟨rfl,by decide⟩, ?_⟩
  intro h
  exact h.2.2 rfl

theorem observedPulse :
    ∃ q : Selection false trial, actualReadout q = some 1 ∧ Observation q := by
  let q : Selection false trial := ⟨pulse, List.mem_cons_self .., by decide⟩
  exact ⟨q,rfl,(occurs_iff_observation q).mp rfl⟩

def denied : Route Bool := {early with permits := fun _ _ _ _ => false}
def notReceiving : Route Bool :=
  {early with change := {transition with receiver := {mode with receiving := false}}}

theorem permissionAndReception :
    overlap false denied ≠ Amp.zero ∧ term false denied = Amp.zero ∧
    notReceiving.receiver.standing = true ∧ term false notReceiving = Amp.zero ∧
    Pass yes ∧ weight false {pulse with paths := [denied]} = 0 := by decide

/- With a relay only, the same readout test separates the intact and
broken paths. The comparison includes the silent alternative. -/
def relayOnly : Outcome Bool :=
  {pulse with paths := [{early with links := fun failed =>
    [if failed then Amp.zero else Amp.one,Amp.one]}]}

theorem relayContrast :
    count false IsResponse [relayOnly,silence] = 1 ∧ total false [relayOnly,silence] = 2 ∧
    count true IsResponse [relayOnly,silence] = 0 ∧ total true [relayOnly,silence] = 1 ∧
    Distinguishable false true [relayOnly,silence] := by
  refine ⟨?_,?_,?_,?_,?_,?_,IsResponse,?_⟩ <;> decide

/- T11's two distinct recoil states. Multiply all amplitudes by five,
including silence. The same label groups weights after squaring. -/
def recoil (i : Nat) (k : Int) : Outcome Bool :=
  let d := {transition with final := i}
  {pulse with change := d, paths :=
    [{early with change := d, incident := fun _ _ _ _ => ⟨k,0⟩},
     {late with change := d, incident := fun rev _ _ _ => ⟨if rev then -k else k,0⟩}]}
def quietFive : Outcome Bool := {silence with quiet := fun _ => ⟨5,0⟩}
def grouped : Menu Bool := [recoil 5 3,recoil 6 4,quietFive]

theorem recoilGrouping :
    (recoil 5 3).change.final ≠ (recoil 6 4).change.final ∧
    (recoil 5 3).report = (recoil 6 4).report ∧
    weight false (recoil 5 3) = 36 ∧ weight false (recoil 6 4) = 64 ∧
    count false IsResponse grouped = 100 ∧ total false grouped = 125 ∧
    count true IsResponse grouped = 0 ∧ total true grouped = 25 := by decide

end Checks

#print axioms Observation.fourData_refuted
#print axioms Observation.occurs_iff_observation
#print axioms Observation.observation_requires_interaction
#print axioms Observation.zeroTotal_noSelection
#print axioms Observation.oneCollapse_oneReadout
#print axioms Observation.sameSelection
#print axioms Observation.Checks.quietChanges
#print axioms Observation.Checks.interactionWithoutObservation
#print axioms Observation.Checks.observedPulse
#print axioms Observation.Checks.permissionAndReception
#print axioms Observation.Checks.relayContrast
#print axioms Observation.Checks.recoilGrouping

#print axioms Observation.observation_chain
#print axioms Observation.distinguishable_requires_connection
#print axioms Observation.noRoute_noObservation
#print axioms Observation.noRoute_noDistinction
#print axioms Observation.isolated_for_all
#print axioms Observation.Checks.phaseOnly
#print axioms Observation.sharedSite
#print axioms Observation.common_scale
#print axioms Observation.canSelect
#print axioms Observation.partition
end Observation

/- Four reductions for the accompanying articles. Constants, mode profiles,
receiver preparation and projection rules must come from the declared model.
All arithmetic below uses integers after the indicated scale conversions. -/
namespace Observation.ChannelChecks

/-- Twice the excitation fraction relative to unit efficiency. Use
vCos = 1, -1 or 0 for the three settings in the pulse comparison. -/
def photonTwice (vCos : Int) : Int := 1 + vCos

theorem photonPulse :
    photonTwice 1 = 2 ∧ photonTwice (-1) = 0 ∧ photonTwice 0 = 1 := by decide

/-- Energies in twentieths of an eV. 204/20 sent, stretch four, 51/20
received. Multiply the cost inequality by n squared before comparing. -/
theorem photonEnergy :
    4 * 51 = 204 ∧ 51 * 2^2 < 272 ∧ 272 ≤ 51 * 3^2 := by decide

/-- The common positive radial factor has been removed. -/
def signedPair (a b : Int) := a*b

theorem electricReverse (a b : Int) :
    signedPair (-a) b = -(signedPair a b) := by exact Int.neg_mul a b

theorem electricPair :
    signedPair (-3) (-3) = 9 ∧ signedPair 3 (-3) = -9 ∧
    (signedPair (-3) (-3))^2 = (signedPair 3 (-3))^2 := by decide

/-- Twice the winding coefficient on matched rows and its projected version. -/
def twiceStep (n k m : Int) : Int := if m = n+k then 2*n+k else 0

def pairedStep (n m : Int) : Int :=
  if n = -1 ∧ m = 2 then twiceStep n 3 m else 0

theorem weakStep :
    twiceStep (-1) 0 2 = 0 ∧ twiceStep (-1) 3 2 = 1 ∧ twiceStep 2 3 5 = 7 ∧
    twiceStep (-1) 3 2 * twiceStep 2 3 5 = 7 ∧ pairedStep (-1) 2 = 1 ∧
    pairedStep 2 5 = 0 := by decide

theorem projectedStops (n m p : Int) :
    pairedStep n m * pairedStep m p = 0 := by
  unfold pairedStep
  split
  · rename_i h
    simp [h.2]
  · simp

/-- Six times the two exchange coefficients, using two like pairs
and four cross pairs with common weights u and v respectively. -/
def sixD (u v : Int) := 2 * (-4*u) + 4 * (-2*v)
def sixS (u v : Int) := 2 * (2*u) + 4 * (-5*v)

theorem strongContrast (u v : Int) :
    sixS u v - sixD u v = 12*(u-v) := by unfold sixS sixD; omega

theorem strongCancel (u v : Int) :
    sixS u v = sixD u v ↔ u = v := by unfold sixS sixD; omega

theorem strongCases :
    sixD 1 1 = -16 ∧ sixS 1 1 = -16 ∧
    sixS 2 1 - sixD 2 1 = 12 ∧ sixS 1 2 - sixD 1 2 = -12 := by decide

/-- Each proposed type can be used in the finite one-site test if the
same checks are supplied. This is a consistency test, not a physical
derivation of a coupling or a calibration of its probability. -/
def exampleResponse (c : Carrier) : Outcome Bool :=
  { Checks.pulse with paths := [{Checks.early with carrier := c}] }

theorem eachCarrier (c : Carrier) :
    (∃ q : Selection false [exampleResponse c, Checks.silence], Observation q) ∧
    (∃ q : Selection false [exampleResponse c, Checks.silence], ¬Observation q) := by
  have h : 0 < weight false (exampleResponse c) := by cases c <;> decide
  constructor
  · let q : Selection false [exampleResponse c, Checks.silence] :=
      ⟨exampleResponse c, by simp, h⟩
    exact ⟨q, (occurs_iff_observation q).mp (by
      change (exampleResponse c).report.isSome = true
      exact (report_iff).mpr ⟨rfl, by change (1:Nat) ≠ 0; decide⟩)⟩
  · let q : Selection false [exampleResponse c, Checks.silence] :=
      ⟨Checks.silence, by simp, by decide⟩
    exact ⟨q, fun obs => Bool.noConfusion (show false = true from
      (occurs_iff_observation q).mpr obs)⟩

end Observation.ChannelChecks
#print axioms Observation.ChannelChecks.eachCarrier
#print axioms Observation.ChannelChecks.photonPulse
#print axioms Observation.ChannelChecks.photonEnergy
#print axioms Observation.ChannelChecks.electricReverse
#print axioms Observation.ChannelChecks.electricPair
#print axioms Observation.ChannelChecks.weakStep
#print axioms Observation.ChannelChecks.projectedStops
#print axioms Observation.ChannelChecks.strongContrast
#print axioms Observation.ChannelChecks.strongCancel
#print axioms Observation.ChannelChecks.strongCases
