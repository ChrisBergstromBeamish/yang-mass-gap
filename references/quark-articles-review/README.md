# Internal Spaces · Articles 05 and 06

Start with **The-Quark-Test.html**, then **Reconstructing-a-Quark.html**. Both work offline with modern browser MathML. The figures start with a static rendering. Enable JavaScript to change parameters or save the embedded checks. The companion Markdown files contain the same equation numbers in LaTeX.

## Reproduction

The two articles share one set of checks. The JSON registers give separate claim boundaries and the SHA-256 values of the shared sources. The archive also contains a verification log and checksums.

Run with standard Python 3.10 or later, with assertions enabled, and Lean 4.37.0-rc1 with Std.

~~~
python reproduce.py
lean +leanprover/lean4:v4.37.0-rc1 -j1 QuarkChecks.lean
~~~

## Questions for independent review

1. Do the Pauli algebra, Gell-Mann normalisation and total singlet test use the stated representations? Keep spin rotations distinct from weak and flavour isospin.
2. Remove minimal coupling. Which step producing the magnetic term no longer follows? Can free motion fix the magnetic moment?
3. Withhold measured quark charges. Remove the mixed anomaly condition and check the entire alternative family. What changes if additional weak doublets are allowed?
4. Check the inverse harmonic map, the combined electric action and the chiral charges. Which hypotheses specify the spectrum before the reconstruction begins?
5. Check the distinction between a three-quark symmetry state and a solution of QCD. Does the alternating colour factor give the correct exchange sign for the stated valence model?
6. Reconstruct both kinetic rules. Verify the extra potential and match the transmission amplitudes independently. What additional dynamical law would choose one model?

The formal proofs concern finite algebra. Neither the scripts nor the comparisons establish physical internal dimensions, prove confinement or provide the full dynamics of a bound nucleon.
