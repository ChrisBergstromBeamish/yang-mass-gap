# Plan v4: the analogue theorem and the correspondence (msg_1874)

10 December 2026, reviewed on Fable. Chris (msg_1874): "we might solve the anologous problem with our solution, and then explain (with math) how our solution maps to the intendend solution as originally framed and explained."

Plan v4 replaces Plan v3. Nothing runs until he says yes.

## 1. What the review found

**F1. Most of the colour floor is already proved on our pages.** Plan v3 did not use it.
- **The cone** (space-colour C2, proved): E_C = E₊ + E₋ and ν_C J_C = E₊ − E₋ with E± ≥ 0. So ν_C |J_C| ≤ E_C, and E_C = 0 exactly when there is no wave.
- **The closings** (`colour_closings`, proved, not public). On the standing-wave axiom with the unit ħ:
  - the circuit with its sign closes exactly when J_C ∈ ħ(ℤ + ½);
  - the double circuit, when 2J_C ∈ ħℤ;
  - the common phase, when I_C ∈ ħℤ;
  - the free return, when 2E_C/ν_C ∈ ħℤ.
- **Zero is excluded on the circuit with its sign** (`circuit_closing_excludes_zero`, proved).
- **The axiom's own page covers a turn that returns the wave reversed:** "the wave exists ⟺ σ·e^{iA/s} = 1" (`wave_exists_iff_return`, proved). For σ ≠ 1 it uses the premise TRIP-SIGN (UNTRACED).

**F2. The critical gap is zero, not "Q is whole".**
- The axiom tests one number on each space, the turn's reading. The colour reading J_C is signed: energy going one way round the circuit, minus energy going the other way.
- A colour wave with equal energy each way has J_C = 0. It passes a whole-number test at n = 0 with any energy, however small.
- So the floor exists exactly where zero is excluded:

| The cycle a colour wave must close | Closing | Least energy of a colour wave |
|---|---|---|
| the circuit, with its sign inside the trip (TRIP-SIGN) | J_C ∈ ħ(ℤ + ½) | ν_C ħ/2, from the cone |
| the common phase | I_C ∈ ħℤ | ν_C ħ/2, since every ω_m ≥ ν_C/2 (my step, to check) |
| the free return | 2E_C/ν_C ∈ ħℤ | ν_C ħ/2 |
| the circuit, sign outside the trip | J_C ∈ ħℤ | none: J_C = 0 is allowed |
| the double circuit | 2J_C ∈ ħℤ | none: J_C = 0 is allowed |

- On file: which cycle reads colour is NOT FIXED (K-C.1). On READ-TURN (UNTRACED) the circuit is the only turn, and then the sign decides.
- So the floor fails in one case only: the circuit is the only turn, and its sign is not inside the trip.

**F3. Colour-neutral wholes carry no colour energy.**
- Where the shares' colour waves cancel completely, the whole has no colour wave: E[a + (−a)] = 0 (`complete_cancellation`).
- So the colour floor is a statement about colour waves: the shares, and sums that do not cancel.
- The rest energy of the observed strongly interacting wholes then sits on other internal spaces. This is his msg_1870: "asking about color seems irrelevant."

**F4. The theorem needs three hypotheses and two lines.** For any internal space:
- (a) the axiom puts the turn's reading J on a lattice;
- (b) the energy dominates the reading: E ≥ ω₀ |J|;
- (c) no wave other than the zero wave has J = 0.

Then E = 0 or E ≥ ω₀ j_min, where j_min is the least positive value of |J|. Every space is an instance wherever (a), (b) and (c) are shown for it.

**F5. Step 4 can be mathematics,** as he asks: four exact statements (section 3).

**Corrections to Plan v3** (told to him in the reply):
- G1 was named "Q is whole (K-X.7)". K-X.7 belongs to the spin route. On colour the gap is F2.
- I proposed the common-phase cycle as the route. On READ-TURN our page says the common phase is not a turn.
- G3 (the positive branch) is not a gap on colour: C2 proves E± ≥ 0.
- G2 (the quadratic Form) folds into F4: the theorem needs only the cone, and the cone is proved for the colour Form on file.

## 2. Step 3: the analogue theorem

**Statement.** On the colour Form, on every clock (f > 0) and for every volume of M3,1: every admitted colour wave has energy E_C = 0 (no wave) or E_C ≥ ν_C ħ/2. A whole's energy is at least its colour entry.

**Chain.**
1. The cone (proved, C2).
2. The closing (proved, `colour_closings`), on the cycle that reads colour (gap A1).
3. Zero excluded (proved for the circuit with its sign).
4. The floor: one new lemma, `colour_floor`, with the three rows of the table.
5. No M3,1 argument in the colour energy (the frozen definitions), so the floor is the same for every volume. The colour page's statements hold for "every clock rate f > 0".
6. The whole's energy is at least its colour entry (amount-of-energy C8), with the binding inside the entries (gap A2).

**Gaps on this path.**

| # | Gap | Closure route |
|---|---|---|
| A1 | **Which closing applies** (K-C.1; READ-TURN and TRIP-SIGN, both UNTRACED). Critical. | Derive it from the axiom's own mechanism, the sum over trips (`partialSum_bounded_iff`, `abel_of_eachTrip`). Each passage round the circuit is one term. A factor of −1 per passage cancels the term before it and never builds a wave. That gives the sign inside the trip. If instead the common phase or the free return must close, the floor holds by the table. One Codex run, then a Claude check against the Lean definitions (`TripPhaseReturn`). |
| A2 | **The binding entry B is the cross terms** and nothing outside the entries. | S-3 ("can be frozen now; pure mathematics"), the overlap's definition (T-30), msg_925, and Granularity's "No separately counted reservoir" (GRN-T14). |
| A3 | **The colour Form on file is a selection** ("sufficient and not unique"). | Not closed here. It is carried as a named premise. By F4, a different Form needs only its own cone and closing. |

**If A1 closes the other way** (the circuit is the only turn and its sign is not inside the trip): our own Geometry then has colour waves of every small energy, and step 3's answer is "no floor". The report would say so.

## 3. Step 4: the correspondence, in four statements

- **C-1. The textbook's own quantum treatment of our colour Form gives the same least energy.**
  - Waves on M3,1 with a bounded internal circle split into modes with H² − C²P² = (ħ ν_C m)², m ∈ ℤ + ½ (the Kaluza–Klein tower).
  - Its least rest energy is ħν_C/2, our floor.
  - As a textbook theory it is a family of free waves. It satisfies the prize's axioms and has the gap, but the prize calls such a theory trivial.
- **C-2. The textbook's Yang–Mills energy on a lattice has two parts** (checked, VERIFY_lattice_facts):
  - a term on each link alone, which is a wave on the bounded internal space G, with least energy from the Casimir;
  - a term round each small loop in space, which joins neighbouring links.
  - The first part is the same kind of object as ours and has a floor for the same reason. The second part is the cross term: premise T7, colour energy spread over space.
- **C-3. In one space dimension the textbook's theory is our object and nothing else.** There are no loops in space, and its energy is the Casimir of a wave on G (checked). There the intended solution and ours coincide in kind.
- **C-4. The remaining distance is the cross term at full strength.**
  - The prize's continuum limit is the regime where the cross term dominates.
  - For an internal circle, textbook theorems report that the gap is lost there (Guth 1980; Fröhlich and Spencer 1982; to verify against sources).
  - For simple groups it is the Clay problem.
  - Our Geometry has no cross term (the frozen definitions), so our solution is the intended problem with that term absent.

**Sources to verify before step 4 is written** (haiku, low effort):
- that free waves satisfy the Wightman axioms;
- the Kaluza–Klein tower;
- the two papers cited in C-4.

Already verified: C-2 and C-3.

## 4. What this plan will not solve (after trying a closure route for each)

| # | Not solved | Closure routes tried | What the plan delivers instead |
|---|---|---|---|
| N1 | **The Clay statement as worded:** a non-trivial connection theory, A ≠ 0, on R⁴, for any simple G. | (a) A connection emerging from overlap: closed the other way by "separate"; the definitions have no slot for it. (b) Carrying the gap across the cross term to the continuum: that is the Clay problem itself, our Geometry adds no tool for it, and C-4 shows it can fail. (c) The textbook theory as a short-distance description of overlap: needs the strong force's local factor (S-5), not yet understood. | The analogue theorem; C-1 to C-4; premise T7 named where it stops holding; the deciding observations. |
| N2 | **Short distances:** the observations behind asymptotic freedom (CL1 jets, CL2 the hadron-to-muon ratio). | The number of colour options (three) may give CL2 and CL3 without S-5: one run could test it. The change of strength with distance has no route. | Named as not yet shown. |
| N3 | **The observed least rest energy of strongly interacting wholes** (the neutral pion). By F3 it sits on other spaces. The admission is not derived on five of the seven. | F4, space by space: each needs its turn, its cone and its zero exclusion. One run per space, where a Form is on file. | Held as an extension, off the minimal chain. |
| N4 | **"Any compact simple G"** (T6). Our colour space is a marked circle. | F4 on a group: a wave twisted by the group's centre returns times σ ≠ 1, so zero is excluded for it. A wave that is not twisted has no exclusion. This is my HINT, not on file; one run could test it. | T6 named as a textbook premise. |
| N5 | **The value of Δ.** | Needs ν_C, an anchor. | Δ > 0 only. |

**Deciding observations for T7:**
- colour energy travelling alone through space (CL5: "no isolated colour-bearing product is detected");
- on TRIP-SIGN, our Geometry has no colour wave with zero reading standing alone, so it has no whole made of the colour interaction alone. The textbook predicts such wholes ("glueballs"). Candidates are reported; whether any is established is a sources check not yet run.

## 5. The outcome I expect

- **Step 3 closes** as a short Lean-checked theorem.
  - At the least it is proved on READ-TURN and TRIP-SIGN, named.
  - Whether TRIP-SIGN is derived, not assumed, depends on A1. The route is good but not certain.
- **Step 4 closes** as exact mathematics, and it places our solution precisely: the intended problem without the cross term, and the whole of the intended theory in one space dimension.
- **The Clay statement is not reached.**
  - A reader for the prize would say the solved case is the one the textbook can already do, and the hard part is the cross term.
  - The substance of our claim is physical: T7 does not hold in nature. An observation decides that; a proof does not.
- **The mathematics of the floor is short,** and readers will recognise it: a wave on a bounded internal space has a least frequency. What carries the result is the premises: the axiom, "separate", and no carrier.

## 6. Order of work

- **Phase 0.** His yes to the two statements (sections 2 and 3).
- **Phase 1.** A1 alone: one Codex run on our pages only, then a Claude check. Gate: report which row of the table holds, or the exact statement that is missing.
- **Phase 2.** A2; the lemma `colour_floor`; step 3's chain; three Claude checks; Lean compiled with its axioms printed.
- **Phase 3.** The sources check; step 4 written by Claude (C-1 to C-4, T1 to T7, N1 to N5).
- **Phase 4.** The documents (pages for people first, the AI appendix last; E1's conditional results kept, "NOT NECESSARY FOR THE PRIZE" kept); the ZIP; the upload, with Plan v2's files marked superseded.

## 7. What is needed from Chris

1. Yes to Plan v4, or what to change.
2. The target is the pair: the analogue theorem and the correspondence. The Clay statement as worded is N1.
