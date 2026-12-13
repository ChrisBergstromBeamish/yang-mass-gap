# Section 7.8 — The whole wave and the Yang–Mills mass gap

Open The-Whole-Wave-and-the-Mass-Gap.html in a modern browser. The two interactive examples, all twelve notes and the verification files work offline. Only external references require a connection. This supplement can be read independently of Section 7.0–7.7. It supersedes any suggestion that a binding model or a channel construction is mandatory. It does not claim a solution of the Millennium Prize problem.

## Minimum argument and bridge

1. Read whole.md for the assembled-action proof, including the precise difference between one internal component and the complete state.
2. Read constraint.md for the proposed vacuum comparison, with explicit sufficient conditions stated independently of particle counts.
3. Read resolution.md and loops.md for incompatible assumptions exposed by a literal identification of sharp paths at every scale.
4. Read spectral.md and variance.md for the route using physical correlations and the one-time test. The existence and identification of the continuum theory and a bound at its physical scales both remain open.

The remaining notes contain independent stress tests and positive examples. No part of the minimum argument assumes the extra potentials or changing circuit population in granularity.md. The two colour conventions in the reader use different generator scales. Each calculation states its own normalisation.

## Reproduce

Run Python 3.10 or newer from this folder. The numerical and finite checks use only the standard library.

    python verify.py --python-only

For all checks use the Lean toolchain and precompiled Mathlib project described in Lean-scope.md. In a configured shell with the matching Lean dependencies on LEAN_PATH, run

    python verify.py

Alternatively, in the configured Mathlib project use lake env lean on each of the two source files. No network download is needed if the dependencies are already installed. The Python-only switch skips Lean. Verification.txt is the captured full run. The SHA-256 manifest covers the reader, this introduction, the twelve source notes, both Lean files, scope, Python programs and recorded run. The source notes use TeX math delimiters. Use the HTML edition for typeset mathematics.

## Formal scope

Whole.lean verifies five conditional implications. Gram applies a bound on an assembled wave, difference_action expands the norm of a difference, contrast combines three separate hypotheses, comparison performs the last step of a variance bound and steps proves a finite sum version of the path inequality. Granular.lean contains 13 further theorems described in Lean-scope.md. No theorem declares that an interacting Yang–Mills vacuum satisfies these hypotheses.

The new proof targets and their failure conditions appear in the guide, technical notes 04–06 and 10–12. The comparisons with prior work refer to the 10–13 December 2026 research set and the earlier Section 7, especially the revised Document 4 handoff G04, the Granularity companion, Article 2.4 and the dark-matter restoring-force calculation. They do not change any published version.
