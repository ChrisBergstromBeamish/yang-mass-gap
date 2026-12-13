> **Superseded by Plan v4 (10 December 2026).** Kept as it was. Start at [FOUR_STEPS_v4.md](../FOUR_STEPS_v4.md).

<!-- Coordinator's note, not sent: Plan v2 (yang_mills_msg1861\PLAN_v2_msg1865.md), Step 2, Run A, on msg_1867 ("Please implement plan v2"). Assemble with tools\codex_dispatch.py ym_runA_floor <this file> BASE=..\..\yang_mills_msg1861\BASE_v2.md ; the workspace texts are placed by yang_mills_msg1861\tools\build_codex_workspaces.py. -->
RUN A: the least admitted action and the least frequency of a complete packet on the colour space K_C = G, for every compact simple group G (certificates G02 and G03 of document 4.1)

DIVISION TEST: passed. The author asked for Codex on these derivations (msg_1861: "Use Codex for the derivations"). The work concerns the Yang–Mills mass gap and the internal spaces, not general relativity. It is a derivation; you write no page text.

## 1. What this is

A theory under construction (Geometry, Granularity and Collapse) is being tested against the official Yang–Mills existence and mass-gap problem, which is stated for every compact simple gauge group G. Each particle of the theory carries internal standing waves on internal spaces. Its central premise is the standing-wave AXIOM: a wave that makes trips round a closed turn of its Geometry exists exactly when its trips add in step; one trip multiplies the wave by e^{iA/s}, A the trip's action, s = ħ on every space.

On the spin space K_S = SU(2) ≅ S³ the published Granularity page derives:

- a complete packet with coefficients b_j has action Q = Σ|b_j|² and energy E = Σ ω_j|b_j|²;
- the spectrum is ω_ℓ = Ω√(ℓ(ℓ+2)) with ℓ odd;
- the axiom keeps Q = nħ with n ≥ 1;
- so E ≥ ω0 Q ≥ √3 Ω ħ (G19 to G23).

Part IV 3.3 states the same for every number of modes: on a complete packet's state space the two-form Q da has period 2πQ on every projective line, and the axiom keeps Q = n s.

On colour, the admission is "not yet derived" (card c6 of Part IV). This run derives it, in the general case.

Read `base_v2_carrier_map.md` first; it is the frozen base. Every other file named here is in your workspace:

- `idx_attr_standing_waves.txt`: (C1) the axiom, (C2) the phase is load bearing, (C3) one trip's action on an isometric turn, and the open card K-X.7.
- `bridge_granularity.txt`: G1 to G38, C-LIFT, C-DOMAIN.
- `idx_part4_object_granularity.txt`: 3.2, 3.3, 3.5, 3.6, card c6 and 7.3.
- `idx_space_colour.txt`: the marked circle, its four cycles in (C4), its constants in (C6).
- `idx_space_spin.txt`.
- `ymg_1_1_where_when_what.txt`: the SU(3) sample, 5.4.
- `ymg_4_1_mass_gap_L01_L07.txt`: L02 and L03 with their counterexamples.
- `idx_particle_gluon.txt`.
- `official_problem_jaffe_witten.txt`.
- `v0_closure_handoff_before_a4.md`.

## 2. What you do, in the general case from the first line

For every compact simple Lie group G, with a bi-invariant metric and the constants of the space (a size, a wave speed, and an onsite term ω0 where the Form has one), every complete packet on K_C = G with any finite number of modes, and every unit s > 0 (s = ħ on file):

1. **The turns of a complete packet on G, and one trip's action on each.** Find every closed cycle of the packet's own Geometry:
   - left and right translations by one-parameter subgroups that close;
   - the common phase;
   - the free evolution;
   - for a family in a representation ρ, the turn by the centre of G.

   For each, the action of one trip, using (C3) of the standing-waves page where the flow is an isometry. Say which of them closes and with what sign or phase (the spin doublet returns with −1 after 2π; the marked circle has its half-shift).

2. **What the axiom keeps.** For each turn, the readings the axiom admits. Then decide:
   - whether, on a complete packet on G, the summed squared amplitude Q = Σ|b_j|² is the action the axiom tests, as Part IV 3.3 shows on the spin space, so that Q = n s with n ≥ 1;
   - for every number of modes and every projective line;
   - which irreducible representations of G the admitted family contains (the analogue of "ℓ odd").

   Say exactly where the answer depends on a premise not yet traced: which turn the axiom reads (K-X.7), the trip domain, C-DOMAIN.

3. **The least frequency.** For the wave equation on G (∂²_τ φ − ν² Δ_G φ + ω0² φ = 0, as in 1.1), give the lowest frequency on the admitted family:
   - its value through the quadratic Casimir of the lowest admitted representation, in the metric's normalisation;
   - the values for SU(N), Spin(N), Sp(N) and the exceptional groups as a table;
   - a check against √3 Ω on SU(2).

   State whether it is positive for every G and every admitted family, and what makes it so.

4. **The floor.** E ≥ ω_min Q ≥ ω_min s for every admitted complete packet, with the equality case. The general statement, for every G.

5. **The cases that have broken such floors before.** Treat each one explicitly:
   - **(a) The colour-neutral case.** The electric space on file has no positive floor in its zero sector, because its test is signed. Is the floor on G carried by a signed reading or by the positive Q?
   - **(b) The constant mode.** The trivial representation has zero Laplacian eigenvalue. Is it admitted, with what action, and is it "empty what" (field and rate zero) or an occupied zero mode?
   - **(c) The growing-radius family R_k = k R0** (4.1 section 5.3, L03). Is the size of K_C a single constant of the space? What on file makes it so, or what is not yet understood? A constant of the space is fixed, never a free parameter of each particle.
   - **(d) The marked circle of space-colour and the SU(3) sample of 1.1.** Where do the results differ, and which statements hold for both?

6. **Lean statements.** For each theorem you prove, write its Lean 4 statement: the general case, every premise a named hypothesis with its label in the docstring. Statements are enough. Never weaken a statement to make it provable.

## 3. Where this kind of task has gone wrong before

- Concluding "no floor" from the classical amplitude of a standing wave. The axiom acts on the action Q of a complete packet; partial components and classical comparisons stay allowed (base, section 5). Do not repeat the objection; test the statement.
- Treating integer mode labels as the quantization. Labels are spatial; the floor needs the action. Keep the two apart, as 1.1 and L02 do.
- Singling out SU(3). The class is every compact simple G.
- Asking why whole units. That is the axiom (the author's "yes", 2 December). Derive what it gives on G.

## 4. Stop a line of work, and say so, when continuing it would

- replace a premise of the theory with a textbook law;
- change the author's setup or a definition;
- conclude against a statement of the theory without a member of the claimed class, written down, for which it fails;
- add a caveat the mathematics does not carry;
- treat agreement with standard physics as the result.

Write "STOP: <the line>, <why>" and go on with the other lines. Where a derivation stops, say exactly what is not yet understood. Offer no rule of physics in its place.

## 5. Your reply

1. The turns and their actions (item 1), as a table.
2. The admission (item 2): statement formula first, proof, class, hypotheses with labels (AXIOM, DERIVED, OBSERVED, DEFINITION, IMPORT, UNTRACED, NOT YET SHOWN).
3. The least frequency (item 3), with the table over the groups.
4. The floor theorem (item 4), with its proof.
5. Items 5(a) to 5(d), each decided or stated as not yet understood.
6. The Lean statements.
7. "What is not yet understood", each item with its holder (file and section).
