> **Superseded by Plan v4 (10 December 2026).** Kept as it was. Start at [FOUR_STEPS_v4.md](FOUR_STEPS_v4.md).

# Base v2: the frozen base for the Yang–Mills runs (Plan v2, Step 0)

10 December 2026. Frozen before Runs A, B and C. Every run, check and revised document works from this base. A change to it is recorded here with its date.

## 1. The target, word for word (Jaffe and Witten, the official problem description, section 4)

> To establish existence of four-dimensional quantum gauge theory with gauge group G, one should define a quantum field theory (in the above sense) with local quantum field operators in correspondence with the gauge-invariant local polynomials in the curvature F and its covariant derivatives, such as Tr F_ij F_kl(x). Correlation functions of the quantum field operators should agree at short distances with the predictions of asymptotic freedom and perturbative renormalization theory, as described in textbooks. Those predictions include among other things the existence of a stress tensor and an operator product expansion, having prescribed local singularities predicted by asymptotic freedom.
>
> Since the vacuum vector Ω is Poincaré invariant, it is an eigenstate with zero energy, namely H = 0. The positive energy axiom asserts that in any quantum field theory, the spectrum of H is supported in the region [0, ∞). A quantum field theory has a mass gap Δ if H has no spectrum in the interval (0, Δ) for some Δ > 0. The supremum of such Δ is the mass m, and we require m < ∞.
>
> Yang-Mills Existence and Mass Gap. Prove that for any compact simple gauge group G, a non-trivial quantum Yang-Mills theory exists on R⁴ and has a mass gap Δ > 0. Existence includes establishing axiomatic properties at least as strong as those cited in [45, 35].

The target is not changed, narrowed or added to. A result for one group, a finite volume or a fixed lattice is named as such, and it is never presented as the solution.

## 2. The base

- **v0** (closure-handoff-before-a4-v0.md): the route. Its line 7: "Work from the geometry, granularity, collapse and conservation rules; derive the missing estimates instead of inserting them as conclusions in disguise. For every open target, produce either a proof, a precise counterexample within the admitted model, or a smaller named obligation with an explicit dependency."
- **4.1, Mass gap from occupied "what"** (the yang-mass-gap repository): the minimum chain L01 to L07, with open certificates G01 to G07.
- **The pages already on file that carry the physics**, all published:
  - Part IV, object-granularity;
  - Part III: attr-standing-waves, attr-amount-of-energy, space-colour, space-spin, particle-gluon, force-strong-overlap, unify-strong;
  - Bridge: Granularity.
- **Page 1.1, Where, when and what**: the seven-space catalogue and its samples.
- **The package of msg_1861** (Assumptions-and-Agent-Handoff-Updated): its E1 results are kept as a conditional comparison, the equally spaced spectrum among them, labelled NOT NECESSARY FOR THE PRIZE. Its watered-down wording is not carried over (section 5).

## 3. The colour space

**For this work, K_C = G, for every compact simple G.** The official problem is stated for every compact simple gauge group, and the proof gate asks for the general case.

**The conflict on file, recorded as v0 line 38 asks.** Two colour carriers are on file, and neither is selected:

- **space-colour (Part III, 6 December):** the selected Form is a marked circle whose one real value reverses sign once round. The page says it is "sufficient and not unique" and never gives eight exchanges.
- **1.1 (10 December):** the sample is SU(3) with a triplet family. 1.1 says this is an alternative sample and not a silent replacement of the older choice.

The general statement over every compact simple G contains SU(3) as one member. The marked circle is not a compact simple group. Where a run's result depends on which carrier is colour's, it says so.

## 4. The carrier map: each link of 4.1 and where it stands on file

| Link | What it needs | On file (label, place) | Not yet shown (holder) |
|---|---|---|---|
| G01 occupied "what" | Every excitation of the sector has a wave on an internal space | particle-gluon (C-clauses, 3.4): when no entry among a whole's stores is negative, a carrier with a colour wave or a spin wave of nonzero action has positive rest energy, and one with no rest energy has no wave on any internal space. Labels: DERIVED on NONNEG-BIND (UNTRACED) and A3-M (UNTRACED) | The sector for Yang–Mills (G06). The two premises (G04) |
| G02 least action | A complete packet's action is a whole number of ħ | attr-standing-waves (C1): the standing-wave AXIOM ("yes", 2 December); a wave exists exactly when the turn's reading is n·s, s = ħ (Lean `wave_exists_iff_wholeTurn`, `wholeTurn_iff`, public). (C3): on every turn by an isometry, one trip's action is 2πJ (`turn_action_general`, PROVED IN SCRATCH). Part IV 3.3: on a complete packet's state space the two-form Q da has period 2πQ on every projective line, for every number of modes; the axiom keeps Q = n s. Granularity G19 to G23 (spin) | Which turn the axiom reads on each space ("J = Q for a packet's own cycle: not yet understood what fixes it", K-X.7). The trip domain (TRIP-DOMAIN, TRIP-WHOLE). The isometry of the spin turn. Card c6 of Part IV: the admission on colour, flavour, inertia and the two coupling spaces |
| G03 least frequency | One positive lowest frequency for the whole class | Granularity: ω_ℓ = Ω√(ℓ(ℓ+2)), ℓ odd, ω0 = √3 Ω on the spin space. On a compact group G, by established mathematics (IMPORT, hypotheses to check): the lowest nonzero eigenvalue of the Laplacian of a bi-invariant metric is positive. 1.1 states ω² = ν_C² λ_fund + ω0² for the SU(3) sample | That the constants of each space are single constants of the space, so a growing-radius family is not admitted (4.1 section 5.3 and L03's counterexample R_k = k R0). space-colour (C6): no observation on file fixes a colour constant |
| G04 complete energy | The complete energy keeps a fixed fraction of the floor, binding included | attr-amount-of-energy (C2): E0 = Σ_a e_a + B, the binding B at its sign (DEFINITION); `signed_binding`, `budget_iff`. 4.1 L04: q ≥ (1 − β) e_int when b ≥ −β e_int, 0 ≤ β < 1 | NONNEG-BIND is UNTRACED, and "false for every bound whole that carries its binding as an entry". No bound on the binding is on file. **This is the decisive link** |
| G05 spectrum | From a bound on a form core to the whole spectrum | 4.1 L05: proved as ordinary mathematics (closure of the bound, spectral exclusion, a sufficient limit criterion) | The state space and form core of the theory (G06) |
| G06 Yang–Mills | The theory is quantum Yang–Mills on R⁴ | 4.1 L06: the transport theorem under an onto, energy-preserving identification; the six items needed are listed there | All six. On file, a connection A and the energy tr F² do not appear. On particle-gluon, what the textbook gives to gluon exchange is carried by the overlap inside one whole, at once, with no carrier |
| G07 empty "what" | The dark class sits in a separate sector, or has its own floor | 4.1 L07: exact for a decoupled sector (tensor sum); 2.1: definition and the reduction to the zero section | The witness, its source and response, and the sector |

## 5. Not to be weakened (the audit of msg_1862, items 1 to 10)

The author did not give the audit numbers. On "Please implement plan v2" (msg_1867), items 1 to 10 are taken as restored, as recommended. Item 11, the published Granularity page, is not touched.

1. The floor of Granularity (G19 to G23) is DERIVED from the axiom on the spin space. It is not a proposed law. E1 stays a conditional comparison.
2. Whole units come from the standing-wave AXIOM, not from inherited quantum mechanics. Inherited mathematics is used only with its hypotheses checked.
3. The classical-amplitude objection does not apply to complete packets: see the first objection in the list below.
4. Collapse is in the core, as on file: it acts on every outcome, at all times, and obeys conservation (registry 2.1 to 2.3). How the collapse works is out of scope (msg_955). It is not removed.
5. No "rule", "convention" or "the author's choice" for the axiom or for a derived result. The geometry decides.
6. ħ is the anchor of the least admitted action (OBSERVED, used as the anchor). It is not only a unit conversion.
7. The seven spaces are the Geometry's spaces. What is open is said plainly (card c6).
8. A source is read before it is judged.
9. No borrowed medium and no imposed speed.
10. "Just is" names the registry of things that just are, never a disguised assumption.

**Unfounded objections, each with the place on file that answers it:**

- **"A classical standing wave can have any small amplitude, so there is no action floor"** (v0 lines 211 and 504; package A4 line 75; 4.1 L02 §2). Answer: Part IV 3.3 and Granularity G19, G20, G26 and G27. The axiom acts on the action Q of a complete packet, which is its summed squared amplitude. A smaller complete packet has Q below ħ and is not admitted (Q = s*/2 is checked and not admitted). Partial components and classical comparisons stay allowed (C-DOMAIN), so the textbook loses nothing it uses.
- **"Quantization is inherited from quantum mechanics."** Answer: attr-standing-waves (C1) and (C2). The whole units come from the axiom, and the trip's phase is load bearing (`tripPhase_not_implied_general`).
- **"Collapse is outside the core."** Answer: registry 2.1 to 2.3, and Part IV 3.4 and 3.5.

**Objections that are not unfounded, and are kept as obligations:**

- R_k = k R0 (4.1 §5.3; v0 line 506).
- The signed-cycle cancellation (L02 §2).
- Cross terms (L04; the form (x − y)²).
- Vacuum admixture (L05).
- Visibility is not a membership test (L01, L07).

## 6. The author's words that set the frame (word for word)

- **msg_1863, on the package:** "OK, so pretty central. But we solved this. Please show me where we watered down the physics so we didn't disagree with textbook physics."
- **msg_1042, the standing-wave axiom:** "If it didn't, the wave would interfere with itself. This is essentially one of our most fundanental premises AXIOM (which we can prove with geometry)."
- **msg_925, forces:** "Energy is always conserved. It can't be released. Forces are just the center of mass of a probability density function not in the same place as the center of mass."
- **On overlap:** "it's not overlap of internal spaces, it's overlap in m3,1,"
- **msg_955, collapse:** "Conservation laws require collapse to moves content and never removes it. --> Collapse obeys conservation." And: "How collapse works is out of scope of this document".
- **7 November, the unit:** "It's not a proof. It's anchored. I said it's anchored by planks constant."
- **msg_1861, the task:**
  - "Reuse established mathematics with verified hypotheses. Do not assume the desired gap, change the target, or introduce unnecessary requirements."
  - "If a target remains unresolved, identify the precise missing definition or lemma, explain what was attempted, and give the strongest justified next step."
  - "Do not present a conditional model result as a completed Yang–Mills solution."
- **README of yang-mass-gap, 4.1:**
  - "Particles we cannot observe are not required to meet the Yang–Mills mass gap."
  - "All particles that we can observe need a quantity in the what internal space."
  - "As such, there is a minimum value for the Yang–Mills mass gap."

## 7. Labels

Every statement in a run, check or revised document carries one of these labels:

- **AXIOM:** the standing-wave axiom, conservation.
- **DERIVED:** with its proof.
- **OBSERVED:** an anchor.
- **DEFINITION.**
- **IMPORT:** established mathematics, with each hypothesis checked.
- **UNTRACED:** a premise not yet tied to the author's words.
- **NOT YET SHOWN:** with its holder.

The revised documents read these as four plain classes: proved, inherited, premise of the model, not yet shown.

## 8. The Lean already in the repository, checked here

- **File:** MassGapCore.lean (sha256 f9d85847…38c6f4).
- **Compiled here** with `lean +leanprover/lean4:v4.37.0-rc1 MassGapCore.lean`: exit 0, no warning.
- **Axioms:** all 25 theorems have `#print axioms`. 23 depend only on propext, Classical.choice and Quot.sound; two depend on none. No sorry, admit or declared axiom.
- **Scope:** finite rational algebra and exact counterexamples. It proves no physical premise and no Yang–Mills result.
- **Record:** lean_check/build_here.txt.
