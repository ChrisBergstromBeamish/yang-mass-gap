import Mathlib
import AllPossiblePaths
import GeometryPremise

/-!
# The Collapse (axiom A5), its four clauses: the definitions in Lean

Written by a Claude helper for the lead, 18 December 2026, on `premise_collapse/BRIEF_collapse_lean.md`. This file
writes in Lean the objects of section 0 and the items under the sentences S1 to S4 (N1a to N3c) of
`premise_collapse/COLLAPSE_MATH_UNDER_EACH_SENTENCE_v0.4.md`; its items under S1 to S4 are word for word those of
versions 0.2 and 0.3 (compared by program by the lead, who set this version number). Each definition and each theorem carries the number of the item it writes. The mathematics is what
carries; every docstring is narrative only.

Second part, written by a Claude helper for the lead, 18 December 2026, on
`premise_collapse/BRIEF_collapse_lean_part2.md`: the items under the author's own sentences S5 to S26 of the same
document, version 0.4, appended after the first part's last declaration, inside the same namespace. The first part's
declarations are unchanged. The lists below are extended with the second part's entries, each marked
"(second part)". Nothing is taken as given in the second part either: its model premises (N16d, N22b, N25a) are
predicates or structures, N20a is the type of the event, and what is not proved is a `Statement_` proposition.

Nothing is taken as given in this file. A model premise of the document (N1b, N2d, N3b) is a predicate or a
structure, and it enters a theorem only as a hypothesis. A statement of the document that is not proved here is
written as `def Statement_<item> : Prop`: it names the proposition and claims nothing.

How the collapse works is out of scope by the author's word (msg_955): the items N4a to N4d are out of scope by the
author's word, and nothing in this file stands for them. No definition, function or theorem of this file selects,
constructs or computes which label is drawn, or gives values to the maps component_i: the drawn label and the maps
are arguments.

## Objects of the mathematics library used, and why they are the document's objects

* The options O (section 0): a type `O` with `[Fintype O]`, a type with finitely many members. The empty type is
  one of them, so every theorem below holds also for the empty set of options.
* The test passes : O → {true, false}: a map `O → Bool`; `Bool` has exactly the two members `true` and `false`.
* The complex space of finite dimension with ‖x‖² = Σ_i |x_i|²: `EuclideanSpace ℂ ι` for a type `ι` with
  `[Fintype ι]`: the maps ι → ℂ with the norm √(Σ_i ‖x_i‖²) (theorem `normSq_eq`), where ‖x_i‖ is the modulus
  |x_i| of the complex number x_i. Every finite dimension is one `ι`, the dimension zero included (`ι` empty).
* B_o, Q_pass and Choice (section 0): `B`, `Qpass`, and `Choice`, a subset `Set O`. The number of members |Choice|
  of a finite set is `Set.ncard`.
* The odds (N1a): `odds` takes, besides the label o, a proof that Q_pass > 0. So the odds are defined exactly when
  Q_pass > 0, as in the document; where Q_pass = 0 there is no such proof and there are no odds (N1c (iii)).
* The frames F, the blocks I and the value sets W_i (section 0): any types `F` and `I` and a family
  `W : I → Type`. Section 0 calls F nonempty; no item under S1 to S4 uses that, so F is any type here, the empty
  type included. A configuration on all frames is a member of `Config F I W`: for each block i a map F → W_i.
* The event (section 0, N3a): the structure `CollapseEvent`, with a real number `T`, a label `label` and the maps
  `component i : ℝ → O → (F → W i) → (F → W i)`; `CollapseEvent.after` is after_{T,o}. A map
  ℝ × O × (F → W_i) → (F → W_i) is written in its curried form, which is the same map.
* The step (section 0): ℝ³ is replaced by a real normed space `V` of finite dimension (`[NormedAddCommGroup V]`,
  `[NormedSpace ℝ V]`, `[FiniteDimensional ℝ V]`). ℝ³ with any norm is one such V, and so is every number of place
  coordinates. A step is a member of `V × ℝ`; d_c is `dc c`, written out as ‖x‖ + c|t|. The norm that the library
  gives `V × ℝ` (the larger of ‖x‖ and |t|) is used only inside the proof of N2f, to say that a set is bounded.
  A pairing is a map `V × ℝ → ℂ` (`Pairing V`); |A(s)| is the complex modulus ‖A s‖; Pass(A, η) is `Pass A η`.
* The infimum (N2e): `sInf` of the set of the values of d_c on Pass_k, a set of real numbers.
* The packet (section 0): the structure `Packet`, with shares `r j ≥ 0` that add to 1, wave vectors `k j` and
  frequencies `ω j`, for any finite set `J` of modes. The product k_j·x needs a dot product, which a normed space V
  does not carry. So the wave vector k_j is written as the map x ↦ k_j·x, a continuous linear map `V →L[ℝ] ℝ`. On ℝ³
  with the dot product, and on every finite-dimensional real inner product space, these are the same objects: for
  each continuous linear map φ there is exactly one vector k with φ(x) = ⟪k, x⟫ for every x (theorem
  `wave_map_dot`). So the packets of the document are the packets written here, and the packet is written for
  every norm on V.
* A probability on O (N2b): a map `O → ℝ` with values ≥ 0 that add to 1 (`IsProb`). The set K is a `Finset O`.
* Premise 2's objects (N1e, N1f) are imported from `AllPossiblePaths` (premise 2's Lean file, accepted, sha256
  1b9888cc4281ef5b8a2084b04f0b6091b498b3c74c6c759f9b344d83878c43e4) and are not written again: a collapse is a point
  (`Premise.AllPossiblePaths.Collapse`), and the wave from it after n steps is `Premise.AllPossiblePaths.waveFrom`.
* (second part) E, G, H, G/H, π, h₁, h₂ and the Geometry E × G/H (section 0) are imported from `GeometryPremise`
  (the Geometry's Lean file, accepted, sha256 b83eff69ca7ba074dcb6d03cf3bc858f721549a3a9cff58beafa10e89c1542f3) and
  are not written again: `Premise.Geometry.Event` (ℝ × ℝ³, the time first), `G`, `H`, `InternalSpace` (G ⧸ H),
  `proj` (π), `h₁`, `h₂`, `TheGeometry`. The spin factor Δ = diag(ζ, ζ⁻¹) of h₁ is `h₁.1`.
* (second part) The second form of the odds (section 0, N6a): the structure `SecondForm`, with shares `p o ≥ 0`,
  local factors `w o > 0` and a mask `m o` with `m o = 0 ∨ m o = 1`; Z is `SecondForm.Z`; the odds
  `SecondForm.odds2` take a proof that Z > 0, as `odds` takes one that Q_pass > 0.
* (second part) The centre (N12a): the structure `Places` (finitely many places in a real vector space V, ℝ³ being
  one, with p ≥ 0, w > 0 and Σ p w > 0) and `Places.centre`, the library's `Finset.centerMass` with the numbers
  p_i w_i, which is by its definition (Σ_i p_i w_i)⁻¹ • Σ_i (p_i w_i) • x_i, the document's formula.
* (second part) The domain (section 0, N17a): `domain`, a set of events, for an observer `obs` of any type P and sets
  `Bobs obs t` of places (ℝ³ is the place part `Fin 3 → ℝ` of GEO's `Event`); on the 16, `domain16`, the domain
  times G/H.
* (second part) Coefficient vectors on a finite set J of modes (N16a, N22a): maps `J → ℂ`; |b_j| is the complex
  modulus ‖b j‖; conj is `starRingEnd ℂ`.
* (second part) Per-space and per-dimension maps (N19a): blocks of a type A, dimensions `D a`, value sets `X a d`;
  a configuration is a member of `Cfg A D X`.
* (second part) Probabilities (N20b, N24b): finite sums and series of real numbers (`Finset.sum`, `HasSum`), not the
  library's measure-theoretic probability. The marginals are `marg₁` and `marg₂`; two independent separate draws give
  `indepDraws`, the product of the marginals, which is the definition of independence. In N24b, P(N > n) is S_n, the
  fraction still whole after n opportunities (`wholeAfter`), and P(N = n) = S_{n−1} − S_n (`splitAt`); "N finite with
  probability 1" is that the P(N = n) add to 1, and the mean of N is Σ_n n·P(N = n).
* (second part) The integral of N23b (ii): the library's Bochner integral `∫ y, f y ∂μ` for a measure μ invariant
  under translation (`μ.IsAddRightInvariant`) on a complete real normed space E; ℝ³ with the Lebesgue measure is one.
  Square-integrable is `MemLp ψ 2 μ`.

## What is proved, what is only stated, and what is a premise

Proved: N1c (i), (ii), (iii); N1d; N2a; N2b (i), (ii), (iii); N2e; N2f, and the remark under it that the pairing of a
finite packet is continuous with A(0, 0) = 1 (`N2f_packet`); N2g; N3c (i), (ii). Also proved, for the objects: the
norm of section 0 (`normSq_eq`), the wave vectors as maps (`wave_map_dot`), and what N3b says of the configuration
after the event (`N3b_after`).

Definitions: the objects of section 0; N1a (`odds`); N2c (`step`, `Pass`, `dc`; a sequence `cfg : ℕ → V × ℝ` with
pairings `A : ℕ → Pairing V`, and Pass_k = `Pass (A k) η`); N3a is the type of `CollapseEvent.component`.

Model premises, as predicates or structures, never as given: N1b (`Occurrence`, with the drawn label as an
argument), N2d (`SuccOpt` and `Nearest`, two predicates on a sequence), N3b (`OneTimeOneLabel`).

Stated only: N1f, as `Statement_N1f`. Premise 2's Lean file holds definitions and three statements and proves
nothing; N1f is its item M8a, so its proof belongs with premise 2's file, as the brief asks.

(second part) Proved: N5a; N6b (i), (ii) (`N6b_i_ii`) and (iii); N6c, the general statement (`N6c`) and its
application to the passing options (`N6c_odds`); N7a; N8b, its first sentence restated from GEO's
`N11d_factors_not_one` (`N8b_one_factor`) and its second sentence (`N8b_lift`), proved here in a few lines from GEO's
`N9a_classes` and `N11d_factors`, since GEO's file does not state it; N11b, its event part restated from GEO's `N4b`
(`N11b_event`) and its nine representatives from GEO's `N9e_nine` (`N11b_nine`); N12b (i), (ii), (iii); N14a; N15a;
N16b (`N16b`, `N16b_packet`); N16c (i), (ii), (iii), (iv); N18a (`N18a`, `N18a_dist`); N19b (i), (ii); N19c
(`N19c_general`, `N19c_families`); N19d (i), (ii); N20b, its three general statements (`N20b_label`, `N20b_indep`,
`N20b_differ`); N21b with its closing sentence; N22c; N22d (`N22d`, `N22d_two`); N22e; N23b (i), (ii), (iii); N24b
(i), (ii); N25b (i), (ii) (`N25b_i`, `N25b_ii`, `N25b_ii_seq`). Also proved, as steps: `Qpass_eq_passing`,
`roll_single`, `wtotal_roll`, `wtotal_unitVec`, `unitVec_roll`, `norm_exp_I_mul`, `N11b_wave_of_N1f`.

(second part) Definitions: N6a (`SecondForm`, `SecondForm.Z`, `SecondForm.odds2`); N12a (`Places`,
`Places.centre`); N16a (`pairOldNew`); N17a (`domain`, `domain16`); N19a (`Cfg`, `PerSpace`, `PerDim`); N22a
(`wtotal`, `Roll`); N24a (`wholeAfter`, `splitAt`); and the maps given as examples, none of them the collapse's map:
N15a's `setAtFrame`, N19d's `spinRight`, N23b's `phaseMap` and `centreShift`.

(second part) Model premises, as predicates or structures, never as given: N16d (`NotInterfering`; it is SUCC-OPT of
N2d itself, `N16d_eq_succOpt`); N22b (`A3AtCollapse`, a structure of its two premises, conservation and
ROLLS-OCCUR, for a given relation `Occurs` and a set `Cons` of readings of conserved quantities); N25a (`NextStep`).
N20a is the type of `CollapseEvent.component` (N3a): each block's map takes that block's values only;
`N20a_separate` states what the type gives.

(second part) Stated only: N11b's first sentence (`Statement_N11b_wave`): it is N1f with Ω a finite set of points of
E × G/H, and N1f is stated only; `N11b_wave_of_N1f` proves that N1f gives it. N11b's last clause
(`Statement_N11b_twelve`, no continuous one-to-one map from all of G/H into ℝ¹²): its proof needs invariance of domain
on the 12-manifold G/H, and GEO's Lean file neither writes G/H as a manifold (its N9f) nor proves its N5c.

## Where a statement here differs in its wording from the document

* N1d: the document's h is a map [0, 1] → ℝ. Here h is a map ℝ → ℝ whose hypotheses and conclusion speak only of
  points of [0, 1]; its values elsewhere are not used, so the statement is the document's. It uses no set of
  options.
* N2e and N2g are stated for every real c and η and for every normed group V: their proofs use neither c > 0, nor
  0 ≤ η < 1, nor that V is a real space of finite dimension. The remark under N2f (`N2f_packet`) is stated for
  every real normed space V: its proof does not use the finite dimension. N3c (i) and (ii) are stated for a type ι
  of any size: they use the vectors b_o only through Choice. These are conditions of section 0's setting that the
  items do not state; each statement holds in that setting.
* The hypothesis 0 ≤ η of N2f, the hypothesis that P is a probability in N2b (ii), the hypothesis that F is finite
  in N3c (i), and the hypothesis that Choice is finite (O finite) in N3c (ii) are kept as the items state them;
  the proofs do not use them.
* N2g: in the proof, one passing step at each k is chosen by the library's ordinary means, the tactic `choose`
  (which rests on the choice principle `Classical.choice` of Lean's logic): at each k a member of the nonempty set
  Pass_k, and at the given k₀ the given step. It chooses steps, never a drawn label.
* (second part) How the collapse works stays out of scope. The maps of N15a, N19b (ii) (built in its proof), N19c
  (the constant maps), N19d and N23b are examples of maps of the event's type or of outcome forms on file; none is
  given as the collapse's map. Nothing selects or computes a drawn label: in N5a and N7a the drawn label is an
  argument with the hypothesis `Occurrence` ("at a collapse, under N1b"); in N20b the label is a variable on which a
  probability may be given, and the draw is not written. In N19b (ii) the proof picks one member of each nonempty
  value set (`Classical.choice`), a configuration, never a label.
* (second part) Generality beyond the document's ℝ³: N12a and N12b are stated for every real vector space; N14a for
  every real vector space and every nonzero d; N18a for every additive group (every real vector space is one) and
  every index type of parts, its distances for every normed group (every norm); N23b (ii) for every complete real
  normed space with a measure invariant under translation; N6c for a finite set K in any type; N16c (iv)'s "two
  modes" is any type with exactly the two members j₁ ≠ j₂.
* (second part) Hypotheses kept as the items state them, which the proofs do not use: N6c's a ≥ 0 and v ≥ 0;
  N15a's "W_i has at least two members" (w ≠ z_i(f) already gives it); N16c (iii)'s r_j ≥ 0; N19c's "the set of input
  configurations is not empty" (each candidate is itself an input); N22d_two's "l passes"; N22e's "j passes" and
  "b_j ≠ 0" (a roll exists, so they follow); N23b (i)'s Σ_j |b_j|² = 1 for the totals; N23b (ii)'s "ϑ measurable";
  N23b (iii)'s "two or more passing occupied modes".
* (second part) Conditions of a setting that an item does not state and its proof does not use, left out: N22c and
  N22d hold without Σ_j |b_j|² = 1 (N22d_two and N22e use it and state it); N24b (i) holds for every real p_k, without
  p_k ∈ [0, 1]; N16c (iv) needs no r ≥ 0 and Σ r = 1, which r = 1/2 at both of two modes gives.
* (second part) N8b's second sentence: the lift is given, a path c̃ in G from g to g h with π∘c̃ = c (that one exists,
  and is unique, is GEO's N11b (i), stated only in GEO's file); "does not close" is h ≠ e; the statement holds for
  every such lift.
* (second part) N6b (iii): "with p_i and every m_j, p_j and w_j for j ≠ i held fixed" is a second form S′ with the
  masks and shares of S and the factors of S except at i; "increases strictly with w_i" is that w_i < w′_i gives
  P_i < P′_i when R > 0; "P_i = 1 for every w_i > 0 when R = 0" is P_i = 1 for S and for every such S′.
* (second part) N21b: v⁻ and v⁺ are the factors of two second forms with the same masks and shares. "A collapse
  changes the odds of the second form" is that some P⁺_o ≠ P⁻_o; the closing sentence is proved as: some odds differ
  exactly when two occupied passing options i, j have v⁺_i/v⁻_i ≠ v⁺_j/v⁻_j. "With one occupied passing option" is
  written as "any two occupied passing options are the same option".
* (second part) N23b (ii): "when ∫|y||ψ(y)|² dy is finite" is written as the integrability of y ↦ |ψ(y)|²·y, which on
  ℝ³ is the same condition.

## What is not written here, and why

* N1e: premise 2's object, imported (see above).
* N1g, N1h, N2h, N2i, N2j, N3d, N3e: NOT STATED ON FILE or NOT FIXED in the document; there is no mathematics to
  write.
* N4a to N4d (S4): out of scope by the author's word; nothing here stands for them.
* The document's toy calculations (the two-mode packet under N2g, the dice) are not written.
* (second part) Of the other objects of section 0, E, G and G/H are imported from `GeometryPremise`, and the second
  form of the odds and the domain are written in the second part; Φ is used by no item written here.
* (second part) N13a: a calculation on the author's own numbers; not written (the proof gate: no numbers). The toy
  calculations under N20b and N22d are not written either.
* (second part) The items under S5 to S26 labelled NOT FIXED, NOT STATED ON FILE or OUT OF SCOPE BY THE AUTHOR'S
  WORD get nothing here: N6d, N6e, N8a, N9a, N10b, N11c, N12c, N13b, N14b, N15b, N16e, N17c, N17d, N18b, N18c,
  N19e, N20c, N21a, N21c, N22f, N22g, N23a, N24c, N24d; and N4a to N4d, to which S26 points.
* (second part) N10a (MODEL PREMISE: the step is measured in the frame that moves with the particle): not written.
  A frame of reference has no object in the document's mathematics (section 0 names the two meanings of "frame", and
  neither is written as an object that a step could be measured in), so a predicate would invent structure. The
  brief does not list S10.
* (second part) N11a: a definition by reference, N1e with premise 2's Levels; premise 2's objects are imported, and
  the Level 3 set Ω is a finite set of points of `TheGeometry` in `Statement_N11b_wave`.
* (second part) N17b (MODEL PREMISE: the collapse acts on every internal space and on M3,1): not written. On any set
  of blocks the type of the event (N3a) already gives a map component_i for every block, so the premise adds nothing
  that the type does not hold; its reading on E × G/H needs the blocks on the 16, which are NOT STATED ON FILE (the
  document's section 9, item 1). A predicate would invent structure.
-/

namespace Premise.Collapse

noncomputable section

universe u v

/-! ## Section 0: the options, and the items N1a to N1c, N2a, N2b -/

section Options

variable {O : Type*} {ι : Type*} [Fintype O] [Fintype ι]

/-- Section 0. The norm of the space of the vectors b_o: ‖x‖² = Σ_i |x_i|², where ‖x_i‖ is the modulus of the
complex number x_i. -/
theorem normSq_eq (x : EuclideanSpace ℂ ι) : ‖x‖ ^ 2 = ∑ i, ‖x i‖ ^ 2 :=
  EuclideanSpace.norm_sq_eq x

variable (passes : O → Bool) (b : O → EuclideanSpace ℂ ι)

/-- Section 0. B_o = b_o if passes(o), and B_o = 0 otherwise. -/
def B (o : O) : EuclideanSpace ℂ ι := if passes o = true then b o else 0

/-- Section 0. Q_pass = Σ_{o ∈ O} ‖B_o‖². -/
def Qpass : ℝ := ∑ o, ‖B passes b o‖ ^ 2

/-- Section 0. Choice = {o ∈ O : passes(o) and b_o ≠ 0}. -/
def Choice : Set O := {o | passes o = true ∧ b o ≠ 0}

/-- N1a (DEFINITION, the odds of the first form). When Q_pass > 0, odds(o) = ‖B_o‖²/Q_pass for o ∈ O. The odds
take a proof that Q_pass > 0 as an argument: they are defined exactly when Q_pass > 0. -/
def odds (_hQ : 0 < Qpass passes b) (o : O) : ℝ := ‖B passes b o‖ ^ 2 / Qpass passes b

/-- N1b (MODEL PREMISE, occurrence). At a collapse the set Choice is not empty, and the drawn label lies in
Choice. The drawn label is the argument `drawn`, given as data: one argument, so exactly one label. Which label it
is lies out of scope by the author's word (N4a); nothing in this file selects it. That the same drawn label serves
every block and every frame is N3b (`OneTimeOneLabel`) with o = drawn. -/
structure Occurrence (drawn : O) : Prop where
  /-- Choice is not empty. -/
  nonempty : (Choice passes b).Nonempty
  /-- The drawn label lies in Choice. -/
  drawn_mem : drawn ∈ Choice passes b

omit [Fintype O] [Fintype ι] in
/-- Section 0: B_o = b_o for a passing label. -/
theorem B_of_pass {o : O} (h : passes o = true) : B passes b o = b o := ite_eq_left h

omit [Fintype O] [Fintype ι] in
/-- Section 0: B_o = 0 for a label that does not pass. -/
theorem B_of_not_pass {o : O} (h : ¬ passes o = true) : B passes b o = 0 := ite_eq_right h

omit [Fintype O] in
/-- Section 0, the step of N1c's proof: ‖B_o‖² > 0 exactly when passes(o) and b_o ≠ 0, that is, when o ∈ Choice. -/
theorem normSq_B_pos_iff (o : O) : 0 < ‖B passes b o‖ ^ 2 ↔ o ∈ Choice passes b := by
  show 0 < ‖B passes b o‖ ^ 2 ↔ (passes o = true ∧ b o ≠ 0)
  by_cases hp : passes o = true
  · rw [B_of_pass passes b hp]
    constructor
    · intro h
      refine ⟨hp, fun hb => ?_⟩
      rw [hb, norm_zero] at h
      simp at h
    · rintro ⟨_, hb⟩
      exact pow_pos (norm_pos_iff.2 hb) 2
  · rw [B_of_not_pass passes b hp, norm_zero]
    constructor
    · intro h
      simp at h
    · rintro ⟨h, _⟩
      exact absurd h hp

/-- N1c (i) (MATHEMATICS). Let O be finite. Q_pass > 0 exactly when Choice is not empty. -/
theorem N1c_i : 0 < Qpass passes b ↔ (Choice passes b).Nonempty := by
  have hnn : ∀ o ∈ (Finset.univ : Finset O), 0 ≤ ‖B passes b o‖ ^ 2 := fun o _ => sq_nonneg _
  unfold Qpass
  rw [Finset.sum_pos_iff_of_nonneg hnn]
  constructor
  · rintro ⟨o, _, ho⟩
    exact ⟨o, (normSq_B_pos_iff passes b o).1 ho⟩
  · rintro ⟨o, ho⟩
    exact ⟨o, Finset.mem_univ o, (normSq_B_pos_iff passes b o).2 ho⟩

/-- N1c (ii) (MATHEMATICS). Let O be finite. If Q_pass > 0, then 0 ≤ odds(o) ≤ 1 for every o,
Σ_{o ∈ O} odds(o) = 1, and odds(o) > 0 exactly when o ∈ Choice. -/
theorem N1c_ii (hQ : 0 < Qpass passes b) :
    (∀ o, 0 ≤ odds passes b hQ o ∧ odds passes b hQ o ≤ 1) ∧
      ∑ o, odds passes b hQ o = 1 ∧
      ∀ o, (0 < odds passes b hQ o ↔ o ∈ Choice passes b) := by
  refine ⟨fun o => ⟨?_, ?_⟩, ?_, fun o => ?_⟩
  · show 0 ≤ ‖B passes b o‖ ^ 2 / Qpass passes b
    exact div_nonneg (by positivity) hQ.le
  · show ‖B passes b o‖ ^ 2 / Qpass passes b ≤ 1
    rw [div_le_one₀ hQ]
    exact Finset.single_le_sum (f := fun o => ‖B passes b o‖ ^ 2) (fun o _ => sq_nonneg _)
      (Finset.mem_univ o)
  · show ∑ o, ‖B passes b o‖ ^ 2 / Qpass passes b = 1
    rw [← Finset.sum_div]
    exact div_self hQ.ne'
  · show 0 < ‖B passes b o‖ ^ 2 / Qpass passes b ↔ o ∈ Choice passes b
    rw [div_pos_iff_of_pos_right hQ]
    exact normSq_B_pos_iff passes b o

/-- N1c (iii) (MATHEMATICS). Let O be finite. If O is empty, or no label passes, or b_o = 0 at every passing
label, then Q_pass = 0 and no odds are defined: `odds` asks for a proof of 0 < Q_pass, and there is none. -/
theorem N1c_iii (h : IsEmpty O ∨ (∀ o, passes o = false) ∨ (∀ o, passes o = true → b o = 0)) :
    Qpass passes b = 0 ∧ ¬ (0 < Qpass passes b) := by
  have hB : ∀ o, B passes b o = 0 := by
    intro o
    rcases h with hO | hO | hO
    · exact (hO.false o).elim
    · exact B_of_not_pass passes b (by simp [hO o])
    · by_cases hp : passes o = true
      · rw [B_of_pass passes b hp]
        exact hO o hp
      · exact B_of_not_pass passes b hp
  have hQ : Qpass passes b = 0 := by
    unfold Qpass
    simp [hB]
  exact ⟨hQ, by rw [hQ]; exact lt_irrefl 0⟩

omit [Fintype O] [Fintype ι] in
/-- N2a (MATHEMATICS), its remark (v0.2): B_o = 0 for every label that does not pass; this needs no Q_pass > 0. -/
theorem N2a_B (o : O) (ho : passes o = false) : B passes b o = 0 :=
  B_of_not_pass passes b (by simp [ho])

/-- N2a (MATHEMATICS, labels that do not pass have odds 0). Let Q_pass > 0. If passes(o) is false,
odds(o) = 0. -/
theorem N2a (hQ : 0 < Qpass passes b) (o : O) (ho : passes o = false) : odds passes b hQ o = 0 := by
  show ‖B passes b o‖ ^ 2 / Qpass passes b = 0
  rw [N2a_B passes b o ho, norm_zero]
  simp

/-- N2b. A probability on O: P_o ≥ 0 for every o, and Σ_o P_o = 1. -/
def IsProb (P : O → ℝ) : Prop := (∀ o, 0 ≤ P o) ∧ ∑ o, P o = 1

/-- N2b. Q_o = P_o/s for o ∈ K and Q_o = 0 otherwise, with s = Σ_{o ∈ K} P_o. -/
def renorm [DecidableEq O] (P : O → ℝ) (K : Finset O) (o : O) : ℝ :=
  if o ∈ K then P o / ∑ j ∈ K, P j else 0

/-- N2b (iii). P_o = ‖b_o‖²/Σ_{o'} ‖b_{o'}‖². -/
def share (o : O) : ℝ := ‖b o‖ ^ 2 / ∑ o', ‖b o'‖ ^ 2

/-- N2b (iii). K, the passing labels. -/
def passing : Finset O := Finset.univ.filter (fun o => passes o = true)

/-- N2b (i) (MATHEMATICS). Let P be a probability on a finite set O, K ⊆ O with s = Σ_{o ∈ K} P_o > 0. Then Q is
a probability on O and is 0 outside K. -/
theorem N2b_i [DecidableEq O] (P : O → ℝ) (hP : IsProb P) (K : Finset O) (hs : 0 < ∑ j ∈ K, P j) :
    IsProb (renorm P K) ∧ ∀ o, o ∉ K → renorm P K o = 0 := by
  refine ⟨⟨fun o => ?_, ?_⟩, fun o ho => by rw [renorm, ite_eq_right ho]⟩
  · unfold renorm
    split_ifs
    · exact div_nonneg (hP.1 o) hs.le
    · exact le_rfl
  · unfold renorm
    rw [Fintype.sum_ite_mem, ← Finset.sum_div, div_self hs.ne']

/-- N2b (ii) (MATHEMATICS). In the setting of (i), a probability Q′ on O that is 0 outside K equals Q exactly when
Q′_i·P_j = Q′_j·P_i for all i, j ∈ K. (The hypothesis that P is a probability is the document's; the proof does
not use it.) -/
theorem N2b_ii [DecidableEq O] (P : O → ℝ) (_hP : IsProb P) (K : Finset O) (hs : 0 < ∑ j ∈ K, P j)
    (Q' : O → ℝ) (hQ' : IsProb Q') (hQ'K : ∀ o, o ∉ K → Q' o = 0) :
    Q' = renorm P K ↔ ∀ i ∈ K, ∀ j ∈ K, Q' i * P j = Q' j * P i := by
  constructor
  · rintro rfl i hi j hj
    rw [renorm, renorm, ite_eq_left hi, ite_eq_left hj]
    ring
  · intro h
    have hsumK : ∑ j ∈ K, Q' j = 1 := by
      rw [← hQ'.2]
      exact Finset.sum_subset (Finset.subset_univ K) (fun x _ hx => hQ'K x hx)
    funext i
    by_cases hi : i ∈ K
    · rw [renorm, ite_eq_left hi, eq_div_iff hs.ne']
      have e : ∑ j ∈ K, Q' i * P j = ∑ j ∈ K, Q' j * P i :=
        Finset.sum_congr rfl (fun j hj => h i hi j hj)
      rw [← Finset.mul_sum, ← Finset.sum_mul, hsumK, one_mul] at e
      exact e
    · rw [renorm, ite_eq_right hi]
      exact hQ'K i hi

/-- N2b (iii) (MATHEMATICS). The odds of N1a are of the kind of (i): when Σ_{o ∈ O} ‖b_o‖² > 0 and Q_pass > 0, take
P_o = ‖b_o‖²/Σ_{o'} ‖b_{o'}‖² and K the passing labels; then P is a probability, s > 0, and odds = Q. -/
theorem N2b_iii [DecidableEq O] (hb : 0 < ∑ o, ‖b o‖ ^ 2) (hQ : 0 < Qpass passes b) :
    IsProb (share b) ∧ 0 < ∑ j ∈ passing passes, share b j ∧
      ∀ o, odds passes b hQ o = renorm (share b) (passing passes) o := by
  have hQK : Qpass passes b = ∑ o ∈ passing passes, ‖b o‖ ^ 2 := by
    unfold Qpass passing
    rw [Finset.sum_filter]
    refine Finset.sum_congr rfl (fun o _ => ?_)
    by_cases hp : passes o = true
    · rw [ite_eq_left hp, B_of_pass passes b hp]
    · rw [ite_eq_right hp, B_of_not_pass passes b hp]
      simp
  have hS : ∑ j ∈ passing passes, share b j = Qpass passes b / ∑ o, ‖b o‖ ^ 2 := by
    unfold share
    rw [← Finset.sum_div, hQK]
  refine ⟨⟨fun o => ?_, ?_⟩, ?_, fun o => ?_⟩
  · show 0 ≤ ‖b o‖ ^ 2 / ∑ o', ‖b o'‖ ^ 2
    exact div_nonneg (by positivity) hb.le
  · show ∑ o, ‖b o‖ ^ 2 / ∑ o', ‖b o'‖ ^ 2 = 1
    rw [← Finset.sum_div]
    exact div_self hb.ne'
  · rw [hS]
    exact div_pos hQ hb
  · by_cases hp : passes o = true
    · have hoK : o ∈ passing passes := Finset.mem_filter.2 ⟨Finset.mem_univ o, hp⟩
      show ‖B passes b o‖ ^ 2 / Qpass passes b = renorm (share b) (passing passes) o
      rw [renorm, ite_eq_left hoK, hS, B_of_pass passes b hp]
      unfold share
      rw [div_div_div_cancel_right₀ hb.ne']
    · have hoK : o ∉ passing passes := fun h => hp (Finset.mem_filter.1 h).2
      rw [renorm, ite_eq_right hoK]
      exact N2a passes b hQ o (by simpa using hp)

end Options

/-! ## N1d: the chance function is the share -/

/-- N1d (MATHEMATICS, the chance function is the share). Let h on [0, 1] satisfy (1) h(p + q) = h(p) + h(q)
whenever p, q ≥ 0 and p + q ≤ 1; (2) h(p) ≥ 0; (3) h(1) = 1. Then h(p) = p for every p ∈ [0, 1]. Here h is a map
ℝ → ℝ; the hypotheses and the conclusion speak only of points of [0, 1], so its values elsewhere are not used.
It holds for every such h, with no set of options. -/
theorem N1d (h : ℝ → ℝ)
    (hAdd : ∀ p q : ℝ, 0 ≤ p → 0 ≤ q → p + q ≤ 1 → h (p + q) = h p + h q)
    (hNonneg : ∀ p : ℝ, 0 ≤ p → p ≤ 1 → 0 ≤ h p)
    (hOne : h 1 = 1) :
    ∀ p : ℝ, 0 ≤ p → p ≤ 1 → h p = p := by
  have h0 : h 0 = 0 := by
    have e := hAdd 0 0 le_rfl le_rfl (by norm_num)
    rw [add_zero] at e
    linarith
  have hmono : ∀ p q : ℝ, 0 ≤ p → p ≤ q → q ≤ 1 → h p ≤ h q := by
    intro p q hp hpq hq
    have e := hAdd p (q - p) hp (by linarith) (by linarith)
    have e' : p + (q - p) = q := by ring
    rw [e'] at e
    have hn := hNonneg (q - p) (by linarith) (by linarith)
    linarith
  have hmul : ∀ (m : ℕ) (u : ℝ), 0 ≤ u → (m : ℝ) * u ≤ 1 → h ((m : ℝ) * u) = (m : ℝ) * h u := by
    intro m
    induction m with
    | zero =>
      intro u _ _
      simp [h0]
    | succ n ih =>
      intro u hu hle
      have e : ((n + 1 : ℕ) : ℝ) * u = (n : ℝ) * u + u := by push_cast; ring
      have hn0 : 0 ≤ (n : ℝ) * u := mul_nonneg (Nat.cast_nonneg n) hu
      rw [e] at hle ⊢
      have hnu : (n : ℝ) * u ≤ 1 := by linarith
      rw [hAdd _ _ hn0 hu hle, ih u hu hnu]
      push_cast
      ring
  have hfrac : ∀ n : ℕ, 0 < n → ∀ m : ℕ, m ≤ n → h ((m : ℝ) / n) = (m : ℝ) / n := by
    intro n hn m hm
    have hnR : (0 : ℝ) < n := by exact_mod_cast hn
    have hu : (0 : ℝ) ≤ 1 / n := by positivity
    have hn1 : (n : ℝ) * (1 / n) = 1 := by
      rw [mul_one_div]
      exact div_self hnR.ne'
    have h1n : h (1 / n) = 1 / n := by
      have e := hmul n (1 / n) hu (le_of_eq hn1)
      rw [hn1, hOne] at e
      rw [eq_div_iff hnR.ne']
      linear_combination (-1 : ℝ) * e
    have hle : (m : ℝ) * (1 / n) ≤ 1 := by
      rw [mul_one_div, div_le_one₀ hnR]
      exact_mod_cast hm
    have e2 : (m : ℝ) / n = (m : ℝ) * (1 / n) := (mul_one_div _ _).symm
    rw [e2, hmul m (1 / n) hu hle, h1n]
  have hlow : ∀ p : ℝ, 0 ≤ p → p ≤ 1 → ∀ n : ℕ, 0 < n → p - 1 / n < h p := by
    intro p hp0 hp1 n hn
    have hnR : (0 : ℝ) < n := by exact_mod_cast hn
    have hpn : 0 ≤ p * n := mul_nonneg hp0 hnR.le
    have hm1 : ((⌊p * n⌋₊ : ℕ) : ℝ) ≤ p * n := Nat.floor_le hpn
    have hm2 : p * n < (⌊p * n⌋₊ : ℝ) + 1 := Nat.lt_floor_add_one (p * n)
    have hmn : ⌊p * n⌋₊ ≤ n := by
      have hpn1 : p * (n : ℝ) ≤ 1 * n := mul_le_mul_of_nonneg_right hp1 hnR.le
      have h' : ((⌊p * n⌋₊ : ℕ) : ℝ) ≤ n := by linarith
      exact_mod_cast h'
    have hq : ((⌊p * n⌋₊ : ℕ) : ℝ) / n ≤ p := by
      rw [div_le_iff₀ hnR]
      linarith
    have hq0 : 0 ≤ ((⌊p * n⌋₊ : ℕ) : ℝ) / n := by positivity
    have hmono' := hmono _ _ hq0 hq hp1
    rw [hfrac n hn _ hmn] at hmono'
    have hlt : p - 1 / n < ((⌊p * n⌋₊ : ℕ) : ℝ) / n := by
      rw [lt_div_iff₀ hnR, sub_mul, div_mul_cancel₀ (1 : ℝ) hnR.ne']
      linarith
    linarith
  intro p hp0 hp1
  have hup : ∀ n : ℕ, 0 < n → h p < p + 1 / n := by
    intro n hn
    have e := hAdd p (1 - p) hp0 (by linarith) (by linarith)
    have e' : p + (1 - p) = 1 := by ring
    rw [e', hOne] at e
    have hl := hlow (1 - p) (by linarith) (by linarith) n hn
    linarith
  apply le_antisymm
  · by_contra hcon
    have hlt : p < h p := not_le.1 hcon
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 hlt)
    have hu := hup (n + 1) (by omega)
    push_cast at hu
    linarith
  · by_contra hcon
    have hlt : h p < p := not_le.1 hcon
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 hlt)
    have hl := hlow p hp0 hp1 (n + 1) (by omega)
    push_cast at hl
    linarith

/-! ## Section 0: the frames, the blocks and the event; the items N3a to N3c -/

/-- Section 0. A configuration on all frames: for each block i a map z_i : F → W_i. -/
abbrev Config (F I : Type*) (W : I → Type*) : Type _ := ∀ i, F → W i

/-- Section 0 and N3a. The maps of an event, one for each block: component_i takes T, a label o and a whole map
z_i : F → W_i, and returns a whole map F → W_i. -/
abbrev Components (O F I : Type*) (W : I → Type*) : Type _ := ∀ i, ℝ → O → (F → W i) → (F → W i)

/-- Section 0 (the event). A real number T, a label o ∈ O, and for each block a map component_i. Which label it
is, and the values of the maps, are out of scope by the author's word (N4a, N4b): they are given, never computed. -/
structure CollapseEvent (O F I : Type*) (W : I → Type*) where
  /-- T, the event time: one real number. -/
  T : ℝ
  /-- The label o of the event. -/
  label : O
  /-- N3a (DEFINITION, an event acts on every frame). For each block i the map component_i, which takes the whole
  map z_i : F → W_i and returns a whole map F → W_i. -/
  component : Components O F I W

section Event

variable {O F I : Type*} {W : I → Type*}

/-- Section 0. The configuration after the event: after_{T,o}(z)_i = component_i(T, o, z_i). -/
def CollapseEvent.after (e : CollapseEvent O F I W) (z : Config F I W) : Config F I W :=
  fun i => e.component i e.T e.label (z i)

/-- N3c. z^o = after_{T,o}(z): the configuration after the event with the time T, the maps comp and the label o. -/
def afterLabel (comp : Components O F I W) (T : ℝ) (z : Config F I W) (o : O) : Config F I W :=
  (⟨T, o, comp⟩ : CollapseEvent O F I W).after z

/-- N3b and N3c. The configuration in which the block i at the frame f takes the value that its map gives with the
time θ i f and the label lab i f. -/
def assembled (comp : Components O F I W) (θ : I → F → ℝ) (lab : I → F → O) (z : Config F I W) :
    Config F I W :=
  fun i f => comp i (θ i f) (lab i f) (z i) f

/-- N3b (MODEL PREMISE). One T and one label o serve every block and every frame of F: the time θ i f and the
label lab i f used at the block i and the frame f are T and o, for every i and every f. -/
def OneTimeOneLabel (T : ℝ) (o : O) (θ : I → F → ℝ) (lab : I → F → O) : Prop :=
  ∀ i f, θ i f = T ∧ lab i f = o

/-- N3b, read on the event of N3a: when one T and one label serve every block and every frame, the configuration
got is the configuration after the event, after_{T,o}(z). -/
theorem N3b_after (e : CollapseEvent O F I W) (θ : I → F → ℝ) (lab : I → F → O) (z : Config F I W)
    (h : OneTimeOneLabel e.T e.label θ lab) : assembled e.component θ lab z = e.after z := by
  funext i f
  obtain ⟨h1, h2⟩ := h i f
  simp only [assembled, CollapseEvent.after, h1, h2]

/-- N3c (ii). One label o_f drawn for each frame f separately, with one T: the configuration
f ↦ (z^{o_f}_i(f))_{i ∈ I}. -/
def perFrame (comp : Components O F I W) (T : ℝ) (z : Config F I W) (lab : F → O) : Config F I W :=
  assembled comp (fun _ _ => T) (fun _ f => lab f) z

end Event

section N3c

variable {O ι F I : Type*} {W : I → Type*}

/-- N3c (i) (MATHEMATICS, one label for all frames is not a draw at each frame). Let F and Choice be finite and z
fixed. The set {z^o : o ∈ Choice} has at most |Choice| members. Choice is finite because O is (`[Fintype O]`).
(The hypothesis that F is finite is the document's; the proof does not use it.) -/
theorem N3c_i [Fintype O] [Finite F] (passes : O → Bool) (b : O → EuclideanSpace ℂ ι) (comp : Components O F I W) (T : ℝ)
    (z : Config F I W) :
    (afterLabel comp T z '' Choice passes b).ncard ≤ (Choice passes b).ncard :=
  Set.ncard_image_le

/-- N3c (ii) (MATHEMATICS). Let F and Choice be finite and z fixed. Suppose one label o_f ∈ Choice were drawn for
each frame f separately, giving the configuration f ↦ (z^{o_f}_i(f))_{i ∈ I}. If, at each frame f, the values
(z^o_i(f))_{i ∈ I} differ for different o, this gives exactly |Choice|^{|F|} configurations, which is more than
|Choice| when |Choice| ≥ 2 and |F| ≥ 2. Choice is finite because O is (`[Fintype O]`; the hypothesis is the
document's, and the proof does not use it). -/
theorem N3c_ii [Fintype O] [Finite F] (passes : O → Bool) (b : O → EuclideanSpace ℂ ι) (comp : Components O F I W) (T : ℝ)
    (z : Config F I W)
    (hdiff : ∀ f, ∀ o ∈ Choice passes b, ∀ o' ∈ Choice passes b, o ≠ o' →
      (fun i => afterLabel comp T z o i f) ≠ (fun i => afterLabel comp T z o' i f)) :
    (Set.range fun lab : F → Choice passes b => perFrame comp T z (fun f => (lab f : O))).ncard =
        (Choice passes b).ncard ^ Nat.card F ∧
      (2 ≤ (Choice passes b).ncard → 2 ≤ Nat.card F →
        (Choice passes b).ncard < (Choice passes b).ncard ^ Nat.card F) := by
  have hinj : Function.Injective
      fun lab : F → Choice passes b => perFrame comp T z (fun f => (lab f : O)) := by
    intro lab lab' heq
    funext f
    by_contra hne
    apply hdiff f (lab f) (lab f).2 (lab' f) (lab' f).2 (fun h => hne (Subtype.ext h))
    funext i
    exact congrFun (congrFun heq i) f
  refine ⟨?_, fun hC hF => ?_⟩
  · rw [Set.ncard_range_of_injective hinj, Nat.card_fun, Nat.card_coe_set_eq]
  · calc (Choice passes b).ncard < (Choice passes b).ncard ^ 2 := by nlinarith [hC]
      _ ≤ (Choice passes b).ncard ^ Nat.card F := Nat.pow_le_pow_right (by omega) hF

end N3c

/-! ## Section 0: the step, and the items N2c to N2g -/

/-- Section 0. A pairing: a map A : V × ℝ → ℂ, V in the place of ℝ³. -/
abbrev Pairing (V : Type*) : Type _ := V × ℝ → ℂ

/-- Section 0. A packet with the finite set J of modes: action shares r_j ≥ 0 with Σ_j r_j = 1, wave vectors k_j,
written as the maps x ↦ k_j·x (continuous linear maps V → ℝ; see `wave_map_dot`), and frequencies ω_j. -/
structure Packet (V : Type*) [NormedAddCommGroup V] [NormedSpace ℝ V] (J : Type*) [Fintype J] where
  /-- the action shares r_j -/
  r : J → ℝ
  /-- r_j ≥ 0 -/
  r_nonneg : ∀ j, 0 ≤ r j
  /-- Σ_j r_j = 1 -/
  r_sum : ∑ j, r j = 1
  /-- the wave vectors, as the maps x ↦ k_j·x -/
  k : J → V →L[ℝ] ℝ
  /-- the frequencies ω_j -/
  ω : J → ℝ

/-- Section 0, the wave vectors. On every finite-dimensional real inner product space E (ℝ³ with the dot product is
one), each continuous linear map φ : E → ℝ is x ↦ ⟪k, x⟫ for exactly one vector k. So writing the wave vector k_j as
the map x ↦ k_j·x writes the same object. -/
theorem wave_map_dot {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    (φ : E →L[ℝ] ℝ) : ∃! k : E, ∀ x : E, φ x = inner ℝ k x := by
  refine ⟨(InnerProductSpace.toDual ℝ E).symm φ, fun x => ?_, fun k hk => ?_⟩
  · exact InnerProductSpace.toDual_symm_apply.symm
  · apply (InnerProductSpace.toDual ℝ E).injective
    rw [LinearIsometryEquiv.apply_symm_apply]
    ext x
    rw [InnerProductSpace.toDual_apply_apply]
    exact (hk x).symm

section Step

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]

/-- Section 0. d_c(x, t) = ‖x‖ + c|t|. -/
def dc (c : ℝ) (s : V × ℝ) : ℝ := ‖s.1‖ + c * |s.2|

/-- Section 0. Pass(A, η) = {s : |A(s)| ≤ η}; the document takes 0 ≤ η < 1. -/
def Pass (A : Pairing V) (η : ℝ) : Set (V × ℝ) := {s | ‖A s‖ ≤ η}

/-- N2c (DEFINITION, NEAREST's objects). For a sequence of configurations cfg_0, cfg_1, … in V × ℝ, one for each of
successive collapses k = 0, 1, 2, …, the k-th step s_k = cfg_{k+1} − cfg_k. With a pairing A_k for each k (an
argument `A : ℕ → Pairing V`), Pass_k = Pass(A_k, η) is `Pass (A k) η`. -/
def step (cfg : ℕ → V × ℝ) (k : ℕ) : V × ℝ := cfg (k + 1) - cfg k

/-- N2d (MODEL PREMISE), SUCC-OPT: s_k ∈ Pass_k for every k. -/
def SuccOpt (A : ℕ → Pairing V) (η : ℝ) (cfg : ℕ → V × ℝ) : Prop :=
  ∀ k, step cfg k ∈ Pass (A k) η

/-- N2d (MODEL PREMISE), NEAREST: d_c(s_k) ≤ d_c(s) for every s ∈ Pass_k, for every k. -/
def Nearest (c : ℝ) (A : ℕ → Pairing V) (η : ℝ) (cfg : ℕ → V × ℝ) : Prop :=
  ∀ k, ∀ s ∈ Pass (A k) η, dc c (step cfg k) ≤ dc c s

omit [NormedSpace ℝ V] [FiniteDimensional ℝ V] in
/-- N2e (MATHEMATICS; `least_step`). Under N2d, d_c(s_k) = inf{d_c(s) : s ∈ Pass_k} for every k, and the infimum is
attained, at s_k. Stated for every real c and η and every normed group V: the proof uses neither c > 0, nor
0 ≤ η < 1, nor that V is a real space of finite dimension. -/
theorem N2e (c η : ℝ) (A : ℕ → Pairing V) (cfg : ℕ → V × ℝ) (hS : SuccOpt A η cfg)
    (hN : Nearest c A η cfg) :
    ∀ k, step cfg k ∈ Pass (A k) η ∧ dc c (step cfg k) = sInf (dc c '' Pass (A k) η) := by
  intro k
  have hL : IsLeast (dc c '' Pass (A k) η) (dc c (step cfg k)) := by
    refine ⟨⟨step cfg k, hS k, rfl⟩, ?_⟩
    rintro _ ⟨s, hs, rfl⟩
    exact hN k s hs
  exact ⟨hS k, hL.csInf_eq.symm⟩

/-- N2f (MATHEMATICS, a least passing step exists). Let A : V × ℝ → ℂ be continuous with |A(0, 0)| = 1, let
0 ≤ η < 1, c > 0, and let V carry any norm. If Pass(A, η) is not empty, there is s* ∈ Pass(A, η) with
d_c(s*) ≤ d_c(s) for every s ∈ Pass(A, η), and d_c(s*) > 0. (The hypothesis 0 ≤ η is the document's; the proof does
not use it.) -/
theorem N2f (c η : ℝ) (hc : 0 < c) (_hη0 : 0 ≤ η) (hη1 : η < 1) (A : Pairing V) (hA : Continuous A)
    (hA0 : ‖A (0, 0)‖ = 1) (hne : (Pass A η).Nonempty) :
    ∃ s₀ ∈ Pass A η, (∀ s ∈ Pass A η, dc c s₀ ≤ dc c s) ∧ 0 < dc c s₀ := by
  obtain ⟨s₁, hs₁⟩ := hne
  have hdc : Continuous fun s : V × ℝ => dc c s := by
    show Continuous fun s : V × ℝ => ‖s.1‖ + c * |s.2|
    exact continuous_fst.norm.add (continuous_const.mul continuous_snd.abs)
  have hclosed : IsClosed (Pass A η) := isClosed_le (continuous_norm.comp hA) continuous_const
  have hKclosed : IsClosed (Pass A η ∩ {s | dc c s ≤ dc c s₁}) :=
    hclosed.inter (isClosed_le hdc continuous_const)
  have hKbdd : Bornology.IsBounded (Pass A η ∩ {s | dc c s ≤ dc c s₁}) := by
    refine isBounded_iff_forall_norm_le.2 ⟨max (dc c s₁) (dc c s₁ / c), fun s hs => ?_⟩
    have h1 : ‖s.1‖ + c * |s.2| ≤ dc c s₁ := hs.2
    have hx : 0 ≤ ‖s.1‖ := norm_nonneg _
    have ht : 0 ≤ c * |s.2| := mul_nonneg hc.le (abs_nonneg _)
    rw [Prod.norm_def]
    refine max_le (le_max_of_le_left (by linarith)) (le_max_of_le_right ?_)
    rw [Real.norm_eq_abs, le_div_iff₀ hc]
    linarith [mul_comm c |s.2|]
  have hKc : IsCompact (Pass A η ∩ {s | dc c s ≤ dc c s₁}) :=
    Metric.isCompact_of_isClosed_isBounded hKclosed hKbdd
  have hs₁K : s₁ ∈ Pass A η ∩ {s | dc c s ≤ dc c s₁} := by
    refine ⟨hs₁, ?_⟩
    show dc c s₁ ≤ dc c s₁
    exact le_rfl
  obtain ⟨s₀, hs₀, hmin⟩ := hKc.exists_isMinOn ⟨s₁, hs₁K⟩ hdc.continuousOn
  refine ⟨s₀, hs₀.1, fun s hs => ?_, ?_⟩
  · rcases le_or_gt (dc c s) (dc c s₁) with hle | hgt
    · exact isMinOn_iff.1 hmin s ⟨hs, hle⟩
    · have h2 : dc c s₀ ≤ dc c s₁ := isMinOn_iff.1 hmin s₁ hs₁K
      linarith
  · refine not_le.1 fun hpos => ?_
    have h0 : dc c s₀ = ‖s₀.1‖ + c * |s₀.2| := rfl
    have hx : 0 ≤ ‖s₀.1‖ := norm_nonneg _
    have ht : 0 ≤ c * |s₀.2| := mul_nonneg hc.le (abs_nonneg _)
    have hx0 : ‖s₀.1‖ = 0 := by linarith
    have ht0 : c * |s₀.2| = 0 := by linarith
    have hs0 : s₀ = (0, 0) := by
      refine Prod.ext (norm_eq_zero.1 hx0) ?_
      rcases mul_eq_zero.1 ht0 with h | h
      · exact absurd h hc.ne'
      · exact abs_eq_zero.1 h
    have hp : ‖A s₀‖ ≤ η := hs₀.1
    rw [hs0, hA0] at hp
    linarith

variable {J : Type*} [Fintype J]

/-- Section 0. The pairing of a finite packet: A(x, t) = Σ_j r_j e^{i(k_j·x − ω_j t)}. -/
def Packet.pairing (P : Packet V J) : Pairing V :=
  fun s => ∑ j, (P.r j : ℂ) * Complex.exp (Complex.I * ((P.k j s.1 - P.ω j * s.2 : ℝ) : ℂ))

omit [FiniteDimensional ℝ V] in
/-- N2f, its remark (MATHEMATICS). For a finite packet, A(x, t) = Σ_j r_j e^{i(k_j·x − ω_j t)} is continuous and
A(0, 0) = Σ_j r_j = 1; so |A(0, 0)| = 1 and N2f applies to it, for every norm on V. (The proof does not use that V
has finite dimension.) -/
theorem N2f_packet (P : Packet V J) : Continuous P.pairing ∧ P.pairing (0, 0) = 1 := by
  constructor
  · have hj : ∀ j, Continuous fun s : V × ℝ =>
        (P.r j : ℂ) * Complex.exp (Complex.I * ((P.k j s.1 - P.ω j * s.2 : ℝ) : ℂ)) := by
      intro j
      have h1 : Continuous fun s : V × ℝ => P.k j s.1 - P.ω j * s.2 :=
        ((P.k j).continuous.comp continuous_fst).sub (continuous_const.mul continuous_snd)
      have h2 : Continuous fun s : V × ℝ => ((P.k j s.1 - P.ω j * s.2 : ℝ) : ℂ) :=
        Complex.continuous_ofReal.comp h1
      exact continuous_const.mul (continuous_const.mul h2).cexp
    show Continuous fun s : V × ℝ =>
      ∑ j, (P.r j : ℂ) * Complex.exp (Complex.I * ((P.k j s.1 - P.ω j * s.2 : ℝ) : ℂ))
    exact continuous_finsetSum _ fun j _ => hj j
  · show ∑ j, (P.r j : ℂ) * Complex.exp (Complex.I * ((P.k j (0 : V) - P.ω j * 0 : ℝ) : ℂ)) = 1
    simp only [map_zero, mul_zero, sub_zero, Complex.ofReal_zero, Complex.exp_zero, mul_one]
    exact_mod_cast P.r_sum

omit [NormedSpace ℝ V] [FiniteDimensional ℝ V] in
/-- N2g (MATHEMATICS, every step passing does not make every step least). Let a pairing A_k be given for each k
(N2c), with Pass_k not empty for every k. A sequence of configurations whose steps meet SUCC-OPT and fail NEAREST
exists exactly when, for some k, d_c takes two different values on Pass_k. Stated for every real c and η and every
normed group V: the proof uses neither c > 0, nor 0 ≤ η < 1, nor that V is a real space of finite dimension. In the
proof the steps at the other k are chosen with `choose`, as said in the head of this file. -/
theorem N2g (c η : ℝ) (A : ℕ → Pairing V) (hne : ∀ k, (Pass (A k) η).Nonempty) :
    (∃ cfg : ℕ → V × ℝ, SuccOpt A η cfg ∧ ¬ Nearest c A η cfg) ↔
      ∃ k, ∃ s ∈ Pass (A k) η, ∃ s' ∈ Pass (A k) η, dc c s ≠ dc c s' := by
  constructor
  · rintro ⟨cfg, hS, hN⟩
    have hex : ∃ k, ∃ s ∈ Pass (A k) η, dc c s < dc c (step cfg k) := by
      by_contra hno
      apply hN
      intro k s hs
      by_contra hgt
      exact hno ⟨k, s, hs, not_le.1 hgt⟩
    obtain ⟨k, s, hs, hlt⟩ := hex
    exact ⟨k, s, hs, step cfg k, hS k, ne_of_lt hlt⟩
  · rintro ⟨k₀, s, hs, s', hs', hss'⟩
    obtain ⟨u, hu, u', hu', hlt⟩ :
        ∃ u ∈ Pass (A k₀) η, ∃ u' ∈ Pass (A k₀) η, dc c u < dc c u' := by
      rcases lt_or_gt_of_ne hss' with h | h
      · exact ⟨s, hs, s', hs', h⟩
      · exact ⟨s', hs', s, hs, h⟩
    have hex : ∀ k, ∃ x ∈ Pass (A k) η, (k = k₀ → x = u') := by
      intro k
      by_cases hk : k = k₀
      · subst hk
        exact ⟨u', hu', fun _ => rfl⟩
      · obtain ⟨x, hx⟩ := hne k
        exact ⟨x, hx, fun h => absurd h hk⟩
    choose st hst hst₀ using hex
    have hstep : ∀ k, step (fun n => ∑ j ∈ Finset.range n, st j) k = st k := by
      intro k
      simp only [step, Finset.sum_range_succ, add_sub_cancel_left]
    refine ⟨fun n => ∑ j ∈ Finset.range n, st j, fun k => ?_, fun hN => ?_⟩
    · rw [hstep k]
      exact hst k
    · have h1 := hN k₀ u hu
      rw [hstep k₀, hst₀ k₀ rfl] at h1
      linarith

end Step

/-! ## N1e and N1f: premise 2's objects -/

/-- N1f (MATHEMATICS; P2 M8a), stated only. In premise 2's setting, ψ_0^o(b) = 1 if b = o, and 0 otherwise, where
ψ_n^o(b) = G_n^τ(b, o) is the wave from the collapse o after n steps (N1e; premise 2's `waveFrom`). Not proved here:
premise 2's Lean file proves nothing, and N1f is its item M8a. -/
def Statement_N1f : Prop :=
  ∀ (Ω : Type u) [Fintype Ω] [DecidableEq Ω] (ι : Type v) [Fintype ι]
    (U : Premise.AllPossiblePaths.StepTable Ω) (coord : ι → Premise.AllPossiblePaths.SignedStep Ω)
    (τ : ι → ℂ) (o b : Ω),
    Premise.AllPossiblePaths.waveFrom U coord τ o 0 b = if b = o then 1 else 0

/-! # Second part: the items under the author's own sentences S5 to S26 -/

/-! ## S5, S6, S7: the odds at a collapse; the second form of the odds; when the two forms agree -/

/-- Section 0, a step used for N6c (second part): Q_pass = Σ_{o passing} ‖b_o‖². -/
theorem Qpass_eq_passing {O ι : Type*} [Fintype O] [Fintype ι] (passes : O → Bool)
    (b : O → EuclideanSpace ℂ ι) : Qpass passes b = ∑ o ∈ passing passes, ‖b o‖ ^ 2 := by
  unfold Qpass passing
  rw [Finset.sum_filter]
  refine Finset.sum_congr rfl (fun o _ => ?_)
  by_cases hp : passes o = true
  · rw [ite_eq_left hp, B_of_pass passes b hp]
  · rw [ite_eq_right hp, B_of_not_pass passes b hp]
    simp

open Classical in
/-- N5a (MATHEMATICS). At a collapse, under N1b: Q_pass > 0, Σ_{o ∈ Choice} odds(o) = 1 and
Σ_{o ∉ Choice} odds(o) = 0 (an empty sum is 0). "At a collapse, under N1b" is the hypothesis
`Occurrence passes b drawn`; the drawn label is an argument, and nothing here selects it. -/
theorem N5a {O ι : Type*} [Fintype O] [Fintype ι] (passes : O → Bool) (b : O → EuclideanSpace ℂ ι)
    (drawn : O) (hocc : Occurrence passes b drawn) :
    0 < Qpass passes b ∧ ∀ hQ : 0 < Qpass passes b,
      ∑ o ∈ Finset.univ.filter (fun o => o ∈ Choice passes b), odds passes b hQ o = 1 ∧
        ∑ o ∈ Finset.univ.filter (fun o => o ∉ Choice passes b), odds passes b hQ o = 0 := by
  refine ⟨(N1c_i passes b).2 hocc.nonempty, fun hQ => ?_⟩
  obtain ⟨hbound, hsum, hpos⟩ := N1c_ii passes b hQ
  have hz : ∀ o, o ∉ Choice passes b → odds passes b hQ o = 0 := by
    intro o ho
    have h1 := (hbound o).1
    have h2 : ¬ 0 < odds passes b hQ o := fun h => ho ((hpos o).1 h)
    linarith [not_lt.1 h2]
  refine ⟨?_, Finset.sum_eq_zero (fun o ho => hz o (Finset.mem_filter.1 ho).2)⟩
  rw [Finset.sum_filter, ← hsum]
  refine Finset.sum_congr rfl (fun o _ => ?_)
  by_cases hc : o ∈ Choice passes b
  · exact ite_eq_left hc
  · rw [ite_eq_right hc]
    exact (hz o hc).symm

/-- N7a (MATHEMATICS). Choice ⊆ {o : passes(o)}. At a collapse, under N1b (`Occurrence passes b drawn`): the drawn
label lies in Choice, Q_pass > 0, and Σ_{o : passes(o) false} odds(o) = 0. -/
theorem N7a {O ι : Type*} [Fintype O] [Fintype ι] (passes : O → Bool) (b : O → EuclideanSpace ℂ ι)
    (drawn : O) :
    Choice passes b ⊆ {o | passes o = true} ∧
      (Occurrence passes b drawn → drawn ∈ Choice passes b ∧ 0 < Qpass passes b ∧
        ∀ hQ : 0 < Qpass passes b,
          ∑ o ∈ Finset.univ.filter (fun o => passes o = false), odds passes b hQ o = 0) := by
  refine ⟨fun o ho => ho.1, fun hocc => ⟨hocc.drawn_mem, (N1c_i passes b).2 hocc.nonempty, fun hQ => ?_⟩⟩
  exact Finset.sum_eq_zero (fun o ho => N2a passes b hQ o (Finset.mem_filter.1 ho).2)

/-- Section 0 and N6a (DEFINITION, the second form of the odds; OC COL-7 (b)). For each option o: a share p_o ≥ 0
of the wave, a local factor w_o > 0, and a mask m_o ∈ {0, 1} for the test. -/
structure SecondForm (O : Type*) where
  /-- the share p_o of the wave -/
  p : O → ℝ
  /-- p_o ≥ 0 -/
  p_nonneg : ∀ o, 0 ≤ p o
  /-- the local factor w_o -/
  w : O → ℝ
  /-- w_o > 0 -/
  w_pos : ∀ o, 0 < w o
  /-- the mask m_o -/
  m : O → ℝ
  /-- m_o ∈ {0, 1} -/
  m_mem : ∀ o, m o = 0 ∨ m o = 1

/-- N6a. Z = Σ_{o ∈ O} m_o p_o w_o. -/
def SecondForm.Z {O : Type*} [Fintype O] (S : SecondForm O) : ℝ := ∑ o, S.m o * S.p o * S.w o

/-- N6a. When Z > 0, P_o = m_o p_o w_o / Z. The odds of the second form take a proof that Z > 0: they are defined
exactly when Z > 0. -/
def SecondForm.odds2 {O : Type*} [Fintype O] (S : SecondForm O) (_hZ : 0 < S.Z) (o : O) : ℝ :=
  S.m o * S.p o * S.w o / S.Z

/-- N6a: m_o ≥ 0. -/
theorem SecondForm.m_nonneg {O : Type*} (S : SecondForm O) (o : O) : 0 ≤ S.m o := by
  rcases S.m_mem o with h | h
  · rw [h]
  · rw [h]
    norm_num

/-- N6a: m_o p_o w_o ≥ 0. -/
theorem SecondForm.term_nonneg {O : Type*} (S : SecondForm O) (o : O) : 0 ≤ S.m o * S.p o * S.w o :=
  mul_nonneg (mul_nonneg (S.m_nonneg o) (S.p_nonneg o)) (S.w_pos o).le

/-- N6a: m_o p_o = 0 at an option that is not both passing (m_o = 1) and occupied (p_o > 0). -/
theorem SecondForm.mp_eq_zero {O : Type*} (S : SecondForm O) (o : O) (h : ¬ (S.m o = 1 ∧ 0 < S.p o)) :
    S.m o * S.p o = 0 := by
  rcases S.m_mem o with hm | hm
  · rw [hm, zero_mul]
  · have hp0 : S.p o = 0 := le_antisymm (not_lt.1 fun hp => h ⟨hm, hp⟩) (S.p_nonneg o)
    rw [hp0, mul_zero]

/-- N6a: P_o = p_o w_o / Z at a passing option (m_o = 1). -/
theorem SecondForm.odds2_occ {O : Type*} [Fintype O] (S : SecondForm O) (hZ : 0 < S.Z) (o : O)
    (hm : S.m o = 1) : S.odds2 hZ o = S.p o * S.w o / S.Z := by
  rw [SecondForm.odds2, hm, one_mul]

/-- N6a: P_o = 0 at an option that is not both passing and occupied. -/
theorem SecondForm.odds2_not_occ {O : Type*} [Fintype O] (S : SecondForm O) (hZ : 0 < S.Z) (o : O)
    (h : ¬ (S.m o = 1 ∧ 0 < S.p o)) : S.odds2 hZ o = 0 := by
  rw [SecondForm.odds2, S.mp_eq_zero o h, zero_mul, zero_div]

/-- N6b (i), (ii) (MATHEMATICS). Let Z > 0. (i) P is a probability. (ii) P_o > 0 exactly when m_o = 1 and
p_o > 0. -/
theorem N6b_i_ii {O : Type*} [Fintype O] (S : SecondForm O) (hZ : 0 < S.Z) :
    IsProb (S.odds2 hZ) ∧ ∀ o, (0 < S.odds2 hZ o ↔ S.m o = 1 ∧ 0 < S.p o) := by
  refine ⟨⟨fun o => div_nonneg (S.term_nonneg o) hZ.le, ?_⟩, fun o => ?_⟩
  · show ∑ o, S.m o * S.p o * S.w o / S.Z = 1
    rw [← Finset.sum_div]
    exact div_self hZ.ne'
  · by_cases h : S.m o = 1 ∧ 0 < S.p o
    · rw [S.odds2_occ hZ o h.1]
      exact ⟨fun _ => h, fun _ => div_pos (mul_pos h.2 (S.w_pos o)) hZ⟩
    · rw [S.odds2_not_occ hZ o h]
      exact ⟨fun h0 => absurd h0 (lt_irrefl 0), fun h' => absurd h' h⟩

open Classical in
/-- N6b (iii). R = Σ_{j ≠ i} m_j p_j w_j. -/
def SecondForm.rest {O : Type*} [Fintype O] (S : SecondForm O) (i : O) : ℝ :=
  ∑ j ∈ Finset.univ.erase i, S.m j * S.p j * S.w j

/-- N6b (iii) (MATHEMATICS). Let Z > 0 and let the option i have m_i = 1 and p_i > 0; R = Σ_{j ≠ i} m_j p_j w_j
(`SecondForm.rest`). Holding p_i and every m_j, p_j and w_j for j ≠ i fixed is a second form S′ with the masks and
the shares of S, and the factors of S except at i. Then Z′ > 0; P_i = p_i w_i/(p_i w_i + R) for S, and the same with
w′_i for S′; P_i increases strictly with w_i when R > 0 (w_i < w′_i gives P_i < P′_i); and P_i = 1 for every
w_i > 0 when R = 0 (for S and for every such S′). -/
theorem N6b_iii {O : Type*} [Fintype O] (S S' : SecondForm O) (hZ : 0 < S.Z) (i : O) (hm : S.m i = 1)
    (hp : 0 < S.p i) (hfm : S'.m = S.m) (hfp : S'.p = S.p) (hfw : ∀ j, j ≠ i → S'.w j = S.w j) :
    0 < S'.Z ∧ ∀ hZ' : 0 < S'.Z,
      S.odds2 hZ i = S.p i * S.w i / (S.p i * S.w i + S.rest i) ∧
      S'.odds2 hZ' i = S.p i * S'.w i / (S.p i * S'.w i + S.rest i) ∧
      (0 < S.rest i → S.w i < S'.w i → S.odds2 hZ i < S'.odds2 hZ' i) ∧
      (S.rest i = 0 → S.odds2 hZ i = 1 ∧ S'.odds2 hZ' i = 1) := by
  classical
  have hR0 : 0 ≤ S.rest i := by
    unfold SecondForm.rest
    exact Finset.sum_nonneg (fun j _ => S.term_nonneg j)
  have hZS : S.Z = S.p i * S.w i + S.rest i := by
    rw [SecondForm.Z, SecondForm.rest, ← Finset.add_sum_erase _ _ (Finset.mem_univ i), hm, one_mul]
  have hZS' : S'.Z = S.p i * S'.w i + S.rest i := by
    have hr : ∑ j ∈ Finset.univ.erase i, S'.m j * S'.p j * S'.w j = S.rest i := by
      unfold SecondForm.rest
      refine Finset.sum_congr rfl (fun j hj => ?_)
      rw [hfm, hfp, hfw j (Finset.ne_of_mem_erase hj)]
    rw [SecondForm.Z, ← Finset.add_sum_erase _ _ (Finset.mem_univ i), hr, hfm, hfp, hm, one_mul]
  have hpw : 0 < S.p i * S.w i := mul_pos hp (S.w_pos i)
  have hpw' : 0 < S.p i * S'.w i := mul_pos hp (S'.w_pos i)
  refine ⟨by rw [hZS']; linarith, fun hZ' => ?_⟩
  have e1 : S.odds2 hZ i = S.p i * S.w i / (S.p i * S.w i + S.rest i) := by
    rw [S.odds2_occ hZ i hm, hZS]
  have e2 : S'.odds2 hZ' i = S.p i * S'.w i / (S.p i * S'.w i + S.rest i) := by
    rw [S'.odds2_occ hZ' i (by rw [hfm]; exact hm), hZS', hfp]
  refine ⟨e1, e2, fun hR hw => ?_, fun hR => ?_⟩
  · rw [e1, e2, div_lt_div_iff₀ (by linarith) (by linarith)]
    have h1 : S.p i * S.w i < S.p i * S'.w i := mul_lt_mul_of_pos_left hw hp
    nlinarith [mul_lt_mul_of_pos_left h1 hR]
  · rw [e1, e2, hR, add_zero, add_zero, div_self hpw.ne', div_self hpw'.ne']
    exact ⟨rfl, rfl⟩

/-- N6c (MATHEMATICS, when the two forms agree; ODDS-JOIN), the general statement. Let a_o ≥ 0 and v_o ≥ 0 on a
finite set K (of any type), with Σ_K a > 0 and Σ_K v > 0. Then a_o/Σ_K a = v_o/Σ_K v for every o ∈ K exactly when
there is a c > 0 with a_o = c·v_o for every o ∈ K. (The hypotheses a ≥ 0 and v ≥ 0 are the document's; the proof
does not use them.) -/
theorem N6c {α : Type*} (K : Finset α) (a v : α → ℝ) (_ha : ∀ o ∈ K, 0 ≤ a o) (_hv : ∀ o ∈ K, 0 ≤ v o)
    (hsa : 0 < ∑ j ∈ K, a j) (hsv : 0 < ∑ j ∈ K, v j) :
    (∀ o ∈ K, a o / ∑ j ∈ K, a j = v o / ∑ j ∈ K, v j) ↔ ∃ c > 0, ∀ o ∈ K, a o = c * v o := by
  constructor
  · intro h
    refine ⟨(∑ j ∈ K, a j) / ∑ j ∈ K, v j, div_pos hsa hsv, fun o ho => ?_⟩
    have e := h o ho
    rw [div_eq_div_iff hsa.ne' hsv.ne'] at e
    rw [div_mul_eq_mul_div, eq_div_iff hsv.ne']
    linear_combination e
  · rintro ⟨c, hc, hcv⟩ o ho
    have hsum : ∑ j ∈ K, a j = c * ∑ j ∈ K, v j := by
      rw [Finset.mul_sum]
      exact Finset.sum_congr rfl hcv
    rw [hsum, hcv o ho, mul_div_mul_left _ _ hc.ne']

/-- N6c, its application as version 0.4 words it. With a_o = ‖b_o‖² (the first form) and v_o = p_o w_o (the
second), both on one set O of options, with m_o = 1 exactly when passes(o), Q_pass > 0 and Z > 0 (N6c with K the
passing options): the two odds agree on the passing options exactly when the action at each passing option is one
positive constant times p_o w_o. -/
theorem N6c_odds {O ι : Type*} [Fintype O] [Fintype ι] (passes : O → Bool) (b : O → EuclideanSpace ℂ ι)
    (S : SecondForm O) (hmask : ∀ o, S.m o = 1 ↔ passes o = true) (hQ : 0 < Qpass passes b) (hZ : 0 < S.Z) :
    (∀ o, passes o = true → odds passes b hQ o = S.odds2 hZ o) ↔
      ∃ c > 0, ∀ o, passes o = true → ‖b o‖ ^ 2 = c * (S.p o * S.w o) := by
  have hK : ∀ o, o ∈ passing passes ↔ passes o = true := fun o => by simp [passing]
  have hZK : S.Z = ∑ o ∈ passing passes, S.p o * S.w o := by
    unfold SecondForm.Z passing
    rw [Finset.sum_filter]
    refine Finset.sum_congr rfl (fun o _ => ?_)
    by_cases hp : passes o = true
    · rw [ite_eq_left hp, (hmask o).2 hp, one_mul]
    · rw [ite_eq_right hp, (S.m_mem o).resolve_right (fun h => hp ((hmask o).1 h)), zero_mul, zero_mul]
  have h : (∀ o ∈ passing passes, ‖b o‖ ^ 2 / ∑ j ∈ passing passes, ‖b j‖ ^ 2 =
        S.p o * S.w o / ∑ j ∈ passing passes, S.p j * S.w j) ↔
      ∃ c > 0, ∀ o ∈ passing passes, ‖b o‖ ^ 2 = c * (S.p o * S.w o) :=
    N6c (passing passes) (fun o => ‖b o‖ ^ 2) (fun o => S.p o * S.w o) (fun o _ => sq_nonneg _)
      (fun o _ => mul_nonneg (S.p_nonneg o) (S.w_pos o).le) (lt_of_lt_of_eq hQ (Qpass_eq_passing passes b))
      (lt_of_lt_of_eq hZ hZK)
  have hodds : ∀ o, passes o = true →
      odds passes b hQ o = ‖b o‖ ^ 2 / ∑ j ∈ passing passes, ‖b j‖ ^ 2 := by
    intro o hp
    show ‖B passes b o‖ ^ 2 / Qpass passes b = _
    rw [B_of_pass passes b hp, Qpass_eq_passing]
  have hodds2 : ∀ o, passes o = true →
      S.odds2 hZ o = S.p o * S.w o / ∑ j ∈ passing passes, S.p j * S.w j := by
    intro o hp
    rw [S.odds2_occ hZ o ((hmask o).2 hp), hZK]
  constructor
  · intro hall
    obtain ⟨c, hc, hcv⟩ := h.1 (fun o ho => by
      rw [← hodds o ((hK o).1 ho), ← hodds2 o ((hK o).1 ho)]
      exact hall o ((hK o).1 ho))
    exact ⟨c, hc, fun o hp => hcv o ((hK o).2 hp)⟩
  · rintro ⟨c, hc, hcv⟩ o hp
    rw [hodds o hp, hodds2 o hp]
    exact h.2 ⟨c, hc, fun o ho => hcv o ((hK o).1 ho)⟩ o ((hK o).2 hp)

/-! ## S8 and S11: on the 16, from the Geometry's Lean file -/

section OnTheSixteen

open Premise.Geometry

/-- N8b, its first sentence (MATHEMATICS, proved in GEO as N11d): no element h ≠ e of H differs from the identity in
one factor alone. Restated from GEO's `N11d_factors_not_one`. -/
theorem N8b_one_factor (h : G) (hH : h ∈ H) (hne : h ≠ 1) :
    ¬ ((h.1 ≠ 1 ∧ h.2.1 = 1 ∧ h.2.2 = 1) ∨ (h.1 = 1 ∧ h.2.1 ≠ 1 ∧ h.2.2 = 1) ∨
      (h.1 = 1 ∧ h.2.1 = 1 ∧ h.2.2 ≠ 1)) :=
  N11d_factors_not_one h hH hne

/-- N8b, its second sentence (MATHEMATICS): every closed path of G/H whose lift does not close in G moves in at least
two of the three factors. The closed path c at π(g) and its lift c̃ are given: c̃ is a path in G from g to g h with
π∘c̃ = c (that such a lift exists, and is unique, is GEO's N11b (i), stated only in GEO's file); "does not close" is
h ≠ e. The statement holds for every such lift. Proved from GEO's `N9a_classes` (h ∈ H) and `N11d_factors` (h
differs from e in at least two factors): where a factor of h is not the identity, the factor of c̃ joins two
different points, so it is not constant. -/
theorem N8b_lift (g h : G) (c : Path (proj g) (proj g)) (c' : Path g (g * h))
    (hlift : ∀ t, proj (c' t) = c t) (hne : h ≠ 1) :
    (MovesInSpin c' ∧ MovesInColour c') ∨ (MovesInColour c' ∧ MovesInElectric c') ∨
      (MovesInSpin c' ∧ MovesInElectric c') := by
  have hH : h ∈ H := by
    have e := hlift 1
    rw [c'.target, c.target] at e
    obtain ⟨h', hh', hgh⟩ := (N9a_classes g (g * h)).1 e.symm
    rw [mul_left_cancel hgh]
    exact hh'
  have mS : h.1 ≠ 1 → MovesInSpin c' := by
    intro hS hc
    apply hS
    have e := hc 0 1
    rw [c'.source, c'.target] at e
    have e' : g.1 * h.1 = g.1 := e.symm
    exact mul_eq_left.1 e'
  have mC : h.2.1 ≠ 1 → MovesInColour c' := by
    intro hC hc
    apply hC
    have e := hc 0 1
    rw [c'.source, c'.target] at e
    have e' : g.2.1 * h.2.1 = g.2.1 := e.symm
    exact mul_eq_left.1 e'
  have mE : h.2.2 ≠ 1 → MovesInElectric c' := by
    intro hE hc
    apply hE
    have e := hc 0 1
    rw [c'.source, c'.target] at e
    have e' : g.2.2 * h.2.2 = g.2.2 := e.symm
    exact mul_eq_left.1 e'
  rcases N11d_factors h hH hne with ⟨p, q⟩ | ⟨p, q⟩ | ⟨p, q⟩
  · exact Or.inl ⟨mS p, mC q⟩
  · exact Or.inr (Or.inl ⟨mC p, mE q⟩)
  · exact Or.inr (Or.inr ⟨mS p, mE q⟩)

/-- N11b, the event part (restated from GEO's `N4b`): for every real c ≠ 0, naming an event by its four coordinates
(x, y, z, s) with s = c t is one to one and onto ℝ⁴. -/
theorem N11b_event (c : ℝ) (hc : c ≠ 0) : Function.Bijective (siteCoords c) := N4b c hc

/-- N11b, the internal part (restated from GEO's `N9e_nine` and `proj_surjective`): every point ξ of G/H has exactly
nine representatives in G. -/
theorem N11b_nine (ξ : InternalSpace) : Nat.card {g : G // proj g = ξ} = 9 := by
  obtain ⟨g, rfl⟩ := proj_surjective ξ
  exact N9e_nine g

/-- N11b, its last clause (MATHEMATICS, stated only): no continuous one-to-one map from all of G/H into ℝ¹² exists.
Not proved here: the proof needs invariance of domain on the 12-manifold G/H; GEO's Lean file writes G/H neither as
a manifold (its N9f) nor proves its N5c (`Statement_N5c`). -/
def Statement_N11b_twelve : Prop :=
  ¬ ∃ f : InternalSpace → EuclideanSpace ℝ (Fin 12), Continuous f ∧ Function.Injective f

open Classical in
/-- N11b, its first sentence (MATHEMATICS, stated only): in Level 3, Ω a finite set of points of E × G/H, at step 0
the wave from o is 1 at o and 0 at every other point of Ω. This is N1f with Ω as in Level 3, and N1f is stated only
(`Statement_N1f`); `N11b_wave_of_N1f` shows that N1f gives it. -/
def Statement_N11b_wave : Prop :=
  ∀ (Ω : Finset TheGeometry) (ι : Type) [Fintype ι]
    (U : Premise.AllPossiblePaths.StepTable Ω) (coord : ι → Premise.AllPossiblePaths.SignedStep Ω)
    (τ : ι → ℂ) (o b : Ω),
    Premise.AllPossiblePaths.waveFrom U coord τ o 0 b = if b = o then 1 else 0

open Classical in
/-- N11b: its first sentence is N1f with Ω a finite set of points of E × G/H. -/
theorem N11b_wave_of_N1f (h : Statement_N1f.{0, 0}) : Statement_N11b_wave := by
  intro Ω ι _ U coord τ o b
  convert h Ω ι U coord τ o b

/-- N19d (i) (MATHEMATICS, on the 16). For every k = (k_S, I₃, 1) ∈ G: left multiplication ξ ↦ k·ξ is defined on
G/H (GEO's `N9i_left`); on every representative it leaves the colour and electric factors unchanged; it changes the
spin factor of every representative exactly when k_S ≠ I₂; and for k_S = I₂ it is the identity. -/
theorem N19d_i (kS : SU2) :
    (∀ g g' : G, proj g = proj g' → proj (((kS, 1, 1) : G) * g) = proj (((kS, 1, 1) : G) * g')) ∧
    (∀ g : G, (((kS, 1, 1) : G) * g).2.1 = g.2.1 ∧ (((kS, 1, 1) : G) * g).2.2 = g.2.2) ∧
    ((∀ g : G, (((kS, 1, 1) : G) * g).1 ≠ g.1) ↔ kS ≠ 1) ∧
    (kS = 1 → ∀ ξ : InternalSpace, ((kS, 1, 1) : G) • ξ = ξ) := by
  refine ⟨fun g g' h => N9i_left _ g g' h, fun g => ⟨one_mul g.2.1, one_mul g.2.2⟩,
    ⟨fun h hk => ?_, fun hk g heq => ?_⟩, fun hk ξ => ?_⟩
  · apply h 1
    show kS * (1 : SU2) = 1
    rw [hk, mul_one]
  · apply hk
    have e : kS * g.1 = g.1 := heq
    exact mul_eq_right.1 e
  · subst hk
    exact one_smul G ξ

/-- N19d (ii). For M ∈ SU(2): the map (S, U, u) ↦ (SM, U, u) of G. It is used as an example of a map; it is not
the collapse's map. -/
def spinRight (M : SU2) (g : G) : G := (g.1 * M, g.2.1, g.2.2)

/-- N19d (ii): a map φ of G is defined on G/H when representatives of one point go to representatives of one
point. -/
def DefinedOnQuotient (φ : G → G) : Prop := ∀ g g' : G, proj g = proj g' → proj (φ g) = proj (φ g')

/-- N19d (ii) (MATHEMATICS, on the 16). For M ∈ SU(2), the map π(S, U, u) ↦ π(SM, U, u) is defined on G/H exactly
when MΔ = ΔM, with Δ = diag(ζ, ζ⁻¹) the spin factor of h₁; that is, exactly when M is diagonal. -/
theorem N19d_ii (M : SU2) :
    (DefinedOnQuotient (spinRight M) ↔ M * h₁.1 = h₁.1 * M) ∧
      (M * h₁.1 = h₁.1 * M ↔ (M : Matrix (Fin 2) (Fin 2) ℂ).IsDiag) := by
  have hcomm_iff : DefinedOnQuotient (spinRight M) ↔ M * h₁.1 = h₁.1 * M := by
    constructor
    · intro hdef
      have h01 : proj (1 : G) = proj h₁ := by
        unfold proj
        rw [← QuotientGroup.mk_mul_of_mem (1 : G) h₁_mem_H, one_mul]
      have hq := hdef 1 h₁ h01
      unfold proj at hq
      rw [QuotientGroup.eq] at hq
      obtain ⟨a, b, hab⟩ := (mem_H_iff_int _).1 hq
      have e3 : ((spinRight M 1)⁻¹ * spinRight M h₁).2.2 = 1 := by
        show (1 : U1)⁻¹ * h₁.2.2 = 1
        rw [h₁_electric]
        simp
      have e2 : ((spinRight M 1)⁻¹ * spinRight M h₁).2.1 = colourOf zeta3 := by
        show (1 : SU3)⁻¹ * h₁.2.1 = colourOf zeta3
        rw [h₁_colour]
        simp
      have e1 : ((spinRight M 1)⁻¹ * spinRight M h₁).1 = M⁻¹ * (h₁.1 * M) := by
        show ((1 : SU2) * M)⁻¹ * (h₁.1 * M) = M⁻¹ * (h₁.1 * M)
        rw [one_mul]
      rw [hab] at e1 e2 e3
      have d3 : (3 : ℤ) ∣ b := (electric_pows_eq_one_iff a b).1 e3
      have d2 : (3 : ℤ) ∣ (a + b - 1) := by
        rw [colour_pows] at e2
        have c2 : zeta3 ^ (a + b) = zeta3 := colourOf_injective e2
        rw [← zeta3_zpow_eq_one_iff, zpow_sub_one, c2, mul_inv_cancel]
      have d1 : (3 : ℤ) ∣ (a - 1) := by omega
      have hza : zetaU1 ^ a = zetaU1 := by
        have h1 : zetaU1 ^ (a - 1) = 1 := (zetaU1_zpow_eq_one_iff (a - 1)).2 d1
        rw [zpow_sub_one] at h1
        exact mul_inv_eq_one.1 h1
      rw [spin_pows, hza, ← h₁_spin] at e1
      exact (inv_mul_eq_iff_eq_mul.1 e1.symm).symm
    · intro hc g g' hgg'
      have hc' : Commute M h₁.1 := hc
      have hcomm : ∀ h ∈ H, h.1 * M = M * h.1 := by
        intro h hh
        obtain ⟨a, b, rfl⟩ := (mem_H_iff_int h).1 hh
        have e : (h₁ ^ a * h₂ ^ b).1 = h₁.1 ^ a := by
          rw [spin_pows, map_zpow, h₁_spin]
        rw [e]
        exact ((Commute.zpow_right hc' a).eq).symm
      obtain ⟨h, hh, rfl⟩ := (N9a_classes g g').1 hgg'
      have e : spinRight M (g * h) = spinRight M g * h := by
        refine Prod.ext ?_ (Prod.ext rfl rfl)
        show g.1 * h.1 * M = g.1 * M * h.1
        rw [mul_assoc, hcomm h hh, mul_assoc]
      rw [e]
      exact (QuotientGroup.mk_mul_of_mem (spinRight M g) hh).symm
  have hz : zeta ≠ zeta⁻¹ := by
    intro h
    have h2 : zeta ^ 2 = 1 := by
      calc zeta ^ 2 = zeta * zeta⁻¹ := by rw [sq, ← h]
        _ = 1 := mul_inv_cancel₀ zeta_ne_zero
    exact zeta_isPrimitiveRoot.pow_ne_one_of_pos_of_lt (by norm_num) (by norm_num) h2
  have hd : ∀ i j : Fin 2, i ≠ j → (![zeta, zeta⁻¹] : Fin 2 → ℂ) i ≠ ![zeta, zeta⁻¹] j := by
    intro i j hij
    fin_cases i <;> fin_cases j
    · exact absurd rfl hij
    · exact hz
    · exact fun e => hz e.symm
    · exact absurd rfl hij
  have key : ∀ i j : Fin 2, i ≠ j →
      ((M : Matrix (Fin 2) (Fin 2) ℂ) i j * (![zeta, zeta⁻¹] : Fin 2 → ℂ) j =
        (![zeta, zeta⁻¹] : Fin 2 → ℂ) i * (M : Matrix (Fin 2) (Fin 2) ℂ) i j ↔
        (M : Matrix (Fin 2) (Fin 2) ℂ) i j = 0) := by
    intro i j hij
    constructor
    · intro e
      have e' : (M : Matrix (Fin 2) (Fin 2) ℂ) i j *
          ((![zeta, zeta⁻¹] : Fin 2 → ℂ) j - (![zeta, zeta⁻¹] : Fin 2 → ℂ) i) = 0 := by
        linear_combination e
      rcases mul_eq_zero.1 e' with h0 | h0
      · exact h0
      · exact absurd (sub_eq_zero.1 h0).symm (hd i j hij)
    · intro h0
      rw [h0]
      ring
  refine ⟨hcomm_iff, ?_⟩
  rw [Subtype.ext_iff]
  show (M : Matrix (Fin 2) (Fin 2) ℂ) * Matrix.diagonal ![zeta, zeta⁻¹] =
      Matrix.diagonal ![zeta, zeta⁻¹] * (M : Matrix (Fin 2) (Fin 2) ℂ) ↔ _
  constructor
  · intro hm i j hij
    have e := congrFun (congrFun hm i) j
    rw [Matrix.mul_diagonal, Matrix.diagonal_mul] at e
    exact (key i j hij).1 e
  · intro hdiag
    ext i j
    rw [Matrix.mul_diagonal, Matrix.diagonal_mul]
    by_cases hij : i = j
    · subst hij
      ring
    · exact (key i j hij).2 (hdiag hij)

/-- N17a (DEFINITION, the domain; 9.4 lines 304 and 305). For an observer `obs` of any type P and sets
B_P(t) ⊆ ℝ³ (`Bobs obs t`, ℝ³ being the place part `Fin 3 → ℝ` of GEO's `Event`):
𝒟_P = {(t, x) : t ∈ ℝ, x ∈ B_P(t)} ⊆ E. -/
def domain {P : Type*} (Bobs : P → ℝ → Set (Fin 3 → ℝ)) (obs : P) : Set Event :=
  {X | X.2 ∈ Bobs obs X.1}

/-- N17a, written on the 16: the domain is 𝒟_P × G/H ⊆ E × G/H. -/
def domain16 {P : Type*} (Bobs : P → ℝ → Set (Fin 3 → ℝ)) (obs : P) : Set TheGeometry :=
  domain Bobs obs ×ˢ Set.univ

end OnTheSixteen

/-! ## S12: the centre -/

/-- N12a (DEFINITION, the centre; OC COL-24, COL-26). Finitely many places x_i (indices of a finite type ι) in a real
vector space V (ℝ³ is one), with factors p_i ≥ 0, w_i > 0 and Σ_i p_i w_i > 0. -/
structure Places (ι V : Type*) [Fintype ι] [AddCommGroup V] [Module ℝ V] where
  /-- the places x_i -/
  x : ι → V
  /-- the shares p_i -/
  p : ι → ℝ
  /-- the factors w_i -/
  w : ι → ℝ
  /-- p_i ≥ 0 -/
  p_nonneg : ∀ i, 0 ≤ p i
  /-- w_i > 0 -/
  w_pos : ∀ i, 0 < w i
  /-- Σ_i p_i w_i > 0 -/
  sum_pos : 0 < ∑ i, p i * w i

/-- N12a. centre = Σ_i p_i w_i x_i / Σ_i p_i w_i: the library's `Finset.centerMass` with the numbers p_i w_i, which
is (Σ_i p_i w_i)⁻¹ • Σ_i (p_i w_i) • x_i. -/
def Places.centre {ι V : Type*} [Fintype ι] [AddCommGroup V] [Module ℝ V] (P : Places ι V) : V :=
  Finset.univ.centerMass (fun i => P.p i * P.w i) P.x

/-- N12b (iii): every place x_i moved to x_i + D. -/
def Places.shift {ι V : Type*} [Fintype ι] [AddCommGroup V] [Module ℝ V] (P : Places ι V) (D : V) : Places ι V :=
  { P with x := fun i => P.x i + D }

/-- N12b (i) (MATHEMATICS). The centre lies in the convex hull of {x_i : p_i > 0}. -/
theorem N12b_i {ι V : Type*} [Fintype ι] [AddCommGroup V] [Module ℝ V] (P : Places ι V) :
    P.centre ∈ convexHull ℝ (P.x '' {i | 0 < P.p i}) := by
  classical
  rw [Places.centre, ← Finset.centerMass_filter_ne_zero]
  refine Finset.centerMass_mem_convexHull _ (fun i _ => mul_nonneg (P.p_nonneg i) (P.w_pos i).le) ?_ ?_
  · rw [Finset.sum_filter_ne_zero]
    exact P.sum_pos
  · intro i hi
    have hne : P.p i * P.w i ≠ 0 := (Finset.mem_filter.1 hi).2
    refine ⟨i, ?_, rfl⟩
    show 0 < P.p i
    rcases (P.p_nonneg i).lt_or_eq with h | h
    · exact h
    · exact absurd (by rw [← h, zero_mul]) hne

/-- N12b (ii) (MATHEMATICS). If w_i is one number for every i with p_i > 0, the centre is Σ_i p_i x_i / Σ_i p_i. -/
theorem N12b_ii {ι V : Type*} [Fintype ι] [AddCommGroup V] [Module ℝ V] (P : Places ι V)
    (hconst : ∃ ω : ℝ, ∀ i, 0 < P.p i → P.w i = ω) :
    P.centre = (∑ i, P.p i)⁻¹ • ∑ i, P.p i • P.x i := by
  obtain ⟨ω, hω⟩ := hconst
  have hpw : ∀ i, P.p i * P.w i = ω * P.p i := by
    intro i
    rcases (P.p_nonneg i).lt_or_eq with h | h
    · rw [hω i h]
      ring
    · rw [← h]
      ring
  have hω0 : ω ≠ 0 := by
    intro h0
    have h1 : ∑ i, P.p i * P.w i = 0 := by
      simp only [hpw, h0, zero_mul, Finset.sum_const_zero]
    linarith [P.sum_pos]
  have hfun : (fun i => P.p i * P.w i) = ω • P.p := by
    funext i
    simp only [Pi.smul_apply, smul_eq_mul, hpw i]
  rw [Places.centre, hfun, Finset.centerMass_smul_left (hc := hω0), Finset.centerMass]

/-- N12b (iii) (MATHEMATICS). Moving every x_i to x_i + D, for any D, moves the centre to centre + D. -/
theorem N12b_iii {ι V : Type*} [Fintype ι] [AddCommGroup V] [Module ℝ V] (P : Places ι V) (D : V) :
    (P.shift D).centre = P.centre + D := by
  have hS : (∑ i, P.p i * P.w i) ≠ 0 := P.sum_pos.ne'
  simp only [Places.centre, Places.shift, Finset.centerMass, smul_add, Finset.sum_add_distrib,
    ← Finset.sum_smul]
  rw [inv_smul_smul₀ hS]

/-! ## S14: a later compensation leaves a residual -/

/-- N14a. [T ≥ T₁]: 1 when T ≥ T₁, and 0 otherwise. -/
def stepOne (T₁ T : ℝ) : ℝ := if T₁ ≤ T then 1 else 0

/-- N14a. The total Y(T) = Y₀ + d·[T ≥ T₁] − d·[T ≥ T₂]. -/
def totalAt {Y : Type*} [AddCommGroup Y] [Module ℝ Y] (Y₀ d : Y) (T₁ T₂ T : ℝ) : Y :=
  Y₀ + stepOne T₁ T • d - stepOne T₂ T • d

/-- N14a (MATHEMATICS; OC COL-9). Let d be a nonzero vector of a real vector space, Y₀ a vector, and T₁, T₂ real
numbers. Then Y(T) = Y₀ for every T exactly when T₁ = T₂. -/
theorem N14a {Y : Type*} [AddCommGroup Y] [Module ℝ Y] (d Y₀ : Y) (hd : d ≠ 0) (T₁ T₂ : ℝ) :
    (∀ T, totalAt Y₀ d T₁ T₂ T = Y₀) ↔ T₁ = T₂ := by
  constructor
  · intro h
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hlt
    · have e := h T₁
      have s1 : stepOne T₁ T₁ = 1 := ite_eq_left (le_refl T₁)
      have s2 : stepOne T₂ T₁ = 0 := ite_eq_right (not_le.2 hlt)
      rw [totalAt, s1, s2, one_smul, zero_smul, sub_zero] at e
      exact hd (add_eq_left.1 e)
    · have e := h T₂
      have s1 : stepOne T₁ T₂ = 0 := ite_eq_right (not_le.2 hlt)
      have s2 : stepOne T₂ T₂ = 1 := ite_eq_left (le_refl T₂)
      rw [totalAt, s1, s2, zero_smul, add_zero, one_smul] at e
      exact hd (sub_eq_self.1 e)
  · rintro rfl T
    rw [totalAt, add_sub_cancel_right]

/-! ## S15: the type of the event allows a change at any frame -/

open Classical in
/-- N15a, the example map: for every T′ and o′, it sends each z′_i to the map equal to w at f and to z′_i elsewhere.
It is a map of the type of N3a given as an example; it is not the collapse's map. -/
def setAtFrame {O F Wi : Type*} (f : F) (w : Wi) : ℝ → O → (F → Wi) → (F → Wi) :=
  fun _ _ z' => Function.update z' f w

/-- N15a: the example map's values. -/
theorem setAtFrame_apply {O F Wi : Type*} (f : F) (w : Wi) (T : ℝ) (o : O) (z' : F → Wi) :
    setAtFrame f w T o z' f = w ∧ ∀ f', f' ≠ f → setAtFrame f w T o z' f' = z' f' := by
  refine ⟨?_, fun f' h => ?_⟩
  · simp only [setAtFrame, Function.update_self]
  · classical
    simp only [setAtFrame, Function.update_of_ne h]

/-- N15a (MATHEMATICS). For any block i whose set W_i has at least two members, any frame f, any z_i and any value
w ∈ W_i with w ≠ z_i(f), and for any T ∈ ℝ and any label o ∈ O, there is a component of the type of N3a that changes
the value at f at the input (T, o, z_i): the example map `setAtFrame f w`. F carries no order; the statement holds
for every frame f. (The hypothesis that W_i has two members is the document's; w ≠ z_i(f) already gives it, and the
proof does not use it.) -/
theorem N15a {O F I : Type*} {W : I → Type*} (i : I) (_hW : ∃ a b : W i, a ≠ b) (f : F) (zi : F → W i)
    (w : W i) (hw : w ≠ zi f) (T : ℝ) (o : O) :
    ∃ c : ℝ → O → (F → W i) → (F → W i), c T o zi f ≠ zi f :=
  ⟨setAtFrame f w, by rw [(setAtFrame_apply f w T o zi).1]; exact hw⟩

/-! ## S16: the pairing of an old and a new configuration -/

/-- A phase factor has modulus 1: |e^{iθ}| = 1. -/
theorem norm_exp_I_mul (θ : ℝ) : ‖Complex.exp (Complex.I * (θ : ℂ))‖ = 1 := by
  rw [mul_comm]
  exact Complex.norm_exp_ofReal_mul_I θ

/-- N16a (DEFINITION, the pairing of an old and a new configuration; OC X-20). For coefficient vectors b⁻ and b⁺ on
one finite set J of modes, with Q⁻ = Σ_j |b⁻_j|² > 0 and Q⁺ = Σ_j |b⁺_j|² > 0:
A(−, +) = Σ_j conj(b⁻_j)·b⁺_j / √(Q⁻Q⁺). It takes proofs that Q⁻ > 0 and Q⁺ > 0. -/
def pairOldNew {J : Type*} [Fintype J] (bm bp : J → ℂ) (_hm : 0 < ∑ j, ‖bm j‖ ^ 2)
    (_hp : 0 < ∑ j, ‖bp j‖ ^ 2) : ℂ :=
  (∑ j, starRingEnd ℂ (bm j) * bp j) / ((Real.sqrt ((∑ j, ‖bm j‖ ^ 2) * ∑ j, ‖bp j‖ ^ 2) : ℝ) : ℂ)

/-- N16b (MATHEMATICS, the pairing with a translate). If b⁺_j = e^{iθ_j}·b⁻_j with real θ_j, then Q⁺ = Q⁻ and
A(−, +) = Σ_j r_j e^{iθ_j} with r_j = |b⁻_j|²/Q⁻. -/
theorem N16b {J : Type*} [Fintype J] (bm : J → ℂ) (θ : J → ℝ) (hm : 0 < ∑ j, ‖bm j‖ ^ 2) :
    ∑ j, ‖Complex.exp (Complex.I * (θ j : ℂ)) * bm j‖ ^ 2 = ∑ j, ‖bm j‖ ^ 2 ∧
      ∀ hp : 0 < ∑ j, ‖Complex.exp (Complex.I * (θ j : ℂ)) * bm j‖ ^ 2,
        pairOldNew bm (fun j => Complex.exp (Complex.I * (θ j : ℂ)) * bm j) hm hp =
          ∑ j, ((‖bm j‖ ^ 2 / ∑ j', ‖bm j'‖ ^ 2 : ℝ) : ℂ) * Complex.exp (Complex.I * (θ j : ℂ)) := by
  have hQ : ∑ j, ‖Complex.exp (Complex.I * (θ j : ℂ)) * bm j‖ ^ 2 = ∑ j, ‖bm j‖ ^ 2 :=
    Finset.sum_congr rfl (fun j _ => by rw [norm_mul, norm_exp_I_mul, one_mul])
  refine ⟨hQ, fun hp => ?_⟩
  simp only [pairOldNew]
  rw [hQ, Real.sqrt_mul_self hm.le, Finset.sum_div]
  refine Finset.sum_congr rfl (fun j _ => ?_)
  rw [show starRingEnd ℂ (bm j) * (Complex.exp (Complex.I * (θ j : ℂ)) * bm j) =
      Complex.exp (Complex.I * (θ j : ℂ)) * (starRingEnd ℂ (bm j) * bm j) by ring, Complex.conj_mul']
  push_cast
  ring

/-- N16b, its second sentence: with θ_j = k_j·x − ω_j t this is the pairing A(x, t) of section 0, for a packet
whose shares are r_j = |b⁻_j|²/Q⁻. -/
theorem N16b_packet {J V : Type*} [Fintype J] [NormedAddCommGroup V] [NormedSpace ℝ V] (P : Packet V J)
    (bm : J → ℂ) (hm : 0 < ∑ j, ‖bm j‖ ^ 2) (hr : ∀ j, P.r j = ‖bm j‖ ^ 2 / ∑ j', ‖bm j'‖ ^ 2) (s : V × ℝ)
    (hp : 0 < ∑ j, ‖Complex.exp (Complex.I * ((P.k j s.1 - P.ω j * s.2 : ℝ) : ℂ)) * bm j‖ ^ 2) :
    pairOldNew bm (fun j => Complex.exp (Complex.I * ((P.k j s.1 - P.ω j * s.2 : ℝ) : ℂ)) * bm j) hm hp =
      P.pairing s := by
  rw [(N16b bm (fun j => P.k j s.1 - P.ω j * s.2) hm).2 hp]
  simp only [Packet.pairing, hr]

/-- N16c. A = Σ_j r_j e^{iθ_j}. -/
def phaseSum {J : Type*} [Fintype J] (r θ : J → ℝ) : ℂ :=
  ∑ j, (r j : ℂ) * Complex.exp (Complex.I * (θ j : ℂ))

/-- N16c (i) (MATHEMATICS). Let r_j ≥ 0 for finitely many j, Σ_j r_j = 1. Then |A| ≤ 1, and A = 1 when every θ_j is a
whole multiple of 2π. -/
theorem N16c_i {J : Type*} [Fintype J] (r θ : J → ℝ) (hr0 : ∀ j, 0 ≤ r j) (hr1 : ∑ j, r j = 1) :
    ‖phaseSum r θ‖ ≤ 1 ∧ ((∀ j, ∃ n : ℤ, θ j = n * (2 * Real.pi)) → phaseSum r θ = 1) := by
  have hterm : ∀ j, ‖(r j : ℂ) * Complex.exp (Complex.I * (θ j : ℂ))‖ = r j := by
    intro j
    rw [norm_mul, norm_exp_I_mul, mul_one, Complex.norm_of_nonneg (hr0 j)]
  constructor
  · show ‖∑ j, (r j : ℂ) * Complex.exp (Complex.I * (θ j : ℂ))‖ ≤ 1
    calc ‖∑ j, (r j : ℂ) * Complex.exp (Complex.I * (θ j : ℂ))‖
        ≤ ∑ j, ‖(r j : ℂ) * Complex.exp (Complex.I * (θ j : ℂ))‖ := norm_sum_le _ _
      _ = ∑ j, r j := Finset.sum_congr rfl (fun j _ => hterm j)
      _ = 1 := hr1
  · intro hθ
    have he : ∀ j, Complex.exp (Complex.I * (θ j : ℂ)) = 1 := by
      intro j
      obtain ⟨n, hn⟩ := hθ j
      rw [Complex.exp_eq_one_iff]
      exact ⟨n, by rw [hn]; push_cast; ring⟩
    show ∑ j, (r j : ℂ) * Complex.exp (Complex.I * (θ j : ℂ)) = 1
    simp only [he, mul_one]
    exact_mod_cast hr1

/-- N16c (ii) (MATHEMATICS). In the setting of (i): |A| ≥ 2r_m − 1 for every m; so if some r_m > 1/2, A ≠ 0 for
every choice of the phases θ. -/
theorem N16c_ii {J : Type*} [Fintype J] (r θ : J → ℝ) (hr0 : ∀ j, 0 ≤ r j) (hr1 : ∑ j, r j = 1) (m : J) :
    2 * r m - 1 ≤ ‖phaseSum r θ‖ ∧ (1 / 2 < r m → phaseSum r θ ≠ 0) := by
  classical
  have hterm : ∀ j, ‖(r j : ℂ) * Complex.exp (Complex.I * (θ j : ℂ))‖ = r j := by
    intro j
    rw [norm_mul, norm_exp_I_mul, mul_one, Complex.norm_of_nonneg (hr0 j)]
  have hps : phaseSum r θ = (r m : ℂ) * Complex.exp (Complex.I * (θ m : ℂ)) +
      ∑ j ∈ Finset.univ.erase m, (r j : ℂ) * Complex.exp (Complex.I * (θ j : ℂ)) :=
    (Finset.add_sum_erase Finset.univ (fun j => (r j : ℂ) * Complex.exp (Complex.I * (θ j : ℂ)))
      (Finset.mem_univ m)).symm
  have hs : ∑ j ∈ Finset.univ.erase m, r j = 1 - r m := by
    rw [← hr1, ← Finset.add_sum_erase _ _ (Finset.mem_univ m)]
    ring
  have hrest : ‖∑ j ∈ Finset.univ.erase m, (r j : ℂ) * Complex.exp (Complex.I * (θ j : ℂ))‖ ≤ 1 - r m := by
    calc ‖∑ j ∈ Finset.univ.erase m, (r j : ℂ) * Complex.exp (Complex.I * (θ j : ℂ))‖
        ≤ ∑ j ∈ Finset.univ.erase m, ‖(r j : ℂ) * Complex.exp (Complex.I * (θ j : ℂ))‖ := norm_sum_le _ _
      _ = ∑ j ∈ Finset.univ.erase m, r j := Finset.sum_congr rfl (fun j _ => hterm j)
      _ = 1 - r m := hs
  have h1 : ‖(r m : ℂ) * Complex.exp (Complex.I * (θ m : ℂ))‖ ≤ ‖phaseSum r θ‖ +
      ‖∑ j ∈ Finset.univ.erase m, (r j : ℂ) * Complex.exp (Complex.I * (θ j : ℂ))‖ := by
    have h2 := norm_sub_le (phaseSum r θ)
      (∑ j ∈ Finset.univ.erase m, (r j : ℂ) * Complex.exp (Complex.I * (θ j : ℂ)))
    rwa [hps, add_sub_cancel_right, ← hps] at h2
  rw [hterm m] at h1
  have hlow : 2 * r m - 1 ≤ ‖phaseSum r θ‖ := by linarith
  refine ⟨hlow, fun hm h0 => ?_⟩
  rw [h0, norm_zero] at hlow
  linarith

/-- N16c (iii) (MATHEMATICS). In the setting of (i): if all θ_j are equal (one mode, or modes that a step turns
alike), |A| = 1. (The hypothesis r_j ≥ 0 is the document's; the proof does not use it.) -/
theorem N16c_iii {J : Type*} [Fintype J] (r θ : J → ℝ) (_hr0 : ∀ j, 0 ≤ r j) (hr1 : ∑ j, r j = 1)
    (hθ : ∀ j j', θ j = θ j') : ‖phaseSum r θ‖ = 1 := by
  rcases isEmpty_or_nonempty J with _ | ⟨⟨j₀⟩⟩
  · simp at hr1
  · have hps : phaseSum r θ = Complex.exp (Complex.I * (θ j₀ : ℂ)) * ∑ j, (r j : ℂ) := by
      unfold phaseSum
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl (fun j _ => ?_)
      rw [hθ j j₀]
      ring
    have hsum : (∑ j, (r j : ℂ)) = 1 := by exact_mod_cast hr1
    rw [hps, norm_mul, norm_exp_I_mul, one_mul, hsum, norm_one]

/-- N16c (iv) (MATHEMATICS). With two modes (a type with exactly the two members j₁ ≠ j₂) and r_1 = r_2 = 1/2,
A = 0 exactly when e^{i(θ_1 − θ_2)} = −1. -/
theorem N16c_iv {J : Type*} [Fintype J] (r θ : J → ℝ) (j₁ j₂ : J) (hne : j₁ ≠ j₂)
    (hall : ∀ j, j = j₁ ∨ j = j₂) (hhalf : ∀ j, r j = 1 / 2) :
    phaseSum r θ = 0 ↔ Complex.exp (Complex.I * ((θ j₁ - θ j₂ : ℝ) : ℂ)) = -1 := by
  classical
  have huniv : (Finset.univ : Finset J) = {j₁, j₂} := by
    ext j
    simpa using hall j
  have hps : phaseSum r θ = (1 / 2 : ℂ) *
      (Complex.exp (Complex.I * (θ j₁ : ℂ)) + Complex.exp (Complex.I * (θ j₂ : ℂ))) := by
    unfold phaseSum
    rw [huniv, Finset.sum_pair hne, hhalf j₁, hhalf j₂]
    push_cast
    ring
  have e2 : Complex.exp (Complex.I * (θ j₂ : ℂ)) ≠ 0 := Complex.exp_ne_zero _
  have hsub : Complex.exp (Complex.I * ((θ j₁ - θ j₂ : ℝ) : ℂ)) =
      Complex.exp (Complex.I * (θ j₁ : ℂ)) / Complex.exp (Complex.I * (θ j₂ : ℂ)) := by
    rw [← Complex.exp_sub]
    congr 1
    push_cast
    ring
  rw [hps, hsub, div_eq_iff e2]
  constructor
  · intro h
    linear_combination 2 * h
  · intro h
    linear_combination (1 / 2 : ℂ) * h

/-- N16d (MODEL PREMISE, registry 2.7). In the mathematics on file: each step s_k of N2c has |A_k(s_k)| ≤ η, the
pairing A_k being that of the packet before step k. -/
def NotInterfering {V : Type*} [NormedAddCommGroup V] (A : ℕ → Pairing V) (η : ℝ) (cfg : ℕ → V × ℝ) : Prop :=
  ∀ k, ‖A k (step cfg k)‖ ≤ η

/-- N16d: the premise is SUCC-OPT of N2d, as a statement on the sequence. -/
theorem N16d_eq_succOpt {V : Type*} [NormedAddCommGroup V] (A : ℕ → Pairing V) (η : ℝ) (cfg : ℕ → V × ℝ) :
    NotInterfering A η cfg ↔ SuccOpt A η cfg := Iff.rfl

/-! ## S18: one common move of places brings no parts apart -/

/-- N18a (MATHEMATICS). Let the parts a of one particle have places x_a (any number of parts, any index type ι), and
let a collapse move every part by one vector D. Then every difference x_a − x_b is unchanged. Stated for every
additive group V; every real vector space is one. -/
theorem N18a {ι V : Type*} [AddCommGroup V] (x : ι → V) (D : V) (a b : ι) :
    (x a + D) - (x b + D) = x a - x b := by
  abel

/-- N18a, its distances: for every norm (every normed group V), every distance between parts is unchanged. -/
theorem N18a_dist {ι V : Type*} [NormedAddCommGroup V] (x : ι → V) (D : V) (a b : ι) :
    dist (x a + D) (x b + D) = dist (x a) (x b) := by
  rw [dist_eq_norm, dist_eq_norm, N18a x D a b]

/-! ## S19, S20: per-space and per-dimension maps; separate maps; the joint outcome -/

/-- N19a. Blocks a of a type A, each a product of dimensions d ∈ D a with value sets X a d; a configuration gives
each block and each of its dimensions a value. -/
abbrev Cfg (A : Type*) (D : A → Type*) (X : (a : A) → D a → Type*) : Type _ := ∀ a, ∀ d : D a, X a d

/-- N19a (DEFINITION). A map C of configurations is per space when C(x)_a = c_a(x_a) for maps c_a. -/
def PerSpace {A : Type*} {D : A → Type*} {X : (a : A) → D a → Type*} (C : Cfg A D X → Cfg A D X) : Prop :=
  ∃ c : ∀ a, (∀ d : D a, X a d) → (∀ d : D a, X a d), ∀ x a, C x a = c a (x a)

/-- N19a (DEFINITION). A map C of configurations is per dimension when C(x)_{a,d} = c_{a,d}(x_{a,d}) for maps
c_{a,d}. -/
def PerDim {A : Type*} {D : A → Type*} {X : (a : A) → D a → Type*} (C : Cfg A D X → Cfg A D X) : Prop :=
  ∃ c : ∀ a (d : D a), X a d → X a d, ∀ x a d, C x a d = c a d (x a d)

/-- N19b (i) (MATHEMATICS). Every per-dimension map is a per-space map. -/
theorem N19b_i {A : Type*} {D : A → Type*} {X : (a : A) → D a → Type*} (C : Cfg A D X → Cfg A D X)
    (h : PerDim C) : PerSpace C := by
  obtain ⟨c, hc⟩ := h
  exact ⟨fun a xa d => c a d (xa d), fun x a => funext fun d => hc x a d⟩

/-- N19b (ii) (MATHEMATICS). Let every value set have at least one member, so that configurations exist. Then some
per-space map is not a per-dimension map exactly when some block a has two dimensions d ≠ d′ whose value sets each
have at least two members. The map built in the proof is an example; it is not the collapse's map. -/
theorem N19b_ii {A : Type*} {D : A → Type*} {X : (a : A) → D a → Type*} (hne : ∀ a (d : D a), Nonempty (X a d)) :
    (∃ C : Cfg A D X → Cfg A D X, PerSpace C ∧ ¬ PerDim C) ↔
      ∃ a, ∃ d d' : D a, d ≠ d' ∧ (∃ u u' : X a d, u ≠ u') ∧ (∃ v v' : X a d', v ≠ v') := by
  classical
  obtain ⟨base⟩ : Nonempty (Cfg A D X) := ⟨fun a d => Classical.choice (hne a d)⟩
  constructor
  · rintro ⟨C, ⟨c, hc⟩, hnot⟩
    by_contra hno
    apply hnot
    refine ⟨fun b e w => c b (Function.update (base b) e w) e, fun x b e => ?_⟩
    show C x b e = c b (Function.update (base b) e (x b e)) e
    rw [hc x b]
    by_cases hsub : ∃ w w' : X b e, w ≠ w'
    · have hother : ∀ e', e' ≠ e → ∀ w w' : X b e', w = w' := by
        intro e' he' w w'
        by_contra hww
        exact hno ⟨b, e, e', fun h => he' h.symm, hsub, w, w', hww⟩
      have hx : x b = Function.update (base b) e (x b e) := by
        funext e'
        by_cases he' : e' = e
        · subst he'
          rw [Function.update_self]
        · rw [Function.update_of_ne he']
          exact hother e' he' _ _
      rw [← hx]
    · by_contra hneq
      exact hsub ⟨_, _, hneq⟩
  · rintro ⟨a, d, d', hdd, ⟨u, u', huu⟩, ⟨v, v', hvv⟩⟩
    obtain ⟨ca, hca⟩ : ∃ ca : (∀ e : D a, X a e) → (∀ e : D a, X a e),
        ∀ y, ca y = Function.update y d (if y d' = v then u else u') := ⟨_, fun _ => rfl⟩
    obtain ⟨c, hcself⟩ : ∃ c : ∀ b, (∀ e : D b, X b e) → (∀ e : D b, X b e), c a = ca :=
      ⟨Function.update (fun _ => id) a ca, Function.update_self _ _ _⟩
    refine ⟨fun x b => c b (x b), ⟨c, fun x b => rfl⟩, ?_⟩
    rintro ⟨c', hc'⟩
    obtain ⟨x₁, h1⟩ : ∃ x₁ : Cfg A D X, x₁ a = Function.update (base a) d' v :=
      ⟨Function.update base a (Function.update (base a) d' v), Function.update_self _ _ _⟩
    obtain ⟨x₂, h2⟩ : ∃ x₂ : Cfg A D X, x₂ a = Function.update (base a) d' v' :=
      ⟨Function.update base a (Function.update (base a) d' v'), Function.update_self _ _ _⟩
    have hd1 : x₁ a d = base a d := by rw [h1, Function.update_of_ne hdd]
    have hd2 : x₂ a d = base a d := by rw [h2, Function.update_of_ne hdd]
    have hv1 : x₁ a d' = v := by rw [h1, Function.update_self]
    have hv2 : x₂ a d' = v' := by rw [h2, Function.update_self]
    have e1 : c a (x₁ a) d = c' a d (x₁ a d) := hc' x₁ a d
    have e2 : c a (x₂ a) d = c' a d (x₂ a d) := hc' x₂ a d
    have w1 : c a (x₁ a) d = u := by
      rw [hcself, hca, Function.update_self, hv1]
      exact ite_eq_left rfl
    have w2 : c a (x₂ a) d = u' := by
      rw [hcself, hca, Function.update_self, hv2]
      exact ite_eq_right (Ne.symm hvv)
    apply huu
    calc u = c a (x₁ a) d := w1.symm
      _ = c' a d (x₁ a d) := e1
      _ = c' a d (x₂ a d) := by rw [hd1, hd2]
      _ = c a (x₂ a) d := e2.symm
      _ = u' := w2

/-- N19c (MATHEMATICS, `some_map_iff_candidate`; OC X-4). Let Cand be any set of outcomes, and let a family of maps
contain, for each y ∈ Cand, a map that produces y at some input. Then the outcomes in Cand that maps of the family
produce are exactly Cand. (The statement says nothing of outcomes outside Cand.) -/
theorem N19c_general {Inp Outp : Type*} (Fam : Set (Inp → Outp)) (Cand : Set Outp)
    (hfam : ∀ y ∈ Cand, ∃ C ∈ Fam, ∃ x, C x = y) :
    {y | y ∈ Cand ∧ ∃ C ∈ Fam, ∃ x, C x = y} = Cand :=
  Set.ext fun y => ⟨fun h => h.1, fun h => ⟨h, hfam y h⟩⟩

/-- N19c, the two families. If the set of input configurations is not empty and every y ∈ Cand is a configuration,
the per-dimension maps and the per-space maps each contain, for each y ∈ Cand, the constant map with value y, so both
families meet the hypothesis and each produces every candidate. The constant maps are examples; none is the
collapse's map. (The hypothesis that inputs exist is the document's; the proof does not use it, since each candidate
is itself an input configuration.) -/
theorem N19c_families {A : Type*} {D : A → Type*} {X : (a : A) → D a → Type*}
    (_hne : Nonempty (Cfg A D X)) (Cand : Set (Cfg A D X)) :
    (∀ y ∈ Cand, PerDim (fun _ : Cfg A D X => y) ∧ PerSpace (fun _ : Cfg A D X => y)) ∧
      {y | y ∈ Cand ∧ ∃ C ∈ {C : Cfg A D X → Cfg A D X | PerDim C}, ∃ x, C x = y} = Cand ∧
      {y | y ∈ Cand ∧ ∃ C ∈ {C : Cfg A D X → Cfg A D X | PerSpace C}, ∃ x, C x = y} = Cand := by
  have hdim : ∀ y : Cfg A D X, PerDim (fun _ : Cfg A D X => y) :=
    fun y => ⟨fun a d _ => y a d, fun _ _ _ => rfl⟩
  refine ⟨fun y _ => ⟨hdim y, N19b_i _ (hdim y)⟩, ?_, ?_⟩
  · exact N19c_general _ Cand (fun y _ => ⟨fun _ => y, hdim y, y, rfl⟩)
  · exact N19c_general _ Cand (fun y _ => ⟨fun _ => y, N19b_i _ (hdim y), y, rfl⟩)

/-- N20a (MODEL PREMISE, SEPARATE; registry 2.5), by the type of N3a: component_i(T, o, z_i) depends on T, o and z_i
alone. What the type gives: the block i of the configuration after the event reads only the block i of the
configuration before it. -/
theorem N20a_separate {O F I : Type*} {W : I → Type*} (e : CollapseEvent O F I W) (z z' : Config F I W) (i : I)
    (h : z i = z' i) : e.after z i = e.after z' i := by
  show e.component i e.T e.label (z i) = e.component i e.T e.label (z' i)
  rw [h]

/-- N20b (MATHEMATICS), its first statement. Let T and the configuration z be fixed, and the maps comp. Under N20a
the outcome of block i is a function of the label o alone, and so is the joint outcome of the blocks: for every event
with time T and maps comp, the configuration after it on z is g applied to its label, with g = `afterLabel comp T z`.
The label is a variable, on which a probability may be given; the draw is not written, and nothing here selects a
label. The maps comp are arguments; none is given as the collapse's map. -/
theorem N20b_label {O F I : Type*} {W : I → Type*} (comp : Components O F I W) (T : ℝ) (z : Config F I W) :
    ∃ g : O → Config F I W, ∀ e : CollapseEvent O F I W, e.T = T → e.component = comp →
      e.after z = g e.label ∧ ∀ i, e.after z i = g e.label i := by
  refine ⟨afterLabel comp T z, fun e hT hc => ?_⟩
  have h : e.after z = afterLabel comp T z e.label := by
    subst hT hc
    rfl
  exact ⟨h, fun i => congrFun h i⟩

/-- N20b. The marginal P₁(y₁) = Σ_{y₂} P(y₁, y₂) of a probability on a finite set Y₁ × Y₂. -/
def marg₁ {Y₁ Y₂ : Type*} [Fintype Y₂] (P : Y₁ × Y₂ → ℝ) (y₁ : Y₁) : ℝ := ∑ y₂, P (y₁, y₂)

/-- N20b. The marginal P₂(y₂) = Σ_{y₁} P(y₁, y₂). -/
def marg₂ {Y₁ Y₂ : Type*} [Fintype Y₁] (P : Y₁ × Y₂ → ℝ) (y₂ : Y₂) : ℝ := ∑ y₁, P (y₁, y₂)

/-- N20b. Two independent separate draws with the probabilities P₁ and P₂ give (y₁, y₂) with probability
P₁(y₁)·P₂(y₂): the definition of independence. -/
def indepDraws {Y₁ Y₂ : Type*} [Fintype Y₁] [Fintype Y₂] (P : Y₁ × Y₂ → ℝ) (y : Y₁ × Y₂) : ℝ :=
  marg₁ P y.1 * marg₂ P y.2

/-- N20b (MATHEMATICS), its second statement. Let P be a probability on a finite set Y₁ × Y₂ of joint outcomes of two
blocks. Its marginals are probabilities, and so is the result of two independent separate draws with them; this is P
exactly when P(y₁, y₂) = P₁(y₁)·P₂(y₂) for every (y₁, y₂). -/
theorem N20b_indep {Y₁ Y₂ : Type*} [Fintype Y₁] [Fintype Y₂] (P : Y₁ × Y₂ → ℝ) (hP : IsProb P) :
    IsProb (marg₁ P) ∧ IsProb (marg₂ P) ∧ IsProb (indepDraws P) ∧
      (indepDraws P = P ↔ ∀ y₁ y₂, P (y₁, y₂) = marg₁ P y₁ * marg₂ P y₂) := by
  have h1 : IsProb (marg₁ P) := by
    refine ⟨fun y₁ => Finset.sum_nonneg (fun y₂ _ => hP.1 _), ?_⟩
    have e := hP.2
    rw [Fintype.sum_prod_type] at e
    exact e
  have h2 : IsProb (marg₂ P) := by
    refine ⟨fun y₂ => Finset.sum_nonneg (fun y₁ _ => hP.1 _), ?_⟩
    have e := hP.2
    rw [Fintype.sum_prod_type_right] at e
    exact e
  refine ⟨h1, h2, ⟨fun y => mul_nonneg (h1.1 y.1) (h2.1 y.2), ?_⟩, ?_⟩
  · show ∑ y : Y₁ × Y₂, marg₁ P y.1 * marg₂ P y.2 = 1
    rw [Fintype.sum_prod_type]
    simp only [← Finset.mul_sum, ← Finset.sum_mul, h1.2, h2.2, one_mul]
  · constructor
    · intro h y₁ y₂
      exact (congrFun h (y₁, y₂)).symm
    · intro h
      funext y
      exact (h y.1 y.2).symm

/-- N20b (MATHEMATICS), the class where they differ. If Y₁ = Y₂ = Y and P is 0 off the pairs (y, y) and positive at
two of them, (y, y) and (y′, y′) with y ≠ y′, independent separate draws differ from P: P(y, y′) = 0, while
P₁(y)·P₂(y′) ≥ P(y, y)·P(y′, y′) > 0. -/
theorem N20b_differ {Y : Type*} [Fintype Y] (P : Y × Y → ℝ) (hP : IsProb P)
    (hdiag : ∀ y₁ y₂, y₁ ≠ y₂ → P (y₁, y₂) = 0) (y y' : Y) (hyy : y ≠ y') (hy : 0 < P (y, y))
    (hy' : 0 < P (y', y')) :
    P (y, y') = 0 ∧ P (y, y) * P (y', y') ≤ marg₁ P y * marg₂ P y' ∧ 0 < P (y, y) * P (y', y') ∧
      indepDraws P ≠ P := by
  have h1 : P (y, y) ≤ marg₁ P y :=
    Finset.single_le_sum (f := fun y₂ => P (y, y₂)) (fun _ _ => hP.1 _) (Finset.mem_univ y)
  have h2 : P (y', y') ≤ marg₂ P y' :=
    Finset.single_le_sum (f := fun y₁ => P (y₁, y')) (fun _ _ => hP.1 _) (Finset.mem_univ y')
  have hle : P (y, y) * P (y', y') ≤ marg₁ P y * marg₂ P y' := mul_le_mul h1 h2 hy'.le (hy.le.trans h1)
  have hpos : 0 < P (y, y) * P (y', y') := mul_pos hy hy'
  refine ⟨hdiag y y' hyy, hle, hpos, fun h => ?_⟩
  have e : marg₁ P y * marg₂ P y' = 0 := (congrFun h (y, y')).trans (hdiag y y' hyy)
  linarith

/-! ## S21: the ratio test -/

/-- N21b (MATHEMATICS, the ratio test; 9.4 lines 390 to 392). Let a wave have the masks m and shares p fixed (two
second forms Sm, Sp with the same m and p), with positive factors v⁻ (Sm.w) before and v⁺ (Sp.w) after a collapse
elsewhere, and Z^± > 0. Then: for every occupied passing option i (m_i = 1, p_i > 0),
P⁺_i/P⁻_i = (v⁺_i/v⁻_i)·(Z⁻/Z⁺); P⁺_i = P⁻_i for every such i exactly when v⁺_i/v⁻_i is one number ρ for all of them;
with one occupied passing option this always holds; and, the closing sentence, a collapse changes the odds of the
second form (some P⁺_o ≠ P⁻_o) exactly when the ratios v⁺_i/v⁻_i are not all equal over the occupied passing
options. -/
theorem N21b {O : Type*} [Fintype O] (Sm Sp : SecondForm O) (hm : Sp.m = Sm.m) (hp : Sp.p = Sm.p)
    (hZm : 0 < Sm.Z) (hZp : 0 < Sp.Z) :
    (∀ i, Sm.m i = 1 → 0 < Sm.p i →
      Sp.odds2 hZp i / Sm.odds2 hZm i = (Sp.w i / Sm.w i) * (Sm.Z / Sp.Z)) ∧
    ((∀ i, Sm.m i = 1 → 0 < Sm.p i → Sp.odds2 hZp i = Sm.odds2 hZm i) ↔
      ∃ ρ : ℝ, ∀ i, Sm.m i = 1 → 0 < Sm.p i → Sp.w i / Sm.w i = ρ) ∧
    ((∀ i j, Sm.m i = 1 → 0 < Sm.p i → Sm.m j = 1 → 0 < Sm.p j → i = j) →
      ∀ i, Sm.m i = 1 → 0 < Sm.p i → Sp.odds2 hZp i = Sm.odds2 hZm i) ∧
    ((∃ i, Sp.odds2 hZp i ≠ Sm.odds2 hZm i) ↔
      ∃ i j, Sm.m i = 1 ∧ 0 < Sm.p i ∧ Sm.m j = 1 ∧ 0 < Sm.p j ∧ Sp.w i / Sm.w i ≠ Sp.w j / Sm.w j) := by
  have eM : ∀ i, Sm.m i = 1 → Sm.odds2 hZm i = Sm.p i * Sm.w i / Sm.Z := fun i h => Sm.odds2_occ hZm i h
  have eP : ∀ i, Sm.m i = 1 → Sp.odds2 hZp i = Sm.p i * Sp.w i / Sp.Z := by
    intro i h
    rw [Sp.odds2_occ hZp i (by rw [hm]; exact h), hp]
  have e0 : ∀ i, ¬ (Sm.m i = 1 ∧ 0 < Sm.p i) → Sp.odds2 hZp i = 0 ∧ Sm.odds2 hZm i = 0 := by
    intro i h
    refine ⟨Sp.odds2_not_occ hZp i ?_, Sm.odds2_not_occ hZm i h⟩
    rw [hm, hp]
    exact h
  have key : ∀ i, Sm.m i = 1 → 0 < Sm.p i →
      (Sp.odds2 hZp i = Sm.odds2 hZm i ↔ Sp.w i / Sm.w i = Sp.Z / Sm.Z) := by
    intro i hmi hpi
    rw [eP i hmi, eM i hmi, div_eq_div_iff hZp.ne' hZm.ne', div_eq_div_iff (Sm.w_pos i).ne' hZm.ne']
    constructor
    · intro h
      have h' : Sm.p i * (Sp.w i * Sm.Z) = Sm.p i * (Sp.Z * Sm.w i) := by linear_combination h
      exact mul_left_cancel₀ hpi.ne' h'
    · intro h
      linear_combination Sm.p i * h
  have hZrel : ∀ ρ : ℝ, (∀ i, Sm.m i = 1 → 0 < Sm.p i → Sp.w i / Sm.w i = ρ) → Sp.Z = ρ * Sm.Z := by
    intro ρ hρ
    unfold SecondForm.Z
    rw [Finset.mul_sum]
    refine Finset.sum_congr rfl (fun i _ => ?_)
    rw [hm, hp]
    by_cases h : Sm.m i = 1 ∧ 0 < Sm.p i
    · have hw : Sp.w i = ρ * Sm.w i := (div_eq_iff (Sm.w_pos i).ne').1 (hρ i h.1 h.2)
      rw [hw]
      ring
    · rw [Sm.mp_eq_zero i h]
      ring
  have hb : (∀ i, Sm.m i = 1 → 0 < Sm.p i → Sp.odds2 hZp i = Sm.odds2 hZm i) ↔
      ∃ ρ : ℝ, ∀ i, Sm.m i = 1 → 0 < Sm.p i → Sp.w i / Sm.w i = ρ := by
    constructor
    · intro h
      exact ⟨Sp.Z / Sm.Z, fun i hmi hpi => (key i hmi hpi).1 (h i hmi hpi)⟩
    · rintro ⟨ρ, hρ⟩ i hmi hpi
      rw [key i hmi hpi, hZrel ρ hρ, hρ i hmi hpi, mul_div_assoc, div_self hZm.ne', mul_one]
  have hc : (∀ i j, Sm.m i = 1 → 0 < Sm.p i → Sm.m j = 1 → 0 < Sm.p j → i = j) →
      ∀ i, Sm.m i = 1 → 0 < Sm.p i → Sp.odds2 hZp i = Sm.odds2 hZm i := by
    intro hone i hmi hpi
    exact hb.2 ⟨Sp.w i / Sm.w i, fun j hmj hpj => by rw [hone j i hmj hpj hmi hpi]⟩ i hmi hpi
  have hd : (∃ i, Sp.odds2 hZp i ≠ Sm.odds2 hZm i) ↔
      ∃ i j, Sm.m i = 1 ∧ 0 < Sm.p i ∧ Sm.m j = 1 ∧ 0 < Sm.p j ∧ Sp.w i / Sm.w i ≠ Sp.w j / Sm.w j := by
    constructor
    · rintro ⟨i, hi⟩
      by_cases hocc : Sm.m i = 1 ∧ 0 < Sm.p i
      · by_contra hno
        apply hi
        refine hb.2 ⟨Sp.w i / Sm.w i, fun j hmj hpj => ?_⟩ i hocc.1 hocc.2
        by_contra hne
        exact hno ⟨j, i, hmj, hpj, hocc.1, hocc.2, hne⟩
      · exact absurd (by rw [(e0 i hocc).1, (e0 i hocc).2]) hi
    · rintro ⟨i, j, hmi, hpi, hmj, hpj, hne⟩
      by_contra hno
      have hall : ∀ k, Sm.m k = 1 → 0 < Sm.p k → Sp.odds2 hZp k = Sm.odds2 hZm k := by
        intro k _ _
        by_contra hk
        exact hno ⟨k, hk⟩
      obtain ⟨ρ, hρ⟩ := hb.1 hall
      exact hne (by rw [hρ i hmi hpi, hρ j hmj hpj])
  refine ⟨fun i hmi hpi => ?_, hb, hc, hd⟩
  rw [eP i hmi, eM i hmi, div_div_eq_mul_div]
  have hpinv : Sm.p i * (Sm.p i)⁻¹ = 1 := mul_inv_cancel₀ hpi.ne'
  linear_combination (Sp.w i * (Sm.w i)⁻¹ * Sm.Z * (Sp.Z)⁻¹) * hpinv

/-! ## S22: totals and rolls -/

/-- N22a (DEFINITION). For modes j of a finite set J, the readings q_j of a conserved quantity and a coefficient
vector b on J: wtotal(q, b) = Σ_j q_j |b_j|². -/
def wtotal {J : Type*} [Fintype J] (q : J → ℝ) (b : J → ℂ) : ℝ := ∑ j, q j * ‖b j‖ ^ 2

/-- N22a (DEFINITION). A roll from b, with a test passes on the modes: an outcome c with Σ_j |c_j|² = 1, every |c_j|²
∈ {0, 1}, and c_j ≠ 0 only where passes(j) and b_j ≠ 0. -/
def Roll {J : Type*} [Fintype J] (passes : J → Bool) (b c : J → ℂ) : Prop :=
  ∑ j, ‖c j‖ ^ 2 = 1 ∧ (∀ j, ‖c j‖ ^ 2 = 0 ∨ ‖c j‖ ^ 2 = 1) ∧ ∀ j, c j ≠ 0 → passes j = true ∧ b j ≠ 0

open Classical in
/-- N22c. The unit vector e_j: 1 at j, 0 elsewhere. -/
def unitVec {J : Type*} (j : J) : J → ℂ := fun k => if k = j then 1 else 0

theorem unitVec_self {J : Type*} (j : J) : unitVec j j = 1 := ite_eq_left rfl

theorem unitVec_ne {J : Type*} {j k : J} (h : k ≠ j) : unitVec j k = 0 := ite_eq_right h

/-- N22c: Σ_k |e_j(k)|² = 1. -/
theorem unitVec_normSq_sum {J : Type*} [Fintype J] (j : J) : ∑ k, ‖unitVec j k‖ ^ 2 = 1 := by
  have h : ∀ k, k ≠ j → ‖unitVec j k‖ ^ 2 = 0 := by
    intro k hk
    rw [unitVec_ne hk, norm_zero]
    ring
  rw [Fintype.sum_eq_single j h, unitVec_self, norm_one, one_pow]

/-- N22c: wtotal(q, e_j) = q_j. -/
theorem wtotal_unitVec {J : Type*} [Fintype J] (q : J → ℝ) (j : J) : wtotal q (unitVec j) = q j := by
  have h : ∀ k, k ≠ j → q k * ‖unitVec j k‖ ^ 2 = 0 := by
    intro k hk
    rw [unitVec_ne hk, norm_zero]
    ring
  unfold wtotal
  rw [Fintype.sum_eq_single j h, unitVec_self, norm_one]
  ring

/-- N22c: e_j is a roll from b when passes(j) and b_j ≠ 0. -/
theorem unitVec_roll {J : Type*} [Fintype J] (passes : J → Bool) (b : J → ℂ) (j : J) (hp : passes j = true)
    (hb : b j ≠ 0) : Roll passes b (unitVec j) := by
  refine ⟨unitVec_normSq_sum j, fun k => ?_, fun k hk => ?_⟩
  · by_cases h : k = j
    · right
      rw [h, unitVec_self, norm_one, one_pow]
    · left
      rw [unitVec_ne h, norm_zero]
      ring
  · by_cases h : k = j
    · rw [h]
      exact ⟨hp, hb⟩
    · exact absurd (unitVec_ne h) hk

/-- N22d, the step of its proof: a roll's shares are 0 or 1 and add to 1, so exactly one is 1, at a mode k that
passes and has b_k ≠ 0, and every other entry is 0. -/
theorem roll_single {J : Type*} [Fintype J] {passes : J → Bool} {b c : J → ℂ} (h : Roll passes b c) :
    ∃ k, passes k = true ∧ b k ≠ 0 ∧ ‖c k‖ ^ 2 = 1 ∧ ∀ k', k' ≠ k → c k' = 0 := by
  classical
  obtain ⟨hsum, h01, hsupp⟩ := h
  obtain ⟨k, hk⟩ : ∃ k, ‖c k‖ ^ 2 = 1 := by
    by_contra hno
    have h0 : ∀ j, ‖c j‖ ^ 2 = 0 := fun j => (h01 j).resolve_right (fun h1 => hno ⟨j, h1⟩)
    rw [Finset.sum_eq_zero (fun j _ => h0 j)] at hsum
    exact zero_ne_one hsum
  have hck : c k ≠ 0 := by
    intro h0
    rw [h0, norm_zero, zero_pow two_ne_zero] at hk
    exact zero_ne_one hk
  obtain ⟨hpk, hbk⟩ := hsupp k hck
  have hsplit : ‖c k‖ ^ 2 + ∑ j ∈ Finset.univ.erase k, ‖c j‖ ^ 2 = ∑ j, ‖c j‖ ^ 2 :=
    Finset.add_sum_erase Finset.univ (fun j => ‖c j‖ ^ 2) (Finset.mem_univ k)
  have hrest : ∑ j ∈ Finset.univ.erase k, ‖c j‖ ^ 2 = 0 := by linarith
  refine ⟨k, hpk, hbk, hk, fun k' hk' => ?_⟩
  have h1 := (Finset.sum_eq_zero_iff_of_nonneg (fun j _ => sq_nonneg ‖c j‖)).1 hrest k'
    (Finset.mem_erase.2 ⟨hk', Finset.mem_univ k'⟩)
  exact norm_eq_zero.1 ((pow_eq_zero_iff two_ne_zero).1 h1)

/-- N22d, a step of its proof: the total of a roll is the reading at its one mode. -/
theorem wtotal_roll {J : Type*} [Fintype J] {passes : J → Bool} {b c : J → ℂ} (h : Roll passes b c)
    (q : J → ℝ) : ∃ k, passes k = true ∧ b k ≠ 0 ∧ wtotal q c = q k := by
  obtain ⟨k, hpk, hbk, hk, hz⟩ := roll_single h
  refine ⟨k, hpk, hbk, ?_⟩
  have h0 : ∀ j, j ≠ k → q j * ‖c j‖ ^ 2 = 0 := by
    intro j hj
    rw [hz j hj, norm_zero]
    ring
  unfold wtotal
  rw [Fintype.sum_eq_single k h0, hk, mul_one]

/-- N22b (MODEL PREMISE, A3 at the collapse), a structure of its two premises, at the input b, for a relation Occurs
(which outcomes c occur from b; given, never computed) and a set Cons of readings of conserved quantities.
Conservation: every outcome c that occurs from b, c a vector on J with Σ_j |c_j|² = 1, has
wtotal(q, c) = wtotal(q, b) for every conserved q. ROLLS-OCCUR at b: every roll from b occurs. -/
structure A3AtCollapse {J : Type*} [Fintype J] (passes : J → Bool) (Occurs : (J → ℂ) → (J → ℂ) → Prop)
    (Cons : Set (J → ℝ)) (b : J → ℂ) : Prop where
  /-- conservation at the collapse -/
  conservation : ∀ q ∈ Cons, ∀ c, Occurs b c → ∑ j, ‖c j‖ ^ 2 = 1 → wtotal q c = wtotal q b
  /-- ROLLS-OCCUR at b -/
  rolls_occur : ∀ c, Roll passes b c → Occurs b c

/-- N22c (MATHEMATICS, the face condition; `face_condition_of_conservation`). Under N22b with ROLLS-OCCUR at b: for
every conserved q and every j with passes(j) and b_j ≠ 0, q_j = wtotal(q, b). Hence every passing occupied mode
carries the same reading of every conserved q (`faces_agree_of_conservation`). -/
theorem N22c {J : Type*} [Fintype J] (passes : J → Bool) (Occurs : (J → ℂ) → (J → ℂ) → Prop)
    (Cons : Set (J → ℝ)) (b : J → ℂ) (hA : A3AtCollapse passes Occurs Cons b) :
    (∀ q ∈ Cons, ∀ j, passes j = true → b j ≠ 0 → q j = wtotal q b) ∧
      ∀ q ∈ Cons, ∀ j l, passes j = true → b j ≠ 0 → passes l = true → b l ≠ 0 → q j = q l := by
  have h1 : ∀ q ∈ Cons, ∀ j, passes j = true → b j ≠ 0 → q j = wtotal q b := by
    intro q hq j hp hb
    have hroll := unitVec_roll passes b j hp hb
    have e := hA.conservation q hq (unitVec j) (hA.rolls_occur _ hroll) hroll.1
    rw [wtotal_unitVec] at e
    exact e
  exact ⟨h1, fun q hq j l hpj hbj hpl hbl => by rw [h1 q hq j hpj hbj, h1 q hq l hpl hbl]⟩

/-- N22d (MATHEMATICS, the dice premises do not give keeping; `dice_does_not_imply_keeps`). For an input b and a
quantity q, every roll from b keeps wtotal(q, ·) exactly when q_j = wtotal(q, b) at every passing mode j with
b_j ≠ 0; so, without N22b, keeping q at b fails exactly when some passing mode j with b_j ≠ 0 has
q_j ≠ wtotal(q, b). -/
theorem N22d {J : Type*} [Fintype J] (passes : J → Bool) (b : J → ℂ) (q : J → ℝ) :
    ((∀ c, Roll passes b c → wtotal q c = wtotal q b) ↔
      ∀ j, passes j = true → b j ≠ 0 → q j = wtotal q b) ∧
    ((¬ ∀ c, Roll passes b c → wtotal q c = wtotal q b) ↔
      ∃ j, passes j = true ∧ b j ≠ 0 ∧ q j ≠ wtotal q b) := by
  have hiff : (∀ c, Roll passes b c → wtotal q c = wtotal q b) ↔
      ∀ j, passes j = true → b j ≠ 0 → q j = wtotal q b := by
    constructor
    · intro h j hp hb
      have e := h (unitVec j) (unitVec_roll passes b j hp hb)
      rwa [wtotal_unitVec] at e
    · intro h c hc
      obtain ⟨k, hpk, hbk, hk⟩ := wtotal_roll hc q
      rw [hk]
      exact h k hpk hbk
  refine ⟨hiff, ?_⟩
  rw [hiff]
  constructor
  · intro h
    by_contra hno
    apply h
    intro j hp hb
    by_contra hne
    exact hno ⟨j, hp, hb, hne⟩
  · rintro ⟨j, hp, hb, hne⟩ h
    exact hne (h j hp hb)

/-- N22d, its example class: this happens whenever two passing modes j ≠ l carry all of b's action
(Σ_k |b_k|² = 1, b_k = 0 at every other mode), both with b_j ≠ 0, and have different readings. -/
theorem N22d_two {J : Type*} [Fintype J] (passes : J → Bool) (b : J → ℂ) (q : J → ℝ)
    (hb1 : ∑ k, ‖b k‖ ^ 2 = 1) (j l : J) (hjl : j ≠ l) (hpj : passes j = true) (_hpl : passes l = true)
    (hbj : b j ≠ 0) (hbl : b l ≠ 0) (hall : ∀ k, k ≠ j ∧ k ≠ l → b k = 0) (hq : q j ≠ q l) :
    q j ≠ wtotal q b ∧ ∃ c, Roll passes b c ∧ wtotal q c ≠ wtotal q b := by
  have hz : ∀ k, k ≠ j ∧ k ≠ l → ‖b k‖ ^ 2 = 0 := by
    intro k hk
    rw [hall k hk, norm_zero]
    ring
  have hz' : ∀ k, k ≠ j ∧ k ≠ l → q k * ‖b k‖ ^ 2 = 0 := by
    intro k hk
    rw [hz k hk, mul_zero]
  have hs : ‖b j‖ ^ 2 + ‖b l‖ ^ 2 = 1 := by
    rw [Fintype.sum_eq_add j l hjl hz] at hb1
    exact hb1
  have hw : wtotal q b = q j * ‖b j‖ ^ 2 + q l * ‖b l‖ ^ 2 := by
    unfold wtotal
    exact Fintype.sum_eq_add j l hjl hz'
  have hdl : 0 < ‖b l‖ ^ 2 := pow_pos (norm_pos_iff.2 hbl) 2
  have hne : q j ≠ wtotal q b := by
    intro h
    apply hq
    rw [hw] at h
    have h2 : (q j - q l) * ‖b l‖ ^ 2 = 0 := by linear_combination h + q j * hs
    have h3 := (mul_eq_zero.1 h2).resolve_right hdl.ne'
    linarith
  exact ⟨hne, unitVec j, unitVec_roll passes b j hpj hbj, by rw [wtotal_unitVec]; exact hne⟩

/-- N22e (MATHEMATICS, a whole input needs no premise N22b; `dice_keeps_on_whole`). If b has exactly one nonzero
entry, at a passing j, and Σ_k |b_k|² = 1 (N22a's setting), every roll from b is e^{iφ}·e_j for a real φ, and it keeps
every total. -/
theorem N22e {J : Type*} [Fintype J] (passes : J → Bool) (b : J → ℂ) (j : J) (_hp : passes j = true)
    (_hbj : b j ≠ 0) (hb0 : ∀ k, k ≠ j → b k = 0) (hb1 : ∑ k, ‖b k‖ ^ 2 = 1) (c : J → ℂ)
    (hc : Roll passes b c) :
    (∃ φ : ℝ, c = fun k => Complex.exp (Complex.I * (φ : ℂ)) * unitVec j k) ∧
      ∀ q, wtotal q c = wtotal q b := by
  obtain ⟨k, _, hbk, hk, hz⟩ := roll_single hc
  have hkj : k = j := by
    by_contra h
    exact hbk (hb0 k h)
  rw [hkj] at hk hz
  have hn : ‖c j‖ = 1 := (pow_eq_one_iff_of_nonneg (norm_nonneg _) two_ne_zero).1 hk
  have hbn : ‖b j‖ ^ 2 = 1 := by
    have hz' : ∀ i, i ≠ j → ‖b i‖ ^ 2 = 0 := by
      intro i hi
      rw [hb0 i hi, norm_zero]
      ring
    rw [Fintype.sum_eq_single j hz'] at hb1
    exact hb1
  refine ⟨⟨Complex.arg (c j), funext fun i => ?_⟩, fun q => ?_⟩
  · by_cases hi : i = j
    · rw [hi, unitVec_self, mul_one, mul_comm]
      have e := Complex.norm_mul_exp_arg_mul_I (c j)
      rw [hn, Complex.ofReal_one, one_mul] at e
      exact e.symm
    · rw [unitVec_ne hi, mul_zero]
      exact hz i hi
  · have h1 : ∀ i, i ≠ j → q i * ‖c i‖ ^ 2 = 0 := by
      intro i hi
      rw [hz i hi, norm_zero]
      ring
    have h2 : ∀ i, i ≠ j → q i * ‖b i‖ ^ 2 = 0 := by
      intro i hi
      rw [hb0 i hi, norm_zero]
      ring
    unfold wtotal
    rw [Fintype.sum_eq_single j h1, Fintype.sum_eq_single j h2, hk, hbn]

/-! ## S23: what three of the outcome forms keep -/

/-- N23b (i). The form phaseMap (OC COL-16), b_j ↦ e^{iθ_j}·b_j with real θ_j: an outcome form on file, given as an
example; which form is the collapse's is NOT FIXED (N23a). -/
def phaseMap {J : Type*} (θ : J → ℝ) (b : J → ℂ) : J → ℂ := fun j => Complex.exp (Complex.I * (θ j : ℂ)) * b j

/-- N23b (i) (MATHEMATICS). phaseMap keeps every |b_j|²: it empties no occupied mode and keeps every total
wtotal(q, ·) of a b with Σ_j |b_j|² = 1. (The proof of the totals does not use Σ_j |b_j|² = 1.) -/
theorem N23b_i {J : Type*} [Fintype J] (θ : J → ℝ) (b : J → ℂ) :
    (∀ j, ‖phaseMap θ b j‖ ^ 2 = ‖b j‖ ^ 2) ∧ (∀ j, b j ≠ 0 → phaseMap θ b j ≠ 0) ∧
      (∑ j, ‖b j‖ ^ 2 = 1 → ∀ q, wtotal q (phaseMap θ b) = wtotal q b) := by
  have hn : ∀ j, ‖phaseMap θ b j‖ ^ 2 = ‖b j‖ ^ 2 := by
    intro j
    show ‖Complex.exp (Complex.I * (θ j : ℂ)) * b j‖ ^ 2 = _
    rw [norm_mul, norm_exp_I_mul, one_mul]
  refine ⟨hn, fun j hj h0 => ?_, fun _ q => ?_⟩
  · have e := hn j
    rw [h0, norm_zero, zero_pow two_ne_zero] at e
    exact hj (norm_eq_zero.1 ((pow_eq_zero_iff two_ne_zero).1 e.symm))
  · unfold wtotal
    exact Finset.sum_congr rfl (fun j _ => by rw [hn j])

section CentreShift

open MeasureTheory

/-- N23b (ii). The form centreShift (OC COL-16), ψ′(y) = e^{iϑ(y)}·ψ(y − D): an outcome form on file, given as an
example; which form is the collapse's is NOT FIXED (N23a). -/
def centreShift {E : Type*} [AddGroup E] (ϑ : E → ℝ) (D : E) (ψ : E → ℂ) : E → ℂ :=
  fun y => Complex.exp (Complex.I * (ϑ y : ℂ)) * ψ (y - D)

/-- N23b (ii). The centre ∫ y |ψ(y)|² dy / ∫ |ψ|², the integrals taken with the measure μ. -/
def waveCentre {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [MeasurableSpace E] (μ : Measure E)
    (ψ : E → ℂ) : E :=
  (∫ y, ‖ψ y‖ ^ 2 ∂μ)⁻¹ • ∫ y, ‖ψ y‖ ^ 2 • y ∂μ

/-- N23b (ii) (MATHEMATICS). For a square-integrable ψ (`MemLp ψ 2 μ`) with ∫|ψ|² > 0, any D and a measurable real
ϑ: ∫|ψ′|² = ∫|ψ|²; and when y ↦ |ψ(y)|²·y is integrable (on ℝ³: when ∫|y||ψ(y)|² dy is finite), the centre of ψ′ is
the centre of ψ plus D. Stated for every complete real normed space E with a measure μ invariant under translation;
ℝ³ with the Lebesgue measure is one. (The hypothesis that ϑ is measurable is the document's; the proof does not use
it.) -/
theorem N23b_ii {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E] [MeasurableSpace E]
    [MeasurableAdd E] (μ : Measure E) [μ.IsAddRightInvariant] (ψ : E → ℂ) (hψ : MemLp ψ 2 μ)
    (hpos : 0 < ∫ y, ‖ψ y‖ ^ 2 ∂μ) (D : E) (ϑ : E → ℝ) (_hϑ : Measurable ϑ) :
    ∫ y, ‖centreShift ϑ D ψ y‖ ^ 2 ∂μ = ∫ y, ‖ψ y‖ ^ 2 ∂μ ∧
      (Integrable (fun y => ‖ψ y‖ ^ 2 • y) μ →
        waveCentre μ (centreShift ϑ D ψ) = waveCentre μ ψ + D) := by
  have hpt : ∀ y, ‖centreShift ϑ D ψ y‖ ^ 2 = ‖ψ (y - D)‖ ^ 2 := by
    intro y
    show ‖Complex.exp (Complex.I * (ϑ y : ℂ)) * ψ (y - D)‖ ^ 2 = _
    rw [norm_mul, norm_exp_I_mul, one_mul]
  have hN : ∫ y, ‖centreShift ϑ D ψ y‖ ^ 2 ∂μ = ∫ y, ‖ψ y‖ ^ 2 ∂μ := by
    have e : (fun y => ‖centreShift ϑ D ψ y‖ ^ 2) = fun y => ‖ψ (y - D)‖ ^ 2 := funext hpt
    rw [e]
    exact integral_sub_right_eq_self (μ := μ) (fun u => ‖ψ u‖ ^ 2) D
  refine ⟨hN, fun hM => ?_⟩
  have hsq : Integrable (fun y => ‖ψ y‖ ^ 2) μ :=
    (memLp_two_iff_integrable_sq_norm hψ.aestronglyMeasurable).1 hψ
  have e1 : ∫ y, ‖centreShift ϑ D ψ y‖ ^ 2 • y ∂μ = ∫ y, ‖ψ (y - D)‖ ^ 2 • (y - D + D) ∂μ := by
    congr 1
    funext y
    rw [hpt, sub_add_cancel]
  have e2 : ∫ y, ‖ψ (y - D)‖ ^ 2 • (y - D + D) ∂μ = ∫ u, ‖ψ u‖ ^ 2 • (u + D) ∂μ :=
    integral_sub_right_eq_self (μ := μ) (fun u => ‖ψ u‖ ^ 2 • (u + D)) D
  have e3 : ∫ u, ‖ψ u‖ ^ 2 • (u + D) ∂μ = ∫ u, ‖ψ u‖ ^ 2 • u ∂μ + (∫ u, ‖ψ u‖ ^ 2 ∂μ) • D := by
    have e4 : (fun u => ‖ψ u‖ ^ 2 • (u + D)) = fun u => ‖ψ u‖ ^ 2 • u + ‖ψ u‖ ^ 2 • D :=
      funext fun u => smul_add _ _ _
    rw [e4, integral_add hM (hsq.smul_const D), integral_smul_const]
  unfold waveCentre
  rw [hN, e1, e2, e3, smul_add, smul_smul, inv_mul_cancel₀ hpos.ne', one_smul]

end CentreShift

/-- N23b (iii) (MATHEMATICS). A roll (N22a) from an input with two or more passing occupied modes empties every
occupied mode but one. (The hypothesis of two such modes is the document's; the proof does not use it.) -/
theorem N23b_iii {J : Type*} [Fintype J] (passes : J → Bool) (b c : J → ℂ) (hc : Roll passes b c)
    (_htwo : ∃ j l, j ≠ l ∧ passes j = true ∧ b j ≠ 0 ∧ passes l = true ∧ b l ≠ 0) :
    ∃ k, b k ≠ 0 ∧ c k ≠ 0 ∧ ∀ j, b j ≠ 0 → j ≠ k → c j = 0 := by
  obtain ⟨k, _, hbk, hk, hz⟩ := roll_single hc
  refine ⟨k, hbk, fun h0 => ?_, fun j _ hj => hz j hj⟩
  rw [h0, norm_zero, zero_pow two_ne_zero] at hk
  exact zero_ne_one hk

/-! ## S24, S25: first passage; a next step -/

/-- N24a (DEFINITION, first passage; OC COL-22). Opportunities k = 1, 2, …; p_k (`p k`) the split chance at
opportunity k for a parent that reached it whole; S_0 = 1 and S_n = ∏_{k=1}^{n} (1 − p_k), the fraction still whole
after n opportunities. It is P(N > n), N the opportunity of the first split. -/
def wholeAfter (p : ℕ → ℝ) (n : ℕ) : ℝ := ∏ k ∈ Finset.range n, (1 - p (k + 1))

/-- N24b. P(N = n) = S_{n−1} − S_n for n ≥ 1, and 0 for n = 0. -/
def splitAt (p : ℕ → ℝ) (n : ℕ) : ℝ := wholeAfter p (n - 1) - wholeAfter p n

/-- N24b (i) (MATHEMATICS). S_n = 1 for every n exactly when p_k = 0 for every k ≥ 1. (Stated for every real p_k:
the proof does not use p_k ∈ [0, 1].) -/
theorem N24b_i (p : ℕ → ℝ) : (∀ n, wholeAfter p n = 1) ↔ ∀ k, 1 ≤ k → p k = 0 := by
  constructor
  · intro h k hk
    obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by omega⟩
    have e := h (m + 1)
    have e' := h m
    unfold wholeAfter at e e'
    rw [Finset.prod_range_succ, e', one_mul] at e
    linarith
  · intro h n
    unfold wholeAfter
    exact Finset.prod_eq_one (fun k _ => by rw [h (k + 1) (by omega), sub_zero])

/-- N24b (ii) (MATHEMATICS). If p_k = p ∈ (0, 1] for every k ≥ 1: P(N > n) = (1 − p)^n; N is finite with
probability 1 (the P(N = n) add to 1); and the mean of N, Σ_n n·P(N = n), is 1/p. Finite sums and series of real
numbers only. -/
theorem N24b_ii (pk : ℕ → ℝ) (p : ℝ) (hp0 : 0 < p) (hp1 : p ≤ 1) (hconst : ∀ k, 1 ≤ k → pk k = p) :
    (∀ n, wholeAfter pk n = (1 - p) ^ n) ∧ HasSum (splitAt pk) 1 ∧
      HasSum (fun n : ℕ => (n : ℝ) * splitAt pk n) (1 / p) := by
  have hw : ∀ n, wholeAfter pk n = (1 - p) ^ n := by
    intro n
    have hc : ∀ k ∈ Finset.range n, (1 - pk (k + 1)) = 1 - p := fun k _ => by
      rw [hconst (k + 1) (by omega)]
    unfold wholeAfter
    rw [Finset.prod_congr rfl hc, Finset.prod_const, Finset.card_range]
  have hq0 : 0 ≤ 1 - p := by linarith
  have hq1 : 1 - p < 1 := by linarith
  have hs0 : splitAt pk 0 = 0 := by simp [splitAt]
  have hs : ∀ n, splitAt pk (n + 1) = (1 - p) ^ n * p := by
    intro n
    rw [splitAt, Nat.add_sub_cancel, hw, hw, pow_succ]
    ring
  have hgeo := hasSum_geometric_of_lt_one hq0 hq1
  refine ⟨hw, ?_, ?_⟩
  · rw [← hasSum_nat_add_iff' 1]
    simp only [Finset.range_one, Finset.sum_singleton, hs0, sub_zero, hs]
    have h := hgeo.mul_right p
    rwa [sub_sub_cancel, inv_mul_cancel₀ hp0.ne'] at h
  · rw [← hasSum_nat_add_iff' 1]
    simp only [Finset.range_one, Finset.sum_singleton, hs0, mul_zero, sub_zero, hs]
    have hm := hasSum_coe_mul_geometric_of_norm_lt_one (r := 1 - p)
      (by rw [Real.norm_of_nonneg hq0]; exact hq1)
    have h := (hm.add hgeo).mul_right p
    convert h using 1
    · funext n
      push_cast
      ring
    · rw [sub_sub_cancel]
      have hpinv : p * p⁻¹ = 1 := mul_inv_cancel₀ hp0.ne'
      linear_combination ((p - 1) * p⁻¹) * hpinv

/-- N25a (MODEL PREMISE, A8; registry 2.6). In N2c: Pass_k is not empty for every k. -/
def NextStep {V : Type*} [NormedAddCommGroup V] (A : ℕ → Pairing V) (η : ℝ) : Prop :=
  ∀ k, (Pass (A k) η).Nonempty

/-- N25b (i) (MATHEMATICS). Under N25a, with a continuous pairing and |A_k(0, 0)| = 1 at every k, a least passing step
exists at every k (N2f). -/
theorem N25b_i {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V] (c η : ℝ)
    (hc : 0 < c) (hη0 : 0 ≤ η) (hη1 : η < 1) (A : ℕ → Pairing V) (hA : ∀ k, Continuous (A k))
    (hA0 : ∀ k, ‖A k (0, 0)‖ = 1) (hN : NextStep A η) :
    ∀ k, ∃ s₀ ∈ Pass (A k) η, (∀ s ∈ Pass (A k) η, dc c s₀ ≤ dc c s) ∧ 0 < dc c s₀ :=
  fun k => N2f c η hc hη0 hη1 (A k) (hA k) (hA0 k) (hN k)

/-- N25b (ii) (MATHEMATICS). For a packet whose modes all have one wave vector and one frequency (a one-mode packet
in particular) and the pairing of section 0, Pass(A, η) is empty for every η < 1. -/
theorem N25b_ii {J V : Type*} [Fintype J] [NormedAddCommGroup V] [NormedSpace ℝ V] (P : Packet V J)
    (hsame : ∀ j j', P.k j = P.k j' ∧ P.ω j = P.ω j') (η : ℝ) (hη : η < 1) : Pass P.pairing η = ∅ := by
  ext s
  simp only [Set.mem_empty_iff_false, iff_false]
  intro hs
  have h1 : ‖P.pairing s‖ = 1 :=
    N16c_iii P.r (fun j => P.k j s.1 - P.ω j * s.2) P.r_nonneg P.r_sum (fun j j' => by
      show P.k j s.1 - P.ω j * s.2 = P.k j' s.1 - P.ω j' * s.2
      rw [(hsame j j').1, (hsame j j').2])
  have h2 : ‖P.pairing s‖ ≤ η := hs
  linarith

/-- N25b (ii), its last clause: so N25a holds, for a sequence of packets and η < 1, only for packets with at least
two modes that differ in wave vector or frequency. -/
theorem N25b_ii_seq {J V : Type*} [Fintype J] [NormedAddCommGroup V] [NormedSpace ℝ V] (Ps : ℕ → Packet V J)
    (η : ℝ) (hη : η < 1) (hN : NextStep (fun k => (Ps k).pairing) η) :
    ∀ k, ∃ j j', (Ps k).k j ≠ (Ps k).k j' ∨ (Ps k).ω j ≠ (Ps k).ω j' := by
  intro k
  by_contra hno
  have hsame : ∀ j j', (Ps k).k j = (Ps k).k j' ∧ (Ps k).ω j = (Ps k).ω j' := by
    intro j j'
    by_contra hc
    apply hno
    refine ⟨j, j', ?_⟩
    by_cases h1 : (Ps k).k j = (Ps k).k j'
    · exact Or.inr (fun h2 => hc ⟨h1, h2⟩)
    · exact Or.inl h1
  obtain ⟨s, hs⟩ := hN k
  have hs' : s ∈ Pass (Ps k).pairing η := hs
  rw [N25b_ii (Ps k) hsame η hη] at hs'
  simp at hs'

end

end Premise.Collapse
