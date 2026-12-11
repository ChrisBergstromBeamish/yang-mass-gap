# CHECK: the mathematics of Step 3 (FOUR_STEPS_v4.md)

Checked: the section "Step 3. The question in our Geometry, and what we can prove" of `FOUR_STEPS_v4.md`, against `results_v4\A1_CODEX_REPLY.md`, `results_v4\A1_CLAUDE_CHECK.md`, `results_v4\A2_CODEX_REPLY.md`, the scrubbed source pages in `ym_v4_A1_closing\ws_empty\` and `ym_v4_A2_binding\ws_empty\` (colour page §§3.8, 3.9, 3.14; spin page §3.3 table; bridge GRN-P03; Part IV §3.3; `lean_FreezeGeoDefs.lean` lines 37–39 and 206–220), and the Lean files `TripsColour.lean`, `TripsWholeTurn.lean` and `ColourFloor.lean` (read only, not edited).

Every proof below is general: every ν_C > 0, every ħ > 0, every finite set of lines, every action q_m = |b_m|² ≥ 0. Notation: q_m = |b_m|², I = Σq_m, J = Σ m q_m, E = ν_C Σ|m| q_m, lines m ∈ ℤ + ½.

Exact rational check (a check only; the proofs are the general ones below): `checks_v4\ym_step3_math_check.py`, output `checks_v4\ym_step3_math_check_out.txt`. It runs sympy on the general identities, then enumerates every wave on the lines ±½, ±3/2 (actions in steps of ħ/4 up to 3ħ) and on ±½, ±3/2, ±5/2 (steps of ħ/2 up to 2ħ), at (ν_C, ħ) = (1, 1) and (3/7, 5/3), for all four rows and the two no-floor closings. Every number it prints agrees with the verdicts below.

**In short. 48 statements: 36 CONFIRMED, 12 WRONG.** All four rows hold: each closing, each least energy, the charged floor wave of row 4, and the absence of neutral waves in row 1. So do the two no-floor closings, the cone, S-3 on quadratic Forms, the seven signs, and the exact sign condition for the whole's energy. Most of the twelve WRONG items are statements that are imprecise or missing a condition. Four change what the text says:
- the identification of row 4 with "every closed cycle of the wave's own data" (item 25);
- the claim that the floor rests on "exactly one" underived thing (item 38);
- the description of READ-TURN, which contradicts the next sentence about spin (item 33);
- the "holds if" of the whole's energy, which states a condition as sufficient when it isn't (item 44).

The Lean file `ColourFloor.lean` matches the draft wherever they overlap and contradicts nothing. It does not yet cover row 4, the attainment of the bound, or the neutral column for rows 2–4 (section H).

---

## A. The translation

**1. CONFIRMED.** The quotation "No structure field joins two internal Forms, or an internal Form and M³ + M¹: the approved '+' claims no product of spaces, no shared metric and no coupling." is verbatim from `lean_FreezeGeoDefs.lean`, lines 37–39 (the source has double quotes round +).

**2. CONFIRMED.** "So no volume of M3,1 enters the colour energy." The colour energy E_C = ν_C Σ|m|q_m is a function of the colour line actions and ν_C alone. The frozen energy of a quadratic Form (`energy_eq`: coeff, speed, size, the carrier's measure) has no M3,1 argument.

**3. CONFIRMED.** "Whatever floor the colour space has, it has for every volume and on every clock." No volume enters (item 2). A clock reads every rate and every energy of the colour space times one factor f > 0 (colour §3.14 n3, "energies read times f"). The actions q_m are not rates. So E_C and ν_C both scale by f, and E_C ≥ ν_C ħ/2 holds on one clock exactly when it holds on every other. The floor's value is ν_C ħ/2 in each clock's own reading.

**4. CONFIRMED** (as a description of the textbook mechanism; it is not used as a premise). "In one geometry, A is the cross term between an internal space and M3,1". In a single metric on the combined space, the connection components are the mixed block g_{μa} between the spacetime and internal directions.

## B. The colour space on file

**5. CONFIRMED.** "Its waves flip sign once round the loop, so the harmonics are m = b + ½." A line e^{imθ} returns times e^{2πim} after one circuit, and e^{2πim} = −1 exactly when m ∈ ℤ + ½ (`colour_circuit_returns_neg`, `exp_neg_band_two_pi`).

**6. WRONG (ambiguous; the mathematics needs negative b).** "Whole number" often means 0, 1, 2, … only. With b ≥ 0 there would be no line m < 0, J_C would never be negative, and the no-floor witness on m = −h would not exist. The source has b ∈ ℤ (TripsColour, `band`).
- Current: "so the harmonics are m = b + ½, with b a whole number, and each has frequency ν_C|m|."
- Replacement: "so the harmonics are m = b + ½, with b any integer, negative, zero or positive (m = …, −3/2, −½, ½, 3/2, …), and each has frequency ν_C|m|."

**7. CONFIRMED.** Frequency ν_C|m| (ω_m = ν|m|, TripsColour `colourE`, `timeRates`).

**8. CONFIRMED.** I_C = Σ|b_m|², "the action of its common phase". The common-phase cycle through 2π has action 2πI_C (`colour_cycle_actions`, third line). So I_C is that cycle's action per 2π, in the same convention TripsWholeTurn uses for J ("A = 2πJ"), and TripsColour calls I_C "the positive action".

**9. WRONG (off by the factor ν_C; J_C is an action, not an energy).** Write E₊ = ν_C Σ_{m>0} m q_m and E₋ = ν_C Σ_{m<0} |m| q_m. Then E₊ − E₋ = ν_C Σ m q_m = ν_C J_C, and E₊ + E₋ = E_C. ColourFloor's header says the same: the directional energies are (E ± νJ)/2.
- Current: "J_C = Σ m|b_m|² (signed: energy one way round minus the other way)"
- Replacement: "J_C = Σ m|b_m|² (signed: ν_C J_C is the energy one way round minus the energy the other way)"

**10. CONFIRMED.** E_C = ν_C Σ|m||b_m|².

**11. CONFIRMED.** The cone ν_C|J_C| ≤ E_C. Proof: |Σ m q_m| ≤ Σ |m| q_m because every q_m ≥ 0 (triangle inequality); multiply by ν_C > 0. In Lean: `colour_cone_form`, from the source's `ColourTargets.bound`.

**12. CONFIRMED.** "E_C = 0 only for no wave." Every |m| ≥ ½ > 0 (`half_le_abs_int_add_half`) and ν_C > 0, so E_C = 0 forces every q_m = 0.

## C. The theorem

**13. CONFIRMED.** For every ν_C > 0, ħ > 0 and finite set of lines: a wave passing any one row has E_C = 0 or E_C ≥ ν_C ħ/2.
- Row 1: J = (k + ½)ħ gives |J| = ħ|2k + 1|/2 ≥ ħ/2, since 2k + 1 is odd. The cone gives E ≥ ν_C|J| ≥ ν_C ħ/2.
- Row 2: a nonzero wave has I > 0. With I = kħ, k ≥ 1, so I ≥ ħ. Since |m| ≥ ½ on every line, E ≥ (ν_C/2)I ≥ ν_C ħ/2.
- Row 3: E > 0 and 2E/ν_C = kħ give k ≥ 1, so E ≥ ν_C ħ/2.
- Row 4: its closing contains I ∈ ħℤ (the cycle (0, 1, 0)), so row 2's bound applies.
- Clocks and volumes: item 3.

**14. CONFIRMED.** "The bound is reached." Action ħ on the single line m = ½ gives (I, J, E) = (ħ, ħ/2, ν_C ħ/2). It passes:
- row 1: J = ħ/2;
- row 2: I = ħ;
- row 3: 2E/ν_C = ħ;
- row 4: J + I/2 = ħ and E/ν_C + I/2 = ħ.

**15. WRONG (row 4 is a lattice of cycles, and one of its cycles alone gives no floor).** Closing on one cycle of Λ is not row 4. The cycle (1, ½, 0) alone closes on J_C + I_C/2 ∈ ħℤ, and every wave on the line m = −½ alone has J_C + I_C/2 = 0, at every action. The cycle (1, 0, 1) alone closes on 2E₊/ν_C ∈ ħℤ, and every wave on negative lines alone has E₊ = 0. Neither single cycle gives a floor. The floor of row 4 needs all of Λ, in particular (0, 1, 0).
- Current: "If a colour wave closes on any one of the four cycles below, then E_C = 0 (no wave) or E_C ≥ ν_C ħ/2."
- Replacement: "If a colour wave passes any one of the four closings below (in row 4, every cycle of Λ at once), then E_C = 0 (no wave) or E_C ≥ ν_C ħ/2."

## D. The four-row table

**16. CONFIRMED.** Row 1's closing is J_C ∈ ħ(ℤ + ½). On TRIP-SIGN the trip factor is −e^{2πiJ/ħ}, and −e^{2πiJ/ħ} = 1 exactly when J/ħ ∈ ℤ + ½ (`neg_exp_eq_one_iff`, `colour_closings` first line).

**17. CONFIRMED.** Row 1's least energy is ν_C ħ/2 (items 13, 14).

**18. CONFIRMED.** Row 1 has no neutral wave at any energy: 0 ∉ ħ(ℤ + ½) (`circuit_closing_excludes_zero`).

**19. CONFIRMED.** Row 2's closing is I_C ∈ ħℤ (`colour_closings` third line; the cycle's action is 2πI_C).

**20. CONFIRMED.** Row 2's least energy is ν_C ħ/2 (items 13, 14).

**21. CONFIRMED.** Row 2 has neutral waves "from the floor up", at every energy e ≥ ν_C ħ/2.
- Proof: take a harmonic h ≥ 3/2 with hħ ≥ e/ν_C. Put action a on each of m = ±½ and c on each of m = ±h, with 2a + 2c = ħ.
- Then J = 0, I = ħ and E/ν_C = ħ/2 + c(2h − 1).
- As c runs over [0, ħ/2], E/ν_C runs over [ħ/2, hħ], which contains e/ν_C.

**22. CONFIRMED.** Row 3's closing is 2E_C/ν_C ∈ ħℤ (the free return through 4π/ν_C has action 2π·2E_C/ν_C; `colour_closings` fourth line).

**23. CONFIRMED.** Row 3's least energy is ν_C ħ/2 (items 13, 14).

**24. CONFIRMED.** Row 3 has neutral waves "from the floor up". Every energy row 3 allows is a level kν_C ħ/2, k ≥ 1. At each level, action kħ/2 on each of m = ±½ gives J = 0 and E = kν_C ħ/2. A precision the author may want (not an error): in row 3 the neutral waves sit on the levels kν_C ħ/2, while in row 2 they fill every energy from the floor up.

**25. WRONG (the identification of row 4).** Λ is the lattice of flows of the translation, the common phase and the free evolution that return every line m ∈ ℤ + ½ (colour §3.8(iii)). That is, Λ holds the cycles that are closed for every wave. For one particular wave, more flows return its own data: a flow only has to return the occupied lines.
- Example (exact, in the check script): action ħ/2 on each of m = ½ and m = 5/2. Then I = ħ, J = 3ħ/2 and E/ν_C = 3ħ/2, so the wave passes all of Λ (I, J + I/2 = 2ħ and E/ν_C + I/2 = 2ħ are all in ħℤ).
- The flow (α, β, γ) = (½, −¼, 0) turns the line m = ½ through 0 and the line m = 5/2 through one whole turn. So it returns this wave's data, and it is not in Λ (α ∉ ℤ).
- Its closing is ½J − ¼I = ħ/2 ∉ ħℤ. So "every closed cycle of the wave's own data" is a different, wave-dependent and in general stronger closing than "every cycle of Λ".

The row's three entries still hold on that reading:
- Λ is contained in the wave's own closed cycles, so every lower bound of row 4 still holds.
- The waves that reach the bounds still pass. Action ħ on one line gives every returning flow the action 2πkħ. Action ħ on each of m = ±½ gives 2π(k₁ + k₂)ħ.

So the table can name Λ and add that the stronger reading leaves the row unchanged.
- Current: "4. every closed cycle of the wave's own data (the lattice Λ)"
- Replacement: "4. every cycle of Λ, the flows of the translation, the common phase and the free evolution that return every line (closing on every flow that returns this wave's own data asks more, and gives the same three entries)"

**26. CONFIRMED.** Row 4's closings "I_C, J_C + I_C/2 and E_C/ν_C + I_C/2 all in ħℤ".
- At ε = ½, Λ is {(α, β, γ): α, γ ∈ ℤ, β − (α + γ)/2 ∈ ℤ}.
- Every element is α(1, ½, 0) + γ(0, ½, 1) + n(0, 1, 0), with n = β − (α + γ)/2 ∈ ℤ. So the three generators generate Λ.
- Each generator returns every line. For m > 0 the turn of a line, per 2π, is αb + α + γb + γ + n; for m < 0 it is αb + α − γb + n. Both are integers (sympy, Part A).
- The closing αJ + βI + γE/ν_C is linear in (α, β, γ). So closing on all of Λ is exactly closing on the three generators: I, J + I/2 and E/ν_C + I/2 in ħℤ.

**27. CONFIRMED.** Row 4's least energy is ν_C ħ/2 (items 13, 14).

**28. CONFIRMED.** At the floor, row 4's wave is charged, J_C = ±ħ/2.
- E = ν_C ħ/2 with I ≥ ħ and E ≥ ν_C I/2 forces I = ħ, with all action on |m| = ½.
- Then J = (q₊ − q₋)/2 ∈ [−ħ/2, ħ/2], and J + ħ/2 ∈ ħℤ gives J = ±ħ/2.
- Both signs are reached, by action ħ on m = +½ or on m = −½.

**29. WRONG (imprecise: the neutral waves of row 4 skip every other level).**
- J = 0 forces I/2 ∈ ħℤ, so I ∈ 2ħℤ. Then E/ν_C + I/2 ∈ ħℤ gives E/ν_C ∈ ħℤ.
- So row 4's neutral waves sit only at E = kν_C ħ, k ≥ 1. Each level is reached by action kħ on each of m = ±½.
- Row 4 allows every level kν_C ħ/2. The odd levels 3ν_C ħ/2, 5ν_C ħ/2, … hold charged waves only; for example, action 3ħ on m = ½ passes Λ at E = 3ν_C ħ/2.
- The enumeration shows exactly this: all levels {1, 2, 3, 4, 5, 6}·ν_C ħ/2, neutral levels {2, 4, 6}·ν_C ħ/2. The least neutral energy, ν_C ħ, is right; the words "from ν_C ħ up" suggest every level above it.
- Current: "from ν_C ħ up"
- Replacement: "at ν_C ħ, 2ν_C ħ, 3ν_C ħ, … only (the levels between hold charged waves only)"

## E. The two no-floor closings and their witness

**30. CONFIRMED.** "Two closings give no floor: the circuit with its flip outside the trip, and the double circuit."
- T1 closes on J ∈ ħℤ and T3 on 2J ∈ ħℤ (colour §3.8(iv); `colour_closings` second line).
- Both admit J = 0, and the witness of item 31 has J = 0 at every e > 0. So the positive energies of standing waves have no positive lower bound.
- The trip action is 0, so the factor is 1 and the wave exists (`neutral_member`, last two parts).

**31. WRONG (h is not defined; it must be a positive harmonic).** With h < 0, |b_h|² would be negative. With h ∉ ℤ + ½ there is no line m = ±h. With h a positive harmonic, the algebra checks: J = h·x − h·x = 0 and E = ν_C(h·x + h·x) = e, with x = e/(2ν_C h). It also gives I = e/(ν_C h). This holds for every e > 0, ν_C > 0 and h ∈ ℤ + ½, h > 0 (sympy, Part A; exact at e = 1/10, 1/1000 and 10⁻⁹, h = ½, 3/2 and 11/2).
- Current: "put equal action on the lines m = +h and m = −h, with |b_h|² = e/(2ν_C h). Then J_C = 0 and E_C = e."
- Replacement: "take any harmonic h > 0 (h = ½, 3/2, …) and put equal action on the lines m = +h and m = −h, with |b_h|² = |b_{−h}|² = e/(2ν_C h). Then J_C = 0 and E_C = e."

## F. What isn't settled yet

**32. CONFIRMED.** The axiom's words "its internal turn, a closed cycle of the wave's own data" are ROUTE-TURN's (TripsWholeTurn.lean, lines 24–25).

**33. WRONG (READ-TURN is misdescribed, and the description contradicts the spin sentence two bullets later).**
- READ-TURN takes "a closed flow of maps of the Form's own carrier and values, acting alike on the wave's displacement and its velocity" (colour §3.8(iv)). It allows maps of the values, not only motions of the loop. The electric value-plane turn is one.
- On the colour loop the circuit is the only turn for a different reason. C0's one real value admits no continuous map (`continuous_unit_sign_const`), and the common phase and the free evolution are not maps of a real Form (`rotation_point_form`).
- If READ-TURN allowed only motions of the carrier, the turn of the spin wave's complex value would not be a READ-TURN turn, and "On spin the two readings agree" (item 36) would be false.
- Current: "One reading (READ-TURN, untraced) allows only motions of the loop itself. On the colour loop, that's just the circuit."
- Replacement: "One reading (READ-TURN, untraced) allows only closed flows of maps of the Form's own carrier and values, acting alike on the wave's displacement and its velocity. The colour wave's one real value admits no such flow, so on the colour loop that's just the circuit."

**34. CONFIRMED.** "One circuit returns the wave flipped (−w), so the closed cycle of the wave's own data is the double circuit, and that gives no floor."
- The circuit returns −w (`colour_circuit_returns_neg`).
- The least whole number of circuits that returns w is two (`colour_double_circuit_returns`).
- The double circuit's closing is 2J ∈ ħℤ, which item 31's witness passes at every energy.

**35. CONFIRMED.** "The floor then needs the flip to sit inside each trip (TRIP-SIGN)." On READ-TURN's one turn, the three readings of a trip are T1 (J ∈ ħℤ), T2 (J ∈ ħ(ℤ + ½)) and T3 (J ∈ (ħ/2)ℤ). T1 and T3 admit J = 0 at every energy. Only T2 gives a floor.

**36. WRONG (a condition is missing: the positive-frequency branch S-POS).**
- For a complex mode a(τ) = A e^{−iωτ} + B e^{iωτ}, the turn of the value's phase has reading Q = −I_S Im(ā ȧ) = I_S ω(|A|² − |B|²) (sympy, Part A; spin page §3.3 table, "a mode's action is I_S ω(|A|² − |B|²), which can be negative").
- That is a signed reading, not the common-phase action Σ|b|². The value turn equals the common phase only when every mode turns one way: S-POS, GRN-P03, UNTRACED on the spin page.
- So "complex" alone does not make the two readings agree. The A1 check's own wording has the condition ("On K_S's complex positive-frequency branch").
- Current: "On spin the two readings agree, because the spin wave is complex."
- Replacement: "On spin the two readings agree, because the spin wave is complex and every mode turns one way (S-POS, untraced): turning the phase of its value is then the common phase."

**37. CONFIRMED.** "On colour they come apart, because the colour wave is real." On a real Form a rotation of each mode's (x, ẋ/ω) is a map of the Geometry only where sin θ = 0 (`rotation_point_form`). So the common phase is not a READ-TURN turn on colour, while C-LIFT's words give I_C ∈ ħℤ (colour §3.8(ii), `chart_return_iff`).

**38. WRONG (two underived things, not one).** The floor also needs the colour wave to make its own trips. Colour §3.14 n4: "Which waves make their own trips (D-SPACE or D-JOINT) | TRIP-DOMAIN, EP-12". On D-JOINT only the whole's sum of readings has to close, and "C0's circuit factor takes every phase as J_C runs over the Form's continuum" (colour §3.9). There a colour wave of any small energy can sit in a whole that passes, and no colour closing applies to it. The A1 check lists the same clause for row 2 ("a colour domain clause (UNTRACED, as C-DOMAIN is on spin)"), and A2's `colour_consequences` takes "Closes" as a hypothesis.
- Current: "So the colour floor rests on exactly one thing we haven't derived: which comparison the axiom makes on a complete colour wave."
- Replacement: "So the colour floor rests on two things we haven't derived: which comparison the axiom makes on a complete colour wave, and which colour waves make their own trips (D-SPACE or D-JOINT; on spin the matching clause, C-DOMAIN, is untraced too)."

**39. CONFIRMED.** "If it's C-LIFT's, as on spin, the floor holds (row 2). If it's the loop's own motion with the flip outside the trip, it doesn't." C-LIFT's comparison on colour has period 2πI_C (Part IV §3.3(iii); colour §3.8(ii)), so its closing is row 2. T1 is item 30.

**40. CONFIRMED.** "Nothing on file rules out the no-floor case, and nothing on file refutes any of the four rows." This agrees with the A1 check's verdict and colour §3.14 n1, n1′. Mathematically, each of the four rows and both no-floor closings admit nonzero waves (items 14 and 31), so none is empty or contradictory.

## G. The whole's energy

**41. CONFIRMED** (on quadratic energies). S-3: for a quadratic energy Q with symmetric bilinear b (b(u, v) = [Q(u + v) − Q(u) − Q(v)]/2), Q(Σᵢ uᵢ) = Σᵢ Q(uᵢ) + Σ_{i≠j} b(uᵢ, uⱼ), over ordered pairs, for every finite family of shares. Proof: expand b(Σuᵢ, Σuⱼ) by bilinearity. Nothing is left over. The sympy check gives residual 0 for four shares on a generic symmetric form, and polarization gives residual 0. On the frozen Forms, b = (κ/2)[Re∫⟨p, q⟩ + (d/r)² Re 𝔮(φ, ψ)], which needs `grad_conj` and `IsSpectral.grad_add` (A2 §2).

**42. WRONG (scope: "any space" is more than is shown).**
- S-3 holds on a space whose energy is a quadratic form: the seven selected internal Forms, all in the frozen quadratic class.
- The general `InternalForm.energy` slot need not be quadratic. SEL-01's quartic action is a member of `InternalForm` and not of the quadratic class (`lean_FreezeGeoDefs.lean`, QuadraticForm docstring).
- M3,1 has no energy reading in the frozen definitions (A2: "`Geometry.Ext` … has no external energy functional or sign field"; "S-3 computes this difference for the external block only if a quadratic external energy is supplied").
- Current: "S-3 (proved): on any space, the energy of a whole's total wave is the sum of its shares' energies plus the cross terms between them."
- Replacement: "S-3 (proved): on any space whose energy is quadratic, which includes all seven selected internal Forms, the energy of a whole's total wave is the sum of its shares' energies plus the cross terms between them."

**43. CONFIRMED.** "All seven internal entries are ≥ 0 on the selected Forms (derived)." By `energy_eq`, F.energy(φ, p) = (κ/2)[Re∫⟨p, p⟩ + (d/r)² Re 𝔮(φ, φ)], with `coeff_pos` (κ > 0), `grad_nonneg` on admitted φ, and ∫‖p‖² ≥ 0. The admitted profiles form a submodule, so the whole's summed profile is admitted and its entry is ≥ 0 as well. No cross term needs a sign. The seven selections are UNTRACED as physics, as the draft says elsewhere.

**44. WRONG (the ownership statement is stated as sufficient, and it isn't).** On ownership, D = U + Σ_a e_a^W, and E_C ≤ D holds exactly when 0 ≤ U + Σ_{a≠C} e_a^W (A2 (3); sympy, Part A). Ownership alone gives the bound only together with that sign. The next sentence of the draft supplies the sign, but "holds if" makes ownership read as enough.
- Current: "E[whole] ≥ E_C[the whole's own colour wave] holds if the whole's energy is its entries, read on its own total waves, plus its M3,1 entry. That's the ownership statement, and it isn't shown yet. The M3,1 entry and the other six entries then have to add up to ≥ 0."
- Replacement: "Take the ownership statement: the whole's energy is its seven entries, read on its own total waves, plus its M3,1 entry. It isn't shown yet. On it, E[whole] ≥ E_C[the whole's own colour wave] holds exactly when the M3,1 entry and the other six entries add up to ≥ 0."

**45. CONFIRMED.** On ownership, the inequality holds exactly when "the M3,1 entry and the other six entries … add up to ≥ 0": (U + E_C + Σ_{a≠C}) − E_C = U + Σ_{a≠C}.

**46. CONFIRMED.** "The six are. The sign of the M3,1 entry isn't shown in general." The six other signs are item 43. A2's table marks the external entry NOT YET SHOWN for arbitrary wholes and volumes. So U ≥ 0 suffices. The exact condition is the weaker U ≥ −Σ_{a≠C} e_a^W.

**47. CONFIRMED.** "Where the shares' colour waves cancel completely, the whole's colour entry is zero, and the colour floor says nothing about that whole." w_C(W) = 0 gives E_C = 0. On ownership and item 45's sign, the bound reads E[W] ≥ 0 only (A2 §4, "Exact cancellation").

**48. WRONG (it drops the ownership condition).** Without ownership the file's amount is D = S + B, and nothing places it on particular spaces. Item 44 has just said ownership isn't shown.
- Current: "Its energy sits on other spaces (Plan v4, F3)."
- Replacement: "On the ownership statement, its energy is its M3,1 entry plus its six other entries (Plan v4, F3)."

---

## H. The Lean file `ColourFloor.lean` against the draft's theorem

Read only. It contradicts nothing in the draft. Wherever the two overlap, the Lean statements are as general as the draft's or more general: they need no sign of s, and ν ≥ 0 instead of ν > 0.

| | Draft statement | Lean | Verdict |
|---|---|---|---|
| L1 | Row 1 floor | `signed_circuit_floor` (cone + J ∈ s(ℤ + ½) ⇒ s/2 ≤ \|J\| ∧ νs/2 ≤ E) | MATCHES |
| L2 | Row 2 floor | `common_phase_floor` (every half-shift k/2; twisted d = ½) | MATCHES, and also covers the untwisted loop (floor νs) |
| L3 | Row 3 floor | `free_return_floor` | MATCHES |
| L4 | The theorem, rows 1–3 | `colour_floor` (E > 0 and any of the three closings ⇒ νs/2 ≤ E; E ≥ 0 makes this the draft's "E_C = 0 or E_C ≥ ν_C ħ/2") | MATCHES |
| L5 | The theorem, row 4 | none | NOT COVERED. It follows from row 2 because Λ contains (0, 1, 0), but no statement in the file says so. A fourth disjunct, or a lemma "closing on the three generators of Λ ⇒ `CommonPhaseClosing`", would cover it. |
| L6 | "The bound is reached" | none in ColourFloor. TripsColour's `neutral_pair_closings` reaches it for rows 2 and 3 at s = 1 only; `lowest_line_closings` uses action 2, not the floor. | NOT COVERED in general s, and not for rows 1 and 4 |
| L7 | Neutral column | Row 1: `circuit_closing_excludes_zero` (TripsColour) | Row 1 MATCHES. Rows 2–4 (neutral from the floor up, the charged floor wave of row 4, the neutral levels kν_C ħ) are NOT COVERED |
| L8 | No-floor witness | `neutral_member`: lines m = ±½, action e/ν each, J = 0, E = e, waves on T1 (2π) and T3 (4π) at every s | MATCHES the draft at h = ½ (e/(2ν·½) = e/ν). That instance carries the no-floor claim for every e > 0 and ν > 0. The draft's general h (item 31) is NOT COVERED. Codex's `neutral_at_every_energy` (any support with both directions) was a `sorry` statement and was not carried. |
| L9 | The cone | `colour_cone_form` (from `select_form_colour`'s `bound`) | MATCHES |

The labels in ColourFloor's docstrings match the draft. Each closing is UNTRACED as a requirement and DERIVED from TRIP-PHASE (AXIOM) once its cycle is selected; K-X.7 / C-LIFT holds the common phase. Like the draft, the header does not name TRIP-DOMAIN (item 38). I did not compile the file; it is being compiled.

## I. Omissions (not counted; derived results the draft leaves out)

- **O1.** The chain to the whole: on (E-W), a whole whose own colour wave is nonzero and passes a closing has E[whole] ≥ E_C ≥ ν_C ħ/2 (A2 §4, `colour_consequences`). Step 3 states the two halves and not their consequence.
- **O2.** Without ownership, A2 gives an exact test on the file's signed binding: E_C[w_C(W)] ≤ D exactly when B ≥ E_C[w_C(W)] − S (A2 §5, `binding_account`).
- **O3.** The word "neutral" is used for two things: J_C = 0 in the table, and w_C(W) = 0 in "Colour-neutral wholes". A whole with J_C = 0 and w_C ≠ 0 still has E_C > 0, and rows 2–4 bound it. The second sense could be written "wholes whose colour wave is zero".
- **O4.** On row 4, the cycle (1, ½, 0) gives J_C ∈ ħ(ℤ + ½) on every wave with odd I_C/ħ, without TRIP-SIGN (A1 check, item 5 C.1).

## Premises used by this check

Only the definitions of the colour Form (CC-P01/CC-P02, UNTRACED as physics), the frozen quadratic energy (`energy_eq`, `coeff_pos`, `grad_nonneg`), the closings as written in the draft and in `colour_closings`, and the source pages quoted above. No textbook object is a premise. Item 4 describes the textbook mechanism only to check the draft's sentence about it. No new rule is proposed. Where the draft and the mathematics differ, the correction states what the mathematics gives.
