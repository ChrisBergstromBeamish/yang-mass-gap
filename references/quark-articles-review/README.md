# Internal Spaces · Articles 2.5 and 2.6

Start with **The-Quark-Test.html**, then **Reconstructing-a-Quark.html**. Both work offline with modern browser MathML. The figures start with a static rendering. Enable JavaScript to change parameters or save the embedded checks. The companion Markdown files contain the same equation numbers in LaTeX.

## Reproduction

The two articles share one set of checks. The JSON registers give separate claim boundaries and the SHA-256 values of the shared sources. The archive also contains a verification log and checksums.

Run with standard Python 3.10 or later, with assertions enabled, and Lean 4.37.0-rc1 with Std. The verification log records the run for this edition. The two HTML files embed the same Python and Lean text as the standalone files. Each embeds its own JSON register. Save downloads as UTF-8 with LF line endings to preserve the checksums.

~~~
python -X utf8 reproduce.py
lean +leanprover/lean4:v4.37.0-rc1 -j1 QuarkChecks.lean
~~~

## Three ways to test the conclusions

In **The Quark Test**, open “Will the colour singlet survive a spin flip?” Apply the magnetic operator to the quark alone, with the antiquark as a spectator. At unit chromomagnetic coefficient the singlet projection discards squared norm 1/6. The Python check evaluates all eight generators. Lean checks the scaled diagonal identity for a common rational unit. The calculation leaves the physically complete system open.

In **Reconstructing a Quark**, set the first slider to −5, 1 and 7. All three choices satisfy both scalar returns. Their squared-rate sums H are 7, 3 and 11. Choosing 3 on the slider instead fails the colour–electric return. Lean checks the minimum over all integer shifts of a closed triplet. Python evaluates 61 charge offsets, individual matrix coefficients and a restricted weak ladder.

Keep the lepton and Yukawa assignments and change the common quark offset. In this family the cubic residual is −54 times the mixed weak residual. If either selects the charges, the other checks consistency. Article 2.6 also describes a separate selection using the two returns and the minimum for a pair. Its choice of scalar field and electric coordinate differs from the earlier hypercharge construction.

## Questions for independent review

1. Do the Pauli algebra, Gell-Mann normalisation and total singlet test use the stated representations? Keep spin rotations distinct from weak and flavour isospin.
2. Remove minimal coupling. Which step producing the magnetic term no longer follows? Can free motion fix the magnetic moment?
3. Withhold measured quark charges. Remove the mixed anomaly condition and check the entire alternative family. What changes if additional weak doublets are allowed?
4. Check the inverse harmonic map, the combined electric action and the chiral charges. Which hypotheses specify the spectrum before the reconstruction begins?
5. Check the distinction between a three-quark symmetry state and a solution of QCD. Does the alternating colour factor give the correct exchange sign for the stated valence model?
6. Reconstruct both kinetic rules. Verify the extra potential and match the transmission amplitudes independently. What additional dynamical law would choose one model?

The formal proofs concern finite algebra. Neither the scripts nor the comparisons establish physical internal dimensions, prove confinement or provide the full dynamics of a bound nucleon.
