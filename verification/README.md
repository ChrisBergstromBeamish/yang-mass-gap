# Reproducing the revised articles

Use a recent Python 3 with the standard library, assertions enabled and UTF-8. The formal checks use Lean 4.37.0-rc1 with Std. The logs record runs of every listed program and Lean file. Run files individually from this directory, for example

    python -X utf8 Article24b.py
    python -X utf8 comparisons.py
    lean +leanprover/lean4:v4.37.0-rc1 -j1 GeometryLinks.lean

## File guide

- Article22.lean is the phase-plane check. Article22b.lean and Article22.py are the original charge checks.
- Article23 and Article24 each have Lean and Python checks. The b Python file in each case checks the new worked examples. The original claim registers describe their original formal scope.
- Article25.lean and Article25.py serve both 2.5 and 2.6. They are byte copies of QuarkChecks.lean and reproduce.py in references/quark-articles-review. The two articles have separate JSON claim registers there.
- Article27.py checks the photon calculations, including the two parts of the pulse. The calibrated four-reading extension is in comparisons.py.
- Article32 through Article38 contain each article’s formal statements. Article38.py checks several articles and includes the revised frequency ratio. The positive offset in the 3.8 Lean exercise is a separate test value.
- GeometryLinks.lean adds seven integer results for 2.1 and 3.1. In the second argument the positive frequency pair has been reduced and the elementary integer reduction of four times the delay is given in the article.
- PhaseReadout.lean checks the four phase settings, visibility identity and two numerical special cases in 2.7 using exact rational arithmetic. Measurements of square roots, calibration and statistical errors lie outside these identities.
- comparisons.py tests the additional examples across articles, including a fifth harmonic, joint measurements and signs of the two rotations. Numerical samples check examples. They cannot establish a statement for every state.

The count of 149 public declarations includes each shared listing once by file. Related statements can recur in different articles. The physical interpretation of the variables, assumed dynamics, fitted constants and experimental applicability are outside that count.

Checksums in the root cover all other files in the edition. Keep the files as extracted to preserve line endings. The docs folder and references folder retain the repository paths. START-HERE.html and verification are reading and review aids for this edition.
