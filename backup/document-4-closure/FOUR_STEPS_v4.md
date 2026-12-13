# The Yang–Mills mass gap question, in four steps

Working draft, 10 December 2026. This follows the author's plan (msg_1869): "Let's explain in prose to me the question that prize is asking. Let's state how it's being asked with textbook physics. We'll translate this question into our geometry, and solve the related problem in our goemerty. Once we do that, we'll show how the solution applies to textbook physics."

Quotes in step 2 are from the official problem text (Jaffe and Witten).

## Step 1. The question, in plain words

So, here's what the prize is asking.

1. Take the strong interaction and leave nothing else in space: no protons, no neutrons, no quarks. Just the interaction.
2. Its state of least energy is the vacuum. Any disturbance of the vacuum adds energy.
3. Is there a smallest amount you can add? Not "as little as you like", but a definite least amount Δ, bigger than zero.
4. And it has to hold for the theory on the whole of continuous spacetime: space without end, looked at as finely as you like.

**What kind of answer it wants.** A proof, about a theory that's first shown to exist as sound mathematics. The theory has to have the properties every theory of this kind must have. It can't be trivial: its waves can't just pass through each other. At short distances it has to agree with what the textbook's calculations predict. And the proof has to cover a whole family of internal symmetries ("any compact simple gauge group"), not just the one nature seems to use.

**Why anyone cares.** The strong interaction only reaches about the size of a proton, while light and gravity reach without limit. In the textbook, a short reach goes with a definite least energy. That said, the textbook's classical equations give no least energy at all. So if there is one, it has to come from the quantum theory, and no one has shown that it does.

## Step 2. How the textbook asks it

**The problem, word for word.** "Prove that for any compact simple gauge group G, a non-trivial quantum Yang-Mills theory exists on R⁴ and has a mass gap Δ > 0. Existence includes establishing axiomatic properties at least as strong as those cited in [45, 35]." Their [45] is Streater and Wightman's book. Their [35] is Osterwalder and Schrader's two papers.

**The object.**
- At every point of continuous four-dimensional spacetime, R⁴, the textbook puts a copy of an internal space with symmetry group G.
- It adds a connection A. That's the instruction for comparing the internal space at one point with the one at the next point.
- Its curvature F is the turn left over after you go round a small loop.
- The energy is built from tr F², the size of that leftover turn summed over the internal directions.
- The classical equations of this energy (the Yang–Mills equations) are nonlinear, and their waves have no least energy: "the classical description of massless waves that travel at the speed of light."

**The quantum theory.** The official text asks for axioms "at least as strong as" those of Wightman, on spacetime, and of Osterwalder and Schrader, their Euclidean counterpart, built on a "reflection-positivity" condition. The ones it spells out, in words:
1. a space of states;
2. an energy H that's never negative, and a single vacuum, with H = 0;
3. the symmetries of special relativity;
4. local quantities, one for each of "the gauge-invariant local polynomials in the curvature F and its covariant derivatives, such as Tr F_ij F_kl(x)";
5. independent regions: "Quantum fields in space-time regions that cannot be connected by a light signal should be independent."

It also has to be non-trivial. Its correlation functions have to "agree at short distances with the predictions of asymptotic freedom and perturbative renormalization theory, as described in textbooks. Those predictions include among other things the existence of a stress tensor and an operator product expansion, having prescribed local singularities predicted by asymptotic freedom." Asymptotic freedom, in their words: "at short distances the field displays quantum behavior very similar to its classical behavior; yet at long distances the classical theory is no longer a good guide to the quantum behavior of the field."

**The gap.** "A quantum field theory has a mass gap Δ if H has no spectrum in the interval (0, Δ) for some Δ > 0. The supremum of such Δ is the mass m, and we require m < ∞." So there has to be something above the vacuum, and the least energy is a finite number.

**Why it's hard, in their words.** "at present we do not know any non-trivial relativistic field theory that satisfies the Wightman (or any other reasonable) axioms in four dimensions". And even with a construction in a finite box, "no present ideas point the direction to establish the existence of a mass gap that is uniform in the volume."

**The textbook's premises,** numbered so step 4 can name them:
- **T1.** The strong interaction is carried by a connection A, with degrees of freedom and energy of its own at every point of spacetime.
- **T2.** Its energy is tr F². The form is given, not derived.
- **T3.** Spacetime is continuous R⁴, and the theory has to hold at every scale.
- **T4.** Regions that can't be joined by a light signal are independent.
- **T5.** Energy is never negative, there's one vacuum, and the symmetries are those of special relativity.
- **T6.** The internal symmetry is a compact simple group G, any one of them.
- **T7.** Colour energy lives on spacetime: tr F² is a density at every point of R⁴.
- **T8.** The theory is non-trivial, and at short distances it agrees with asymptotic freedom and perturbative renormalization theory.

## Step 3. The analogue question in our Geometry, and what we can prove

### The translation

We translate the question, not the textbook's object. So what comes out is an analogue question in our Geometry, not the prize's own. Whatever doesn't carry over goes to step 4 as a named textbook premise.

1. **The vacuum** is no wave. **An excitation** is an admitted whole: a complete standing wave.
2. **The least energy Δ** becomes the least energy a colour wave the axiom admits can have. That's narrower than the prize's Δ, which bounds the whole energy of every excitation. Going from a whole to its colour wave uses "The whole's energy" below, and that rests on a statement that isn't shown yet.
3. **"The same for every volume", and every scale (T3).** The colour space is separate from M3,1. That's a premise, the author's word, and the frozen definitions carry it: "No structure field joins two internal Forms, or an internal Form and M³ + M¹: the approved '+' claims no product of spaces, no shared metric and no coupling." (A structure field there is a slot in the definitions, not a physical thing.) So no volume and no length of M3,1 enters the colour energy. Whatever floor the colour space has, it has for every volume, at every scale, and on every clock rate f > 0. That's not the textbook's uniformity in the volume, shown for the textbook's object. In our Geometry that question doesn't come up, because no colour energy sits on M3,1. That's where T7 stops holding.
4. **"Any compact simple group G" (T6).** Not carried. Our colour space is one space, the marked loop on file. Read in the textbook's terms, a loop goes with the circle group, which isn't simple, so the prize's wording leaves that case out. Another Form would need its own cone and its own closing.
5. **The connection A and tr F² (T1, T2, T7)** aren't translated. They're the textbook's object, and the prize asks its question about that object. So our answer doesn't answer the prize as worded. A compares the internal space at one point with the one at the next, and nothing in the frozen definitions joins an internal space to M3,1. So our Geometry has no slot for A.
6. **The axioms (T4, T5).** Two carry over. One vacuum: there's one way to have no wave. Energy never negative: E_C ≥ 0, by the cone below. For a whole, that also needs the sign of its M3,1 entry, which isn't shown. The symmetries of special relativity and independent regions are statements about M3,1, and no M3,1 argument enters the colour energy.
7. **Non-trivial, and short distances (T8).** Not translated. Our files don't yet say what our Geometry gives for colour at short distances.

**The analogue question in our Geometry:** is there a least energy, bigger than zero, that every colour wave the axiom admits has to have?

### The colour space on file

- It's a marked loop. Its waves flip sign once round the loop, so the harmonics are m = b + ½, with b any whole number, positive or negative. Each has frequency ν_C|m|.
- This Form is a selection (A3). It meets every target on file, and nothing on file picks it out as colour's own. It isn't the only one. The other one on file is the plain loop, with no flip. On it, the common phase and the free return give a floor of ν_C ħ, and the circuit gives none.
- A wave has three readings: I_C = Σ|b_m|² (the action of its common phase), J_C = Σ m|b_m|² (signed: the energy one way round minus the other way, divided by ν_C), and E_C = ν_C Σ|m||b_m|².
- **The cone (proved):** ν_C|J_C| ≤ E_C, and E_C = 0 only for no wave.

### What we proved: the analogue theorem

**Theorem.** Take the standing-wave axiom, with its one unit ħ, and the colour Form above. Take every ν_C > 0, every finite set of occupied lines, every clock rate f > 0 and every volume of M3,1. If a colour wave passes any one of the four closings below (in row 4, every cycle of Λ at once), then E_C = 0 (no wave) or E_C ≥ ν_C ħ/2. The bound is reached.

| What the colour wave closes on | Its closing | Least energy | Waves with zero colour reading (J_C = 0) |
|---|---|---|---|
| 1. the circuit, with its flip inside each trip | J_C ∈ ħ(ℤ + ½) | ν_C ħ/2 | none at any energy |
| 2. the common phase | I_C ∈ ħℤ | ν_C ħ/2 | at every energy from the floor up |
| 3. the free return | 2E_C/ν_C ∈ ħℤ | ν_C ħ/2 | at every level it allows: ν_C ħ/2, ν_C ħ, 3ν_C ħ/2, … |
| 4. every cycle of Λ: the flows of the translation, the common phase and the free evolution that return every line | I_C, J_C + I_C/2 and E_C/ν_C + I_C/2 all in ħℤ | ν_C ħ/2, and the wave at the floor has J_C = ±ħ/2 | at ν_C ħ, 2ν_C ħ, 3ν_C ħ, … only |

Row 4 can also be read as closing on every flow that returns this wave's own data. That asks more, and it gives the same three entries.

Two closings give **no floor**: the circuit with its flip outside the trip, and the double circuit. For both, here's a wave of any energy e > 0 that stands. Take any harmonic h > 0 (h = ½, 3/2, …) and put equal action on the lines m = +h and m = −h, with |b_h|² = |b_{−h}|² = e/(2ν_C h). Then J_C = 0 and E_C = e.

### What isn't settled yet

So, which closing does the axiom ask of a colour wave? Our files don't say yet. Here's the thing:

- The axiom, in the author's approved words: "A wave that makes trips round a closed turn of its Geometry exists only if its trips add in step."
- On the colour loop, one circuit returns the wave flipped (−w). There are three ways to read one trip round it, and none is traced. The flip can sit inside each trip, which gives the floor (row 1, TRIP-SIGN). It can be left outside the trip. Or one trip can be the double circuit, where the wave's own data first come back. The last two give no floor. The axiom's words don't single out any of the three: the single circuit is a closed turn of the loop. (Our Lean files word the turn as "a closed cycle of the wave's own data", and that wording points to the double circuit.)
- **One reading (READ-TURN, untraced)** allows only closed motions of the space itself: of its loop and of its values, acting alike on the wave and on its rate of change. The colour wave's value is one real number, which can't be turned continuously. So on the colour loop the only turn is the circuit, and one of the three readings above decides.
- **The other reading is the one the spin floor uses:** C-LIFT, the common-phase comparison. C-LIFT is the axiom on spin. Its sentence names no space. The files apply it to spin. On colour, they've already worked out its period, 2πI_C, and proved its closing, I_C ∈ ħℤ. What they don't yet say is that a complete colour wave has to pass it.
- On spin the two readings agree, because the spin wave is complex and every mode turns one way (S-POS, untraced): turning its value is then the common phase. On colour they come apart, because the colour wave is real. That's our own working, still to be checked: the colour page's table says READ-TURN rules out the common phase on every space.

So the colour floor rests on two things we haven't derived:
1. **Which closing the axiom asks of a complete colour wave.** On the circuit with its flip inside each trip, on the common phase (C-LIFT, as on spin), on the free return, or on every cycle of Λ, the floor holds. On the circuit with its flip left outside the trip, or on the double circuit taken as one trip, it doesn't.
2. **Which colour waves make trips of their own** (D-SPACE or D-JOINT). If only a whole's sum has to close, a colour wave of any small energy can sit inside a whole that passes. On spin, the matching clause (C-DOMAIN) is untraced too.

Nothing on file rules out the no-floor case, and nothing on file refutes any of the four rows. The one observation on file that bears on the flip is the neutron's fringe, which comes back only after two full turns (4π). There, the flip goes into what each passage adds, as in row 1. But that's a route an experiment opens, not a trip round an internal space, so it doesn't decide the colour case.

### The whole's energy

1. **S-3 (proved):** on every internal space (each has a quadratic energy), the energy of a whole's total wave is the sum of its shares' energies plus the cross terms between them. Nothing is left over. M3,1 has no energy formula on file yet.
2. **All seven internal entries are ≥ 0** on the selected Forms (derived).
3. **E[whole] ≥ E_C[the whole's own colour wave]** holds on two statements. First, the whole's energy is its seven entries, read on its own total waves, plus its M3,1 entry. That's the ownership statement, and it isn't shown yet. Second, the M3,1 entry and the other six entries add up to ≥ 0; given ownership, that's the exact condition. The six are each ≥ 0, so an M3,1 entry ≥ 0 is enough. Its sign isn't shown in general.
4. **Put together:** on those two statements, a whole whose own colour wave isn't zero, and passes one of the four closings, has E[whole] ≥ ν_C ħ/2.
5. **The binding.** The energy page writes a whole's energy as its parts' energies plus a binding. If the parts' energies are the shares' own entries plus the M3,1 entry (not traced yet), the binding is exactly the cross terms of item 1. That's the same statement as ownership. No page on file puts energy outside the seven internal entries and the M3,1 entry.
6. **Wholes with no colour wave.** Where the shares' colour waves cancel completely, the whole has no colour wave, its colour entry is zero, and the colour floor says nothing about that whole. That's not a wave with zero colour reading from the table: such a wave isn't zero, and wherever it stands, the floor holds for it. If the ownership statement holds, the whole's energy is its other entries: the six other spaces' and its M3,1 entry.

### What Lean checked

The file is CollapseFromObservation/ColourFloor.lean, in the collapse-from-observation project. It compiled on 10 December 2026. There's no `sorry` in it, and every theorem rests only on Lean's three standard axioms (propext, Classical.choice, Quot.sound). The compiler's output is in lean_colour_floor_check.txt.

1. **Rows 1 to 3 of the table.** `signed_circuit_floor`, `common_phase_floor` and `free_return_floor` each give E_C ≥ ν_C ħ/2 from their own closing. `colour_floor` puts them together: a colour wave with E_C > 0 that passes any one of the three has E_C ≥ ν_C ħ/2.
2. **The cone.** `colour_cone_form` carries the cone ν_C|J_C| ≤ E_C from the frozen colour core to the colour Form.
3. **No floor without the flip.** `neutral_member` builds, for every e > 0, a wave on m = ±½ with J_C = 0 and E_C = e. It stands on the circuit without its flip and on the double circuit.
4. **The route definitions don't decide.** `route_factors_with_and_without_return` shows that both kinds of route exist for every action: the one where the loop's return multiplies each trip, and the one where it doesn't. So TRIP-SIGN isn't settled by the definitions.

In every theorem, the closing is a hypothesis, labelled UNTRACED. Lean checks that each closing gives the floor. It doesn't say which closing the axiom asks for. That's the open question above.

**Not in Lean yet.** Row 4, "the bound is reached", the last column for rows 2 to 4, and the witness for h other than ½ have proofs on paper only; the mathematics check confirmed each, with exact numbers. S-3 has a proof on paper and a Lean statement that hasn't been compiled. None of these is called Lean-checked here.

## Step 4. How our answer applies to the textbook question

Step 3 is done, so now we compare. Here's the thing: we didn't solve the prize problem as it's worded. We solved the analogue question in our Geometry. This step says exactly where the two meet and where they part. Where a claim about the textbook rests on a source, the source check is SOURCES_CHECK_v4.md.

### Four statements

**C-1. The textbook's own quantum treatment of our colour Form gives the same least energy.**
- Put waves on M3,1 with a small internal loop attached, and let each wave flip sign once round the loop. Each mode then obeys H² − c²P² = (ħν_C m)², with m = b + ½. Its least rest energy is ħν_C/2. That's our floor.
- Source check: the tower of whole-number modes on a loop (the Kaluza–Klein tower) is confirmed. The half-shifted modes and the least value ħν_C/2 aren't on the page that was read. They follow from the same calculation with the flip put in, which is the calculation of step 3.
- As a textbook theory, this is a family of free waves. The prize text calls a free theory "trivial (i.e. a free field theory)" (confirmed, through a quotation of the problem). Whether free waves meet the prize's axioms: no source read says so. We don't claim it.

**C-2. The textbook's Yang–Mills energy on a lattice has two parts** (checked, VERIFY_lattice_facts).
1. A term on each link alone. That's a wave on the bounded internal space G, and it has a least energy, from the Casimir.
2. A term round each small loop in space. It joins neighbouring links.

The first part is the same kind of object as ours, and it has a floor for the same reason. The second part is the cross term. It's premise T7: colour energy spread over space.

**C-3. In one space dimension, the textbook's theory is our object and nothing else** (checked). There are no loops in space, so there's no cross term, and the energy is the Casimir of a wave on G. There, the intended answer and ours are the same kind of answer.

**C-4. What's left between the two is the cross term at full strength.**
- The prize's continuum limit is where the cross term dominates.
- For an internal loop (the U(1) lattice theory), the textbook has theorems about that regime. Guth (1980) proves a bound "of the form of a Coulomb interaction" for g² < 0.168, which "guarantees that electric charges are not confined" (abstract read). Fröhlich and Spencer (1982) report "the transition to a massless (QED) phase" at weak coupling (confirmed only through summaries; the paper itself wasn't read). Neither abstract says "no mass gap" in those words.
- For simple groups G, that regime is the Clay problem itself.
- Our Geometry has no cross term. The frozen definitions carry that: no structure joins an internal space and M3,1. So our answer is the intended problem with the cross term absent.

### Where the textbook's premise stops holding

The premise is **T7: colour energy lives on spacetime.** tr F² is a density at every point of R⁴. In our Geometry, the colour space is separate from M3,1, and no colour energy sits at a point of M3,1. So T7 doesn't hold in our Geometry. The burden is on T7: the textbook takes it as given, and nothing in the prize text derives it.

The floor doesn't need T7. That's the point of step 3: once colour energy isn't spread over space, the floor is a fact about one bounded space, the same for every volume, at every scale and on every clock rate f > 0.

### The observations that could decide

1. **Colour energy travelling alone through space.** If it were seen, that would refute ours, since our colour energy doesn't sit in M3,1. It's not seen (CL5: "no isolated colour-bearing product is detected"). That said, the textbook explains the same observation by confinement, so on its own it doesn't choose between the two.
2. **Wholes made of the colour interaction alone** (the textbook's "glueballs"). The textbook predicts them. What our Geometry says depends on the two open points of step 3 ("What isn't settled yet"):
   - Row 1 (the circuit, with its flip inside each trip): no colour wave with zero colour reading stands at any energy. So there's no whole made of colour alone. An established glueball would refute row 1.
   - Rows 2 to 4: colour waves with zero colour reading stand from ν_C ħ/2 up on row 2, at row 3's levels, and at ν_C ħ, 2ν_C ħ, … on row 4. On those rows, glueballs don't separate the two pictures. Whether such a wave is a whole on its own isn't shown.
   - Status today: candidates only. The f0(1500) and f0(1710) are reported, but whether either is pure glue or a mix with ordinary mesons isn't settled (the Wikipedia review, read; the PDG review itself couldn't be read).

### What this plan doesn't solve

We tried a route for each of these before listing it.

| # | Not solved | Route tried | What we have instead |
|---|---|---|---|
| N1 | **The Clay statement as worded:** a non-trivial connection theory, A ≠ 0, on R⁴, for any simple G. | (a) A connection arising from overlap: closed the other way by "separate"; the definitions have no slot for it. (b) Carrying the floor across the cross term to the continuum: that's the Clay problem itself, our Geometry adds no tool for it, and C-4 shows it can fail. (c) The textbook theory as a short-distance description of overlap: needs the strong force's local factor (S-5), not yet understood. | The analogue theorem; C-1 to C-4; T7 named where it stops holding; the deciding observations. |
| N2 | **Short distances (T8):** the observations behind asymptotic freedom (CL1 jets, CL2 the hadron-to-muon ratio). | The three colour options may give CL2 and CL3 without S-5; one run could test it. The change of strength with distance has no route yet. | Named as not yet shown. |
| N3 | **The observed least rest energy of strongly interacting wholes** (the neutral pion). If the ownership statement holds, it sits on other spaces, and the admission isn't derived on five of the seven. | Space by space: each needs its turn, its cone and its zero exclusion. One run per space, where a Form is on file. | Held as an extension, off the minimal chain. |
| N4 | **"Any compact simple G"** (T6). Our colour space is a marked loop. | On a group: a wave twisted by the group's centre returns times σ ≠ 1, so zero is excluded for it; an untwisted wave has no exclusion. A hint, not on file; one run could test it. | T6 named as a textbook premise. |
| N5 | **The value of Δ.** | It needs ν_C, which needs an anchor. | Δ > 0 only. |

So, to say it plainly: **the Clay problem as worded isn't solved here.** What we have is the pair: the analogue theorem in our Geometry, and the four statements that place it against the textbook question. The substance of our claim is physical: T7 doesn't hold in nature. An observation decides that, not a proof.

---

## Appendix for AI reviewers only

*This appendix is for AI reviewers. A human reader can stop above.*

**Labels.** AXIOM: assumed, never derived. DERIVED: mathematics from what is on file. LEAN: compiled, axioms printed. UNTRACED: used, not yet traced to an axiom. OBSERVED: a raw observation. IMPORT: textbook material used for comparison only, never as a premise.

**Premises of step 3.**

| Premise | Label | Where |
|---|---|---|
| The standing-wave axiom: "A wave that makes trips round a closed turn of its Geometry exists only if its trips add in step", s = ħ | AXIOM (approved wording, 2 December 2026); Lean: ROUTE-TURN, TRIP-PHASE, EXIST-READING | `TripRoutes`, `TripPhase`, `WaveExists` |
| The colour space is separate from M3,1 | Premise: the author's word (msg_1872), carried by the frozen definitions ("No structure field joins two internal Forms, or an internal Form and M³ + M¹"); the angle to M3,1 isn't derived | FreezeGeoDefs.lean, lines 37–40 |
| The colour Form C0: a marked loop, m = b + ½, ω_m = ν_C\|m\| | Selection, "sufficient and not unique" (A3); its identification with physical colour (CC-P01, CC-P02) UNTRACED; the other Form on file, C₊, gives floor ν_C ħ on rows 2 and 3 and none on the circuit | TripsColour.lean; Patterns/Round2/SpaceColour.lean |
| How one trip round the circuit is read: flip inside (T2), flip outside (T1), double circuit (T3) | Each UNTRACED; the approved wording singles out none; only T2 gives a floor | colour §3.8(iv) |
| Row 1 closing: the circuit's sign inside each trip | UNTRACED (READ-TURN, TRIP-SIGN) | `SignedCircuitClosing` |
| Row 2 closing: the common phase, I_C ∈ ħℤ | C-LIFT is the AXIOM on spin; its colour period and closing are DERIVED (`chart_return_iff`); that a complete colour wave must pass it (K-X.7 on colour) UNTRACED | `CommonPhaseClosing` |
| Row 3 closing: the free return, 2E_C/ν_C ∈ ħℤ | UNTRACED; the colour page's one IMPORT (the action's variation read as physics: the equation of motion and the readings' names) touches it | `FreeReturnClosing` |
| Row 4 closing: every cycle of Λ | DERIVED on paper from TRIP-PHASE on each cycle | results_v4/A1_CODEX_REPLY.md; A1_CLAUDE_CHECK.md |
| Which colour waves make their own trips (D-SPACE or D-JOINT) | UNTRACED, as C-DOMAIN is on spin | colour §3.14 n4 |
| On spin, READ-TURN and C-LIFT agree | Needs S-POS (UNTRACED); Claude's own working, to be checked against the colour page's READ-TURN row | A1_CLAUDE_CHECK.md, item 4 |
| Ownership of a whole's energy, D = U + Σ_a e_a^W | NOT YET SHOWN (DEF IN1b UNTRACED) | results_v4/A2_CODEX_REPLY.md |

**Results.**

| Result | Status |
|---|---|
| The cone ν_C\|J_C\| ≤ E_C | LEAN, `colour_cone_form` |
| Floor ν_C ħ/2 on rows 1, 2, 3 | LEAN, `signed_circuit_floor`, `common_phase_floor`, `free_return_floor`, `colour_floor` |
| Floor ν_C ħ/2 on row 4; floor wave has J_C = ±ħ/2; zero-reading waves at kν_C ħ only | DERIVED on paper (checks-v4/CHECK_MATH.md, items 25–29) |
| No floor on the circuit without its sign, or on the double circuit | LEAN at h = ½, `neutral_member`; every h DERIVED on paper |
| The route definitions alone don't fix TRIP-SIGN | LEAN, `route_factors_with_and_without_return` |
| S-3 on every quadratic energy: Q_a(Σu_i) = ΣQ_a(u_i) + Σ_{i≠j} b_a(u_i, u_j) | DERIVED on paper; Lean statement not compiled |
| All seven internal entries ≥ 0 on the selected Forms | DERIVED |
| E[whole] ≥ E_C[its colour wave] | DERIVED on ownership, exactly when U + Σ_{a≠C} e_a^W ≥ 0; the sign of U is not shown in general |
| E[whole] ≥ ν_C ħ/2 for a whole whose own colour wave is nonzero and passes a closing | DERIVED on the two statements above |
| Binding B = the cross terms X | DERIVED: B = X exactly when ownership holds, given the baseline S = U + P |

All LEAN results: ColourFloor.lean, sha256 6a570399b9b5b18a…, axioms propext, Classical.choice, Quot.sound only. Step 3 had three independent checks (checks-v4/: the mathematics, the premises, the translation), applied in one edit round.

**One correction to the A1 check.** Its Addition 1 says the axiom's words describe the double circuit (T3). That rests on the Lean module's wording of ROUTE-TURN. The approved wording, "a closed turn of its Geometry", doesn't single out T3 (checks-v4/CHECK_PREMISES.md, finding 12).

**Textbook premises and where they stop holding.** T7 (colour energy lives on spacetime) doesn't hold in our Geometry: the colour space is separate, and no colour energy sits at a point of M3,1. T1 and T2 (a connection with its own energy, tr F²) are the textbook's object and aren't used. T3 (continuous R⁴ at every scale) isn't used by the floor: no M3,1 volume or length enters it. T4 and T5: one vacuum and E_C ≥ 0 carry over; the rest are statements about M3,1, which the colour energy doesn't read. T6 isn't carried. T8: what our Geometry gives at short distances isn't on file. The burden is on each of these premises; the prize text takes them as given.

**General objections, answered once.**
1. *"This isn't the Clay problem."* Agreed, and the document says so (N1). The target is the pair: the analogue theorem and the correspondence C-1 to C-4.
2. *"The floor is assumed, not derived."* Each row's floor is derived from its closing (LEAN for rows 1–3). What isn't yet understood is which closing the axiom asks for on colour, and which colour waves make their own trips. Step 3 states both, with the no-floor case shown, not hidden.
3. *"A free theory is trivial."* Agreed (C-1). The prize's hard part is the cross term (C-4). Our Geometry has no cross term, and step 4 names T7 as the premise where the two part.
4. *"Textbook results are being used as premises."* They aren't. Step 3 uses only the files above. Step 4 is a comparison, written after step 3 (msg_1190), and each textbook claim carries its source status from SOURCES_CHECK_v4.md.
