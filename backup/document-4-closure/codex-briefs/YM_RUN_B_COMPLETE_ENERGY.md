> **Superseded by Plan v4 (10 December 2026).** Kept as it was. Start at [FOUR_STEPS_v4.md](../FOUR_STEPS_v4.md).

<!-- Coordinator's note, not sent: Plan v2 (yang_mills_msg1861\PLAN_v2_msg1865.md), Step 1, Run B, on msg_1867 ("Please implement plan v2"). Assemble with tools\codex_dispatch.py ym_runB_energy <this file> BASE=..\..\yang_mills_msg1861\BASE_v2.md ; the workspace texts are placed by yang_mills_msg1861\tools\build_codex_workspaces.py. -->
RUN B: the complete energy of a whole in the Geometry, and whether it keeps a fixed fraction of the floor of its occupied internal waves (certificate G04 of document 4.1)

DIVISION TEST: passed. The author asked for Codex on these derivations (msg_1861: "Use Codex for the derivations"). The work concerns the Yang–Mills mass gap and the internal spaces, not general relativity. It is a derivation; you write no page text.

## 1. What this is

A theory under construction (Geometry, Granularity and Collapse) is being tested against the official Yang–Mills existence and mass-gap problem. Its document 4.1 assembles a conditional proof of a positive excitation floor from four links:

- an excitation has occupied internal waves (L01);
- their action has a least positive value (L02);
- their frequency has a least positive value (L03);
- the complete energy keeps a fixed positive fraction of the resulting internal floor, binding and coupling included (L04).

L04 is the link this run decides. On file, a whole's rest energy is E0 = Σ_a e_a + B, the binding B at its sign (attr-amount-of-energy, (C2)). The premise that no entry is negative (NONNEG-BIND) is UNTRACED there, and the page says it is "false for every bound whole that carries its binding as an entry". No bound on B is on file. If the complete energy can fall below a fixed fraction of the floor, the chain fails at this link, whatever the other links give. That is why this run goes first.

Read `base_v2_carrier_map.md` first; it is the frozen base (the target word for word, the carrier map, what is not to be weakened, the author's words). Every other file named here is in your workspace:

- `ymg_4_1_mass_gap_L01_L07.txt`: document 4.1; L04 is its section on complete energy and binding.
- `idx_attr_amount_of_energy.txt`: (C2), `signed_binding`, `budget_iff`, NONNEG-BIND, A3-M.
- `idx_particle_gluon.txt`: the rest-energy clause.
- `idx_force_strong_overlap.txt` and `idx_unify_strong.txt`: how the colour overlap carries the strong interaction.
- `bridge_granularity.txt` and `idx_part4_object_granularity.txt`: the floor and the admission.
- `ymg_1_1_where_when_what.txt`, `ymg_2_1_dark_matter.txt`.
- `official_problem_jaffe_witten.txt`: the target.
- `v0_closure_handoff_before_a4.md`: the route.

## 2. The frame you work in (the author's words, in the base, section 6)

- Energy is always conserved. It is never released, stored or spent.
- A force is the offset between the centre of a whole's probability density (the wave squared) and the centre of its wave: "Forces are just the center of mass of a probability density function not in the same place as the center of mass."
- The overlap that carries an interaction is in M3,1: "it's not overlap of internal spaces, it's overlap in m3,1".
- Whole units are the standing-wave AXIOM.
- Collapse obeys conservation; how the collapse works is out of scope.

A pair-energy or potential gradient may be used only as a comparison, labelled IMPORT, never as the premise of a force.

## 3. What you do

1. **Every term of the complete energy on file.** For a whole and for several wholes together, list every term the documents give to the complete amount of energy:
   - each internal space's store e_a;
   - the binding B, by what carries it;
   - any term between places in M3,1;
   - any term between internal spaces.

   For each term give its label (AXIOM, DERIVED, OBSERVED, DEFINITION, IMPORT, UNTRACED, NOT YET SHOWN) and its place (file and section). State what the vacuum is in this energy and what H − E_vac is. Say in one line whether any term is an energy held in the comparison of colour states between two places (a connection's curvature, tr F²). Answer from the documents only; do not supply one.

2. **The binding, derived.** From the conservation laws and the overlap frame, derive what B is for every whole:
   - a single whole, and a whole with shares (a hadron-like whole);
   - every number of entries, every sign;
   - its sign or its bound.

   In particular:
   - (a) Is B an entry of the same kind as e_a, or the overlap term between wholes' profiles in M3,1? Is it both?
   - (b) Using the overlap results on file (the strong overlap; the finite-profile overlap U(0) = −√(2/π)K/s for Gaussian profiles in 4.1 L04), is |B| bounded by a fixed fraction of the occupied stores? Over which class? What fixes the least profile width, if anything on file does (granularity's least step)?
   - (c) Does conservation alone give B ≥ −β Σ e_a with one β < 1, or does it give nothing?

3. **The theorem or the counterexample, decided.** Do one of the following, for the whole class (every whole with an occupied colour or spin wave, every number of entries):
   - prove q ≥ (1 − β) e_int with one β < 1, with every hypothesis named; or
   - write down an admitted whole, every hypothesis checked, for which the complete energy above the vacuum falls below every positive fraction of its internal floor; or
   - state exactly what is not yet understood and which document holds it.

   Treat these cases explicitly:
   - colour-neutral wholes;
   - combinations of modes, where cross terms can cancel (the form (x − y)² of 4.1);
   - vacuum admixture (the test is on states orthogonal to the vacuum);
   - the empty-"what" class (2.1).

4. **Where this meets Yang–Mills.** Without assuming the answer of a later run: if the complete energy contained the Yang–Mills energy (1/2g²)∫tr(E² + B²) as a term between places, where would it sit in q = e_int + b, and could the floor of occupied packets bound it? State the result as mathematics. Do not decide whether the Geometry contains it; that is run C's question.

5. **Lean statements.** For each theorem you prove, write its Lean 4 statement: the general case, every premise a named hypothesis with its label in the docstring. Statements are enough. Never weaken a statement to make it provable.

## 4. Where this kind of task has gone wrong before

- Importing the textbook's binding (QCD's gluon field energy, a potential well) as the premise. In this theory a force is an offset and energy is never held in a force: derive from that, and label any textbook comparison IMPORT.
- Concluding "no floor" from the classical amplitude of a standing wave. Whole units of action are the axiom, on complete packets (base, section 5, the first objection). Partial components and classical comparisons stay allowed.
- Proving positivity state by state and calling it a floor. A floor is one constant for the whole class (4.1 L01, L04 counterexamples).
- Narrowing a result that the mathematics carries more widely. Check every restriction you add: is it needed by the proof?

## 5. Stop a line of work, and say so, when continuing it would

- replace a premise of the theory with a textbook law;
- change the author's setup or a definition;
- conclude against a statement of the theory without a member of the claimed class, written down, for which it fails;
- add a caveat the mathematics does not carry;
- treat agreement with standard physics as the result.

Write "STOP: <the line>, <why>" and go on with the other lines. Where a derivation stops, say exactly what is not yet understood. Offer no rule of physics in its place.

## 6. Your reply

1. The list of terms (item 1), as a table.
2. The binding (item 2): statements formula first, every step shown, the class, every hypothesis with its label.
3. The decision (item 3): THEOREM, COUNTEREXAMPLE or NOT YET UNDERSTOOD, with the full proof or the written member.
4. Item 4, as mathematics.
5. The Lean statements.
6. A last section, "What is not yet understood", each item with its holder (file and section).
