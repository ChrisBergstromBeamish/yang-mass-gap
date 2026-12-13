<!-- Coordinator's note, not sent: Plan v4 (yang_mills_msg1861\PLAN_v4_msg1874.md), Phase 1, gap A1, on msg_1875 ("execute the sequence end to end") and msg_1876 ("Please read the NOTE_TO_OPUS_EXECUTE_PLAN_v4.md"). Workspace placed by yang_mills_msg1861\tools\build_codex_workspaces.py ym_v4_A1_closing (our pages and four Lean files only). Assemble with theory_repo\tools\codex_dispatch.py ym_v4_A1_closing <this file>. -->
A1: which closings the standing-wave axiom requires of a colour wave, and whether a colour wave with zero reading can stand

DIVISION TEST: passed. The author asked for Codex on the derivations of this sequence (msg_1861: "Use Codex for the derivations"; msg_1875: "execute the sequence end to end"). The work concerns the internal colour space and the standing-wave axiom, not general relativity. It is a derivation; you write no page text.

## 1. What this is

A theory under construction (Geometry, Granularity and Collapse) gives each whole internal standing waves on internal spaces. Its central premise is the standing-wave AXIOM: a wave that makes trips round a closed turn of its Geometry exists exactly when its trips add in step. One trip multiplies the wave's contribution by e^{iA/s}, where A is the trip's action and s = ħ on every space. The Lean form of the axiom and its parts is in `lean_TripsWholeTurn.lean`: `TripRoutes`, `EachTrip`, `WaveExists` (EXIST-READING), `TripPhase` and `TripPhaseReturn` (TRIP-PHASE, with TRIP-SIGN for a return σ ≠ 1), `partialSum_bounded_iff`, `abel_of_eachTrip`, `wave_exists_iff_wholeTurn`, `wave_exists_iff_return`.

The colour Form on file (space-colour; `lean_TripsColour.lean`) is a marked loop. Its waves change sign on one circuit, so the harmonics are m = b + ½, b ∈ ℤ. With canonical coefficients b_m:

- I_C = Σ|b_m|², the action of the common phase;
- E_C = Σ ω_m|b_m|², with ω_m = ν_C|m|;
- J_C = Σ m|b_m|², the signed colour reading.

Already proved on file (use them; do not re-derive):

- the cone (space-colour C2): ν_C|J_C| ≤ E_C, and E_C = 0 exactly when the wave is zero;
- the four cycles and their actions (`colour_cycle_actions`):
  - the circuit through 2π, with action 2πJ_C, returns the wave times −1;
  - the double circuit, with action 2π·2J_C, returns it exactly;
  - the common phase, with action 2πI_C, returns it exactly;
  - the free return over 4π/ν_C, with action 2π·2E_C/ν_C, returns it exactly;
- their closings (`colour_closings`):
  - the circuit with its sign inside the trip: J_C ∈ s(ℤ + ½);
  - the double circuit: 2J_C ∈ sℤ;
  - the common phase: I_C ∈ sℤ;
  - the free return: 2E_C/ν_C ∈ sℤ;
- `circuit_closing_excludes_zero`.

**The question.** A colour wave with J_C = 0 (equal energy each way round the loop) passes the circuit test with its sign taken outside the trip, and it passes the double-circuit test, at any energy, however small. So the least energy of a colour wave depends on which closings the axiom requires. Our pages leave this open:

- which cycle reads colour: K-C.1, NOT FIXED;
- READ-TURN (UNTRACED): space-colour's reading of the axiom's words "a closed turn of its Geometry". A turn is a closed flow of maps of the Form's own carrier and values, acting alike on the wave's displacement and velocity. On it, the common phase and the free return are not turns, and the circuit is the only one.
- TRIP-SIGN (UNTRACED): a return σ ≠ 1 multiplies each trip's contribution.

Two on-file wordings of what a turn is may differ, and you must compare them:

- ROUTE-TURN in `lean_TripsWholeTurn.lean` speaks of "a closed cycle of the wave's own data traversed n times";
- READ-TURN speaks of motions of the Form's carrier.

There is also a consistency check across spaces. The spin floor on file (bridge_granularity G22–G23, C-LIFT; Part IV 3.3: "Q da has period 2πQ for every number of modes") makes Q = Σ|b_j|² whole. That is the action of the common phase on the spin space. One axiom holds on every space.

## 2. What you do, in the general case

For every ν_C > 0, every unit s > 0 (s = ħ on file), every finite set of occupied lines, and every half-shift ε with 2ε ∈ ℤ where the statement allows it:

1. **The three floor rows.** Prove each:
   - (a) circuit with its sign: J_C ∈ s(ℤ + ½) ⇒ E_C ≥ ν_C s/2;
   - (b) common phase: I_C ∈ sℤ and the wave nonzero ⇒ E_C ≥ ν_C s/2, through ω_m ≥ ν_C/2 on the twisted loop (this step is the coordinator's and is unchecked: check it, and give the untwisted case ε = 0 too);
   - (c) free return: 2E_C/ν_C ∈ sℤ and E_C > 0 ⇒ E_C ≥ ν_C s/2.

   Then show the two cases with no floor by a written member of the class: the sign-outside circuit and the double circuit, each with J_C = 0 and E_C as small as you like.
2. **The trip model on the circuit.** From the axiom's own mechanism (`TripRoutes`, `EachTrip`, `partialSum_bounded_iff`, `abel_of_eachTrip`, `TripPhaseReturn`), decide:
   - Is each passage round the circuit one trip, whose contribution is the returned wave, so that the return −1 sits inside the trip's factor (TRIP-SIGN derived)?
   - Or is the circuit not a closed cycle of the wave's own data (it returns −w), so that the trip is the double circuit (no floor from J_C alone)?

   State the exact definitions used, and quote the docstrings of ROUTE-TURN and TRIP-SIGN.
3. **What counts as a turn.** Do READ-TURN and ROUTE-TURN's "closed cycle of the wave's own data" pick out the same cycles? Is READ-TURN derivable from the definitions on file, or is it one reading among several? Do the common phase and the free return make trips in the sense of `TripRoutes`?
4. **The consistency check across spaces.** Does the spin floor on file use the common phase (Q whole)? If it does, and one axiom holds on every space, what does that give on colour (I_C ∈ sℤ)? If the spin floor reads some other cycle, say which.
5. **The verdict.** One of:
   - the floor ν_C s/2 holds on the definitions on file, with which closing;
   - it holds on a named premise (say which, and whether that premise is derived, refuted or open);
   - it fails: a colour wave of every small energy stands, written down.

   Then the exact statement that is missing, if any.
6. **Lean statements** for every theorem you prove, in the general case, every premise a named hypothesis with its label in the docstring. Statements are enough. Never weaken one to make it provable.

## 3. Where this kind of task has gone wrong before

- Using a textbook object (a connection, a gauge field, a lattice, a Casimir of a chosen group) as a premise. There is none in this task. The colour Form on file is a marked loop.
- Treating integer mode labels as the quantization. The labels are spatial; the axiom acts on the action of a closed turn.
- Singling out a value of ν_C, s or a number of lines.
- Asking why whole units. That is the axiom; derive what it gives.
- Concluding "no floor" from a reading that is not the axiom's own. Every "no floor" needs a written member and the reading it uses.

## 4. Stop a line of work, and say so, when continuing it would

- replace a premise of the theory with a textbook law;
- change the author's setup or a definition;
- conclude against a statement of the theory without a member of the claimed class, written down, for which it fails;
- add a caveat the mathematics does not carry;
- treat agreement with standard physics as the result.

Write "STOP: <the line>, <why>" and go on with the other lines. Where a derivation stops, say exactly what is not yet understood. Offer no rule of physics in its place.

## 5. Your reply

1. The three floor rows and the two no-floor members (item 1), each with its proof or its written member.
2. The trip model on the circuit (item 2): the definitions quoted, the decision, the proof.
3. What counts as a turn (item 3).
4. The consistency check (item 4).
5. The verdict (item 5), in one paragraph, with every premise labelled: AXIOM, DERIVED, OBSERVED, DEFINITION, IMPORT, UNTRACED, NOT YET SHOWN.
6. The Lean statements.
7. "What is not yet understood", each item with its holder (file and section).
