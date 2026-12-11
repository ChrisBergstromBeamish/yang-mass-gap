# CHECK: the premises, and watering down both ways. Step 3 of FOUR_STEPS_v4.md

Claude (Opus), 10 December 2026. One of three independent checks. No page text is written here; each finding gives the draft's exact text and the exact text to put in its place.

**Read:** `FOUR_STEPS_v4.md` (Step 3); `results_v4\A1_CODEX_REPLY.md`, `A1_CLAUDE_CHECK.md`, `A2_CODEX_REPLY.md`; `PLAN_v4_msg1874.md`; the scrubbed pages in `ym_v4_A1_closing\ws_empty\` and `ym_v4_A2_binding\ws_empty\` (the colour, spin, standing-waves and Part IV pages, the Granularity bridge, `lean_TripsWholeTurn.lean`, `lean_FreezeGeoDefs.lean`). For the author's words on "separate" (msg_1871, msg_1872): `PRIZE_QUESTION_msg1869.md`, and `NOTE_TO_OPUS_EXECUTE_PLAN_v4.md` ("Use "separate" (msg_1872)"). I didn't read the other two checks.

**In short.** 23 findings: 7 WEAKER, 6 STRONGER, 10 MISLABELLED. The theorem and its four rows are right, and the draft never says the prize is solved. The largest findings:
- **12 (WEAKER).** The draft gives an assistant's Lean wording as "the axiom's words". From that, it reads the double circuit (no floor) as what the axiom says. The author's approved words don't single it out, and the colour page holds all three ways of reading one trip as untraced. This disagrees with the A1 check's Addition 1; see the note after the findings.
- **15 (STRONGER).** "exactly one thing we haven't derived" leaves out the domain clause, which the spin floor shares, and the choice of Form.
- **2 (MISLABELLED).** "Separate" is a premise: the author's word, carried by the frozen definitions. The draft gives it as something the frozen definitions "say". They say only that no structure joins the spaces and that the "+" claims no coupling. The colour page says the angle "is not yet defined".
- **9 (MISLABELLED).** The colour page's one import (the action's variation read as physics, with "the readings' names") isn't named. It touches the name "energy" for E_C and row 3.

---

## Findings, in the order of the draft

### The translation

**1. MISLABELLED. Item 2: going from a whole to its colour wave isn't marked.**
- Current: `2. **The least energy Δ** becomes the least energy a colour wave the axiom admits can have.`
- Replacement: `2. **The least energy Δ** becomes the least energy a colour wave the axiom admits can have. Going from a whole (item 1) to its colour wave uses the step under "The whole's energy" below, which rests on the ownership statement, not shown yet.`
- Why: item 1 makes an excitation "an admitted whole", and item 2 asks about colour waves. The link between the two is (E-W), which A2 gives "on a named premise": ownership is NOT YET SHOWN (A2 §5). The translation uses it without saying so.

**2. MISLABELLED. Item 3: "separate" is a premise, and the frozen definitions don't say it in that word.**
- Current: `The colour space is separate from M3,1. The frozen definitions say so:`
- Replacement: `The colour space is separate from M3,1. That's a premise: the author's word ("Let's use separate", msg_1872), and the frozen definitions carry it:`
- And add at the end of item 3: `The angle between the colour space and M3,1 isn't derived; the author is "99% sure" each internal space is orthogonal to M3,1 (msg_1872).`
- Why:
  - The quote is word for word right (`lean_FreezeGeoDefs.lean`, lines 38–40; the draft's '+' for the source's "+" is ordinary nesting of quotes).
  - It says "No structure field joins" the spaces (a Lean slot, "the word never names a physical thing here", lines 34–35), and the "+" "claims no" coupling. That is a claim left out, not a claim of absence.
  - The colour page puts the same sentence beside "The angle between K C and any other space, or M3,1, is not yet defined (GEO-X-17)", with the author's 6 December words "We assume possibilities exist unless we can prove they can't" (colour §3.1(v), line 197; also line 157 and `idx_unify_strong.txt` line 385).
  - The author's later word (msg_1872) puts orthogonality to M3,1 at 99%, and Plan v4 §5 lists "separate" among "the premises".
  - The result keeps its full strength on the definitions as frozen. Only its label changes.

**3. STRONGER. Item 3: "every clock" is wider than the pages state.**
- Current: `on every clock.`
- Replacement: `on every clock rate f > 0.`
- Why:
  - The colour page states every result for "every clock rate f > 0" (line 21), and A2 says "at every f>0".
  - The frozen definitions let f be complex: "C6: f is valued in ℂ (… F < 0 gives f = ±i√(−F) for an observer on a platform)" (`lean_FreezeGeoDefs.lean`, line 27). Nothing on file covers that case.
  - The same change is needed in the theorem; finding 8 does it.

**4. WEAKER. Item 3: the second half of step 1's item 4 ("however finely you look at it") is left out, though the same definitions give it.**
- Current: `it has for every volume and`
- Replacement: `it has for every volume and every scale of M3,1, and`
- Why: the colour Form's energy reads one datum on the colour loop and takes no argument from M3,1 (`InternalForm.energy`, lines 190–195; A2: "No external volume measure was chosen"). So neither the size of a region nor any scale of M3,1 enters it. The draft translates only the volume.

**5. MISLABELLED. Item 5: a textbook identification is used as a reason.**
- Current: `In one geometry, A is the cross term between an internal space and M3,1, and our spaces are separate.`
- Replacement: `A compares the internal space at one point with the one at the next (step 2), and no structure in the frozen definitions joins an internal space to M3,1.`
- Why:
  - "In one geometry, A is the cross term" is the Kaluza–Klein form, which came in through `PRIZE_QUESTION_msg1869.md`. Part IV labels Kaluza–Klein "IMPORT, the comparison side only; not used" (line 505).
  - "Cross term" also clashes with S-3's cross terms between shares, three sections below.
  - The replacement uses only step 2's own description of A and the frozen definitions.

### The colour space on file

**6. MISLABELLED. "It's enough" doesn't say for what, and the selection's label is missing.**
- Current: `This Form is a selection: it's enough, and it isn't the only possible one (A3).`
- Replacement: `This Form is a selection (A3): it meets every target on file, no observation on file reads a colour wave, and nothing on file picks it out as colour's own (untraced). It isn't the only Form that does this.`
- Why: the colour page reads "sufficient" as meeting "the four targets that are mathematics on a Form", while "no observation on file reads a colour wave through any equation of this theory" (line 156). Its table gives "CC-P01, CC-P02 … UNTRACED, selected" (§3.1 table). A1 Codex: "UNTRACED as a physical selection".

**7. WEAKER. The other Form on file, and what it gives, is left out.**
- Add after finding 6's replacement: `The other one on file is the plain loop, with no flip. On it, the common phase and the free return give a floor of ν_C ħ, and the circuit gives none.`
- Why:
  - Colour §3.1(iv) names C₊, "the periodic loop with zero mean", which "meets the same targets".
  - A1 Codex ("Untwisted case") proves the common-phase floor ν_C s on it. The A1 check (item 1) adds the free return's floor ν_C s and the circuit's lack of one.
  - Without these, a reader can't see how much of the floor survives under premise A3.

### The theorem

**8. MISLABELLED. The theorem doesn't name its load-bearing premises.**
- Current: `**Theorem.** Take every ν_C > 0, every finite set of occupied lines, every clock and every volume of M3,1.`
- Replacement: `**Theorem.** On the standing-wave axiom, with its one unit ħ, and on the colour Form above, take every ν_C > 0, every finite set of occupied lines, every clock rate f > 0 and every volume of M3,1.`
- Why: each closing in the table is what the axiom gives on that cycle in the unit ħ (`colour_closings`; colour §3.8 table: "The standing-wave axiom | AXIOM …"; "One unit, s = ħ | FIXED on file (… AN-1); ħ OBSERVED"). The theorem holds on the Form C0 only (colour §3.1 table: without CC-P01/CC-P02, "the statements on C0 hold for C0 only"). The f > 0 part is finding 3.

**9. MISLABELLED. The colour page's one import isn't named. It touches row 3 and the name "energy".**
- Current (table, row 3): `| 3. the free return | 2E_C/ν_C ∈ ħℤ | ν_C ħ/2 | from the floor up |`
- Replacement: `| 3. the free return (the wave's own motion in time, from its equation of motion, which the colour page lists as an import) | 2E_C/ν_C ∈ ħℤ | ν_C ħ/2 | from the floor up |`
- And add at the end of the readings bullet (after `E_C = ν_C Σ|m||b_m|².`): ` E_C is the Form's energy as the frozen definitions define it. The colour page lists one import under the readings' physical names: the action's variation read as physics.`
- Why:
  - Colour §3.1 table (line 201): "The variation of the action read as physics | IMPORT | the equation of motion and the readings' names | (i) is mathematics about stationary points of S C".
  - The A1 check (item 6, and its verdict, row 3) asks for this label on row 3.
  - The frozen definitions give every Form an `energy` (DEFINITION; the quadratic class QUAD is UNTRACED, lines 18–19). So the label sits on the physical names, not on the mathematics. The floor on E_C is unchanged.

### What isn't settled yet

**10. MISLABELLED. The quoted words are the Lean module's wording, not the author's.**
- Current: `- The axiom's words are "its internal turn, a closed cycle of the wave's own data".`
- Replacement: `- The axiom's words, as the author approved them: "A wave that makes trips round a closed turn of its Geometry exists only if its trips add in step." Our Lean files write the turn as "its internal turn, a closed cycle of the wave's own data".`
- Why: the author's wording, "word for word", with his "yes" of 2 December, is in `idx_attr_standing_waves.txt`, lines 90–92. The phrase "a closed cycle of the wave's own data" is ROUTE-TURN's in `lean_TripsWholeTurn.lean` (lines 24–26), an assistant's formal statement. The colour page reads "the axiom's words "a closed turn of its Geometry"" (§3.8(iv), line 251; §3.14 n1).

**11. MISLABELLED. READ-TURN also moves the wave's values, and the spin account needs that.**
- Current: `allows only motions of the loop itself. On the colour loop, that's just the circuit.`
- Replacement: `allows only motions of the space itself, of its loop and of its values, acting alike on the wave and on its rate of change. The colour wave's value is one real number, which can't be turned continuously, so on the colour loop that's just the circuit.`
- Why: READ-TURN is "a closed flow of maps of the Form's own carrier and values, acting alike on the wave's displacement and its velocity" (colour §3.8(iv)). On C0 the values admit no continuous map (`continuous_unit_sign_const`). Without the values, the next bullet's reason ("because the spin wave is complex") doesn't follow: on spin, it's the turn of the value that makes the common phase a READ-TURN turn (A1 check, the note under item 3).

**12. WEAKER. The double circuit is read as what the axiom says, which makes the floor look weaker than the pages show.**
- Current: `One circuit returns the wave flipped (−w), so the closed cycle of the wave's own data is the double circuit, and that gives no floor. The floor then needs the flip to sit inside each trip (TRIP-SIGN, untraced).`
- Replacement: `One circuit returns the wave flipped (−w). There are three ways to read one trip round it, and none is traced. The flip can sit inside each trip, which gives the floor (row 1, TRIP-SIGN). It can be left outside the trip. Or one trip can be the double circuit, where the wave's own data first come back. The last two give no floor. The Lean wording, "a closed cycle of the wave's own data", points to the double circuit. The author's words, "a closed turn of its Geometry", don't single it out: the single circuit is a closed turn of the loop.`
- Why:
  - The colour page's own words: "the circuit, with reading J C , least trip 2π returning −1, least closed trip 4π". Its table labels T1, T2 (TRIP-SIGN) and T3 (TRIP-CLOSED) each UNTRACED (§3.8(iv) and table, lines 251–260). Its summary says "whatever one trip is taken to be" (line 171).
  - The standing-waves page's account of the axiom: "go round a closed turn of the space's Geometry and come back. Each time round is one trip" (line 89).
  - The draft's step from the Lean wording to "the double circuit" follows the A1 check's Addition 1. That rests on the wording of finding 10, so it puts an assistant's formal statement in the axiom's place (rule 7). The draft then says the floor "needs" a premise beyond the axiom's words, which the pages don't carry.

**13. WEAKER. C-LIFT's working on colour is already on file. Only its application is missing.**
- Current: `Its sentence names no space, but the files only apply it to spin.`
- Replacement: `Its sentence names no space. The files apply it to spin. On colour they've already worked out its period, 2πI_C, and proved its closing, I_C ∈ ħℤ; what they don't yet say is that a complete colour wave has to pass it.`
- Why: Part IV §3.3(iii): "The reduced two-form I da, of period 2πI on any pair of canonical modes, is calculated; which comparison makes it physical is each space's stop". Colour §3.8(ii): "the common-phase closing is I ∈ sℤ (`chart_return_iff` PROVED, NOT PUBLIC)" (line 247). The A1 check, item 4 correction (i): leaving this out "makes the colour transfer look weaker than the spin floor by more than it is".

**14. MISLABELLED. The account of spin is the A1 check's own working, still to be checked, and it differs from a line of the colour page.**
- Current: `On spin the two readings agree, because the spin wave is complex. On colour they come apart, because the colour wave is real.`
- Replacement: `On spin the two readings agree, because the spin wave is complex: turning its value is itself a motion of the space, and that turn is the common phase. On colour they come apart, because the colour wave is real. This is the A1 check's own working, still to be checked: the colour page's table says READ-TURN rules out the common phase "on every space", and on spin this says it doesn't.`
- Why: the A1 check marks it "Claude's own derivation, not on file; to be checked" (note under item 3; item 4 correction (ii); its verdict: "item 4, Claude's derivation, to be checked"). The colour §3.8 table, READ-TURN row: "the common phase and the free return are excluded on every space" (line 258).

**15. STRONGER. "Exactly one thing" leaves out the domain clause and the Form.**
- Current: `So the colour floor rests on exactly one thing we haven't derived: which comparison the axiom makes on a complete colour wave.`
- Replacement: `So, besides the choice of Form and which colour waves make trips of their own (on spin, which waves are complete is untraced too), the colour floor rests on exactly one thing we haven't derived: which closing the axiom asks of a complete colour wave.`
- Why:
  - The A1 check (item 4, "Exact parity"): "Colour row (b): the AXIOM, plus C-LIFT's comparison taken as colour's required comparison (K-X.7 on colour …; UNTRACED), plus colour's domain clause (UNTRACED, as C-DOMAIN is on spin)". The "exactly one premise" there is one premise *beyond the spin floor's own footing*, and that footing includes C-DOMAIN.
  - A1 Codex §7, row 4: "Which colour waves make their own trips". Colour §3.1 table: D-SPACE / D-JOINT, "which is physical: not yet understood".
  - "Closing" in place of "comparison" takes in how one trip round the circuit is read (finding 12), which is part of the same open question. The section's own opening question already uses "closing".

**16. WEAKER. The summary names only row 2 as a route to the floor.**
- Current: `If it's C-LIFT's, as on spin, the floor holds (row 2).`
- Replacement: `If it's C-LIFT's, as on spin, the floor holds (row 2). It also holds on the free return (row 3), on every closed cycle of the wave's own data (row 4), and on the circuit with the flip inside each trip (row 1).`
- Why: the A1 check's verdict says the floor "is DERIVED, sharp and general … on any one of four named choices". As written, the summary reads as if the floor hangs on C-LIFT alone.

**17. STRONGER. The summary's no-floor case leaves out the double circuit.**
- Current: `If it's the loop's own motion with the flip outside the trip, it doesn't.`
- Replacement: `If it's the circuit with the flip left outside the trip, or the double circuit taken as one trip, it doesn't.`
- Why: the A1 check's verdict says the no-floor case "holds on READ-TURN (UNTRACED) with T1 or T3, both UNTRACED". The draft's own bullet above, and its "Two closings give no floor", name both. The summary keeps only T1, which makes the no-floor case look narrower than it is.

**18. WEAKER. The one observation on file that bears on the flip is left out.**
- Add after `Nothing on file rules out the no-floor case, and nothing on file refutes any of the four rows.`: ` The one observation on file that bears on the flip is the neutron's fringe, which comes back only after two full turns (4π). There, a passage that returns the wave flipped carries its flip into what it adds to the sum, as in row 1, and not as when the flip is left outside. But that's a route an experiment opens, not a trip round an internal space, so it doesn't decide the colour case.`
- Why: spin page §3.6, line 270: "The neutron interferometer's fringe returns after 4π | OBSERVED (Werner and colleagues 1975; OPL-0410)". ANCHOR-EXT "registers no internal route" (standing waves, line 152). The A1 check (Addition 2 and its verdict) carries it as "the one datum on file that bears on the question", with that limit.

### The whole's energy

**19. STRONGER. S-3 is shown on the internal spaces, not on "any space".**
- Current: `on any space, the energy of a whole's total wave`
- Replacement: `on every internal space, the energy of a whole's total wave`
- Why: A2 §2 proves S-3 for a quadratic reading, "Fix any internal space a". For M3,1: "S-3 computes this difference for the external block only if a quadratic external energy is supplied" (A2 §3), and the frozen `Geometry.Ext` "has no external energy functional" (A2 §4 table).

**20. STRONGER. Item 3 reads as if ownership alone were enough.**
- Current: `3. **E[whole] ≥ E_C[the whole's own colour wave]** holds if the whole's energy is its entries, read on its own total waves, plus its M3,1 entry. That's the ownership statement, and it isn't shown yet. The M3,1 entry and the other six entries then have to add up to ≥ 0. The six are. The sign of the M3,1 entry isn't shown in general.`
- Replacement: `3. **E[whole] ≥ E_C[the whole's own colour wave]** holds on two statements. First, the whole's energy is its entries, read on its own total waves, plus its M3,1 entry. That's the ownership statement, and it isn't shown yet. Second, the M3,1 entry and the other six entries add up to ≥ 0; given ownership, that's the exact condition. The six are each ≥ 0, so an M3,1 entry ≥ 0 is enough. The sign of the M3,1 entry isn't shown in general.`
- Why: A2, equation (3): on ownership, "E_C[w_C(W)] ≤ D ⟺ 0 ≤ U + Σ_{a≠C} e_a^W", and "U ≥ 0 suffices given the six other internal signs".

**21. WEAKER. A2's answer on the binding, the plan's own gap A2, is left out.**
- Add at the end of item 3 (after finding 20's replacement): ` The energy page writes a whole's energy as its parts' energies plus a binding at its sign. If those parts' energies are the shares' own entries plus the M3,1 entry (not traced yet), the binding is exactly the cross terms of item 1, and that's the same statement as ownership. No page on file puts any energy outside the seven internal entries and the M3,1 entry.`
- Why: A2 §3, equation (2): "if the file's store sum is traced to S = U + P, then B = X ⟺ D = U + Σ_a e_a^W". A2 §3: the energy page "gives no derivation placing that term in a separate physical store outside the internal and external blocks … Neither passage establishes an additional reservoir". A2 §5 puts both in its verdict.

**22. MISLABELLED. "Colour-neutral" means two different things in Step 3.**
- Current: `4. **Colour-neutral wholes.** Where the shares' colour waves cancel completely, the whole's colour entry is zero, and the colour floor says nothing about that whole.`
- Replacement: `4. **Wholes with no colour wave.** Where the shares' colour waves cancel completely, the whole has no colour wave, its colour entry is zero, and the colour floor says nothing about that whole. That's not the neutral wave of the table: a neutral wave has J_C = 0 but isn't zero, and wherever it stands the floor holds for it.`
- Why: the table's "Neutral waves (J_C = 0)" are nonzero waves of positive energy. The colour page says "a colour-neutral reading can carry energy" (line 179). Item 4 uses the same word for complete cancellation (`complete_cancellation`, E[a + (−a)] = 0), which a reader could take for the table's neutral waves.

**23. STRONGER. "Its energy sits on other spaces" rests on ownership, and the page leaves where rest energy sits open.**
- Current: `Its energy sits on other spaces (Plan v4, F3).`
- Replacement: `If the ownership statement holds, its energy is the sum of its other entries: the other six spaces' and its M3,1 entry (Plan v4, F3).`
- Why:
  - A2 §4 ("Exact cancellation") gives only E[W] ≥ 0, under (E-W).
  - The colour page says "Where that rest energy sits is not yet understood", with the author's "For now, we don't know how the universe encodes the rest energy" (line 287; also line 179).
  - The replacement states only what ownership gives.

---

## Note on the A1 check's Addition 1 (finding 12)

The draft is faithful to the A1 check here, so finding 12 also disagrees with that check.
- Addition 1 says "the axiom's own wording describes T3", and that the colour page's "TRIP-CLOSED (T3) | UNTRACED" understates T3.
- Its only text is ROUTE-TURN's wording in `lean_TripsWholeTurn.lean`. That is the module's formal statement, written by an assistant.
- The author's approved wording is "a closed turn of its Geometry". The standing-waves page's account, "Each time round is one trip", and the colour page's "least trip 2π returning −1" treat the single circuit as a trip.
- Read against the pages, T1, T2 and T3 stand as the colour page has them: three readings, each UNTRACED, none singled out by the axiom's words. Addition 1's remark that ROUTE-TURN "does not exclude further half-trip routes" still holds.
- This changes no row of the theorem. It changes only which no-floor reading is called "what the axiom says": now, neither of them.

## Checked and found right

- **The theorem and its table.** All four closings, the floor ν_C ħ/2 on each, "The bound is reached" (action ħ on m = +½ passes all four, rows 1–4 checked by substitution), and the neutral column (row 1 none; rows 2 and 3 from the floor; row 4 charged at the floor and neutral from ν_C ħ). They match A1 Codex §1 and the A1 check (item 1, and item 5 C.1 for Λ). Each holds for every ν_C > 0 and every finite set of lines.
- **The no-floor witness.** |b_h|² = e/(2ν_C h) gives J_C = 0 and E_C = ν_C·2h·e/(2ν_C h) = e. This matches A1 Codex §1 and `neutral_at_every_energy`.
- **The cone** (proved, space-colour C2), the harmonics m = b + ½, and the readings I_C and E_C. They match the colour page §§3.2–3.3 and `colourI`, `colourE`.
- **The labels in "What isn't settled yet".** READ-TURN untraced, TRIP-SIGN untraced and C-LIFT "the axiom on spin" all match their sources (colour §3.8 table; `lean_TripsWholeTurn.lean` lines 36–38; Part IV §3.3 table and line 469; spin §3.7).
- **"Our files don't say yet"** is not watered down. Colour §3.14 n1 (UNTRACED; holder c6 (iii)); Part IV Conditions: on colour "the admission G a is not yet derived, and the least positive action on the wave domain is zero there (card c6)".
- **"Nothing on file rules out the no-floor case, and nothing on file refutes any of the four rows."** This matches the A1 check's verdict ("None of the four is derived, and none is refuted"; GATE 1 (ii)).
- **The whole's energy.** Ownership NOT YET SHOWN; the M3,1 entry's sign not shown in general; the seven internal entries ≥ 0 on the selected Forms (derived); S-3 proved (A2 §§2, 4, 5; `QuadraticMap.map_sum`, "ALREADY: no new proof"). Findings 19–23 fix the wording around these, not their labels.
- **The quote in translation item 3** is word for word (`lean_FreezeGeoDefs.lean`, lines 38–40).
- **"No volume of M3,1 enters the colour energy"** is derived on the frozen definitions (`InternalForm.energy` reads one datum on the Form's own carrier).
- **Translation item 4** claims only the one Form on file, and doesn't claim "any compact simple G". "Our colour space is one space" matches A2 on the colour page (AXIOM, registry 1.2).
- **Translation item 5** brings in none of T1, T2 or T7 as a premise; only its last sentence carries an import (finding 5).
- **No overclaim of the prize or of the axiom alone.** Step 3 never says the prize is solved, and never says the floor follows from the axiom alone, apart from the "exactly one" sentence (finding 15).
- **"Proved".** The theorem is proved on paper and checked line by line (the A1 check, with exact arithmetic on samples). Its Lean statements end in `sorry` and aren't compiled yet (A1 Codex §6). The draft makes no Lean claim. The LEAN section, when it's filled, has to say "not yet compiled" until it is (the note to Opus: "Call nothing verified before that").

## The premises Step 3 rests on, with their labels

| Premise | Label (source) | Where it bears in Step 3 |
|---|---|---|
| The standing-wave axiom: ROUTE-TURN, TRIP-PHASE, EXIST-READING | AXIOM (author's "yes", 2 Dec; colour §3.8 table) | every closing; the theorem |
| One unit, s = ħ | FIXED on file (AN-1); ħ OBSERVED, the anchor | every closing |
| ANCHOR-EXT | OBSERVED, provisional; "registers no internal route" | under the trip sums |
| The colour Form C0 (CC-P01/CC-P02) | UNTRACED as the physical selection; sufficient, not unique | the whole of Step 3 |
| The colour space itself (A2) | AXIOM (registry 1.2) | translation item 4 |
| The mark as a chart | DEFINITION (FREEZE-GEO-DEFS 2.1) | the circuit is a turn |
| The action's variation read as physics; the readings' names | IMPORT (colour §3.1) | row 3; the name "energy" (finding 9) |
| The Form's energy; the quadratic class | DEFINITION; QUAD UNTRACED | E_C; S-3; the seven signs |
| READ-TURN | UNTRACED | row 1; the no-floor case |
| TRIP-SIGN (T2) | UNTRACED | row 1 |
| T1; T3 (TRIP-CLOSED) | UNTRACED, each | the no-floor case |
| C-LIFT | AXIOM on spin (the library's identification) | row 2 |
| C-LIFT's comparison as colour's (K-X.7 on colour) | UNTRACED (card c6) | row 2 |
| Which colour waves make their own trips (as C-DOMAIN on spin) | UNTRACED; D-SPACE/D-JOINT "not yet understood" | rows 1–4 |
| Every closed cycle (Λ) as the selection | UNTRACED | row 4 |
| "Separate": no structure joins colour and M3,1 | DEFINITION (frozen) and the author's word (msg_1871, msg_1872); the angle not derived | translation item 3; "every volume" |
| The clock class | every clock rate f > 0 (colour page) | the theorem; translation item 3 |
| PARTS-ADD | DEFINITION | S-3 |
| A3.1 and BIND-ENTRY | AXIOM; DEFINITION | the whole's energy |
| Ownership (DEF IN1b) | UNTRACED; NOT YET SHOWN | the whole's energy, item 3 |
| The M3,1 entry's sign | NOT YET SHOWN in general | the whole's energy, item 3 |
| The Kaluza–Klein reading of A | IMPORT (Part IV, "the comparison side only; not used") | translation item 5, to come out (finding 5) |

**Laws and imports.** This check proposes no law and no rule. The unreviewed laws Step 3 rests on, all already on the law lists, are READ-TURN, TRIP-SIGN, T1, T3, CC-P01/CC-P02, K-X.7 on colour and the colour domain clause. The imports are the action's variation read as physics (colour §3.1), and the Kaluza–Klein reading in translation item 5, which finding 5 removes.

## Outside my part (for the mathematics or translation check; not in the tally)

- **J_C's description.** "J_C = Σ m|b_m|² (signed: energy one way round minus the other way)": the plan's cone has ν_C J_C = E₊ − E₋, so J_C is that difference divided by ν_C. Possible text: `(signed: ν_C J_C is the energy going one way round minus the energy going the other way)`.
- **Translation item 4, "its own cone and its own closing".** Rows 2 and 3 use the Form's least frequency (|m| ≥ ½), not the cone. A1 Codex ("Untwisted case") shows that a zero harmonic, q₀ = s, gives I_C = s with E_C = 0. So on another Form the common-phase floor also needs a least positive frequency.
