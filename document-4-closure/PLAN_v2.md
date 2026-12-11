> **Superseded by Plan v4 (10 December 2026).** Kept as it was. Start at [FOUR_STEPS_v4.md](FOUR_STEPS_v4.md).

# Plan v2 for the Yang–Mills work (msg_1861), after the check

For: msg_1865 ("Can you check the plan? I enabled fable so you can check, and improve the plan.") and msg_1866 ("Can you also read the files here: …/yang-mass-gap").

Checked on Fable, 10 December 2026. Read for this check:

- every file of the yang-mass-gap repository (README, 1.1, 1.2, 2.1, the five stubs, 4.1 with L01 to L07, and the lean-proofs folder);
- the official problem statement (Jaffe and Witten);
- the pages already on file that carry the same physics: the standing-waves page, the colour-space page, the gluon page, the amount-of-energy page, Part IV on Granularity, and the published Granularity page.

Nothing was run. No page was changed.

---

## 1. What the check found

### F1. The first plan aimed at the wrong lemma

The first plan said: "derive the whole-unit admission on the colour space SU(3), then extend to every group." Three things are wrong with that.

- **The colour space on file is not SU(3).** The colour-space page of Part III (6 December) selects a marked circle whose one real value reverses sign once round. It says that Form is "sufficient and not unique" and that it never gives eight exchanges. Your new page 1.1 uses SU(3) with a triplet family as a sample and says in so many words that it does not replace the older choice. Neither is selected.
- **For the official problem the space is not ours to pick.** The problem is stated for every compact simple gauge group G. So the colour space in this work has to be G itself, for every such G, from the first line. That is also what the proof gate asks: the general case, no one group singled out.
- **The colour admission is one of three lemmas, and not the decisive one.** See F3.

### F2. The frame was already in your own repository and the first plan did not use it

- **Your README gives the argument in three lines** under 4.1: particles we cannot observe are not required to meet the gap; every particle we can observe needs a quantity in the "what" space; so there is a least value.
- **Section 3 is where the solved physics belongs, and it is four stubs:** 3.1 attributes from an internal space, 3.2 only standing waves can exist, 3.3 a simple spin attribute, 3.4 how the "what" is quantized.
- **Each stub has a finished or drafted source on file:**

| Your stub | Source on file |
|---|---|
| 3.1 and 3.2 | The standing-waves page (Part III), built on the axiom wording you answered "yes" to on 2 December |
| 3.3 | The spin-space page; the published Granularity page |
| 3.4 | Part IV on Granularity (3.2, 3.3, 3.6); Granularity G19 to G23 |

- **The published 4.1 already has the minimum chain:** L01 to L07, each with a named open certificate G01 to G07. The package's E1 was a shortcut around G02, G03 and G04. The plan below follows that chain instead.

### F3. Where each link of the chain stands on file

| Link in 4.1 | What it needs | On file | Still not shown |
|---|---|---|---|
| G01 occupied "what" | Every excitation of the sector has a wave on an internal space | The gluon page: a carrier with a colour wave, or a spin wave of nonzero action, has positive rest energy; one with no rest energy has no wave on any internal space | It rests on the two premises in G04. The sector itself is not yet defined for Yang–Mills |
| G02 least action | A complete packet's action is a whole number of ħ | The standing-wave axiom (your "yes"). Lean, public: a wave exists exactly when the turn's reading is a whole number of ħ. Lean, compiled in scratch and not yet public: on every turn that rotates values without changing their size, one trip's action is 2π times the reading | Which turn the axiom reads on each space. On file: "J = Q for a packet's own cycle: not yet understood what fixes it" (K-X.7), and the trip domain. On the spin space the turn is defined and its isometry is not yet shown |
| G03 least frequency | One positive lowest frequency for the whole class | Spin: √3 Ω (Granularity). On a group G, by established mathematics: the lowest nonzero frequency of the wave equation on G is positive because G is compact; 1.1 states it for the SU(3) sample | That the constants of the space are single constants (this is the answer to the growing-radius attack in 4.1). None of the colour constants is fixed by an observation yet; the gap only needs them positive |
| G04 complete energy | The whole's complete energy keeps a fixed fraction of the floor, binding included | The amount-of-energy page: E₀ = Σ e_a + B, with the binding B at its sign | **The decisive one.** The premise "no entry is negative" is marked UNTRACED on file and "false for every bound whole that carries its binding as an entry". With a negative binding the floor does not follow |
| G05 spectrum | From the bound on a core to the whole spectrum | Proved in 4.1 (L05) as ordinary mathematics | Needs the state space of G06 |
| G06 Yang–Mills | The theory is quantum Yang–Mills on R⁴ | L06 lists six things needed. None is on file | All six. See F4 |
| G07 empty "what" | The dark class sits in a separate sector | L07: exact for a decoupled sector | The witness. Page 2.1's own test of the photon applies to the gluon too |

### F4. The hard truth about Y1, and where the prize's whole difficulty sits

- **The official problem is about one particular mathematical object:** the quantum theory of a connection A with curvature F = dA + A∧A and energy built from tr F². It must live on continuous R⁴, with local operators and the short-distance behaviour of the textbook theory.
- **Our Geometry has no such object on file.** 4.1 says it itself (L06): "An internal SU(3) support or triplet transformation does not alone give A or its field equations." On the gluon page, what the textbook gives to gluon exchange is carried by the overlap inside one whole, at once, with no carrier. Your words of 30 November (msg_925): "Energy is always conserved. It can't be released. Forces are just the center of mass of a probability density function not in the same place as the center of mass."
- **So G06 and G04 meet in one question:** does the Geometry's complete energy contain the Yang–Mills term, or not?
  - If it does, G04 must bound that term for every state. That bound is what the whole prize is about: Jaffe and Witten write: "New ideas are needed to prove the existence of a mass gap that is uniform in the volume of space-time."
  - If it does not, the theory with the gap is a different theory from the one the prize names. A gap in it would be a result about our physics, and the prize would not be about it.
- **There is one place where established mathematics and your picture do coincide.** For Yang–Mills on a lattice, the energy on each link is the wave operator on the group G itself, and its lowest nonzero level is positive because G is compact. In two dimensions on a circle this is the whole theory and the gap is exact. On a four-dimensional lattice at strong coupling the gap is proved (Osterwalder and Seiler, 1978, the paper the official statement cites). What nobody has is the same bound when the lattice spacing goes to zero and the volume to infinity. These three statements are from memory and each will be checked against its source before it is used.
- **This is the precise sense in which "occupied what gives a floor" is right and is not yet the prize.**

### F5. The watered-down wording is also in the published pages, not only in the package

The audit of msg_1862 covered the package. The same wording is in two pages of the repository, both written with the other assistant:

- **1.1:** "Restricting physical particles to the selected family is a model premise to justify"; the whole-number step is "an additional admission rule… It does not derive that rule"; "must still be proved or adopted as named premises".
- **4.1, L02:** the phase-action relation is "the substantive granularity premise", left as open obligation L02-P.
- **4.1, section 1:** "'Observable' is not its definition." This differs from the first two lines of your README, as reported after msg_1860.

Audit items 1, 2 and 5 therefore apply to those pages too. Nothing has been changed in them.

### F6. Two corrections to my last report

- I wrote that only one link under the spin floor is untraced (C-DOMAIN). There are more, all named on file: which turn the axiom reads (K-X.7), the trip domain, and the isometry of the spin turn. The floor on the spin space stands on the axiom as it is read there. The general statement for every space is a proof still to write (card c6 of Part IV; card C6 of the standing-waves page).
- I wrote "the colour space (SU(3))". On file it is the marked circle; SU(3) is the newer sample. See F1.

### F7. The Lean in the repository has not been verified by us

MassGapCore.lean came with a build report from the other assistant. The request of msg_1861 says to call Lean verified only after compiling it and checking its axioms. That has not been done on this machine.

---

## 2. The plan

Each run ends in one of three ways, as v0's line 7 asks: a proof, a counterexample inside the admitted model, or a smaller named statement with what it depends on. Each brief carries the eleven audit items as things not to weaken, the objections with the place on file that answers each, and rules 7 to 10.

### Step 0. Freeze the base (me, no Codex)

- **Base:** v0, the published 4.1 chain (L01 to L07), and the on-file sources in F2 and F3.
- **Colour space:** K_C = G for every compact simple G. The conflict between the marked circle and the SU(3) sample is recorded, as v0 line 38 asks.
- **Lean:** compile MassGapCore.lean in the clean copy and print its axioms.
- **Output:** one page, the carrier map of F3 with exact labels and lines.

### Step 1. Run B first: the complete energy (Codex, Y2, G04)

- **Why first:** it is the decisive one. If the complete energy can fall below the floor, no other link of the chain can carry the result.
- **Task:** in the Geometry, for every whole and every division into entries, derive what the binding entry is and its sign or bound, from conservation and the overlap frame of msg_925. Either prove that the complete energy of a whole with an occupied colour or spin wave keeps a fixed positive fraction of the internal floor, or produce the exact admitted whole where it does not.
- **Output:** the proof, the counterexample, or the exact statement that is not yet understood.

### Step 2. Run A alongside it: least action and least frequency (Codex, Y2, G02 and G03)

- **Task, general from the first line:** for every compact simple G and every complete packet on K_C = G with any finite number of modes:
  - the turns of the packet and the action of one trip on each (the general theorem on file covers every turn that rotates values without changing their size);
  - which readings the axiom then keeps;
  - the least action, ħ;
  - the least frequency, the lowest nonzero frequency of the wave equation on G;
  - the floor, their product.
- **It must also say** what happens in the colour-neutral case, where signed readings give no floor (the electric zero sector on file is the warning), and it must state the constant mode's place (empty "what").
- **Where it stops,** it names the statement not yet understood. It does not ask you why whole units.

### Step 3. Run C after B: the Yang–Mills identification (Codex, Y1, G06)

- **Why after B:** its brief needs the complete energy that B produces.
- **Task:**
  - take L06's six items one by one;
  - first settle the question of F4: does the Geometry contain a comparison of the colour space between two places (a connection) and the Yang–Mills energy;
  - place the result against the established ladder: one link (exact), the lattice at strong coupling (proved), spacing to zero and volume to infinity (the open core).
- **Output:** either a construction, or the list of exactly what is missing, what was tried, and the strongest next step. No conditional result is presented as a solution.

### Step 4. Independent check (three Claude agents, Opus, xhigh; no Codex)

- One checks the mathematics of A, B and C line by line.
- One checks the premises: every one labelled AXIOM, DERIVED, OBSERVED, IMPORT or not yet shown, and watering down in both directions (nothing weakened, nothing overclaimed).
- One checks the result against the official statement, sentence by sentence.

### Step 5. Lean (only after the derivations exist)

- **Reuse first:** MassGapCore (once compiled here) and the public whole-turn theorems (release v1.2.0).
- **One new theorem at most:** the assembled floor with the derived inputs as named hypotheses, over the reals. Compile it and print its axioms. Nothing is called verified before that.

### Step 6. Integrate and deliver

- **Revised documents:** the handoff, the assumptions pages and the prize route, with the audit items you choose restored, E1 kept as a conditional comparison, and its equally spaced spectrum still labelled NOT NECESSARY FOR THE PRIZE.
- **Every claim carries one of four labels:** proved, inherited (with hypotheses checked), premise of the model, or not yet shown.
- **Delivery:** updated ZIP, with the proofs, the verification records and the agent handoff. Upload to a new folder in yang-mass-gap; the README gets one line, nothing overwritten.

---

## 3. What I expect at the end, said now

- **Y2 inside our physics:** a floor theorem for every compact simple G, resting on a short list of named premises. The list will be shorter than today's if Run B succeeds. If Run B finds a counterexample, the floor holds only where the binding is bounded, and the report says so.
- **Y1:** I expect it to stay open. The delivery will say exactly which of L06's six items are missing and why. I do not expect this work to produce a solution of the official problem, and it will not be presented as one.

## 4. What I need from you

1. The audit numbers to restore (1 to 10; item 11 is the published Granularity page).
2. "Go" for Steps 0 to 2.
3. Optional, and separate from this work: whether the restored derivation should also fill your stubs 3.2 to 3.4 from the pages in F2.
