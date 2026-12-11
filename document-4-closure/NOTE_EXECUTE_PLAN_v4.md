# Note to myself on Opus: execute Plan v4 end to end

Written on Fable, 10 December 2026, 16:40 PST, on Chris's word (msg_1875): "Please write note to yourself in Opus to execute the sequence end to end."

He has approved the run. When he says go on Opus, start at Phase 1. Do not ask again whether to begin. Stop only at the gates named below.

## Read first, in this order

1. `yang_mills_msg1861/PLAN_v4_msg1874.md`: the plan. It replaces Plans v2 and v3.
2. `yang_mills_msg1861/PRIZE_QUESTION_msg1869.md`: steps 1 and 2 (done), the textbook premises T1 to T7, and his words "separate" and "orthogonal".
3. `yang_mills_msg1861/PLAN_REVIEW_msg1868.md`: where the textbook picture came in.
4. His words: `chris_words/msg_1868` to `msg_1875`.

## The target

Two results, and nothing presented as more than it is:

- **The analogue theorem** (step 3). Every admitted colour wave has E_C = 0 (no wave) or E_C ≥ ν_C ħ/2, on every clock and for every volume of M3,1. A whole's energy is at least its colour entry.
- **The correspondence** (step 4): C-1 to C-4, with the textbook premise T7 named where it stops holding and the deciding observations.

The Clay statement as worded is N1 and is not reached. Never present a conditional result as a Yang–Mills solution (msg_1861).

## What is already proved on our pages (use it; do not re-derive)

- **The cone** (space-colour C2): ν_C |J_C| ≤ E_C; E_C = E₊ + E₋ with E± ≥ 0; E_C = 0 exactly when w = p = 0.
- **The closings** (`colour_closings`, proved, not public):
  - circuit with its sign: J_C ∈ ħ(ℤ + ½);
  - double circuit: 2J_C ∈ ħℤ;
  - common phase: I_C ∈ ħℤ;
  - free return: 2E_C/ν_C ∈ ħℤ.
- **Zero excluded** on the circuit with its sign: `circuit_closing_excludes_zero` (proved).
- **The axiom's return form** (standing-waves): `wave_exists_iff_return` (proved). For σ ≠ 1 it uses TRIP-SIGN (UNTRACED).
- **Readings:** I_C = Σ|b_m|², E_C = Σω_m|b_m|², J_C = Σm|b_m|².
- **"Separate":** `theory_repo/docs/object-geometry/derive/FreezeGeoDefs.lean`, lines 37 to 40.

The Lean files for the colour statements are not in `theory_repo`. Find them with `git grep` inside the Lean repositories (for example `LEAN\patterns`). Never search recursively from the user folder.

## Phase 1: gap A1, alone (which closing applies)

**The question.** A colour wave with J_C = 0 passes a whole-number test at any energy. The floor ν_C ħ/2 holds if the wave must close on the circuit with its sign, on the common phase, or on the free return. It fails only if the circuit is the only turn (READ-TURN) and its sign is not inside the trip. K-C.1 is NOT FIXED on file.

**One Codex run (xhigh).** Ask for:

1. The three floor rows of Plan v4's table, each proved. The common-phase row needs E_C ≥ (ν_C/2)·I_C, from ω_m ≥ ν_C/2. That step is mine and is unchecked.
2. From the axiom's own mechanism, the sum over trips (`partialSum_bounded_iff`, `abel_of_eachTrip`, `TripPhaseReturn`): is each passage round the circuit one term, so that a return of −1 sits inside the trip? State the exact definitions used.
3. Whether READ-TURN follows from the definitions or is one reading among several.
4. The verdict: which row holds, or the exact statement that is missing.

**Workspace: our pages only.**
- Include: space-colour, standing-waves, Part IV (object-granularity), the Granularity bridge.
- Leave out: the official problem text, 4.1 (all of L01 to L07), `base_v2_carrier_map.md`, the v0 handoff.
- Do NOT reuse the workspaces `ym_runA_floor`, `ym_runB_energy` or `ym_runC_identify`: they hold the textbook texts.
- Edit `tools/build_codex_workspaces.py`: new run names and a new COMMON without those four files.

**Then one Claude check** (opus, xhigh) of the reply against the Lean definitions.

**GATE 1.**
- If the verdict is "no floor" (the circuit is the only turn and the sign is not inside the trip): stop and tell Chris plainly. Our own Geometry then has colour waves of every small energy. Do not go on.
- If TRIP-SIGN is not derived but not refuted: go on, with the theorem stated "on READ-TURN and TRIP-SIGN", both named, and tell him.

## Phase 2: step 3

- **A2:** one Codex run. The binding entry B on the amount-of-energy page is the overlap's cross terms and nothing outside the entries. Inputs: S-3 `whole_reading_parts_plus_overlap`, the overlap's definition (T-30), msg_925, GRN-T14 ("No separately counted reservoir").
- **The lemma `colour_floor`** and the chain of Plan v4, section 2.
- **Three Claude checks** (opus, xhigh, three-part briefs):
  1. the mathematics;
  2. the premises, watering down both ways;
  3. whether the translation of the prize's question is faithful.
- **Lean:** compile, print the axioms, record the output. Call nothing verified before that.
- **A3** (the colour Form is a selection, "sufficient and not unique") is carried as a named premise, not closed.

## Phase 3: step 4

- **Sources check first** (web searches on haiku, low effort):
  - free waves and the Wightman axioms;
  - the Kaluza–Klein tower;
  - Guth 1980 and Fröhlich–Spencer 1982 (the abelian gap is lost at weak coupling);
  - the standing of the glueball candidates.
- Do not use the Osterwalder–Seiler strong-coupling result unless a source confirms it.
- **Claude writes step 4:** C-1 to C-4, T1 to T7, N1 to N5. It is a comparison only and is written after the derivation (msg_1190).

## Phase 4: the documents and the upload

- **The four-step document.** Pages for people first, the AI appendix last. Use "separate" (msg_1872).
- **From the package:**
  - E1's conditional results kept as a conditional comparison;
  - the equally spaced spectrum labelled "NOT NECESSARY FOR THE PRIZE";
  - audit items 1 to 10 restored, item 11 untouched.
- **The updated ZIP.**
- **The upload:**
  - update the FILES list in `project/tools/upload_closure_msg1867.py`;
  - mark PLAN_v2, BASE_v2 and the two old briefs superseded;
  - before pushing: `gh api user --jq .login` must be ChrisBergstromBeamish, and the private scan must report 0 hits;
  - `git -c core.autocrlf=false add`;
  - the commit trailer from the current attribution reminder;
  - verify by sha256 after the push.

## Standing rules for every step

- **Codex:** every brief carries "DIVISION TEST: passed", rules 7 to 10, Iron Man, and G.1/G.2 word for word. Everything is scrubbed (`codex_dispatch.py`). Runs are one-shot and read-only. Read the OUTSIDE count after each run and report any count above zero. Meter floor 10% (59% left at the last read).
- **Agents:** model opus, effort xhigh, at most 15 at once.
- **No textbook object as a premise anywhere in the derivation.** No watering down without telling him. Never a rule: where a derivation stops, say what is not yet understood.
- **His messages:** archive each one word for word in both folders at the next free number (1876 is next), with a HANDOFF line.
- **MEMORY.md** is at 17,096 bytes: add no line.
- **Words** never in my text: light cone, flux, count, history, store, matter, mass (except names and quotes), process, field as a thing, event horizon, bookkeeping, pull, weight, shape, stage, merge, "far away".
- **Python:** `python -I -B -X utf8`. Write `.py` files with Write, never with a heredoc.

## One item waiting on Chris (not blocking)

Document 2.1's title says "a particle with no 'what'". On 10 December he said a particle is a standing wave in the what, so dark matter is not a particle. The new page 2.0 uses his words of today. 2.1's title is his to decide.
