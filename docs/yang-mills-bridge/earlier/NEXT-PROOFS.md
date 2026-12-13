# Two open proofs for the original problem

This is a research handoff for Section 7. The geometry models have solutions under their stated premises. The original Yang–Mills existence and mass gap problem remains open in this work. No prize submission is represented.

## Do not move the target

Use [Jaffe and Witten, §§3–4](https://www.claymath.org/wp-content/uploads/2022/06/yangmills.pdf#page=6). Work for each compact simple gauge group G. Separate the physical choice of group, representation and scale from properties actually proved. The result must describe a nontrivial quantum theory on continuous, unbounded four-dimensional spacetime, with the stipulated axiomatic strength and local gauge-invariant curvature observables. Include the short-distance comparison, stress tensor and operator-product behaviour identified there. Merely naming the same gauge group is insufficient.

Let H be the actual time generator with vacuum energy subtracted. Its spectral lower edge outside the vacuum must be positive and finite. The constant may depend on G. There is no requirement to predict its exact value, show an isolated eigenvalue at the edge, prove a separate confinement conjecture, fit measured quark masses, prove the Born rule, or derive an equally spaced ladder.

## Y1 · Construct and identify the theory

1. Start from the explicit frame comparison in 7.4 if using the overlap route. For observables factoring through the links, the finite measure agrees exactly with the Wilson action under the stated hypotheses. Treat independent endpoint data, Haar sampling and the square cost as assumptions of that representation. Do not introduce a scalar mass term or silently make the frame redundancy into physical matter.
2. Specify an independent scale-setting prescription, a bare-parameter trajectory, boundary conditions, and a joint infinite-volume and zero-spacing construction. Define renormalised, smeared local gauge-invariant fields and their products. Account for contact terms, operator mixing, topological sectors and any method-specific domain issues. Show convergence of all required correlation distributions, not just selected loop averages.
3. Prove that the resulting data satisfy a complete adequate axiom scheme. An OS route needs reflection positivity for the observables, regularity and growth estimates strong enough for reconstruction, Euclidean invariance, symmetry, and the intended vacuum and clustering properties. Verify relativistic locality, positive energy, covariance and the required correspondence after reconstruction. Establish nontriviality with surviving normalised observables and the stipulated short-distance physics. Work directly in real time if a complete alternative construction is available.
4. Output a generating family W with explicit vacuum-subtracted vectors. Show the norm closure of their span exhausts the physical complement. Prove one nonzero vector survives so that a finite positive threshold is meaningful. A shrinking microscopic response can correspond to no surviving physical state.

**Pass condition.** Supply the construction, bounds, limiting observables, hypotheses of inherited theorems and identification. A fixed background, finite tensor network, or one smooth connection fails this test on its own.

## Y2 · Derive the complete physical lower bound

The most economical test in this package uses physical-time correlations. Choose a time b > 0 independently of the unknown gap. For the vectors supplied by Y1 prove an exponential bound at times nb with common rate η > 0, allowing constants and onset times to depend on the vector. Reflection positivity connects these autocorrelations to positive spectral measures. Article 7.6 proves that this implies an energy gap of at least ℏη/b. If working in units ℏ = 1, the same bound is η/b.

The uniform exponent is the unresolved step. Do not assume it as a model premise. One sufficient proof strategy is below. The proposed strategy is optional.

### Run the following calculation next

- Fix one simple group, initially SU(2), and a physical block size b. Define the retained gauge-invariant data, the fine variables to integrate out, and the complete induced measure. Document whether the boundary variables retain raw gauge-frame information. A blocking operation that simply relabels all microscopic information can preserve the obstruction of 7.7.
- For two exterior preparations differing in one block compute the conditional Hellinger affinity or the variance of the change in unnormalised log weights along the interpolation. Account for conditional null sets and interactions between all pairs of blocks. First reproduce the one-link failure test in conditional.py.
- Test whether a weighted influence row can have a cutoff-independent bound strictly below one. The proposed sufficient inequality is in 7.7, section “The remaining quantitative proposition”. Keep track of physical time units. The decay exponent must remain nonzero after scale conversion.
- For each renormalised preparation control both the effective observable and any lost conditional covariance. Bound support growth, unbounded-field truncations and the tails of the induced interactions. Fixed-separation errors can be removed before taking large times. A claim for simultaneous limits needs its own error budget.
- A single counterconfiguration with a row contribution above one falsifies that certificate for the proposed blocking. It does not falsify a spectral gap. A successful finite search can suggest a bound but cannot prove it for all configurations, scales and groups.
- If worst-case contraction continues to fail, change the estimate. An alternative is to control a suitable averaged conditional variance on the physical subspace or prove the required autocorrelation rate directly. These are alternatives, not extra prerequisites.

**Pass condition.** An analytic estimate derived from Y1's dynamics is valid for a dense family of physical preparations, including products, in the continuum limit. A direct form-core lower bound is equally sufficient. A detector threshold, classical response frequency, sign of the bare potential or fit to a finite box is insufficient.

## Y3 · Assemble

Verify that the Hilbert space, vacuum, domains, time convention, group, scale and observables in the two proofs coincide. Apply the spectral argument in 7.6. Finiteness follows from a nonzero finite-norm centred vector and its spectral measure. Give a complete group-by-group argument or one proof for the class. Confirm that the gap belongs to the full claimed vacuum representation. Release a transparent failure report wherever a required implication is still missing.

## What the checks do

The verification log reports three freshly compiled Lean files and seven Python calculations. They check bounded portions of the proof. The paper proofs of compact resolvents, the Fock-space construction, Dobrushin comparison, reflection and spectral reconstruction have not been mechanised. Y1 and Y2 remain unproved here. See RESEARCH-MAP.md for earlier claims and exclusions.

