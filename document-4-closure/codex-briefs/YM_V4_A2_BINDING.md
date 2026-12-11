<!-- Coordinator's note, not sent: Plan v4 (yang_mills_msg1861\PLAN_v4_msg1874.md), Phase 2, gap A2, on msg_1877 ("Please run all phases autonomously and upload to github"). Workspace ym_v4_A2_binding (our pages and FreezeGeoDefs.lean only). Assemble with theory_repo\tools\codex_dispatch.py ym_v4_A2_binding <this file>. -->
A2: whether a whole's amount of energy is at least the colour entry of its own colour wave, with the binding inside the entries

DIVISION TEST: passed. The author asked for Codex on the derivations of this sequence (msg_1861: "Use Codex for the derivations"; msg_1877: "Please run all phases autonomously"). The work is about the amount of energy of a whole and the internal spaces, not general relativity. It is a derivation; you write no page text.

## 1. What this is

A theory under construction (Geometry, Granularity and Collapse) gives each whole internal standing waves on seven internal spaces. The Geometry is M³ + M¹ plus the internal spaces.

**The spaces are separate.** The frozen definitions (`lean_FreezeGeoDefs.lean`, the lines on the approved "+") state: "No structure field joins two internal Forms, or an internal Form and M³ + M¹: the approved '+' claims no product of spaces, no shared metric and no coupling." Each internal Form has its own energy, `InternalForm.energy : (K → V) → (K → V) → ℝ`.

The author on energy (msg_925, word for word): "Energy is always conserved. It can't be released. Forces are just the center of mass of a probability density function not in the same place as the center of mass. So, asking about energy being released doesn't mean anything and makes my worry that we're thinking about things with a conventional understanding."

**The target.** The coordinator's chain needs one statement about a whole W made of shares:

> (E-W) The amount of energy of W is at least the colour entry of W's own colour wave: E[W] ≥ E_C[w_C(W)], where w_C(W) is W's colour wave, the sum of its shares' colour waves.

There is already a colour result on file: every colour wave that closes as required has E_C = 0 or E_C ≥ ν_C ħ/2. With (E-W), that floor bounds the whole's energy from below whenever W's own colour wave is not zero.

**What the pages on file say:**
- the amount-of-energy page (`idx_attr_amount_of_energy.txt`) gives a whole's energy as its entries plus a binding entry B;
- the strong-overlap page (`idx_force_strong_overlap.txt`) holds card S-3 `whole_reading_parts_plus_overlap` ("to state; its statement can be frozen now; pure mathematics"). It splits a whole's quadratic reading into its parts' readings plus cross terms;
- the same page and `idx_unify_strong.txt` say "the overlap" has no definition in mathematics yet (FIELDS.md T-30);
- the Granularity bridge (`bridge_granularity.txt`) GRN-T14: "No separately counted reservoir".

## 2. What you do, in the general case

For every number of shares, every internal space, every clock (f > 0) and every volume of M3,1:

1. **What B is on file.** Quote the amount-of-energy page's definition of the whole's energy and of B exactly, with their labels (AXIOM, DERIVED, DEFINITION, UNTRACED, OPEN and so on).
2. **S-3.** State `whole_reading_parts_plus_overlap` in the general case and prove it. For a quadratic reading Q_a on a space a and shares' waves w_1, …, w_N on a: Q_a[Σ w_i] = Σ Q_a[w_i] + Σ_{i≠j} (cross terms). State the cross term exactly from the Form's own energy.
3. **Is B the cross terms, and nothing outside the entries?** From S-3, the separate spaces (no structure joins two Forms, or a Form and M³ + M¹), msg_925 and GRN-T14, decide whether the whole's energy is exactly Σ_a E_a[w_a(W)], the entry of each space evaluated on W's own total wave there, with B = Σ_a (cross terms on a). Ask, among others:
   - Does anything on file put energy outside the internal entries and the M³ + M¹ entry? If something does, name it and say whether it is derived.
   - Does the missing definition of "the overlap" (T-30) block this statement, or is the statement about the readings only, so that it does not need T-30? Say exactly which.
4. **(E-W).** If step 3 holds: E[W] = Σ_a E_a[w_a(W)] ≥ E_C[w_C(W)], provided every other entry is ≥ 0. Which entries are proved ≥ 0 on file (each space's cone or positivity, and the M³ + M¹ entry)? Name any entry whose sign is not on file.
5. **Colour-neutral wholes.** Where the shares' colour waves cancel exactly, w_C(W) = 0, so the colour entry is 0. State what (E-W) then gives, and nothing more.
6. **The verdict.** One of:
   - (E-W) holds on the definitions on file, with the chain written out;
   - it holds on a named premise (name it, with its status);
   - it fails, with a written member.

   Then the exact statement that is missing, if any.
7. **Lean statements** for every theorem, in the general case, every premise a named hypothesis with its label in the docstring. Statements are enough. Never weaken one to make it provable.

## 3. Where this kind of task has gone wrong before

- Bringing in a textbook object as a premise: a connection, a gauge field, a potential energy of a force, an energy density spread over space joining an internal space to M3,1, or a "binding energy released". None is on our pages. msg_925 says energy is never released.
- Treating B as a separate store of energy outside the entries without a page that says so.
- Singling out a number of shares, a space or a value of a constant.
- Asking why whole units. That is the axiom.

## 4. Stop a line of work, and say so, when continuing it would

- replace a premise of the theory with a textbook law;
- change the author's setup or a definition;
- conclude against a statement of the theory without a member of the claimed class, written down, for which it fails;
- add a caveat the mathematics does not carry;
- treat agreement with standard physics as the result.

Write "STOP: <the line>, <why>" and go on with the other lines. Where a derivation stops, say exactly what is not yet understood. Offer no rule of physics in its place.

## 5. Your reply

1. B on file (item 1), quoted.
2. S-3, stated and proved (item 2).
3. Whether B is the cross terms and nothing outside the entries (item 3).
4. (E-W) and the signs of the other entries (item 4), and the neutral case (item 5).
5. The verdict (item 6) in one paragraph, every premise labelled: AXIOM, DERIVED, OBSERVED, DEFINITION, IMPORT, UNTRACED, NOT YET SHOWN.
6. The Lean statements.
7. "What is not yet understood", each item with its holder (file and section).
