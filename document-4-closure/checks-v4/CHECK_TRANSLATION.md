# Check: is the translation of the prize's question faithful?

10 December 2026. One of three independent checks of FOUR_STEPS_v4.md, steps 1 to 3. This check's part is the translation only. No page text was written; each finding gives the exact current text and the exact replacement text.

Read: FOUR_STEPS_v4.md; the official problem text (sources/jaffe_witten_yangmills.txt, and the same text in sources_text/official_problem_jaffe_witten.txt); PLAN_v4_msg1874.md; PRIZE_QUESTION_msg1869.md; the frozen definitions (sources_text/lean_FreezeGeoDefs.lean); the colour page (sources_text/idx_space_colour.txt); ColourFloor.lean and lean_colour_floor_check.txt.

## The answer to each question of the brief

1. **Steps 1 and 2.** All eight quotes are exact (list at the end). The two steps miss five things the prize requires: the problem statement word for word, "we require m < ∞", the full short-distance requirement, "gauge-invariant" in the local quantities, and what the Euclidean axioms add. The premise list T1 to T7 has no premise for non-triviality and short distances. Step 1 leaves out non-triviality, and its item 4 gives the official text's "hard part" as if it were the requirement. Findings 8 to 15.
2. **Step 3.** It carries the gap (as an analogue), the vacuum and the volume. It silently drops T4, T5, non-triviality, asymptotic freedom and the axioms as a whole, plus the continuum and every scale in T3. It names T1, T2 and T7 but doesn't say they go to step 4. It doesn't send T6 to step 4. It narrows Δ, a floor on every excitation's whole energy, to a floor on a colour wave's colour entry, without saying so. Findings 3 to 7.
3. **Analogue or prize.** The theorem is headed "the analogue theorem". Four places can still be read as a claim on the prize: step 3's opening line, item 5 ("the mechanism, not the question"), the step heading and the question's label, and the document's title. Findings 1, 2, 16, 17.
4. **Textbook objects as premises.** None enters the theorem. Its premises are the cone, the closings, the standing-wave axiom with ħ, and the colour Form on file. The Lean prints only Lean's own three axioms for `colour_floor`: propext, Classical.choice, Quot.sound. Item 5 does state one textbook object without a label: the Kaluza–Klein cross term. It isn't used, but it's written as fact (finding 2). The words "neutral" and "charged" in the table clash with the textbook's sense (finding 18).

## Findings

Ordered by importance. Each one has the place, the exact current text, the exact replacement, and why.

### 1. Step 3, opening line: the analogue isn't named as an analogue (check 3)

Current text:
> We translate the question, not the mechanism.

Replacement:
> We translate the question, not the textbook's object. What comes out is an analogue problem in our Geometry, not the prize's problem. Each requirement that doesn't translate goes to step 4 as a named textbook premise.

Why: the author's own words are "solve the related problem" (msg_1869) and "the anologous problem" (msg_1874). As written, a reader can take it that the whole question carries over, so an answer here answers the prize.

### 2. Step 3, item 5: "not the question", and a textbook object stated as fact (checks 3 and 4)

Current text:
> 5. **The connection A and tr F² (T1, T2, T7)** aren't translated. They're the mechanism, not the question. In one geometry, A is the cross term between an internal space and M3,1, and our spaces are separate.

Replacement:
> 5. **The connection A and tr F² (T1, T2, T7)** aren't translated. They're the textbook's object, and the prize asks its question about that object. So our analogue doesn't answer the prize as worded. T1, T2 and T7 go to step 4 as named textbook premises. For comparison only (the textbook's geometry, an IMPORT, not used in the theorem): written as one geometry, A is the cross term between an internal space and spacetime. Our spaces are separate, so our Geometry has no slot for A.

Why: the prize's statement names its object ("a non-trivial quantum Yang-Mills theory"), so A and tr F² are part of the question as worded. The earlier write-up said so ("It does not answer the prize as worded, because the prize fixes its object"); v4 dropped it. The cross-term sentence is the Kaluza–Klein form. It needs a shared metric, and the frozen definitions claim "no shared metric". So it's the textbook's geometry, and it has to carry that label.

### 3. Step 3, item 2: Δ is narrowed without saying so (check 2)

Current text:
> 2. **The least energy Δ** becomes the least energy a colour wave the axiom admits can have.

Replacement:
> 2. **The least energy Δ** becomes the least energy a colour wave the axiom admits can have. Two things differ, and both are named. The prize's Δ is a floor on the whole energy H of every excitation. Ours is a floor on a wave's colour entry E_C, and it's a floor on a whole's energy only on the two statements in "The whole's energy" below. And the prize's excitations are all made by gauge-invariant quantities. Which of our wholes those are is a question for step 4. Where a whole's colour waves cancel completely, our floor says nothing about it.

Why: item 1 makes an excitation an admitted whole, but item 2 and the question then speak of colour waves. "The whole's energy" says the bridge from one to the other isn't shown (ownership, the sign of the M3,1 entry) and that colour-neutral wholes fall outside it. The official text makes every local quantity gauge-invariant ("the gauge-invariant local polynomials in the curvature F"; "Gauge-invariant functions of the quantum fields also act as linear transformations on H"). The translation has to name the narrowing where it makes it.

### 4. Step 3: T4, T5 and the axioms are silently dropped (check 2)

Current text: there isn't any. Insert a new item 6 between item 5 and the line that begins "**The question in our Geometry:**".

Replacement (new text):
> 6. **The axioms (T4, T5).** The axioms the prize asks for, Wightman's and their Euclidean counterpart, are statements about the textbook's object. Here's what carries over. One vacuum: there's one way to have no wave. Energy never negative: E_C ≥ 0 on the colour space, from the cone (E_C = E₊ + E₋, with E± ≥ 0). For a whole it isn't shown yet, because the sign of the M3,1 entry isn't shown in general (see "The whole's energy"). The symmetries of special relativity and the independence of regions (T4) are statements about M3,1. No M3,1 argument enters the colour energy, and the theorem holds on every clock and for every volume. How T4 reads in our Geometry, where changes are at once, isn't worked out here. The axioms go to step 4 as named textbook premises: T4, T5, and the space of states with its local quantities built from F.

Why: the earlier write-up had a row for T4 ("how T4 reads here is to work out, and if it does not translate it is a premise for step 4") and for positivity and the vacuum. v4 dropped both without a word. Positivity of E_C is proved (the cone) but isn't tied to T5 anywhere in step 3.

### 5. Step 3: non-triviality and asymptotic freedom are silently dropped (check 2)

Current text: there isn't any. Insert a new item 7 after the new item 6.

Replacement (new text):
> 7. **Non-trivial, and agreement with asymptotic freedom at short distances (T8).** Not translated here. Our files don't say yet what our Geometry gives for colour at short distances. T8 goes to step 4 as a named textbook premise.

Why: both are in the prize's own statement and its section 4. Step 3 never mentions them. The earlier write-up had the short-distance row ("not on file"), and Plan v4 lists it as N2. (T8 is added to step 2 in finding 8.)

### 6. Step 3, item 3: the continuum and every scale are dropped, T7 isn't named, and the volume claim can be read as solving the textbook's hard part (checks 2 and 3)

Current text:
> 3. **"The same for every volume."** The colour space is separate from M3,1. The frozen definitions say so: "No structure field joins two internal Forms, or an internal Form and M³ + M¹: the approved '+' claims no product of spaces, no shared metric and no coupling." So no volume of M3,1 enters the colour energy. Whatever floor the colour space has, it has for every volume and on every clock.

Replacement:
> 3. **"The same for every volume", and the theory on all of R⁴ (T3).** The colour space is separate from M3,1. The frozen definitions say so: "No structure field joins two internal Forms, or an internal Form and M³ + M¹: the approved '+' claims no product of spaces, no shared metric and no coupling." (A structure field there is a slot in the definitions, not a physical thing.) So no volume of M3,1 enters the colour energy, and no length of M3,1 does either. Whatever floor the colour space has, it has on all of M3,1: for every volume, on every clock, and however finely M3,1 is looked at. This isn't the textbook's uniformity in the volume, shown for the textbook's object. In our Geometry that question doesn't come up, because by the frozen definitions no colour energy sits on M3,1: T7 stops holding here. T3 and T7 go to step 4 as named textbook premises.

Why: T3 has two parts, all of R⁴ and every scale. Item 3 carries only the volume. The earlier write-up's row "M3,1 is continuous" went without a word. The replacement doesn't say M3,1 is continuous. It says only that no M3,1 length enters, which the quote carries. The parenthesis is needed because the source itself says "A *structure field* is a slot of a Lean structure; the word never names a physical thing here." In a page on Yang–Mills, a reader would take "field" as the textbook's.

### 7. Step 3, item 4: T6 isn't sent to step 4, and the analogue's group isn't simple (checks 2 and 3)

Current text:
> 4. **"Any compact simple group G."** Our colour space is one space: the marked loop on file. Another Form would need its own cone and its own closing (Plan v4, F4).

Replacement:
> 4. **"Any compact simple group G" (T6).** Not carried. Our colour space is one space: the marked loop on file, a selection (A3). Read in the textbook's terms, an internal circle goes with the circle group, and the circle group isn't simple, so the prize's wording leaves that case out. Another Form would need its own cone and its own closing. T6 goes to step 4 as a named textbook premise.

Why: Plan v4 N4 says "T6 named as a textbook premise", but the draft doesn't say where T6 goes. Calling the loop "colour" next to "any compact simple G" lets a reader take it as standing for SU(3). Plan v4 C-4 already reads the colour loop as an internal circle, against "simple groups". The replacement also drops "(Plan v4, F4)", since a version number doesn't belong on a page.

### 8. Step 2: the premise list has nothing for non-triviality and short distances (check 1)

Current text:
> - **T7.** Colour energy lives on spacetime: tr F² is a density at every point of R⁴.

Replacement:
> - **T7.** Colour energy lives on spacetime: tr F² is a density at every point of R⁴.
> - **T8.** The theory is non-trivial, and at short distances it agrees with asymptotic freedom and perturbative renormalization theory.

Why: both are requirements of the prize. Step 2 names them in prose but gives step 4 no number to name them by.

### 9. Step 2: the problem itself isn't quoted (check 1)

Current text:
> ## Step 2. How the textbook asks it
>
> **The object.**

Replacement:
> ## Step 2. How the textbook asks it
>
> **The problem, word for word.** "Prove that for any compact simple gauge group G, a non-trivial quantum Yang-Mills theory exists on R⁴ and has a mass gap Δ > 0. Existence includes establishing axiomatic properties at least as strong as those cited in [45, 35]." Their [45] is Streater and Wightman's book. Their [35] is Osterwalder and Schrader's two papers.
>
> **The object.**

Why: steps 1 to 3 never quote the sentence the prize is awarded on. Every other quote is a piece of it, or of the text around it.

### 10. Step 2: "we require m < ∞" is dropped (check 1)

Current text:
> **The gap.** "A quantum field theory has a mass gap Δ if H has no spectrum in the interval (0, Δ) for some Δ > 0."

Replacement:
> **The gap.** "A quantum field theory has a mass gap Δ if H has no spectrum in the interval (0, Δ) for some Δ > 0. The supremum of such Δ is the mass m, and we require m < ∞." So there has to be at least one excitation, and the least energy is a finite number.

Why: it's the next sentence of the official text and a requirement. The earlier write-up had it ("The least such energy must be finite"), and v4 dropped it. Step 3 meets it ("The bound is reached"), so stating it costs nothing. (The .txt copy loses the Δ and ∞ glyphs. Both come from the official PDF.)

### 11. Step 2: the short-distance requirement is cut, and the gloss isn't theirs (check 1)

Current text:
> It also has to be non-trivial. At short distances it has to agree "with the predictions of asymptotic freedom", which is the weakening of the interaction at short distance that textbook perturbation theory predicts.

Replacement:
> It also has to be non-trivial. Its correlation functions have to "agree at short distances with the predictions of asymptotic freedom and perturbative renormalization theory, as described in textbooks. Those predictions include among other things the existence of a stress tensor and an operator product expansion, having prescribed local singularities predicted by asymptotic freedom." Asymptotic freedom, in their words: "at short distances the field displays quantum behavior very similar to its classical behavior; yet at long distances the classical theory is no longer a good guide to the quantum behavior of the field."

Why: the quote stops mid-phrase, and "and perturbative renormalization theory", the stress tensor and the operator product expansion all go with it. The gloss "the weakening of the interaction" is the textbook's usual one, not the official text's. The official text gives its own (section 1).

### 12. Step 2, axiom 4: "gauge-invariant" and "covariant derivatives" are dropped (check 1)

Current text:
> 4. local quantities built from F, such as tr F_ij F_kl(x);

Replacement:
> 4. local quantities, one for each of "the gauge-invariant local polynomials in the curvature F and its covariant derivatives, such as Tr F_ij F_kl(x)";

Why: "gauge-invariant" is what makes every excitation of the prize's theory gauge-invariant, and finding 3 needs it.

### 13. Step 2: the Euclidean axioms are named but not said (check 1)

Current text:
> **The quantum theory.** The official text asks for axioms "at least as strong as" those of Wightman and of Osterwalder and Schrader. In words:

Replacement:
> **The quantum theory.** The official text asks for axioms "at least as strong as" those of Wightman, on spacetime, and of Osterwalder and Schrader, their Euclidean counterpart, built on the "reflection-positivity" condition. The ones it spells out, in words:

Why: the five items are the Wightman list from the official text's section 3. As written, a reader takes them as the whole of both sets.

### 14. Step 1: non-triviality and short distances are missing (check 1)

Current text:
> **What kind of answer it wants.** A proof, about a theory that's first shown to exist as sound mathematics. The theory has to have the properties every theory of this kind must have.

Replacement:
> **What kind of answer it wants.** A proof, about a theory that's first shown to exist as sound mathematics. The theory has to have the properties every theory of this kind must have. It can't be trivial: its waves can't just pass through each other. And at short distances it has to agree with what the textbook's calculations predict.

Why: "non-trivial" is in the prize's one-sentence statement. It's also the requirement Plan v4 C-1 says the textbook reading of our object doesn't meet. Leaving it out of the plain-words version lets a reader overrate what step 3 gives.

### 15. Step 1, item 4: the official text's hard part is given as the requirement (check 1)

Current text:
> 4. That least amount has to be the same however big the region of space is, and however finely you look at it.

Replacement:
> 4. And it has to hold for the theory on the whole of continuous spacetime: space without end, looked at as finely as you like. The official text says that's where the hard part is. In a finite box, no present idea shows a least amount that stays the same as the box grows.

Why: the prize requires a gap for the theory "on R⁴". The gap "uniform in the volume" is the route through finite boxes that the official text names in its section 6 ("may play a fundamental role in the proof"; "New ideas are needed"). It isn't a separate requirement.

### 16. Step 3, the heading and the question's label (check 3)

Current text:
> ## Step 3. The question in our Geometry, and what we can prove

Replacement:
> ## Step 3. The analogue question in our Geometry, and what we can prove

Current text:
> **The question in our Geometry:** is there a least energy, bigger than zero, that every colour wave the axiom admits has to have?

Replacement:
> **The analogue question in our Geometry:** is there a least energy, bigger than zero, that every colour wave the axiom admits has to have?

Why: "the question" with nothing in front of it reads as the prize's question. The theorem is already headed "the analogue theorem", and the question should match.

### 17. The title (check 3)

Current text:
> # The Yang–Mills mass gap in four steps

Replacement:
> # The Yang–Mills mass gap question, in four steps

Why: as it stands, the title reads like a solution delivered in four steps. (If titles are on hold under the standing word of msg_1389, this one can wait for that pass. It's listed because the brief asks about every place a reader could take as a claim.)

### 18. Step 3's table: "neutral" and "charged" clash with the textbook's sense (checks 3 and 4)

Current text (the table's heading row):
> | What the colour wave closes on | Its closing | Least energy | Neutral waves (J_C = 0) |

Replacement:
> | What the colour wave closes on | Its closing | Least energy | Waves with zero colour reading (J_C = 0) |

Current text (row 4, third cell):
> ν_C ħ/2, and the wave at the floor is charged (J_C = ±ħ/2)

Replacement:
> ν_C ħ/2, and the wave at the floor has J_C = ±ħ/2

Why: in step 3, "neutral" means J_C = 0 in the table but complete cancellation under "The whole's energy" (item 4). In the textbook it means gauge-invariant, the sense every excitation of the prize has. Row 1's "none at any energy" can then be read as "no neutral excitations", which in the textbook would be the whole spectrum. The colour page's own term is "a colour reading of zero".

## The prize's requirements, and where the draft carries or names each

| # | The requirement (official words) | Step 2 now | Step 3 now | After the findings |
|---|---|---|---|---|
| R1 | "for any compact simple gauge group G" | T6 | item 4: one Form; not sent to step 4 | named for step 4, and the circle isn't simple (7) |
| R2 | "non-trivial" | in prose; no T number | dropped | T8 (8); step 3 item 7 (5); step 1 (14) |
| R3 | "quantum Yang-Mills theory": the quantum theory of the Lagrangian L = (1/4g²) ∫ Tr F ∧ *F | T1, T2, T7 | item 5: not translated, "the mechanism, not the question" | named; "doesn't answer the prize as worded" (2) |
| R4 | "exists on R⁴": all of spacetime, continuous | T3 | item 3: the volume only | all of M3,1, every scale; T3 named (6); step 1 (15) |
| R5 | "has a mass gap Δ > 0": "H has no spectrum in the interval (0, Δ)" | quoted | items 1 and 2 and the theorem, as an analogue on the colour entry | the narrowing to E_C, and the wholes left out, named (3) |
| R6 | "we require m < ∞" | missing | met by "The bound is reached" | stated (10) |
| R7 | a Hilbert space of states | axiom 1 | item 1 (admitted wholes), implicitly | named with the axioms (4) |
| R8 | a representation of the Poincaré group; the vacuum invariant under it | axiom 3, T5 | "every clock" only | T5 named (4) |
| R9 | "positive energy, 0 ≤ H" | axiom 2, T5 | not tied to T5. The cone gives E_C ≥ 0. For a whole: the M3,1 entry's sign isn't shown | tied, and the gap named (4) |
| R10 | "a vacuum vector Ω ∈ H that is unique up to a phase" | axiom 2, T5 | item 1: no wave | tied to T5 (4) |
| R11 | local quantities for "the gauge-invariant local polynomials in the curvature F and its covariant derivatives" | axiom 4, without "gauge-invariant" or "covariant derivatives" | under item 5 (F isn't translated) | quoted (12); named with the axioms (4) |
| R12 | "Quantum fields in space-time regions that cannot be connected by a light signal should be independent" | axiom 5, T4 | dropped | T4 named (4) |
| R13 | the Euclidean axioms (Osterwalder and Schrader; "reflection-positivity") | named, with no content | dropped | said (13); named with the axioms (4) |
| R14 | agreement "at short distances with the predictions of asymptotic freedom and perturbative renormalization theory"; a stress tensor and an operator product expansion | cut mid-phrase | dropped | quoted (11); T8 (8); step 3 item 7 (5) |
| R15 | footnote 2: "We specifically exclude weak-existence (compactness) as the solution to the existence part", unless the limit's properties are shown | not stated | not needed: the analogue takes no limit | no change proposed |
| R16 | the gap "uniform in the volume" (the official text's route through finite boxes, section 6; not a separate requirement) | quoted under "Why it's hard"; step 1 item 4 makes it the requirement | item 3 | step 1 corrected (15); item 3 says it isn't shown for the textbook's object (6) |

## Check 4: textbook objects used as premises in our Geometry

- **The theorem:** none. Its premises are the cone (space-colour C2), the closings (`colour_closings`), the standing-wave axiom with ħ, the colour Form on file (a selection, A3), and the readings READ-TURN, TRIP-SIGN and C-LIFT, each labelled. lean_colour_floor_check.txt prints only Lean's own axioms for `colour_floor`, `signed_circuit_floor`, `common_phase_floor`, `free_return_floor`, `neutral_member` and `route_factors_with_and_without_return`.
- **"The whole's energy":** S-3 and the entries are ours. No textbook object enters.
- **Item 5's cross-term sentence:** the textbook's Kaluza–Klein form, written as fact with no label. Finding 2 labels it IMPORT, for comparison only.
- **Words:** "vacuum" and "excitation" are the prize's words, used as translations (vacuum = no wave; excitation = admitted whole). That's fine, because each is defined in item 1. "Neutral" and "charged" in the table clash with the textbook's sense (finding 18).

## The quotes, checked against the official text

| Quote in the draft | Result |
|---|---|
| "the classical description of massless waves that travel at the speed of light." | exact |
| "at least as strong as" | exact |
| "Quantum fields in space-time regions that cannot be connected by a light signal should be independent." | exact (the source goes on after a semicolon) |
| "with the predictions of asymptotic freedom" | exact words, cut mid-phrase (finding 11) |
| "A quantum field theory has a mass gap Δ if H has no spectrum in the interval (0, Δ) for some Δ > 0." | exact (the .txt loses the Δ glyph) |
| "at present we do not know any non-trivial relativistic field theory that satisfies the Wightman (or any other reasonable) axioms in four dimensions" | exact |
| "no present ideas point the direction to establish the existence of a mass gap that is uniform in the volume." | exact. The draft's "in a finite box" stands for the source's "a compact space" (a 4-torus), which is fair |
| "any compact simple gauge group" | exact |
| Step 3, the frozen definitions: "No structure field joins … no shared metric and no coupling." | exact (lean_FreezeGeoDefs.lean; the inner quotation marks round + changed from double to single) |

## Outside this check's part, for the other checkers

- The page carries "(Plan v4, F4)" and "(Plan v4, F3)". WORDS.md puts version numbers under "On a page, never". Finding 7's replacement drops the first; the second is in "The whole's energy", item 4.
