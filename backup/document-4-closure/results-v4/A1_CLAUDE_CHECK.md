# CHECK A1: which closings a colour wave must pass. Independent check of Codex's reply (Claude)

Checked: `codex_engine\exchanges\ym_v4_A1_closing\01\reply.md`, against the brief `theory_repo\codex_tasks\YM_V4_A1_WHICH_CLOSING.md`, the five page extracts in `ws_empty\`, and the four original Lean files in `CollapseFromObservation\` (TripsWholeTurn, TripsColour, TripsCycles, DefinedTurns). The `ws_empty` copies of the four Lean files are byte-identical to the originals (`cmp`, all four).

Every least energy and least neutral energy in items 1 and 5 was also checked in exact rational arithmetic (s = 1, ν = 1, lines m = ±½, ±3/2, action steps of ¼). The script is `HOME\AppData\Local\Temp\claude\57642094fb47eb23\382fe6f3-3adf-49c6-9722-3586205af9e3\scratchpad\a1_check.py`. It is only a check; the proofs below are general.

**In short.** Items 1, 3 and 6 are CONFIRMED. Item 2 is CONFIRMED, with two additions. Item 4 is CORRECTED: the reply's conclusion stands, but its reason and its comparison with spin are wrong. Item 5: no label in the reply is weaker than its source, and none is stronger. There are four omissions. One of them, the lattice Λ, adds a fourth case to the verdict.

---

## Item 1. The three floor rows and the two no-floor members: CONFIRMED

The setting is the colour Form C0, with every ν_C > 0, every s > 0, every finite set of lines and q_m = |b_m|² ≥ 0. Then I_C = Σq_m, J_C = Σ m q_m and E_C = ν_C Σ|m|q_m. These match TripsColour.lean `colourI`, `colourJ` and `colourE` (lines 67–75).

- **(a) The circuit with its sign.** If J_C = (k + ½)s, then |J_C| = s|2k + 1|/2 ≥ s/2, because 2k + 1 is odd. The cone gives E_C ≥ ν_C|J_C| ≥ ν_C s/2. A neutral wave is excluded by `circuit_closing_excludes_zero` (TripsColour.lean line 258). Correct.
- **(b) The common phase.** If I_C = ks and the wave is nonzero, some q_m > 0, so I_C > 0 and k ≥ 1 (since s > 0). The step |m| ≥ ½ is on file: colour page §3.2, `colour_lowest` ("½ ≤ |k + ½| for every k ∈ ℤ", PROVED, NOT PUBLIC). Multiply it by ν_C q_m ≥ 0 and sum: E_C ≥ (ν_C/2)I_C ≥ ν_C s/2. The coordinator's step, E_C ≥ (ν_C/2)I_C from |m| ≥ ½, is right for every finite set of lines. Correct.
- **(c) The free return.** If 2E_C/ν_C = ks with E_C > 0, then k = 2E_C/(ν_C s) is a positive integer, so E_C ≥ ν_C s/2. The cone (E_C = 0 exactly for the zero wave, brief §1) makes "E_C > 0" the same as "the wave is nonzero". Correct.
- **The witnesses.** Action s on m = +½ gives (I, J, E) = (s, s/2, ν_C s/2), which passes (a), (b) and (c). Action s/2 on each of m = ±½ gives (s, 0, ν_C s/2), which passes (b), (c), T1 and T3 and fails (a). This is TripsColour's `neutral_pair_closings` (line 294) at s = 1. Both substitutions were checked.
- **The neutral family at every energy.** Set b_h = b_{−h} = √(e/(2ν_C h)) for any e > 0 and any harmonic h ≠ 0. This gives J_C = 0, E_C = e and I_C = e/(ν_C h). The trip action is 0 on T1 and on T3, so the factor is 1, the constant route family has average z ≠ 0, and the wave exists. Correct for every ν_C > 0 and e > 0, and for every half-shift with 2ε ∈ ℤ, because then ℤ + ε is closed under m ↦ −m. The general support (split e/2 over each direction and set q_m = e_m/(ν_C|m|)) also checks: J_C = e/(2ν_C) − e/(2ν_C) = 0 and E_C = e.
- **The untwisted case.** The colour page names C₊ as "the periodic loop with zero mean" (§3.1(iv)). Its §3.2 table says: "on the periodic loop the harmonics are whole, m ≠ 0 at zero mean, lowest frequency ν". Then |m| ≥ 1, and row (b) gives E_C ≥ ν_C I_C ≥ ν_C s, reached by action s on m = 1. Correct. One addition the brief did not ask for: on C₊ the circuit returns the wave exactly, and J ∈ sℤ admits J = 0, so the circuit gives C₊ no floor. The free return through 2π/ν closes on E/ν ∈ sℤ and gives the floor ν_C s.
- **The Lean statements.** They are well formed against the source definitions. On the colour page (Appendix C), `Wave ε S n` is "∀ b ∈ S, 0 ≤ n b ∧ harm ε b ≠ 0", and `readE` is E/ν. The statements end in `sorry` and were not compiled, as the reply itself says.

No row rests on a chosen number. Each holds for every ν_C, s, finite set of lines and half-shift.

## Item 2. The trip model: CONFIRMED, with two additions

**The quotations and definitions match the source.** In TripsWholeTurn.lean, ROUTE-TURN is at lines 24–26, TRIP-SIGN at lines 36–38, and the `TripPhaseReturn` docstring at lines 189–193. Both are quoted exactly. The definitions also match: `TripRoutes` (lines 85–89: `amp : ℕ → ℂ`, `isOpen : ∀ n, amp n ≠ 0`), `WaveExists` (line 104), `EachTrip` (line 107), `TripPhase` (lines 197–200) and `TripPhaseReturn` (lines 194–195). As the reply says, `partialSum_bounded_iff` (145), `abel_of_eachTrip` (162), `wave_exists_iff_wholeTurn` (219) and `wave_exists_iff_return` (243) each take `EachTrip` or the phase as a hypothesis.

**The two families.** The families a_n = z vⁿ and z(−v)ⁿ both meet `TripRoutes`, which has only the fields `amp` and `isOpen`. Nothing there ties `amp (n+1)` to the datum the cycle returns. Their even subsequences agree. The argument is correct.

**Nothing on file fixes the one-passage factor for a cycle that returns −w.** Every place that touches it leaves it open:
- TripsWholeTurn.lean, lines 36–38: "TRIP-SIGN (**UNTRACED**, …) … No result of this module uses it with `σ ≠ 1`."
- attr-standing-waves §3.1, hypothesis table: "TRIP-SIGN: a return σ ≠ 1 multiplies each trip | UNTRACED".
- TripsCycles.lean, `cycle_wave_exists_iff` docstring: "TRIP-SIGN when `σ ≠ 1` (UNTRACED)".
- Colour page §3.8 table: T2 (TRIP-SIGN) and T3 (TRIP-CLOSED) are each UNTRACED.
- For spin, attr-standing-waves §3.3 lists as not yet shown "which turn reads spin (through 2π with the return −1, on TRIP-SIGN, or through 4π)".

**Addition 1: the axiom's own wording describes T3.**
- ROUTE-TURN's wording (TripsWholeTurn.lean, line 25) describes a trip as a traversal of "a closed cycle of the wave's own data traversed `n` times".
- READ-TURN's wording (colour page, Definitions) speaks of "a closed flow of maps".
- Colour §3.8(iv) gives the circuit's "least trip 2π returning −1, least closed trip 4π".

One circuit ends at −w ≠ w, so it is not a closed cycle of the wave's own data. On the circuit family, the trip these words describe is the 4π traversal. That is T3, with closing 2J_C ∈ ħℤ.

T1 and T2 each take a passage that is not closed as a trip. T2 adds TRIP-SIGN; T1 adds a reading of "closed" as closed on the carrier alone. ROUTE-TURN says the routes "include" the trips, so it does not exclude further half-trip routes. TRIP-SIGN is therefore not refuted.

So the colour page's label "TRIP-CLOSED (T3) | UNTRACED" understates T3, and the reply follows it (§5: "UNTRACED: … TRIP-CLOSED/T3 as the required trip"). On READ-TURN, T3 is what the axiom's words say, and a floor needs TRIP-SIGN on top of them. This finding works against the floor. It is reported because the mathematics gives it.

**Addition 2: an observation on file that the reply does not cite.**
- Spin page §3.6 table: "The neutron interferometer's fringe returns after 4π | OBSERVED (Werner and colleagues 1975; OPL-0410)".
- Bridge (the tensor document) §15: "A 2π physical spin rotation changes one path's sign and a 4π rotation restores it."

In this observation, a passage that returns −w carries its −1 into its route's contribution to the sum. For a route an experiment opens, that is TRIP-SIGN's form, and it goes against T1's form, which drops the sign.

It does not carry TRIP-SIGN to internal trips. ANCHOR-EXT "registers no internal route" (attr-standing-waves §3.1 table), and AP1's anchors "do not anchor this extension" (TripsWholeTurn.lean, lines 26–27). The reply's STOP ("deriving TRIP-SIGN from w ↦ −w, because `TripRoutes` contains no map from the returned wave data to the next route contribution") is therefore right as a statement about derivation. This observation belongs beside it, with its limit: it is the one datum on file that bears on the question.

## Item 3. What counts as a turn: CONFIRMED

**READ-TURN's wording.** Colour §3.8(iv): "READ-TURN (UNTRACED, the derivation's reading of the axiom's words "a closed turn of its Geometry"): a turn is a closed flow of maps of the Form's own carrier and values, acting alike on the wave's displacement and its velocity." In full (colour page, Definitions): "a closed flow of maps (φ_t, R_t) of the Form's carrier … and of its values (keeping their inner product), acting on profiles by u ↦ R_t u∘φ_t⁻¹, alike on displacement and velocity. UNTRACED." The reply's formula u ↦ R_t u∘φ_t⁻¹ is the page's own.

**Its status.** UNTRACED, in three places:
- Colour §3.8 table: "READ-TURN | UNTRACED (on the law list)".
- Colour §3.14 n1: "UNTRACED; holder: c6 (iii)".
- Colour card c6 (iii), `turns_of_geometry`: TO COME.

**The exclusion on C0.** Colour §3.8(iv) shows that READ-TURN excludes the common phase and the free return on C0. It uses `rotation_point_form`, by which a rotation of (x, ẋ/ω) is a map of the Geometry only where sin θ = 0, and `continuous_unit_sign_const`, by which C0's one real value admits no continuous map. Both are PROVED IN SCRATCH. The reply restricts its claim to C0, which is right.

**ROUTE-TURN against READ-TURN.** Read literally, ROUTE-TURN's "closed cycle of the wave's own data" admits the common phase, the free return, the double circuit and every cycle of Λ (§3.8(iii)). READ-TURN admits only the circuit family. The reply's comparison is right. It is also right that READ-TURN is one reading among several. Colour §3.8(iv) says "The test does not single READ-TURN out", and §3.14 n1 lists three other readings.

**Note for the colour page's holder (Claude's own derivation, not on file; to be checked).** The §3.8 table row says the common phase and the free return "are excluded on every space". That holds for Forms with real values: C0 and the oscillator Forms. It does not hold for K_S on its positive-frequency branch:
- The spin wave is complex. Spin §3.1: "a nonzero wave with Φ(z h_ξ) = e^{−iκξ}Φ(z)".
- The rotation of its value plane, Φ ↦ e^{−it}Φ, keeps the inner product, the admitted profiles and the action. So it is a turn under READ-TURN, of the same kind as the electric value-plane turn that the colour page accepts (§3.8(iv) and card c6 (iii), "Test").
- On the positive-frequency branch S-POS (bridge §09), this rotation multiplies every coefficient b_j by e^{−it}. There it is the common phase, and its reading is Q.

Item 4 uses this.

## Item 4. The spin floor's common phase: CORRECTED (the conclusion stands)

**What the reply gets right.** Its account of the spin floor is accurate:
- Θ = Q(dχ − a), with 2πQ for one common-phase circuit.
- Q da has period 2πQ on every projective line, for every D ≥ 2 (Part IV §3.3(i)).
- In G18–G20, the chart transition e^{iQφ/s} must be single-valued, so Q = ns.
- G22–G23 use E ≥ ω₀Q.

Part IV §3.2 does label "J = Q for a packet's own cycle (K-X.7)" UNTRACED. The reply's final label for row (b) on colour, UNTRACED, is right.

**C-LIFT's exact wording.** Bridge §09, the register row (= GRN-P06):
> "C-LIFT | New physical completion: a completed packet's canonical action curvature, expressed in one fixed action scale, must admit a globally consistent circle-valued phase comparison built from its existing coefficient phase geometry."

C-DOMAIN (GRN-P07):
> "Scope of the new admission law: apply C-LIFT to complete packets and to all admitted finite coefficient families, including their two-mode projective slices."

**Its label.** The library makes C-LIFT an AXIOM by identifying it with the standing-wave axiom:
- Part IV §3.3 table: "C-LIFT: the whole-turn condition on the leaf | AXIOM (the standing-wave axiom)".
- Part IV §7.4: "C-LIFT is the axiom in the tensor document's words | AXIOM".
- Spin §3.7: "C-LIFT is the standing-wave axiom (K-S.3)".
- attr-standing-waves premise table: "the Granularity document's C-LIFT is this axiom in its words".
- Part IV (the author's documents, listed): "its added admission law, now the axiom".

**Is C-LIFT stated for every space or for spin only?** On file it is stated for spin. The full answer has three parts:

1. **Its sentence names no space.** It says "a completed packet's canonical action curvature … built from its existing coefficient phase geometry". The mathematics of C-LIFT on colour is already on file:
   - Part IV §3.3(iii): the colour packet's coefficient phase geometry carries "The reduced two-form I da, of period 2πI on any pair of canonical modes, is calculated".
   - Colour §3.8(ii): on the band-pair leaf (`leaf_reading`) the page proves "the common-phase closing is I ∈ sℤ (`chart_return_iff` PROVED, NOT PUBLIC)". The reply does not cite this.
2. **Its source states it for spin.**
   - Bridge §01, System: "A classical wave Φ on the round internal domain K = SU(2) ≃ S³ with right character k = 1".
   - §09: "C-LIFT and C-DOMAIN are provisionally assumed true in this branch".
   - §17: "Universal coverage of all particle families. | The scale works across the admitted mode families tested here. Unconstructed internal attribute families are not certified."
3. **The library, which makes it the AXIOM, does not apply its comparison to colour, in so many words.**
   - Part IV §3.3(iii): "which comparison makes it physical is each space's stop (3.2 (I))".
   - Part IV §3.2(I): "Colour, flavour, inertia and the two coupling spaces: the wave domain is DEFINED and G a is MISSING, each stopped at its comparison of a complete packet".
   - Part IV, Conditions: "‘Whole units’ is the standing-wave axiom (AXIOM), read on a space whose turn and trip domain are given: today the electric and spin spaces. On colour, … the admission G a is not yet derived, and the least positive action on the wave domain is zero there (card c6)".
   - attr-standing-waves §3.3: "K C … The turn and the trip are prose only on these five spaces (GEO-X-15); which turn reads each attribute is part of each space's Form, chosen by its selector". Its TURN-a row is UNTRACED.

So on file, C-LIFT is the AXIOM on spin, and Part IV §3.3(i)–(ii) also states it for complex packets b ∈ ℂ^D. Its carriage to colour is not written. Row (b) on colour is **not** DERIVED on the AXIOM alone, and the reply did not water it down.

**Correction (i): parity with spin.** The reply locates the gap in K-X.7 alone. That makes the colour transfer look weaker than the spin floor by more than it is. The spin floor also carries an UNTRACED domain clause:
- Spin §3.7 table: "C-DOMAIN: which waves are complete | UNTRACED (K-S.4; EP-12)".
- Part IV's general floor A1 goes "through K-X.7 (UNTRACED)": §3.5 table ("A1: Q = nħ | DERIVED (with CAL …; through K-X.7)") and §3.7 table ("The standing-wave axiom's action floor (A1) | AXIOM, through K-X.7 (UNTRACED)").

Exact parity:
- **Spin floor:** the AXIOM (C-LIFT) and C-DOMAIN (UNTRACED).
- **Colour row (b):** the AXIOM, plus C-LIFT's comparison taken as colour's required comparison (K-X.7 on colour; card c6, to come; UNTRACED), plus colour's domain clause (UNTRACED, as C-DOMAIN is on spin).

They differ by exactly one premise: whether C-LIFT's comparison is colour's comparison. The reply should have said this, with C-LIFT's wording.

**Correction (ii): why the one-axiom check across spaces does not settle it.** This is Claude's own derivation from definitions on file, and the holder should check it.
- On K_S, the coefficient common phase on S-POS is the value-plane rotation of the complex wave, which is a turn under READ-TURN (the note under item 3).
- So on spin, READ-TURN and C-LIFT's coefficient-phase comparison give the same closing, Q ∈ sℤ. The spin floor holds on either reading.
- On C0 the two readings part. C0's one real value admits no continuous value map (`continuous_unit_sign_const`), so READ-TURN gives the circuit alone, while C-LIFT's words give I_C ∈ sℤ.

The spin floor therefore cannot decide which reading the axiom carries. Neither reading singles out a space: each is stated for every Form, and they differ on C0 only because C0's value is real.
- If the axiom's comparison is C-LIFT's, in C-LIFT's own words, row (b) follows on colour from the AXIOM and a domain clause.
- If it is READ-TURN's, row (b) does not follow.

Which of these the axiom carries is exactly what is not yet understood. Its holder is Part IV card c6, with colour card c6 (iii).

## Item 5. Watering down, both ways

**A. The reply's UNTRACED, OPEN and NOT YET SHOWN labels, against the sources.**

| Reply's label | Source | Verdict |
|---|---|---|
| READ-TURN UNTRACED (§3, §5) | colour §3.8 table; §3.14 n1 | matches |
| TRIP-SIGN / T2 UNTRACED (§2, §5) | TripsWholeTurn.lean lines 36–38; attr-standing-waves §3.1 table; colour §3.8 table | matches |
| T1 UNTRACED (§5) | colour §3.8(iv) and §3.14 n1′ | matches |
| T3 "as the required trip" UNTRACED (§5) | colour §3.8 table: "TRIP-CLOSED (T3) \| UNTRACED" | matches the page, but understates T3 (item 2, addition 1): ROUTE-TURN's "closed cycle of the wave's own data" and the page's "least closed trip 4π" describe T3 on the circuit family. This is weaker than the mathematics, and the correction runs against the floor. |
| K-X.7 on colour UNTRACED (§4, §5) | Part IV §3.2 table; §7.3 ("not yet understood what fixes it") | matches; the parity with spin is not stated (item 4) |
| CC-P01/CC-P02 UNTRACED as the physical selection | TripsColour.lean line 18 "CC-P01, CC-P02, **UNTRACED**"; colour §3.1 table | matches |
| C-DOMAIN UNTRACED | spin §3.7 table | matches |
| NOT YET SHOWN: which comparisons every complete colour wave must pass | colour §3.14 n1; Part IV §3.2(I) and Conditions | matches |
| "Whether a complete colour wave physically makes those trips is open" | colour §3.14 n1 and n4 | matches |

No label in the reply calls open what a source derives.

**B. Claims beyond the sources.** None found. Each DERIVED claim was checked in item 1. The Lean blocks are statements with `sorry`, and the reply labels them that way.

**C. Omissions.**

1. **The lattice Λ: a fourth case for the verdict.**
   - Colour §3.14 n1 lists the reading "any closed cycle, chosen by observation", with outcome "the lattice Λ".
   - §3.8(iii) gives Λ at ε = ½ as "generated by (0, 1, 0), (1, ½, 0) and (0, ½, 1)", and says "on the axiom its closing is αJ + βI + γE/ν ∈ sℤ".
   - The reply names the mixed cycles (§3) but not what they give.

   Closing on all of Λ is the same as closing on its three generators:
   - I_C ∈ sℤ;
   - J_C + I_C/2 ∈ sℤ;
   - E_C/ν_C + I_C/2 ∈ sℤ.

   Each generator returns every line exactly, by `closed_cycle_lattice_loop` and by direct substitution (both checked), so no TRIP-SIGN is used. For every ν_C > 0, s > 0 and finite set of lines this gives:
   - **The floor is E_C ≥ ν_C s/2**, from I_C ≥ s.
   - **The floor wave is never neutral.** At the floor, I_C = s with all action on |m| = ½. Then |J_C| ≤ s/2 and J_C + s/2 ∈ sℤ give J_C = ±s/2.
   - **A neutral wave needs E_C ≥ ν_C s.** J_C = 0 forces I_C ∈ 2sℤ, so I_C ≥ 2s and E_C ≥ ν_C s. Action s on each of m = ±½ reaches it.
   - **The reply's neutral witness fails here.** (s, 0, ν_C s/2) fails the cycle (1, ½, 0), since J + I/2 = s/2.
   - **The cycle (1, ½, 0) gives TRIP-SIGN's closing without TRIP-SIGN.** On waves with odd I_C/s it gives J_C ∈ s(ℤ + ½).

   The exact-arithmetic check reproduces each of these. The reply's summary leaves this case out: "the signed closing gives the floor and excludes neutrality, either positive-action closing gives the floor while admitting neutrality, and T1 or T3 alone admits every positive energy at neutrality."
2. **C-LIFT's wording, `chart_return_iff` on colour, and the parity with spin** (item 4).
3. **The 4π fringe observation** (item 2, addition 2).
4. **An IMPORT label the reply does not carry** (item 6).

## Item 6. Textbook imports: CONFIRMED, with one label to add

No textbook object is used as a premise:
- The word "lattice" in the reply means Λ, the colour page's lattice of rates of closed cycles (§3.8(iii)). It is not a lattice of space.
- No connection, gauge field or group Casimir enters. The bridge's comparison coefficients B ("At n = 1, B equals the original coefficient phase connection", §13) are not used.
- Projective lines and two-forms are mathematics of the coefficient space, on file in Part IV §3.3.

The reply's "IMPORT: none in these implications" is right for the implications themselves, which are mathematics on given flows. One label is missing. Row (c) reads the free return as the colour wave's own evolution in time. That evolution is the solution of the equation of motion, and the colour page labels "The variation of the action read as physics | IMPORT | the equation of motion and the readings' names" (§3.1 table). Row (c)'s physical reading should carry that label. Rows (a) and (b) use only the modal sums and the cone.

---

## The verdict to carry forward

On the colour Form C0, E_C = 0 only for the zero wave (the cone, DERIVED). The Form itself is CC-P01/CC-P02, UNTRACED as the physical selection. The question is the least positive E_C.

With the standing-wave AXIOM (ROUTE-TURN, TRIP-PHASE, EXIST-READING) and s = ħ (AXIOM, with AN-1 OBSERVED), the floor E_C ≥ ν_C ħ/2 is DERIVED, sharp and general (every ν_C > 0, every finite set of lines) on any one of four named choices of what a colour wave must close on. None of the four is derived, and none is refuted:
1. **The circuit with its sign inside the trip**, on READ-TURN (UNTRACED) and TRIP-SIGN (UNTRACED). No neutral wave stands at any energy.
2. **The common phase.** This is C-LIFT's comparison (AXIOM on spin) carried to colour's complete packets. The carriage rests on K-X.7 on colour and a colour domain clause, both UNTRACED, held by card c6. Neutral waves stand from the floor up. This is the spin floor's own footing plus exactly one premise: that C-LIFT's comparison is colour's.
3. **The free return** (UNTRACED; its reading as the wave's evolution also carries the colour page's IMPORT label). Neutral waves stand from the floor up.
4. **Every closed cycle of the wave's own data, the lattice Λ.** This is ROUTE-TURN's wording read as every such cycle, the third option in colour §3.14 n1, UNTRACED as a selection. The floor wave is charged (J_C = ±ħ/2), and neutral waves stand only from ν_C ħ.

The "no floor" case means neutral colour waves at every positive energy. It holds on READ-TURN (UNTRACED) with T1 or T3, both UNTRACED. T3 is the reading that the AXIOM's own wording ("a closed cycle of the wave's own data") and the colour page's "least closed trip 4π" describe on the circuit. Nothing on file excludes this case:
- No forward map of an observation on file takes a colour argument (colour §3.1(iii)).
- Part IV states that on colour "the least positive action on the wave domain is zero" until card c6.
- The one observation on file about how a passage returning −w enters a route sum, the 4π fringe (OBSERVED, spin §3.6), has TRIP-SIGN's form and goes against T1's. But it registers no internal route, so it excludes neither T1 nor T3 for internal trips.

The spin floor does not settle the matter either (item 4, Claude's derivation, to be checked). On K_S's complex positive-frequency branch the common phase is itself a READ-TURN turn, so READ-TURN and C-LIFT agree there and part only on C0's real value. What is not yet understood is whether the axiom's comparison on a complete packet is C-LIFT's coefficient-phase comparison, in C-LIFT's own space-neutral words, or a flow of the Form's carrier and values (READ-TURN). On C0 this is exactly the difference between a floor ν_C ħ/2 and no floor.

**GATE 1: (ii) floor on named premises, none refuted.**
