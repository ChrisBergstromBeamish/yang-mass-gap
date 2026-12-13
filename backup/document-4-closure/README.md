# Document 4 closure work (Plan v4)

This folder holds the work that tests document 4.1, *Mass gap from occupied "what"*, against the official Yang–Mills existence and mass-gap problem. The work now follows Plan v4. Plan v2's files are kept below, marked superseded.

**Start here:** [FOUR_STEPS_v4.md](FOUR_STEPS_v4.md). It takes the prize question in four steps: the question in plain words, the textbook's form of it, the same question in our Geometry with what we can prove, and how our answer applies to the textbook question.

So, in short:
1. In our Geometry, a colour wave that passes any one of four named closings has a least energy, ν_C ħ/2, the same for every volume and every clock rate. Three of the four are compiled in Lean.
2. Two things aren't understood yet: which closing the axiom asks of a colour wave, and which colour waves make trips of their own. On some readings there's no floor. Step 3 says so plainly.
3. The Clay problem as worded isn't solved here. Step 4 says where our answer meets the textbook question and where the two part: the textbook premise that colour energy lives on spacetime.

| File | What it is | State |
|---|---|---|
| [FOUR_STEPS_v4.md](FOUR_STEPS_v4.md) | The four-step document, with an appendix for AI reviewers | Working draft, 10 December 2026 |
| [PLAN_v4.md](PLAN_v4.md) | The plan | Approved, 10 December 2026 |
| [NOTE_EXECUTE_PLAN_v4.md](NOTE_EXECUTE_PLAN_v4.md) | The working note for running the plan | Run, 10 December 2026 |
| [results-v4/](results-v4/) | The two derivation runs (A1: which closing; A2: a whole's energy) and the check of A1 | Done |
| [checks-v4/](checks-v4/) | The three independent checks of step 3: the mathematics, the premises, the translation | Done; corrections applied |
| [lean-check/ColourFloor.lean](lean-check/ColourFloor.lean) | The colour floor in Lean, with its compile record | Exit 0; six theorems; standard axioms only |
| [SOURCES_CHECK_v4.md](SOURCES_CHECK_v4.md) | The check of every textbook source step 4 uses | Done |
| [package-v4/](package-v4/) | The package *Assumptions and agent handoff (updated)*, with audit items 1 to 10 restored, its change log, and the Plan v4 results | ZIP, 10 December 2026 |
| [codex-briefs/](codex-briefs/) | The task of each derivation run | Plan v4: A1, A2 |
| [WATER_AUDIT.md](WATER_AUDIT.md) | The audit of the package for weakened physics | Items 1 to 10 restored in package-v4 |
| [lean-check/MassGapCore-build-here.txt](lean-check/MassGapCore-build-here.txt) | MassGapCore.lean in `lean-proofs/`, compiled with its axioms printed | Exit 0; 25 theorems; standard axioms only |
| [PLAN_v2.md](PLAN_v2.md), [BASE_v2.md](BASE_v2.md), codex-briefs/YM_RUN_A, YM_RUN_B | Plan v2, its frozen base and its first two runs | **Superseded by Plan v4** |

Nothing in this folder presents a conditional result as a solution of the official problem.
